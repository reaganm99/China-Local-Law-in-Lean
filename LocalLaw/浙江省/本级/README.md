# 浙江省地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **234 件**。其中 218 件合计 **9,781 条**，16 件条数待核。已开始 218 件，含 6700 条规则和 55 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（浙江）自由贸易试验区条例](原文/中国（浙江）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050) | 72 | [7](中国（浙江）自由贸易试验区条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [11](中国（浙江）自由贸易试验区条例.lean#L27) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 周期办理](条文补录1201.lean#L13) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 32 条 · 推进职责核对](条文补录2801.lean#L13) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 34 条 · 制定文件](条文补录1601.lean#L51) · [第 35 条 · 会同办理](条文补录1201.lean#L26) · [第 36 条 · 支持事项](条文补录1501.lean#L40) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 42 条 · 支持事项](条文补录1501.lean#L54) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 48 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 54 条 · 推动职责核对](条文补录2801.lean#L26) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 61 条 · 支持事项](条文补录1501.lean#L68) · [第 62 条 · 阶段义务](条文补录501.lean#L15) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 65 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 66 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 68 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 69 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 70 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 72 条 · 施行日](条文补录001.lean#L14) |
| [义乌国际贸易综合改革试验区条例](原文/义乌国际贸易综合改革试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e) | 37 | [第 4 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 7 条 · 依规办理核对](条文补录3801.lean#L12) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 19 条 · 可选办理方式](条文补录3101.lean#L12) · [第 21 条 · 支持事项](条文补录1501.lean#L82) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 主体许可行为](条文补录901.lean#L38) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L12) · [25](义乌国际贸易综合改革试验区条例.lean#L11) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L142) · [36](义乌国际贸易综合改革试验区条例.lean#L31) · [第 37 条 · 施行日](条文补录001.lean#L27) |
| [浙江省“千万工程”条例](原文/浙江省“千万工程”条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 4 条 · 义务](行为规范002.lean#L229) · [8](浙江省“千万工程”条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L233) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 义务](行为规范002.lean#L237) · [第 12 条 · 比例下限](条文补录101.lean#L13) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [14](浙江省“千万工程”条例.lean#L31) · [第 17 条 · 办理依据核对](条文补录3801.lean#L26) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 20 条 · 义务](行为规范002.lean#L241) · [第 21 条 · 义务](行为规范002.lean#L245) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 义务](行为规范002.lean#L249) · [第 24 条 · 义务](行为规范002.lean#L253) · [第 25 条 · 义务](行为规范002.lean#L257) · [第 26 条 · 义务](行为规范002.lean#L261) · [第 28 条 · 义务](行为规范002.lean#L265) · [第 29 条 · 义务](行为规范002.lean#L269) · [第 30 条 · 义务](行为规范002.lean#L273) · [第 31 条 · 数量下限](条文补录101.lean#L32) · [第 32 条 · 义务](行为规范002.lean#L277) · [第 33 条 · 各级职责](条文补录701.lean#L14) · [第 35 条 · 鼓励事项](条文补录1501.lean#L124) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 各级职责](条文补录701.lean#L27) · [第 40 条 · 并列两项任务](条文补录1101.lean#L13) · [第 41 条 · 义务](行为规范002.lean#L281) · [第 42 条 · 并列三项任务](条文补录1101.lean#L26) · [第 43 条 · 县级以上职责](条文补录701.lean#L40) · [第 44 条 · 义务](行为规范002.lean#L285) · [第 46 条 · 义务](行为规范002.lean#L289) · [第 48 条 · 义务](行为规范002.lean#L293) · [第 49 条 · 鼓励事项](条文补录1501.lean#L138) · [第 50 条 · 义务](行为规范002.lean#L297) · [第 51 条 · 义务](行为规范002.lean#L301) · [第 53 条 · 并列两项任务](条文补录1101.lean#L39) · [第 54 条 · 并列两项任务](条文补录1101.lean#L52) · [第 55 条 · 义务](行为规范002.lean#L305) · [第 56 条 · 义务](行为规范002.lean#L309) · [第 58 条 · 施行日](条文补录001.lean#L40) |
| [浙江省专利条例](原文/浙江省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 义务](行为规范002.lean#L316) · [第 6 条 · 义务](行为规范002.lean#L320) · [第 7 条 · 义务](行为规范002.lean#L324) · [第 8 条 · 义务](行为规范002.lean#L328) · [第 9 条 · 义务](行为规范002.lean#L332) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 13 条 · 义务](行为规范002.lean#L336) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 比例下限](条文补录101.lean#L44) · [第 17 条 · 可选办理方式](条文补录3101.lean#L40) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 19 条 · 当时授权分支核对](条文补录3701.lean#L26) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [22](浙江省专利条例.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [第 24 条 · 分项义务](条文补录301.lean#L70) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L59) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 30 条 · 义务](行为规范002.lean#L340) · [第 32 条 · 条件许可行为](条文补录901.lean#L64) · [第 33 条 · 分句条件义务](条文补录601.lean#L40) · [第 34 条 · 工作日数余量](条文补录001.lean#L53) · [第 35 条 · 分句条件禁止](条文补录601.lean#L53) · [第 36 条 · 义务](行为规范002.lean#L344) · [37](浙江省专利条例.lean#L31) · [第 38 条 · 义务](行为规范002.lean#L348) · [第 39 条 · 义务](行为规范002.lean#L352) · [第 40 条 · 义务](行为规范002.lean#L356) · [第 42 条 · 义务](行为规范002.lean#L360) · [第 43 条 · 义务](行为规范002.lean#L364) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 45 条 · 罚款上限](条文补录101.lean#L71) · [第 46 条 · 倍数罚款](条文补录101.lean#L83) · [第 47 条 · 罚款区间](条文补录001.lean#L68) · [第 48 条 · 倍数罚款](条文补录101.lean#L97) · [第 50 条 · 履职行为行政处分核对](条文补录3401.lean#L12) |
| [浙江省中医药条例](原文/浙江省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 义务](行为规范002.lean#L371) · [第 7 条 · 义务](行为规范002.lean#L375) · [第 8 条 · 义务](行为规范002.lean#L379) · [9](浙江省中医药条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L383) · [第 11 条 · 义务](行为规范002.lean#L387) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 14 条 · 义务](行为规范002.lean#L391) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 18 条 · 义务](行为规范002.lean#L395) · [第 19 条 · 义务](行为规范002.lean#L399) · [第 20 条 · 并列四项任务](条文补录1101.lean#L65) · [第 21 条 · 义务](行为规范002.lean#L403) · [第 23 条 · 标准规范核对](条文补录1401.lean#L13) · [第 24 条 · 义务](行为规范002.lean#L407) · [25](浙江省中医药条例.lean#L27) · [第 26 条 · 义务](行为规范002.lean#L411) · [第 27 条 · 义务](行为规范002.lean#L415) · [第 28 条 · 并列三项任务](条文补录1101.lean#L78) · [第 29 条 · 义务](行为规范002.lean#L419) · [第 31 条 · 义务](行为规范002.lean#L423) · [第 32 条 · 义务](行为规范002.lean#L427) · [第 33 条 · 县级以上职责](条文补录701.lean#L66) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 35 条 · 义务](行为规范002.lean#L431) · [第 36 条 · 义务](行为规范002.lean#L435) · [第 37 条 · 义务](行为规范002.lean#L439) · [第 38 条 · 义务](行为规范002.lean#L443) · [第 39 条 · 义务](行为规范002.lean#L447) · [第 40 条 · 义务](行为规范002.lean#L451) · [第 43 条 · 义务](行为规范002.lean#L455) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L26) · [第 46 条 · 罚款区间](数值规则.lean#L24) |
| [浙江省义务教育条例](原文/浙江省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 义务](行为规范001.lean#L24) · [第 9 条 · 年满周岁](条文补录101.lean#L111) · [第 10 条 · 两项禁止](条文补录601.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L28) · [第 17 条 · 县级以上职责](条文补录701.lean#L105) · [第 18 条 · 义务](行为规范001.lean#L32) · [第 19 条 · 并列义务](条文补录401.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L36) · [第 22 条 · 县级以上职责](条文补录701.lean#L118) · [第 23 条 · 义务](行为规范001.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L48) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 义务](行为规范001.lean#L52) · [第 29 条 · 义务](行为规范001.lean#L56) · [第 30 条 · 义务](行为规范001.lean#L60) · [第 32 条 · 分句条件义务](条文补录601.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L68) · [第 36 条 · 义务](行为规范001.lean#L72) · [第 37 条 · 义务](行为规范001.lean#L76) · [第 39 条 · 义务](行为规范001.lean#L80) · [第 40 条 · 义务](行为规范001.lean#L84) · [第 41 条 · 义务](行为规范001.lean#L88) · [第 42 条 · 县级以上职责](条文补录701.lean#L131) · [第 43 条 · 两项禁止](条文补录601.lean#L105) · [第 44 条 · 义务](行为规范001.lean#L92) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L39) · [46](浙江省义务教育条例.lean#L11) · [47](浙江省义务教育条例.lean#L27) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L25) |
| [浙江省乌溪江环境保护若干规定](原文/浙江省乌溪江环境保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b) | 14 | [2](浙江省乌溪江环境保护若干规定.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 主体许可行为](条文补录901.lean#L77) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [9](浙江省乌溪江环境保护若干规定.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) |
| [浙江省乡村振兴促进条例](原文/浙江省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5) | 60 | [第 4 条 · 各级职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范002.lean#L462) · [第 8 条 · 义务](行为规范002.lean#L466) · [第 9 条 · 义务](行为规范002.lean#L470) · [第 10 条 · 义务](行为规范002.lean#L474) · [第 11 条 · 义务](行为规范002.lean#L478) · [第 12 条 · 义务](行为规范002.lean#L482) · [第 13 条 · 义务](行为规范002.lean#L486) · [第 14 条 · 义务](行为规范002.lean#L490) · [第 15 条 · 义务](行为规范002.lean#L494) · [第 16 条 · 义务](行为规范002.lean#L498) · [第 17 条 · 义务](行为规范002.lean#L502) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 19 条 · 义务](行为规范002.lean#L506) · [第 21 条 · 义务](行为规范002.lean#L510) · [第 22 条 · 主体许可行为](条文补录901.lean#L90) · [第 23 条 · 义务](行为规范002.lean#L514) · [第 25 条 · 义务](行为规范002.lean#L518) · [第 26 条 · 并列两项任务](条文补录1101.lean#L104) · [第 27 条 · 会同办理](条文补录1201.lean#L52) · [第 28 条 · 义务](行为规范002.lean#L522) · [第 29 条 · 义务](行为规范002.lean#L526) · [第 30 条 · 义务](行为规范002.lean#L530) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 32 条 · 义务](行为规范002.lean#L534) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 36 条 · 义务](行为规范002.lean#L538) · [第 37 条 · 义务](行为规范002.lean#L542) · [第 38 条 · 义务](行为规范002.lean#L546) · [第 39 条 · 义务](行为规范002.lean#L550) · [第 40 条 · 义务](行为规范002.lean#L554) · [第 41 条 · 义务](行为规范002.lean#L558) · [第 42 条 · 义务](行为规范002.lean#L562) · [第 43 条 · 周期办理](条文补录1201.lean#L65) · [第 44 条 · 义务](行为规范002.lean#L566) · [第 45 条 · 义务](行为规范002.lean#L570) · [第 46 条 · 义务](行为规范002.lean#L574) · [第 47 条 · 义务](行为规范002.lean#L578) · [第 49 条 · 义务](行为规范002.lean#L582) · [第 50 条 · 义务](行为规范002.lean#L586) · [第 51 条 · 义务](行为规范002.lean#L590) · [第 52 条 · 比例下限](条文补录101.lean#L123) · [第 53 条 · 各级职责](条文补录701.lean#L157) · [第 54 条 · 职责分工事项](条文补录801.lean#L56) · [55](浙江省乡村振兴促进条例.lean#L11) · [56](浙江省乡村振兴促进条例.lean#L55) · [第 57 条 · 义务](行为规范002.lean#L594) · [第 58 条 · 任一情形](条文补录001.lean#L81) · [第 60 条 · 施行日](条文补录001.lean#L98) |
| [浙江省乡镇人民代表大会工作条例](原文/浙江省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 5 条 · 并列三项任务](条文补录1101.lean#L117) · [第 8 条 · 数量上限](条文补录101.lean#L136) · [第 9 条 · 清单职权适用](条文补录2001.lean#L13) · [第 10 条 · 分项义务](条文补录301.lean#L139) · [11](浙江省乡镇人民代表大会工作条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L170) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 数量下限](条文补录101.lean#L148) · [第 18 条 · 制定文件](条文补录1601.lean#L168) · [第 19 条 · 组织职责核对](条文补录2801.lean#L65) · [20](浙江省乡镇人民代表大会工作条例.lean#L33) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 过半数](条文补录101.lean#L163) · [第 23 条 · 当场办理](条文补录1201.lean#L78) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 逐年办理](条文补录1201.lean#L91) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 及时办理](条文补录1201.lean#L117) · [第 30 条 · 组织职责核对](条文补录2801.lean#L78) · [第 32 条 · 期限余量](数值规则.lean#L37) · [第 33 条 · 制定文件](条文补录1601.lean#L181) · [第 35 条 · 主体许可行为](条文补录901.lean#L116) · [第 36 条 · 周期办理](条文补录1201.lean#L130) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 40 条 · 义务](行为规范002.lean#L601) |
| [浙江省交通建设工程质量和安全生产管理条例](原文/浙江省交通建设工程质量和安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e) | 41 | [第 3 条 · 义务](行为规范002.lean#L608) · [第 4 条 · 县级以上职责](条文补录701.lean#L170) · [第 5 条 · 义务](行为规范002.lean#L612) · [第 6 条 · 规定要求核对](条文补录1401.lean#L26) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [第 8 条 · 条件许可行为](条文补录901.lean#L129) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 义务](行为规范002.lean#L616) · [第 13 条 · 两项禁止](条文补录601.lean#L131) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [23](浙江省交通建设工程质量和安全生产管理条例.lean#L11) · [第 24 条 · 签署事项核对](条文补录3001.lean#L25) · [第 26 条 · 制定编制主体](条文补录2201.lean#L12) · [第 27 条 · 义务](行为规范002.lean#L620) · [第 28 条 · 主体权利行使](条文补录901.lean#L142) · [第 30 条 · 义务](行为规范002.lean#L624) · [第 31 条 · 分句条件义务](条文补录601.lean#L157) · [第 32 条 · 责任转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L111) · [第 34 条 · 罚款区间](数值规则.lean#L51) · [第 35 条 · 罚款区间](条文补录001.lean#L135) · [36](浙江省交通建设工程质量和安全生产管理条例.lean#L31) · [第 37 条 · 任一情形](条文补录001.lean#L153) · [第 40 条 · 制定编制主体](条文补录2201.lean#L25) |
| [浙江省产品质量监督条例](原文/浙江省产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce) | 44 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 县级以上职责](条文补录701.lean#L183) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 7 条 · 明示途径核对](条文补录2701.lean#L12) · [第 12 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 13 条 · 条件禁止](条文补录401.lean#L67) · [14](浙江省产品质量监督条例.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L170) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 21 条 · 期限余量](数值规则.lean#L64) · [第 22 条 · 数量上限](条文补录101.lean#L177) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 义务与禁止](条文补录601.lean#L196) · [32](浙江省产品质量监督条例.lean#L27) · [第 37 条 · 罚款区间](条文补录001.lean#L170) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [浙江省人口与计划生育条例](原文/浙江省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3) | 36 | [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列两项任务](条文补录1101.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 职责分工事项](条文补录801.lean#L101) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L118) · [第 13 条 · 可选办理方式](条文补录3101.lean#L82) · [第 14 条 · 义务](行为规范001.lean#L122) · [第 18 条 · 义务](行为规范001.lean#L126) · [第 19 条 · 义务](行为规范001.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 义务](行为规范001.lean#L142) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [27](浙江省人口与计划生育条例.lean#L11) · [第 28 条 · 年满周岁](条文补录101.lean#L190) · [29](浙江省人口与计划生育条例.lean#L30) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 义务](行为规范001.lean#L146) · [第 32 条 · 主体许可行为](条文补录901.lean#L155) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L26) |
| [浙江省人民代表大会代表建议、批评和意见办理的规定](原文/浙江省人民代表大会代表建议、批评和意见办理的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289) | 44 | [第 5 条 · 义务](行为规范002.lean#L631) · [第 7 条 · 义务](行为规范002.lean#L635) · [第 8 条 · 禁止](行为规范002.lean#L639) · [第 9 条 · 义务](行为规范002.lean#L643) · [第 12 条 · 过半数](条文补录101.lean#L204) · [13](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 17 条 · 义务](行为规范002.lean#L647) · [第 19 条 · 工作日数余量](条文补录001.lean#L183) · [20](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L26) · [第 21 条 · 工作日数余量](条文补录001.lean#L197) · [第 22 条 · 义务](行为规范002.lean#L651) · [第 23 条 · 义务](行为规范002.lean#L655) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 可选办理方式](条文补录3101.lean#L110) · [第 26 条 · 义务](行为规范002.lean#L659) · [第 27 条 · 义务](行为规范002.lean#L663) · [第 28 条 · 分句条件义务](条文补录601.lean#L209) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 30 条 · 通知告知要求](条文补录2401.lean#L11) · [第 31 条 · 期限余量](数值规则.lean#L78) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 33 条 · 报告报送要求](条文补录2401.lean#L24) · [第 34 条 · 义务](行为规范002.lean#L667) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 37 条 · 及时办理](条文补录1201.lean#L169) · [第 38 条 · 制定文件](条文补录1601.lean#L207) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 义务](行为规范002.lean#L671) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 44 条 · 施行日](条文补录001.lean#L212) |
| [浙江省人民代表大会代表议案处理办法](原文/浙江省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09) | 22 | [第 3 条 · 并列三项任务](条文补录1101.lean#L143) · [第 4 条 · 全部条件](条文补录001.lean#L225) · [7](浙江省人民代表大会代表议案处理办法.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L678) · [第 11 条 · 明示途径核对](条文补录2701.lean#L25) · [第 14 条 · 文件送达要求](条文补录2401.lean#L50) · [15](浙江省人民代表大会代表议案处理办法.lean#L29) · [第 16 条 · 组织职责核对](条文补录2801.lean#L117) · [第 17 条 · 数量上限](条文补录101.lean#L219) · [第 18 条 · 条件许可行为](条文补录901.lean#L168) · [第 19 条 · 义务](行为规范002.lean#L682) · [第 20 条 · 文件送达要求](条文补录2401.lean#L63) · [第 21 条 · 分句条件义务](条文补录601.lean#L235) |
| [浙江省人民代表大会常务委员会任免国家机关工作人员条例](原文/浙江省人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740) | 31 | [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [6](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 10 条 · 书面方式](条文补录1201.lean#L182) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 决定审批主体](条文补录2201.lean#L51) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L38) · [15](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 决定审批主体](条文补录2201.lean#L64) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 24 条 · 可选办理方式](条文补录3101.lean#L124) · [25](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L44) · [第 29 条 · 条件义务](条文补录401.lean#L119) |
| [浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定](原文/浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a) | 5 | [3](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L11) · [4](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L38) |
| [浙江省人民代表大会常务委员会议事规则](原文/浙江省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b) | 47 | [第 3 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 5 条 · 过半数](条文补录101.lean#L230) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 9 条 · 按时办理](条文补录1201.lean#L195) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L138) · [13](浙江省人民代表大会常务委员会议事规则.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L153) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 17 条 · 分句条件义务](条文补录601.lean#L248) · [第 19 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 24 条 · 决定审批主体](条文补录2201.lean#L90) · [第 25 条 · 可选办理方式](条文补录3101.lean#L152) · [第 27 条 · 主体许可行为](条文补录901.lean#L181) · [第 28 条 · 条件许可行为](条文补录901.lean#L194) · [第 29 条 · 条件许可行为](条文补录901.lean#L207) · [第 30 条 · 可选决策程序](条文补录3101.lean#L166) · [第 31 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 32 条 · 条件许可行为](条文补录901.lean#L220) · [33](浙江省人民代表大会常务委员会议事规则.lean#L27) · [第 34 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 36 条 · 分句条件义务](条文补录601.lean#L261) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 条件许可行为](条文补录901.lean#L233) · [第 40 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 41 条 · 主体许可行为](条文补录901.lean#L246) · [第 42 条 · 及时办理](条文补录1201.lean#L208) · [第 43 条 · 决定审批主体](条文补录2201.lean#L103) · [第 45 条 · 过半数](条文补录101.lean#L243) · [第 46 条 · 及时办理](条文补录1201.lean#L221) |
| [浙江省人民代表大会议事规则](原文/浙江省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e) | 74 | [第 4 条 · 决定审批主体](条文补录2201.lean#L116) · [第 6 条 · 比例下限](条文补录101.lean#L257) · [第 10 条 · 制定编制主体](条文补录2201.lean#L129) · [第 12 条 · 过半数](条文补录101.lean#L270) · [第 15 条 · 决定审批主体](条文补录2201.lean#L142) · [第 17 条 · 报告报送要求](条文补录2401.lean#L76) · [第 19 条 · 义务](行为规范001.lean#L160) · [第 21 条 · 制定编制主体](条文补录2201.lean#L155) · [第 22 条 · 决定审批主体](条文补录2201.lean#L168) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 义务](行为规范001.lean#L164) · [第 26 条 · 文件送达要求](条文补录2401.lean#L89) · [第 27 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L181) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 34 条 · 阶段义务](条文补录501.lean#L93) · [第 35 条 · 义务接收对象核对](条文补录2901.lean#L40) · [43](浙江省人民代表大会议事规则.lean#L11) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 52 条 · 登记备案要求](条文补录2401.lean#L102) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 56 条 · 条件义务](条文补录401.lean#L132) · [第 59 条 · 主体许可行为](条文补录901.lean#L259) · [第 60 条 · 条件义务](条文补录401.lean#L145) · [第 61 条 · 义务](行为规范001.lean#L168) · [65](浙江省人民代表大会议事规则.lean#L33) · [第 72 条 · 公告发布主体](条文补录2201.lean#L194) · [第 73 条 · 及时办理](条文补录1201.lean#L234) |
| [浙江省价格条例](原文/浙江省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 4 条 · 义务](行为规范002.lean#L689) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 8 条 · 任一情形](条文补录001.lean#L241) · [10](浙江省价格条例.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L265) · [第 17 条 · 条件禁止](条文补录401.lean#L158) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 19 条 · 数量下限](条文补录101.lean#L284) · [20](浙江省价格条例.lean#L29) · [第 21 条 · 数量上限](条文补录101.lean#L297) · [第 22 条 · 并列义务](条文补录401.lean#L171) · [第 23 条 · 义务](行为规范002.lean#L693) · [第 24 条 · 义务](行为规范002.lean#L697) · [第 25 条 · 义务](行为规范002.lean#L701) · [第 26 条 · 条件许可行为](条文补录901.lean#L272) · [第 27 条 · 义务](行为规范002.lean#L705) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 条件许可行为](条文补录901.lean#L285) · [第 31 条 · 义务](行为规范002.lean#L709) · [第 32 条 · 义务](行为规范002.lean#L713) · [第 33 条 · 条件许可行为](条文补录901.lean#L298) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L280) · [第 36 条 · 罚款区间](数值规则.lean#L91) · [第 37 条 · 任一情形](条文补录001.lean#L293) |
| [浙江省企业民主管理条例](原文/浙江省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476) | 39 | [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 5 条 · 义务](行为规范002.lean#L720) · [第 7 条 · 清单职权适用](条文补录2001.lean#L27) · [第 8 条 · 清单职权适用](条文补录2001.lean#L41) · [第 9 条 · 主体许可行为](条文补录901.lean#L311) · [第 10 条 · 数量下限](条文补录101.lean#L308) · [第 11 条 · 依规办理核对](条文补录3801.lean#L54) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 13 条 · 分项义务](条文补录301.lean#L209) · [14](浙江省企业民主管理条例.lean#L11) · [第 15 条 · 过半数](条文补录101.lean#L321) · [第 16 条 · 义务](行为规范002.lean#L724) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 19 条 · 义务](行为规范002.lean#L728) · [第 20 条 · 清单义务适用](条文补录2001.lean#L55) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 清单许可适用](条文补录2001.lean#L83) · [第 23 条 · 期限余量](数值规则.lean#L104) · [25](浙江省企业民主管理条例.lean#L28) · [第 26 条 · 清单义务适用](条文补录2001.lean#L97) · [第 27 条 · 义务](行为规范002.lean#L732) · [第 29 条 · 数量上限](条文补录101.lean#L336) · [第 30 条 · 组织实施主体](条文补录2201.lean#L207) · [第 32 条 · 及时办理](条文补录1201.lean#L247) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 条件许可行为](条文补录901.lean#L324) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [浙江省优化营商环境条例](原文/浙江省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632) | 96 | [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 4 条 · 义务](行为规范002.lean#L739) · [第 5 条 · 义务](行为规范002.lean#L743) · [第 6 条 · 义务](行为规范002.lean#L747) · [第 7 条 · 义务](行为规范002.lean#L751) · [第 10 条 · 义务](行为规范002.lean#L755) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 义务](行为规范002.lean#L759) · [16](浙江省优化营商环境条例.lean#L11) · [第 18 条 · 明示途径核对](条文补录2701.lean#L38) · [第 19 条 · 并列义务](条文补录401.lean#L184) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 并列三项任务](条文补录1101.lean#L182) · [第 22 条 · 县级以上职责](条文补录701.lean#L209) · [第 23 条 · 义务](行为规范002.lean#L763) · [第 24 条 · 义务](行为规范002.lean#L767) · [第 25 条 · 义务](行为规范002.lean#L771) · [第 27 条 · 义务](行为规范002.lean#L775) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L117) · [29](浙江省优化营商环境条例.lean#L42) · [第 30 条 · 县级以上职责](条文补录701.lean#L222) · [第 31 条 · 义务](行为规范002.lean#L779) · [第 33 条 · 条件禁止](条文补录401.lean#L197) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 35 条 · 义务](行为规范002.lean#L783) · [第 38 条 · 义务](行为规范002.lean#L787) · [第 40 条 · 义务](行为规范002.lean#L791) · [第 41 条 · 义务](行为规范002.lean#L795) · [第 42 条 · 义务](行为规范002.lean#L799) · [第 43 条 · 义务](行为规范002.lean#L803) · [第 45 条 · 义务](行为规范002.lean#L807) · [第 46 条 · 义务](行为规范002.lean#L811) · [第 47 条 · 社会公开](条文补录1201.lean#L260) · [第 48 条 · 义务](行为规范002.lean#L815) · [第 49 条 · 义务](行为规范002.lean#L819) · [第 50 条 · 并列三项任务](条文补录1101.lean#L195) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 52 条 · 义务](行为规范002.lean#L823) · [第 53 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 54 条 · 义务](行为规范002.lean#L827) · [第 55 条 · 义务](行为规范002.lean#L831) · [第 57 条 · 义务](行为规范002.lean#L835) · [第 59 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 61 条 · 义务](行为规范002.lean#L839) · [第 62 条 · 义务](行为规范002.lean#L843) · [第 63 条 · 义务](行为规范002.lean#L847) · [第 64 条 · 义务](行为规范002.lean#L851) · [第 65 条 · 义务](行为规范002.lean#L855) · [第 66 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 67 条 · 义务](行为规范002.lean#L859) · [第 68 条 · 普遍禁止](条文补录701.lean#L235) · [第 69 条 · 义务](行为规范002.lean#L863) · [第 70 条 · 义务](行为规范002.lean#L867) · [第 71 条 · 义务](行为规范002.lean#L871) · [第 72 条 · 加强工作](条文补录1701.lean#L64) · [第 73 条 · 义务](行为规范002.lean#L875) · [第 74 条 · 并列两项任务](条文补录1101.lean#L208) · [第 75 条 · 义务](行为规范002.lean#L879) · [第 76 条 · 义务](行为规范002.lean#L883) · [第 77 条 · 各级职责](条文补录701.lean#L248) · [第 78 条 · 义务](行为规范002.lean#L887) · [第 79 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 80 条 · 义务](行为规范002.lean#L891) · [第 81 条 · 义务](行为规范002.lean#L895) · [第 82 条 · 数量下限](条文补录101.lean#L349) · [第 84 条 · 县级以上职责](条文补录701.lean#L261) · [第 85 条 · 并列两项任务](条文补录1101.lean#L221) · [第 87 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 88 条 · 义务](行为规范002.lean#L899) · [第 89 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 90 条 · 义务](行为规范002.lean#L903) · [第 91 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 92 条 · 义务](行为规范002.lean#L907) · [第 93 条 · 义务](行为规范002.lean#L911) · [第 96 条 · 施行日](条文补录001.lean#L312) |
| [浙江省促进中小微企业发展条例](原文/浙江省促进中小微企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7) | 65 | [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L175) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 9 条 · 义务](行为规范001.lean#L183) · [第 10 条 · 会同职责核对](条文补录2801.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L187) · [第 12 条 · 可选办理方式](条文补录3101.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L191) · [第 14 条 · 义务](行为规范001.lean#L195) · [第 15 条 · 义务](行为规范001.lean#L199) · [第 16 条 · 义务](行为规范001.lean#L203) · [第 17 条 · 义务](行为规范001.lean#L207) · [第 18 条 · 义务](行为规范001.lean#L211) · [第 19 条 · 义务](行为规范001.lean#L215) · [第 20 条 · 义务](行为规范001.lean#L219) · [第 21 条 · 义务](行为规范001.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L227) · [第 23 条 · 义务](行为规范001.lean#L231) · [第 24 条 · 义务](行为规范001.lean#L235) · [第 25 条 · 义务](行为规范001.lean#L239) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 义务](行为规范001.lean#L243) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 30 条 · 县级以上职责](条文补录701.lean#L274) · [第 31 条 · 义务](行为规范001.lean#L247) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 36 条 · 义务](行为规范001.lean#L251) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 40 条 · 县级以上职责](条文补录701.lean#L287) · [第 41 条 · 鼓励事项](条文补录1501.lean#L166) · [第 42 条 · 义务](行为规范001.lean#L255) · [第 43 条 · 主体许可行为](条文补录901.lean#L337) · [第 44 条 · 义务](行为规范001.lean#L259) · [第 45 条 · 义务](行为规范001.lean#L263) · [46](浙江省促进中小微企业发展条例.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L267) · [第 48 条 · 阶段义务](条文补录501.lean#L132) · [第 49 条 · 鼓励事项](条文补录1501.lean#L180) · [第 50 条 · 条件许可行为](条文补录901.lean#L350) · [第 51 条 · 支持事项](条文补录1501.lean#L194) · [第 52 条 · 义务](行为规范001.lean#L271) · [第 53 条 · 义务](行为规范001.lean#L275) · [第 54 条 · 普遍禁止](条文补录701.lean#L300) · [56](浙江省促进中小微企业发展条例.lean#L29) · [第 57 条 · 会同办理](条文补录1201.lean#L273) · [第 58 条 · 规定要求核对](条文补录1401.lean#L39) · [第 59 条 · 义务](行为规范001.lean#L279) · [第 60 条 · 义务](行为规范001.lean#L283) · [第 61 条 · 义务](行为规范001.lean#L287) · [第 62 条 · 义务](行为规范001.lean#L291) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 64 条 · 义务](行为规范001.lean#L295) |
| [浙江省促进散装水泥发展和应用条例](原文/浙江省促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L245) · [第 4 条 · 义务](行为规范002.lean#L918) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 6 条 · 义务](行为规范002.lean#L922) · [第 7 条 · 义务](行为规范002.lean#L926) · [第 8 条 · 义务](行为规范002.lean#L930) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L220) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 比例下限](条文补录101.lean#L368) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 16 条 · 规定要求核对](条文补录1401.lean#L65) · [19](浙江省促进散装水泥发展和应用条例.lean#L11) · [20](浙江省促进散装水泥发展和应用条例.lean#L28) · [第 22 条 · 规定要求核对](条文补录1401.lean#L78) · [第 24 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L117) · [第 27 条 · 条件许可行为](条文补录901.lean#L363) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L26) |
| [浙江省促进科技成果转化条例](原文/浙江省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 4 条 · 义务](行为规范001.lean#L302) · [第 5 条 · 义务](行为规范001.lean#L306) · [第 6 条 · 会同办理](条文补录1201.lean#L286) · [第 7 条 · 义务](行为规范001.lean#L310) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 支持事项](条文补录1501.lean#L236) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 12 条 · 义务](行为规范001.lean#L314) · [第 13 条 · 义务](行为规范001.lean#L318) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 17 条 · 数量下限](条文补录101.lean#L382) · [第 21 条 · 义务](行为规范001.lean#L322) · [第 22 条 · 会同办理](条文补录1201.lean#L299) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L326) · [第 27 条 · 义务](行为规范001.lean#L330) · [第 28 条 · 条件许可行为](条文补录901.lean#L376) · [第 29 条 · 义务](行为规范001.lean#L334) · [第 30 条 · 义务](行为规范001.lean#L338) · [第 31 条 · 义务](行为规范001.lean#L342) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 33 条 · 义务](行为规范001.lean#L346) · [第 34 条 · 义务](行为规范001.lean#L350) · [36](浙江省促进科技成果转化条例.lean#L11) · [第 37 条 · 比例下限](条文补录101.lean#L395) · [第 39 条 · 数量下限](条文补录101.lean#L416) · [第 40 条 · 分句条件义务](条文补录601.lean#L287) · [41](浙江省促进科技成果转化条例.lean#L28) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 45 条 · 责令事项核对](条文补录2601.lean#L26) |
| [浙江省促进长三角政务服务“一网通办”规定](原文/浙江省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959) | 15 | [第 4 条 · 明确事项核对](条文补录3001.lean#L103) · [6](浙江省促进长三角政务服务“一网通办”规定.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L377) · [13](浙江省促进长三角政务服务“一网通办”规定.lean#L29) · [第 15 条 · 施行日](条文补录001.lean#L325) |
| [浙江省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3) | 66 | [2](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L357) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 10 条 · 分项义务](条文补录301.lean#L279) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [13](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L32) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 规划方案核对](条文补录1401.lean#L91) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 27 条 · 义务](行为规范001.lean#L361) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 40 条 · 支持事项](条文补录1501.lean#L250) · [第 41 条 · 支持事项](条文补录1501.lean#L264) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 54 条 · 可选决策程序](条文补录3101.lean#L236) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 58 条 · 许可条件与依据](条文补录2101.lean#L285) · [第 59 条 · 义务](行为规范001.lean#L365) · [第 60 条 · 义务](行为规范001.lean#L369) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L797) |
| [浙江省保障“最多跑一次”改革规定](原文/浙江省保障“最多跑一次”改革规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf) | 49 | [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 条件义务](条文补录401.lean#L223) · [第 8 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 9 条 · 主体许可行为](条文补录901.lean#L389) · [第 10 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [16](浙江省保障“最多跑一次”改革规定.lean#L11) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 24 条 · 可选办理方式](条文补录3101.lean#L250) · [第 25 条 · 分项义务](条文补录301.lean#L300) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 主体许可行为](条文补录901.lean#L402) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 31 条 · 义务](行为规范002.lean#L937) · [第 32 条 · 义务](行为规范002.lean#L941) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 35 条 · 义务](行为规范002.lean#L945) · [第 37 条 · 义务](行为规范002.lean#L949) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 44 条 · 罚款区间](条文补录001.lean#L338) · [第 45 条 · 罚款区间](数值规则.lean#L131) · [46](浙江省保障“最多跑一次”改革规定.lean#L28) · [第 49 条 · 施行日](条文补录001.lean#L351) |
| [浙江省全民健身条例](原文/浙江省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L324) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 义务](行为规范002.lean#L956) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范002.lean#L960) · [第 7 条 · 并列时效核对](条文补录2301.lean#L82) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 义务](行为规范002.lean#L964) · [第 10 条 · 义务](行为规范002.lean#L968) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 13 条 · 义务](行为规范002.lean#L972) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 18 条 · 义务](行为规范002.lean#L976) · [第 19 条 · 义务](行为规范002.lean#L980) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 22 条 · 征求职责核对](条文补录2801.lean#L195) · [第 23 条 · 期限余量](数值规则.lean#L144) · [第 24 条 · 义务](行为规范002.lean#L984) · [第 25 条 · 条件义务](条文补录401.lean#L314) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 27 条 · 县级以上职责](条文补录701.lean#L339) · [第 29 条 · 县级以上职责](条文补录701.lean#L352) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [31](浙江省全民健身条例.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L415) · [34](浙江省全民健身条例.lean#L40) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 义务](行为规范002.lean#L988) · [第 37 条 · 义务](行为规范002.lean#L992) · [第 38 条 · 义务](行为规范002.lean#L996) · [第 39 条 · 分句条件义务](条文补录601.lean#L300) · [第 40 条 · 并列义务](条文补录401.lean#L327) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L143) · [第 42 条 · 罚款区间](条文补录001.lean#L364) · [第 43 条 · 履职行为行政处分核对](条文补录3401.lean#L40) |
| [浙江省公共信用信息管理条例](原文/浙江省公共信用信息管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 4 条 · 义务](行为规范002.lean#L1003) · [第 6 条 · 义务](行为规范002.lean#L1007) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L811) · [10](浙江省公共信用信息管理条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L340) · [第 13 条 · 工作日数余量](条文补录001.lean#L377) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 18 条 · 义务](行为规范002.lean#L1011) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 并列义务](条文补录401.lean#L366) · [第 22 条 · 主体许可行为](条文补录901.lean#L428) · [第 23 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 清单许可适用](条文补录2001.lean#L111) · [第 27 条 · 条件义务](条文补录401.lean#L379) · [第 28 条 · 分句条件义务](条文补录601.lean#L313) · [29](浙江省公共信用信息管理条例.lean#L29) · [第 30 条 · 条件许可行为](条文补录901.lean#L441) · [第 31 条 · 期限余量](数值规则.lean#L158) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L156) · [第 34 条 · 任一情形](条文补录001.lean#L392) · [第 35 条 · 任一情形](条文补录001.lean#L414) · [第 36 条 · 施行日](条文补录001.lean#L430) |
| [浙江省公共数据条例](原文/浙江省公共数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3) | 51 | [3](浙江省公共数据条例.lean#L11) · [第 5 条 · 义务](行为规范002.lean#L1018) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范002.lean#L1022) · [第 8 条 · 义务](行为规范002.lean#L1026) · [第 9 条 · 义务](行为规范002.lean#L1030) · [第 10 条 · 义务](行为规范002.lean#L1034) · [第 11 条 · 义务](行为规范002.lean#L1038) · [第 12 条 · 任一情形](条文补录001.lean#L443) · [第 13 条 · 并列三项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范002.lean#L1042) · [第 15 条 · 并列原则核对](条文补录1401.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 条件禁止](条文补录401.lean#L405) · [第 18 条 · 义务](行为规范002.lean#L1046) · [第 19 条 · 工作日数余量](条文补录001.lean#L462) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 分句条件义务](条文补录601.lean#L326) · [24](浙江省公共数据条例.lean#L31) · [第 25 条 · 期限余量](数值规则.lean#L172) · [第 27 条 · 并列原则核对](条文补录1401.lean#L117) · [第 28 条 · 主体许可行为](条文补录901.lean#L454) · [第 29 条 · 听取职责核对](条文补录2801.lean#L208) · [第 31 条 · 义务](行为规范002.lean#L1050) · [第 32 条 · 条件许可行为](条文补录901.lean#L467) · [第 33 条 · 条件义务](条文补录401.lean#L418) · [第 34 条 · 义务](行为规范002.lean#L1054) · [第 35 条 · 主体许可行为](条文补录901.lean#L480) · [第 36 条 · 义务](行为规范002.lean#L1058) · [第 38 条 · 职责分工事项](条文补录801.lean#L191) · [第 39 条 · 分项义务](条文补录301.lean#L357) · [第 40 条 · 义务](行为规范002.lean#L1062) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 43 条 · 分句条件义务](条文补录601.lean#L339) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L169) · [第 47 条 · 列举情形之一](条文补录301.lean#L380) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L39) |
| [浙江省公共文化服务保障条例](原文/浙江省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98) | 34 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 4 条 · 义务](行为规范002.lean#L1069) · [第 5 条 · 村居委员会职责](条文补录701.lean#L365) · [第 6 条 · 义务](行为规范002.lean#L1073) · [第 7 条 · 义务](行为规范002.lean#L1077) · [第 8 条 · 并列行为核对](条文补录2301.lean#L110) · [第 9 条 · 义务](行为规范002.lean#L1081) · [10](浙江省公共文化服务保障条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L324) · [第 15 条 · 义务](行为规范002.lean#L1085) · [第 16 条 · 提前量](条文补录101.lean#L427) · [第 17 条 · 义务](行为规范002.lean#L1089) · [第 18 条 · 周期办理](条文补录1201.lean#L325) · [第 19 条 · 办理依据核对](条文补录3801.lean#L82) · [第 20 条 · 义务](行为规范002.lean#L1093) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 22 条 · 义务](行为规范002.lean#L1097) · [第 23 条 · 支持事项](条文补录1501.lean#L292) · [第 24 条 · 义务](行为规范002.lean#L1101) · [第 25 条 · 义务](行为规范002.lean#L1105) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 28 条 · 主体许可行为](条文补录901.lean#L493) · [第 29 条 · 县级以上职责](条文补录701.lean#L378) · [第 30 条 · 义务](行为规范002.lean#L1109) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L53) · [33](浙江省公共文化服务保障条例.lean#L40) · [第 34 条 · 施行日](条文补录001.lean#L477) |
| [浙江省公共法律服务条例](原文/浙江省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09) | 44 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 各级职责](条文补录701.lean#L391) · [第 11 条 · 各级职责](条文补录701.lean#L404) · [第 12 条 · 义务](行为规范003.lean#L16) · [第 13 条 · 并列三项任务](条文补录1101.lean#L247) · [第 14 条 · 义务](行为规范003.lean#L20) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L337) · [第 16 条 · 义务](行为规范003.lean#L24) · [17](浙江省公共法律服务条例.lean#L11) · [18](浙江省公共法律服务条例.lean#L27) · [第 19 条 · 义务](行为规范003.lean#L28) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 21 条 · 义务](行为规范003.lean#L32) · [第 22 条 · 义务](行为规范003.lean#L36) · [第 23 条 · 并列四项任务](条文补录1101.lean#L260) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 25 条 · 义务](行为规范003.lean#L40) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 28 条 · 鼓励事项](条文补录1501.lean#L334) · [第 29 条 · 义务](行为规范003.lean#L44) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 31 条 · 可选办理方式](条文补录3101.lean#L278) · [第 32 条 · 办理管理主体](条文补录2201.lean#L220) · [第 33 条 · 义务](行为规范003.lean#L48) · [第 34 条 · 义务](行为规范003.lean#L52) · [第 35 条 · 义务](行为规范003.lean#L56) · [第 36 条 · 并列两项任务](条文补录1101.lean#L273) · [第 37 条 · 县级以上职责](条文补录701.lean#L417) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 39 条 · 许可条件与依据](条文补录2101.lean#L363) · [第 40 条 · 义务](行为规范003.lean#L60) · [第 41 条 · 义务](行为规范003.lean#L64) · [第 44 条 · 施行日](条文补录001.lean#L490) |
| [浙江省公安机关警务辅助人员条例](原文/浙江省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 9 条 · 义务](行为规范003.lean#L75) · [第 10 条 · 并列行为核对](条文补录2301.lean#L124) · [第 11 条 · 登记备案要求](条文补录2401.lean#L115) · [第 12 条 · 全部条件](条文补录001.lean#L503) · [13](浙江省公安机关警务辅助人员条例.lean#L11) · [第 15 条 · 任一情形](条文补录001.lean#L523) · [第 16 条 · 义务](行为规范003.lean#L79) · [第 17 条 · 分句条件义务](条文补录601.lean#L365) · [第 23 条 · 禁止行为](条文补录001.lean#L541) · [第 24 条 · 义务](行为规范003.lean#L83) · [第 25 条 · 义务](行为规范003.lean#L87) · [第 26 条 · 义务](行为规范003.lean#L91) · [第 27 条 · 并列义务](条文补录401.lean#L444) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 31 条 · 分句条件义务](条文补录601.lean#L378) · [第 32 条 · 义务](行为规范003.lean#L95) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L99) · [第 36 条 · 义务](行为规范003.lean#L103) · [39](浙江省公安机关警务辅助人员条例.lean#L34) · [第 40 条 · 及时办理](条文补录1201.lean#L338) · [第 41 条 · 任一情形](条文补录001.lean#L562) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L195) · [第 46 条 · 施行日](条文补录001.lean#L581) |
| [浙江省公益林和森林公园条例](原文/浙江省公益林和森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L422) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 并列行为核对](条文补录2301.lean#L138) · [第 7 条 · 分句条件义务](条文补录601.lean#L391) · [第 8 条 · 登记备案要求](条文补录2401.lean#L128) · [第 9 条 · 并列义务](条文补录401.lean#L457) · [10](浙江省公益林和森林公园条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L110) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 条件义务](条文补录401.lean#L470) · [第 14 条 · 列举情形之一](条文补录301.lean#L440) · [第 16 条 · 义务](行为规范003.lean#L114) · [第 17 条 · 普遍禁止](条文补录701.lean#L430) · [第 18 条 · 鼓励事项](条文补录1501.lean#L348) · [第 19 条 · 分项义务](条文补录301.lean#L462) · [第 20 条 · 期限余量](数值规则.lean#L186) · [第 21 条 · 数量下限](条文补录101.lean#L441) · [第 22 条 · 规划方案核对](条文补录1401.lean#L156) · [第 23 条 · 分项禁止](条文补录301.lean#L482) · [第 24 条 · 义务](行为规范003.lean#L118) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L208) · [26](浙江省公益林和森林公园条例.lean#L30) · [第 27 条 · 任一情形](条文补录001.lean#L594) |
| [浙江省公路条例](原文/浙江省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L501) · [第 3 条 · 义务](行为规范003.lean#L125) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 义务](行为规范003.lean#L129) · [第 6 条 · 义务](行为规范003.lean#L133) · [第 7 条 · 并列两项任务](条文补录1101.lean#L286) · [第 8 条 · 义务](行为规范003.lean#L137) · [第 9 条 · 直接负责事项](条文补录801.lean#L266) · [第 11 条 · 标准规范核对](条文补录1401.lean#L169) · [12](浙江省公路条例.lean#L11) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L168) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 15 条 · 标准规范核对](条文补录1401.lean#L182) · [第 16 条 · 条件义务](条文补录401.lean#L483) · [第 17 条 · 义务](行为规范003.lean#L141) · [第 18 条 · 周期办理](条文补录1201.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L496) · [第 20 条 · 数量下限](条文补录101.lean#L453) · [第 21 条 · 县级以上职责](条文补录701.lean#L443) · [第 22 条 · 鼓励事项](条文补录1501.lean#L362) · [第 23 条 · 禁止](行为规范003.lean#L145) · [第 24 条 · 义务](行为规范003.lean#L149) · [第 25 条 · 义务](行为规范003.lean#L153) · [第 26 条 · 数量下限](条文补录101.lean#L465) · [27](浙江省公路条例.lean#L32) · [第 28 条 · 阶段义务](条文补录501.lean#L171) · [第 29 条 · 禁止](行为规范003.lean#L157) · [第 30 条 · 条件义务](条文补录401.lean#L509) · [第 31 条 · 条件义务](条文补录401.lean#L522) · [第 32 条 · 分句条件义务](条文补录601.lean#L417) · [第 33 条 · 义务](行为规范003.lean#L161) · [第 34 条 · 征求职责核对](条文补录2801.lean#L247) · [第 35 条 · 县级以上职责](条文补录701.lean#L456) · [第 38 条 · 并列义务](条文补录401.lean#L535) · [第 39 条 · 条件下的义务与禁止](条文补录601.lean#L430) · [第 40 条 · 日数余量](条文补录001.lean#L612) · [第 43 条 · 及时办理](条文补录1201.lean#L364) · [第 44 条 · 义务](行为规范003.lean#L165) · [第 45 条 · 条件义务](条文补录401.lean#L548) · [第 46 条 · 条件义务](条文补录401.lean#L561) · [第 47 条 · 阶段义务](条文补录501.lean#L184) · [第 48 条 · 禁止行为](条文补录001.lean#L629) · [第 49 条 · 免费办理](条文补录1201.lean#L377) · [第 50 条 · 及时办理](条文补录1201.lean#L390) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L221) · [第 52 条 · 罚款区间](条文补录001.lean#L647) · [第 53 条 · 期限余量](数值规则.lean#L202) · [第 54 条 · 罚款上限](条文补录101.lean#L477) · [第 55 条 · 罚款区间](条文补录001.lean#L660) · [第 56 条 · 罚款上限](条文补录101.lean#L488) · [第 57 条 · 罚款区间](条文补录001.lean#L674) · [第 58 条 · 罚款区间](条文补录001.lean#L687) · [第 59 条 · 责令事项核对](条文补录2601.lean#L40) · [第 60 条 · 条件义务](条文补录401.lean#L574) |
| [浙江省军人军属权益保障条例](原文/浙江省军人军属权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b) | 28 | [第 2 条 · 依规办理核对](条文补录3801.lean#L96) · [第 4 条 · 义务](行为规范001.lean#L376) · [第 6 条 · 条件义务](条文补录401.lean#L587) · [8](浙江省军人军属权益保障条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L380) · [第 11 条 · 制定编制主体](条文补录2201.lean#L233) · [第 12 条 · 义务](行为规范001.lean#L384) · [第 13 条 · 鼓励事项](条文补录1501.lean#L376) · [16](浙江省军人军属权益保障条例.lean#L27) · [第 18 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 19 条 · 明示途径核对](条文补录2701.lean#L90) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [第 22 条 · 义务](行为规范001.lean#L388) · [第 23 条 · 明示途径核对](条文补录2701.lean#L103) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L138) |
| [浙江省农业机械化促进条例](原文/浙江省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6) | 45 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 义务](行为规范003.lean#L172) · [第 4 条 · 县级以上职责](条文补录701.lean#L469) · [第 5 条 · 义务](行为规范003.lean#L176) · [6](浙江省农业机械化促进条例.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L506) · [第 8 条 · 条件许可行为](条文补录901.lean#L519) · [第 9 条 · 条件许可行为](条文补录901.lean#L532) · [第 10 条 · 明示途径核对](条文补录2701.lean#L116) · [第 11 条 · 义务](行为规范003.lean#L180) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 13 条 · 县级以上职责](条文补录701.lean#L482) · [第 15 条 · 义务](行为规范003.lean#L184) · [第 16 条 · 义务](行为规范003.lean#L188) · [第 17 条 · 县级以上职责](条文补录701.lean#L495) · [第 18 条 · 义务](行为规范003.lean#L192) · [第 19 条 · 义务](行为规范003.lean#L196) · [第 20 条 · 义务](行为规范003.lean#L200) · [第 21 条 · 义务](行为规范003.lean#L204) · [22](浙江省农业机械化促进条例.lean#L40) · [第 23 条 · 义务](行为规范003.lean#L208) · [第 24 条 · 义务](行为规范003.lean#L212) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 26 条 · 数量下限](条文补录101.lean#L499) · [第 27 条 · 分句条件义务](条文补录601.lean#L443) · [第 29 条 · 条件义务](条文补录401.lean#L613) · [第 31 条 · 期限余量](数值规则.lean#L222) · [第 32 条 · 周期办理](条文补录1201.lean#L416) · [第 33 条 · 书面方式](条文补录1201.lean#L429) · [第 34 条 · 义务](行为规范003.lean#L216) · [第 35 条 · 义务](行为规范003.lean#L220) · [第 36 条 · 义务](行为规范003.lean#L224) · [第 37 条 · 义务](行为规范003.lean#L228) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L376) · [第 39 条 · 许可条件与方式](条文补录2101.lean#L389) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 41 条 · 义务](行为规范003.lean#L232) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L234) · [第 43 条 · 任一情形](条文补录001.lean#L700) |
| [浙江省农产品质量安全规定](原文/浙江省农产品质量安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 义务](行为规范003.lean#L239) · [第 6 条 · 义务](行为规范003.lean#L243) · [第 7 条 · 义务](行为规范003.lean#L247) · [第 8 条 · 并列两项任务](条文补录1101.lean#L299) · [第 9 条 · 并列两项任务](条文补录1101.lean#L312) · [第 10 条 · 会同办理](条文补录1201.lean#L442) · [第 11 条 · 县级以上职责](条文补录701.lean#L508) · [第 12 条 · 义务](行为规范003.lean#L251) · [第 13 条 · 条件禁止](条文补录401.lean#L626) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 15 条 · 数量下限](条文补录101.lean#L512) · [16](浙江省农产品质量安全规定.lean#L11) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L521) · [第 19 条 · 条件义务](条文补录401.lean#L639) · [第 20 条 · 分句条件禁止](条文补录601.lean#L456) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 22 条 · 义务](行为规范003.lean#L255) · [第 23 条 · 会同办理](条文补录1201.lean#L455) · [24](浙江省农产品质量安全规定.lean#L39) · [第 25 条 · 条件许可行为](条文补录901.lean#L545) · [第 26 条 · 义务](行为规范003.lean#L259) · [第 27 条 · 条件许可行为](条文补录901.lean#L558) · [第 28 条 · 罚款区间](条文补录001.lean#L717) · [第 29 条 · 罚款区间](条文补录001.lean#L731) · [第 30 条 · 罚款区间](条文补录001.lean#L744) · [第 31 条 · 罚款区间](条文补录001.lean#L757) · [第 32 条 · 罚款区间](数值规则.lean#L236) · [第 33 条 · 罚款区间](条文补录001.lean#L770) · [第 34 条 · 罚款区间](条文补录001.lean#L783) · [第 35 条 · 任一情形](条文补录001.lean#L796) |
| [浙江省农作物病虫害防治条例](原文/浙江省农作物病虫害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5) | 31 | [第 4 条 · 义务](行为规范003.lean#L266) · [第 7 条 · 义务](行为规范003.lean#L270) · [8](浙江省农作物病虫害防治条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L274) · [第 10 条 · 义务](行为规范003.lean#L278) · [第 11 条 · 义务](行为规范003.lean#L282) · [第 12 条 · 义务](行为规范003.lean#L286) · [第 13 条 · 义务](行为规范003.lean#L290) · [第 14 条 · 义务](行为规范003.lean#L294) · [第 15 条 · 义务](行为规范003.lean#L298) · [16](浙江省农作物病虫害防治条例.lean#L25) · [第 18 条 · 义务](行为规范003.lean#L302) · [第 19 条 · 义务](行为规范003.lean#L306) · [第 21 条 · 义务](行为规范003.lean#L310) · [第 23 条 · 义务](行为规范003.lean#L314) · [第 24 条 · 义务](行为规范003.lean#L318) · [第 28 条 · 义务](行为规范003.lean#L322) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L247) · [第 30 条 · 罚款区间](数值规则.lean#L249) · [第 31 条 · 施行日](条文补录001.lean#L816) |
| [浙江省农村集体资产管理条例](原文/浙江省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce) | 53 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 5 条 · 并列三项任务](条文补录1101.lean#L325) · [第 6 条 · 义务](行为规范003.lean#L329) · [第 7 条 · 县级以上职责](条文补录701.lean#L534) · [第 9 条 · 义务](行为规范003.lean#L333) · [第 11 条 · 比例下限](条文补录101.lean#L530) · [第 12 条 · 义务](行为规范003.lean#L337) · [第 15 条 · 逐年办理](条文补录1201.lean#L468) · [第 16 条 · 普遍禁止](条文补录701.lean#L547) · [第 17 条 · 比例下限](条文补录101.lean#L545) · [第 18 条 · 义务](行为规范003.lean#L341) · [第 20 条 · 数量下限](条文补录101.lean#L569) · [第 21 条 · 义务](行为规范003.lean#L345) · [第 23 条 · 义务](行为规范003.lean#L349) · [第 24 条 · 主体许可行为](条文补录901.lean#L571) · [第 25 条 · 期限余量](数值规则.lean#L262) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L402) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 28 条 · 工作日数余量](条文补录001.lean#L829) · [第 29 条 · 办理管理主体](条文补录2201.lean#L246) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L260) · [第 31 条 · 及时办理](条文补录1201.lean#L481) · [32](浙江省农村集体资产管理条例.lean#L11) · [33](浙江省农村集体资产管理条例.lean#L27) · [第 34 条 · 义务](行为规范003.lean#L353) · [第 36 条 · 任一情形](条文补录001.lean#L844) · [第 37 条 · 数量下限](条文补录101.lean#L580) · [第 38 条 · 县级以上职责](条文补录701.lean#L560) · [第 40 条 · 义务](行为规范003.lean#L357) · [第 41 条 · 义务](行为规范003.lean#L361) · [第 42 条 · 义务](行为规范003.lean#L365) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L273) · [第 46 条 · 罚款区间](条文补录001.lean#L862) · [第 47 条 · 罚款区间](条文补录001.lean#L876) · [第 48 条 · 罚款区间](条文补录001.lean#L889) · [第 49 条 · 罚款区间](条文补录001.lean#L902) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L54) |
| [浙江省农民专业合作社条例](原文/浙江省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6) | 24 | [第 4 条 · 普遍禁止](条文补录701.lean#L573) · [第 5 条 · 义务](行为规范003.lean#L372) · [第 6 条 · 全部条件](条文补录001.lean#L915) · [第 7 条 · 分项义务](条文补录301.lean#L535) · [第 8 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 9 条 · 阶段义务](条文补录501.lean#L197) · [第 10 条 · 期限余量](数值规则.lean#L277) · [第 12 条 · 分句条件义务](条文补录601.lean#L482) · [13](浙江省农民专业合作社条例.lean#L11) · [第 14 条 · 数量下限](条文补录101.lean#L594) · [第 15 条 · 清单职权适用](条文补录2001.lean#L125) · [第 16 条 · 条件义务](条文补录401.lean#L652) · [第 17 条 · 可选办理方式](条文补录3101.lean#L292) · [19](浙江省农民专业合作社条例.lean#L31) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 报告报送要求](条文补录2401.lean#L141) · [第 23 条 · 条件义务](条文补录401.lean#L665) |
| [浙江省动物防疫条例](原文/浙江省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L567) · [4](浙江省动物防疫条例.lean#L11) · [第 5 条 · 义务](行为规范003.lean#L379) · [第 6 条 · 义务](行为规范003.lean#L383) · [第 7 条 · 义务](行为规范003.lean#L387) · [第 8 条 · 义务](行为规范003.lean#L391) · [第 12 条 · 义务](行为规范003.lean#L395) · [第 13 条 · 工作日数余量](条文补录001.lean#L934) · [第 15 条 · 分句条件义务](条文补录601.lean#L495) · [第 17 条 · 阶段义务](条文补录501.lean#L210) · [第 18 条 · 义务](行为规范003.lean#L399) · [19](浙江省动物防疫条例.lean#L40) · [第 21 条 · 并列义务](条文补录401.lean#L678) · [第 24 条 · 义务](行为规范003.lean#L403) · [第 25 条 · 并列行为核对](条文补录2301.lean#L152) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 29 条 · 义务](行为规范003.lean#L407) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L286) · [第 31 条 · 罚款区间](条文补录001.lean#L948) · [第 32 条 · 罚款区间](条文补录001.lean#L961) · [第 33 条 · 罚款区间](数值规则.lean#L290) · [第 34 条 · 罚款区间](条文补录001.lean#L974) · [第 35 条 · 罚款区间](条文补录001.lean#L987) · [第 36 条 · 罚款区间](条文补录001.lean#L1001) · [第 37 条 · 罚款区间](条文补录001.lean#L1014) · [第 39 条 · 施行日](条文补录001.lean#L1030) |
| [浙江省劳动人事争议调解仲裁条例](原文/浙江省劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e) | 48 | [第 5 条 · 义务](行为规范003.lean#L414) · [第 6 条 · 义务](行为规范003.lean#L418) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L586) · [第 8 条 · 分项义务](条文补录301.lean#L583) · [第 10 条 · 期限余量](数值规则.lean#L303) · [第 11 条 · 条件许可行为](条文补录901.lean#L584) · [第 13 条 · 分项义务](条文补录301.lean#L602) · [第 16 条 · 公示公开要求](条文补录2401.lean#L154) · [第 17 条 · 直接负责事项](条文补录801.lean#L296) · [第 19 条 · 分句条件义务](条文补录601.lean#L508) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 日数余量](条文补录001.lean#L1043) · [第 22 条 · 分句条件义务](条文补录601.lean#L521) · [第 23 条 · 分句条件义务](条文补录601.lean#L534) · [第 25 条 · 分句条件义务](条文补录601.lean#L547) · [第 26 条 · 条件许可行为](条文补录901.lean#L597) · [第 28 条 · 数量下限](条文补录101.lean#L607) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L152) · [30](浙江省劳动人事争议调解仲裁条例.lean#L11) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 33 条 · 条件义务](条文补录401.lean#L704) · [第 34 条 · 分项义务](条文补录301.lean#L623) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 38 条 · 义务](行为规范003.lean#L422) · [第 39 条 · 日数余量](条文补录001.lean#L1057) · [40](浙江省劳动人事争议调解仲裁条例.lean#L34) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 44 条 · 任一情形](条文补录001.lean#L1075) · [第 46 条 · 任一情形](条文补录001.lean#L1091) |
| [浙江省劳动保障监察条例](原文/浙江省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a) | 42 | [第 3 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 4 条 · 义务](行为规范003.lean#L429) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 主体许可行为](条文补录901.lean#L610) · [第 10 条 · 办理程度核对](条文补录2501.lean#L117) · [第 11 条 · 分句条件义务](条文补录601.lean#L560) · [第 12 条 · 未满周岁](条文补录101.lean#L619) · [第 13 条 · 条件义务](条文补录401.lean#L730) · [第 15 条 · 义务](行为规范003.lean#L433) · [第 16 条 · 阶段义务](条文补录501.lean#L223) · [第 17 条 · 条件权利行使](条文补录901.lean#L623) · [第 18 条 · 义务](行为规范003.lean#L437) · [第 19 条 · 鼓励事项](条文补录1501.lean#L404) · [第 20 条 · 数量上限](条文补录101.lean#L644) · [第 22 条 · 任一情形](条文补录001.lean#L1109) · [第 23 条 · 期限余量](数值规则.lean#L317) · [第 24 条 · 数量下限](条文补录101.lean#L655) · [第 25 条 · 如实提供](条文补录1201.lean#L520) · [26](浙江省劳动保障监察条例.lean#L11) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 29 条 · 日数余量](条文补录001.lean#L1125) · [第 30 条 · 工作日数余量](条文补录001.lean#L1138) · [31](浙江省劳动保障监察条例.lean#L27) · [第 32 条 · 工作日数余量](条文补录001.lean#L1153) · [第 33 条 · 义务](行为规范003.lean#L441) · [第 34 条 · 制定编制主体](条文补录2201.lean#L259) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 36 条 · 任一情形](条文补录001.lean#L1168) · [第 37 条 · 任一情形](条文补录001.lean#L1184) |
| [浙江省医疗保障条例](原文/浙江省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L642) · [第 4 条 · 义务](行为规范003.lean#L448) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L599) · [第 7 条 · 义务](行为规范003.lean#L452) · [第 10 条 · 参加职责核对](条文补录2801.lean#L260) · [第 13 条 · 主体许可行为](条文补录901.lean#L636) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 支持事项](条文补录1501.lean#L418) · [第 16 条 · 义务](行为规范003.lean#L456) · [第 19 条 · 条件义务](条文补录401.lean#L743) · [第 20 条 · 义务](行为规范003.lean#L460) · [第 21 条 · 条件许可行为](条文补录901.lean#L649) · [第 22 条 · 制定编制主体](条文补录2201.lean#L272) · [第 24 条 · 制定编制主体](条文补录2201.lean#L285) · [第 25 条 · 分句条件义务](条文补录601.lean#L573) · [第 27 条 · 县级以上职责](条文补录701.lean#L612) · [第 28 条 · 义务](行为规范003.lean#L464) · [30](浙江省医疗保障条例.lean#L11) · [31](浙江省医疗保障条例.lean#L37) · [第 32 条 · 县级以上职责](条文补录701.lean#L625) · [第 35 条 · 义务](行为规范003.lean#L468) · [第 36 条 · 义务](行为规范003.lean#L472) · [第 37 条 · 阶段义务](条文补录501.lean#L236) · [第 38 条 · 义务](行为规范003.lean#L476) · [第 39 条 · 义务](行为规范003.lean#L480) · [第 41 条 · 义务](行为规范003.lean#L484) · [第 42 条 · 条件义务](条文补录401.lean#L756) · [第 43 条 · 义务](行为规范003.lean#L488) · [第 45 条 · 义务](行为规范003.lean#L492) · [第 46 条 · 义务](行为规范003.lean#L496) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 48 条 · 义务](行为规范003.lean#L500) · [第 50 条 · 可选决策程序](条文补录3101.lean#L306) · [第 51 条 · 义务](行为规范003.lean#L504) · [第 52 条 · 义务](行为规范003.lean#L508) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L325) · [第 55 条 · 罚款区间](数值规则.lean#L330) · [第 57 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 59 条 · 施行日](条文补录001.lean#L1202) |
| [浙江省华侨捐赠条例](原文/浙江省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7) | 24 | [第 3 条 · 规定要求核对](条文补录1401.lean#L195) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [6](浙江省华侨捐赠条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L586) · [第 13 条 · 分句条件义务](条文补录601.lean#L599) · [第 14 条 · 条件义务](条文补录401.lean#L769) · [第 16 条 · 规划方案核对](条文补录1401.lean#L208) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 18 条 · 报告报送要求](条文补录2401.lean#L167) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L363) · [20](浙江省华侨捐赠条例.lean#L28) · [第 21 条 · 罚款区间](数值规则.lean#L343) · [第 22 条 · 办理管理主体](条文补录2201.lean#L298) |
| [浙江省华侨权益保护条例](原文/浙江省华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887) | 35 | [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 5 条 · 义务](行为规范003.lean#L515) · [第 7 条 · 主体许可行为](条文补录901.lean#L662) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L320) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L881) · [14](浙江省华侨权益保护条例.lean#L11) · [第 16 条 · 支持事项](条文补录1501.lean#L432) · [17](浙江省华侨权益保护条例.lean#L31) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 22 条 · 阶段禁止](条文补录501.lean#L249) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 24 条 · 条件许可行为](条文补录901.lean#L675) · [第 26 条 · 并列依据核对](条文补录2301.lean#L166) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 28 条 · 普遍禁止](条文补录701.lean#L638) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L362) · [第 31 条 · 可选办理方式](条文补录3101.lean#L376) · [第 32 条 · 期限余量](数值规则.lean#L357) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 35 条 · 施行日](条文补录001.lean#L1215) |
| [浙江省南麂列岛国家级海洋自然保护区管理条例](原文/浙江省南麂列岛国家级海洋自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690) | 24 | [2](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L782) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [5](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L31) · [第 7 条 · 组织实施主体](条文补录2201.lean#L311) · [第 8 条 · 条件义务](条文补录401.lean#L795) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 13 条 · 登记备案要求](条文补录2401.lean#L180) · [第 14 条 · 义务](行为规范003.lean#L522) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 16 条 · 义务](行为规范003.lean#L526) · [第 17 条 · 分句条件义务](条文补录601.lean#L625) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 19 条 · 办理管理主体](条文补录2201.lean#L324) · [第 20 条 · 任一情形](条文补录001.lean#L1228) · [第 21 条 · 法律行政法规转致](条文补录1001.lean#L338) · [第 22 条 · 罚款区间](数值规则.lean#L373) · [第 23 条 · 罚款区间](条文补录001.lean#L1244) |
| [浙江省历史文化名城名镇名村保护条例](原文/浙江省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126) | 52 | [第 5 条 · 县级以上职责](条文补录701.lean#L651) · [第 7 条 · 义务](行为规范003.lean#L533) · [第 8 条 · 各级职责](条文补录701.lean#L664) · [10](浙江省历史文化名城名镇名村保护条例.lean#L11) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L95) · [第 13 条 · 报告报送要求](条文补录2401.lean#L193) · [第 15 条 · 会同办理](条文补录1201.lean#L533) · [第 16 条 · 日数余量](条文补录001.lean#L1257) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 19 条 · 数量下限](条文补录101.lean#L667) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 义务](行为规范003.lean#L537) · [第 22 条 · 期限余量](数值规则.lean#L386) · [27](浙江省历史文化名城名镇名村保护条例.lean#L37) · [第 28 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 29 条 · 数量下限](条文补录101.lean#L680) · [第 30 条 · 条件义务](条文补录401.lean#L808) · [第 33 条 · 义务](行为规范003.lean#L541) · [第 34 条 · 并列行为核对](条文补录2301.lean#L180) · [第 36 条 · 会同办理](条文补录1201.lean#L546) · [第 39 条 · 鼓励事项](条文补录1501.lean#L446) · [第 41 条 · 条件义务](条文补录401.lean#L821) · [第 42 条 · 周期办理](条文补录1201.lean#L559) · [第 43 条 · 阶段义务](条文补录501.lean#L275) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L351) · [第 46 条 · 罚款区间](条文补录001.lean#L1271) · [第 47 条 · 罚款区间](条文补录001.lean#L1288) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 50 条 · 任一情形](条文补录001.lean#L1301) |
| [浙江省县、乡两级人民代表大会代表选举实施细则](原文/浙江省县、乡两级人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5) | 62 | [第 8 条 · 条件许可行为](条文补录901.lean#L688) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 11 条 · 条件许可行为](条文补录901.lean#L701) · [第 12 条 · 条件义务](条文补录401.lean#L834) · [第 13 条 · 分项义务](条文补录301.lean#L658) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 15 条 · 数量上限](条文补录101.lean#L692) · [第 16 条 · 决定审批主体](条文补录2201.lean#L337) · [第 17 条 · 期限余量](数值规则.lean#L400) · [20](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L11) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 25 条 · 年满周岁](条文补录101.lean#L706) · [29](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L32) · [第 33 条 · 日数余量](条文补录001.lean#L1318) · [第 34 条 · 条件义务](条文补录401.lean#L847) · [第 35 条 · 义务与禁止](条文补录601.lean#L651) · [第 36 条 · 公告发布主体](条文补录2201.lean#L350) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 39 条 · 普遍禁止](条文补录701.lean#L677) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 41 条 · 分句条件义务](条文补录601.lean#L664) · [第 43 条 · 数量上限](条文补录101.lean#L717) · [第 46 条 · 普遍禁止](条文补录701.lean#L690) · [第 47 条 · 立即办理](条文补录1201.lean#L572) · [第 48 条 · 过半数](条文补录101.lean#L732) · [第 51 条 · 条件义务](条文补录401.lean#L860) · [第 53 条 · 禁止](行为规范003.lean#L548) · [第 54 条 · 行使条件与完整事项](条文补录2101.lean#L454) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L116) · [第 56 条 · 过半数](条文补录101.lean#L747) · [第 57 条 · 条件义务](条文补录401.lean#L873) · [第 59 条 · 数量下限](条文补录101.lean#L761) · [第 61 条 · 及时办理](条文补录1201.lean#L585) |
| [浙江省县级以上人民政府行政执法监督条例](原文/浙江省县级以上人民政府行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca) | 25 | [2](浙江省县级以上人民政府行政执法监督条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 7 条 · 义务](行为规范003.lean#L555) · [第 8 条 · 义务](行为规范003.lean#L559) · [9](浙江省县级以上人民政府行政执法监督条例.lean#L50) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 11 条 · 义务](行为规范003.lean#L563) · [第 12 条 · 义务](行为规范003.lean#L567) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 14 条 · 义务](行为规范003.lean#L571) · [第 15 条 · 如实提供](条文补录1201.lean#L598) · [第 17 条 · 日数余量](条文补录001.lean#L1332) · [第 18 条 · 期限余量](数值规则.lean#L414) · [第 19 条 · 义务](行为规范003.lean#L575) · [第 20 条 · 任一情形](条文补录001.lean#L1346) · [第 21 条 · 任一情形](条文补录001.lean#L1368) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L220) |
| [浙江省反不正当竞争条例](原文/浙江省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538) | 32 | [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 4 条 · 县级以上职责](条文补录701.lean#L703) · [第 5 条 · 义务](行为规范003.lean#L582) · [第 6 条 · 义务](行为规范003.lean#L586) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 义务](行为规范003.lean#L590) · [第 10 条 · 普遍禁止](条文补录701.lean#L716) · [11](浙江省反不正当竞争条例.lean#L11) · [第 12 条 · 任一情形](条文补录001.lean#L1385) · [13](浙江省反不正当竞争条例.lean#L48) · [第 18 条 · 义务](行为规范003.lean#L594) · [第 19 条 · 义务](行为规范003.lean#L598) · [第 21 条 · 规定要求核对](条文补录1401.lean#L221) · [第 22 条 · 如实提供](条文补录1201.lean#L611) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 条件义务](条文补录401.lean#L886) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L364) · [第 27 条 · 罚款区间](条文补录001.lean#L1404) · [第 28 条 · 罚款区间](数值规则.lean#L428) · [第 29 条 · 罚款区间](条文补录001.lean#L1418) · [第 30 条 · 罚款区间](条文补录001.lean#L1431) · [第 31 条 · 任一情形](条文补录001.lean#L1444) |
| [浙江省反走私综合治理规定](原文/浙江省反走私综合治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L683) · [第 3 条 · 义务](行为规范003.lean#L605) · [第 4 条 · 义务](行为规范003.lean#L609) · [第 7 条 · 义务](行为规范003.lean#L613) · [第 8 条 · 数量下限](条文补录101.lean#L774) · [第 9 条 · 工作日数余量](条文补录001.lean#L1463) · [10](浙江省反走私综合治理规定.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L899) · [第 17 条 · 罚款区间](数值规则.lean#L441) · [18](浙江省反走私综合治理规定.lean#L36) · [第 19 条 · 任一情形](条文补录001.lean#L1478) · [第 20 条 · 施行日](条文补录001.lean#L1496) |
| [浙江省发展规划条例](原文/浙江省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L699) · [第 5 条 · 义务](行为规范003.lean#L620) · [第 6 条 · 义务](行为规范003.lean#L624) · [第 7 条 · 制定编制主体](条文补录2201.lean#L363) · [第 9 条 · 义务](行为规范003.lean#L628) · [第 10 条 · 明确事项核对](条文补录3001.lean#L129) · [13](浙江省发展规划条例.lean#L11) · [第 14 条 · 分句条件禁止](条文补录601.lean#L703) · [第 15 条 · 明确事项核对](条文补录3001.lean#L142) · [第 16 条 · 征求职责核对](条文补录2801.lean#L273) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L389) · [第 19 条 · 阶段义务](条文补录501.lean#L288) · [第 20 条 · 义务](行为规范003.lean#L632) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 22 条 · 阶段义务](条文补录501.lean#L301) · [第 23 条 · 期限余量](数值规则.lean#L455) · [第 24 条 · 分项义务](条文补录301.lean#L716) · [第 26 条 · 义务](行为规范003.lean#L636) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 29 条 · 直接负责事项](条文补录801.lean#L356) · [第 30 条 · 义务](行为规范003.lean#L640) · [第 31 条 · 义务](行为规范003.lean#L644) · [第 32 条 · 规划方案核对](条文补录1401.lean#L234) · [第 33 条 · 组织实施主体](条文补录2201.lean#L376) · [第 34 条 · 义务](行为规范003.lean#L648) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 37 条 · 组织职责核对](条文补录2801.lean#L286) · [第 38 条 · 登记备案要求](条文补录2401.lean#L206) · [第 39 条 · 逐年办理](条文补录1201.lean#L624) · [第 40 条 · 义务](行为规范003.lean#L652) · [第 41 条 · 职责分工事项](条文补录801.lean#L371) · [43](浙江省发展规划条例.lean#L33) · [第 45 条 · 施行日](条文补录001.lean#L1509) |
| [浙江省可再生能源开发利用促进条例](原文/浙江省可再生能源开发利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L733) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 4 条 · 义务](行为规范003.lean#L659) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L729) · [第 6 条 · 义务](行为规范003.lean#L663) · [7](浙江省可再生能源开发利用促进条例.lean#L11) · [第 9 条 · 县级以上职责](条文补录701.lean#L742) · [第 10 条 · 阶段禁止](条文补录501.lean#L314) · [第 17 条 · 义务](行为规范003.lean#L667) · [第 18 条 · 义务](行为规范003.lean#L671) · [第 19 条 · 义务](行为规范003.lean#L675) · [第 20 条 · 义务](行为规范003.lean#L679) · [第 21 条 · 义务](行为规范003.lean#L683) · [第 22 条 · 鼓励事项](条文补录1501.lean#L460) · [第 23 条 · 义务](行为规范003.lean#L687) · [第 24 条 · 义务](行为规范003.lean#L691) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 26 条 · 鼓励事项](条文补录1501.lean#L474) · [31](浙江省可再生能源开发利用促进条例.lean#L29) · [第 32 条 · 条件许可行为](条文补录901.lean#L714) · [第 33 条 · 条件许可行为](条文补录901.lean#L727) · [第 34 条 · 条件义务](条文补录401.lean#L912) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L377) · [第 39 条 · 任一情形](条文补录001.lean#L1522) |
| [浙江省台湾同胞投资保障条例](原文/浙江省台湾同胞投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e) | 30 | [第 2 条 · 条件授权分支核对](条文补录3701.lean#L236) · [第 3 条 · 义务](行为规范003.lean#L698) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L480) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 9 条 · 政策表述与资格](条文补录1901.lean#L937) · [第 10 条 · 鼓励事项](条文补录1501.lean#L488) · [12](浙江省台湾同胞投资保障条例.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 15 条 · 义务](行为规范003.lean#L702) · [第 16 条 · 支持事项](条文补录1501.lean#L502) · [第 17 条 · 鼓励事项](条文补录1501.lean#L516) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L168) · [19](浙江省台湾同胞投资保障条例.lean#L29) · [第 20 条 · 分句条件义务](条文补录601.lean#L729) · [第 22 条 · 县级以上职责](条文补录701.lean#L755) · [第 23 条 · 可选办理方式](条文补录3101.lean#L390) · [第 24 条 · 条件许可行为](条文补录901.lean#L740) · [第 25 条 · 公示公开要求](条文补录2401.lean#L219) · [第 26 条 · 期限余量](数值规则.lean#L469) · [第 27 条 · 可选办理方式](条文补录3101.lean#L404) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L123) |
| [浙江省司法鉴定管理条例](原文/浙江省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563) | 52 | [第 5 条 · 统筹职责核对](条文补录2801.lean#L299) · [第 6 条 · 并列原则核对](条文补录1401.lean#L247) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 9 条 · 全部条件](条文补录001.lean#L1540) · [第 11 条 · 工作日数余量](条文补录001.lean#L1559) · [第 12 条 · 期限余量](数值规则.lean#L484) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 分句条件义务](条文补录601.lean#L742) · [第 15 条 · 任一情形](条文补录001.lean#L1573) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L506) · [第 19 条 · 办理程度核对](条文补录2501.lean#L130) · [第 20 条 · 义务](行为规范003.lean#L709) · [第 21 条 · 义务](行为规范003.lean#L713) · [第 22 条 · 义务](行为规范003.lean#L717) · [第 24 条 · 直接负责事项](条文补录801.lean#L386) · [第 25 条 · 义务](行为规范003.lean#L721) · [27](浙江省司法鉴定管理条例.lean#L11) · [第 29 条 · 分句条件义务](条文补录601.lean#L755) · [第 30 条 · 条件许可行为](条文补录901.lean#L753) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 32 条 · 条件义务](条文补录401.lean#L938) · [第 33 条 · 日数余量](条文补录001.lean#L1592) · [34](浙江省司法鉴定管理条例.lean#L26) · [第 35 条 · 日数余量](条文补录001.lean#L1612) · [第 36 条 · 列举情形之一](条文补录301.lean#L750) · [第 37 条 · 列举情形之一](条文补录301.lean#L775) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 39 条 · 阶段义务](条文补录501.lean#L327) · [第 41 条 · 通知告知要求](条文补录2401.lean#L232) · [第 43 条 · 倍数罚款](条文补录101.lean#L786) · [第 44 条 · 任一情形](条文补录001.lean#L1628) · [第 45 条 · 倍数罚款](条文补录101.lean#L800) · [第 47 条 · 倍数罚款](条文补录101.lean#L823) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L390) |
| [浙江省各级人民代表大会常务委员会监督条例](原文/浙江省各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80) | 57 | [第 3 条 · 原则适用核对](条文补录3801.lean#L152) · [第 8 条 · 明确事项核对](条文补录3001.lean#L155) · [第 9 条 · 义务](行为规范003.lean#L728) · [第 10 条 · 逐年办理](条文补录1201.lean#L637) · [第 11 条 · 及时办理](条文补录1201.lean#L650) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 14 条 · 日数余量](条文补录001.lean#L1644) · [第 15 条 · 条件许可行为](条文补录901.lean#L766) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 19 条 · 义务](行为规范003.lean#L732) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L446) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 24 条 · 条件义务](条文补录401.lean#L951) · [第 25 条 · 义务](行为规范003.lean#L736) · [第 26 条 · 义务](行为规范003.lean#L740) · [第 27 条 · 义务](行为规范003.lean#L744) · [第 29 条 · 条件许可行为](条文补录901.lean#L779) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 35 条 · 及时办理](条文补录1201.lean#L663) · [第 36 条 · 义务](行为规范003.lean#L748) · [第 37 条 · 登记备案要求](条文补录2401.lean#L245) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 41 条 · 主体许可行为](条文补录901.lean#L792) · [42](浙江省各级人民代表大会常务委员会监督条例.lean#L11) · [第 43 条 · 条件许可行为](条文补录901.lean#L805) · [第 46 条 · 阶段义务](条文补录501.lean#L340) · [第 47 条 · 期限余量](数值规则.lean#L497) · [第 48 条 · 说明与告知内容核对](条文补录3001.lean#L168) · [第 50 条 · 条件许可行为](条文补录901.lean#L818) · [52](浙江省各级人民代表大会常务委员会监督条例.lean#L27) · [第 55 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [第 57 条 · 施行日](条文补录001.lean#L1660) |
| [浙江省各级人民代表大会常务委员会讨论决定重大事项的规定](原文/浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa) | 22 | [第 6 条 · 报告报送要求](条文补录2401.lean#L258) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 9 条 · 清单义务适用](条文补录2001.lean#L153) · [10](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L781) · [14](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L28) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 16 条 · 报告报送要求](条文补录2401.lean#L271) · [第 18 条 · 条件许可行为](条文补录901.lean#L831) · [第 19 条 · 条件许可行为](条文补录901.lean#L844) · [第 20 条 · 并列公开核对](条文补录2301.lean#L194) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L558) |
| [浙江省合同行为管理监督规定](原文/浙江省合同行为管理监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763) | 24 | [第 3 条 · 阶段义务](条文补录501.lean#L353) · [第 4 条 · 义务](行为规范003.lean#L755) · [第 6 条 · 主体许可行为](条文补录901.lean#L857) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 8 条 · 日数余量](条文补录001.lean#L1673) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 10 条 · 条件义务](条文补录401.lean#L964) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 13 条 · 义务](行为规范003.lean#L759) · [第 14 条 · 条件许可行为](条文补录901.lean#L870) · [第 15 条 · 条件义务](条文补录401.lean#L977) · [第 16 条 · 分项禁止](条文补录301.lean#L795) · [17](浙江省合同行为管理监督规定.lean#L11) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L320) · [19](浙江省合同行为管理监督规定.lean#L29) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 21 条 · 限期指令核对](条文补录2601.lean#L54) · [第 22 条 · 罚款区间](数值规则.lean#L513) · [第 23 条 · 任一情形](条文补录001.lean#L1694) |
| [浙江省哲学社会科学工作促进条例](原文/浙江省哲学社会科学工作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L816) · [第 4 条 · 编制文件](条文补录1601.lean#L402) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L530) · [6](浙江省哲学社会科学工作促进条例.lean#L11) · [第 7 条 · 清单职责适用](条文补录2001.lean#L167) · [第 8 条 · 并列三项任务](条文补录1101.lean#L338) · [第 9 条 · 义务](行为规范001.lean#L402) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 13 条 · 义务](行为规范001.lean#L406) · [14](浙江省哲学社会科学工作促进条例.lean#L40) · [第 15 条 · 并列四项任务](条文补录1101.lean#L351) · [第 16 条 · 义务](行为规范001.lean#L410) · [第 17 条 · 并列三项任务](条文补录1101.lean#L364) · [第 18 条 · 直接负责事项](条文补录801.lean#L401) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 20 条 · 义务](行为规范001.lean#L414) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L768) · [第 22 条 · 免费办理](条文补录1201.lean#L676) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 24 条 · 周期办理](条文补录1201.lean#L689) · [第 25 条 · 会同办理](条文补录1201.lean#L702) · [第 26 条 · 支持事项](条文补录1501.lean#L558) · [第 27 条 · 义务](行为规范001.lean#L418) · [第 28 条 · 义务](行为规范001.lean#L422) · [第 29 条 · 义务](行为规范001.lean#L426) · [第 30 条 · 义务](行为规范001.lean#L430) · [第 31 条 · 义务](行为规范001.lean#L434) |
| [浙江省固体废物污染环境防治条例](原文/浙江省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f) | 67 | [第 5 条 · 义务](行为规范003.lean#L766) · [第 7 条 · 义务](行为规范003.lean#L770) · [第 9 条 · 义务](行为规范003.lean#L774) · [第 10 条 · 义务](行为规范003.lean#L778) · [第 11 条 · 义务](行为规范003.lean#L782) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 14 条 · 义务](行为规范003.lean#L786) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 16 条 · 义务](行为规范003.lean#L790) · [19](浙江省固体废物污染环境防治条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L1712) · [第 21 条 · 条件禁止](条文补录401.lean#L990) · [第 22 条 · 义务](行为规范003.lean#L794) · [第 23 条 · 义务](行为规范003.lean#L798) · [第 24 条 · 阶段义务](条文补录501.lean#L366) · [第 25 条 · 督促职责核对](条文补录2801.lean#L338) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 28 条 · 条件许可行为](条文补录901.lean#L883) · [第 29 条 · 义务](行为规范003.lean#L802) · [第 30 条 · 义务](行为规范003.lean#L806) · [第 31 条 · 义务](行为规范003.lean#L810) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 33 条 · 义务](行为规范003.lean#L814) · [第 34 条 · 义务](行为规范003.lean#L818) · [第 35 条 · 鼓励事项](条文补录1501.lean#L572) · [第 36 条 · 分句条件义务](条文补录601.lean#L807) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 40 条 · 义务](行为规范003.lean#L822) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L820) · [42](浙江省固体废物污染环境防治条例.lean#L30) · [第 43 条 · 义务](行为规范003.lean#L826) · [第 46 条 · 义务](行为规范003.lean#L830) · [第 47 条 · 职责分工事项](条文补录801.lean#L416) · [第 48 条 · 分句条件义务](条文补录601.lean#L833) · [第 49 条 · 义务](行为规范003.lean#L834) · [第 50 条 · 义务](行为规范003.lean#L838) · [第 51 条 · 主体许可行为](条文补录901.lean#L896) · [第 52 条 · 分句条件义务](条文补录601.lean#L846) · [第 53 条 · 义务](行为规范003.lean#L842) · [第 55 条 · 义务](行为规范003.lean#L846) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L403) · [第 57 条 · 罚款区间](条文补录001.lean#L1727) · [第 58 条 · 罚款区间](条文补录001.lean#L1740) · [第 59 条 · 罚款区间](条文补录001.lean#L1753) · [第 60 条 · 罚款区间](条文补录001.lean#L1767) · [第 61 条 · 罚款区间](条文补录001.lean#L1780) · [第 62 条 · 罚款区间](条文补录001.lean#L1793) · [第 63 条 · 罚款区间](条文补录001.lean#L1807) · [第 64 条 · 罚款区间](数值规则.lean#L527) · [第 65 条 · 罚款区间](条文补录001.lean#L1820) |
| [浙江省国土空间规划条例](原文/浙江省国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac) | 82 | [第 2 条 · 地域和事项](条文补录301.lean#L833) · [第 4 条 · 义务](行为规范003.lean#L853) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 义务](行为规范003.lean#L857) · [第 7 条 · 义务](行为规范003.lean#L861) · [第 8 条 · 普遍禁止](条文补录701.lean#L781) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 10 条 · 日数余量](条文补录001.lean#L1833) · [第 12 条 · 列举情形之一](条文补录301.lean#L851) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [15](浙江省国土空间规划条例.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L1848) · [第 17 条 · 分句条件义务](条文补录601.lean#L859) · [第 18 条 · 组织实施主体](条文补录2201.lean#L389) · [第 19 条 · 条件许可行为](条文补录901.lean#L909) · [第 21 条 · 条件义务](条文补录401.lean#L1003) · [第 22 条 · 明确事项核对](条文补录3001.lean#L181) · [第 24 条 · 主体许可行为](条文补录901.lean#L922) · [第 25 条 · 条件义务](条文补录401.lean#L1016) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 29 条 · 条件义务](条文补录401.lean#L1029) · [第 32 条 · 办理程度核对](条文补录2501.lean#L169) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 35 条 · 组织活动](条文补录1701.lean#L142) · [第 36 条 · 并列两项任务](条文补录1101.lean#L377) · [第 37 条 · 条件义务](条文补录401.lean#L1042) · [第 38 条 · 分句条件义务](条文补录601.lean#L872) · [第 39 条 · 条件许可行为](条文补录901.lean#L935) · [第 40 条 · 条件许可行为](条文补录901.lean#L948) · [第 41 条 · 分句条件义务](条文补录601.lean#L885) · [第 43 条 · 工作日数余量](条文补录001.lean#L1866) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 49 条 · 并列依据核对](条文补录2301.lean#L222) · [50](浙江省国土空间规划条例.lean#L43) · [第 51 条 · 办理管理主体](条文补录2201.lean#L402) · [第 52 条 · 并列义务](条文补录401.lean#L1055) · [第 53 条 · 工作日数余量](条文补录001.lean#L1881) · [第 54 条 · 工作日数余量](条文补录001.lean#L1896) · [第 55 条 · 条件义务](条文补录401.lean#L1068) · [第 56 条 · 规定要求核对](条文补录1401.lean#L260) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 58 条 · 条件义务](条文补录401.lean#L1081) · [第 59 条 · 数量上限](条文补录101.lean#L847) · [第 60 条 · 数量上限](条文补录101.lean#L860) · [第 62 条 · 条件禁止](条文补录401.lean#L1094) · [第 63 条 · 数量上限](条文补录101.lean#L874) · [第 64 条 · 义务](行为规范003.lean#L865) · [第 65 条 · 义务](行为规范003.lean#L869) · [第 66 条 · 加强工作](条文补录1701.lean#L155) · [第 67 条 · 及时办理](条文补录1201.lean#L715) · [第 68 条 · 会同办理](条文补录1201.lean#L728) · [第 70 条 · 加强工作](条文补录1701.lean#L168) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L416) · [第 72 条 · 任一情形](条文补录001.lean#L1911) · [第 73 条 · 责令事项核对](条文补录2601.lean#L68) · [第 76 条 · 罚款区间](条文补录001.lean#L1930) · [第 77 条 · 限期指令核对](条文补录2601.lean#L82) · [第 78 条 · 罚款区间](条文补录001.lean#L1943) · [第 79 条 · 数量下限](条文补录101.lean#L888) · [第 80 条 · 期限余量](数值规则.lean#L540) |
| [浙江省国有土地上房屋征收与补偿条例](原文/浙江省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L871) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 主体许可行为](条文补录901.lean#L961) · [第 6 条 · 义务](行为规范003.lean#L876) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 8 条 · 事后履责分支核对](条文补录3701.lean#L334) · [第 9 条 · 阶段义务](条文补录501.lean#L379) · [第 10 条 · 分项义务](条文补录301.lean#L887) · [第 11 条 · 数量下限](条文补录101.lean#L900) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L220) · [13](浙江省国有土地上房屋征收与补偿条例.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L1956) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 18 条 · 日数余量](条文补录001.lean#L1969) · [第 19 条 · 期限余量](数值规则.lean#L554) · [21](浙江省国有土地上房屋征收与补偿条例.lean#L27) · [第 22 条 · 制定编制主体](条文补录2201.lean#L415) · [第 23 条 · 阶段义务](条文补录501.lean#L392) · [第 24 条 · 条件义务](条文补录401.lean#L1107) · [第 28 条 · 条件义务](条文补录401.lean#L1120) · [第 29 条 · 日数余量](条文补录001.lean#L1985) · [第 31 条 · 比例下限](条文补录101.lean#L915) · [第 32 条 · 日数余量](条文补录001.lean#L2000) · [第 35 条 · 分句条件义务](条文补录601.lean#L937) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L137) |
| [浙江省国防教育条例](原文/浙江省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634) | 33 | [第 9 条 · 直接负责事项](条文补录801.lean#L461) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L794) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 13 条 · 主体许可行为](条文补录901.lean#L974) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 15 条 · 义务](行为规范003.lean#L883) · [第 18 条 · 义务](行为规范003.lean#L887) · [第 19 条 · 义务](行为规范003.lean#L891) · [第 21 条 · 义务](行为规范003.lean#L895) · [第 22 条 · 并列行为核对](条文补录2301.lean#L236) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L502) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L586) · [28](浙江省国防教育条例.lean#L11) · [29](浙江省国防教育条例.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L1133) · [第 31 条 · 任一情形](条文补录001.lean#L2014) · [第 32 条 · 责令事项核对](条文补录2601.lean#L96) |
| [浙江省土地整治条例](原文/浙江省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6) | 41 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 8 条 · 阶段义务](条文补录501.lean#L405) · [第 9 条 · 明确事项核对](条文补录3001.lean#L194) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L298) · [11](浙江省土地整治条例.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L2032) · [第 13 条 · 分句条件义务](条文补录601.lean#L950) · [第 15 条 · 比例下限](条文补录101.lean#L930) · [第 16 条 · 清单义务适用](条文补录2001.lean#L181) · [第 17 条 · 期限余量](数值规则.lean#L569) · [第 19 条 · 阶段禁止](条文补录501.lean#L418) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 21 条 · 条件禁止](条文补录401.lean#L1146) · [第 22 条 · 组织实施主体](条文补录2201.lean#L428) · [第 23 条 · 数量下限](条文补录101.lean#L945) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 25 条 · 并列两项任务](条文补录1101.lean#L390) · [第 26 条 · 清单许可适用](条文补录2001.lean#L195) · [27](浙江省土地整治条例.lean#L35) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 29 条 · 分句条件义务](条文补录601.lean#L963) · [第 30 条 · 义务](行为规范003.lean#L902) · [第 31 条 · 义务](行为规范003.lean#L906) · [第 32 条 · 义务](行为规范003.lean#L910) · [第 33 条 · 禁止](行为规范003.lean#L914) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L429) · [第 35 条 · 列举情形之一](条文补录301.lean#L913) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L151) |
| [浙江省土地监察条例](原文/浙江省土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e) | 40 | [第 3 条 · 直接负责事项](条文补录801.lean#L491) · [第 11 条 · 条件权利行使](条文补录901.lean#L987) · [19](浙江省土地监察条例.lean#L11) · [21](浙江省土地监察条例.lean#L28) · [第 24 条 · 条件权利行使](条文补录901.lean#L1000) · [第 26 条 · 期限余量](数值规则.lean#L582) · [第 28 条 · 数量下限](条文补录101.lean#L958) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [浙江省土地管理条例](原文/浙江省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1) | 71 | [第 3 条 · 义务](行为规范003.lean#L921) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范003.lean#L925) · [第 6 条 · 义务](行为规范003.lean#L929) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 11 条 · 分项义务](条文补录301.lean#L935) · [第 12 条 · 组织实施主体](条文补录2201.lean#L441) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 16 条 · 义务](行为规范003.lean#L933) · [第 18 条 · 逐年办理](条文补录1201.lean#L741) · [第 19 条 · 分句条件义务](条文补录601.lean#L976) · [第 20 条 · 分句条件义务](条文补录601.lean#L989) · [第 21 条 · 分句条件义务](条文补录601.lean#L1002) · [第 22 条 · 县级以上职责](条文补录701.lean#L807) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 24 条 · 县级以上职责](条文补录701.lean#L820) · [第 25 条 · 制定编制主体](条文补录2201.lean#L454) · [第 26 条 · 义务](行为规范003.lean#L937) · [第 27 条 · 义务](行为规范003.lean#L941) · [第 28 条 · 义务](行为规范003.lean#L945) · [第 29 条 · 义务](行为规范003.lean#L949) · [第 30 条 · 义务](行为规范003.lean#L953) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 34 条 · 义务](行为规范003.lean#L957) · [第 35 条 · 条件义务](条文补录401.lean#L1159) · [第 36 条 · 义务](行为规范003.lean#L961) · [第 37 条 · 义务](行为规范003.lean#L965) · [第 38 条 · 条件义务](条文补录401.lean#L1172) · [第 39 条 · 规划方案核对](条文补录1401.lean#L299) · [第 40 条 · 义务](行为规范003.lean#L969) · [第 41 条 · 分句条件禁止](条文补录601.lean#L1028) · [第 42 条 · 条件义务](条文补录401.lean#L1185) · [第 43 条 · 主体许可行为](条文补录901.lean#L1013) · [第 44 条 · 条件义务](条文补录401.lean#L1198) · [第 45 条 · 数量下限](条文补录101.lean#L970) · [第 46 条 · 期限余量](数值规则.lean#L596) · [第 49 条 · 并列行为核对](条文补录2301.lean#L250) · [50](浙江省土地管理条例.lean#L11) · [第 51 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 53 条 · 条件义务](条文补录401.lean#L1211) · [第 54 条 · 规定要求核对](条文补录1401.lean#L312) · [55](浙江省土地管理条例.lean#L26) · [第 56 条 · 义务](行为规范003.lean#L973) · [第 58 条 · 比例下限](条文补录101.lean#L983) · [第 60 条 · 县级以上职责](条文补录701.lean#L833) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 65 条 · 义务](行为规范003.lean#L977) · [第 67 条 · 法律行政法规转致](条文补录1001.lean#L468) · [第 70 条 · 列举行为处分核对](条文补录3401.lean#L82) |
| [浙江省地方立法条例](原文/浙江省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad) | 96 | [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 并列三项任务](条文补录1101.lean#L403) · [第 6 条 · 可选决策程序](条文补录3101.lean#L516) · [第 8 条 · 行使条件与依据](条文补录2101.lean#L584) · [第 10 条 · 条件义务](条文补录401.lean#L1224) · [第 11 条 · 办理管理主体](条文补录2201.lean#L467) · [第 12 条 · 条件义务](条文补录401.lean#L1237) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L195) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 16 条 · 条件义务](条文补录401.lean#L1250) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L351) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L364) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L530) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L544) · [第 26 条 · 过半数](条文补录101.lean#L996) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L1026) · [第 32 条 · 条件义务](条文补录401.lean#L1263) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [34](浙江省地方立法条例.lean#L11) · [36](浙江省地方立法条例.lean#L27) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L558) · [第 38 条 · 派员职责核对](条文补录2801.lean#L377) · [第 39 条 · 分句条件义务](条文补录601.lean#L1054) · [第 40 条 · 数量下限](条文补录101.lean#L1009) · [第 41 条 · 报告报送要求](条文补录2401.lean#L284) · [第 43 条 · 条件义务](条文补录401.lean#L1276) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L362) · [第 45 条 · 过半数](条文补录101.lean#L1022) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 可选决策程序](条文补录3101.lean#L572) · [第 48 条 · 可选办理方式](条文补录3101.lean#L586) · [第 49 条 · 公告发布主体](条文补录2201.lean#L480) · [第 50 条 · 并列行为核对](条文补录2301.lean#L264) · [第 51 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 及时办理](条文补录1201.lean#L767) · [第 56 条 · 日数余量](条文补录001.lean#L2048) · [第 58 条 · 任一情形](条文补录001.lean#L2061) · [第 59 条 · 条件义务](条文补录401.lean#L1289) · [第 60 条 · 主体许可行为](条文补录901.lean#L1039) · [第 64 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 66 条 · 阶段义务](条文补录501.lean#L431) · [第 67 条 · 条件许可行为](条文补录901.lean#L1052) · [第 68 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 69 条 · 决定审批主体](条文补录2201.lean#L493) · [第 72 条 · 义务](行为规范003.lean#L984) · [第 73 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 76 条 · 过半数](条文补录101.lean#L1037) · [第 77 条 · 日数余量](条文补录001.lean#L2078) · [第 78 条 · 公告发布主体](条文补录2201.lean#L506) · [第 79 条 · 期限余量](数值规则.lean#L610) · [第 80 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 88 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 89 条 · 决定审批主体](条文补录2201.lean#L519) · [第 91 条 · 过半数](条文补录101.lean#L1050) |
| [浙江省地方金融条例](原文/浙江省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317) | 52 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 并列六项任务](条文补录1101.lean#L416) · [第 6 条 · 义务](行为规范003.lean#L991) · [第 7 条 · 县级以上职责](条文补录701.lean#L846) · [第 8 条 · 并列原则核对](条文补录1401.lean#L338) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 11 条 · 义务](行为规范003.lean#L995) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 14 条 · 条件义务](条文补录401.lean#L1302) · [第 15 条 · 并列行为核对](条文补录2301.lean#L278) · [第 16 条 · 分句条件义务](条文补录601.lean#L1067) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 18 条 · 期限余量](数值规则.lean#L623) · [第 21 条 · 条件义务](条文补录401.lean#L1315) · [第 22 条 · 义务](行为规范003.lean#L999) · [第 23 条 · 义务](行为规范003.lean#L1003) · [第 24 条 · 分句条件义务](条文补录601.lean#L1080) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L138) · [27](浙江省地方金融条例.lean#L11) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L390) · [第 30 条 · 县级以上职责](条文补录701.lean#L859) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L1007) · [第 35 条 · 并列六项任务](条文补录1101.lean#L429) · [第 36 条 · 县级以上职责](条文补录701.lean#L872) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 39 条 · 义务](行为规范003.lean#L1011) · [第 40 条 · 义务](行为规范003.lean#L1015) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 43 条 · 罚款区间](条文补录001.lean#L2093) · [第 44 条 · 罚款区间](条文补录001.lean#L2107) · [第 45 条 · 罚款区间](条文补录001.lean#L2122) · [第 46 条 · 罚款区间](条文补录001.lean#L2140) · [第 47 条 · 罚款区间](条文补录001.lean#L2153) · [第 48 条 · 罚款区间](条文补录001.lean#L2166) · [49](浙江省地方金融条例.lean#L29) · [第 52 条 · 施行日](条文补录001.lean#L2179) |
| [浙江省地质灾害防治条例](原文/浙江省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L956) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 义务](行为规范003.lean#L1022) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 7 条 · 义务](行为规范003.lean#L1026) · [第 8 条 · 义务](行为规范003.lean#L1030) · [第 9 条 · 义务](行为规范003.lean#L1034) · [第 10 条 · 义务](行为规范003.lean#L1038) · [第 11 条 · 办理程度核对](条文补录2501.lean#L208) · [第 13 条 · 义务](行为规范003.lean#L1042) · [第 14 条 · 分句条件义务](条文补录601.lean#L1093) · [第 15 条 · 义务](行为规范003.lean#L1046) · [第 16 条 · 义务](行为规范003.lean#L1050) · [18](浙江省地质灾害防治条例.lean#L11) · [第 20 条 · 义务](行为规范003.lean#L1054) · [第 21 条 · 义务](行为规范003.lean#L1058) · [22](浙江省地质灾害防治条例.lean#L47) · [第 24 条 · 县级以上职责](条文补录701.lean#L885) · [第 25 条 · 义务](行为规范003.lean#L1062) · [第 26 条 · 义务](行为规范003.lean#L1066) · [第 27 条 · 条件义务](条文补录401.lean#L1328) · [第 28 条 · 分句条件义务](条文补录601.lean#L1106) · [第 29 条 · 阶段禁止](条文补录501.lean#L444) · [第 30 条 · 分句条件义务](条文补录601.lean#L1119) · [第 31 条 · 义务](行为规范003.lean#L1070) · [第 32 条 · 协助职责核对](条文补录2801.lean#L390) · [第 33 条 · 分句条件义务](条文补录601.lean#L1132) · [第 34 条 · 条件义务](条文补录401.lean#L1341) · [第 35 条 · 并列义务](条文补录401.lean#L1354) · [第 36 条 · 分句条件义务](条文补录601.lean#L1145) · [第 37 条 · 鼓励事项](条文补录1501.lean#L600) · [第 38 条 · 公示公开要求](条文补录2401.lean#L297) · [第 39 条 · 义务](行为规范003.lean#L1074) · [第 41 条 · 条件义务](条文补录401.lean#L1367) · [第 42 条 · 法律法规转致](条文补录1001.lean#L481) · [第 43 条 · 列举行为行政处分核对](条文补录3401.lean#L96) · [第 44 条 · 罚款区间](数值规则.lean#L644) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L494) |
| [浙江省城市市容和环境卫生管理条例](原文/浙江省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b) | 47 | [2](浙江省城市市容和环境卫生管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 义务](行为规范003.lean#L1081) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 9 条 · 标准规范核对](条文补录1401.lean#L351) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 11 条 · 罚款区间](条文补录001.lean#L2192) · [第 12 条 · 罚款区间](条文补录001.lean#L2207) · [第 13 条 · 罚款区间](条文补录001.lean#L2222) · [第 14 条 · 罚款区间](条文补录001.lean#L2237) · [第 16 条 · 禁止](行为规范003.lean#L1085) · [第 17 条 · 罚款区间](条文补录001.lean#L2252) · [第 18 条 · 罚款区间](条文补录001.lean#L2267) · [第 20 条 · 罚款区间](条文补录001.lean#L2285) · [第 21 条 · 罚款区间](条文补录001.lean#L2300) · [第 23 条 · 办理管理主体](条文补录2201.lean#L532) · [第 24 条 · 决定审批主体](条文补录2201.lean#L545) · [第 25 条 · 标准规范核对](条文补录1401.lean#L364) · [26](浙江省城市市容和环境卫生管理条例.lean#L28) · [第 27 条 · 义务](行为规范003.lean#L1089) · [第 28 条 · 罚款区间](条文补录001.lean#L2315) · [第 29 条 · 罚款区间](条文补录001.lean#L2331) · [第 30 条 · 罚款区间](数值规则.lean#L657) · [第 32 条 · 罚款区间](条文补录001.lean#L2347) · [第 33 条 · 罚款区间](条文补录001.lean#L2366) · [第 34 条 · 组织职责核对](条文补录2801.lean#L416) · [第 35 条 · 义务](行为规范003.lean#L1093) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 38 条 · 罚款区间](条文补录001.lean#L2383) · [第 39 条 · 罚款区间](条文补录001.lean#L2399) · [第 40 条 · 分句条件义务](条文补录601.lean#L1158) · [第 41 条 · 阶段义务](条文补录501.lean#L457) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 43 条 · 义务](行为规范003.lean#L1097) · [第 44 条 · 任一情形](条文补录001.lean#L2413) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L507) |
| [浙江省城市景观风貌条例](原文/浙江省城市景观风貌条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5) | 32 | [第 2 条 · 可选决策程序](条文补录3101.lean#L600) · [第 4 条 · 义务](行为规范003.lean#L1104) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 7 条 · 结合情形核对](条文补录2701.lean#L272) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L614) · [第 9 条 · 组织实施主体](条文补录2201.lean#L558) · [第 10 条 · 组织职责核对](条文补录2801.lean#L429) · [第 11 条 · 期限余量](数值规则.lean#L672) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 14 条 · 阶段义务](条文补录501.lean#L470) · [第 16 条 · 条件义务](条文补录401.lean#L1380) · [第 17 条 · 条件义务](条文补录401.lean#L1393) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 19 条 · 阶段义务](条文补录501.lean#L483) · [20](浙江省城市景观风貌条例.lean#L11) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 22 条 · 阶段义务](条文补录501.lean#L496) · [第 23 条 · 分句条件义务](条文补录601.lean#L1171) · [24](浙江省城市景观风貌条例.lean#L26) · [第 25 条 · 政策表述与资格](条文补录1901.lean#L1035) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L520) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 28 条 · 罚款区间](条文补录001.lean#L2432) · [第 29 条 · 罚款区间](条文补录001.lean#L2445) · [第 30 条 · 罚款区间](条文补录001.lean#L2458) · [第 31 条 · 罚款区间](条文补录001.lean#L2471) |
| [浙江省城镇社区更新条例](原文/浙江省城镇社区更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L974) · [第 4 条 · 义务](行为规范003.lean#L1111) · [第 5 条 · 义务](行为规范003.lean#L1115) · [第 7 条 · 会同办理](条文补录1201.lean#L819) · [8](浙江省城镇社区更新条例.lean#L11) · [第 9 条 · 协调关系核对](条文补录2701.lean#L298) · [第 10 条 · 明确事项核对](条文补录3001.lean#L207) · [第 11 条 · 组织职责核对](条文补录2801.lean#L442) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L234) · [第 14 条 · 条件许可行为](条文补录901.lean#L1065) · [第 15 条 · 办理程度核对](条文补录2501.lean#L247) · [第 16 条 · 数量下限](条文补录101.lean#L1064) · [第 17 条 · 可选办理方式](条文补录3101.lean#L628) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L455) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L481) · [第 23 条 · 分句条件义务](条文补录601.lean#L1184) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L494) · [第 27 条 · 义务](行为规范003.lean#L1119) · [第 28 条 · 条件义务](条文补录401.lean#L1406) · [29](浙江省城镇社区更新条例.lean#L32) · [第 30 条 · 条件许可行为](条文补录901.lean#L1078) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L404) · [第 33 条 · 条件权利行使](条文补录901.lean#L1091) · [第 34 条 · 义务](行为规范003.lean#L1123) · [第 35 条 · 鼓励事项](条文补录1501.lean#L614) · [第 36 条 · 加强工作](条文补录1701.lean#L181) · [第 37 条 · 义务](行为规范003.lean#L1127) · [第 38 条 · 义务](行为规范003.lean#L1131) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 40 条 · 施行日](条文补录001.lean#L2484) |
| [浙江省基本农田保护条例](原文/浙江省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9) | 19 | [第 3 条 · 义务](行为规范003.lean#L1138) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 分句条件义务](条文补录601.lean#L1197) · [7](浙江省基本农田保护条例.lean#L11) · [第 8 条 · 县级以上职责](条文补录701.lean#L898) · [第 9 条 · 条件义务](条文补录401.lean#L1419) · [第 10 条 · 县级以上职责](条文补录701.lean#L911) · [11](浙江省基本农田保护条例.lean#L35) · [第 12 条 · 条件义务](条文补录401.lean#L1432) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 14 条 · 条件义务](条文补录401.lean#L1445) · [第 15 条 · 义务](行为规范003.lean#L1142) · [第 16 条 · 任一情形](条文补录001.lean#L2497) · [第 17 条 · 罚款区间](数值规则.lean#L687) · [第 18 条 · 倍数罚款](条文补录101.lean#L1076) |
| [浙江省大气污染防治条例](原文/浙江省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L991) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 义务](行为规范004.lean#L16) · [第 7 条 · 义务](行为规范004.lean#L20) · [第 8 条 · 义务](行为规范004.lean#L24) · [第 9 条 · 职责分工事项](条文补录801.lean#L566) · [第 10 条 · 义务](行为规范004.lean#L28) · [第 12 条 · 并列义务](条文补录401.lean#L1458) · [第 13 条 · 义务](行为规范004.lean#L32) · [第 14 条 · 日数余量](条文补录001.lean#L2514) · [第 16 条 · 制定编制主体](条文补录2201.lean#L571) · [第 17 条 · 数量下限](条文补录101.lean#L1090) · [第 18 条 · 期限余量](数值规则.lean#L701) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 23 条 · 义务](行为规范004.lean#L36) · [第 24 条 · 义务](行为规范004.lean#L40) · [第 25 条 · 义务](行为规范004.lean#L44) · [第 26 条 · 会同办理](条文补录1201.lean#L832) · [第 27 条 · 会同办理](条文补录1201.lean#L845) · [第 28 条 · 条件许可行为](条文补录901.lean#L1104) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 30 条 · 规定要求核对](条文补录1401.lean#L377) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 分句条件义务](条文补录601.lean#L1210) · [第 33 条 · 义务](行为规范004.lean#L48) · [第 34 条 · 主体许可行为](条文补录901.lean#L1117) · [第 36 条 · 标准规范核对](条文补录1401.lean#L390) · [第 38 条 · 分句条件义务](条文补录601.lean#L1223) · [第 39 条 · 主体许可行为](条文补录901.lean#L1130) · [41](浙江省大气污染防治条例.lean#L11) · [第 42 条 · 加强工作](条文补录1701.lean#L207) · [43](浙江省大气污染防治条例.lean#L32) · [第 48 条 · 义务](行为规范004.lean#L52) · [第 50 条 · 义务](行为规范004.lean#L56) · [第 51 条 · 县级以上职责](条文补录701.lean#L924) · [第 52 条 · 分句条件义务](条文补录601.lean#L1236) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L533) · [第 56 条 · 罚款区间](条文补录001.lean#L2529) · [第 57 条 · 罚款区间](条文补录001.lean#L2542) · [第 58 条 · 罚款区间](条文补录001.lean#L2555) · [第 59 条 · 罚款区间](条文补录001.lean#L2568) · [第 60 条 · 罚款区间](条文补录001.lean#L2581) · [第 61 条 · 罚款区间](条文补录002.lean#L14) · [第 62 条 · 罚款区间](条文补录002.lean#L27) |
| [浙江省大运河世界文化遗产保护条例](原文/浙江省大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116) | 36 | [第 4 条 · 办理管理主体](条文补录2201.lean#L584) · [第 5 条 · 县级以上职责](条文补录701.lean#L937) · [第 6 条 · 义务](行为规范004.lean#L63) · [第 7 条 · 义务](行为规范004.lean#L67) · [第 8 条 · 规划方案核对](条文补录1401.lean#L403) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 12 条 · 文书及材料核对](条文补录3001.lean#L220) · [13](浙江省大运河世界文化遗产保护条例.lean#L11) · [第 14 条 · 规划方案核对](条文补录1401.lean#L416) · [15](浙江省大运河世界文化遗产保护条例.lean#L27) · [第 16 条 · 义务](行为规范004.lean#L71) · [第 17 条 · 禁止行为](条文补录002.lean#L40) · [第 18 条 · 义务](行为规范004.lean#L75) · [第 19 条 · 义务](行为规范004.lean#L79) · [第 20 条 · 组织活动](条文补录1701.lean#L220) · [第 21 条 · 加强工作](条文补录1701.lean#L233) · [第 22 条 · 义务](行为规范004.lean#L83) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 24 条 · 义务](行为规范004.lean#L87) · [第 26 条 · 规定要求核对](条文补录1401.lean#L429) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 28 条 · 主体权利行使](条文补录901.lean#L1143) · [第 29 条 · 鼓励事项](条文补录1501.lean#L628) · [第 30 条 · 义务](行为规范004.lean#L91) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L418) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L546) · [第 33 条 · 罚款区间](条文补录002.lean#L57) · [第 34 条 · 罚款区间](数值规则.lean#L717) · [第 35 条 · 罚款区间](条文补录002.lean#L70) · [第 36 条 · 施行日](条文补录002.lean#L84) |
| [浙江省失业保险条例](原文/浙江省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1) | 44 | [第 2 条 · 依规办理核对](条文补录3801.lean#L222) · [第 3 条 · 县级以上职责](条文补录701.lean#L950) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 8 条 · 制定编制主体](条文补录2201.lean#L597) · [9](浙江省失业保险条例.lean#L11) · [第 12 条 · 义务](行为规范004.lean#L98) · [第 14 条 · 义务](行为规范004.lean#L102) · [17](浙江省失业保险条例.lean#L40) · [第 19 条 · 条件义务](条文补录401.lean#L1471) · [第 20 条 · 义务](行为规范004.lean#L106) · [第 22 条 · 主体许可行为](条文补录901.lean#L1156) · [第 23 条 · 数量上限](条文补录101.lean#L1103) · [第 26 条 · 制定编制主体](条文补录2201.lean#L610) · [第 27 条 · 条件许可行为](条文补录901.lean#L1169) · [第 28 条 · 义务](行为规范004.lean#L110) · [第 29 条 · 期限余量](数值规则.lean#L730) · [第 30 条 · 条件许可行为](条文补录901.lean#L1182) · [第 31 条 · 日数余量](条文补录002.lean#L97) · [第 32 条 · 任一情形](条文补录002.lean#L111) · [第 33 条 · 分项义务](条文补录301.lean#L1007) · [第 34 条 · 分项义务](条文补录301.lean#L1029) · [第 35 条 · 义务与禁止](条文补录601.lean#L1249) · [第 37 条 · 行使条件与完整事项](条文补录2101.lean#L662) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 41 条 · 倍数罚款](条文补录101.lean#L1117) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L165) |
| [浙江省妇女权益保障条例](原文/浙江省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485) | 49 | [第 4 条 · 义务](行为规范001.lean#L441) · [第 5 条 · 分项义务](条文补录301.lean#L1051) · [第 6 条 · 村居委员会职责](条文补录701.lean#L963) · [7](浙江省妇女权益保障条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L445) · [第 9 条 · 义务](行为规范001.lean#L449) · [第 10 条 · 比例下限](条文补录101.lean#L1132) · [11](浙江省妇女权益保障条例.lean#L29) · [第 12 条 · 明示途径核对](条文补录2701.lean#L311) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 15 条 · 义务](行为规范001.lean#L453) · [第 16 条 · 分句条件义务](条文补录601.lean#L1262) · [第 18 条 · 及时办理](条文补录1201.lean#L858) · [第 19 条 · 义务](行为规范001.lean#L457) · [第 20 条 · 义务](行为规范001.lean#L461) · [第 21 条 · 并列行为核对](条文补录2301.lean#L292) · [第 22 条 · 义务](行为规范001.lean#L465) · [第 24 条 · 禁止](行为规范001.lean#L469) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 26 条 · 义务](行为规范001.lean#L473) · [第 27 条 · 县级以上职责](条文补录701.lean#L976) · [第 28 条 · 义务](行为规范001.lean#L477) · [第 30 条 · 义务](行为规范001.lean#L481) · [第 31 条 · 义务](行为规范001.lean#L485) · [第 32 条 · 义务](行为规范001.lean#L489) · [第 33 条 · 鼓励事项](条文补录1501.lean#L642) · [第 34 条 · 义务](行为规范001.lean#L493) · [第 35 条 · 义务](行为规范001.lean#L497) · [第 38 条 · 分句条件义务](条文补录601.lean#L1275) · [第 39 条 · 义务](行为规范001.lean#L501) · [第 41 条 · 义务](行为规范001.lean#L505) · [第 42 条 · 义务](行为规范001.lean#L509) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 44 条 · 义务](行为规范001.lean#L513) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L1301) |
| [浙江省婚假规定](原文/浙江省婚假规定.md) | [法源](https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html) | 9 | [3](浙江省婚假规定.lean#L11) · [6](浙江省婚假规定.lean#L33) |
| [浙江省学前教育条例](原文/浙江省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9) | 58 | [第 2 条 · 未满周岁](条文补录101.lean#L1145) · [第 6 条 · 义务](行为规范004.lean#L117) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 9 条 · 义务](行为规范004.lean#L121) · [第 10 条 · 规定要求核对](条文补录1401.lean#L442) · [第 11 条 · 征求职责核对](条文补录2801.lean#L520) · [第 12 条 · 规定要求核对](条文补录1401.lean#L455) · [第 13 条 · 阶段义务](条文补录501.lean#L509) · [第 14 条 · 分句条件义务](条文补录601.lean#L1314) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 18 条 · 并列行为核对](条文补录2301.lean#L306) · [第 19 条 · 分句条件义务](条文补录601.lean#L1327) · [第 20 条 · 期限余量](数值规则.lean#L743) · [第 22 条 · 条件义务](条文补录401.lean#L1484) · [第 24 条 · 义务与禁止](条文补录601.lean#L1340) · [第 25 条 · 县级以上职责](条文补录701.lean#L989) · [第 27 条 · 县级以上职责](条文补录701.lean#L1002) · [第 29 条 · 义务](行为规范004.lean#L125) · [第 30 条 · 规定要求核对](条文补录1401.lean#L468) · [第 31 条 · 明确事项核对](条文补录3001.lean#L233) · [第 32 条 · 阶段义务](条文补录501.lean#L522) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 37 条 · 条件义务](条文补录401.lean#L1497) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 39 条 · 比例下限](条文补录101.lean#L1157) · [第 40 条 · 义务](行为规范004.lean#L129) · [第 41 条 · 义务](行为规范004.lean#L133) · [第 42 条 · 义务](行为规范004.lean#L137) · [第 43 条 · 社会公开](条文补录1201.lean#L871) · [第 45 条 · 鼓励事项](条文补录1501.lean#L670) · [第 46 条 · 义务](行为规范004.lean#L141) · [第 47 条 · 义务](行为规范004.lean#L145) · [第 48 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 49 条 · 并列义务](条文补录401.lean#L1510) · [第 50 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 51 条 · 加强工作](条文补录1701.lean#L246) · [第 52 条 · 阶段义务](条文补录501.lean#L535) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L559) · [第 55 条 · 罚款区间](条文补录002.lean#L130) · [第 56 条 · 任一情形](条文补录002.lean#L151) · [第 58 条 · 施行日](条文补录002.lean#L170) |
| [浙江省安全生产条例](原文/浙江省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f) | 64 | [第 4 条 · 义务](行为规范004.lean#L152) · [第 5 条 · 义务](行为规范004.lean#L156) · [第 7 条 · 清单职责适用](条文补录2001.lean#L209) · [第 8 条 · 并列义务](条文补录401.lean#L1523) · [第 9 条 · 义务](行为规范004.lean#L160) · [第 11 条 · 义务](行为规范004.lean#L164) · [第 15 条 · 义务](行为规范004.lean#L168) · [第 16 条 · 条件禁止](条文补录401.lean#L1536) · [第 18 条 · 义务](行为规范004.lean#L172) · [第 19 条 · 条件义务](条文补录401.lean#L1549) · [第 20 条 · 义务](行为规范004.lean#L176) · [第 25 条 · 义务](行为规范004.lean#L180) · [第 29 条 · 义务](行为规范004.lean#L184) · [第 32 条 · 期限余量](数值规则.lean#L766) · [第 33 条 · 义务](行为规范004.lean#L188) · [第 34 条 · 规定要求核对](条文补录1401.lean#L481) · [第 38 条 · 分句条件义务](条文补录601.lean#L1353) · [第 40 条 · 分项禁止](条文补录301.lean#L1072) · [第 41 条 · 义务](行为规范004.lean#L192) · [第 42 条 · 并列义务](条文补录401.lean#L1562) · [第 43 条 · 义务](行为规范004.lean#L196) · [第 44 条 · 义务](行为规范004.lean#L200) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L684) · [第 47 条 · 并列两项任务](条文补录1101.lean#L442) · [第 48 条 · 会同办理](条文补录1201.lean#L884) · [第 49 条 · 义务](行为规范004.lean#L204) · [第 50 条 · 义务](行为规范004.lean#L208) · [第 51 条 · 条件义务](条文补录401.lean#L1575) · [第 52 条 · 阶段义务](条文补录501.lean#L548) · [第 53 条 · 可选议事与提交程序](条文补录3101.lean#L670) · [第 54 条 · 义务](行为规范004.lean#L212) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L572) · [第 56 条 · 罚款区间](条文补录002.lean#L183) · [第 57 条 · 罚款区间](条文补录002.lean#L196) · [第 58 条 · 罚款区间](条文补录002.lean#L209) · [第 59 条 · 罚款区间](条文补录002.lean#L222) · [第 60 条 · 罚款区间](条文补录002.lean#L235) · [第 61 条 · 罚款区间](条文补录002.lean#L248) · [第 62 条 · 罚款区间](条文补录002.lean#L261) · [第 64 条 · 施行日](条文补录002.lean#L274) |
| [浙江省宗教事务条例](原文/浙江省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L1095) · [第 3 条 · 两项禁止](条文补录601.lean#L1366) · [第 4 条 · 普遍禁止](条文补录701.lean#L1015) · [第 5 条 · 分句条件义务](条文补录601.lean#L1379) · [第 6 条 · 义务](行为规范004.lean#L219) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L519) · [第 11 条 · 分句条件义务](条文补录601.lean#L1392) · [第 12 条 · 条件义务](条文补录401.lean#L1588) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L446) · [第 14 条 · 各级职责](条文补录701.lean#L1028) · [第 15 条 · 数量上限](条文补录101.lean#L1171) · [第 16 条 · 制定编制主体](条文补录2201.lean#L623) · [第 17 条 · 义务](行为规范004.lean#L223) · [第 18 条 · 分句条件义务](条文补录601.lean#L1405) · [第 19 条 · 村居委员会职责](条文补录701.lean#L1041) · [第 20 条 · 普遍禁止](条文补录701.lean#L1054) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 22 条 · 并列行为核对](条文补录2301.lean#L320) · [第 23 条 · 分项义务](条文补录301.lean#L1111) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1418) · [第 26 条 · 分项义务](条文补录301.lean#L1133) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L897) · [第 29 条 · 分句条件义务](条文补录601.lean#L1431) · [第 31 条 · 罚款区间](数值规则.lean#L780) · [第 32 条 · 罚款区间](条文补录002.lean#L287) · [第 33 条 · 罚款区间](条文补录002.lean#L300) · [第 34 条 · 施行日](条文补录002.lean#L314) |
| [浙江省实施《中华人民共和国人民防空法》办法](原文/浙江省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L1153) · [第 6 条 · 两项禁止](条文补录601.lean#L1444) · [第 7 条 · 义务](行为规范004.lean#L230) · [第 15 条 · 条件禁止](条文补录401.lean#L1601) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 17 条 · 条件禁止](条文补录401.lean#L1614) · [第 20 条 · 义务](行为规范004.lean#L234) · [第 21 条 · 义务](行为规范004.lean#L238) · [第 23 条 · 义务](行为规范004.lean#L242) · [第 25 条 · 义务](行为规范004.lean#L246) · [第 27 条 · 禁止](行为规范004.lean#L250) · [第 28 条 · 禁止](行为规范004.lean#L254) · [第 31 条 · 罚款上限](条文补录101.lean#L1184) · [第 32 条 · 罚款区间](数值规则.lean#L793) |
| [浙江省实施《中华人民共和国体育法》办法](原文/浙江省实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61) | 43 | [第 3 条 · 义务](行为规范004.lean#L261) · [第 4 条 · 职责分工事项](条文补录801.lean#L581) · [第 5 条 · 各级职责](条文补录701.lean#L1067) · [第 7 条 · 义务](行为规范004.lean#L265) · [第 8 条 · 义务](行为规范004.lean#L269) · [第 9 条 · 义务](行为规范004.lean#L273) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 12 条 · 义务](行为规范004.lean#L277) · [第 13 条 · 条件禁止](条文补录401.lean#L1627) · [第 15 条 · 并列行为核对](条文补录2301.lean#L334) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 17 条 · 数量上限](条文补录101.lean#L1195) · [第 18 条 · 义务](行为规范004.lean#L281) · [第 19 条 · 鼓励事项](条文补录1501.lean#L698) · [第 20 条 · 加强工作](条文补录1701.lean#L259) · [第 22 条 · 义务](行为规范004.lean#L285) · [第 24 条 · 加强工作](条文补录1701.lean#L272) · [第 26 条 · 义务](行为规范004.lean#L289) · [第 27 条 · 义务](行为规范004.lean#L293) · [第 29 条 · 规定要求核对](条文补录1401.lean#L494) · [第 32 条 · 义务](行为规范004.lean#L297) · [第 34 条 · 义务](行为规范004.lean#L301) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L712) · [第 36 条 · 义务](行为规范004.lean#L305) · [第 37 条 · 义务](行为规范004.lean#L309) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 40 条 · 任一情形](条文补录002.lean#L327) · [第 41 条 · 罚款区间](数值规则.lean#L806) · [第 42 条 · 任一情形](条文补录002.lean#L344) |
| [浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4) | 53 | [第 4 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 5 条 · 分项义务](条文补录301.lean#L1169) · [第 9 条 · 义务](行为规范004.lean#L316) · [第 10 条 · 主体权利行使](条文补录901.lean#L1195) · [第 11 条 · 主体权利行使](条文补录901.lean#L1208) · [第 12 条 · 条件许可行为](条文补录901.lean#L1221) · [第 13 条 · 条件许可行为](条文补录901.lean#L1234) · [第 14 条 · 条件权利行使](条文补录901.lean#L1247) · [第 19 条 · 数量下限](条文补录101.lean#L1208) · [第 21 条 · 主体许可行为](条文补录901.lean#L1260) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 24 条 · 如实提供](条文补录1201.lean#L910) · [第 26 条 · 主体权利行使](条文补录901.lean#L1273) · [第 29 条 · 立即办理](条文补录1201.lean#L923) · [第 31 条 · 并列义务](条文补录401.lean#L1640) · [第 32 条 · 义务](行为规范004.lean#L320) · [第 33 条 · 并列行为核对](条文补录2301.lean#L348) · [第 34 条 · 义务](行为规范004.lean#L324) · [第 35 条 · 数量下限](条文补录101.lean#L1221) · [第 38 条 · 组织职责核对](条文补录2801.lean#L533) · [第 39 条 · 周期办理](条文补录1201.lean#L936) · [第 41 条 · 条件义务](条文补录401.lean#L1653) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L698) · [第 45 条 · 义务](行为规范004.lean#L328) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 47 条 · 义务](行为规范004.lean#L332) · [第 48 条 · 条件义务](条文补录401.lean#L1666) · [第 49 条 · 主体权利行使](条文补录901.lean#L1286) · [第 50 条 · 条件义务](条文补录401.lean#L1679) · [第 51 条 · 列举情形之一](条文补录301.lean#L1191) · [第 52 条 · 任一情形](条文补录002.lean#L363) |
| [浙江省实施《中华人民共和国农业技术推广法》办法](原文/浙江省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347) | 37 | [第 3 条 · 县级以上职责](条文补录701.lean#L1080) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 7 条 · 义务](行为规范004.lean#L339) · [第 9 条 · 并列行为核对](条文补录2301.lean#L362) · [第 12 条 · 各级职责](条文补录701.lean#L1093) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 15 条 · 义务](行为规范004.lean#L343) · [第 16 条 · 义务](行为规范004.lean#L347) · [第 17 条 · 义务](行为规范004.lean#L351) · [第 18 条 · 义务](行为规范004.lean#L355) · [第 19 条 · 义务](行为规范004.lean#L359) · [第 21 条 · 制定编制主体](条文补录2201.lean#L636) · [第 22 条 · 并列三项任务](条文补录1101.lean#L455) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 25 条 · 义务](行为规范004.lean#L363) · [第 26 条 · 义务](行为规范004.lean#L367) · [第 28 条 · 制定编制主体](条文补录2201.lean#L649) · [第 29 条 · 义务](行为规范004.lean#L371) · [第 31 条 · 列举条件择一核对](条文补录4201.lean#L179) · [第 33 条 · 任一情形](条文补录002.lean#L383) |
| [浙江省实施《中华人民共和国农村土地承包法》办法](原文/浙江省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1210) · [第 4 条 · 普遍禁止](条文补录701.lean#L1106) · [第 5 条 · 义务](行为规范004.lean#L378) · [第 8 条 · 条件许可行为](条文补录901.lean#L1299) · [第 10 条 · 条件义务](条文补录401.lean#L1692) · [第 11 条 · 说明与告知内容核对](条文补录3001.lean#L246) · [第 13 条 · 数量下限](条文补录101.lean#L1234) · [第 16 条 · 分句条件义务](条文补录601.lean#L1457) · [第 17 条 · 比例下限](条文补录101.lean#L1247) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 23 条 · 数量上限](条文补录101.lean#L1261) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 26 条 · 条件义务](条文补录401.lean#L1705) · [第 28 条 · 条件义务](条文补录401.lean#L1718) · [第 30 条 · 日数余量](条文补录002.lean#L399) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 32 条 · 条件权利行使](条文补录901.lean#L1312) · [第 33 条 · 列举情形之一](条文补录301.lean#L1227) · [第 34 条 · 条件义务](条文补录401.lean#L1731) · [第 35 条 · 日数余量](条文补录002.lean#L414) · [第 36 条 · 及时办理](条文补录1201.lean#L949) · [第 37 条 · 列举情形之一](条文补录301.lean#L1249) · [第 38 条 · 主体权利行使](条文补录901.lean#L1325) · [第 41 条 · 主体许可行为](条文补录901.lean#L1338) · [第 43 条 · 条件义务](条文补录401.lean#L1744) · [第 44 条 · 期限余量](数值规则.lean#L819) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 48 条 · 任一情形](条文补录002.lean#L428) · [第 50 条 · 罚款区间](条文补录002.lean#L444) · [第 51 条 · 条件义务](条文补录401.lean#L1757) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L193) |
| [浙江省实施《中华人民共和国反恐怖主义法》办法](原文/浙江省实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L1272) · [第 4 条 · 义务](行为规范004.lean#L385) · [第 10 条 · 义务](行为规范004.lean#L389) · [第 11 条 · 义务](行为规范004.lean#L393) · [第 12 条 · 义务](行为规范004.lean#L397) · [第 13 条 · 义务](行为规范004.lean#L401) · [第 14 条 · 加强工作](条文补录1701.lean#L298) · [第 17 条 · 义务](行为规范004.lean#L405) · [第 18 条 · 义务](行为规范004.lean#L409) · [第 20 条 · 义务](行为规范004.lean#L413) · [第 21 条 · 义务](行为规范004.lean#L417) · [第 25 条 · 登记备案要求](条文补录2401.lean#L310) · [第 28 条 · 义务](行为规范004.lean#L421) · [第 31 条 · 义务](行为规范004.lean#L425) · [第 34 条 · 义务](行为规范004.lean#L429) · [第 35 条 · 义务](行为规范004.lean#L433) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L598) · [第 43 条 · 罚款区间](数值规则.lean#L832) · [第 44 条 · 罚款区间](条文补录002.lean#L457) · [第 45 条 · 罚款区间](条文补录002.lean#L470) · [第 47 条 · 任一情形](条文补录002.lean#L483) · [第 48 条 · 施行日](条文补录002.lean#L501) |
| [浙江省实施《中华人民共和国反电信网络诈骗法》办法](原文/浙江省实施《中华人民共和国反电信网络诈骗法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L1288) · [第 3 条 · 义务](行为规范004.lean#L440) · [第 5 条 · 义务](行为规范004.lean#L444) · [第 6 条 · 义务](行为规范004.lean#L448) · [第 8 条 · 义务](行为规范004.lean#L452) · [第 9 条 · 鼓励事项](条文补录1501.lean#L726) · [第 10 条 · 义务](行为规范004.lean#L456) · [第 11 条 · 并列两项任务](条文补录1101.lean#L468) · [第 12 条 · 开展活动](条文补录1701.lean#L311) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 14 条 · 义务](行为规范004.lean#L460) · [第 16 条 · 分句条件义务](条文补录601.lean#L1470) · [第 17 条 · 条件许可行为](条文补录901.lean#L1351) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 21 条 · 行使条件与依据](条文补录2101.lean#L701) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 23 条 · 分句条件义务](条文补录601.lean#L1496) · [第 24 条 · 规定要求核对](条文补录1401.lean#L507) · [第 25 条 · 并列两项任务](条文补录1101.lean#L481) · [第 30 条 · 条件义务](条文补录401.lean#L1770) · [第 34 条 · 阶段义务](条文补录501.lean#L574) · [第 35 条 · 义务](行为规范004.lean#L464) · [第 36 条 · 义务](行为规范004.lean#L468) · [第 37 条 · 义务](行为规范004.lean#L472) · [第 39 条 · 义务](行为规范004.lean#L476) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L611) · [第 41 条 · 罚款区间](条文补录002.lean#L514) · [第 42 条 · 罚款区间](数值规则.lean#L845) · [第 43 条 · 施行日](条文补录002.lean#L528) |
| [浙江省实施《中华人民共和国工会法》办法](原文/浙江省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de) | 50 | [第 2 条 · 条件禁止](条文补录401.lean#L1783) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 6 条 · 义务](行为规范004.lean#L483) · [第 8 条 · 分句条件义务](条文补录601.lean#L1509) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 16 条 · 督促职责核对](条文补录2801.lean#L559) · [第 20 条 · 分句条件义务](条文补录601.lean#L1535) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 23 条 · 督促职责核对](条文补录2801.lean#L572) · [第 25 条 · 协助职责核对](条文补录2801.lean#L585) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 29 条 · 周期办理](条文补录1201.lean#L975) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L571) · [第 33 条 · 数量上限](条文补录101.lean#L1273) · [第 34 条 · 条件义务](条文补录401.lean#L1796) · [第 36 条 · 组织职责核对](条文补录2801.lean#L611) · [第 37 条 · 分句条件义务](条文补录601.lean#L1548) · [第 44 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 46 条 · 任一情形](条文补录002.lean#L541) · [第 47 条 · 列举情形之一](条文补录301.lean#L1304) · [第 48 条 · 条件授权分支核对](条文补录3701.lean#L502) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L624) |
| [浙江省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53) | 30 | [第 3 条 · 决定审批主体](条文补录2201.lean#L662) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 各级职责](条文补录701.lean#L1119) · [第 6 条 · 条件义务](条文补录401.lean#L1809) · [第 7 条 · 义务](行为规范004.lean#L490) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 11 条 · 并列行为核对](条文补录2301.lean#L376) · [第 15 条 · 规划方案核对](条文补录1401.lean#L520) · [第 17 条 · 制定编制主体](条文补录2201.lean#L675) · [第 18 条 · 明示途径核对](条文补录2701.lean#L324) · [第 24 条 · 分句条件义务](条文补录601.lean#L1561) · [第 25 条 · 分句条件禁止](条文补录601.lean#L1574) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1587) · [第 27 条 · 期限余量](数值规则.lean#L858) |
| [浙江省实施《中华人民共和国慈善法》办法](原文/浙江省实施《中华人民共和国慈善法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1325) · [第 3 条 · 义务](行为规范004.lean#L497) · [第 4 条 · 分句条件义务](条文补录601.lean#L1600) · [第 5 条 · 义务](行为规范004.lean#L501) · [第 7 条 · 阶段禁止](条文补录501.lean#L587) · [第 8 条 · 并列公开核对](条文补录2301.lean#L390) · [第 9 条 · 义务](行为规范004.lean#L505) · [第 10 条 · 义务](行为规范004.lean#L509) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 13 条 · 日数余量](条文补录002.lean#L558) · [第 14 条 · 鼓励事项](条文补录1501.lean#L740) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 县级以上职责](条文补录701.lean#L1132) · [第 17 条 · 条件义务](条文补录401.lean#L1822) · [第 18 条 · 数量下限](条文补录101.lean#L1285) · [第 19 条 · 日数余量](条文补录002.lean#L574) · [第 20 条 · 期限余量](数值规则.lean#L871) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 22 条 · 主体许可行为](条文补录901.lean#L1364) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 24 条 · 条件许可行为](条文补录901.lean#L1377) · [第 26 条 · 义务](行为规范004.lean#L513) · [第 27 条 · 义务](行为规范004.lean#L517) · [第 28 条 · 县级以上职责](条文补录701.lean#L1145) · [第 29 条 · 县级以上职责](条文补录701.lean#L1158) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 32 条 · 当时授权分支核对](条文补录3701.lean#L516) · [第 33 条 · 义务](行为规范004.lean#L521) · [第 34 条 · 加强工作](条文补录1701.lean#L324) · [第 35 条 · 阶段义务](条文补录501.lean#L600) |
| [浙江省实施《中华人民共和国教师法》办法](原文/浙江省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a) | 21 | [第 4 条 · 县级以上职责](条文补录701.lean#L1171) · [第 6 条 · 义务](行为规范001.lean#L520) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 9 条 · 义务](行为规范001.lean#L524) · [第 10 条 · 义务](行为规范001.lean#L528) · [第 11 条 · 制定编制主体](条文补录2201.lean#L688) · [第 13 条 · 义务](行为规范001.lean#L532) · [第 14 条 · 并列义务](条文补录402.lean#L15) · [第 17 条 · 分句条件义务](条文补录601.lean#L1613) · [第 19 条 · 条件权利行使](条文补录901.lean#L1390) |
| [浙江省实施《中华人民共和国村民委员会组织法》办法](原文/浙江省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821) | 48 | [第 7 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 9 条 · 义务](行为规范004.lean#L528) · [第 10 条 · 直接负责事项](条文补录801.lean#L611) · [第 12 条 · 提前量](条文补录101.lean#L1298) · [第 13 条 · 比例下限](条文补录101.lean#L1310) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L726) · [第 18 条 · 数量下限](条文补录101.lean#L1324) · [第 19 条 · 义务](行为规范004.lean#L532) · [第 20 条 · 比例下限](条文补录101.lean#L1337) · [第 21 条 · 义务](行为规范004.lean#L536) · [第 22 条 · 比例下限](条文补录101.lean#L1352) · [第 23 条 · 提前量](条文补录101.lean#L1370) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 25 条 · 过半数](条文补录101.lean#L1383) · [第 26 条 · 过半数](条文补录101.lean#L1399) · [第 28 条 · 义务](行为规范004.lean#L540) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 31 条 · 阶段义务](条文补录501.lean#L613) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L740) · [第 35 条 · 期限余量](数值规则.lean#L886) · [第 36 条 · 日数余量](条文补录002.lean#L590) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 38 条 · 义务](行为规范004.lean#L544) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 42 条 · 分句条件义务](条文补录601.lean#L1626) · [第 43 条 · 日数余量](条文补录002.lean#L604) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 45 条 · 任一情形](条文补录002.lean#L622) · [第 46 条 · 组织实施主体](条文补录2201.lean#L701) |
| [浙江省实施《中华人民共和国消费者权益保护法》办法](原文/浙江省实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd) | 41 | [第 4 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L124) · [第 8 条 · 分句条件义务](条文补录601.lean#L1639) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 11 条 · 日数余量](条文补录002.lean#L638) · [第 12 条 · 日数余量](条文补录002.lean#L660) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L1652) · [第 15 条 · 数量下限](条文补录101.lean#L1412) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 18 条 · 日数余量](条文补录002.lean#L675) · [第 19 条 · 数量下限](条文补录101.lean#L1425) · [第 20 条 · 数量下限](条文补录101.lean#L1438) · [第 21 条 · 数量下限](条文补录101.lean#L1451) · [第 22 条 · 分句条件义务](条文补录601.lean#L1665) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L530) · [第 25 条 · 明确事项核对](条文补录3001.lean#L259) · [第 26 条 · 日数余量](条文补录002.lean#L690) · [第 27 条 · 日数余量](条文补录002.lean#L708) · [第 28 条 · 日数余量](条文补录002.lean#L727) · [第 31 条 · 日数余量](条文补录002.lean#L742) · [第 32 条 · 期限余量](数值规则.lean#L899) · [第 33 条 · 工作日数余量](条文补录002.lean#L761) · [第 34 条 · 条件许可行为](条文补录901.lean#L1403) · [第 36 条 · 条件许可行为](条文补录901.lean#L1416) · [第 37 条 · 任一情形](条文补录002.lean#L775) · [第 38 条 · 罚款区间](条文补录002.lean#L792) · [第 40 条 · 条件义务](条文补录402.lean#L28) · [第 41 条 · 施行日](条文补录002.lean#L809) |
| [浙江省实施《中华人民共和国献血法》办法](原文/浙江省实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e) | 29 | [第 2 条 · 义务](行为规范004.lean#L551) · [第 3 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 义务](行为规范004.lean#L555) · [第 6 条 · 义务](行为规范004.lean#L559) · [第 8 条 · 义务](行为规范004.lean#L563) · [第 9 条 · 义务](行为规范004.lean#L567) · [第 10 条 · 义务](行为规范004.lean#L571) · [第 11 条 · 义务](行为规范004.lean#L575) · [第 12 条 · 县级以上职责](条文补录701.lean#L1184) · [第 14 条 · 分句条件义务](条文补录601.lean#L1678) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1691) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 22 条 · 义务](行为规范004.lean#L579) · [第 23 条 · 义务](行为规范004.lean#L583) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L637) · [第 28 条 · 任一情形](条文补录002.lean#L822) |
| [浙江省实施《中华人民共和国矿山安全法》办法](原文/浙江省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9) | 48 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 加强工作](条文补录1701.lean#L337) · [第 5 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 标准规范核对](条文补录1401.lean#L533) · [第 8 条 · 阶段义务](条文补录501.lean#L626) · [第 9 条 · 条件禁止](条文补录402.lean#L41) · [第 10 条 · 办理程度核对](条文补录2501.lean#L325) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 12 条 · 编制文件](条文补录1601.lean#L623) · [第 15 条 · 条件义务](条文补录402.lean#L54) · [第 16 条 · 义务](行为规范004.lean#L590) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 24 条 · 并列依据核对](条文补录2301.lean#L418) · [第 26 条 · 办理程度核对](条文补录2501.lean#L338) · [第 27 条 · 义务](行为规范004.lean#L594) · [第 28 条 · 分句条件禁止](条文补录601.lean#L1704) · [第 30 条 · 义务](行为规范004.lean#L598) · [第 34 条 · 行使条件与完整事项](条文补录2101.lean#L714) · [第 36 条 · 逐项分工核对](条文补录4301.lean#L140) · [第 37 条 · 立即办理](条文补录1201.lean#L1001) · [第 40 条 · 责令事项核对](条文补录2601.lean#L110) · [第 41 条 · 罚款区间](条文补录002.lean#L839) · [第 42 条 · 罚款区间](数值规则.lean#L914) · [第 43 条 · 限期指令核对](条文补录2601.lean#L124) |
| [浙江省实施《中华人民共和国老年人权益保障法》办法](原文/浙江省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150) | 36 | [第 4 条 · 义务](行为规范001.lean#L539) · [第 5 条 · 义务](行为规范001.lean#L543) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 10 条 · 义务](行为规范001.lean#L547) · [第 11 条 · 义务](行为规范001.lean#L551) · [第 12 条 · 阶段义务](条文补录501.lean#L639) · [第 14 条 · 条件义务](条文补录402.lean#L67) · [第 15 条 · 主体许可行为](条文补录901.lean#L1429) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 17 条 · 义务](行为规范001.lean#L555) · [第 18 条 · 义务](行为规范001.lean#L559) · [第 19 条 · 并列义务](条文补录402.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L563) · [第 21 条 · 开展活动](条文补录1701.lean#L350) · [第 22 条 · 义务](行为规范001.lean#L567) · [第 23 条 · 义务](行为规范001.lean#L571) · [第 24 条 · 鼓励事项](条文补录1501.lean#L768) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L782) · [第 27 条 · 制定编制主体](条文补录2201.lean#L714) · [第 29 条 · 各级职责](条文补录701.lean#L1197) · [第 30 条 · 义务](行为规范001.lean#L575) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L221) |
| [浙江省实施《中华人民共和国节约能源法》办法](原文/浙江省实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4) | 53 | [第 3 条 · 原则适用核对](条文补录3801.lean#L250) · [第 4 条 · 义务](行为规范004.lean#L605) · [第 5 条 · 义务](行为规范004.lean#L609) · [第 6 条 · 义务](行为规范004.lean#L613) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1210) · [第 9 条 · 义务](行为规范004.lean#L617) · [第 10 条 · 分项义务](条文补录301.lean#L1341) · [第 11 条 · 鼓励事项](条文补录1501.lean#L796) · [第 12 条 · 义务](行为规范004.lean#L621) · [第 13 条 · 县级以上职责](条文补录701.lean#L1223) · [第 15 条 · 两项禁止](条文补录601.lean#L1717) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 18 条 · 任一情形](条文补录002.lean#L852) · [第 19 条 · 条件禁止](条文补录402.lean#L93) · [第 21 条 · 义务](行为规范004.lean#L625) · [第 22 条 · 义务](行为规范004.lean#L629) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 24 条 · 义务](行为规范004.lean#L633) · [第 26 条 · 鼓励事项](条文补录1501.lean#L810) · [第 27 条 · 义务](行为规范004.lean#L637) · [第 28 条 · 加强工作](条文补录1701.lean#L363) · [第 29 条 · 义务](行为规范004.lean#L641) · [第 30 条 · 鼓励事项](条文补录1501.lean#L824) · [第 31 条 · 规定要求核对](条文补录1401.lean#L546) · [第 32 条 · 义务](行为规范004.lean#L645) · [第 33 条 · 义务](行为规范004.lean#L649) · [第 34 条 · 义务](行为规范004.lean#L653) · [第 35 条 · 义务](行为规范004.lean#L657) · [第 36 条 · 义务](行为规范004.lean#L661) · [第 37 条 · 层级履行核对](条文补录4701.lean#L13) · [第 38 条 · 义务](行为规范004.lean#L665) · [第 39 条 · 义务](行为规范004.lean#L669) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 41 条 · 义务](行为规范004.lean#L673) · [第 42 条 · 义务](行为规范004.lean#L677) · [第 43 条 · 义务](行为规范004.lean#L681) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L650) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 49 条 · 罚款区间](条文补录002.lean#L869) · [第 50 条 · 罚款区间](数值规则.lean#L927) · [第 51 条 · 任一情形](条文补录002.lean#L882) |
| [浙江省实施《中华人民共和国道路交通安全法》办法](原文/浙江省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa) | 95 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 义务](行为规范004.lean#L688) · [第 4 条 · 并列三项任务](条文补录1101.lean#L494) · [第 5 条 · 义务](行为规范004.lean#L692) · [第 7 条 · 日数余量](条文补录002.lean#L901) · [第 9 条 · 数量上限](条文补录101.lean#L1463) · [第 10 条 · 数量上限](条文补录101.lean#L1479) · [第 14 条 · 标准规范核对](条文补录1401.lean#L559) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 18 条 · 义务](行为规范004.lean#L696) · [第 19 条 · 义务](行为规范004.lean#L700) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 23 条 · 标准规范核对](条文补录1401.lean#L572) · [第 24 条 · 条件许可行为](条文补录901.lean#L1442) · [第 25 条 · 日数余量](条文补录002.lean#L914) · [第 29 条 · 逐年办理](条文补录1201.lean#L1014) · [第 30 条 · 义务](行为规范004.lean#L704) · [第 31 条 · 义务](行为规范004.lean#L708) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L652) · [第 34 条 · 分句条件义务](条文补录601.lean#L1730) · [第 36 条 · 义务](行为规范004.lean#L712) · [第 37 条 · 分句条件义务](条文补录601.lean#L1743) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 42 条 · 阶段义务](条文补录501.lean#L665) · [第 48 条 · 分项义务](条文补录301.lean#L1361) · [第 49 条 · 禁止行为](条文补录002.lean#L928) · [第 50 条 · 数量上限](条文补录101.lean#L1492) · [第 51 条 · 分项义务](条文补录301.lean#L1381) · [第 52 条 · 分句条件义务](条文补录601.lean#L1756) · [第 54 条 · 条件义务](条文补录402.lean#L106) · [第 57 条 · 日数余量](条文补录002.lean#L946) · [第 58 条 · 数量上限](条文补录101.lean#L1511) · [第 59 条 · 比例上限](条文补录101.lean#L1522) · [第 65 条 · 义务](行为规范004.lean#L716) · [第 68 条 · 数量下限](条文补录101.lean#L1538) · [第 69 条 · 罚款上限](条文补录101.lean#L1549) · [第 75 条 · 列举情形之一](条文补录301.lean#L1400) · [第 78 条 · 任一情形](条文补录002.lean#L966) · [第 83 条 · 罚款区间](数值规则.lean#L940) · [第 85 条 · 罚款区间](条文补录002.lean#L990) · [第 86 条 · 罚款区间](条文补录002.lean#L1005) · [第 87 条 · 阶段义务](条文补录501.lean#L678) · [第 89 条 · 列举行为行政处分核对](条文补录3401.lean#L138) · [第 91 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 94 条 · 条件义务](条文补录402.lean#L119) |
| [浙江省审计条例](原文/浙江省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee) | 57 | [第 5 条 · 义务](行为规范004.lean#L723) · [第 7 条 · 义务](行为规范004.lean#L727) · [第 8 条 · 义务](行为规范004.lean#L731) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 11 条 · 分项义务](条文补录301.lean#L1424) · [第 15 条 · 县级以上职责](条文补录701.lean#L1236) · [第 16 条 · 加强工作](条文补录1701.lean#L376) · [第 19 条 · 行使条件与完整事项](条文补录2101.lean#L766) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 23 条 · 日数余量](条文补录002.lean#L1020) · [第 24 条 · 义务](行为规范004.lean#L735) · [第 25 条 · 义务](行为规范004.lean#L739) · [第 27 条 · 阶段义务](条文补录501.lean#L691) · [第 28 条 · 期限余量](数值规则.lean#L957) · [第 29 条 · 条件义务](条文补录402.lean#L132) · [第 30 条 · 义务](行为规范004.lean#L743) · [第 31 条 · 日数余量](条文补录002.lean#L1035) · [第 33 条 · 并列两项任务](条文补录1101.lean#L507) · [第 34 条 · 义务](行为规范004.lean#L747) · [第 35 条 · 义务](行为规范004.lean#L751) · [第 36 条 · 加强工作](条文补录1701.lean#L389) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 39 条 · 义务](行为规范004.lean#L755) · [第 40 条 · 条件禁止](条文补录402.lean#L145) · [第 41 条 · 条件权利行使](条文补录901.lean#L1455) · [第 42 条 · 分句条件义务](条文补录601.lean#L1782) · [第 43 条 · 督促职责核对](条文补录2801.lean#L637) · [第 44 条 · 义务](行为规范004.lean#L759) · [第 45 条 · 义务](行为规范004.lean#L763) · [第 46 条 · 义务](行为规范004.lean#L767) · [第 47 条 · 规定要求核对](条文补录1401.lean#L585) · [第 48 条 · 义务](行为规范004.lean#L771) · [第 49 条 · 义务](行为规范004.lean#L775) · [第 52 条 · 许可条件与依据](条文补录2101.lean#L779) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L663) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 55 条 · 任一情形](条文补录002.lean#L1050) · [第 57 条 · 施行日](条文补录002.lean#L1068) |
| [浙江省家庭教育促进条例](原文/浙江省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L1445) · [第 5 条 · 义务](行为规范004.lean#L782) · [第 6 条 · 协助职责核对](条文补录2801.lean#L650) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 9 条 · 参加职责核对](条文补录2801.lean#L676) · [第 10 条 · 义务](行为规范004.lean#L786) · [第 11 条 · 义务](行为规范004.lean#L790) · [第 12 条 · 直接负责事项](条文补录801.lean#L641) · [第 13 条 · 义务](行为规范004.lean#L794) · [第 14 条 · 义务](行为规范004.lean#L798) · [第 15 条 · 义务](行为规范004.lean#L802) · [第 16 条 · 义务](行为规范004.lean#L806) · [第 17 条 · 县级以上职责](条文补录701.lean#L1249) · [第 18 条 · 义务](行为规范004.lean#L810) · [第 19 条 · 义务](行为规范004.lean#L814) · [第 20 条 · 义务](行为规范004.lean#L818) · [第 21 条 · 义务](行为规范004.lean#L822) · [第 22 条 · 义务](行为规范004.lean#L826) · [第 23 条 · 义务](行为规范004.lean#L830) · [第 24 条 · 村居委员会职责](条文补录701.lean#L1262) · [第 25 条 · 义务](行为规范004.lean#L834) · [第 27 条 · 周期办理](条文补录1201.lean#L1027) · [第 29 条 · 鼓励事项](条文补录1501.lean#L852) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L676) · [第 33 条 · 任一情形](条文补录002.lean#L1081) · [第 35 条 · 施行日](条文补录002.lean#L1097) |
| [浙江省家政服务条例](原文/浙江省家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L1462) · [第 3 条 · 义务](行为规范004.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 5 条 · 义务](行为规范004.lean#L845) · [第 6 条 · 义务](行为规范004.lean#L849) · [第 8 条 · 日数余量](条文补录002.lean#L1110) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 13 条 · 义务](行为规范004.lean#L853) · [第 14 条 · 义务](行为规范004.lean#L857) · [第 15 条 · 鼓励事项](条文补录1501.lean#L866) · [第 16 条 · 义务](行为规范004.lean#L861) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 19 条 · 并列行为核对](条文补录2301.lean#L432) · [第 22 条 · 期限余量](数值规则.lean#L971) · [第 23 条 · 禁止行为](条文补录002.lean#L1125) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1795) · [第 25 条 · 禁止行为](条文补录002.lean#L1143) · [第 26 条 · 禁止行为](条文补录002.lean#L1162) · [第 27 条 · 会同办理](条文补录1201.lean#L1040) · [第 28 条 · 义务](行为规范004.lean#L865) · [第 29 条 · 条件义务](条文补录402.lean#L158) · [第 30 条 · 义务](行为规范004.lean#L869) · [第 31 条 · 主体许可行为](条文补录901.lean#L1468) · [第 32 条 · 支持职责核对](条文补录2801.lean#L689) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L1275) · [第 35 条 · 并列两项任务](条文补录1101.lean#L520) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L689) · [第 39 条 · 罚款区间](条文补录002.lean#L1179) · [第 40 条 · 罚款区间](条文补录002.lean#L1192) · [第 41 条 · 罚款区间](条文补录002.lean#L1205) · [第 42 条 · 罚款区间](条文补录002.lean#L1219) · [第 43 条 · 施行日](条文补录002.lean#L1232) |
| [浙江省少数民族权益保障条例](原文/浙江省少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77) | 43 | [第 2 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 3 条 · 并列义务](条文补录402.lean#L171) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L582) · [第 6 条 · 并列三项任务](条文补录1101.lean#L533) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1053) · [第 9 条 · 加强工作](条文补录1701.lean#L402) · [第 10 条 · 阶段禁止](条文补录501.lean#L704) · [第 14 条 · 义务](行为规范001.lean#L586) · [第 15 条 · 义务](行为规范001.lean#L590) · [第 19 条 · 并列行为核对](条文补录2301.lean#L446) · [第 20 条 · 义务](行为规范001.lean#L594) · [第 21 条 · 义务](行为规范001.lean#L598) · [第 22 条 · 义务](行为规范001.lean#L602) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 支持事项](条文补录1501.lean#L880) · [第 26 条 · 义务](行为规范001.lean#L610) · [第 27 条 · 加强工作](条文补录1701.lean#L415) · [第 29 条 · 各级职责](条文补录701.lean#L1288) · [第 30 条 · 并列四项任务](条文补录1101.lean#L546) · [第 31 条 · 并列行为核对](条文补录2301.lean#L460) · [第 33 条 · 加强工作](条文补录1701.lean#L428) · [第 34 条 · 义务](行为规范001.lean#L614) · [第 36 条 · 分项义务](条文补录301.lean#L1480) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 38 条 · 义务](行为规范001.lean#L618) · [第 39 条 · 条件义务](条文补录402.lean#L184) · [第 40 条 · 职责分工事项](条文补录801.lean#L671) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L166) |
| [浙江省就业促进条例](原文/浙江省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9) | 74 | [第 2 条 · 地域和事项](条文补录301.lean#L1509) · [第 4 条 · 义务](行为规范004.lean#L876) · [第 5 条 · 义务](行为规范004.lean#L880) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1301) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 8 条 · 义务](行为规范004.lean#L884) · [第 9 条 · 义务](行为规范004.lean#L888) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L572) · [第 11 条 · 义务](行为规范004.lean#L892) · [第 12 条 · 义务](行为规范004.lean#L896) · [第 13 条 · 义务](行为规范004.lean#L900) · [第 14 条 · 办理程度核对](条文补录2501.lean#L364) · [第 15 条 · 并列依据核对](条文补录2301.lean#L474) · [第 18 条 · 义务](行为规范004.lean#L904) · [第 19 条 · 并列两项任务](条文补录1101.lean#L559) · [第 21 条 · 县级以上职责](条文补录701.lean#L1314) · [第 22 条 · 义务](行为规范004.lean#L908) · [第 23 条 · 义务](行为规范004.lean#L912) · [第 24 条 · 会同办理](条文补录1201.lean#L1066) · [第 25 条 · 鼓励事项](条文补录1501.lean#L894) · [第 26 条 · 义务](行为规范004.lean#L916) · [第 27 条 · 义务](行为规范004.lean#L920) · [第 28 条 · 义务](行为规范004.lean#L924) · [第 29 条 · 义务](行为规范004.lean#L928) · [第 30 条 · 义务](行为规范004.lean#L932) · [第 31 条 · 义务](行为规范004.lean#L936) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 33 条 · 义务](行为规范004.lean#L940) · [第 34 条 · 义务](行为规范004.lean#L944) · [第 35 条 · 义务](行为规范004.lean#L948) · [第 36 条 · 义务](行为规范004.lean#L952) · [第 37 条 · 义务](行为规范004.lean#L956) · [第 38 条 · 县级以上职责](条文补录701.lean#L1327) · [第 39 条 · 会同办理](条文补录1201.lean#L1079) · [第 40 条 · 职责分工事项](条文补录801.lean#L686) · [第 41 条 · 义务](行为规范004.lean#L960) · [第 42 条 · 义务](行为规范004.lean#L964) · [第 43 条 · 义务](行为规范004.lean#L968) · [第 44 条 · 义务](行为规范004.lean#L972) · [第 45 条 · 加强工作](条文补录1701.lean#L441) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 47 条 · 义务](行为规范004.lean#L976) · [第 48 条 · 义务](行为规范004.lean#L980) · [第 49 条 · 义务](行为规范004.lean#L984) · [第 50 条 · 义务](行为规范004.lean#L988) · [第 51 条 · 义务](行为规范004.lean#L992) · [第 52 条 · 义务](行为规范004.lean#L996) · [第 53 条 · 社会公开](条文补录1201.lean#L1092) · [第 54 条 · 数量下限](条文补录101.lean#L1564) · [第 56 条 · 分句条件义务](条文补录601.lean#L1808) · [第 57 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 58 条 · 义务](行为规范004.lean#L1000) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 60 条 · 义务](行为规范004.lean#L1004) · [第 61 条 · 周期办理](条文补录1201.lean#L1105) · [第 62 条 · 办理程度核对](条文补录2501.lean#L377) · [第 63 条 · 义务](行为规范004.lean#L1008) · [第 67 条 · 及时办理](条文补录1201.lean#L1118) · [第 68 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L702) · [第 71 条 · 罚款区间](条文补录002.lean#L1245) · [第 72 条 · 罚款区间](数值规则.lean#L985) · [第 74 条 · 施行日](条文补录002.lean#L1258) |
| [浙江省工会劳动法律监督条例](原文/浙江省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L1525) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 5 条 · 义务](行为规范004.lean#L1015) · [第 6 条 · 分句条件义务](条文补录601.lean#L1821) · [第 8 条 · 义务](行为规范004.lean#L1019) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 12 条 · 分项义务](条文补录301.lean#L1542) · [第 13 条 · 条件义务](条文补录402.lean#L197) · [第 14 条 · 条件下的义务与禁止](条文补录602.lean#L14) · [第 16 条 · 并列两项任务](条文补录1101.lean#L572) · [第 17 条 · 工作日数余量](条文补录002.lean#L1271) · [第 18 条 · 及时办理](条文补录1201.lean#L1131) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 22 条 · 期限余量](数值规则.lean#L998) · [第 23 条 · 任一情形](条文补录002.lean#L1286) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L715) · [第 26 条 · 责令事项核对](条文补录2601.lean#L138) · [第 27 条 · 罚款区间](条文补录002.lean#L1302) · [第 32 条 · 制定编制主体](条文补录2201.lean#L727) |
| [浙江省工伤保险条例](原文/浙江省工伤保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1562) · [第 3 条 · 县级以上职责](条文补录701.lean#L1340) · [第 4 条 · 义务](行为规范004.lean#L1026) · [第 5 条 · 义务](行为规范004.lean#L1030) · [第 6 条 · 义务](行为规范004.lean#L1034) · [第 8 条 · 制定编制主体](条文补录2201.lean#L740) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 义务](行为规范004.lean#L1038) · [第 11 条 · 日数余量](条文补录002.lean#L1315) · [第 12 条 · 期限余量](数值规则.lean#L1011) · [第 14 条 · 条件义务](条文补录402.lean#L210) · [第 15 条 · 明确事项核对](条文补录3001.lean#L272) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 21 条 · 直接负责事项](条文补录801.lean#L701) · [第 22 条 · 任一情形](条文补录002.lean#L1330) · [第 25 条 · 办理管理主体](条文补录2201.lean#L753) · [第 30 条 · 义务](行为规范004.lean#L1042) · [第 35 条 · 未满周岁](条文补录101.lean#L1575) · [第 37 条 · 会同分工核对](条文补录4401.lean#L12) |
| [浙江省平安建设条例](原文/浙江省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579) | 66 | [第 2 条 · 地域和事项](条文补录301.lean#L1578) · [第 5 条 · 并列两项任务](条文补录1101.lean#L585) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 7 条 · 分项义务](条文补录301.lean#L1594) · [第 8 条 · 义务](行为规范001.lean#L625) · [第 9 条 · 义务](行为规范001.lean#L629) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 12 条 · 义务](行为规范001.lean#L633) · [第 13 条 · 义务](行为规范001.lean#L637) · [第 14 条 · 及时办理](条文补录1201.lean#L1144) · [第 15 条 · 义务](行为规范001.lean#L641) · [第 16 条 · 分句条件义务](条文补录602.lean#L27) · [第 17 条 · 并列行为核对](条文补录2301.lean#L488) · [第 18 条 · 分句条件义务](条文补录602.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L645) · [第 21 条 · 义务](行为规范001.lean#L649) · [第 22 条 · 义务](行为规范001.lean#L653) · [第 23 条 · 义务](行为规范001.lean#L657) · [第 24 条 · 义务](行为规范001.lean#L661) · [第 25 条 · 义务](行为规范001.lean#L665) · [第 26 条 · 加强工作](条文补录1701.lean#L454) · [第 27 条 · 义务](行为规范001.lean#L669) · [第 28 条 · 义务](行为规范001.lean#L673) · [第 29 条 · 义务](行为规范001.lean#L677) · [第 30 条 · 并列两项任务](条文补录1101.lean#L598) · [第 31 条 · 义务](行为规范001.lean#L681) · [第 32 条 · 义务](行为规范001.lean#L685) · [第 33 条 · 及时办理](条文补录1201.lean#L1157) · [第 34 条 · 义务](行为规范001.lean#L689) · [第 35 条 · 义务](行为规范001.lean#L693) · [第 36 条 · 义务](行为规范001.lean#L697) · [第 37 条 · 条件义务](条文补录402.lean#L223) · [第 38 条 · 各级职责](条文补录701.lean#L1353) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 41 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 43 条 · 义务](行为规范001.lean#L701) · [第 44 条 · 各级职责](条文补录701.lean#L1379) · [第 45 条 · 并列行为核对](条文补录2301.lean#L502) · [第 46 条 · 加强工作](条文补录1701.lean#L467) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 49 条 · 义务](行为规范001.lean#L705) · [第 50 条 · 义务](行为规范001.lean#L709) · [第 51 条 · 义务](行为规范001.lean#L713) · [第 52 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 53 条 · 义务](行为规范001.lean#L717) · [第 54 条 · 并列两项任务](条文补录1101.lean#L611) · [第 55 条 · 县级以上职责](条文补录701.lean#L1392) · [第 56 条 · 义务](行为规范001.lean#L721) · [第 57 条 · 各级职责](条文补录701.lean#L1405) · [第 58 条 · 义务](行为规范001.lean#L725) · [第 59 条 · 各级职责](条文补录701.lean#L1418) · [第 60 条 · 义务](行为规范001.lean#L729) · [第 61 条 · 义务](行为规范001.lean#L733) · [第 62 条 · 义务与禁止](条文补录602.lean#L53) · [第 63 条 · 义务](行为规范001.lean#L737) · [第 64 条 · 组织职责核对](条文补录2801.lean#L728) |
| [浙江省广告管理条例](原文/浙江省广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1616) · [第 3 条 · 义务](行为规范004.lean#L1049) · [第 5 条 · 条件义务](条文补录402.lean#L236) · [第 7 条 · 任一情形](条文补录002.lean#L1346) · [第 8 条 · 列举情形之一](条文补录301.lean#L1634) · [第 9 条 · 分句条件义务](条文补录602.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 14 条 · 条件义务](条文补录402.lean#L249) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 16 条 · 数量下限](条文补录101.lean#L1588) · [第 18 条 · 列举情形之一](条文补录301.lean#L1655) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 21 条 · 条件义务](条文补录402.lean#L262) · [第 22 条 · 条件义务](条文补录402.lean#L275) · [第 23 条 · 任一情形](条文补录002.lean#L1364) · [第 24 条 · 标准规范核对](条文补录1401.lean#L611) · [第 25 条 · 义务](行为规范004.lean#L1053) · [第 26 条 · 分句条件义务](条文补录602.lean#L79) · [第 27 条 · 阶段义务](条文补录501.lean#L730) · [第 28 条 · 期限余量](数值规则.lean#L1025) · [第 29 条 · 义务](行为规范004.lean#L1057) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L728) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 35 条 · 任一情形](条文补录002.lean#L1381) · [第 36 条 · 罚款区间](条文补录002.lean#L1399) · [第 37 条 · 罚款上限](条文补录101.lean#L1601) · [第 38 条 · 罚款区间](条文补录002.lean#L1412) · [第 39 条 · 罚款上限](条文补录101.lean#L1612) · [第 40 条 · 施行日](条文补录002.lean#L1425) |
| [浙江省广播电视管理条例](原文/浙江省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L1675) · [第 5 条 · 义务](行为规范004.lean#L1064) · [第 7 条 · 职责分工事项](条文补录801.lean#L716) · [第 10 条 · 全部条件](条文补录002.lean#L1438) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 15 条 · 条件义务](条文补录402.lean#L288) · [第 17 条 · 禁止](行为规范004.lean#L1068) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 24 条 · 规定要求核对](条文补录1401.lean#L624) · [第 26 条 · 规定要求核对](条文补录1401.lean#L637) · [第 29 条 · 义务](行为规范004.lean#L1072) · [第 30 条 · 办理管理主体](条文补录2201.lean#L766) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 32 条 · 标准规范核对](条文补录1401.lean#L650) · [第 33 条 · 标准规范核对](条文补录1401.lean#L663) · [第 34 条 · 主体许可行为](条文补录901.lean#L1481) · [第 37 条 · 倍数罚款](条文补录101.lean#L1623) · [第 39 条 · 罚款上限](条文补录101.lean#L1637) · [第 40 条 · 罚款区间](条文补录002.lean#L1458) · [第 41 条 · 罚款区间](数值规则.lean#L1038) · [第 44 条 · 条件许可行为](条文补录901.lean#L1494) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L180) |
| [浙江省建筑业管理条例](原文/浙江省建筑业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L1691) · [第 12 条 · 条件禁止](条文补录402.lean#L301) · [第 13 条 · 义务](行为规范004.lean#L1079) · [第 17 条 · 条件义务](条文补录402.lean#L314) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 23 条 · 标准规范核对](条文补录1401.lean#L676) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 25 条 · 阶段义务](条文补录501.lean#L743) · [第 27 条 · 标准规范核对](条文补录1401.lean#L689) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 41 条 · 罚款区间](数值规则.lean#L1051) · [第 42 条 · 倍数罚款](条文补录101.lean#L1648) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L767) |
| [浙江省建设工程勘察设计管理条例](原文/浙江省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e) | 44 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 义务](行为规范004.lean#L1086) · [第 7 条 · 义务](行为规范004.lean#L1090) · [第 8 条 · 规定要求核对](条文补录1401.lean#L702) · [第 10 条 · 禁止](行为规范004.lean#L1094) · [第 12 条 · 义务与禁止](条文补录602.lean#L92) · [第 13 条 · 主体许可行为](条文补录901.lean#L1507) · [第 14 条 · 条件义务](条文补录402.lean#L327) · [第 15 条 · 条件许可行为](条文补录901.lean#L1520) · [第 16 条 · 义务](行为规范004.lean#L1098) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 18 条 · 义务](行为规范004.lean#L1102) · [第 19 条 · 义务](行为规范004.lean#L1106) · [第 21 条 · 标准规范核对](条文补录1401.lean#L715) · [第 22 条 · 标准规范核对](条文补录1401.lean#L728) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 24 条 · 并列行为核对](条文补录2301.lean#L516) · [第 25 条 · 会同办理](条文补录1201.lean#L1170) · [第 26 条 · 义务](行为规范004.lean#L1110) · [第 27 条 · 条件禁止](条文补录402.lean#L340) · [第 28 条 · 义务](行为规范004.lean#L1114) · [第 31 条 · 义务](行为规范004.lean#L1118) · [第 32 条 · 义务](行为规范004.lean#L1122) · [第 33 条 · 义务](行为规范004.lean#L1126) · [第 34 条 · 义务](行为规范004.lean#L1130) · [第 35 条 · 义务](行为规范004.lean#L1134) · [第 36 条 · 罚款区间](条文补录002.lean#L1472) · [第 37 条 · 罚款区间](条文补录002.lean#L1488) · [第 39 条 · 罚款区间](数值规则.lean#L1071) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L793) |
| [浙江省建设工程监理管理条例](原文/浙江省建设工程监理管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a) | 34 | [第 3 条 · 县级以上职责](条文补录701.lean#L1431) · [第 5 条 · 并列原则核对](条文补录1401.lean#L741) · [第 7 条 · 禁止](行为规范005.lean#L12) · [第 8 条 · 条件禁止](条文补录402.lean#L353) · [第 9 条 · 禁止](行为规范005.lean#L16) · [第 10 条 · 条件义务](条文补录402.lean#L366) · [第 12 条 · 主体许可行为](条文补录901.lean#L1533) · [第 14 条 · 条件义务](条文补录402.lean#L379) · [第 15 条 · 阶段义务](条文补录501.lean#L756) · [第 16 条 · 并列义务](条文补录402.lean#L392) · [第 17 条 · 条件义务](条文补录402.lean#L405) · [第 18 条 · 条件义务](条文补录402.lean#L418) · [第 20 条 · 义务](行为规范005.lean#L20) · [第 21 条 · 条件权利行使](条文补录901.lean#L1546) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L831) · [第 24 条 · 倍数罚款](条文补录101.lean#L1666) · [第 25 条 · 罚款区间](条文补录002.lean#L1503) · [第 26 条 · 罚款区间](数值规则.lean#L1084) · [第 28 条 · 罚款区间](条文补录002.lean#L1516) · [第 30 条 · 倍数罚款](条文补录101.lean#L1681) · [第 31 条 · 罚款区间](条文补录002.lean#L1531) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L806) |
| [浙江省建设工程质量管理条例](原文/浙江省建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328) | 43 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 11 条 · 日数余量](条文补录002.lean#L1546) · [第 12 条 · 加强工作](条文补录1701.lean#L480) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L754) · [第 16 条 · 清单义务适用](条文补录2001.lean#L223) · [第 20 条 · 标准规范核对](条文补录1401.lean#L754) · [第 32 条 · 期限余量](数值规则.lean#L1097) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L819) |
| [浙江省开发区条例](原文/浙江省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L1707) · [第 4 条 · 支持事项](条文补录1501.lean#L922) · [第 5 条 · 义务](行为规范001.lean#L744) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 7 条 · 义务](行为规范001.lean#L748) · [第 8 条 · 制定编制主体](条文补录2201.lean#L779) · [第 9 条 · 鼓励事项](条文补录1501.lean#L936) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1183) · [第 11 条 · 分项义务](条文补录301.lean#L1725) · [第 12 条 · 并列公开核对](条文补录2301.lean#L530) · [第 14 条 · 义务](行为规范001.lean#L752) · [第 15 条 · 并列义务](条文补录402.lean#L431) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L1203) · [第 17 条 · 县级以上职责](条文补录701.lean#L1444) · [第 18 条 · 会同办理](条文补录1201.lean#L1196) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 21 条 · 鼓励事项](条文补录1501.lean#L950) · [第 22 条 · 义务](行为规范001.lean#L756) · [第 23 条 · 义务](行为规范001.lean#L760) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 25 条 · 义务](行为规范001.lean#L764) · [第 26 条 · 义务](行为规范001.lean#L768) · [第 27 条 · 鼓励事项](条文补录1501.lean#L964) · [第 28 条 · 义务](行为规范001.lean#L772) · [第 29 条 · 义务](行为规范001.lean#L776) · [第 30 条 · 义务](行为规范001.lean#L780) · [第 31 条 · 义务](行为规范001.lean#L784) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 33 条 · 义务](行为规范001.lean#L788) · [第 34 条 · 义务](行为规范001.lean#L792) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L194) |
| [浙江省征兵工作条例](原文/浙江省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f) | 46 | [第 6 条 · 义务](行为规范005.lean#L27) · [第 8 条 · 义务](行为规范005.lean#L31) · [第 9 条 · 义务](行为规范005.lean#L35) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L1457) · [第 13 条 · 义务](行为规范005.lean#L39) · [第 14 条 · 并列义务](条文补录402.lean#L444) · [第 15 条 · 阶段义务](条文补录501.lean#L769) · [第 17 条 · 组织实施主体](条文补录2201.lean#L792) · [第 18 条 · 办理程度核对](条文补录2501.lean#L416) · [第 19 条 · 并列义务](条文补录402.lean#L457) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 23 条 · 义务与禁止](条文补录602.lean#L105) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L1470) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 27 条 · 办理管理主体](条文补录2201.lean#L805) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 31 条 · 分句条件义务](条文补录602.lean#L118) · [第 32 条 · 鼓励事项](条文补录1501.lean#L978) · [第 34 条 · 清单权利适用](条文补录2001.lean#L237) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L131) · [第 36 条 · 制定编制主体](条文补录2201.lean#L818) · [第 37 条 · 罚款区间](数值规则.lean#L1110) · [第 38 条 · 罚款区间](条文补录002.lean#L1561) · [第 39 条 · 罚款区间](条文补录002.lean#L1574) · [第 40 条 · 任一情形](条文补录002.lean#L1587) · [第 41 条 · 罚款区间](条文补录002.lean#L1603) · [第 42 条 · 任一情形](条文补录002.lean#L1622) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L832) |
| [浙江省志愿服务条例](原文/浙江省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1748) · [第 4 条 · 义务](行为规范005.lean#L46) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1483) · [第 7 条 · 组织职责核对](条文补录2801.lean#L741) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 10 条 · 条件义务](条文补录402.lean#L470) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L156) · [第 12 条 · 分项义务](条文补录301.lean#L1764) · [第 13 条 · 主体许可行为](条文补录901.lean#L1559) · [第 15 条 · 分项义务](条文补录301.lean#L1785) · [第 16 条 · 加强工作](条文补录1701.lean#L493) · [第 18 条 · 两项禁止](条文补录602.lean#L144) · [第 19 条 · 适应关系核对](条文补录2701.lean#L467) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L157) · [第 21 条 · 列举情形之一](条文补录301.lean#L1807) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 23 条 · 阶段义务](条文补录501.lean#L782) · [第 24 条 · 禁止](行为规范005.lean#L50) · [第 25 条 · 普遍禁止](条文补录701.lean#L1496) · [第 26 条 · 鼓励事项](条文补录1501.lean#L992) · [第 27 条 · 义务](行为规范005.lean#L54) · [第 28 条 · 须事先取得同意](条文补录1301.lean#L806) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1209) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 31 条 · 义务](行为规范005.lean#L58) · [第 32 条 · 义务](行为规范005.lean#L62) · [第 33 条 · 并列行为核对](条文补录2301.lean#L544) · [第 37 条 · 施行日](条文补录002.lean#L1639) |
| [浙江省快递业促进条例](原文/浙江省快递业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925) | 49 | [第 3 条 · 义务](行为规范005.lean#L69) · [第 4 条 · 条件许可行为](条文补录901.lean#L1572) · [第 5 条 · 义务](行为规范005.lean#L73) · [第 6 条 · 县级以上职责](条文补录701.lean#L1509) · [第 7 条 · 义务](行为规范005.lean#L77) · [第 8 条 · 义务](行为规范005.lean#L81) · [第 9 条 · 义务](行为规范005.lean#L85) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 12 条 · 数量上限](条文补录101.lean#L1695) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 14 条 · 义务](行为规范005.lean#L89) · [第 15 条 · 分项义务](条文补录301.lean#L1830) · [第 18 条 · 组织活动](条文补录1701.lean#L506) · [第 19 条 · 义务](行为规范005.lean#L93) · [第 20 条 · 义务](行为规范005.lean#L97) · [第 21 条 · 县级以上职责](条文补录701.lean#L1522) · [第 22 条 · 县级以上职责](条文补录701.lean#L1535) · [第 23 条 · 义务](行为规范005.lean#L101) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 26 条 · 义务](行为规范005.lean#L105) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 28 条 · 条件义务](条文补录402.lean#L483) · [第 29 条 · 阶段义务](条文补录501.lean#L795) · [第 30 条 · 义务](行为规范005.lean#L109) · [第 31 条 · 义务](行为规范005.lean#L113) · [第 33 条 · 数量下限](条文补录101.lean#L1712) · [第 34 条 · 义务](行为规范005.lean#L117) · [第 35 条 · 义务](行为规范005.lean#L121) · [第 36 条 · 条件下的义务与禁止](条文补录602.lean#L183) · [第 37 条 · 期限余量](数值规则.lean#L1123) · [第 38 条 · 条件义务](条文补录402.lean#L496) · [第 39 条 · 主体许可行为](条文补录901.lean#L1585) · [第 40 条 · 义务](行为规范005.lean#L125) · [第 41 条 · 并列两项任务](条文补录1101.lean#L624) · [第 42 条 · 义务](行为规范005.lean#L129) · [第 43 条 · 义务](行为规范005.lean#L133) · [第 44 条 · 义务](行为规范005.lean#L137) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L845) · [第 46 条 · 罚款区间](条文补录002.lean#L1652) · [第 47 条 · 罚款区间](条文补录002.lean#L1668) · [第 48 条 · 罚款区间](条文补录002.lean#L1681) · [第 49 条 · 施行日](条文补录002.lean#L1694) |
| [浙江省房屋使用安全管理条例](原文/浙江省房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1850) · [第 3 条 · 义务](行为规范005.lean#L144) · [第 4 条 · 县级以上职责](条文补录701.lean#L1548) · [第 5 条 · 义务](行为规范005.lean#L148) · [第 8 条 · 阶段义务](条文补录501.lean#L808) · [第 11 条 · 分句条件义务](条文补录602.lean#L196) · [第 12 条 · 分句条件义务](条文补录602.lean#L209) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 14 条 · 条件义务](条文补录402.lean#L509) · [第 15 条 · 日数余量](条文补录002.lean#L1707) · [第 16 条 · 组织职责核对](条文补录2801.lean#L754) · [第 19 条 · 日数余量](条文补录002.lean#L1728) · [第 20 条 · 日数余量](条文补录002.lean#L1744) · [第 21 条 · 日数余量](条文补录002.lean#L1759) · [第 22 条 · 日数余量](条文补录002.lean#L1774) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L656) · [第 25 条 · 并列两项任务](条文补录1101.lean#L637) · [第 27 条 · 制定文件](条文补录1601.lean#L701) · [第 29 条 · 义务](行为规范005.lean#L152) · [第 30 条 · 日数余量](条文补录002.lean#L1788) · [第 31 条 · 期限余量](数值规则.lean#L1138) · [第 32 条 · 义务](行为规范005.lean#L156) · [第 33 条 · 禁止](行为规范005.lean#L160) · [第 34 条 · 阶段义务](条文补录501.lean#L821) · [第 35 条 · 主体许可行为](条文补录901.lean#L1598) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L858) · [第 37 条 · 罚款区间](条文补录002.lean#L1801) · [第 38 条 · 罚款区间](条文补录002.lean#L1814) · [第 39 条 · 罚款区间](条文补录002.lean#L1827) · [第 40 条 · 罚款区间](条文补录002.lean#L1840) · [第 41 条 · 罚款区间](条文补录002.lean#L1856) · [第 42 条 · 罚款区间](条文补录002.lean#L1869) · [第 43 条 · 罚款区间](条文补录002.lean#L1883) · [第 44 条 · 罚款区间](条文补录002.lean#L1896) |
| [浙江省技术市场条例](原文/浙江省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822) | 28 | [第 3 条 · 义务](行为规范005.lean#L167) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 义务](行为规范005.lean#L171) · [第 6 条 · 义务](行为规范005.lean#L175) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 11 条 · 义务](行为规范005.lean#L179) · [第 13 条 · 并列行为核对](条文补录2301.lean#L558) · [第 14 条 · 禁止行为](条文补录002.lean#L1909) · [第 16 条 · 日数余量](条文补录002.lean#L1928) · [第 19 条 · 可选决策程序](条文补录3101.lean#L768) · [第 22 条 · 义务](行为规范005.lean#L183) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L871) · [第 24 条 · 罚款区间](数值规则.lean#L1151) · [第 25 条 · 倍数罚款](条文补录101.lean#L1725) · [第 26 条 · 罚款区间](条文补录002.lean#L1941) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L208) |
| [浙江省推进长三角区域社会保障卡居民服务一卡通规定](原文/浙江省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d) | 23 | [第 6 条 · 县级以上职责](条文补录701.lean#L1561) · [第 8 条 · 义务](行为规范005.lean#L190) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 18 条 · 并列五项任务](条文补录1101.lean#L650) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 20 条 · 义务](行为规范005.lean#L194) · [第 23 条 · 施行日](条文补录002.lean#L1957) |
| [浙江省政府非税收入管理条例](原文/浙江省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7) | 41 | [第 5 条 · 义务](行为规范005.lean#L201) · [第 7 条 · 义务](行为规范005.lean#L205) · [第 9 条 · 期限余量](数值规则.lean#L1164) · [第 10 条 · 条件义务](条文补录402.lean#L522) · [第 13 条 · 两项禁止](条文补录602.lean#L222) · [第 14 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 15 条 · 分项义务](条文补录301.lean#L1869) · [第 16 条 · 两项禁止](条文补录602.lean#L235) · [第 17 条 · 主体许可行为](条文补录901.lean#L1611) · [第 18 条 · 县级以上职责](条文补录701.lean#L1574) · [第 19 条 · 条件义务](条文补录402.lean#L535) · [第 20 条 · 普遍禁止](条文补录701.lean#L1587) · [第 21 条 · 县级以上职责](条文补录701.lean#L1600) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L832) · [第 24 条 · 义务](行为规范005.lean#L209) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 28 条 · 义务](行为规范005.lean#L213) · [第 29 条 · 工作日数余量](条文补录002.lean#L1970) · [第 30 条 · 条件义务](条文补录402.lean#L548) · [第 31 条 · 禁止行为](条文补录002.lean#L1983) · [第 32 条 · 义务](行为规范005.lean#L217) · [第 33 条 · 县级以上职责](条文补录701.lean#L1613) · [第 34 条 · 义务](行为规范005.lean#L221) · [第 35 条 · 工作日数余量](条文补录002.lean#L2000) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 39 条 · 罚款区间](条文补录002.lean#L2014) |
| [浙江省教育督导条例](原文/浙江省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883) | 30 | [第 3 条 · 义务](行为规范005.lean#L228) · [第 5 条 · 义务](行为规范005.lean#L232) · [第 6 条 · 义务](行为规范005.lean#L236) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 9 条 · 义务](行为规范005.lean#L240) · [第 11 条 · 期限余量](数值规则.lean#L1180) · [第 12 条 · 义务](行为规范005.lean#L244) · [第 13 条 · 清单职权适用](条文补录2001.lean#L251) · [第 14 条 · 义务](行为规范005.lean#L248) · [第 16 条 · 义务](行为规范005.lean#L252) · [第 17 条 · 义务](行为规范005.lean#L256) · [第 21 条 · 义务](行为规范005.lean#L260) · [第 22 条 · 周期办理](条文补录1201.lean#L1222) · [第 23 条 · 日数余量](条文补录002.lean#L2036) · [第 24 条 · 并列义务](条文补录402.lean#L561) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 27 条 · 法律行政法规转致](条文补录1001.lean#L897) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 30 条 · 施行日](条文补录002.lean#L2049) |
| [浙江省数字经济促进条例](原文/浙江省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L1889) · [第 3 条 · 原则适用核对](条文补录3801.lean#L306) · [第 4 条 · 义务](行为规范005.lean#L267) · [第 5 条 · 直接负责事项](条文补录801.lean#L776) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务](行为规范005.lean#L271) · [第 8 条 · 义务](行为规范005.lean#L275) · [第 9 条 · 县级以上职责](条文补录701.lean#L1626) · [第 11 条 · 义务](行为规范005.lean#L279) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 14 条 · 义务](行为规范005.lean#L283) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 21 条 · 义务](行为规范005.lean#L287) · [第 22 条 · 义务](行为规范005.lean#L291) · [第 24 条 · 义务](行为规范005.lean#L295) · [第 27 条 · 义务](行为规范005.lean#L299) · [第 29 条 · 义务](行为规范005.lean#L303) · [第 30 条 · 义务](行为规范005.lean#L307) · [第 31 条 · 义务](行为规范005.lean#L311) · [第 32 条 · 会同办理](条文补录1201.lean#L1235) · [第 33 条 · 义务](行为规范005.lean#L315) · [第 34 条 · 义务](行为规范005.lean#L319) · [第 35 条 · 义务](行为规范005.lean#L323) · [第 36 条 · 县级以上职责](条文补录701.lean#L1639) · [第 38 条 · 义务](行为规范005.lean#L327) · [第 39 条 · 县级以上职责](条文补录701.lean#L1652) · [第 40 条 · 县级以上职责](条文补录701.lean#L1665) · [第 41 条 · 义务](行为规范005.lean#L331) · [第 42 条 · 义务](行为规范005.lean#L335) · [第 43 条 · 义务](行为规范005.lean#L339) · [第 44 条 · 义务](行为规范005.lean#L343) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 46 条 · 义务](行为规范005.lean#L347) · [第 47 条 · 县级以上职责](条文补录701.lean#L1678) · [第 48 条 · 义务](行为规范005.lean#L351) · [第 49 条 · 义务](行为规范005.lean#L355) · [第 50 条 · 许可条件与方式](条文补录2101.lean#L857) · [第 51 条 · 义务](行为规范005.lean#L359) · [第 52 条 · 主体许可行为](条文补录901.lean#L1624) · [第 53 条 · 义务](行为规范005.lean#L363) · [第 54 条 · 义务](行为规范005.lean#L367) · [第 55 条 · 义务](行为规范005.lean#L371) · [第 56 条 · 义务](行为规范005.lean#L375) · [第 57 条 · 条件义务](条文补录402.lean#L574) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L910) · [第 60 条 · 罚款区间](数值规则.lean#L1201) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L291) |
| [浙江省文物保护管理条例](原文/浙江省文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d) | 64 | [第 4 条 · 直接负责事项](条文补录801.lean#L791) · [第 5 条 · 义务](行为规范005.lean#L382) · [第 6 条 · 义务](行为规范005.lean#L386) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 16 条 · 义务](行为规范005.lean#L390) · [第 17 条 · 日数余量](条文补录002.lean#L2062) · [第 18 条 · 条件义务](条文补录402.lean#L587) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L834) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L883) · [第 28 条 · 义务](行为规范005.lean#L394) · [第 30 条 · 义务](行为规范005.lean#L398) · [第 31 条 · 义务](行为规范005.lean#L402) · [第 32 条 · 日数余量](条文补录002.lean#L2076) · [第 33 条 · 阶段义务](条文补录501.lean#L847) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1248) · [第 36 条 · 义务](行为规范005.lean#L406) · [第 37 条 · 义务](行为规范005.lean#L410) · [第 38 条 · 列举情形之一](条文补录301.lean#L1906) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L248) · [第 40 条 · 分句条件义务](条文补录602.lean#L261) · [第 41 条 · 全部条件](条文补录002.lean#L2098) · [第 42 条 · 期限余量](数值规则.lean#L1214) · [第 43 条 · 义务](行为规范005.lean#L414) · [第 46 条 · 规定要求核对](条文补录1401.lean#L767) · [第 47 条 · 提前量](条文补录101.lean#L1739) · [第 48 条 · 义务](行为规范005.lean#L418) · [第 50 条 · 并列行为核对](条文补录2301.lean#L572) · [第 52 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 53 条 · 并列行为核对](条文补录2301.lean#L586) · [第 54 条 · 如实提供](条文补录1201.lean#L1261) · [第 55 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 56 条 · 罚款区间](条文补录002.lean#L2119) · [第 57 条 · 罚款区间](条文补录002.lean#L2132) · [第 58 条 · 责令事项核对](条文补录2601.lean#L152) · [第 59 条 · 责令事项核对](条文补录2601.lean#L166) · [第 61 条 · 履职行为行政处分核对](条文补录3401.lean#L222) · [第 62 条 · 任一情形](条文补录002.lean#L2145) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L923) |
| [浙江省旅游条例](原文/浙江省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L1926) · [第 4 条 · 义务](行为规范005.lean#L425) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 义务](行为规范005.lean#L429) · [第 7 条 · 义务](行为规范005.lean#L433) · [第 8 条 · 并列三项任务](条文补录1101.lean#L663) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 10 条 · 义务](行为规范005.lean#L437) · [第 11 条 · 义务](行为规范005.lean#L441) · [第 12 条 · 义务](行为规范005.lean#L445) · [第 14 条 · 支持事项](条文补录1501.lean#L1118) · [第 16 条 · 义务](行为规范005.lean#L449) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 18 条 · 义务](行为规范005.lean#L453) · [第 19 条 · 义务](行为规范005.lean#L457) · [第 20 条 · 义务](行为规范005.lean#L461) · [第 21 条 · 义务](行为规范005.lean#L465) · [第 22 条 · 义务](行为规范005.lean#L469) · [第 23 条 · 义务](行为规范005.lean#L473) · [第 24 条 · 义务](行为规范005.lean#L477) · [第 25 条 · 义务与禁止](条文补录602.lean#L274) · [第 26 条 · 条件义务](条文补录402.lean#L600) · [第 27 条 · 分句条件义务](条文补录602.lean#L287) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L300) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 31 条 · 分句条件义务](条文补录602.lean#L313) · [第 32 条 · 日数余量](条文补录002.lean#L2162) · [第 33 条 · 分句条件义务](条文补录602.lean#L326) · [第 35 条 · 并列四项任务](条文补录1101.lean#L676) · [第 36 条 · 义务](行为规范005.lean#L481) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 39 条 · 义务](行为规范005.lean#L485) · [第 41 条 · 并列两项任务](条文补录1101.lean#L689) · [第 42 条 · 分句条件义务](条文补录602.lean#L339) · [第 43 条 · 义务](行为规范005.lean#L489) · [第 45 条 · 阶段义务](条文补录501.lean#L860) · [第 46 条 · 义务](行为规范005.lean#L493) · [第 47 条 · 义务](行为规范005.lean#L497) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L936) · [第 49 条 · 罚款区间](数值规则.lean#L1236) · [第 50 条 · 罚款区间](条文补录002.lean#L2181) |
| [浙江省无线电管理条例](原文/浙江省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L1942) · [第 3 条 · 义务](行为规范005.lean#L504) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 11 条 · 普遍禁止](条文补录701.lean#L1691) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 15 条 · 协助职责核对](条文补录2801.lean#L793) · [第 16 条 · 并列依据核对](条文补录2301.lean#L600) · [第 17 条 · 分句条件义务](条文补录602.lean#L352) · [第 18 条 · 支持职责核对](条文补录2801.lean#L806) · [第 20 条 · 法律行政法规转致](条文补录1001.lean#L949) · [第 21 条 · 罚款区间](条文补录002.lean#L2195) · [第 22 条 · 罚款区间](条文补录002.lean#L2208) · [第 23 条 · 罚款区间](数值规则.lean#L1249) · [第 24 条 · 罚款区间](条文补录002.lean#L2221) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L236) |
| [浙江省曹娥江流域水环境保护条例](原文/浙江省曹娥江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d) | 39 | [第 2 条 · 数量下限](条文补录101.lean#L1755) · [第 3 条 · 义务](行为规范005.lean#L511) · [第 4 条 · 逐年办理](条文补录1201.lean#L1274) · [第 5 条 · 义务](行为规范005.lean#L515) · [第 6 条 · 分项义务](条文补录302.lean#L14) · [第 7 条 · 分项义务](条文补录302.lean#L34) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 9 条 · 可选办理方式](条文补录3101.lean#L796) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 11 条 · 义务](行为规范005.lean#L519) · [第 12 条 · 义务](行为规范005.lean#L523) · [第 14 条 · 明确事项核对](条文补录3001.lean#L285) · [第 15 条 · 条件义务](条文补录402.lean#L613) · [第 16 条 · 义务](行为规范005.lean#L527) · [第 17 条 · 义务](行为规范005.lean#L531) · [第 19 条 · 义务](行为规范005.lean#L535) · [第 20 条 · 分句条件义务](条文补录602.lean#L365) · [第 21 条 · 职责分工事项](条文补录801.lean#L821) · [第 22 条 · 任一情形](条文补录002.lean#L2234) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 24 条 · 条件义务](条文补录402.lean#L626) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 26 条 · 分句条件禁止](条文补录602.lean#L378) · [第 27 条 · 义务](行为规范005.lean#L539) · [第 28 条 · 加强工作](条文补录1701.lean#L519) · [第 30 条 · 县级以上职责](条文补录701.lean#L1704) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L962) · [第 33 条 · 罚款区间](条文补录002.lean#L2251) · [第 34 条 · 罚款区间](条文补录002.lean#L2264) · [第 35 条 · 罚款区间](条文补录002.lean#L2277) · [第 36 条 · 罚款区间](数值规则.lean#L1262) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L250) |
| [浙江省未成年人保护条例](原文/浙江省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a) | 71 | [第 2 条 · 未满周岁](条文补录101.lean#L1768) · [第 3 条 · 义务](行为规范005.lean#L546) · [第 4 条 · 分项义务](条文补录302.lean#L54) · [第 5 条 · 义务](行为规范005.lean#L550) · [第 12 条 · 阶段义务](条文补录501.lean#L873) · [第 13 条 · 义务](行为规范005.lean#L554) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 17 条 · 并列时效核对](条文补录2301.lean#L614) · [第 18 条 · 阶段义务](条文补录501.lean#L886) · [第 19 条 · 工作日数余量](条文补录002.lean#L2291) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 21 条 · 义务](行为规范005.lean#L558) · [第 22 条 · 义务](行为规范005.lean#L562) · [第 23 条 · 并列两项任务](条文补录1101.lean#L702) · [第 24 条 · 阶段义务](条文补录501.lean#L899) · [第 25 条 · 数量下限](条文补录101.lean#L1782) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 27 条 · 义务](行为规范005.lean#L566) · [第 28 条 · 义务](行为规范005.lean#L570) · [第 29 条 · 及时办理](条文补录1201.lean#L1287) · [第 31 条 · 县级以上职责](条文补录701.lean#L1717) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L912) · [第 39 条 · 分项义务](条文补录302.lean#L76) · [第 40 条 · 义务](行为规范005.lean#L574) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L1300) · [第 43 条 · 周期办理](条文补录1201.lean#L1313) · [第 45 条 · 义务](行为规范005.lean#L578) · [第 46 条 · 义务](行为规范005.lean#L582) · [第 47 条 · 义务](行为规范005.lean#L586) · [第 48 条 · 义务](行为规范005.lean#L590) · [第 49 条 · 组织活动](条文补录1701.lean#L532) · [第 51 条 · 义务](行为规范005.lean#L594) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 54 条 · 义务](行为规范005.lean#L598) · [第 57 条 · 义务](行为规范005.lean#L602) · [第 58 条 · 条件义务](条文补录402.lean#L639) · [第 59 条 · 阶段义务](条文补录501.lean#L925) · [第 61 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 62 条 · 条件权利行使](条文补录901.lean#L1637) · [第 63 条 · 加强工作](条文补录1701.lean#L545) · [第 64 条 · 法律行政法规转致](条文补录1001.lean#L975) · [第 66 条 · 罚款区间](条文补录002.lean#L2306) · [第 68 条 · 罚款区间](条文补录002.lean#L2319) · [第 69 条 · 罚款区间](条文补录002.lean#L2332) · [第 70 条 · 罚款区间](数值规则.lean#L1275) · [第 71 条 · 施行日](条文补录002.lean#L2346) |
| [浙江省机关运行保障工作条例](原文/浙江省机关运行保障工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b) | 43 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 4 条 · 义务](行为规范005.lean#L609) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范005.lean#L613) · [第 7 条 · 义务](行为规范005.lean#L617) · [第 8 条 · 并列义务](条文补录402.lean#L652) · [第 9 条 · 义务](行为规范005.lean#L621) · [第 10 条 · 义务](行为规范005.lean#L625) · [第 11 条 · 县级以上职责](条文补录701.lean#L1730) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 13 条 · 义务](行为规范005.lean#L629) · [第 14 条 · 并列行为核对](条文补录2301.lean#L628) · [第 15 条 · 义务](行为规范005.lean#L633) · [第 16 条 · 义务](行为规范005.lean#L637) · [第 17 条 · 义务](行为规范005.lean#L641) · [第 18 条 · 义务](行为规范005.lean#L645) · [第 20 条 · 义务](行为规范005.lean#L649) · [第 21 条 · 义务](行为规范005.lean#L653) · [第 22 条 · 义务](行为规范005.lean#L657) · [第 23 条 · 义务](行为规范005.lean#L661) · [第 24 条 · 义务](行为规范005.lean#L665) · [第 25 条 · 义务](行为规范005.lean#L669) · [第 27 条 · 义务](行为规范005.lean#L673) · [第 28 条 · 义务](行为规范005.lean#L677) · [第 29 条 · 义务](行为规范005.lean#L681) · [第 30 条 · 义务](行为规范005.lean#L685) · [第 31 条 · 义务](行为规范005.lean#L689) · [第 32 条 · 义务](行为规范005.lean#L693) · [第 33 条 · 义务](行为规范005.lean#L697) · [第 34 条 · 义务](行为规范005.lean#L701) · [第 35 条 · 义务](行为规范005.lean#L705) · [第 37 条 · 义务](行为规范005.lean#L709) · [第 38 条 · 并列两项任务](条文补录1101.lean#L715) · [第 39 条 · 义务](行为规范005.lean#L713) · [第 40 条 · 依规办理核对](条文补录3801.lean#L320) · [第 42 条 · 任一情形](条文补录002.lean#L2359) · [第 43 条 · 施行日](条文补录002.lean#L2379) |
| [浙江省机动车排气污染防治条例](原文/浙江省机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb) | 38 | [第 3 条 · 层级履行核对](条文补录4701.lean#L43) · [第 4 条 · 义务](行为规范005.lean#L720) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 加强工作](条文补录1701.lean#L558) · [第 7 条 · 条件义务](条文补录402.lean#L665) · [第 8 条 · 标准规范核对](条文补录1401.lean#L780) · [第 9 条 · 并列义务](条文补录402.lean#L678) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L896) · [第 11 条 · 义务](行为规范005.lean#L724) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L468) · [第 15 条 · 条件禁止](条文补录402.lean#L691) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 18 条 · 分项义务](条文补录302.lean#L95) · [第 20 条 · 条件义务](条文补录402.lean#L704) · [第 21 条 · 条件义务](条文补录402.lean#L717) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 23 条 · 加强工作](条文补录1701.lean#L571) · [第 24 条 · 义务](行为规范005.lean#L728) · [第 25 条 · 义务](行为规范005.lean#L732) · [第 26 条 · 条件禁止](条文补录402.lean#L730) · [第 28 条 · 义务](行为规范005.lean#L736) · [第 29 条 · 义务](行为规范005.lean#L740) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L988) · [第 31 条 · 罚款区间](条文补录002.lean#L2392) · [第 32 条 · 罚款区间](条文补录002.lean#L2406) · [第 33 条 · 罚款区间](数值规则.lean#L1288) · [第 34 条 · 倍数罚款](条文补录101.lean#L1795) · [第 35 条 · 任一情形](条文补录002.lean#L2420) |
| [浙江省村民委员会选举办法](原文/浙江省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f) | 44 | [第 3 条 · 数量上限](条文补录101.lean#L1809) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 6 条 · 可选办理方式](条文补录3101.lean#L824) · [第 7 条 · 分项义务](条文补录302.lean#L117) · [第 8 条 · 及时办理](条文补录1201.lean#L1326) · [第 9 条 · 条件义务](条文补录402.lean#L743) · [第 10 条 · 分项义务](条文补录302.lean#L143) · [第 12 条 · 年满周岁](条文补录101.lean#L1822) · [第 14 条 · 期限余量](数值规则.lean#L1301) · [第 15 条 · 条件许可行为](条文补录901.lean#L1650) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 17 条 · 公示公开要求](条文补录2401.lean#L323) · [第 18 条 · 分句条件义务](条文补录602.lean#L404) · [第 20 条 · 义务](行为规范005.lean#L747) · [第 21 条 · 义务](行为规范005.lean#L751) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L922) · [第 23 条 · 数量上限](条文补录101.lean#L1834) · [第 25 条 · 决定审批主体](条文补录2201.lean#L831) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L712) · [第 27 条 · 日数余量](条文补录002.lean#L2438) · [第 30 条 · 条件义务](条文补录402.lean#L756) · [第 31 条 · 日数余量](条文补录002.lean#L2455) · [第 32 条 · 主体许可行为](条文补录901.lean#L1663) · [第 33 条 · 日数余量](条文补录002.lean#L2468) · [第 34 条 · 及时办理](条文补录1201.lean#L1339) · [第 35 条 · 日数余量](条文补录002.lean#L2482) · [第 36 条 · 过半数](条文补录101.lean#L1847) · [第 38 条 · 列举情形之一](条文补录302.lean#L171) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 41 条 · 责令事项核对](条文补录2601.lean#L180) |
| [浙江省村经济合作社组织条例](原文/浙江省村经济合作社组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b) | 45 | [第 3 条 · 地域和事项](条文补录302.lean#L191) · [第 5 条 · 规定要求核对](条文补录1401.lean#L793) · [第 8 条 · 义务](行为规范005.lean#L758) · [第 9 条 · 直接负责事项](条文补录801.lean#L866) · [第 10 条 · 全部条件](条文补录002.lean#L2496) · [第 11 条 · 比例下限](条文补录101.lean#L1862) · [第 12 条 · 分项义务](条文补录302.lean#L207) · [第 13 条 · 义务](行为规范005.lean#L762) · [第 14 条 · 法律法规转致](条文补录1001.lean#L1001) · [第 15 条 · 办理管理主体](条文补录2201.lean#L844) · [第 16 条 · 比例下限](条文补录101.lean#L1876) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L319) · [第 21 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 22 条 · 清单义务适用](条文补录2001.lean#L265) · [第 24 条 · 主体许可行为](条文补录901.lean#L1676) · [第 27 条 · 清单职权适用](条文补录2001.lean#L279) · [第 28 条 · 清单职权适用](条文补录2001.lean#L293) · [第 29 条 · 主体权利行使](条文补录901.lean#L1689) · [第 30 条 · 阶段义务](条文补录501.lean#L938) · [第 32 条 · 期限余量](数值规则.lean#L1315) · [第 34 条 · 及时办理](条文补录1201.lean#L1352) · [第 35 条 · 并列行为核对](条文补录2301.lean#L642) · [第 39 条 · 分句条件义务](条文补录602.lean#L417) · [第 41 条 · 会同分工核对](条文补录4401.lean#L44) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 43 条 · 制定编制主体](条文补录2201.lean#L857) |
| [浙江省松材线虫病防治条例](原文/浙江省松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139) | 42 | [第 2 条 · 地域和事项](条文补录302.lean#L231) · [第 3 条 · 原则适用核对](条文补录3801.lean#L334) · [第 4 条 · 义务](行为规范005.lean#L769) · [第 7 条 · 义务](行为规范005.lean#L773) · [第 8 条 · 阶段义务](条文补录501.lean#L951) · [第 10 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 条件义务](条文补录402.lean#L769) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 16 条 · 阶段义务](条文补录501.lean#L964) · [第 20 条 · 数量上限](条文补录101.lean#L1890) · [第 21 条 · 义务](行为规范005.lean#L777) · [第 22 条 · 条件义务](条文补录402.lean#L782) · [第 24 条 · 义务](行为规范005.lean#L781) · [第 27 条 · 义务](行为规范005.lean#L785) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L623) · [第 29 条 · 义务](行为规范005.lean#L789) · [第 31 条 · 罚款区间](条文补录002.lean#L2514) · [第 32 条 · 罚款区间](条文补录002.lean#L2528) · [第 33 条 · 罚款区间](数值规则.lean#L1331) · [第 34 条 · 罚款区间](条文补录002.lean#L2541) · [第 35 条 · 罚款区间](条文补录002.lean#L2556) · [第 36 条 · 罚款区间](条文补录002.lean#L2569) · [第 37 条 · 罚款区间](条文补录003.lean#L14) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1027) |
| [浙江省标准化条例](原文/浙江省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5) | 60 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 4 条 · 义务](行为规范005.lean#L796) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L935) · [第 6 条 · 分项义务](条文补录302.lean#L247) · [第 7 条 · 分项义务](条文补录302.lean#L269) · [第 8 条 · 义务](行为规范005.lean#L800) · [第 9 条 · 义务](行为规范005.lean#L804) · [第 10 条 · 周期办理](条文补录1201.lean#L1365) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 12 条 · 主体许可行为](条文补录901.lean#L1702) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 14 条 · 数量下限](条文补录101.lean#L1901) · [第 16 条 · 数量下限](条文补录101.lean#L1913) · [第 17 条 · 分句条件义务](条文补录602.lean#L430) · [第 18 条 · 数量上限](条文补录101.lean#L1925) · [第 19 条 · 期限余量](数值规则.lean#L1344) · [第 20 条 · 并列原则核对](条文补录1401.lean#L806) · [第 21 条 · 义务](行为规范005.lean#L808) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 23 条 · 义务](行为规范005.lean#L812) · [第 24 条 · 当时授权分支核对](条文补录3701.lean#L740) · [第 25 条 · 社会公开](条文补录1201.lean#L1378) · [第 26 条 · 日数余量](条文补录003.lean#L27) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 28 条 · 条件义务](条文补录402.lean#L795) · [第 29 条 · 分句条件义务](条文补录602.lean#L443) · [第 30 条 · 任一情形](条文补录003.lean#L41) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 32 条 · 数量上限](条文补录101.lean#L1937) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 38 条 · 支持事项](条文补录1501.lean#L1174) · [第 39 条 · 义务](行为规范005.lean#L816) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 42 条 · 义务](行为规范005.lean#L820) · [第 43 条 · 义务](行为规范005.lean#L824) · [第 44 条 · 义务](行为规范005.lean#L828) · [第 45 条 · 组织开展职责核对](条文补录2801.lean#L819) · [第 46 条 · 义务](行为规范005.lean#L832) · [第 47 条 · 义务](行为规范005.lean#L836) · [第 48 条 · 义务](行为规范005.lean#L840) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L1040) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 57 条 · 罚款区间](条文补录003.lean#L57) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L264) |
| [浙江省档案条例](原文/浙江省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L292) · [第 3 条 · 各级职责](条文补录701.lean#L1743) · [第 4 条 · 义务](行为规范001.lean#L799) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L1756) · [第 10 条 · 义务](行为规范001.lean#L803) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 14 条 · 义务](行为规范001.lean#L807) · [第 15 条 · 义务](行为规范001.lean#L811) · [第 18 条 · 分句条件义务](条文补录602.lean#L456) · [第 19 条 · 阶段义务](条文补录501.lean#L977) · [第 20 条 · 会同办理](条文补录1201.lean#L1391) · [第 21 条 · 义务](行为规范001.lean#L815) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 25 条 · 义务](行为规范001.lean#L819) · [第 26 条 · 县级以上职责](条文补录701.lean#L1769) · [第 27 条 · 分句条件义务](条文补录602.lean#L469) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 30 条 · 明确事项核对](条文补录3001.lean#L298) · [第 31 条 · 并列行为核对](条文补录2301.lean#L656) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 33 条 · 义务](行为规范001.lean#L823) · [第 34 条 · 义务](行为规范001.lean#L827) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L1216) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 40 条 · 义务](行为规范001.lean#L831) · [第 41 条 · 周期办理](条文补录1201.lean#L1404) · [第 43 条 · 及时办理](条文补录1201.lean#L1417) · [第 44 条 · 义务](行为规范001.lean#L835) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L1053) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L278) |
| [浙江省检验机构管理条例](原文/浙江省检验机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704) | 56 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1066) · [第 4 条 · 并列原则核对](条文补录1401.lean#L819) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 10 条 · 工作日数余量](条文补录003.lean#L70) · [第 11 条 · 登记备案要求](条文补录2401.lean#L336) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 14 条 · 条件义务](条文补录402.lean#L808) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 19 条 · 义务与禁止](条文补录602.lean#L482) · [第 20 条 · 义务与禁止](条文补录602.lean#L495) · [第 24 条 · 义务](行为规范005.lean#L847) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L990) · [第 27 条 · 义务](行为规范005.lean#L851) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L1003) · [第 30 条 · 两项禁止](条文补录602.lean#L508) · [第 31 条 · 义务](行为规范005.lean#L855) · [第 32 条 · 期限余量](数值规则.lean#L1357) · [第 33 条 · 原则适用核对](条文补录3801.lean#L348) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 35 条 · 分句条件义务](条文补录602.lean#L521) · [第 36 条 · 数量下限](条文补录101.lean#L1954) · [第 37 条 · 标准规范核对](条文补录1401.lean#L832) · [第 38 条 · 日数余量](条文补录003.lean#L85) · [第 39 条 · 两项禁止](条文补录602.lean#L534) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L547) · [第 44 条 · 阶段禁止](条文补录501.lean#L1016) · [第 45 条 · 义务](行为规范005.lean#L859) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1079) · [第 47 条 · 罚款区间](条文补录003.lean#L99) · [第 48 条 · 罚款上限](条文补录101.lean#L1967) · [第 49 条 · 罚款区间](条文补录003.lean#L116) · [第 50 条 · 责令事项核对](条文补录2601.lean#L194) · [第 51 条 · 罚款区间](条文补录003.lean#L132) · [第 52 条 · 任一情形](条文补录003.lean#L151) · [第 54 条 · 任一情形](条文补录003.lean#L167) |
| [浙江省森林消防条例](原文/浙江省森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b) | 50 | [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1092) · [第 5 条 · 义务](行为规范005.lean#L866) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 12 条 · 各级职责](条文补录701.lean#L1782) · [第 13 条 · 各级职责](条文补录701.lean#L1795) · [第 15 条 · 可选办理方式](条文补录3101.lean#L838) · [第 18 条 · 及时办理](条文补录1201.lean#L1430) · [第 21 条 · 并列时效核对](条文补录2301.lean#L670) · [第 24 条 · 普遍义务](条文补录701.lean#L1808) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 28 条 · 分句条件义务](条文补录602.lean#L560) · [第 30 条 · 办理管理主体](条文补录2201.lean#L870) · [第 32 条 · 分句条件义务](条文补录602.lean#L573) · [第 33 条 · 义务](行为规范005.lean#L870) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 36 条 · 义务](行为规范005.lean#L874) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 39 条 · 及时办理](条文补录1201.lean#L1443) · [第 40 条 · 日数余量](条文补录003.lean#L187) · [第 41 条 · 依规办理核对](条文补录3801.lean#L362) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 43 条 · 任一情形](条文补录003.lean#L200) · [第 44 条 · 任一情形](条文补录003.lean#L220) · [第 45 条 · 罚款区间](数值规则.lean#L1371) · [第 46 条 · 罚款区间](条文补录003.lean#L236) · [第 47 条 · 罚款区间](条文补录003.lean#L251) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L375) |
| [浙江省森林管理条例](原文/浙江省森林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78) | 63 | [第 3 条 · 各级职责](条文补录701.lean#L1821) · [第 5 条 · 制定编制主体](条文补录2201.lean#L883) · [第 6 条 · 义务](行为规范005.lean#L881) · [第 7 条 · 各级职责](条文补录702.lean#L14) · [第 8 条 · 义务](行为规范005.lean#L885) · [第 10 条 · 义务](行为规范005.lean#L889) · [第 11 条 · 并列义务](条文补录402.lean#L821) · [第 12 条 · 义务](行为规范005.lean#L893) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 14 条 · 两项禁止](条文补录602.lean#L586) · [第 20 条 · 条件义务](条文补录402.lean#L834) · [第 21 条 · 义务](行为规范005.lean#L897) · [第 25 条 · 义务](行为规范005.lean#L901) · [第 27 条 · 义务](行为规范005.lean#L905) · [第 33 条 · 任一情形](条文补录003.lean#L264) · [第 34 条 · 义务](行为规范005.lean#L909) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 36 条 · 条件义务](条文补录402.lean#L847) · [第 37 条 · 期限余量](数值规则.lean#L1384) · [第 38 条 · 任一情形](条文补录003.lean#L281) · [第 39 条 · 主体许可行为](条文补录901.lean#L1715) · [第 40 条 · 数量上限](条文补录101.lean#L1978) · [第 44 条 · 任一情形](条文补录003.lean#L299) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 48 条 · 分句条件义务](条文补录602.lean#L599) · [第 50 条 · 义务](行为规范005.lean#L913) · [第 51 条 · 任一情形](条文补录003.lean#L316) · [第 52 条 · 列举情形之一](条文补录302.lean#L309) · [第 53 条 · 任一情形](条文补录003.lean#L331) · [第 55 条 · 任一情形](条文补录003.lean#L350) |
| [浙江省残疾人保障条例](原文/浙江省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472) | 37 | [第 2 条 · 义务](行为规范005.lean#L920) · [第 3 条 · 直接负责事项](条文补录801.lean#L881) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 7 条 · 加强工作](条文补录1701.lean#L584) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 13 条 · 义务](行为规范005.lean#L924) · [第 14 条 · 义务](行为规范005.lean#L928) · [第 16 条 · 办理管理主体](条文补录2201.lean#L896) · [第 18 条 · 义务](行为规范005.lean#L932) · [第 19 条 · 义务](行为规范005.lean#L936) · [第 20 条 · 分句条件义务](条文补录602.lean#L612) · [第 21 条 · 分句条件禁止](条文补录602.lean#L625) · [第 22 条 · 义务](行为规范005.lean#L940) · [第 23 条 · 各级职责](条文补录702.lean#L27) · [第 24 条 · 各级职责](条文补录702.lean#L40) · [第 25 条 · 明示途径核对](条文补录2701.lean#L558) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 29 条 · 各级职责](条文补录702.lean#L53) · [第 30 条 · 义务](行为规范005.lean#L944) · [第 31 条 · 义务](行为规范005.lean#L948) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L1105) · [第 34 条 · 责令事项核对](条文补录2601.lean#L208) · [第 35 条 · 分句条件义务](条文补录602.lean#L638) · [第 36 条 · 罚款区间](数值规则.lean#L1398) |
| [浙江省殡葬管理条例](原文/浙江省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09) | 51 | [第 2 条 · 地域和事项](条文补录302.lean#L327) · [第 4 条 · 义务](行为规范005.lean#L955) · [第 5 条 · 义务](行为规范005.lean#L959) · [第 6 条 · 义务](行为规范005.lean#L963) · [第 8 条 · 职责分工事项](条文补录801.lean#L896) · [第 9 条 · 义务](行为规范005.lean#L967) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 12 条 · 条件许可行为](条文补录901.lean#L1728) · [第 13 条 · 条件义务](条文补录402.lean#L860) · [第 14 条 · 及时办理](条文补录1201.lean#L1456) · [第 17 条 · 分句条件义务](条文补录602.lean#L651) · [第 19 条 · 义务](行为规范005.lean#L971) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 22 条 · 办理程度核对](条文补录2501.lean#L481) · [第 23 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 30 条 · 条件义务](条文补录402.lean#L873) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L664) · [第 34 条 · 义务](行为规范005.lean#L975) · [第 37 条 · 罚款区间](数值规则.lean#L1411) · [第 38 条 · 罚款上限](条文补录101.lean#L1990) · [第 39 条 · 倍数罚款](条文补录101.lean#L2001) · [第 40 条 · 倍数罚款](条文补录101.lean#L2015) · [第 41 条 · 倍数罚款](条文补录101.lean#L2029) · [第 42 条 · 倍数罚款](条文补录101.lean#L2043) · [第 43 条 · 倍数罚款](条文补录101.lean#L2057) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1157) |
| [浙江省民生实事项目人大代表票决制规定](原文/浙江省民生实事项目人大代表票决制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353) | 27 | [第 2 条 · 地域和事项](条文补录302.lean#L343) · [第 5 条 · 衔接关系核对](条文补录2701.lean#L571) · [第 6 条 · 分句条件义务](条文补录602.lean#L677) · [第 7 条 · 义务](行为规范001.lean#L842) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L845) · [第 9 条 · 数量下限](条文补录101.lean#L2071) · [第 10 条 · 办理程度核对](条文补录2501.lean#L494) · [第 11 条 · 组织职责核对](条文补录2801.lean#L858) · [第 12 条 · 并列义务](条文补录402.lean#L886) · [第 17 条 · 过半数](条文补录101.lean#L2084) · [第 19 条 · 制定文件](条文补录1601.lean#L792) · [第 20 条 · 及时办理](条文补录1201.lean#L1469) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 24 条 · 分句条件义务](条文补录602.lean#L690) · [第 25 条 · 主体许可行为](条文补录901.lean#L1741) |
| [浙江省民用航空条例](原文/浙江省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52) | 43 | [第 2 条 · 地域和事项](条文补录302.lean#L360) · [第 3 条 · 义务](行为规范001.lean#L849) · [第 5 条 · 加强工作](条文补录1701.lean#L597) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 7 条 · 义务](行为规范001.lean#L853) · [第 8 条 · 义务](行为规范001.lean#L857) · [第 9 条 · 组织实施主体](条文补录2201.lean#L909) · [第 10 条 · 义务](行为规范001.lean#L861) · [第 11 条 · 并列三项任务](条文补录1101.lean#L728) · [第 12 条 · 义务](行为规范001.lean#L865) · [第 13 条 · 及时办理](条文补录1201.lean#L1482) · [第 14 条 · 及时办理](条文补录1201.lean#L1495) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L1508) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L597) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 20 条 · 阶段义务](条文补录501.lean#L1029) · [第 21 条 · 组织实施主体](条文补录2201.lean#L922) · [第 22 条 · 书面方式](条文补录1201.lean#L1521) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L703) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 26 条 · 条件义务](条文补录402.lean#L899) · [第 27 条 · 义务](行为规范001.lean#L869) · [第 28 条 · 义务](行为规范001.lean#L873) · [第 29 条 · 并列两项任务](条文补录1101.lean#L741) · [第 30 条 · 并列三项任务](条文补录1101.lean#L754) · [第 31 条 · 并列三项任务](条文补录1101.lean#L767) · [第 32 条 · 并列两项任务](条文补录1101.lean#L780) · [第 33 条 · 并列三项任务](条文补录1101.lean#L793) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 35 条 · 层级履行核对](条文补录4701.lean#L73) · [第 36 条 · 结合特定情况办理](条文补录1801.lean#L740) · [第 37 条 · 并列两项任务](条文补录1101.lean#L806) · [第 38 条 · 政策表述与资格](条文补录1901.lean#L1441) · [第 39 条 · 义务](行为规范001.lean#L877) · [第 40 条 · 义务](行为规范001.lean#L881) · [第 41 条 · 义务](行为规范001.lean#L885) · [第 42 条 · 义务](行为规范001.lean#L889) |
| [浙江省民营企业发展促进条例](原文/浙江省民营企业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720) | 50 | [第 4 条 · 义务](行为规范005.lean#L982) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 义务](行为规范005.lean#L986) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 9 条 · 义务](行为规范005.lean#L990) · [第 16 条 · 义务](行为规范005.lean#L994) · [第 17 条 · 分项义务](条文补录302.lean#L376) · [第 18 条 · 主体许可行为](条文补录901.lean#L1754) · [第 19 条 · 并列三项任务](条文补录1101.lean#L819) · [第 20 条 · 义务](行为规范005.lean#L998) · [第 21 条 · 义务](行为规范005.lean#L1002) · [第 23 条 · 期限余量](数值规则.lean#L1424) · [第 24 条 · 条件义务](条文补录402.lean#L912) · [第 25 条 · 义务](行为规范005.lean#L1006) · [第 26 条 · 义务](行为规范005.lean#L1010) · [第 27 条 · 义务](行为规范005.lean#L1014) · [第 28 条 · 县级以上职责](条文补录702.lean#L66) · [第 29 条 · 日数余量](条文补录003.lean#L367) · [第 30 条 · 分项禁止](条文补录302.lean#L396) · [第 31 条 · 义务](行为规范005.lean#L1018) · [第 33 条 · 分句条件义务](条文补录602.lean#L716) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L871) · [第 36 条 · 两项禁止](条文补录602.lean#L729) · [第 37 条 · 及时办理](条文补录1201.lean#L1534) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L884) · [第 39 条 · 数量上限](条文补录101.lean#L2097) · [第 40 条 · 周期办理](条文补录1201.lean#L1547) · [第 41 条 · 义务](行为规范005.lean#L1022) · [第 42 条 · 条件义务](条文补录402.lean#L925) · [第 43 条 · 义务](行为规范005.lean#L1026) · [第 44 条 · 法律法规转致](条文补录1001.lean#L1170) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 48 条 · 罚款区间](条文补录003.lean#L380) · [第 50 条 · 施行日](条文补录003.lean#L393) |
| [浙江省气象条例](原文/浙江省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f) | 46 | [第 4 条 · 义务](行为规范005.lean#L1033) · [第 5 条 · 县级以上职责](条文补录702.lean#L79) · [第 8 条 · 义务](行为规范005.lean#L1037) · [第 9 条 · 义务](行为规范005.lean#L1041) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 义务](行为规范005.lean#L1045) · [第 12 条 · 分句条件义务](条文补录602.lean#L742) · [第 13 条 · 并列两项任务](条文补录1101.lean#L832) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 15 条 · 并列行为核对](条文补录2301.lean#L684) · [第 16 条 · 义务](行为规范005.lean#L1049) · [第 17 条 · 义务](行为规范005.lean#L1053) · [第 18 条 · 并列行为核对](条文补录2301.lean#L698) · [第 19 条 · 分句条件义务](条文补录602.lean#L755) · [第 21 条 · 义务](行为规范005.lean#L1057) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L838) · [第 23 条 · 标准规范核对](条文补录1401.lean#L845) · [第 24 条 · 条件义务](条文补录402.lean#L938) · [第 25 条 · 义务](行为规范005.lean#L1061) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 28 条 · 明示途径核对](条文补录2701.lean#L610) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 30 条 · 组织活动](条文补录1701.lean#L610) · [第 33 条 · 义务](行为规范005.lean#L1065) · [第 35 条 · 义务](行为规范005.lean#L1069) · [第 36 条 · 并列原则核对](条文补录1401.lean#L858) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1183) · [第 40 条 · 责令事项核对](条文补录2601.lean#L222) · [第 41 条 · 罚款区间](数值规则.lean#L1437) · [第 42 条 · 罚款区间](条文补录003.lean#L406) · [第 43 条 · 罚款区间](条文补录003.lean#L419) · [第 45 条 · 任一情形](条文补录003.lean#L432) |
| [浙江省气象灾害防御条例](原文/浙江省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9) | 35 | [第 3 条 · 义务](行为规范005.lean#L1076) · [第 4 条 · 村居委员会职责](条文补录702.lean#L92) · [第 5 条 · 义务](行为规范005.lean#L1080) · [第 7 条 · 各级职责](条文补录702.lean#L105) · [第 8 条 · 并列义务](条文补录402.lean#L951) · [第 9 条 · 义务](行为规范005.lean#L1084) · [第 11 条 · 加强工作](条文补录1701.lean#L623) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 14 条 · 义务](行为规范005.lean#L1088) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L852) · [第 17 条 · 义务](行为规范005.lean#L1092) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 19 条 · 两项禁止](条文补录602.lean#L768) · [第 20 条 · 义务](行为规范005.lean#L1096) · [第 21 条 · 义务](行为规范005.lean#L1100) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 25 条 · 各级职责](条文补录702.lean#L118) · [第 26 条 · 条件许可行为](条文补录901.lean#L1767) · [第 27 条 · 立即办理](条文补录1201.lean#L1573) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 30 条 · 各级职责](条文补录702.lean#L131) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1196) · [第 32 条 · 罚款区间](数值规则.lean#L1450) · [第 33 条 · 罚款区间](条文补录003.lean#L452) · [第 34 条 · 罚款区间](条文补录003.lean#L465) |
| [浙江省水上交通安全管理条例](原文/浙江省水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a) | 61 | [第 4 条 · 义务](行为规范005.lean#L1107) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L897) · [第 8 条 · 清单义务适用](条文补录2001.lean#L307) · [第 10 条 · 清单义务适用](条文补录2001.lean#L321) · [第 11 条 · 分项义务](条文补录302.lean#L415) · [第 12 条 · 并列行为核对](条文补录2301.lean#L712) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 14 条 · 县级以上职责](条文补录702.lean#L144) · [第 15 条 · 分项义务](条文补录302.lean#L434) · [第 17 条 · 日数余量](条文补录003.lean#L478) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 24 条 · 及时办理](条文补录1201.lean#L1586) · [第 26 条 · 条件义务](条文补录402.lean#L964) · [第 27 条 · 并列义务](条文补录402.lean#L977) · [第 28 条 · 义务](行为规范005.lean#L1111) · [第 29 条 · 分句条件义务](条文补录602.lean#L794) · [第 31 条 · 义务](行为规范005.lean#L1115) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 36 条 · 义务](行为规范005.lean#L1119) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L753) · [第 38 条 · 义务](行为规范005.lean#L1123) · [第 39 条 · 立即办理](条文补录1201.lean#L1599) · [第 40 条 · 分句条件禁止](条文补录602.lean#L807) · [第 41 条 · 列举情形之一](条文补录302.lean#L455) · [第 42 条 · 县级以上职责](条文补录702.lean#L157) · [第 43 条 · 许可条件与方式](条文补录2101.lean#L961) · [第 44 条 · 义务](行为规范005.lean#L1127) · [第 45 条 · 普遍禁止](条文补录702.lean#L170) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 47 条 · 日数余量](条文补录003.lean#L499) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L1209) · [第 49 条 · 罚款区间](条文补录003.lean#L514) · [第 50 条 · 罚款区间](条文补录003.lean#L529) · [第 51 条 · 罚款区间](条文补录003.lean#L542) · [第 52 条 · 罚款区间](条文补录003.lean#L555) · [第 53 条 · 罚款区间](条文补录003.lean#L568) · [第 55 条 · 罚款区间](数值规则.lean#L1463) · [第 56 条 · 罚款区间](条文补录003.lean#L582) · [第 57 条 · 罚款区间](条文补录003.lean#L595) · [第 58 条 · 任一情形](条文补录003.lean#L608) |
| [浙江省水利工程安全管理条例](原文/浙江省水利工程安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L476) · [第 3 条 · 义务](行为规范006.lean#L12) · [第 4 条 · 县级以上职责](条文补录702.lean#L183) · [第 5 条 · 县级以上职责](条文补录702.lean#L196) · [第 6 条 · 并列行为核对](条文补录2301.lean#L726) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1612) · [第 9 条 · 规划方案核对](条文补录1401.lean#L871) · [第 10 条 · 义务](行为规范006.lean#L16) · [第 11 条 · 义务](行为规范006.lean#L20) · [第 12 条 · 义务](行为规范006.lean#L24) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 14 条 · 禁止](行为规范006.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L1042) · [第 16 条 · 日数余量](条文补录003.lean#L626) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L974) · [第 18 条 · 义务](行为规范006.lean#L32) · [第 19 条 · 可选办理方式](条文补录3101.lean#L852) · [第 20 条 · 义务](行为规范006.lean#L36) · [第 21 条 · 办理管理主体](条文补录2201.lean#L935) · [第 22 条 · 阶段义务](条文补录501.lean#L1055) · [第 23 条 · 分句条件义务](条文补录602.lean#L820) · [第 24 条 · 条件义务](条文补录402.lean#L990) · [第 27 条 · 数量下限](条文补录101.lean#L2116) · [第 32 条 · 条件下的义务与禁止](条文补录602.lean#L833) · [第 33 条 · 分句条件义务](条文补录602.lean#L846) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L857) · [第 36 条 · 义务](行为规范006.lean#L40) · [第 39 条 · 法律法规转致](条文补录1001.lean#L1222) · [第 40 条 · 任一情形](条文补录003.lean#L640) · [第 41 条 · 罚款区间](条文补录003.lean#L659) · [第 42 条 · 罚款区间](数值规则.lean#L1476) · [第 43 条 · 罚款区间](条文补录003.lean#L672) · [第 44 条 · 罚款区间](条文补录003.lean#L685) · [第 45 条 · 罚款区间](条文补录003.lean#L698) · [第 46 条 · 罚款区间](条文补录003.lean#L711) · [第 47 条 · 罚款区间](条文补录003.lean#L724) · [第 48 条 · 罚款区间](条文补录003.lean#L737) · [第 49 条 · 罚款区间](条文补录003.lean#L750) · [第 50 条 · 罚款区间](条文补录003.lean#L763) · [第 51 条 · 罚款区间](条文补录003.lean#L776) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 53 条 · 另有规定转致核对](条文补录3301.lean#L222) |
| [浙江省水土保持条例](原文/浙江省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b) | 39 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 5 条 · 县级以上职责](条文补录702.lean#L209) · [第 7 条 · 义务](行为规范006.lean#L47) · [第 8 条 · 义务](行为规范006.lean#L51) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L880) · [第 10 条 · 义务](行为规范006.lean#L55) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L533) · [第 13 条 · 条件义务](条文补录402.lean#L1003) · [第 14 条 · 义务](行为规范006.lean#L59) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L546) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 18 条 · 分句条件义务](条文补录602.lean#L859) · [第 19 条 · 条件义务](条文补录402.lean#L1016) · [第 20 条 · 条件义务](条文补录402.lean#L1029) · [第 21 条 · 期限余量](数值规则.lean#L1489) · [第 22 条 · 任一情形](条文补录003.lean#L789) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 25 条 · 明确事项核对](条文补录3001.lean#L311) · [第 26 条 · 义务](行为规范006.lean#L63) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 28 条 · 办理程度核对](条文补录2501.lean#L572) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L236) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 31 条 · 分句条件义务](条文补录602.lean#L872) · [第 32 条 · 义务](行为规范006.lean#L67) · [第 33 条 · 并列义务](条文补录402.lean#L1042) · [第 34 条 · 义务](行为规范006.lean#L71) · [第 35 条 · 任一情形](条文补录003.lean#L806) · [第 36 条 · 罚款区间](条文补录003.lean#L827) · [第 37 条 · 倍数罚款](条文补录101.lean#L2137) |
| [浙江省水文管理条例](原文/浙江省水文管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52) | 31 | [第 2 条 · 地域和事项](条文补录302.lean#L493) · [第 3 条 · 县级以上职责](条文补录702.lean#L222) · [第 4 条 · 县级以上职责](条文补录702.lean#L235) · [第 5 条 · 义务](行为规范006.lean#L78) · [第 6 条 · 义务](行为规范006.lean#L82) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L585) · [第 8 条 · 分句条件义务](条文补录602.lean#L885) · [第 10 条 · 义务](行为规范006.lean#L86) · [第 11 条 · 义务](行为规范006.lean#L90) · [第 12 条 · 义务](行为规范006.lean#L94) · [第 13 条 · 义务](行为规范006.lean#L98) · [第 14 条 · 义务](行为规范006.lean#L102) · [第 15 条 · 义务](行为规范006.lean#L106) · [第 16 条 · 并列行为核对](条文补录2301.lean#L740) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 18 条 · 普遍禁止](条文补录702.lean#L248) · [第 19 条 · 义务](行为规范006.lean#L110) · [第 22 条 · 数量下限](条文补录101.lean#L2151) · [第 24 条 · 阶段义务](条文补录501.lean#L1068) · [第 25 条 · 条件义务](条文补录402.lean#L1055) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1235) · [第 27 条 · 罚款区间](条文补录003.lean#L843) · [第 28 条 · 罚款区间](条文补录003.lean#L856) · [第 29 条 · 罚款区间](数值规则.lean#L1503) |
| [浙江省水污染防治条例](原文/浙江省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6) | 55 | [第 2 条 · 地域和事项](条文补录302.lean#L510) · [第 4 条 · 县级以上职责](条文补录702.lean#L261) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L274) · [第 6 条 · 分句条件义务](条文补录602.lean#L898) · [第 7 条 · 义务](行为规范006.lean#L117) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 9 条 · 县级以上职责](条文补录702.lean#L287) · [第 11 条 · 义务](行为规范006.lean#L121) · [第 13 条 · 义务](行为规范006.lean#L125) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 15 条 · 义务](行为规范006.lean#L129) · [第 16 条 · 义务](行为规范006.lean#L133) · [第 17 条 · 义务](行为规范006.lean#L137) · [第 18 条 · 条件义务](条文补录402.lean#L1068) · [第 21 条 · 义务](行为规范006.lean#L141) · [第 22 条 · 义务](行为规范006.lean#L145) · [第 23 条 · 义务](行为规范006.lean#L149) · [第 24 条 · 义务](行为规范006.lean#L153) · [第 25 条 · 义务](行为规范006.lean#L157) · [第 27 条 · 义务](行为规范006.lean#L161) · [第 28 条 · 规定要求核对](条文补录1401.lean#L884) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1625) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L987) · [第 31 条 · 义务](行为规范006.lean#L165) · [第 32 条 · 条件许可行为](条文补录901.lean#L1780) · [第 33 条 · 义务](行为规范006.lean#L169) · [第 35 条 · 条件禁止](条文补录402.lean#L1081) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 37 条 · 义务](行为规范006.lean#L173) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L1013) · [第 39 条 · 义务](行为规范006.lean#L177) · [第 40 条 · 义务](行为规范006.lean#L181) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 44 条 · 县级以上职责](条文补录702.lean#L300) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 48 条 · 县级以上职责](条文补录702.lean#L313) · [第 49 条 · 义务](行为规范006.lean#L185) · [第 50 条 · 义务](行为规范006.lean#L189) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L250) · [第 52 条 · 罚款区间](数值规则.lean#L1516) · [第 53 条 · 任一情形](条文补录003.lean#L869) |
| [浙江省水资源条例](原文/浙江省水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca) | 34 | [第 2 条 · 地域和事项](条文补录302.lean#L526) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 义务](行为规范006.lean#L196) · [第 5 条 · 县级以上职责](条文补录702.lean#L326) · [第 6 条 · 组织实施主体](条文补录2201.lean#L948) · [第 7 条 · 义务](行为规范006.lean#L200) · [第 9 条 · 义务](行为规范006.lean#L204) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1638) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 12 条 · 规划方案核对](条文补录1401.lean#L910) · [第 13 条 · 义务](行为规范006.lean#L208) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 15 条 · 县级以上职责](条文补录702.lean#L339) · [第 16 条 · 条件义务](条文补录402.lean#L1094) · [第 17 条 · 义务](行为规范006.lean#L212) · [第 18 条 · 义务](行为规范006.lean#L216) · [第 19 条 · 义务](行为规范006.lean#L220) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 21 条 · 义务](行为规范006.lean#L224) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 23 条 · 义务](行为规范006.lean#L228) · [第 24 条 · 义务](行为规范006.lean#L232) · [第 25 条 · 义务](行为规范006.lean#L236) · [第 26 条 · 义务](行为规范006.lean#L240) · [第 27 条 · 县级以上职责](条文补录702.lean#L352) · [第 28 条 · 义务](行为规范006.lean#L244) · [第 29 条 · 义务](行为规范006.lean#L248) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L1248) · [第 31 条 · 罚款区间](数值规则.lean#L1529) · [第 32 条 · 罚款区间](条文补录003.lean#L891) |
| [浙江省河湖保护治理条例](原文/浙江省河湖保护治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc) | 55 | [第 6 条 · 义务](行为规范006.lean#L255) · [第 7 条 · 直接负责事项](条文补录801.lean#L911) · [第 8 条 · 义务](行为规范006.lean#L259) · [第 9 条 · 义务](行为规范006.lean#L263) · [第 10 条 · 义务](行为规范006.lean#L267) · [第 11 条 · 义务](行为规范006.lean#L271) · [第 13 条 · 明确事项核对](条文补录3001.lean#L324) · [第 14 条 · 义务](行为规范006.lean#L275) · [第 15 条 · 主体许可行为](条文补录901.lean#L1793) · [第 16 条 · 协调关系核对](条文补录2701.lean#L636) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 19 条 · 义务](行为规范006.lean#L279) · [第 20 条 · 数量下限](条文补录101.lean#L2165) · [第 21 条 · 禁止行为](条文补录003.lean#L904) · [第 22 条 · 符合要求核对](条文补录3801.lean#L390) · [第 23 条 · 义务](行为规范006.lean#L283) · [第 25 条 · 条件义务](条文补录402.lean#L1107) · [第 27 条 · 日数余量](条文补录003.lean#L923) · [第 28 条 · 分句条件义务](条文补录602.lean#L911) · [第 29 条 · 义务](行为规范006.lean#L287) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L1026) · [第 31 条 · 义务](行为规范006.lean#L291) · [第 32 条 · 义务](行为规范006.lean#L295) · [第 33 条 · 义务](行为规范006.lean#L299) · [第 34 条 · 条件义务](条文补录402.lean#L1120) · [第 35 条 · 组织职责核对](条文补录2801.lean#L910) · [第 36 条 · 制定文件](条文补录1601.lean#L909) · [第 37 条 · 编制文件](条文补录1601.lean#L922) · [第 38 条 · 各级职责](条文补录702.lean#L365) · [第 39 条 · 办理程度核对](条文补录2501.lean#L598) · [第 40 条 · 义务](行为规范006.lean#L303) · [第 41 条 · 分句条件义务](条文补录602.lean#L924) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L923) · [第 43 条 · 义务](行为规范006.lean#L307) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L1261) · [第 46 条 · 罚款区间](数值规则.lean#L1542) · [第 47 条 · 倍数罚款](条文补录101.lean#L2182) · [第 48 条 · 罚款区间](条文补录003.lean#L938) · [第 49 条 · 罚款区间](条文补录003.lean#L953) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 51 条 · 报批后单项程序核对](条文补录4501.lean#L90) |
| [浙江省河湖长制规定](原文/浙江省河湖长制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529) | 18 | [第 5 条 · 义务](行为规范001.lean#L896) · [第 6 条 · 义务](行为规范001.lean#L900) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 9 条 · 分句条件义务](条文补录602.lean#L937) · [第 10 条 · 条件义务](条文补录402.lean#L1133) · [第 11 条 · 条件义务](条文补录402.lean#L1146) · [第 12 条 · 条件义务](条文补录402.lean#L1159) · [第 13 条 · 逐年办理](条文补录1201.lean#L1651) · [第 14 条 · 义务](行为规范001.lean#L904) · [第 15 条 · 主体许可行为](条文补录901.lean#L1806) |
| [浙江省沿海船舶边防治安管理条例](原文/浙江省沿海船舶边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3) | 25 | [第 4 条 · 分项义务](条文补录302.lean#L543) · [第 5 条 · 周期办理](条文补录1201.lean#L1664) · [第 7 条 · 年满周岁](条文补录101.lean#L2196) · [第 8 条 · 工作日数余量](条文补录003.lean#L967) · [第 9 条 · 期限余量](数值规则.lean#L1555) · [第 10 条 · 日数余量](条文补录003.lean#L983) · [第 11 条 · 职责分工事项](条文补录801.lean#L926) · [第 13 条 · 加强工作](条文补录1701.lean#L636) · [第 14 条 · 分项禁止](条文补录302.lean#L565) · [第 15 条 · 禁止行为](条文补录003.lean#L999) · [第 16 条 · 分句条件义务](条文补录602.lean#L950) · [第 17 条 · 法律行政法规转致](条文补录1001.lean#L1274) · [第 18 条 · 罚款区间](条文补录003.lean#L1018) · [第 19 条 · 罚款区间](条文补录003.lean#L1042) · [第 20 条 · 罚款区间](条文补录003.lean#L1061) |
| [浙江省法律援助条例](原文/浙江省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512) | 30 | [第 3 条 · 明示途径核对](条文补录2701.lean#L649) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 5 条 · 支持职责核对](条文补录2801.lean#L936) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 11 条 · 工作日数余量](条文补录003.lean#L1074) · [第 14 条 · 主体许可行为](条文补录901.lean#L1819) · [第 16 条 · 任一情形](条文补录003.lean#L1092) · [第 17 条 · 期限余量](数值规则.lean#L1571) · [第 18 条 · 列举情形之一](条文补录302.lean#L585) · [第 19 条 · 日数余量](条文补录003.lean#L1107) · [第 20 条 · 义务](行为规范006.lean#L314) · [第 21 条 · 禁止](行为规范006.lean#L318) · [第 24 条 · 条件许可行为](条文补录902.lean#L12) · [第 25 条 · 分句条件义务](条文补录602.lean#L963) · [第 26 条 · 条件义务](条文补录402.lean#L1172) · [第 27 条 · 倍数罚款](条文补录101.lean#L2209) · [第 28 条 · 条件许可行为](条文补录902.lean#L25) |
| [浙江省流动人口居住登记条例](原文/浙江省流动人口居住登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974) | 40 | [第 3 条 · 义务](行为规范006.lean#L325) · [第 4 条 · 直接负责事项](条文补录801.lean#L941) · [第 5 条 · 村居委员会职责](条文补录702.lean#L378) · [第 7 条 · 未满周岁](条文补录102.lean#L13) · [第 8 条 · 工作日数余量](条文补录003.lean#L1120) · [第 9 条 · 工作日数余量](条文补录003.lean#L1134) · [第 10 条 · 义务](行为规范006.lean#L329) · [第 11 条 · 期限余量](数值规则.lean#L1585) · [第 13 条 · 日数余量](条文补录003.lean#L1150) · [第 14 条 · 义务](行为规范006.lean#L333) · [第 18 条 · 日数余量](条文补录003.lean#L1163) · [第 19 条 · 日数余量](条文补录003.lean#L1176) · [第 20 条 · 义务](行为规范006.lean#L337) · [第 21 条 · 条件许可行为](条文补录902.lean#L38) · [第 22 条 · 条件义务](条文补录402.lean#L1185) · [第 23 条 · 条件义务](条文补录402.lean#L1198) · [第 24 条 · 普遍禁止](条文补录702.lean#L391) · [第 26 条 · 清单权利适用](条文补录2001.lean#L335) · [第 27 条 · 义务](行为规范006.lean#L341) · [第 28 条 · 义务](行为规范006.lean#L345) · [第 30 条 · 义务](行为规范006.lean#L349) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L1287) · [第 33 条 · 罚款区间](条文补录003.lean#L1191) · [第 36 条 · 罚款上限](条文补录102.lean#L26) · [第 37 条 · 任一情形](条文补录003.lean#L1204) |
| [浙江省海域使用管理条例](原文/浙江省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd) | 45 | [第 5 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 义务](行为规范006.lean#L356) · [第 8 条 · 标准规范核对](条文补录1401.lean#L923) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 10 条 · 期限余量](数值规则.lean#L1598) · [第 11 条 · 条件义务](条文补录402.lean#L1211) · [第 12 条 · 条件义务](条文补录402.lean#L1224) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L264) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L936) · [第 18 条 · 日数余量](条文补录003.lean#L1221) · [第 19 条 · 阶段义务](条文补录501.lean#L1094) · [第 20 条 · 日数余量](条文补录003.lean#L1235) · [第 21 条 · 条件义务](条文补录402.lean#L1237) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 23 条 · 并列行为核对](条文补录2301.lean#L754) · [第 25 条 · 条件义务](条文补录402.lean#L1250) · [第 27 条 · 日数余量](条文补录003.lean#L1249) · [第 29 条 · 条件义务](条文补录402.lean#L1263) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1300) · [第 41 条 · 罚款区间](条文补录003.lean#L1264) · [第 42 条 · 任一情形](条文补录003.lean#L1277) |
| [浙江省海塘建设管理条例](原文/浙江省海塘建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2) | 33 | [第 2 条 · 地域和事项](条文补录302.lean#L604) · [第 3 条 · 并列原则核对](条文补录1401.lean#L936) · [第 4 条 · 义务](行为规范006.lean#L363) · [第 5 条 · 县级以上职责](条文补录702.lean#L404) · [第 6 条 · 县级以上职责](条文补录702.lean#L417) · [第 7 条 · 义务](行为规范006.lean#L367) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L964) · [第 13 条 · 并列义务](条文补录402.lean#L1276) · [第 14 条 · 义务](行为规范006.lean#L371) · [第 15 条 · 数量下限](条文补录102.lean#L37) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 18 条 · 阶段义务](条文补录501.lean#L1107) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 22 条 · 义务](行为规范006.lean#L375) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L948) · [第 25 条 · 制定编制主体](条文补录2201.lean#L961) · [第 26 条 · 并列义务](条文补录402.lean#L1289) · [第 27 条 · 分句条件义务](条文补录602.lean#L976) · [第 28 条 · 义务](行为规范006.lean#L379) · [第 29 条 · 义务](行为规范006.lean#L383) · [第 30 条 · 义务](行为规范006.lean#L387) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1313) · [第 32 条 · 罚款区间](数值规则.lean#L1612) |
| [浙江省海洋经济高质量发展促进条例](原文/浙江省海洋经济高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97) | 60 | [第 2 条 · 地域和事项](条文补录302.lean#L621) · [第 3 条 · 并列原则核对](条文补录1401.lean#L949) · [第 4 条 · 义务](行为规范006.lean#L394) · [第 5 条 · 职责分工事项](条文补录801.lean#L971) · [第 6 条 · 义务](行为规范006.lean#L398) · [第 7 条 · 义务](行为规范006.lean#L402) · [第 8 条 · 义务](行为规范006.lean#L406) · [第 10 条 · 义务](行为规范006.lean#L410) · [第 11 条 · 义务](行为规范006.lean#L414) · [第 12 条 · 义务](行为规范006.lean#L418) · [第 13 条 · 义务](行为规范006.lean#L422) · [第 14 条 · 义务](行为规范006.lean#L426) · [第 15 条 · 义务](行为规范006.lean#L430) · [第 16 条 · 义务](行为规范006.lean#L434) · [第 17 条 · 并列四项任务](条文补录1101.lean#L845) · [第 18 条 · 并列三项任务](条文补录1101.lean#L858) · [第 19 条 · 并列四项任务](条文补录1101.lean#L871) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1677) · [第 21 条 · 义务](行为规范006.lean#L438) · [第 22 条 · 义务](行为规范006.lean#L442) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1690) · [第 24 条 · 义务](行为规范006.lean#L446) · [第 26 条 · 义务](行为规范006.lean#L450) · [第 27 条 · 义务](行为规范006.lean#L454) · [第 28 条 · 义务](行为规范006.lean#L458) · [第 29 条 · 义务](行为规范006.lean#L462) · [第 30 条 · 义务](行为规范006.lean#L466) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 32 条 · 各级职责](条文补录702.lean#L430) · [第 33 条 · 义务](行为规范006.lean#L470) · [第 34 条 · 县级以上职责](条文补录702.lean#L443) · [第 37 条 · 义务](行为规范006.lean#L474) · [第 39 条 · 并列三项任务](条文补录1101.lean#L884) · [第 40 条 · 义务](行为规范006.lean#L478) · [第 41 条 · 根据实际情况办理](条文补录1801.lean#L792) · [第 42 条 · 义务](行为规范006.lean#L482) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L961) · [第 44 条 · 并列六项任务](条文补录1101.lean#L897) · [第 45 条 · 并列五项任务](条文补录1101.lean#L910) · [第 46 条 · 义务](行为规范006.lean#L486) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 49 条 · 义务](行为规范006.lean#L490) · [第 50 条 · 义务](行为规范006.lean#L494) · [第 51 条 · 义务](行为规范006.lean#L498) · [第 53 条 · 义务](行为规范006.lean#L502) · [第 54 条 · 义务](行为规范006.lean#L506) · [第 56 条 · 并列三项任务](条文补录1101.lean#L923) · [第 57 条 · 罚款上限](条文补录102.lean#L50) · [第 58 条 · 义务](行为规范006.lean#L510) · [第 59 条 · 义务](行为规范006.lean#L514) · [第 60 条 · 施行日](条文补录003.lean#L1293) |
| [浙江省消防条例](原文/浙江省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8) | 69 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 4 条 · 义务](行为规范006.lean#L521) · [第 5 条 · 义务](行为规范006.lean#L525) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1356) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 14 条 · 数量下限](条文补录102.lean#L63) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 17 条 · 分句条件义务](条文补录602.lean#L989) · [第 18 条 · 义务](行为规范006.lean#L529) · [第 20 条 · 分句条件义务](条文补录602.lean#L1002) · [第 21 条 · 及时办理](条文补录1201.lean#L1716) · [第 22 条 · 义务](行为规范006.lean#L533) · [第 23 条 · 分句条件义务](条文补录602.lean#L1015) · [第 24 条 · 期限余量](数值规则.lean#L1625) · [第 25 条 · 分句条件义务](条文补录602.lean#L1028) · [第 27 条 · 分句条件义务](条文补录602.lean#L1041) · [第 29 条 · 规定要求核对](条文补录1401.lean#L962) · [第 31 条 · 乡镇和街道职责](条文补录702.lean#L456) · [第 33 条 · 并列两项任务](条文补录1101.lean#L936) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 35 条 · 周期办理](条文补录1201.lean#L1729) · [第 36 条 · 数量下限](条文补录102.lean#L80) · [第 38 条 · 义务](行为规范006.lean#L537) · [第 39 条 · 义务](行为规范006.lean#L541) · [第 40 条 · 加强工作](条文补录1701.lean#L649) · [第 41 条 · 义务](行为规范006.lean#L545) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L987) · [第 43 条 · 义务](行为规范006.lean#L549) · [第 45 条 · 义务](行为规范006.lean#L553) · [第 46 条 · 规定要求核对](条文补录1401.lean#L975) · [第 48 条 · 阶段义务](条文补录501.lean#L1120) · [第 49 条 · 周期办理](条文补录1201.lean#L1742) · [第 50 条 · 义务](行为规范006.lean#L557) · [第 51 条 · 立即办理](条文补录1201.lean#L1755) · [第 52 条 · 义务](行为规范006.lean#L561) · [第 53 条 · 义务](行为规范006.lean#L565) · [第 54 条 · 任一情形](条文补录003.lean#L1306) · [第 55 条 · 义务](行为规范006.lean#L569) · [第 56 条 · 工作日数余量](条文补录003.lean#L1324) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1326) · [第 60 条 · 罚款区间](条文补录003.lean#L1340) · [第 61 条 · 罚款区间](条文补录003.lean#L1353) · [第 62 条 · 罚款区间](条文补录003.lean#L1366) · [第 63 条 · 罚款区间](条文补录003.lean#L1380) · [第 64 条 · 罚款区间](条文补录003.lean#L1394) · [第 65 条 · 罚款区间](条文补录003.lean#L1408) · [第 66 条 · 罚款区间](条文补录003.lean#L1421) · [第 67 条 · 任一情形](条文补录003.lean#L1434) · [第 68 条 · 列举情形之一](条文补录302.lean#L638) |
| [浙江省渔业管理条例](原文/浙江省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c) | 67 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L404) · [第 3 条 · 义务](行为规范006.lean#L576) · [第 4 条 · 县级以上职责](条文补录702.lean#L469) · [第 5 条 · 义务](行为规范006.lean#L580) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 8 条 · 义务](行为规范006.lean#L584) · [第 9 条 · 分项义务](条文补录302.lean#L661) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 15 条 · 县级以上职责](条文补录702.lean#L482) · [第 18 条 · 条件禁止](条文补录402.lean#L1302) · [第 19 条 · 义务](行为规范006.lean#L588) · [第 20 条 · 制定编制主体](条文补录2201.lean#L974) · [第 21 条 · 条件义务](条文补录402.lean#L1315) · [第 23 条 · 义务](行为规范006.lean#L592) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 25 条 · 义务](行为规范006.lean#L596) · [第 26 条 · 条件义务](条文补录402.lean#L1328) · [第 29 条 · 义务](行为规范006.lean#L600) · [第 30 条 · 义务](行为规范006.lean#L604) · [第 31 条 · 标准规范核对](条文补录1401.lean#L988) · [第 35 条 · 条件许可行为](条文补录902.lean#L51) · [第 36 条 · 义务](行为规范006.lean#L608) · [第 37 条 · 标准规范核对](条文补录1401.lean#L1001) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 47 条 · 两项禁止](条文补录602.lean#L1054) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L1339) · [第 49 条 · 倍数罚款](条文补录102.lean#L92) · [第 50 条 · 罚款区间](条文补录003.lean#L1450) · [第 51 条 · 任一情形](条文补录003.lean#L1464) · [第 52 条 · 罚款上限](条文补录102.lean#L106) · [第 53 条 · 罚款上限](条文补录102.lean#L117) · [第 55 条 · 罚款区间](数值规则.lean#L1639) · [第 56 条 · 罚款上限](条文补录102.lean#L128) · [第 58 条 · 任一情形](条文补录003.lean#L1480) · [第 59 条 · 任一情形](条文补录003.lean#L1496) · [第 60 条 · 罚款上限](条文补录102.lean#L139) · [第 64 条 · 任一情形](条文补录003.lean#L1514) · [第 66 条 · 会同分工核对](条文补录4401.lean#L60) |
| [浙江省渔港渔业船舶管理条例](原文/浙江省渔港渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L682) · [第 3 条 · 直接负责事项](条文补录801.lean#L986) · [第 4 条 · 义务](行为规范006.lean#L615) · [第 5 条 · 义务](行为规范006.lean#L619) · [第 9 条 · 义务](行为规范006.lean#L623) · [第 11 条 · 条件义务](条文补录402.lean#L1341) · [第 12 条 · 条件许可行为](条文补录902.lean#L64) · [第 13 条 · 义务](行为规范006.lean#L627) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 16 条 · 禁止](行为规范006.lean#L631) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1768) · [第 21 条 · 条件禁止](条文补录402.lean#L1354) · [第 22 条 · 义务](行为规范006.lean#L635) · [第 23 条 · 禁止](行为规范006.lean#L639) · [第 26 条 · 义务](行为规范006.lean#L643) · [第 27 条 · 任一情形](条文补录003.lean#L1532) · [第 28 条 · 条件义务](条文补录402.lean#L1367) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 32 条 · 分句条件义务](条文补录602.lean#L1067) · [第 33 条 · 全部条件](条文补录003.lean#L1549) · [第 34 条 · 任一情形](条文补录003.lean#L1568) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L1222) · [第 37 条 · 并列义务](条文补录402.lean#L1380) · [第 38 条 · 义务](行为规范006.lean#L647) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1352) · [第 40 条 · 任一情形](条文补录003.lean#L1585) · [第 41 条 · 任一情形](条文补录003.lean#L1600) · [第 42 条 · 罚款区间](数值规则.lean#L1655) · [第 44 条 · 罚款区间](条文补录003.lean#L1616) · [第 46 条 · 罚款区间](条文补录003.lean#L1629) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L403) |
| [浙江省温州生态园保护管理条例](原文/浙江省温州生态园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L698) · [第 4 条 · 义务](行为规范001.lean#L911) · [第 5 条 · 义务](行为规范001.lean#L915) · [第 6 条 · 加强工作](条文补录1701.lean#L662) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 10 条 · 义务](行为规范001.lean#L919) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L637) · [第 12 条 · 并列三项任务](条文补录1101.lean#L949) · [第 13 条 · 义务](行为规范001.lean#L923) · [第 15 条 · 义务](行为规范001.lean#L927) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L688) · [第 19 条 · 义务](行为规范001.lean#L931) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 21 条 · 义务](行为规范001.lean#L935) · [第 24 条 · 并列两项任务](条文补录1101.lean#L962) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 26 条 · 县级以上职责](条文补录702.lean#L495) · [第 27 条 · 义务](行为规范001.lean#L939) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 29 条 · 并列六项任务](条文补录1101.lean#L975) · [第 30 条 · 义务](行为规范001.lean#L943) · [第 31 条 · 县级以上职责](条文补录702.lean#L508) · [第 32 条 · 义务](行为规范001.lean#L947) · [第 34 条 · 义务](行为规范001.lean#L951) · [第 35 条 · 义务](行为规范001.lean#L955) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L1781) · [第 37 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 38 条 · 义务](行为规范001.lean#L959) · [第 39 条 · 加强工作](条文补录1701.lean#L675) · [第 40 条 · 义务](行为规范001.lean#L963) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 43 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 44 条 · 义务](行为规范001.lean#L967) · [第 45 条 · 义务](行为规范001.lean#L971) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 49 条 · 义务](行为规范001.lean#L975) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L857) |
| [浙江省港口管理条例](原文/浙江省港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L714) · [第 3 条 · 义务](行为规范006.lean#L654) · [第 4 条 · 县级以上职责](条文补录702.lean#L521) · [第 6 条 · 规划方案核对](条文补录1401.lean#L1014) · [第 7 条 · 决定审批主体](条文补录2201.lean#L987) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L1039) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 12 条 · 数量上限](条文补录102.lean#L151) · [第 13 条 · 义务与禁止](条文补录602.lean#L1080) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L650) · [第 15 条 · 标准规范核对](条文补录1401.lean#L1027) · [第 17 条 · 征求职责核对](条文补录2801.lean#L949) · [第 18 条 · 办理程度核对](条文补录2501.lean#L663) · [第 20 条 · 分项义务](条文补录302.lean#L730) · [第 21 条 · 期限余量](数值规则.lean#L1668) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 23 条 · 义务](行为规范006.lean#L658) · [第 24 条 · 分句条件义务](条文补录602.lean#L1093) · [第 25 条 · 立即办理](条文补录1201.lean#L1794) · [第 27 条 · 提前量](条文补录102.lean#L165) · [第 29 条 · 义务](行为规范006.lean#L662) · [第 30 条 · 义务](行为规范006.lean#L666) · [第 31 条 · 明示途径核对](条文补录2701.lean#L701) · [第 32 条 · 并列行为核对](条文补录2301.lean#L768) · [第 34 条 · 列举情形之一](条文补录302.lean#L751) · [第 35 条 · 分句条件义务](条文补录602.lean#L1106) · [第 36 条 · 义务](行为规范006.lean#L670) · [第 37 条 · 分句条件义务](条文补录602.lean#L1119) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1365) · [第 41 条 · 任一情形](条文补录003.lean#L1642) · [第 42 条 · 罚款区间](条文补录003.lean#L1660) · [第 43 条 · 罚款区间](条文补录003.lean#L1676) · [第 44 条 · 限期指令核对](条文补录2601.lean#L236) · [第 45 条 · 罚款区间](条文补录003.lean#L1689) · [第 46 条 · 罚款区间](条文补录003.lean#L1702) · [第 47 条 · 罚款区间](条文补录003.lean#L1715) · [第 48 条 · 罚款区间](条文补录003.lean#L1728) |
| [浙江省湿地保护条例](原文/浙江省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87) | 46 | [第 2 条 · 数量上限](条文补录102.lean#L177) · [第 3 条 · 义务](行为规范006.lean#L677) · [第 4 条 · 职责分工事项](条文补录801.lean#L1001) · [第 5 条 · 义务](行为规范006.lean#L681) · [第 6 条 · 义务](行为规范006.lean#L685) · [第 8 条 · 义务](行为规范006.lean#L689) · [第 9 条 · 义务](行为规范006.lean#L693) · [第 10 条 · 义务](行为规范006.lean#L697) · [第 11 条 · 义务](行为规范006.lean#L701) · [第 12 条 · 义务](行为规范006.lean#L705) · [第 14 条 · 任一情形](条文补录003.lean#L1741) · [第 15 条 · 主体许可行为](条文补录902.lean#L77) · [第 16 条 · 阶段义务](条文补录501.lean#L1133) · [第 17 条 · 义务](行为规范006.lean#L709) · [第 18 条 · 义务](行为规范006.lean#L713) · [第 19 条 · 支持事项](条文补录1501.lean#L1454) · [第 21 条 · 分项义务](条文补录302.lean#L771) · [第 22 条 · 政策表述与方式](条文补录1901.lean#L1511) · [第 23 条 · 分句条件义务](条文补录602.lean#L1132) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L676) · [第 25 条 · 禁止行为](条文补录003.lean#L1760) · [第 26 条 · 义务](行为规范006.lean#L717) · [第 27 条 · 义务](行为规范006.lean#L721) · [第 28 条 · 义务](行为规范006.lean#L725) · [第 29 条 · 义务](行为规范006.lean#L729) · [第 30 条 · 义务](行为规范006.lean#L733) · [第 31 条 · 义务](行为规范006.lean#L737) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 33 条 · 义务](行为规范006.lean#L741) · [第 35 条 · 县级以上职责](条文补录702.lean#L534) · [第 37 条 · 标准规范核对](条文补录1401.lean#L1040) · [第 38 条 · 并列义务](条文补录402.lean#L1393) · [第 39 条 · 并列两项任务](条文补录1101.lean#L988) · [第 40 条 · 义务](行为规范006.lean#L745) · [第 41 条 · 义务](行为规范006.lean#L749) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1378) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 45 条 · 罚款区间](数值规则.lean#L1683) · [第 46 条 · 施行日](条文补录003.lean#L1779) |
| [浙江省燃气管理条例](原文/浙江省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c) | 52 | [第 4 条 · 并列原则核对](条文补录1401.lean#L1053) · [第 5 条 · 义务](行为规范006.lean#L756) · [第 6 条 · 县级以上职责](条文补录702.lean#L547) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 8 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 10 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 11 条 · 期限余量](数值规则.lean#L1696) · [第 12 条 · 义务](行为规范006.lean#L760) · [第 15 条 · 分项义务](条文补录302.lean#L793) · [第 16 条 · 数量上限](条文补录102.lean#L190) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 18 条 · 分项义务](条文补录302.lean#L816) · [第 19 条 · 工作日数余量](条文补录003.lean#L1792) · [第 20 条 · 分项义务](条文补录302.lean#L840) · [第 21 条 · 条件义务](条文补录402.lean#L1406) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 23 条 · 义务](行为规范006.lean#L764) · [第 24 条 · 提前量](条文补录102.lean#L214) · [第 25 条 · 义务与禁止](条文补录602.lean#L1145) · [第 26 条 · 并列行为核对](条文补录2301.lean#L782) · [第 27 条 · 义务](行为规范006.lean#L768) · [第 28 条 · 义务](行为规范006.lean#L772) · [第 29 条 · 普遍禁止](条文补录702.lean#L560) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 31 条 · 日数余量](条文补录003.lean#L1806) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L1158) · [第 34 条 · 条件下的义务与禁止](条文补录602.lean#L1171) · [第 36 条 · 禁止行为](条文补录003.lean#L1819) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 41 条 · 条件许可行为](条文补录902.lean#L90) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1391) · [第 43 条 · 罚款区间](条文补录003.lean#L1839) · [第 44 条 · 罚款区间](条文补录003.lean#L1852) · [第 45 条 · 罚款区间](条文补录003.lean#L1866) · [第 46 条 · 罚款区间](条文补录003.lean#L1879) · [第 47 条 · 罚款区间](条文补录003.lean#L1892) · [第 48 条 · 罚款区间](条文补录003.lean#L1905) · [第 49 条 · 任一情形](条文补录003.lean#L1918) · [第 50 条 · 任一情形](条文补录003.lean#L1935) |
| [浙江省爱国卫生促进条例](原文/浙江省爱国卫生促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515) | 51 | [第 2 条 · 地域和事项](条文补录302.lean#L864) · [第 6 条 · 义务](行为规范006.lean#L779) · [第 10 条 · 乡镇和街道职责](条文补录702.lean#L573) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 14 条 · 义务](行为规范006.lean#L783) · [第 16 条 · 义务](行为规范006.lean#L787) · [第 17 条 · 义务](行为规范006.lean#L791) · [第 18 条 · 义务](行为规范006.lean#L795) · [第 19 条 · 义务](行为规范006.lean#L799) · [第 20 条 · 分句条件义务](条文补录602.lean#L1184) · [第 21 条 · 义务](行为规范006.lean#L803) · [第 22 条 · 县级以上职责](条文补录702.lean#L586) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 24 条 · 义务](行为规范006.lean#L807) · [第 25 条 · 义务](行为规范006.lean#L811) · [第 26 条 · 加强工作](条文补录1701.lean#L688) · [第 30 条 · 期限余量](数值规则.lean#L1709) · [第 31 条 · 义务](行为规范006.lean#L815) · [第 35 条 · 并列行为核对](条文补录2301.lean#L796) · [第 37 条 · 义务](行为规范006.lean#L819) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 39 条 · 县级以上职责](条文补录702.lean#L599) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 41 条 · 义务](行为规范006.lean#L823) · [第 42 条 · 分句条件义务](条文补录602.lean#L1197) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 44 条 · 阶段义务](条文补录501.lean#L1146) · [第 45 条 · 责任转致核对](条文补录3301.lean#L292) · [第 47 条 · 罚款区间](条文补录003.lean#L1953) · [第 48 条 · 罚款区间](条文补录003.lean#L1966) · [第 49 条 · 罚款区间](条文补录003.lean#L1984) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1404) |
| [浙江省物业管理条例](原文/浙江省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202) | 61 | [第 4 条 · 职责分工事项](条文补录801.lean#L1016) · [第 7 条 · 征求职责核对](条文补录2801.lean#L962) · [第 8 条 · 日数余量](条文补录003.lean#L1997) · [第 9 条 · 主体许可行为](条文补录902.lean#L103) · [第 11 条 · 条件义务](条文补录402.lean#L1419) · [第 12 条 · 符合要求核对](条文补录3801.lean#L418) · [第 13 条 · 期限余量](数值规则.lean#L1724) · [第 14 条 · 公示公开要求](条文补录2401.lean#L349) · [第 15 条 · 日数余量](条文补录003.lean#L2015) · [第 16 条 · 条件义务](条文补录402.lean#L1432) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L880) · [第 22 条 · 明确事项核对](条文补录3001.lean#L337) · [第 24 条 · 条件禁止](条文补录402.lean#L1445) · [第 25 条 · 阶段义务](条文补录501.lean#L1159) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L992) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 29 条 · 日数余量](条文补录003.lean#L2030) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 31 条 · 阶段义务](条文补录501.lean#L1185) · [第 32 条 · 周期办理](条文补录1201.lean#L1807) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 34 条 · 义务](行为规范006.lean#L830) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1210) · [第 37 条 · 分句条件义务](条文补录602.lean#L1223) · [第 40 条 · 并列依据核对](条文补录2301.lean#L810) · [第 41 条 · 条件义务](条文补录402.lean#L1458) · [第 43 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 44 条 · 禁止行为](条文补录003.lean#L2056) · [第 45 条 · 条件义务](条文补录402.lean#L1471) · [第 46 条 · 阶段义务](条文补录501.lean#L1198) · [第 48 条 · 依规办理核对](条文补录3801.lean#L432) · [第 49 条 · 制定编制主体](条文补录2201.lean#L1013) · [第 50 条 · 条件许可行为](条文补录902.lean#L116) · [第 51 条 · 义务](行为规范006.lean#L834) · [第 53 条 · 罚款区间](条文补录003.lean#L2077) · [第 54 条 · 罚款区间](条文补录003.lean#L2090) · [第 55 条 · 主体许可行为](条文补录902.lean#L129) · [第 57 条 · 任一情形](条文补录003.lean#L2103) |
| [浙江省特种设备安全管理条例](原文/浙江省特种设备安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c) | 26 | [第 3 条 · 义务](行为规范006.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L1031) · [第 5 条 · 义务](行为规范006.lean#L845) · [第 6 条 · 登记备案要求](条文补录2401.lean#L362) · [第 9 条 · 分句条件义务](条文补录602.lean#L1236) · [第 10 条 · 阶段义务](条文补录501.lean#L1211) · [第 11 条 · 标准规范核对](条文补录1401.lean#L1079) · [第 12 条 · 条件义务](条文补录402.lean#L1484) · [第 13 条 · 条件义务](条文补录402.lean#L1497) · [第 14 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 15 条 · 条件权利行使](条文补录902.lean#L142) · [第 19 条 · 义务](行为规范006.lean#L849) · [第 20 条 · 义务](行为规范006.lean#L853) · [第 21 条 · 法律行政法规转致](条文补录1001.lean#L1417) · [第 22 条 · 罚款区间](数值规则.lean#L1743) · [第 23 条 · 罚款区间](条文补录003.lean#L2121) · [第 24 条 · 罚款区间](条文补录003.lean#L2136) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L306) |
| [浙江省生态环境保护条例](原文/浙江省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc) | 69 | [第 2 条 · 地域和事项](条文补录302.lean#L880) · [第 4 条 · 义务](行为规范006.lean#L860) · [第 6 条 · 村居委员会职责](条文补录702.lean#L612) · [第 7 条 · 义务](行为规范006.lean#L864) · [第 8 条 · 义务](行为规范006.lean#L868) · [第 9 条 · 义务](行为规范006.lean#L872) · [第 10 条 · 义务](行为规范006.lean#L876) · [第 11 条 · 义务](行为规范006.lean#L880) · [第 12 条 · 义务](行为规范006.lean#L884) · [第 13 条 · 义务](行为规范006.lean#L888) · [第 14 条 · 义务](行为规范006.lean#L892) · [第 15 条 · 义务](行为规范006.lean#L896) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1820) · [第 18 条 · 列举情形之一](条文补录302.lean#L896) · [第 19 条 · 列举情形之一](条文补录302.lean#L915) · [第 21 条 · 义务](行为规范006.lean#L900) · [第 22 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 23 条 · 条件义务](条文补录402.lean#L1510) · [第 24 条 · 阶段义务](条文补录501.lean#L1224) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1482) · [第 26 条 · 义务](行为规范006.lean#L904) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1496) · [第 29 条 · 及时办理](条文补录1202.lean#L13) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 32 条 · 义务](行为规范006.lean#L908) · [第 33 条 · 义务](行为规范006.lean#L912) · [第 34 条 · 义务](行为规范006.lean#L916) · [第 35 条 · 义务](行为规范006.lean#L920) · [第 36 条 · 义务](行为规范006.lean#L924) · [第 37 条 · 义务](行为规范006.lean#L928) · [第 38 条 · 义务](行为规范006.lean#L932) · [第 39 条 · 义务](行为规范006.lean#L936) · [第 40 条 · 义务](行为规范006.lean#L940) · [第 41 条 · 义务](行为规范006.lean#L944) · [第 42 条 · 义务](行为规范006.lean#L948) · [第 43 条 · 县级以上职责](条文补录702.lean#L625) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 47 条 · 义务](行为规范006.lean#L952) · [第 48 条 · 义务](行为规范006.lean#L956) · [第 50 条 · 明示途径核对](条文补录2701.lean#L753) · [第 51 条 · 义务](行为规范006.lean#L960) · [第 52 条 · 义务](行为规范006.lean#L964) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1538) · [第 54 条 · 条件义务](条文补录402.lean#L1523) · [第 55 条 · 可选委托、授权及邀请](条文补录3101.lean#L894) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L975) · [第 57 条 · 义务](行为规范006.lean#L968) · [第 58 条 · 义务](行为规范006.lean#L972) · [第 59 条 · 建立与健全事项](条文补录1601.lean#L1039) · [第 61 条 · 条件许可行为](条文补录902.lean#L155) · [第 63 条 · 条件许可行为](条文补录902.lean#L168) · [第 64 条 · 法律行政法规转致](条文补录1001.lean#L1430) · [第 65 条 · 罚款区间](数值规则.lean#L1756) |
| [浙江省生活垃圾管理条例](原文/浙江省生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad) | 51 | [第 2 条 · 地域和事项](条文补录302.lean#L934) · [第 4 条 · 义务](行为规范006.lean#L979) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 义务](行为规范006.lean#L983) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 8 条 · 义务](行为规范006.lean#L987) · [第 9 条 · 义务](行为规范006.lean#L991) · [第 10 条 · 义务](行为规范006.lean#L995) · [第 13 条 · 数量下限](条文补录102.lean#L225) · [第 15 条 · 分句条件义务](条文补录602.lean#L1262) · [第 16 条 · 义务](行为规范006.lean#L999) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L883) · [第 18 条 · 义务](行为规范006.lean#L1003) · [第 19 条 · 并列行为核对](条文补录2301.lean#L824) · [第 20 条 · 各级职责](条文补录702.lean#L638) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 24 条 · 县级以上职责](条文补录702.lean#L651) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 30 条 · 办理管理主体](条文补录2201.lean#L1026) · [第 31 条 · 分项义务](条文补录302.lean#L951) · [第 32 条 · 办理管理主体](条文补录2201.lean#L1039) · [第 33 条 · 分项义务](条文补录302.lean#L972) · [第 34 条 · 主体许可行为](条文补录902.lean#L181) · [第 36 条 · 依指定依据办理](条文补录1202.lean#L26) · [第 37 条 · 乡镇和街道职责](条文补录702.lean#L664) · [第 38 条 · 分项义务](条文补录302.lean#L992) · [第 39 条 · 义务](行为规范006.lean#L1007) · [第 40 条 · 义务](行为规范006.lean#L1011) · [第 41 条 · 条件义务](条文补录402.lean#L1536) · [第 42 条 · 责任转致核对](条文补录3301.lean#L306) · [第 43 条 · 责令事项核对](条文补录2601.lean#L250) · [第 44 条 · 罚款区间](条文补录003.lean#L2152) · [第 45 条 · 罚款区间](条文补录003.lean#L2165) · [第 46 条 · 罚款区间](条文补录003.lean#L2178) · [第 47 条 · 罚款区间](数值规则.lean#L1769) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L417) |
| [浙江省电力条例](原文/浙江省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8) | 81 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1105) · [第 4 条 · 义务](行为规范006.lean#L1018) · [第 6 条 · 加强工作](条文补录1701.lean#L701) · [第 7 条 · 义务](行为规范006.lean#L1022) · [第 8 条 · 义务](行为规范006.lean#L1026) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L1065) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 12 条 · 义务](行为规范006.lean#L1030) · [第 13 条 · 义务](行为规范006.lean#L1034) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 18 条 · 分句条件义务](条文补录602.lean#L1275) · [第 19 条 · 分句条件义务](条文补录602.lean#L1288) · [第 20 条 · 结合因素核对](条文补录3801.lean#L446) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L236) · [第 22 条 · 条件义务](条文补录402.lean#L1549) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L1566) · [第 26 条 · 义务](行为规范006.lean#L1038) · [第 27 条 · 义务](行为规范006.lean#L1042) · [第 28 条 · 条件下的义务与禁止](条文补录602.lean#L1301) · [第 29 条 · 义务](行为规范006.lean#L1046) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L1078) · [第 32 条 · 义务](行为规范006.lean#L1050) · [第 33 条 · 分句条件义务](条文补录602.lean#L1314) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 37 条 · 数量下限](条文补录102.lean#L238) · [第 38 条 · 条件许可行为](条文补录902.lean#L194) · [第 39 条 · 义务](行为规范006.lean#L1054) · [第 40 条 · 条件许可行为](条文补录902.lean#L207) · [第 41 条 · 周期办理](条文补录1202.lean#L39) · [第 42 条 · 义务](行为规范006.lean#L1058) · [第 43 条 · 义务](行为规范006.lean#L1062) · [第 44 条 · 义务](行为规范006.lean#L1066) · [第 45 条 · 义务](行为规范006.lean#L1070) · [第 46 条 · 义务](行为规范006.lean#L1074) · [第 47 条 · 数量上限](条文补录102.lean#L253) · [第 48 条 · 条件许可行为](条文补录902.lean#L220) · [第 50 条 · 条件许可行为](条文补录902.lean#L233) · [第 51 条 · 逐项禁令核对](条文补录4301.lean#L252) · [第 52 条 · 工作日数余量](条文补录003.lean#L2192) · [第 53 条 · 阶段义务](条文补录501.lean#L1237) · [第 56 条 · 义务](行为规范006.lean#L1078) · [第 57 条 · 分句条件义务](条文补录602.lean#L1327) · [第 58 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 59 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 60 条 · 条件义务](条文补录402.lean#L1562) · [第 61 条 · 义务](行为规范006.lean#L1082) · [第 63 条 · 阶段义务](条文补录501.lean#L1250) · [第 64 条 · 普遍禁止](条文补录702.lean#L677) · [第 65 条 · 条件许可行为](条文补录902.lean#L246) · [第 66 条 · 日数余量](条文补录003.lean#L2213) · [第 68 条 · 并列行为核对](条文补录2301.lean#L838) · [第 69 条 · 两项禁止](条文补录602.lean#L1353) · [第 70 条 · 条件义务](条文补录402.lean#L1575) · [第 71 条 · 立即办理](条文补录1202.lean#L65) · [第 72 条 · 分项禁止](条文补录302.lean#L1011) · [第 74 条 · 分句条件义务](条文补录602.lean#L1366) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [第 77 条 · 罚款区间](条文补录003.lean#L2228) · [第 78 条 · 罚款区间](数值规则.lean#L1782) · [第 79 条 · 履职行为处分核对](条文补录3401.lean#L320) |
| [浙江省电动自行车管理条例](原文/浙江省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216) | 29 | [第 2 条 · 地域和事项](条文补录302.lean#L1031) · [第 3 条 · 义务](行为规范006.lean#L1089) · [第 4 条 · 直接负责事项](条文补录801.lean#L1061) · [第 5 条 · 义务](行为规范006.lean#L1093) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 7 条 · 义务](行为规范006.lean#L1097) · [第 8 条 · 及时办理](条文补录1202.lean#L78) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L1379) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 11 条 · 当场办理](条文补录1202.lean#L91) · [第 12 条 · 义务](行为规范006.lean#L1101) · [第 14 条 · 义务](行为规范006.lean#L1105) · [第 15 条 · 周期办理](条文补录1202.lean#L104) · [第 16 条 · 组织活动](条文补录1701.lean#L714) · [第 17 条 · 条件义务](条文补录402.lean#L1588) · [第 19 条 · 条件禁止](条文补录402.lean#L1601) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L1456) · [第 23 条 · 罚款区间](条文补录003.lean#L2241) · [第 24 条 · 罚款区间](数值规则.lean#L1795) · [第 25 条 · 罚款区间](条文补录003.lean#L2255) · [第 26 条 · 罚款区间](条文补录003.lean#L2268) · [第 27 条 · 罚款区间](条文补录003.lean#L2283) · [第 28 条 · 条件义务](条文补录402.lean#L1614) · [第 29 条 · 施行日](条文补录003.lean#L2296) |
| [浙江省电子商务条例](原文/浙江省电子商务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd) | 31 | [第 2 条 · 条件义务](条文补录402.lean#L1627) · [第 4 条 · 直接负责事项](条文补录801.lean#L1076) · [第 5 条 · 义务](行为规范007.lean#L12) · [第 6 条 · 义务](行为规范007.lean#L16) · [第 8 条 · 工作日数余量](条文补录003.lean#L2309) · [第 10 条 · 义务](行为规范007.lean#L20) · [第 13 条 · 条件义务](条文补录402.lean#L1640) · [第 14 条 · 禁止](行为规范007.lean#L24) · [第 17 条 · 分句条件义务](条文补录602.lean#L1392) · [第 18 条 · 条件义务](条文补录402.lean#L1653) · [第 19 条 · 条件义务](条文补录402.lean#L1666) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 21 条 · 义务](行为规范007.lean#L28) · [第 24 条 · 罚款区间](条文补录003.lean#L2325) · [第 25 条 · 罚款区间](数值规则.lean#L1808) · [第 26 条 · 罚款区间](条文补录003.lean#L2338) · [第 28 条 · 罚款区间](条文补录003.lean#L2351) · [第 29 条 · 罚款区间](条文补录003.lean#L2365) · [第 30 条 · 罚款区间](条文补录003.lean#L2378) · [第 31 条 · 施行日](条文补录003.lean#L2391) |
| [浙江省知识产权保护和促进条例](原文/浙江省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745) | 55 | [第 2 条 · 地域和事项](条文补录302.lean#L1048) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1118) · [第 4 条 · 义务](行为规范007.lean#L35) · [第 5 条 · 职责分工事项](条文补录801.lean#L1091) · [第 6 条 · 义务](行为规范007.lean#L39) · [第 7 条 · 义务](行为规范007.lean#L43) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L779) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 10 条 · 义务](行为规范007.lean#L47) · [第 11 条 · 分句条件义务](条文补录602.lean#L1405) · [第 12 条 · 层级履行核对](条文补录4701.lean#L103) · [第 13 条 · 义务](行为规范007.lean#L51) · [第 14 条 · 义务](行为规范007.lean#L55) · [第 15 条 · 义务](行为规范007.lean#L59) · [第 16 条 · 会同办理](条文补录1202.lean#L117) · [第 17 条 · 义务](行为规范007.lean#L63) · [第 18 条 · 义务](行为规范007.lean#L67) · [第 19 条 · 分句条件义务](条文补录602.lean#L1418) · [第 21 条 · 义务](行为规范007.lean#L71) · [第 22 条 · 义务](行为规范007.lean#L75) · [第 23 条 · 义务](行为规范007.lean#L79) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 26 条 · 清单许可适用](条文补录2001.lean#L349) · [第 27 条 · 日数余量](条文补录003.lean#L2404) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 29 条 · 义务](行为规范007.lean#L83) · [第 31 条 · 期限余量](数值规则.lean#L1821) · [第 32 条 · 社会公开](条文补录1202.lean#L130) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L1431) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1444) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L1065) · [第 40 条 · 义务](行为规范007.lean#L87) · [第 41 条 · 义务](行为规范007.lean#L91) · [第 42 条 · 义务](行为规范007.lean#L95) · [第 43 条 · 义务](行为规范007.lean#L99) · [第 44 条 · 义务](行为规范007.lean#L103) · [第 46 条 · 义务](行为规范007.lean#L107) · [第 47 条 · 义务](行为规范007.lean#L111) · [第 48 条 · 义务](行为规范007.lean#L115) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L1469) · [第 52 条 · 罚款区间](条文补录003.lean#L2421) · [第 53 条 · 罚款区间](条文补录003.lean#L2437) · [第 55 条 · 施行日](条文补录003.lean#L2451) |
| [浙江省石油天然气管道建设和保护条例](原文/浙江省石油天然气管道建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70) | 51 | [第 4 条 · 义务](行为规范007.lean#L122) · [第 5 条 · 县级以上职责](条文补录702.lean#L690) · [第 7 条 · 条件义务](条文补录402.lean#L1679) · [第 8 条 · 分句条件义务](条文补录602.lean#L1457) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L1287) · [第 10 条 · 义务](行为规范007.lean#L126) · [第 11 条 · 规定要求核对](条文补录1401.lean#L1131) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L350) · [第 15 条 · 数量上限](条文补录102.lean#L264) · [第 17 条 · 并列依据核对](条文补录2301.lean#L852) · [第 18 条 · 阶段义务](条文补录501.lean#L1263) · [第 19 条 · 条件禁止](条文补录402.lean#L1692) · [第 20 条 · 期限余量](数值规则.lean#L1835) · [第 22 条 · 义务](行为规范007.lean#L130) · [第 23 条 · 义务](行为规范007.lean#L134) · [第 24 条 · 义务](行为规范007.lean#L138) · [第 25 条 · 条件义务](条文补录402.lean#L1705) · [第 27 条 · 分句条件禁止](条文补录602.lean#L1470) · [第 29 条 · 提前量](条文补录102.lean#L284) · [第 32 条 · 条件义务](条文补录402.lean#L1718) · [第 34 条 · 义务](行为规范007.lean#L142) · [第 35 条 · 义务](行为规范007.lean#L146) · [第 36 条 · 义务](行为规范007.lean#L150) · [第 37 条 · 立即办理](条文补录1202.lean#L143) · [第 40 条 · 分句条件禁止](条文补录602.lean#L1483) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1482) · [第 42 条 · 罚款区间](条文补录003.lean#L2464) · [第 44 条 · 罚款区间](条文补录003.lean#L2485) · [第 45 条 · 罚款区间](条文补录003.lean#L2498) · [第 46 条 · 罚款区间](条文补录003.lean#L2511) · [第 47 条 · 罚款区间](条文补录003.lean#L2524) · [第 49 条 · 任一情形](条文补录003.lean#L2539) |
| [浙江省矿产资源管理条例](原文/浙江省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb) | 41 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L460) · [第 3 条 · 义务](行为规范007.lean#L157) · [第 4 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1157) · [第 7 条 · 县级以上职责](条文补录702.lean#L703) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L689) · [第 9 条 · 并列行为核对](条文补录2301.lean#L866) · [第 10 条 · 义务](行为规范007.lean#L161) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 12 条 · 协调关系核对](条文补录2701.lean#L792) · [第 13 条 · 条件下的义务与禁止](条文补录602.lean#L1496) · [第 16 条 · 适应关系核对](条文补录2701.lean#L805) · [第 17 条 · 义务](行为规范007.lean#L165) · [第 18 条 · 义务](行为规范007.lean#L169) · [第 24 条 · 条件义务](条文补录402.lean#L1731) · [第 25 条 · 义务](行为规范007.lean#L173) · [第 26 条 · 分句条件义务](条文补录602.lean#L1509) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 28 条 · 分句条件义务](条文补录602.lean#L1522) · [第 29 条 · 义务](行为规范007.lean#L177) · [第 31 条 · 义务](行为规范007.lean#L181) · [第 33 条 · 会同分工核对](条文补录4401.lean#L124) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 38 条 · 罚款上限](条文补录102.lean#L300) · [第 40 条 · 任一情形](条文补录003.lean#L2557) |
| [浙江省社会养老服务促进条例](原文/浙江省社会养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L1065) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 5 条 · 各级职责](条文补录702.lean#L716) · [第 6 条 · 县级以上职责](条文补录702.lean#L729) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L922) · [第 9 条 · 直接负责事项](条文补录801.lean#L1106) · [第 10 条 · 义务](行为规范007.lean#L188) · [第 11 条 · 义务](行为规范007.lean#L192) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 13 条 · 村居委员会职责](条文补录702.lean#L742) · [第 14 条 · 条件义务](条文补录402.lean#L1744) · [第 15 条 · 义务](行为规范007.lean#L196) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 17 条 · 规划方案核对](条文补录1401.lean#L1170) · [第 19 条 · 义务](行为规范007.lean#L200) · [第 20 条 · 规定要求核对](条文补录1401.lean#L1183) · [第 21 条 · 义务](行为规范007.lean#L204) · [第 22 条 · 义务](行为规范007.lean#L208) · [第 23 条 · 义务](行为规范007.lean#L212) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L1078) · [第 25 条 · 并列义务](条文补录402.lean#L1757) · [第 26 条 · 条件义务](条文补录402.lean#L1770) · [第 27 条 · 义务](行为规范007.lean#L216) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 30 条 · 义务](行为规范007.lean#L220) · [第 32 条 · 义务](行为规范007.lean#L224) · [第 33 条 · 义务](行为规范007.lean#L228) · [第 34 条 · 义务](行为规范007.lean#L232) · [第 35 条 · 义务](行为规范007.lean#L236) · [第 36 条 · 义务](行为规范007.lean#L240) · [第 37 条 · 义务](行为规范007.lean#L244) · [第 38 条 · 义务](行为规范007.lean#L248) · [第 40 条 · 义务](行为规范007.lean#L252) · [第 41 条 · 义务](行为规范007.lean#L256) · [第 42 条 · 可选办理方式](条文补录3101.lean#L908) · [第 43 条 · 可选办理方式](条文补录3101.lean#L922) · [第 44 条 · 义务](行为规范007.lean#L260) · [第 45 条 · 义务](行为规范007.lean#L264) · [第 46 条 · 义务](行为规范007.lean#L268) · [第 48 条 · 义务](行为规范007.lean#L272) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 50 条 · 义务](行为规范007.lean#L276) · [第 52 条 · 法律行政法规转致](条文补录1001.lean#L1495) · [第 53 条 · 罚款区间](数值规则.lean#L1849) · [第 54 条 · 倍数罚款](条文补录102.lean#L311) · [第 55 条 · 任一情形](条文补录003.lean#L2576) |
| [浙江省社会救助条例](原文/浙江省社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682) | 63 | [第 4 条 · 县级以上职责](条文补录702.lean#L755) · [第 5 条 · 义务](行为规范007.lean#L283) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L768) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 11 条 · 工作日数余量](条文补录004.lean#L14) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L936) · [第 14 条 · 未满周岁](条文补录102.lean#L325) · [第 15 条 · 分句条件义务](条文补录602.lean#L1535) · [第 16 条 · 主体许可行为](条文补录902.lean#L259) · [第 20 条 · 并列义务](条文补录402.lean#L1783) · [第 24 条 · 义务](行为规范007.lean#L287) · [第 25 条 · 义务](行为规范007.lean#L291) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L1091) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 31 条 · 阶段义务](条文补录501.lean#L1276) · [第 34 条 · 明示途径核对](条文补录2701.lean#L818) · [第 35 条 · 并列行为核对](条文补录2301.lean#L880) · [第 38 条 · 任一情形](条文补录004.lean#L29) · [第 40 条 · 条件许可行为](条文补录902.lean#L272) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 44 条 · 县级以上职责](条文补录702.lean#L781) · [第 45 条 · 义务](行为规范007.lean#L295) · [第 46 条 · 义务](行为规范007.lean#L299) · [第 47 条 · 义务](行为规范007.lean#L303) · [第 48 条 · 及时办理](条文补录1202.lean#L156) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 50 条 · 义务](行为规范007.lean#L307) · [第 51 条 · 列举情形之一](条文补录302.lean#L1082) · [第 52 条 · 义务](行为规范007.lean#L311) · [第 53 条 · 阶段义务](条文补录501.lean#L1289) · [第 54 条 · 乡镇和街道职责](条文补录702.lean#L794) · [第 57 条 · 义务](行为规范007.lean#L315) · [第 58 条 · 期限余量](数值规则.lean#L1867) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1508) · [第 60 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 62 条 · 许可条件与依据](条文补录2101.lean#L1104) |
| [浙江省禁毒条例](原文/浙江省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b) | 54 | [第 2 条 · 义务](行为规范007.lean#L322) · [第 3 条 · 分项义务](条文补录302.lean#L1103) · [第 5 条 · 义务](行为规范007.lean#L326) · [第 6 条 · 义务](行为规范007.lean#L330) · [第 7 条 · 义务](行为规范007.lean#L334) · [第 10 条 · 义务](行为规范007.lean#L338) · [第 11 条 · 义务](行为规范007.lean#L342) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 17 条 · 日数余量](条文补录004.lean#L46) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 19 条 · 日数余量](条文补录004.lean#L63) · [第 20 条 · 义务](行为规范007.lean#L346) · [第 24 条 · 禁止](行为规范007.lean#L350) · [第 25 条 · 义务](行为规范007.lean#L354) · [第 26 条 · 义务](行为规范007.lean#L358) · [第 27 条 · 义务](行为规范007.lean#L362) · [第 28 条 · 条件许可行为](条文补录902.lean#L285) · [第 30 条 · 分句条件义务](条文补录602.lean#L1548) · [第 31 条 · 条件义务](条文补录402.lean#L1796) · [第 34 条 · 义务](行为规范007.lean#L366) · [第 35 条 · 期限余量](数值规则.lean#L1882) · [第 41 条 · 义务](行为规范007.lean#L370) · [第 42 条 · 义务](行为规范007.lean#L374) · [第 43 条 · 分句条件义务](条文补录602.lean#L1561) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L1117) · [第 45 条 · 乡镇和街道职责](条文补录702.lean#L807) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1521) · [第 47 条 · 罚款区间](条文补录004.lean#L77) · [第 48 条 · 罚款区间](条文补录004.lean#L90) · [第 49 条 · 罚款区间](条文补录004.lean#L103) · [第 50 条 · 罚款区间](条文补录004.lean#L116) · [第 51 条 · 罚款区间](条文补录004.lean#L133) · [第 52 条 · 罚款区间](条文补录004.lean#L146) · [第 53 条 · 罚款区间](条文补录004.lean#L160) |
| [浙江省科学技术普及条例](原文/浙江省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L1126) · [第 4 条 · 义务](行为规范001.lean#L982) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 7 条 · 义务](行为规范001.lean#L986) · [第 8 条 · 义务](行为规范001.lean#L990) · [第 9 条 · 义务](行为规范001.lean#L994) · [第 10 条 · 义务](行为规范001.lean#L998) · [第 11 条 · 义务](行为规范001.lean#L1002) · [第 12 条 · 义务](行为规范001.lean#L1006) · [第 13 条 · 义务](行为规范001.lean#L1010) · [第 14 条 · 义务](行为规范001.lean#L1014) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L948) · [第 16 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L1130) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L702) · [第 19 条 · 义务](行为规范001.lean#L1018) · [第 20 条 · 会同办理](条文补录1202.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L1022) · [第 22 条 · 义务](行为规范001.lean#L1026) · [第 23 条 · 支持事项](条文补录1501.lean#L1650) · [第 24 条 · 义务](行为规范001.lean#L1030) · [第 26 条 · 及时办理](条文补录1202.lean#L182) · [第 27 条 · 分句条件义务](条文补录602.lean#L1574) · [第 28 条 · 义务](行为规范001.lean#L1034) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 30 条 · 县级以上职责](条文补录702.lean#L820) · [第 31 条 · 义务](行为规范001.lean#L1038) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 33 条 · 义务](行为规范001.lean#L1042) · [第 34 条 · 明确事项核对](条文补录3001.lean#L363) · [第 35 条 · 结合特定情况办理](条文补录1801.lean#L961) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L1130) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 40 条 · 义务](行为规范001.lean#L1046) · [第 41 条 · 义务](行为规范001.lean#L1050) · [第 42 条 · 主体许可行为](条文补录902.lean#L298) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L1678) · [第 46 条 · 义务](行为规范001.lean#L1054) · [第 47 条 · 义务](行为规范001.lean#L1058) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 50 条 · 义务](行为规范001.lean#L1062) · [第 51 条 · 义务](行为规范001.lean#L1066) · [第 52 条 · 义务](行为规范001.lean#L1070) |
| [浙江省科学技术进步条例](原文/浙江省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a) | 81 | [第 2 条 · 地域和事项](条文补录302.lean#L1143) · [第 4 条 · 义务](行为规范007.lean#L381) · [第 5 条 · 直接负责事项](条文补录801.lean#L1121) · [第 6 条 · 义务](行为规范007.lean#L385) · [第 9 条 · 县级以上职责](条文补录702.lean#L833) · [第 10 条 · 义务](行为规范007.lean#L389) · [第 11 条 · 会同办理](条文补录1202.lean#L195) · [第 12 条 · 义务](行为规范007.lean#L393) · [第 13 条 · 支持职责核对](条文补录2801.lean#L1001) · [第 14 条 · 义务](行为规范007.lean#L397) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 19 条 · 义务](行为规范007.lean#L401) · [第 20 条 · 义务](行为规范007.lean#L405) · [第 22 条 · 义务](行为规范007.lean#L409) · [第 23 条 · 义务](行为规范007.lean#L413) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 25 条 · 义务](行为规范007.lean#L417) · [第 26 条 · 义务](行为规范007.lean#L421) · [第 27 条 · 义务](行为规范007.lean#L425) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 29 条 · 支持职责核对](条文补录2801.lean#L1014) · [第 30 条 · 义务](行为规范007.lean#L429) · [第 31 条 · 义务](行为规范007.lean#L433) · [第 32 条 · 义务](行为规范007.lean#L437) · [第 33 条 · 义务](行为规范007.lean#L441) · [第 36 条 · 义务](行为规范007.lean#L445) · [第 38 条 · 义务](行为规范007.lean#L449) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L974) · [第 40 条 · 义务](行为规范007.lean#L453) · [第 41 条 · 义务](行为规范007.lean#L457) · [第 42 条 · 义务](行为规范007.lean#L461) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L1143) · [第 44 条 · 义务](行为规范007.lean#L465) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 48 条 · 义务](行为规范007.lean#L469) · [第 49 条 · 义务](行为规范007.lean#L473) · [第 50 条 · 义务](行为规范007.lean#L477) · [第 52 条 · 并列行为核对](条文补录2301.lean#L894) · [第 54 条 · 并列义务](条文补录402.lean#L1809) · [第 55 条 · 义务](行为规范007.lean#L481) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 57 条 · 义务](行为规范007.lean#L485) · [第 58 条 · 义务](行为规范007.lean#L489) · [第 59 条 · 义务](行为规范007.lean#L493) · [第 61 条 · 义务](行为规范007.lean#L497) · [第 62 条 · 义务](行为规范007.lean#L501) · [第 63 条 · 义务](行为规范007.lean#L505) · [第 64 条 · 义务](行为规范007.lean#L509) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 66 条 · 支持事项](条文补录1501.lean#L1692) · [第 67 条 · 义务](行为规范007.lean#L513) · [第 68 条 · 义务](行为规范007.lean#L517) · [第 69 条 · 可选办理方式](条文补录3101.lean#L950) · [第 70 条 · 义务](行为规范007.lean#L521) · [第 71 条 · 义务](行为规范007.lean#L525) · [第 72 条 · 义务](行为规范007.lean#L529) · [第 73 条 · 义务](行为规范007.lean#L533) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L1534) · [第 76 条 · 履职行为处分核对](条文补录3401.lean#L334) · [第 77 条 · 列举情形之一](条文补录302.lean#L1159) · [第 78 条 · 任一情形](条文补录004.lean#L173) · [第 81 条 · 施行日](条文补录004.lean#L191) |
| [浙江省粮食安全保障条例](原文/浙江省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L1181) · [第 3 条 · 逐年办理](条文补录1202.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L1136) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L846) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 7 条 · 义务](行为规范007.lean#L540) · [第 10 条 · 两项禁止](条文补录602.lean#L1587) · [第 12 条 · 义务](行为规范007.lean#L544) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 14 条 · 义务](行为规范007.lean#L548) · [第 15 条 · 县级以上职责](条文补录702.lean#L859) · [第 16 条 · 义务](行为规范007.lean#L552) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1052) · [第 18 条 · 义务](行为规范007.lean#L556) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1196) · [第 20 条 · 阶段义务](条文补录501.lean#L1302) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L1315) · [第 22 条 · 报批后两项程序核对](条文补录4501.lean#L142) · [第 23 条 · 义务](行为规范007.lean#L560) · [第 24 条 · 义务](行为规范007.lean#L564) · [第 25 条 · 分项义务](条文补录302.lean#L1199) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L857) · [第 29 条 · 分项禁止](条文补录302.lean#L1218) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 31 条 · 义务](行为规范007.lean#L568) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L1143) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L1156) · [第 35 条 · 义务](行为规范007.lean#L572) · [第 36 条 · 义务](行为规范007.lean#L576) · [第 37 条 · 义务](行为规范007.lean#L580) · [第 38 条 · 义务](行为规范007.lean#L584) · [第 39 条 · 可选决策程序](条文补录3101.lean#L964) · [第 40 条 · 义务](行为规范007.lean#L588) · [第 41 条 · 义务](行为规范007.lean#L592) · [第 42 条 · 制定编制主体](条文补录2201.lean#L1065) · [第 43 条 · 条件义务](条文补录402.lean#L1822) · [第 45 条 · 行动与明示依据核对](条文补录2501.lean#L715) · [第 46 条 · 义务](行为规范007.lean#L596) · [第 48 条 · 义务](行为规范007.lean#L600) · [第 49 条 · 义务](行为规范007.lean#L604) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1547) · [第 51 条 · 任一情形](条文补录004.lean#L204) · [第 52 条 · 任一情形](条文补录004.lean#L221) · [第 53 条 · 罚款区间](数值规则.lean#L1895) · [第 56 条 · 施行日](条文补录004.lean#L241) |
| [浙江省精神卫生条例](原文/浙江省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724) | 30 | [第 2 条 · 地域和事项](条文补录302.lean#L1239) · [第 3 条 · 义务](行为规范007.lean#L611) · [第 4 条 · 职责分工事项](条文补录801.lean#L1151) · [第 6 条 · 义务](行为规范007.lean#L615) · [第 7 条 · 义务](行为规范007.lean#L619) · [第 8 条 · 义务](行为规范007.lean#L623) · [第 9 条 · 义务](行为规范007.lean#L627) · [第 10 条 · 义务](行为规范007.lean#L631) · [第 11 条 · 义务](行为规范007.lean#L635) · [第 12 条 · 义务](行为规范007.lean#L639) · [第 14 条 · 义务](行为规范007.lean#L643) · [第 15 条 · 县级以上职责](条文补录702.lean#L872) · [第 16 条 · 乡镇和街道职责](条文补录702.lean#L885) · [第 17 条 · 分句条件义务](条文补录602.lean#L1600) · [第 18 条 · 义务](行为规范007.lean#L647) · [第 19 条 · 义务](行为规范007.lean#L651) · [第 20 条 · 条件义务](条文补录403.lean#L15) · [第 21 条 · 义务](行为规范007.lean#L655) · [第 22 条 · 义务](行为规范007.lean#L659) · [第 23 条 · 义务](行为规范007.lean#L663) · [第 24 条 · 依指定依据办理](条文补录1202.lean#L221) · [第 26 条 · 分项义务](条文补录302.lean#L1255) · [第 27 条 · 明示途径核对](条文补录2701.lean#L870) · [第 28 条 · 县级以上职责](条文补录702.lean#L898) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 30 条 · 施行日](条文补录004.lean#L254) |
| [浙江省红十字会条例](原文/浙江省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L1277) · [第 4 条 · 义务](行为规范001.lean#L1077) · [第 6 条 · 推动职责核对](条文补录2801.lean#L1027) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L1169) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1040) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L1156) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L1182) · [第 17 条 · 组织开展职责核对](条文补录2801.lean#L1053) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 19 条 · 各级职责](条文补录702.lean#L911) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1208) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 23 条 · 普遍禁止](条文补录702.lean#L924) · [第 24 条 · 义务](行为规范001.lean#L1081) · [第 25 条 · 县级以上职责](条文补录702.lean#L937) · [第 26 条 · 一致关系核对](条文补录2701.lean#L883) · [第 27 条 · 义务](行为规范001.lean#L1085) · [第 28 条 · 义务](行为规范001.lean#L1089) · [第 29 条 · 义务](行为规范001.lean#L1093) · [第 30 条 · 义务](行为规范001.lean#L1097) · [第 31 条 · 义务](行为规范001.lean#L1101) · [第 33 条 · 义务](行为规范001.lean#L1105) · [第 34 条 · 县级以上职责](条文补录702.lean#L950) · [第 35 条 · 义务](行为规范001.lean#L1109) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 39 条 · 两项禁止](条文补录602.lean#L1613) · [第 41 条 · 周期办理](条文补录1202.lean#L234) · [第 42 条 · 并列行为核对](条文补录2301.lean#L908) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L1221) · [第 45 条 · 周期办理](条文补录1202.lean#L247) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1573) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L445) |
| [浙江省红色资源保护传承条例](原文/浙江省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63) | 53 | [第 2 条 · 已有规定转致核对](条文补录3301.lean#L320) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 9 条 · 义务](行为规范007.lean#L670) · [第 14 条 · 义务](行为规范007.lean#L674) · [第 15 条 · 义务](行为规范007.lean#L678) · [第 16 条 · 普遍禁止](条文补录702.lean#L963) · [第 17 条 · 义务](行为规范007.lean#L682) · [第 18 条 · 阶段义务](条文补录501.lean#L1328) · [第 19 条 · 义务](行为规范007.lean#L686) · [第 20 条 · 条件义务](条文补录403.lean#L28) · [第 22 条 · 清单职责适用](条文补录2001.lean#L363) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L1352) · [第 25 条 · 分句条件义务](条文补录602.lean#L1626) · [第 28 条 · 加强工作](条文补录1701.lean#L727) · [第 29 条 · 义务](行为规范007.lean#L690) · [第 30 条 · 义务](行为规范007.lean#L694) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 37 条 · 义务](行为规范007.lean#L698) · [第 38 条 · 各级职责](条文补录702.lean#L976) · [第 39 条 · 义务](行为规范007.lean#L702) · [第 40 条 · 义务](行为规范007.lean#L706) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 43 条 · 义务](行为规范007.lean#L710) · [第 44 条 · 义务](行为规范007.lean#L714) · [第 45 条 · 义务](行为规范007.lean#L718) · [第 46 条 · 义务](行为规范007.lean#L722) · [第 47 条 · 及时办理](条文补录1202.lean#L260) · [第 48 条 · 加强工作](条文补录1701.lean#L740) · [第 49 条 · 可选申请及提议](条文补录3101.lean#L978) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1586) · [第 52 条 · 罚款区间](数值规则.lean#L1908) · [第 53 条 · 施行日](条文补录004.lean#L267) |
| [浙江省统计工作监督管理条例](原文/浙江省统计工作监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1) | 17 | [第 4 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 9 条 · 义务](行为规范002.lean#L20) · [第 10 条 · 义务](行为规范002.lean#L24) · [第 11 条 · 义务](行为规范002.lean#L28) · [第 12 条 · 阶段义务](条文补录501.lean#L1341) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L1182) · [第 14 条 · 法律行政法规转致](条文补录1001.lean#L1599) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1639) |
| [浙江省综合行政执法条例](原文/浙江省综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127) | 38 | [第 2 条 · 地域和事项](条文补录302.lean#L1293) · [第 5 条 · 义务](行为规范002.lean#L35) · [第 7 条 · 义务](行为规范002.lean#L39) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 9 条 · 编制文件](条文补录1601.lean#L1234) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 12 条 · 清单职责适用](条文补录2001.lean#L377) · [第 13 条 · 列举情形之一](条文补录302.lean#L1310) · [第 14 条 · 制定文件](条文补录1601.lean#L1247) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 17 条 · 及时办理](条文补录1202.lean#L273) · [第 19 条 · 义务](行为规范002.lean#L43) · [第 20 条 · 义务](行为规范002.lean#L47) · [第 22 条 · 义务](行为规范002.lean#L51) · [第 23 条 · 义务](行为规范002.lean#L55) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L1195) · [第 25 条 · 义务](行为规范002.lean#L59) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L987) · [第 29 条 · 依规办理核对](条文补录3801.lean#L474) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 31 条 · 义务](行为规范002.lean#L63) · [第 32 条 · 义务](行为规范002.lean#L67) · [第 33 条 · 普遍禁止](条文补录702.lean#L989) · [第 34 条 · 义务](行为规范002.lean#L71) · [第 35 条 · 义务](行为规范002.lean#L75) · [第 37 条 · 义务](行为规范002.lean#L79) |
| [浙江省绿色低碳转型促进条例](原文/浙江省绿色低碳转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L1330) · [第 4 条 · 义务](行为规范002.lean#L86) · [第 5 条 · 义务](行为规范002.lean#L90) · [第 6 条 · 加强工作](条文补录1701.lean#L753) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L268) · [第 10 条 · 义务](行为规范002.lean#L94) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L728) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 13 条 · 义务](行为规范002.lean#L98) · [第 15 条 · 义务](行为规范002.lean#L102) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L922) · [第 19 条 · 义务](行为规范002.lean#L106) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1000) · [第 21 条 · 义务](行为规范002.lean#L110) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 26 条 · 县级以上职责](条文补录702.lean#L1002) · [第 27 条 · 义务](行为规范002.lean#L114) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L1013) · [第 29 条 · 并列六项任务](条文补录1101.lean#L1274) · [第 30 条 · 义务](行为规范002.lean#L118) · [第 31 条 · 县级以上职责](条文补录702.lean#L1015) · [第 32 条 · 义务](行为规范002.lean#L122) · [第 34 条 · 义务](行为规范002.lean#L126) · [第 35 条 · 义务](行为规范002.lean#L130) · [第 36 条 · 依指定依据办理](条文补录1202.lean#L286) · [第 37 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 38 条 · 义务](行为规范002.lean#L134) · [第 39 条 · 加强工作](条文补录1701.lean#L766) · [第 40 条 · 义务](行为规范002.lean#L138) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1804) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 43 条 · 会同办理义务核对](条文补录4401.lean#L156) · [第 44 条 · 义务](行为规范002.lean#L142) · [第 45 条 · 义务](行为规范002.lean#L146) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 49 条 · 义务](行为规范002.lean#L150) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L1026) |
| [浙江省绿色建筑条例](原文/浙江省绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L1346) · [第 3 条 · 义务](行为规范007.lean#L729) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范007.lean#L733) · [第 8 条 · 会同办理](条文补录1202.lean#L299) · [第 9 条 · 登记备案要求](条文补录2401.lean#L375) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L935) · [第 12 条 · 明确事项核对](条文补录3001.lean#L376) · [第 13 条 · 期限余量](数值规则.lean#L1921) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1652) · [第 15 条 · 义务](行为规范007.lean#L737) · [第 16 条 · 条件禁止](条文补录403.lean#L41) · [第 17 条 · 条件义务](条文补录403.lean#L54) · [第 20 条 · 分项义务](条文补录302.lean#L1364) · [第 22 条 · 义务](行为规范007.lean#L741) · [第 23 条 · 义务](行为规范007.lean#L745) · [第 24 条 · 义务](行为规范007.lean#L749) · [第 25 条 · 县级以上职责](条文补录702.lean#L1028) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 29 条 · 依规办理核对](条文补录3801.lean#L488) · [第 30 条 · 推进职责核对](条文补录2801.lean#L1079) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L312) · [第 33 条 · 义务](行为规范007.lean#L753) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L1846) · [第 37 条 · 县级以上职责](条文补录702.lean#L1041) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1860) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 41 条 · 标准规范核对](条文补录1401.lean#L1209) · [第 42 条 · 县级以上职责](条文补录702.lean#L1054) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1612) · [第 44 条 · 罚款区间](条文补录004.lean#L280) · [第 45 条 · 任一情形](条文补录004.lean#L293) · [第 46 条 · 罚款区间](条文补录004.lean#L309) · [第 47 条 · 罚款区间](条文补录004.lean#L322) · [第 48 条 · 罚款区间](条文补录004.lean#L335) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L348) |
| [浙江省职工基本养老保险条例](原文/浙江省职工基本养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60) | 60 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L334) · [第 3 条 · 适应关系核对](条文补录2701.lean#L948) · [第 5 条 · 义务](行为规范007.lean#L760) · [第 6 条 · 直接负责事项](条文补录801.lean#L1181) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1888) · [第 9 条 · 决定审批主体](条文补录2201.lean#L1078) · [第 10 条 · 比例上限](条文补录102.lean#L338) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L1208) · [第 12 条 · 日数余量](条文补录004.lean#L349) · [第 13 条 · 义务](行为规范007.lean#L764) · [第 17 条 · 期限余量](数值规则.lean#L1936) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1091) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 21 条 · 按时办理](条文补录1202.lean#L325) · [第 28 条 · 制定文件](条文补录1601.lean#L1273) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L1020) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L155) · [第 39 条 · 分项义务](条文补录302.lean#L1384) · [第 40 条 · 分项义务](条文补录302.lean#L1406) · [第 41 条 · 分项义务](条文补录302.lean#L1428) · [第 42 条 · 义务](行为规范007.lean#L768) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 45 条 · 禁止](行为规范007.lean#L772) · [第 46 条 · 义务与禁止](条文补录602.lean#L1665) · [第 47 条 · 行使条件与完整事项](条文补录2101.lean#L1221) · [第 48 条 · 义务](行为规范007.lean#L776) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 50 条 · 罚款区间](条文补录004.lean#L363) · [第 52 条 · 罚款区间](条文补录004.lean#L377) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 55 条 · 日数余量](条文补录004.lean#L391) · [第 56 条 · 条件许可行为](条文补录902.lean#L311) · [第 57 条 · 许可条件与依据](条文补录2101.lean#L1234) |
| [浙江省航道管理条例](原文/浙江省航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L1448) · [第 3 条 · 县级以上职责](条文补录702.lean#L1067) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 7 条 · 明确事项核对](条文补录3001.lean#L389) · [第 8 条 · 公告发布主体](条文补录2201.lean#L1104) · [第 9 条 · 普遍禁止](条文补录702.lean#L1080) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L974) · [第 12 条 · 义务](行为规范007.lean#L783) · [第 15 条 · 条件义务](条文补录403.lean#L67) · [第 16 条 · 分句条件义务](条文补录602.lean#L1678) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L1247) · [第 18 条 · 条件义务](条文补录403.lean#L80) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 21 条 · 义务](行为规范007.lean#L787) · [第 22 条 · 及时办理](条文补录1202.lean#L338) · [第 23 条 · 阶段义务](条文补录501.lean#L1354) · [第 24 条 · 禁止行为](条文补录004.lean#L404) · [第 25 条 · 义务](行为规范007.lean#L791) · [第 26 条 · 条件义务](条文补录403.lean#L93) · [第 27 条 · 条件义务](条文补录403.lean#L106) · [第 29 条 · 条件禁令分支核对](条文补录3701.lean#L1034) · [第 30 条 · 数量上限](条文补录102.lean#L353) · [第 31 条 · 分句条件义务](条文补录602.lean#L1691) · [第 32 条 · 条件义务](条文补录403.lean#L119) · [第 33 条 · 及时办理](条文补录1202.lean#L351) · [第 34 条 · 条件义务](条文补录403.lean#L132) · [第 35 条 · 提前量](条文补录102.lean#L365) · [第 36 条 · 分句条件义务](条文补录602.lean#L1704) · [第 37 条 · 公示公开要求](条文补录2401.lean#L388) · [第 38 条 · 及时办理](条文补录1202.lean#L364) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L1260) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1651) · [第 41 条 · 罚款区间](条文补录004.lean#L423) · [第 42 条 · 罚款区间](条文补录004.lean#L437) · [第 43 条 · 罚款区间](条文补录004.lean#L451) · [第 45 条 · 罚款区间](数值规则.lean#L1951) · [第 46 条 · 任一情形](条文补录004.lean#L464) |
| [浙江省艾滋病防治条例](原文/浙江省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d) | 60 | [第 2 条 · 地域和事项](条文补录302.lean#L1465) · [第 4 条 · 义务](行为规范007.lean#L798) · [第 5 条 · 义务](行为规范007.lean#L802) · [第 6 条 · 协助职责核对](条文补录2801.lean#L1092) · [第 8 条 · 义务](行为规范007.lean#L806) · [第 9 条 · 义务](行为规范007.lean#L810) · [第 10 条 · 义务](行为规范007.lean#L814) · [第 11 条 · 义务](行为规范007.lean#L818) · [第 13 条 · 义务](行为规范007.lean#L822) · [第 14 条 · 乡镇和街道职责](条文补录702.lean#L1093) · [第 15 条 · 义务](行为规范007.lean#L826) · [第 16 条 · 义务](行为规范007.lean#L830) · [第 17 条 · 义务](行为规范007.lean#L834) · [第 19 条 · 县级以上职责](条文补录702.lean#L1106) · [第 20 条 · 分句条件义务](条文补录602.lean#L1717) · [第 26 条 · 义务](行为规范007.lean#L838) · [第 29 条 · 义务](行为规范007.lean#L842) · [第 33 条 · 义务](行为规范007.lean#L846) · [第 36 条 · 义务](行为规范007.lean#L850) · [第 44 条 · 义务](行为规范007.lean#L854) · [第 46 条 · 可选办理方式](条文补录3101.lean#L992) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1664) · [第 51 条 · 罚款区间](数值规则.lean#L1964) · [第 53 条 · 罚款区间](条文补录004.lean#L481) · [第 54 条 · 罚款区间](条文补录004.lean#L495) |
| [浙江省蚕种管理条例](原文/浙江省蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0) | 35 | [第 3 条 · 义务](行为规范007.lean#L861) · [第 4 条 · 县级以上职责](条文补录702.lean#L1119) · [第 5 条 · 主体许可行为](条文补录902.lean#L324) · [第 6 条 · 义务](行为规范007.lean#L865) · [第 7 条 · 县级以上职责](条文补录702.lean#L1132) · [第 8 条 · 义务](行为规范007.lean#L869) · [第 10 条 · 条件禁止](条文补录403.lean#L145) · [第 12 条 · 全部条件](条文补录004.lean#L508) · [第 13 条 · 全部条件](条文补录004.lean#L527) · [第 14 条 · 期限余量](数值规则.lean#L1977) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 19 条 · 并列义务](条文补录403.lean#L158) · [第 21 条 · 义务](行为规范007.lean#L873) · [第 23 条 · 义务](行为规范007.lean#L877) · [第 24 条 · 列举情形之一](条文补录302.lean#L1481) · [第 25 条 · 并列行为核对](条文补录2301.lean#L922) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1677) · [第 27 条 · 罚款区间](条文补录004.lean#L543) · [第 28 条 · 罚款区间](条文补录004.lean#L558) · [第 29 条 · 罚款区间](条文补录004.lean#L577) · [第 31 条 · 罚款区间](条文补录004.lean#L590) · [第 32 条 · 任一情形](条文补录004.lean#L603) · [第 33 条 · 任一情形](条文补录004.lean#L618) |
| [浙江省街道人大工作条例](原文/浙江省街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69) | 22 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L502) · [第 4 条 · 义务](行为规范007.lean#L884) · [第 5 条 · 并列行为核对](条文补录2301.lean#L936) · [第 6 条 · 义务](行为规范007.lean#L888) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 9 条 · 分项义务](条文补录302.lean#L1501) · [第 11 条 · 义务](行为规范007.lean#L892) · [第 12 条 · 阶段义务](条文补录501.lean#L1367) · [第 13 条 · 义务](行为规范007.lean#L896) · [第 14 条 · 并列行为核对](条文补录2301.lean#L950) · [第 15 条 · 阶段义务](条文补录501.lean#L1380) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L1006) · [第 22 条 · 施行日](条文补录004.lean#L636) |
| [浙江省见义勇为人员奖励和保障条例](原文/浙江省见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1) | 23 | [第 2 条 · 地域和事项](条文补录302.lean#L1526) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L1039) · [第 5 条 · 义务](行为规范007.lean#L903) · [第 7 条 · 主体许可行为](条文补录902.lean#L337) · [第 8 条 · 分句条件义务](条文补录602.lean#L1730) · [第 9 条 · 任一情形](条文补录004.lean#L649) · [第 11 条 · 决定审批主体](条文补录2201.lean#L1117) · [第 14 条 · 主体许可行为](条文补录902.lean#L350) · [第 15 条 · 义务与禁止](条文补录602.lean#L1743) · [第 16 条 · 条件许可行为](条文补录902.lean#L363) · [第 17 条 · 条件义务](条文补录403.lean#L171) · [第 21 条 · 任一情形](条文补录004.lean#L667) |
| [浙江省计量监督管理条例](原文/浙江省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L1543) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1222) · [第 4 条 · 层级职责核对](条文补录4701.lean#L118) · [第 5 条 · 义务](行为规范007.lean#L910) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1902) · [第 9 条 · 全部条件](条文补录004.lean#L684) · [第 10 条 · 条件义务](条文补录403.lean#L184) · [第 13 条 · 禁止行为](条文补录004.lean#L702) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1756) · [第 15 条 · 工作日数余量](条文补录004.lean#L722) · [第 16 条 · 义务](行为规范007.lean#L914) · [第 19 条 · 期限余量](数值规则.lean#L1990) · [第 20 条 · 日数余量](条文补录004.lean#L741) · [第 22 条 · 工作日数余量](条文补录004.lean#L755) · [第 23 条 · 日数余量](条文补录004.lean#L770) · [第 25 条 · 禁止行为](条文补录004.lean#L784) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 27 条 · 分句条件义务](条文补录602.lean#L1769) · [第 28 条 · 分句条件义务](条文补录602.lean#L1782) · [第 29 条 · 标准规范核对](条文补录1401.lean#L1235) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 33 条 · 义务](行为规范007.lean#L918) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 36 条 · 普遍禁止](条文补录702.lean#L1145) · [第 37 条 · 义务](行为规范007.lean#L922) · [第 38 条 · 工作日数余量](条文补录004.lean#L801) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1690) · [第 40 条 · 罚款区间](条文补录004.lean#L815) · [第 41 条 · 罚款区间](条文补录004.lean#L832) · [第 42 条 · 罚款区间](条文补录004.lean#L845) · [第 43 条 · 罚款区间](条文补录004.lean#L860) · [第 44 条 · 罚款区间](条文补录004.lean#L873) · [第 45 条 · 罚款区间](条文补录004.lean#L891) · [第 46 条 · 罚款区间](条文补录004.lean#L904) · [第 47 条 · 任一情形](条文补录004.lean#L917) |
| [浙江省违法建筑处置规定](原文/浙江省违法建筑处置规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d) | 31 | [第 4 条 · 原则适用核对](条文补录3801.lean#L516) · [第 6 条 · 直接负责事项](条文补录801.lean#L1196) · [第 7 条 · 义务](行为规范007.lean#L929) · [第 8 条 · 主体权利行使](条文补录902.lean#L376) · [第 9 条 · 分句条件义务](条文补录602.lean#L1795) · [第 10 条 · 责令改正主体](条文补录2201.lean#L1130) · [第 11 条 · 任一情形](条文补录004.lean#L936) · [第 12 条 · 并列义务](条文补录403.lean#L197) · [第 14 条 · 分句条件义务](条文补录602.lean#L1808) · [第 15 条 · 分句条件义务](条文补录602.lean#L1821) · [第 16 条 · 条件许可行为](条文补录902.lean#L389) · [第 19 条 · 分句条件义务](条文补录603.lean#L14) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L1048) · [第 21 条 · 义务](行为规范007.lean#L933) · [第 22 条 · 义务](行为规范007.lean#L937) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 24 条 · 分句条件义务](条文补录603.lean#L27) · [第 25 条 · 任一情形](条文补录004.lean#L955) · [第 27 条 · 罚款区间](数值规则.lean#L2005) · [第 28 条 · 罚款区间](条文补录004.lean#L971) |
| [浙江省道路运输条例](原文/浙江省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2) | 84 | [第 2 条 · 地域和事项](条文补录302.lean#L1560) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1248) · [第 4 条 · 义务](行为规范007.lean#L944) · [第 5 条 · 县级以上职责](条文补录702.lean#L1158) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 7 条 · 义务](行为规范007.lean#L948) · [第 8 条 · 提前量](条文补录102.lean#L379) · [第 10 条 · 阶段义务](条文补录501.lean#L1393) · [第 12 条 · 条件下的义务与禁止](条文补录603.lean#L40) · [第 13 条 · 义务](行为规范007.lean#L952) · [第 14 条 · 全部条件](条文补录004.lean#L985) · [第 15 条 · 分项义务](条文补录302.lean#L1578) · [第 17 条 · 义务](行为规范007.lean#L956) · [第 18 条 · 条件下的两项义务](条文补录603.lean#L53) · [第 19 条 · 数量上限](条文补录102.lean#L392) · [第 20 条 · 条件义务](条文补录403.lean#L210) · [第 21 条 · 分项义务](条文补录302.lean#L1597) · [第 24 条 · 分项义务](条文补录302.lean#L1618) · [第 25 条 · 普遍禁止](条文补录702.lean#L1171) · [第 26 条 · 义务](行为规范007.lean#L960) · [第 27 条 · 阶段义务](条文补录501.lean#L1406) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 29 条 · 公示公开要求](条文补录2401.lean#L401) · [第 30 条 · 义务](行为规范007.lean#L964) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1916) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 34 条 · 条件义务](条文补录403.lean#L223) · [第 35 条 · 普遍禁止](条文补录702.lean#L1184) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 37 条 · 义务](行为规范007.lean#L968) · [第 39 条 · 义务](行为规范007.lean#L972) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 41 条 · 义务](行为规范007.lean#L976) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1944) · [第 45 条 · 义务](行为规范007.lean#L980) · [第 46 条 · 义务](行为规范007.lean#L984) · [第 47 条 · 条件下的两项义务](条文补录603.lean#L66) · [第 49 条 · 分项义务](条文补录302.lean#L1641) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L1052) · [第 52 条 · 义务](行为规范007.lean#L988) · [第 53 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 55 条 · 期限余量](数值规则.lean#L2018) · [第 56 条 · 义务](行为规范007.lean#L992) · [第 57 条 · 日数余量](条文补录004.lean#L1005) · [第 58 条 · 义务](行为规范007.lean#L996) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1703) · [第 60 条 · 义务](行为规范007.lean#L1000) · [第 64 条 · 分句条件义务](条文补录603.lean#L79) · [第 65 条 · 日数余量](条文补录004.lean#L1018) · [第 66 条 · 义务](行为规范007.lean#L1004) · [第 67 条 · 义务](行为规范007.lean#L1008) · [第 68 条 · 义务](行为规范007.lean#L1012) · [第 69 条 · 义务](行为规范007.lean#L1016) · [第 70 条 · 义务](行为规范007.lean#L1020) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 72 条 · 罚款区间](条文补录004.lean#L1031) · [第 73 条 · 罚款区间](条文补录004.lean#L1045) · [第 74 条 · 罚款区间](条文补录004.lean#L1059) · [第 75 条 · 罚款区间](条文补录004.lean#L1072) · [第 76 条 · 罚款区间](条文补录004.lean#L1091) · [第 77 条 · 罚款区间](条文补录004.lean#L1109) · [第 78 条 · 罚款区间](条文补录004.lean#L1123) · [第 79 条 · 罚款区间](条文补录004.lean#L1136) · [第 81 条 · 任一情形](条文补录004.lean#L1154) · [第 83 条 · 条件履责分支核对](条文补录3701.lean#L1062) |
| [浙江省鉴湖水域保护条例](原文/浙江省鉴湖水域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9) | 19 | [第 4 条 · 并列义务](条文补录403.lean#L236) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L987) · [第 8 条 · 并列行为核对](条文补录2301.lean#L964) · [第 9 条 · 立即办理](条文补录1202.lean#L377) · [第 10 条 · 分句条件义务](条文补录603.lean#L92) · [第 11 条 · 立即办理](条文补录1202.lean#L390) · [第 12 条 · 义务](行为规范002.lean#L157) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 16 条 · 奖励适用对象核对](条文补录4801.lean#L87) · [第 17 条 · 罚款上限](条文补录102.lean#L405) |
| [浙江省钱塘江管理条例](原文/浙江省钱塘江管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9) | 23 | [第 5 条 · 义务](行为规范002.lean#L164) · [第 6 条 · 县级以上职责](条文补录702.lean#L1197) · [第 7 条 · 清单职责适用](条文补录2001.lean#L391) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1274) · [第 10 条 · 加强工作](条文补录1701.lean#L779) · [第 12 条 · 义务](行为规范002.lean#L168) · [第 13 条 · 分句条件义务](条文补录603.lean#L105) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 15 条 · 条件义务](条文补录403.lean#L249) · [第 16 条 · 县级以上职责](条文补录702.lean#L1210) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1143) · [第 19 条 · 法律法规转致](条文补录1001.lean#L1729) · [第 20 条 · 罚款上限](条文补录102.lean#L418) |
| [浙江省铁路安全管理条例](原文/浙江省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693) | 45 | [第 2 条 · 地域和事项](条文补录302.lean#L1660) · [第 5 条 · 义务](行为规范007.lean#L1027) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 7 条 · 直接负责事项](条文补录801.lean#L1211) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L1299) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L1131) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L767) · [第 12 条 · 分句条件义务](条文补录603.lean#L118) · [第 13 条 · 义务](行为规范007.lean#L1031) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L1000) · [第 15 条 · 办理程度核对](条文补录2501.lean#L780) · [第 16 条 · 条件许可行为](条文补录902.lean#L402) · [第 17 条 · 义务](行为规范007.lean#L1035) · [第 18 条 · 编制文件](条文补录1601.lean#L1312) · [第 19 条 · 征求职责核对](条文补录2801.lean#L1144) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L793) · [第 21 条 · 规定要求核对](条文补录1401.lean#L1287) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L1090) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 25 条 · 并列行为核对](条文补录2301.lean#L978) · [第 26 条 · 分句条件义务](条文补录603.lean#L131) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 28 条 · 条件义务](条文补录403.lean#L262) · [第 29 条 · 阶段义务](条文补录501.lean#L1419) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L1065) · [第 32 条 · 义务](行为规范007.lean#L1039) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L1078) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1300) · [第 35 条 · 加强工作](条文补录1701.lean#L792) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L1325) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 38 条 · 义务](行为规范007.lean#L1043) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1742) · [第 40 条 · 罚款上限](条文补录102.lean#L429) · [第 41 条 · 罚款区间](条文补录004.lean#L1172) · [第 42 条 · 罚款区间](数值规则.lean#L2040) · [第 43 条 · 罚款上限](条文补录102.lean#L440) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L362) · [第 45 条 · 施行日](条文补录004.lean#L1185) |
| [浙江省防汛防台抗旱条例](原文/浙江省防汛防台抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d) | 52 | [第 2 条 · 地域和事项](条文补录302.lean#L1677) · [第 4 条 · 义务](行为规范008.lean#L12) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L1091) · [第 8 条 · 分项义务](条文补录302.lean#L1693) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 11 条 · 义务](行为规范008.lean#L20) · [第 12 条 · 义务](行为规范008.lean#L24) · [第 13 条 · 义务](行为规范008.lean#L28) · [第 14 条 · 义务](行为规范008.lean#L32) · [第 15 条 · 义务](行为规范008.lean#L36) · [第 16 条 · 义务](行为规范008.lean#L40) · [第 17 条 · 周期办理](条文补录1202.lean#L403) · [第 18 条 · 义务](行为规范008.lean#L44) · [第 19 条 · 义务](行为规范008.lean#L48) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1104) · [第 21 条 · 义务](行为规范008.lean#L52) · [第 22 条 · 义务](行为规范008.lean#L56) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L1104) · [第 24 条 · 义务](行为规范008.lean#L60) · [第 25 条 · 义务](行为规范008.lean#L64) · [第 26 条 · 义务](行为规范008.lean#L68) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 28 条 · 义务](行为规范008.lean#L72) · [第 29 条 · 义务](行为规范008.lean#L76) · [第 30 条 · 条件义务](条文补录403.lean#L275) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L1273) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L1013) · [第 33 条 · 任一情形](条文补录004.lean#L1198) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1020) · [第 35 条 · 义务](行为规范008.lean#L80) · [第 36 条 · 分句条件禁止](条文补录603.lean#L144) · [第 38 条 · 阶段义务](条文补录501.lean#L1432) · [第 39 条 · 义务](行为规范008.lean#L84) · [第 40 条 · 义务](行为规范008.lean#L88) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L1286) · [第 43 条 · 及时办理](条文补录1202.lean#L416) · [第 44 条 · 义务](行为规范008.lean#L92) · [第 45 条 · 义务](行为规范008.lean#L96) · [第 47 条 · 条件下的两项义务](条文补录603.lean#L157) · [第 48 条 · 任一情形](条文补录004.lean#L1217) · [第 49 条 · 义务](行为规范008.lean#L100) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1755) · [第 51 条 · 任一情形](条文补录004.lean#L1235) · [第 52 条 · 施行日](条文补录004.lean#L1256) |
| [浙江省防震减灾条例](原文/浙江省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8) | 38 | [第 2 条 · 地域和事项](条文补录302.lean#L1717) · [第 3 条 · 义务](行为规范008.lean#L107) · [第 4 条 · 直接负责事项](条文补录801.lean#L1226) · [第 5 条 · 义务](行为规范008.lean#L111) · [第 6 条 · 义务](行为规范008.lean#L115) · [第 7 条 · 义务](行为规范008.lean#L119) · [第 9 条 · 标准规范核对](条文补录1401.lean#L1313) · [第 10 条 · 义务](行为规范008.lean#L123) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L170) · [第 14 条 · 义务](行为规范008.lean#L127) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L1026) · [第 19 条 · 条件下的两项禁止](条文补录603.lean#L183) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L1039) · [第 21 条 · 义务](行为规范008.lean#L131) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L819) · [第 23 条 · 义务](行为规范008.lean#L135) · [第 24 条 · 义务](行为规范008.lean#L139) · [第 25 条 · 县级以上职责](条文补录702.lean#L1223) · [第 26 条 · 义务](行为规范008.lean#L143) · [第 27 条 · 县级以上职责](条文补录702.lean#L1236) · [第 28 条 · 义务](行为规范008.lean#L147) · [第 29 条 · 禁止](行为规范008.lean#L151) · [第 32 条 · 阶段义务](条文补录501.lean#L1445) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L1117) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L1768) · [第 35 条 · 罚款区间](条文补录004.lean#L1269) · [第 36 条 · 罚款区间](数值规则.lean#L2053) · [第 37 条 · 任一情形](条文补录004.lean#L1282) |
| [浙江省院前医疗急救条例](原文/浙江省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd) | 47 | [第 2 条 · 地域和事项](条文补录302.lean#L1733) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1326) · [第 4 条 · 义务](行为规范008.lean#L158) · [第 5 条 · 直接负责事项](条文补录801.lean#L1241) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 9 条 · 义务](行为规范008.lean#L162) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L1338) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L1351) · [第 14 条 · 义务](行为规范008.lean#L166) · [第 15 条 · 分项义务](条文补录302.lean#L1751) · [第 16 条 · 标准规范核对](条文补录1401.lean#L1339) · [第 17 条 · 义务](行为规范008.lean#L170) · [第 18 条 · 会同办理](条文补录1202.lean#L429) · [第 19 条 · 义务](行为规范008.lean#L174) · [第 21 条 · 义务](行为规范008.lean#L178) · [第 23 条 · 义务](行为规范008.lean#L182) · [第 25 条 · 义务](行为规范008.lean#L186) · [第 26 条 · 义务](行为规范008.lean#L190) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 29 条 · 乡镇和街道职责](条文补录702.lean#L1249) · [第 30 条 · 义务](行为规范008.lean#L194) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L1130) · [第 33 条 · 条件义务](条文补录403.lean#L288) · [第 35 条 · 支持事项](条文补录1502.lean#L12) · [第 36 条 · 义务](行为规范008.lean#L198) · [第 37 条 · 义务](行为规范008.lean#L202) · [第 38 条 · 分句条件义务](条文补录603.lean#L196) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L1299) · [第 42 条 · 义务](行为规范008.lean#L206) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1781) · [第 44 条 · 罚款区间](条文补录004.lean#L1299) · [第 45 条 · 罚款区间](数值规则.lean#L2066) · [第 47 条 · 施行日](条文补录004.lean#L1312) |
| [浙江省集体合同条例](原文/浙江省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948) | 47 | [第 2 条 · 地域和事项](条文补录302.lean#L1775) · [第 4 条 · 义务](行为规范008.lean#L213) · [第 6 条 · 义务](行为规范008.lean#L217) · [第 7 条 · 工作日数余量](条文补录004.lean#L1325) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 10 条 · 数量下限](条文补录102.lean#L451) · [第 11 条 · 主体权利行使](条文补录902.lean#L415) · [第 14 条 · 义务](行为规范008.lean#L221) · [第 15 条 · 分项义务](条文补录302.lean#L1791) · [第 16 条 · 并列行为核对](条文补录2301.lean#L992) · [第 17 条 · 条件义务](条文补录403.lean#L301) · [第 20 条 · 列举情形之一](条文补录302.lean#L1812) · [第 22 条 · 清单义务适用](条文补录2001.lean#L405) · [第 23 条 · 义务](行为规范008.lean#L225) · [第 24 条 · 工作日数余量](条文补录004.lean#L1338) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L1034) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L1118) · [第 32 条 · 列举情形之一](条文补录302.lean#L1831) · [第 33 条 · 工作日数余量](条文补录004.lean#L1353) · [第 34 条 · 日数余量](条文补录004.lean#L1366) · [第 35 条 · 期限余量](数值规则.lean#L2079) · [第 36 条 · 文书及材料核对](条文补录3001.lean#L402) · [第 37 条 · 义务](行为规范008.lean#L229) · [第 38 条 · 阶段义务](条文补录501.lean#L1458) · [第 39 条 · 日数余量](条文补录004.lean#L1379) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L1048) · [第 41 条 · 并列义务](条文补录403.lean#L314) · [第 42 条 · 任一情形](条文补录004.lean#L1393) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L376) |
| [浙江省非物质文化遗产保护条例](原文/浙江省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L1852) · [第 4 条 · 义务](行为规范008.lean#L236) · [第 5 条 · 依指定依据办理](条文补录1202.lean#L442) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 7 条 · 义务](行为规范008.lean#L240) · [第 9 条 · 义务](行为规范008.lean#L244) · [第 10 条 · 义务](行为规范008.lean#L248) · [第 11 条 · 听取职责核对](条文补录2801.lean#L1170) · [第 12 条 · 义务](行为规范008.lean#L252) · [第 13 条 · 制定文件](条文补录1601.lean#L1377) · [第 14 条 · 主体许可行为](条文补录902.lean#L428) · [第 16 条 · 并列义务](条文补录403.lean#L327) · [第 17 条 · 并列公开核对](条文补录2301.lean#L1006) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 21 条 · 分项义务](条文补录302.lean#L1876) · [第 22 条 · 可选办理方式](条文补录3101.lean#L1062) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 25 条 · 清单许可适用](条文补录2001.lean#L419) · [第 26 条 · 及时办理](条文补录1202.lean#L455) · [第 28 条 · 制定编制主体](条文补录2201.lean#L1169) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L468) · [第 34 条 · 义务](行为规范008.lean#L256) · [第 35 条 · 鼓励与支持事项](条文补录1502.lean#L26) · [第 36 条 · 鼓励与支持事项](条文补录1502.lean#L40) · [第 37 条 · 明示途径核对](条文补录2701.lean#L1052) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1794) · [第 42 条 · 责令事项核对](条文补录2601.lean#L264) · [第 43 条 · 罚款区间](条文补录004.lean#L1412) · [第 44 条 · 罚款区间](条文补录004.lean#L1425) · [第 45 条 · 罚款区间](数值规则.lean#L2092) · [第 46 条 · 任一情形](条文补录004.lean#L1438) |
| [浙江省预算审查监督条例](原文/浙江省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821) | 44 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 4 条 · 并列三项任务](条文补录1101.lean#L1339) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L1312) · [第 6 条 · 主体许可行为](条文补录902.lean#L441) · [第 8 条 · 义务](行为规范002.lean#L175) · [第 9 条 · 分句条件义务](条文补录603.lean#L209) · [第 10 条 · 条件义务](条文补录403.lean#L340) · [第 11 条 · 期间履责分支核对](条文补录3701.lean#L1132) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 阶段义务](条文补录501.lean#L1471) · [第 15 条 · 阶段义务](条文补录501.lean#L1484) · [第 16 条 · 报告报送要求](条文补录2401.lean#L414) · [第 17 条 · 阶段义务](条文补录501.lean#L1497) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L1076) · [第 19 条 · 条件许可行为](条文补录902.lean#L454) · [第 20 条 · 及时办理](条文补录1202.lean#L481) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L300) · [第 22 条 · 义务](行为规范002.lean#L179) · [第 24 条 · 组织职责核对](条文补录2801.lean#L1183) · [第 25 条 · 可选申请及提议](条文补录3101.lean#L1090) · [第 26 条 · 义务](行为规范002.lean#L183) · [第 27 条 · 义务](行为规范002.lean#L187) · [第 28 条 · 说明与告知内容核对](条文补录3001.lean#L415) · [第 29 条 · 义务](行为规范002.lean#L191) · [第 30 条 · 清单义务适用](条文补录2001.lean#L433) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 32 条 · 义务](行为规范002.lean#L195) · [第 34 条 · 层级履行核对](条文补录4701.lean#L148) · [第 36 条 · 条件许可行为](条文补录902.lean#L467) · [第 37 条 · 义务](行为规范002.lean#L199) · [第 38 条 · 义务](行为规范002.lean#L203) · [第 39 条 · 主体许可行为](条文补录902.lean#L480) · [第 40 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 41 条 · 义务](行为规范002.lean#L207) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1807) |
| [浙江省预防和制止家庭暴力条例](原文/浙江省预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519) | 26 | [第 2 条 · 地域和事项](条文补录302.lean#L1895) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 6 条 · 义务](行为规范002.lean#L214) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1262) · [第 9 条 · 义务](行为规范002.lean#L218) · [第 10 条 · 村居委员会职责](条文补录702.lean#L1275) · [第 12 条 · 及时办理](条文补录1202.lean#L494) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L832) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 17 条 · 及时办理](条文补录1202.lean#L507) · [第 20 条 · 阶段义务](条文补录501.lean#L1510) · [第 22 条 · 义务](行为规范002.lean#L222) · [第 23 条 · 鼓励与支持事项](条文补录1502.lean#L54) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1820) |
| [浙江省风景名胜区条例](原文/浙江省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c) | 60 | [第 2 条 · 地域和事项](条文补录302.lean#L1911) · [第 5 条 · 义务](行为规范008.lean#L263) · [第 6 条 · 直接负责事项](条文补录801.lean#L1256) · [第 7 条 · 义务](行为规范008.lean#L267) · [第 10 条 · 数量下限](条文补录102.lean#L466) · [第 11 条 · 及时办理](条文补录1202.lean#L520) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1365) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L1143) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1378) · [第 15 条 · 听取职责核对](条文补录2801.lean#L1196) · [第 16 条 · 明示途径核对](条文补录2701.lean#L1065) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1182) · [第 18 条 · 条件禁止](条文补录403.lean#L353) · [第 19 条 · 条件义务](条文补录403.lean#L366) · [第 20 条 · 组织职责核对](条文补录2801.lean#L1209) · [第 21 条 · 义务](行为规范008.lean#L271) · [第 22 条 · 规划方案核对](条文补录1401.lean#L1391) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 25 条 · 条件义务](条文补录403.lean#L379) · [第 28 条 · 阶段义务](条文补录501.lean#L1523) · [第 29 条 · 分句条件义务](条文补录603.lean#L222) · [第 32 条 · 义务](行为规范008.lean#L275) · [第 33 条 · 禁止行为](条文补录004.lean#L1456) · [第 34 条 · 条件禁止](条文补录403.lean#L392) · [第 35 条 · 两项禁止](条文补录603.lean#L235) · [第 36 条 · 条件下的两项义务](条文补录603.lean#L248) · [第 39 条 · 逐年办理](条文补录1202.lean#L533) · [第 40 条 · 义务](行为规范008.lean#L279) · [第 41 条 · 义务](行为规范008.lean#L283) · [第 42 条 · 县级以上职责](条文补录702.lean#L1288) · [第 43 条 · 义务](行为规范008.lean#L287) · [第 44 条 · 义务](行为规范008.lean#L291) · [第 45 条 · 义务](行为规范008.lean#L295) · [第 47 条 · 办理管理主体](条文补录2201.lean#L1195) · [第 50 条 · 主体许可行为](条文补录902.lean#L493) · [第 51 条 · 任一情形](条文补录004.lean#L1476) · [第 53 条 · 倍数罚款](条文补录102.lean#L479) · [第 54 条 · 罚款区间](条文补录004.lean#L1494) · [第 55 条 · 罚款区间](条文补录004.lean#L1508) · [第 56 条 · 罚款区间](条文补录004.lean#L1521) · [第 57 条 · 罚款区间](数值规则.lean#L2105) |
| [浙江省食品安全数字化追溯规定](原文/浙江省食品安全数字化追溯规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21) | 29 | [第 2 条 · 地域和事项](条文补录302.lean#L1927) · [第 3 条 · 义务](行为规范008.lean#L302) · [第 4 条 · 职责分工事项](条文补录801.lean#L1271) · [第 5 条 · 义务](行为规范008.lean#L306) · [第 6 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 8 条 · 县级以上职责](条文补录702.lean#L1301) · [第 9 条 · 义务](行为规范008.lean#L310) · [第 12 条 · 义务](行为规范008.lean#L314) · [第 17 条 · 鼓励事项](条文补录1502.lean#L68) · [第 18 条 · 数量下限](条文补录102.lean#L493) · [第 20 条 · 并列义务](条文补录403.lean#L405) · [第 22 条 · 县级以上职责](条文补录702.lean#L1314) · [第 23 条 · 并列义务](条文补录403.lean#L418) · [第 24 条 · 法律行政法规转致](条文补录1002.lean#L13) · [第 25 条 · 罚款区间](条文补录004.lean#L1534) · [第 26 条 · 罚款区间](数值规则.lean#L2118) · [第 29 条 · 施行日](条文补录004.lean#L1547) |
| [浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定](原文/浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690) | 28 | [第 2 条 · 地域和事项](条文补录303.lean#L14) · [第 4 条 · 协助职责核对](条文补录2801.lean#L1222) · [第 5 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 6 条 · 义务](行为规范008.lean#L321) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L168) · [第 9 条 · 登记备案要求](条文补录2401.lean#L427) · [第 10 条 · 分项义务](条文补录303.lean#L36) · [第 11 条 · 明示记载内容核对](条文补录3001.lean#L428) · [第 13 条 · 分项义务](条文补录303.lean#L60) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 15 条 · 分项义务](条文补录303.lean#L79) · [第 16 条 · 并列行为核对](条文补录2301.lean#L1048) · [第 17 条 · 义务](行为规范008.lean#L325) · [第 19 条 · 主体权利行使](条文补录902.lean#L506) · [第 20 条 · 任一情形](条文补录004.lean#L1560) · [第 21 条 · 罚款区间](条文补录004.lean#L1575) · [第 22 条 · 罚款区间](数值规则.lean#L2131) · [第 23 条 · 罚款区间](条文补录004.lean#L1596) |
| [浙江省饮用水水源保护条例](原文/浙江省饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb) | 42 | [第 2 条 · 地域和事项](条文补录303.lean#L104) · [第 3 条 · 义务](行为规范008.lean#L332) · [第 4 条 · 县级以上职责](条文补录702.lean#L1327) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L1340) · [第 6 条 · 义务](行为规范008.lean#L336) · [第 7 条 · 县级以上职责](条文补录702.lean#L1353) · [第 8 条 · 义务](行为规范008.lean#L340) · [第 9 条 · 义务](行为规范008.lean#L344) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [第 12 条 · 义务](行为规范008.lean#L348) · [第 13 条 · 县级以上职责](条文补录702.lean#L1366) · [第 16 条 · 义务](行为规范008.lean#L352) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L1156) · [第 18 条 · 标准规范核对](条文补录1401.lean#L1417) · [第 19 条 · 制定编制主体](条文补录2201.lean#L1208) · [第 20 条 · 义务](行为规范008.lean#L356) · [第 21 条 · 分项禁止](条文补录303.lean#L122) · [第 22 条 · 分项禁止](条文补录303.lean#L142) · [第 23 条 · 分项禁止](条文补录303.lean#L165) · [第 24 条 · 分项禁止](条文补录303.lean#L185) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L845) · [第 26 条 · 分句条件义务](条文补录603.lean#L261) · [第 27 条 · 义务](行为规范008.lean#L360) · [第 28 条 · 义务](行为规范008.lean#L364) · [第 29 条 · 义务](行为规范008.lean#L368) · [第 31 条 · 义务](行为规范008.lean#L372) · [第 32 条 · 义务](行为规范008.lean#L376) · [第 33 条 · 分句条件义务](条文补录603.lean#L274) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L1325) · [第 35 条 · 义务](行为规范008.lean#L380) · [第 36 条 · 分句条件义务](条文补录603.lean#L287) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 38 条 · 义务](行为规范008.lean#L384) · [第 39 条 · 责任转致核对](条文补录3301.lean#L362) · [第 40 条 · 罚款区间](数值规则.lean#L2145) · [第 41 条 · 任一情形](条文补录004.lean#L1622) |
| [浙江省高新技术促进条例](原文/浙江省高新技术促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4) | 31 | [第 2 条 · 地域和事项](条文补录303.lean#L208) · [第 4 条 · 县级以上职责](条文补录702.lean#L1379) · [第 5 条 · 义务](行为规范008.lean#L391) · [第 6 条 · 县级以上职责](条文补录702.lean#L1392) · [第 7 条 · 义务](行为规范008.lean#L395) · [第 8 条 · 义务](行为规范008.lean#L399) · [第 9 条 · 义务](行为规范008.lean#L403) · [第 10 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 15 条 · 县级以上职责](条文补录702.lean#L1405) · [第 17 条 · 义务](行为规范008.lean#L407) · [第 19 条 · 会同办理](条文补录1202.lean#L546) · [第 20 条 · 鼓励事项](条文补录1502.lean#L82) · [第 21 条 · 义务](行为规范008.lean#L411) · [第 22 条 · 义务](行为规范008.lean#L415) · [第 23 条 · 义务](行为规范008.lean#L419) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 25 条 · 可选办理方式](条文补录3101.lean#L1118) · [第 27 条 · 罚款区间](条文补录004.lean#L1640) · [第 28 条 · 罚款区间](数值规则.lean#L2160) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L390) |
| [浙江省高质量发展建设共同富裕示范区促进条例](原文/浙江省高质量发展建设共同富裕示范区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474) | 77 | [第 4 条 · 直接负责事项](条文补录801.lean#L1286) · [第 5 条 · 义务](行为规范008.lean#L426) · [第 6 条 · 县级以上职责](条文补录702.lean#L1418) · [第 10 条 · 义务](行为规范008.lean#L430) · [第 11 条 · 县级以上职责](条文补录702.lean#L1431) · [第 12 条 · 义务](行为规范008.lean#L434) · [第 13 条 · 义务](行为规范008.lean#L438) · [第 14 条 · 义务](行为规范008.lean#L442) · [第 15 条 · 义务](行为规范008.lean#L446) · [第 16 条 · 义务](行为规范008.lean#L450) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 19 条 · 义务](行为规范008.lean#L454) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1169) · [第 21 条 · 义务](行为规范008.lean#L458) · [第 22 条 · 义务](行为规范008.lean#L462) · [第 23 条 · 义务](行为规范008.lean#L466) · [第 24 条 · 义务](行为规范008.lean#L470) · [第 25 条 · 阶段义务](条文补录501.lean#L1536) · [第 26 条 · 义务](行为规范008.lean#L474) · [第 27 条 · 县级以上职责](条文补录702.lean#L1444) · [第 28 条 · 义务](行为规范008.lean#L478) · [第 29 条 · 义务](行为规范008.lean#L482) · [第 30 条 · 各级职责](条文补录702.lean#L1457) · [第 32 条 · 义务](行为规范008.lean#L486) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 34 条 · 义务](行为规范008.lean#L490) · [第 35 条 · 义务](行为规范008.lean#L494) · [第 36 条 · 义务](行为规范008.lean#L498) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 38 条 · 义务](行为规范008.lean#L502) · [第 40 条 · 县级以上职责](条文补录702.lean#L1470) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 42 条 · 义务](行为规范008.lean#L506) · [第 43 条 · 义务](行为规范008.lean#L510) · [第 44 条 · 义务](行为规范008.lean#L514) · [第 45 条 · 分句条件义务](条文补录603.lean#L300) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L1235) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L1248) · [第 50 条 · 义务](行为规范008.lean#L518) · [第 51 条 · 义务](行为规范008.lean#L522) · [第 54 条 · 层级履行核对](条文补录4701.lean#L163) · [第 55 条 · 制定文件](条文补录1601.lean#L1390) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L1403) · [第 57 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 59 条 · 义务](行为规范008.lean#L526) · [第 60 条 · 义务](行为规范008.lean#L530) · [第 61 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 62 条 · 义务](行为规范008.lean#L534) · [第 63 条 · 推进职责核对](条文补录2801.lean#L1261) · [第 64 条 · 健全或完善事项](条文补录1601.lean#L1416) · [第 65 条 · 义务](行为规范008.lean#L538) · [第 66 条 · 各级职责](条文补录702.lean#L1483) · [第 67 条 · 义务](行为规范008.lean#L542) · [第 69 条 · 义务](行为规范008.lean#L546) · [第 70 条 · 义务](行为规范008.lean#L550) · [第 71 条 · 县级以上职责](条文补录702.lean#L1496) · [第 72 条 · 义务](行为规范008.lean#L554) · [第 73 条 · 义务](行为规范008.lean#L558) · [第 74 条 · 义务](行为规范008.lean#L562) · [第 75 条 · 政策表述与资格](条文补录1901.lean#L1917) · [第 76 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 77 条 · 施行日](条文补录004.lean#L1654) |
| [温州市民间融资管理条例](原文/温州市民间融资管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543) | 50 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1430) · [第 6 条 · 期限余量](数值规则.lean#L2173) · [第 7 条 · 日数余量](条文补录004.lean#L1667) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 10 条 · 禁止](行为规范008.lean#L569) · [第 11 条 · 义务](行为规范008.lean#L573) · [第 12 条 · 条件义务](条文补录403.lean#L431) · [第 13 条 · 已有规定转致核对](条文补录3301.lean#L376) · [第 14 条 · 日数余量](条文补录004.lean#L1681) · [第 15 条 · 义务](行为规范008.lean#L577) · [第 16 条 · 条件义务](条文补录403.lean#L444) · [第 17 条 · 阶段义务](条文补录501.lean#L1549) · [第 19 条 · 数量上限](条文补录102.lean#L504) · [第 20 条 · 比例上限](条文补录102.lean#L515) · [第 21 条 · 数量上限](条文补录102.lean#L533) · [第 22 条 · 分项义务](条文补录303.lean#L224) · [第 23 条 · 数量上限](条文补录102.lean#L545) · [第 26 条 · 日数余量](条文补录004.lean#L1700) · [第 27 条 · 义务](行为规范008.lean#L581) · [第 28 条 · 义务](行为规范008.lean#L585) · [第 29 条 · 义务](行为规范008.lean#L589) · [第 31 条 · 义务](行为规范008.lean#L593) · [第 32 条 · 义务](行为规范008.lean#L597) · [第 34 条 · 周期办理](条文补录1202.lean#L559) · [第 35 条 · 条件义务](条文补录403.lean#L457) · [第 36 条 · 禁止](行为规范008.lean#L601) · [第 37 条 · 条件义务](条文补录403.lean#L470) · [第 38 条 · 义务](行为规范008.lean#L605) · [第 39 条 · 条件下的义务与禁止](条文补录603.lean#L313) · [第 40 条 · 法律行政法规转致](条文补录1002.lean#L26) · [第 41 条 · 罚款区间](条文补录004.lean#L1714) · [第 43 条 · 罚款区间](条文补录004.lean#L1730) · [第 44 条 · 罚款区间](条文补录004.lean#L1744) · [第 45 条 · 罚款区间](条文补录004.lean#L1757) · [第 46 条 · 罚款区间](条文补录004.lean#L1770) · [第 47 条 · 罚款区间](条文补录004.lean#L1783) · [第 48 条 · 任一情形](条文补录004.lean#L1796) · [第 49 条 · 可选组织及规划](条文补录3101.lean#L1132) |
| [关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定](原文/关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a016812ed63d00165) | 待核 | — |
| [浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定](原文/浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5b91435f3) | 待核 | — |
| [浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定](原文/浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ad1a35e5) | 待核 | — |
| [浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定](原文/浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c501f48b1de6) | 待核 | — |
| [浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6638336bc) | 待核 | — |
| [浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定](原文/浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d22057056) | 待核 | — |
| [浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定](原文/浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f705d13776) | 待核 | — |
| [浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定](原文/浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6722d36cd) | 待核 | — |
| [浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6583f36ae) | 待核 | — |
| [浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定](原文/浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0d3757e4747) | 待核 | — |
| [浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定](原文/浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f683a836e1) | 待核 | — |
| [浙江省农村生活污水处理设施管理条例](原文/浙江省农村生活污水处理设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e0203819f073f) | 待核 | — |
| [浙江省各级人民代表大会常务委员会规范性文件备案审查条例](原文/浙江省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197202075af17de) | 待核 | — |
| [浙江省土壤污染防治条例](原文/浙江省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06531428c1c50) | 待核 | — |
| [浙江省无人驾驶航空器公共安全管理规定](原文/浙江省无人驾驶航空器公共安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc775c3034a) | 待核 | — |
| [浙江省测绘地理信息条例](原文/浙江省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4cbd078202f4) | 待核 | — |
