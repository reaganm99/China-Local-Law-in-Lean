# 哈尔滨市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 66 件**　共归档 66 件，其中 7 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,333 / 2,333 个可计条号，其中 2,274 条涉及具体规则，另有 59 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [哈尔滨市中央大街步行街区条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7)

索引公布日 2022-12-26，施行日 2023-02-01。

> 第三条　步行街区发展坚持政府主导、统筹规划、社会参与、保护为主、合理利用的原则，建设繁荣之街、诚信之街、创意之街、文化之街，打造文旅商融合发展的示范步行街区。

[第 3 条 · 步行街区发展原则 · 查看 Lean 形式化](哈尔滨市中央大街步行街区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 步行街区发展原则。发展坚持政府主导、统筹规划、社会参与、保护为主、合理利用 -/
def pedestrianDevelopmentPrinciples (government planning participation protection use : Bool) :
    Bool :=
  government && planning && participation && protection && use

theorem pedestrianDevelopment_requiresProtectionPriority
    (government planning participation use : Bool) :
    pedestrianDevelopmentPrinciples government planning participation false use = false := by
  simp [pedestrianDevelopmentPrinciples]

example : pedestrianDevelopmentPrinciples true true true true true = true := by decide
example : pedestrianDevelopmentPrinciples true false true true true = false := by decide
```

</details>

### [哈尔滨市中小学校用地保护条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c)

索引公布日 2021-06-25，施行日 2021-09-01。

> 第二十一条　市、区县（市）人民政府及其有关主管部门未依法履行中小学校用地保护管理职责，对直接负责的主管人员和其他直接责任人员依法处理。

[第 21 条 · 全文 · 查看 Lean 形式化](哈尔滨市中小学校用地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市区县市政府或主管部门未依法履职，对主管和其他直接责任人员依法处理。 -/
def schoolLandAccountability21 (cityOrCountyGovernment relevantDepartment unlawfulNonperformance supervisor directlyResponsible : Bool) : Bool := (cityOrCountyGovernment || relevantDepartment) && unlawfulNonperformance && (supervisor || directlyResponsible)
theorem schoolLandAccountability21Positive : schoolLandAccountability21 false true true false true = true := rfl
example : schoolLandAccountability21 false true true false true = true := rfl
example : schoolLandAccountability21 true false false true false = false := rfl
```

</details>

### [哈尔滨市人工影响天气管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第一条　为了加强人工影响天气的管理，防御和减轻气象灾害，促进农业发展，根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def weatherStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem weatherStatedPurposePositive : weatherStatedPurpose 2 = true := by decide

example : weatherStatedPurpose 2 = true := by decide
example : weatherStatedPurpose 3 = false := by decide
```

</details>

> 第三条　本条例所称人工影响天气，是指为避免或者减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨雪、防雹、消雨、消雾、防霜等目的的活动。

[第 3 条 · 定义中的目的组 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的目的组。仅判断活动是否具有避免或减轻气象灾害或者合理利用气候资源的目的，不表示其满足完整定义。 -/
def weatherPurpose (disasterMitigation climateResourceUse : Bool) : Bool :=
  disasterMitigation || climateResourceUse

theorem weatherPurposePositive : weatherPurpose false true = true := by decide

example : weatherPurpose false true = true := by decide
example : weatherPurpose false false = false := by decide
```

</details>

> 第八条　按照市和区、县（市）人民政府批准的人工影响天气工作计划开展的人工影响天气工作属于公益事业，所需经费应当纳入同级人民政府财政预算，专款专用。
> 前款经费包括作业站建设、设备和弹药购置、维护管理及作业人员工资、劳动保护和培训等费用。
> 对经费严重不足的区、县（市），市财政可以给予适当补贴。

[第 8 条 · 财政预算与专款专用 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算与专款专用。依政府批准计划开展的工作经费须列入同级财政预算并专款专用。 -/
def weatherFundingCompliant (approvedPlan inSameLevelBudget earmarked : Bool) : Bool :=
  !approvedPlan || (inSameLevelBudget && earmarked)

theorem weatherFundingCompliantPositive : weatherFundingCompliant true true true = true := by decide

example : weatherFundingCompliant true true true = true := by decide
example : weatherFundingCompliant true true false = false := by decide
```

</details>

> 第十一条　人工影响天气作业站应当建设发射平台、作业装备库、临时弹药库，并设有值班室、休息室，配备通讯设备。
> 作业站应当修建围墙（围栏），保证安全。

[第 11 条 · 作业站值班与休息设施 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作业站值班与休息设施。作业站应设值班室和休息室。 -/
def stationStaffRoomsPresent (dutyRoom restRoom : Bool) : Bool :=
  dutyRoom && restRoom

theorem stationStaffRoomsPresentPositive : stationStaffRoomsPresent true true = true := by decide

example : stationStaffRoomsPresent true true = true := by decide
example : stationStaffRoomsPresent true false = false := by decide
```

</details>

> 第十七条　人工影响天气作业期内，在临时弹药库内存放的每门高射炮炮弹不得超过二百发，每部火箭发射装置的火箭弹不得超过五十发。
> 人工影响天气作业期结束后，剩余炮弹、火箭弹应当按照相关规定送符合民用爆炸物品存储标准的专用库房存储。

[第 17 条 · 作业结束后的剩余物品管理职责 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作业结束后的剩余物品管理职责。作业期结束后，列明剩余物品须按有关规定移交符合标准的专用库房存储 -/
def endOfWeatherOperationCustodyRequirement (weatherOperationEnded remainingRegulatedProperty custodyTransferUnderNationalRequirements : Bool) : Bool :=
  weatherOperationEnded && remainingRegulatedProperty && custodyTransferUnderNationalRequirements

theorem endOfWeatherOperationCustodyRequirementBoundary :
    endOfWeatherOperationCustodyRequirement true true true = true ∧ endOfWeatherOperationCustodyRequirement true true false = false := by decide

example : endOfWeatherOperationCustodyRequirement true true true = true := by decide
example : endOfWeatherOperationCustodyRequirement true true false = false := by decide
```

</details>

> 第二十一条　高射炮、火箭发射装置、炮弹、火箭弹需要报废的，由区、县（市）人工影响天气主管机构提出申请，经市气象主管机构组织专家鉴定确认后，按照规定统一处理。政府投资购置的，应当报同级国有资产管理部门备案。

[第 21 条 · 政府投资购置资产的报废备案 · 查看 Lean 形式化](哈尔滨市人工影响天气管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资购置资产的报废备案。政府投资购置的相关资产报废时，应报同级国有资产管理部门备案。 -/
def disposalFilingRequired (disposal governmentFunded : Bool) : Bool :=
  disposal && governmentFunded

theorem disposalFilingRequiredPositive : disposalFilingRequired true true = true := by decide

example : disposalFilingRequired true true = true := by decide
example : disposalFilingRequired true false = false := by decide
```

</details>

### [哈尔滨市侵华日军第七三一部队旧址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb)

索引公布日 2018-12-27，施行日 2018-12-27。

> 第一条　为了加强对侵华日军第七三一部队旧址的保护，发挥其揭露法西斯战争罪行，进行和平与爱国主义教育的重要作用，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def heritageStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem heritageStatedPurposePositive : heritageStatedPurpose 2 = true := by decide

example : heritageStatedPurpose 2 = true := by decide
example : heritageStatedPurpose 3 = false := by decide
```

</details>

> 第三条　旧址范围包括平房营区旧址、城子沟野外实验场遗址、细菌弹壳制造厂遗址、吉林街联络处旧址、教化街营外宿舍旧址、日本领事馆旧址。

[第 3 条 · 旧址地理范围 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旧址地理范围。平房营区、城子沟、弹壳制造厂、吉林街联络处、教化街宿舍、日本领事馆分别对应编号零至五。 -/
def inListedHeritageSites (site : Nat) : Bool :=
  decide (site < 6)

theorem inListedHeritageSitesPositive : inListedHeritageSites 5 = true := by decide

example : inListedHeritageSites 5 = true := by decide
example : inListedHeritageSites 6 = false := by decide
```

</details>

> 第十五条　在旧址保护范围内除进行旧址建筑的修缮、保养、考古发掘和展示工程，不得进行其他建设工程或者爆破、钻探、挖掘等作业。
> 因特殊情况确需在旧址保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当经依法批准后实施。建设单位在施工中应当采取有效保护措施确保旧址安全。

[第 15 条 · 保护范围内其他建设工程 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内其他建设工程。因特殊情况确需开展其他建设工程的，须依法批准并在施工中采取有效保护措施。 -/
def otherConstructionCompliant (exceptionalNeed approved effectiveProtection : Bool) : Bool :=
  exceptionalNeed && approved && effectiveProtection

theorem otherConstructionCompliantPositive : otherConstructionCompliant true true true = true := by decide

example : otherConstructionCompliant true true true = true := by decide
example : otherConstructionCompliant true true false = false := by decide
```

</details>

> 第十九条　在旧址保护范围内现有的不符合旧址保护规划或者影响旧址历史风貌的非文物建筑物、构筑物，应当有计划地逐步拆除或者按照旧址保护规划进行改造。

[第 19 条 · 非文物建筑的处置 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非文物建筑的处置。保护范围内现有非文物建筑不符合规划或影响历史风貌的，须有计划地逐步拆除或按规划改造。 -/
def heritageBuildingActionRequired (existingNonRelicInArea conflictsWithPlan affectsHistoricCharacter : Bool) : Bool :=
  existingNonRelicInArea && (conflictsWithPlan || affectsHistoricCharacter)

theorem heritageBuildingActionRequiredPositive : heritageBuildingActionRequired true false true = true := by decide

example : heritageBuildingActionRequired true false true = true := by decide
example : heritageBuildingActionRequired false true true = false := by decide
```

</details>

> 第二十七条　违反本条例规定，对旧址建筑有下列行为之一的，由市文物行政主管部门按照下列规定处罚：
> （一）在旧址建筑内存放易燃、易爆、腐蚀性等危险品和堆放杂物的，责令改正，处以五千元以上一万元以下罚款；情节严重的，处以一万元以上二万元以下罚款。
> （二）改变旧址建筑原有的立面造型、表面材质、色调，擅自在旧址建筑上添加设备或者构件，责令改正，处以五千元以上一万元以下罚款；造成严重后果的，处以一万元以上二万元以下罚款。

[第 27 条 · 擅改建筑外观的罚款 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅改建筑外观的罚款。对适用第二项的行为，通常罚款五千元至一万元，造成严重后果的为一万元至二万元。 -/
def appearanceFineWithinRange (seriousConsequence : Bool) (amount : Nat) : Bool :=
  if seriousConsequence then decide (10000 ≤ amount ∧ amount ≤ 20000) else decide (5000 ≤ amount ∧ amount ≤ 10000)

theorem appearanceFineWithinRangePositive : appearanceFineWithinRange true 20000 = true := by decide

example : appearanceFineWithinRange true 20000 = true := by decide
example : appearanceFineWithinRange true 9999 = false := by decide
```

</details>

> 第三十条　违反本条例规定，应当予以治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。

[第 30 条 · 治安处罚机关 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安处罚机关。应予治安管理处罚的违规行为由公安机关处罚。 -/
def publicSecurityHandlesViolation (ordinanceViolation publicSecurityPenaltyApplies : Bool) : Bool :=
  ordinanceViolation && publicSecurityPenaltyApplies

theorem publicSecurityHandlesViolationPositive : publicSecurityHandlesViolation true true = true := by decide

example : publicSecurityHandlesViolation true true = true := by decide
example : publicSecurityHandlesViolation true false = false := by decide
```

</details>

> 第三十一条　违反本条例其他规定的，由有关行政主管部门按照相关法律法规予以处罚。

[第 31 条 · 其他违规的处罚 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违规的处罚。其他违规由有关行政主管部门依相关法律法规予以处罚。 -/
def otherViolationHandledUnderApplicableLaw (otherViolation competentAuthority appliesRelevantLaw : Bool) : Bool :=
  otherViolation && competentAuthority && appliesRelevantLaw

theorem otherViolationHandledUnderApplicableLawPositive : otherViolationHandledUnderApplicableLaw true true true = true := by decide

example : otherViolationHandledUnderApplicableLaw true true true = true := by decide
example : otherViolationHandledUnderApplicableLaw true false true = false := by decide
```

</details>

> 第三十二条　本条例自2011年11月1日起施行。
> PAGE
> - 4 -

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。使用公历年月日的八位整数编码，检验二〇一一年十一月一日的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def heritageCommencementReached (date : Nat) : Bool :=
  decide (20111101 ≤ date)

theorem heritageCommencementReachedPositive : heritageCommencementReached 20111101 = true := by decide

example : heritageCommencementReached 20111101 = true := by decide
example : heritageCommencementReached 20111031 = false := by decide
```

</details>

### [哈尔滨市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815)

索引公布日 2018-12-27，施行日 2018-12-27。

> 第十一条　卫生行政管理部门负责人间狂犬病疫情监控、人间狂犬病防治知识宣传和人用狂犬疫苗预防接种的管理。

[第 11 条 · 行政职责归属 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责归属。卫生行政管理部门负责条文列明的监控、宣传及接种管理。 -/
inductive AdministrativeFunction where
  | monitoring | publicEducation | vaccinationAdministration

def responsibleDepartment : AdministrativeFunction → String
  | .monitoring | .publicEducation | .vaccinationAdministration => "卫生行政管理部门"

theorem listedFunctionsBelongToHealthAdministration (task : AdministrativeFunction) :
    responsibleDepartment task = "卫生行政管理部门" := by
  cases task <;> rfl

example : responsibleDepartment .publicEducation = "卫生行政管理部门" := rfl
example : responsibleDepartment .vaccinationAdministration ≠ "公安机关" := by decide
```

</details>

> 第十七条　养犬实行免疫、登记和年检制度。
> 逐步实现养犬的免疫、登记、年检在同一场所办理。

[第 17 条 · 养犬行政制度 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬行政制度。列明免疫、登记及年检三项制度，并提出逐步实现同一场所办理。 -/
inductive Procedure where
  | immunization | registration | annualInspection | other
  deriving DecidableEq

def coLocationGoal (procedure : Procedure) : Bool :=
  decide (procedure ∈ [Procedure.immunization, .registration, .annualInspection])

theorem allListedProceduresHaveCoLocationGoal :
    coLocationGoal .immunization = true ∧ coLocationGoal .registration = true ∧
    coLocationGoal .annualInspection = true := by decide

example : coLocationGoal .registration = true := by decide
example : coLocationGoal .other = false := by decide
```

</details>

> 第十八条　养犬人应当按期到动物疫病预防控制机构或者其委托的动物诊疗机构为犬只注射狂犬病疫苗，领取犬只免疫证明。
> 初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次；其它疫病的免疫按照有关规定处理。

[第 18 条 · 免疫证明行政事项 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明行政事项。仅表达养犬人按本条办理后领取犬只免疫证明。 -/
def certificateToCollect (procedureCompleted : Bool) : Option String :=
  if procedureCompleted then some "犬只免疫证明" else none

theorem completedProcedureCallsForImmunizationCertificate :
    certificateToCollect true = some "犬只免疫证明" := rfl

example : certificateToCollect true ≠ some "养犬登记证书" := by decide
example : certificateToCollect false = none := rfl
```

</details>

> 第二十六条　养犬人应当于养犬登记证书期满前三十日内，携带犬只、养犬登记证书和犬只免疫证明到公安机关进行年度审验。

[第 26 条 · 年度审验的办理期限和材料 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度审验的办理期限和材料。在登记证期满前三十日内携带犬只、登记证书和免疫证明向公安机关办理。 -/
def annualInspectionSubmission (daysBeforeExpiry : Nat)
    (dog registration certificate : Bool) : Bool :=
  decide (0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30) && dog && registration && certificate

theorem dayThirtyAcceptedWithAllRequiredItems :
    annualInspectionSubmission 30 true true true = true := by decide

example : annualInspectionSubmission 31 true true true = false := by decide
example : annualInspectionSubmission 1 true true false = false := by decide
```

</details>

> 第三十五条　本条例第三十六条第（七）项、第三十七条不适用于饲养导盲犬的盲人和饲养扶助犬的肢体重残人。

[第 35 条 · 导盲犬及扶助犬例外 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 导盲犬及扶助犬例外。盲人饲养导盲犬或肢体重残人饲养扶助犬时，列明两项规定不适用。 -/
inductive Provision where
  | article36Item7 | article37 | other
  deriving DecidableEq

def exempt (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (provision : Provision) : Bool :=
  ((blind && guideDog) || (severePhysicalDisability && assistanceDog)) &&
    decide (provision ∈ [Provision.article36Item7, .article37])

theorem eitherQualifiedPairExemptsBothListedProvisions :
    exempt true true false false .article36Item7 = true ∧
    exempt false false true true .article37 = true := by decide

example : exempt true true false false .article37 = true := by decide
example : exempt true false false false .article37 = false := by decide
```

</details>

> 第四十二条　从事犬只销售、培训、展览、表演等经营活动，应当符合《中华人民共和国动物防疫法》、《黑龙江省动物防疫条例》规定的条件，依法办理相关许可、登记、证明，并向经营场所地的区、县（市）公安机关备案。

[第 42 条 · 犬只经营活动手续 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营活动手续。依法满足相关条件并办理相关许可、登记及证明，还须向经营场所所在地相应公安机关备案。 -/
def businessRequirementsMet
    (statutoryConditions requiredFormalities localPublicSecurityFiling : Bool) : Bool :=
  statutoryConditions && requiredFormalities && localPublicSecurityFiling

theorem qualifyingBusinessAlsoNeedsLocalFiling (filing : Bool) :
    businessRequirementsMet true true filing = filing := rfl

example : businessRequirementsMet true true true = true := rfl
example : businessRequirementsMet true true false = false := rfl
```

</details>

> 第四十八条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送到留检机构，由动物疫病预防控制机构进行传染病检验。
> 动物疫病预防控制机构应当将检验情况报送公安机关，由公安机关载入犬只登记电子档案。

[第 48 条 · 伤人犬只移送与行政记录 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伤人犬只移送与行政记录。伤害他人触发送留检机构的二十四小时期限，检测机构向公安机关报送结果并由公安机关载入登记电子档案。 -/
def transferTimely (injuredOther : Bool) (elapsedHours : Nat) : Bool :=
  injuredOther && decide (elapsedHours ≤ 24)

def resultRecordDuties (resultAvailable : Bool) : List String :=
  if resultAvailable then ["向公安机关报送", "载入犬只登记电子档案"] else []

theorem injuryTransferDeadlineIncludesHourTwentyFour :
    transferTimely true 24 = true := by decide

example : transferTimely true 25 = false := by decide
example : resultRecordDuties true = ["向公安机关报送", "载入犬只登记电子档案"] := rfl
```

</details>

> 第四十九条　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当及时向当地畜牧兽医行政管理部门、动物卫生监督机构报告。
> 发生狂犬病或者其他严重人畜共患传染性疫病时，畜牧兽医、卫生行政管理部门以及市、县（市）人民政府应当按照《[中华人民共和国动物防疫法](http://baike.baidu.com/view/84085.htm)》、《[中华人民共和国传染病防治法](http://baike.baidu.com/view/84083.htm)》、《[中华人民共和国突发事件应对法](http://baike.baidu.com/view/1177495.htm)》的有关规定，立即采取相关处理措施，控制疫情。

[第 49 条 · 发现疫情时的行政报告 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现疫情时的行政报告。发现犬只确患或疑似患条文列明的疫病，须及时向本地两个主管机构报告。 -/
def reportRecipients (confirmed suspected : Bool) : List String :=
  if confirmed || suspected then ["当地畜牧兽医行政管理部门", "当地动物卫生监督机构"] else []

theorem suspectedListedDiseaseRequiresBothReports :
    reportRecipients false true = ["当地畜牧兽医行政管理部门", "当地动物卫生监督机构"] := rfl

example : reportRecipients true false = reportRecipients false true := rfl
example : reportRecipients false false = [] := rfl
```

</details>

> 第五十九条　违反本条例规定未将伤人犬只送到留检机构留检的，由公安机关责令改正，拒不改正的，由公安机关将伤人犬只送到留检机构，对养犬人处以一千元罚款。

[第 59 条 · 违反伤人犬留检义务的处理 · 查看 Lean 形式化](哈尔滨市养犬管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反伤人犬留检义务的处理。未送留检时公安机关责令改正，拒不改正才由公安机关送留检并对养犬人处一千元罚款。 -/
def enforcementMeasures (failedToTransfer refusedCorrection : Bool) : List String × Nat :=
  if failedToTransfer then
    if refusedCorrection then (["责令改正", "公安机关送留检"], 1000) else (["责令改正"], 0)
  else ([], 0)

theorem refusalTriggersTransferAndFine :
    enforcementMeasures true true = (["责令改正", "公安机关送留检"], 1000) := rfl

example : enforcementMeasures true false = (["责令改正"], 0) := rfl
example : (enforcementMeasures false false).2 = 0 := rfl
```

</details>

### [哈尔滨市农村环境卫生条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296)

索引公布日 2023-06-29，施行日 2023-08-01。

> 第三条　农村环境卫生工作坚持党委领导、政府主导、部门联动、村民自主、社会参与的方针，遵循分类指导、因地制宜、示范引领、建管并重的原则。

[第 3 条 · 农村环境卫生工作原则 · 查看 Lean 形式化](哈尔滨市农村环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村环境卫生工作原则。遵循分类指导、因地制宜、示范引领、建管并重 -/
def ruralSanitationPrinciples (classifiedGuidance localAdaptation demonstration
    constructionAndManagement : Bool) : Bool :=
  classifiedGuidance && localAdaptation && demonstration && constructionAndManagement

theorem ruralSanitation_requiresLocalAdaptation (guidance demonstration balanced : Bool) :
    ruralSanitationPrinciples guidance false demonstration balanced = false := by
  simp [ruralSanitationPrinciples]

example : ruralSanitationPrinciples true true true true = true := by decide
example : ruralSanitationPrinciples true true false true = false := by decide
```

</details>

### [哈尔滨市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2)

索引公布日 2020-04-13，施行日 2020-06-01。

> 第七条　规划委员会下设历史文化名城保护专家委员会(以下简称专家委员会)，对保护规划、保护名录等事项进行论证和评审。
> 专家委员会由规划、建筑、房产、园林、文化、文物、历史、民俗、旅游、宗教、社会和法律等方面的专家组成。

[第 7 条 · 专家委员会的审查事项 · 查看 Lean 形式化](哈尔滨市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会的审查事项。规划委员会下设专家委员会，对保护规划及保护名录均进行论证和评审，其他事项未穷举。 -/
inductive Subject where
  | plan | register | other
  deriving DecidableEq

def reviewDuties (subject : Subject) : List String :=
  match subject with
  | .plan | .register => ["论证", "评审"]
  | .other => []

def enumeratedExpertise : List String :=
  ["规划", "建筑", "房产", "园林", "文化", "文物", "历史", "民俗", "旅游", "宗教", "社会", "法律"]

theorem listedSubjectsReceiveBothReviews :
    reviewDuties .plan = ["论证", "评审"] ∧ reviewDuties .register = ["论证", "评审"] :=
  ⟨rfl, rfl⟩

example : "评审" ∈ reviewDuties .register := by decide
example : "审批" ∉ reviewDuties .plan := by decide
```

</details>

### [哈尔滨市城乡容貌和环境卫生条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第三条　城乡容貌和环境卫生工作坚持统一领导、分级管理、分区负责、专业服务和社会参与相结合的原则。

[第 3 条 · 城乡容貌和环境卫生工作 · 查看 Lean 形式化](哈尔滨市城乡容貌和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡容貌和环境卫生工作。原则要求结合统一领导、分级管理、分区负责、专业服务和社会参与。 -/
def followsJointPrinciples (unified tiered zoned professional publicParticipation : Bool) : Bool :=
  unified && tiered && zoned && professional && publicParticipation

theorem missingParticipation (u t z p : Bool) :
    followsJointPrinciples u t z p false = false := by
  simp [followsJointPrinciples]

example : followsJointPrinciples true true true true true = true := by decide
example : followsJointPrinciples true true false true true = false := by decide
```

</details>

> 第二十九条　从事城市生活垃圾清扫、收集、运输、处理和建筑垃圾处置等直接关系公共利益项目的经营市场准入，实行特许经营制度。

[第 29 条 · 直接关系公共利益项目的经营市场准入 · 查看 Lean 形式化](哈尔滨市城乡容貌和环境卫生条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接关系公共利益项目的经营市场准入。城市生活垃圾清扫、收集、运输、处理和建筑垃圾处置等公共利益项目实行特许经营。 -/
inductive WasteActivity where
  | cleaning | collection | transportation | treatment | constructionDisposal | other

def franchiseRequired (activity : WasteActivity) (directPublicInterest isMarketEntry : Bool) : Bool :=
  isMarketEntry && (match activity with
    | .other => directPublicInterest
    | _ => true)

theorem constructionWasteFranchise :
    franchiseRequired .constructionDisposal true true = true := rfl

example : franchiseRequired .transportation true true = true := by decide
example : franchiseRequired .other false true = false := by decide
example : franchiseRequired .cleaning true false = false := by decide
```

</details>

> 第七十八条　本条例所称的主要街路，由市、县（市）人民政府确定并公布。

[第 78 条 · 主要街路的确定与公布 · 查看 Lean 形式化](哈尔滨市城乡容貌和环境卫生条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要街路的确定与公布。由市、县（市）人民政府确定并公布主要街路。 -/
inductive StreetAuthority where
  | municipalGovernment | countyLevelGovernment | other

def meetsStreetDesignationRule (authority : StreetAuthority) (determined published : Bool) : Bool :=
  match authority with
  | .municipalGovernment | .countyLevelGovernment => determined && published
  | .other => false

theorem municipalDeterminationNeedsPublication :
    meetsStreetDesignationRule .municipalGovernment true false = false := rfl

example : meetsStreetDesignationRule .countyLevelGovernment true true = true := by decide
example : meetsStreetDesignationRule .other true true = false := by decide
```

</details>

### [哈尔滨市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833)

索引公布日 2018-12-27，施行日 2018-12-27。

> 第三十九条　在乡、村庄规划区内，村民个人在原有宅基地上新建、重建、改建、扩建住宅及其功能配套性建筑物、构筑物，属平房的，由乡、镇人民政府或者街道办事处根据城乡规划主管部门委托办理乡村建设规划许可证；属二层以上的，按照本条例第三十七条规定办理乡村建设规划许可证。

[第 39 条 · 乡、村庄规划区内村民个人在原宅基地实施的住宅及配套建设 · 查看 Lean 形式化](哈尔滨市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡、村庄规划区内村民个人在原宅基地实施的住宅及配套建设。平房由受委托的乡镇政府或街道办办理，二层以上按第三十七条办理。 -/
inductive PermitRoute where
  | delegatedLocalOffice
  | article37
  deriving DecidableEq

def permitRoute (additionalFloors : Nat) : PermitRoute :=
  match additionalFloors with
  | 0 => .delegatedLocalOffice
  | _ + 1 => .article37

theorem multistoryUsesArticle37 (upperFloors : Nat) :
    permitRoute (upperFloors + 1) = .article37 := rfl

example : permitRoute 0 = .delegatedLocalOffice := rfl
example : permitRoute 1 ≠ .delegatedLocalOffice := by decide
```

</details>

> 第五十三条　市、县（市）房产管理部门在办理商品房预售许可时，对城乡规划主管部门抄告的违反规划条件商品房建设项目，应当征求城乡规划主管部门意见，对违规建设尚未处理完毕的，不得核发商品房预售许可证。

[第 53 条 · 房产管理部门办理商品房预售许可 · 查看 Lean 形式化](哈尔滨市城乡规划条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房产管理部门办理商品房预售许可。对规划主管部门抄告的违规项目征求意见，违规建设未处理完毕时不得核发。 -/
-- 只核对所列抄告情形。未触发本项禁令不能推出可以发证。
def mustConsultPlanningAuthority (handlingPreSale reported : Bool) : Bool :=
  handlingPreSale && reported

def preSalePermitBarred (handlingPreSale reported unresolved : Bool) : Bool :=
  handlingPreSale && reported && unresolved

theorem reportedUnresolvedProjectRequiresConsultationAndBarsPermit (h r u : Bool) :
    (mustConsultPlanningAuthority h r = true ∧ preSalePermitBarred h r u = true) ↔
    h = true ∧ r = true ∧ u = true := by
  cases h <;> cases r <;> cases u <;> decide

example : preSalePermitBarred true true true = true := rfl
example : preSalePermitBarred true true false = false := rfl
example : mustConsultPlanningAuthority true true = true := rfl
example : mustConsultPlanningAuthority false true = false := rfl
```

</details>

### [哈尔滨市城市供水条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第三十三条　新建、扩建、改建的城市供水管道，在投入使用或者与既有城市公共供水管网系统连接前，建设单位应当进行试压、清洗消毒，并经具有法定资质的水质检测机构检测合格。

[第 33 条 · 全文 · 查看 Lean 形式化](哈尔滨市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。新扩改供水管道在投入使用或连接既有公共供水网前，建设单位应完成试压、清洗消毒及资质检测合格。 -/
def pipeReadiness33 (newExpandedOrAltered beforeUseOrConnection pressureTest cleaningDisinfection legallyQualified inspectionPassed : Bool) : Bool := newExpandedOrAltered && beforeUseOrConnection && pressureTest && cleaningDisinfection && legallyQualified && inspectionPassed
theorem pipeReadiness33Positive : pipeReadiness33 true true true true true true = true := rfl
example : pipeReadiness33 true true true true true true = true := rfl
example : pipeReadiness33 true true true true false true = false := rfl
```

</details>

### [哈尔滨市城市公共汽车电车轮渡船客运管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第十四条　公共汽车、电车枢纽站建设应当具备清洗、维护、安全检查、储存车辆、加油加气功能，有条件的应当设置室内候车场所。

[第 14 条 · 枢纽站候车服务义务 · 查看 Lean 形式化](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 枢纽站候车服务义务。公交或电车枢纽站建设具备条件时应设置室内候车场所 -/
def transitHubIndoorWaitingProvision (busHub trolleyHub construction conditionsPermitIndoorWaiting : Bool) : Bool :=
  (busHub || trolleyHub) && construction && conditionsPermitIndoorWaiting

theorem transitHubIndoorWaitingProvisionBoundary :
    transitHubIndoorWaitingProvision true true true true = true ∧ transitHubIndoorWaitingProvision true true true false = false := by decide

example : transitHubIndoorWaitingProvision true true true true = true := by decide
example : transitHubIndoorWaitingProvision true true true false = false := by decide
```

</details>

> 第十六条　公共汽车、电车线路和轮渡航线经营权（以下简称经营权）的取得（含转让、延续）实行经营许可制度。
> 公共汽车、电车线路经营权授予期限为7年，轮渡航线经营权授予期限为10年。

[第 16 条 · 经营许可及期限 · 查看 Lean 形式化](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可及期限。公共汽车、电车线路和轮渡航线经营权取得、转让和延续均实行许可，初次授予期限分别按线路类别计算。 -/
inductive TransitRoute where
  | bus | tram | ferry

inductive Acquisition where
  | grant | transfer | renewal

def grantYears : TransitRoute → Nat
  | .bus | .tram => 7
  | .ferry => 10

def permittedAcquisition (route : TransitRoute) (mode : Acquisition)
    (licensed : Prop) (years : Nat) : Prop :=
  licensed ∧ (mode = .grant → years = grantYears route)

theorem initialGrantRequirements (route : TransitRoute) (licensed : Prop) (years : Nat)
    (h : permittedAcquisition route .grant licensed years) :
    licensed ∧ years = grantYears route :=
  ⟨h.1, h.2 rfl⟩

example : permittedAcquisition .ferry .grant True 10 := ⟨trivial, fun _ => rfl⟩
example : ¬ permittedAcquisition .bus .grant True 10 := by
  intro h
  have heq : (10 : Nat) = 7 := h.2 rfl
  cases heq
example : ¬ permittedAcquisition .tram .renewal False 7 := fun h => h.1
```

</details>

> 第六十二条　单位和个人违反本条例规定，有下列情形之一的，由交通运输行政主管部门责令改正，处以200元罚款：
> （一）损坏、侵占公共汽车、电车和轮渡船客运服务设施的；
> （二）覆盖、涂改公共汽车或者电车站牌、标志牌、客运交通标志的。
> 违反本条前款（一）项规定造成损失的，应当承担赔偿责任。

[第 62 条 · 客运设施与标志违法责任 · 查看 Lean 形式化](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运设施与标志违法责任。损坏、侵占客运服务设施或覆盖、涂改规定标志的，交通运输行政主管部门责令改正并罚款200元。第一项行为造成损失的另有赔偿责任。 -/
def serviceViolation (facilityAct signAct : Bool) : Bool :=
  facilityAct || signAct

def serviceFine (facilityAct signAct : Bool) : Nat :=
  if serviceViolation facilityAct signAct then 200 else 0

def compensationRequired (facilityAct causedLoss : Bool) : Bool :=
  facilityAct && causedLoss

theorem facilityLossConsequences (facilityAct signAct causedLoss : Bool)
    (hf : facilityAct = true) (hl : causedLoss = true) :
    serviceViolation facilityAct signAct = true ∧
    serviceFine facilityAct signAct = 200 ∧
    compensationRequired facilityAct causedLoss = true := by
  simp [serviceViolation, serviceFine, compensationRequired, hf, hl]

example : serviceFine false true = 200 := rfl
example : compensationRequired false true = false := rfl
example : serviceFine false false = 0 := rfl
```

</details>

### [哈尔滨市城市居民居住环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731)

国家库快照版本 4028abcc612777930161287aa22b3731。

> 第一条　为保护和改善城市居民居住环境，防治污染，保障人体健康，根据《中华人民共和国环境保护法》和《黑龙江省环境保护条例》等法律、法规规定，结合我市情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](哈尔滨市城市居民居住环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def residentialStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem residentialStatedPurposePositive : residentialStatedPurpose 2 = true := by decide

example : residentialStatedPurpose 2 = true := by decide
example : residentialStatedPurpose 3 = false := by decide
```

</details>

> 第十五条　居民居住区内的锅炉及其除尘设施应当及时维修，除尘器应当配备密闭收灰装置，及时除灰，保证正常有效运行。
> 锅炉司炉人员应当经过环保知识培训，遵守操作规程，不得违章操作。

[第 15 条 · 司炉人员环保培训 · 查看 Lean 形式化](哈尔滨市城市居民居住环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司炉人员环保培训。居民居住区内的锅炉司炉人员应经过环保知识培训。 -/
def operatorTrainingRequired (isBoilerOperator inResidentialArea : Bool) : Bool :=
  isBoilerOperator && inResidentialArea

theorem operatorTrainingRequiredPositive : operatorTrainingRequired true true = true := by decide

example : operatorTrainingRequired true true = true := by decide
example : operatorTrainingRequired true false = false := by decide
```

</details>

> 第二十一条　在居民居住区内二十二时至次日六时，下列活动应当停止使用音响或者产生噪声的设备：
> (一)文化娱乐、饮食服务业的经营活动；
> (二)在已竣工交付使用的房屋进行装修或者其他室内娱乐活动；
> (三)露天娱乐等活动；
> (四)工程施工、工程拆除，但抢险、抢修作业和因生产工艺上的特殊要求必须连续作业的除外。

[第 21 条 · 居民居住区夜间设备限用 · 查看 Lean 形式化](哈尔滨市城市居民居住环境保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民居住区夜间设备限用。使用当日分钟数。二十二时起至次日六时前，列举的活动须停止使用产生噪声的设备，施工或拆除满足法定例外的除外。 -/
def nightNoiseEquipmentMustStop (minute : Nat) (inResidentialArea listedActivity constructionWithException : Bool) : Bool :=
  inResidentialArea && listedActivity && !constructionWithException && decide (minute < 1440 ∧ (1320 ≤ minute ∨ minute < 360))

theorem nightNoiseEquipmentMustStopPositive : nightNoiseEquipmentMustStop 1320 true true false = true := by decide

example : nightNoiseEquipmentMustStop 1320 true true false = true := by decide
example : nightNoiseEquipmentMustStop 360 true true false = false := by decide
```

</details>

> 第二十四条　建设单位在销售住宅楼、商住综合楼和居民居住区内的其他房屋时，应当在商品房买卖合同中告知购房者本条例禁止开办的项目。
> 工商、住房保障和房产管理部门应当将本条例禁止开办的项目纳入商品房买卖合同示范文本。

[第 24 条 · 销售时合同告知 · 查看 Lean 形式化](哈尔滨市城市居民居住环境保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售时合同告知。建设单位销售规定的房屋时，应当在商品房买卖合同中告知购房者本条例禁止开办的项目。 -/
def buyerDisclosureCompliant (coveredSale disclosedInContract : Bool) : Bool :=
  !coveredSale || disclosedInContract

theorem buyerDisclosureCompliantPositive : buyerDisclosureCompliant true true = true := by decide

example : buyerDisclosureCompliant true true = true := by decide
example : buyerDisclosureCompliant true false = false := by decide
```

</details>

> 第三十八条　违反本条例第十九条第一款规定，开办禁止开办的项目的,环保部门可以依法查封财物、场所、设施或者扣押财物；违反本条例第十九条第二款规定，逾期未采取防治措施或者采取防治措施后仍造成环境污染的，由市、区、县（市）人民政府责令停业、搬迁；环保部门可以处以五千元以上五万元以下罚款

[第 38 条 · 第二款违规的环保罚款幅度 · 查看 Lean 形式化](哈尔滨市城市居民居住环境保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款违规的环保罚款幅度。对第十九条第二款所列逾期不防治或防治后仍污染的情形，环保部门可罚五千元至五万元。 -/
def pollutionFineWithinRange (overdueWithoutMeasures stillPollutingAfterMeasures : Bool) (amount : Nat) : Bool :=
  (overdueWithoutMeasures || stillPollutingAfterMeasures) && decide (5000 ≤ amount ∧ amount ≤ 50000)

theorem pollutionFineWithinRangePositive : pollutionFineWithinRange false true 50000 = true := by decide

example : pollutionFineWithinRange false true 50000 = true := by decide
example : pollutionFineWithinRange true false 50001 = false := by decide
```

</details>

### [哈尔滨市城市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第二十条　城市排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
> （一）排水重力流管网外缘两侧各三米以内、压力流管网外缘两侧各五米以内；
> （二）排水泵站泵房边缘以外三十米以内；
> （三）出水口、泄水口和起调蓄功能的人工或者天然水泡边缘以外十米以内；
> （四）检查井、雨水井边缘以外三米以内。
> 在安全防护区范围内，有关单位从事爆破、钻探、打桩、顶进、挖掘、取土等可能影响城市排水设施安全的活动的，应当与城市排水设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施。

[第 20 条 · 全文的距离和协商义务 · 查看 Lean 形式化](哈尔滨市城市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文的距离和协商义务。保护区距离依设施类别分别为3、5、30、10及3米。区内活动可能影响设施安全时应共同制订保护方案并采取措施。 -/
inductive DrainSite20 where
  | gravityNetwork | pressureNetwork | pumpRoom | outletOrRetention | inspectionOrRainWell
def protectionWidth20 : DrainSite20 → Nat
  | .gravityNetwork | .inspectionOrRainWell => 3
  | .pressureNetwork => 5
  | .pumpRoom => 30
  | .outletOrRetention => 10
def protectedDistance20 (site : DrainSite20) (distance : Nat) : Bool :=
  decide (distance ≤ protectionWidth20 site)
def protectionPlanRequired20 (inProtectedArea mayAffectFacility : Bool) : Bool :=
  inProtectedArea && mayAffectFacility
theorem pressureBoundary20 : protectedDistance20 .pressureNetwork 5 = true := by decide
example : protectedDistance20 .pressureNetwork 6 = false := by decide
example : protectedDistance20 .pumpRoom 30 = true := by decide
example : protectedDistance20 .outletOrRetention 11 = false := by decide
example : protectionPlanRequired20 true true = true := rfl
example : protectionPlanRequired20 true false = false := rfl
```

</details>

### [哈尔滨市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第五十一条　经批准砍伐树木的，每伐一株，应当补栽五株以上同类型树木，第五十条第三款第四项的情形，申请人还应当向树木保护管理责任人缴纳树木赔偿费。

[第 51 条 · 批准砍伐后的补栽与赔偿 · 查看 Lean 形式化](哈尔滨市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准砍伐后的补栽与赔偿。每株获准砍伐的树木至少补栽五株同类型树木。属于第五十条第三款第四项的，另向树木保护管理责任人缴纳赔偿费。 -/
def fellingCompliance (felled replantedSameType : Nat)
    (approved coveredCase paidResponsibleParty : Prop) : Prop :=
  approved → (5 * felled ≤ replantedSameType ∧ (coveredCase → paidResponsibleParty))

theorem coveredFellingRequiresBoth (felled replantedSameType : Nat)
    (approved coveredCase paidResponsibleParty : Prop)
    (h : fellingCompliance felled replantedSameType approved coveredCase paidResponsibleParty)
    (ha : approved) (hc : coveredCase) :
    5 * felled ≤ replantedSameType ∧ paidResponsibleParty :=
  ⟨(h ha).1, (h ha).2 hc⟩

example : fellingCompliance 2 10 True False False := fun _ => ⟨by decide, False.elim⟩
example : ¬ fellingCompliance 2 9 True False True := by
  intro h
  exact (by decide : ¬ 5 * 2 ≤ 9) (h trivial).1
example : ¬ fellingCompliance 2 10 True True False := fun h => (h trivial).2 trivial
```

</details>

### [哈尔滨市城市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e)

索引公布日 2023-07-10，施行日 2023-10-01。

> 第二十一条　在城市轨道交通特别保护区内，除下列工程外，不得进行其他与城市轨道交通工程无关的建设活动：
> 市政、交通、环卫、园林、水务、国防、人防等必要工程；
> 特别保护区划定前已经取得规划许可的建设工程；
> （三）已有建筑物、构筑物的改建、扩建、加固、维修、拆除工程。

[第 21 条 · 城市轨道交通特别保护区内的建设活动 · 查看 Lean 形式化](哈尔滨市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市轨道交通特别保护区内的建设活动。与轨道交通无关的建设活动一般禁止，条文列举必要工程、划区前已取得规划许可的建设工程及既有建构筑物工程。 -/
def constructionBarred (inProtectionZone railRelated listedNecessary
    priorPlanningPermit existingStructureWork : Bool) : Bool :=
  inProtectionZone && !railRelated &&
    !(listedNecessary || priorPlanningPermit || existingStructureWork)

theorem priorPlanningPermitExcludesProhibition (necessary existing : Bool) :
    constructionBarred true false necessary true existing = false := by
  cases necessary <;> rfl

example : constructionBarred true false false false false = true := rfl
example : constructionBarred true false false true false = false := rfl
```

</details>

> 第四十六条　除本条例第四十四条、第四十五条规定情形外，城市轨道交通经营单位需要暂停城市轨道交通运营、缩短运营时间的应当报请市人民政府批准。

[第 46 条 · 城市轨道交通经营单位暂停运营或缩短运营时间 · 查看 Lean 形式化](哈尔滨市城市轨道交通管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市轨道交通经营单位暂停运营或缩短运营时间。除第四十四条、第四十五条规定情形外，应当报请市人民政府批准。 -/
def mustSeekMunicipalApproval (suspending reducingHours article44 article45 : Bool) : Bool :=
  (suspending || reducingHours) && !(article44 || article45)

theorem ordinarySuspensionRequiresMunicipalApproval (reducingHours : Bool) :
    mustSeekMunicipalApproval true reducingHours false false = true := rfl

example : mustSeekMunicipalApproval false true false false = true := rfl
example : mustSeekMunicipalApproval true false false true = false := rfl
```

</details>

### [哈尔滨市城市道路机动车停车泊位管理规定](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b)

索引公布日 2022-12-27，施行日 2023-03-01。

> 第六条　下列区域禁止施划道路停车泊位：
> （一）快速路和主干路的主道；
> （二）双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道；
> （三）不能保证预留三米以上通道的人行道；
> （四）消防通道、盲道、无障碍坡道；
> （五）燃气、电缆等地下管线工作井周边一点五米以内的区域；
> （六）法律、法规和行业标准规定禁止施划的其他区域。

[第 6 条 · 机动车车行道与人行道的宽度限制 · 查看 Lean 形式化](哈尔滨市城市道路机动车停车泊位管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车车行道与人行道的宽度限制。双向车行道不足八米、单向车行道不足六米、人行道不能保留至少三米时禁止施划。宽度按厘米计。 -/
inductive WidthContext where
  | twoWayCarriageway | oneWayCarriageway | sidewalkClearance

def widthLimit : WidthContext → Nat
  | .twoWayCarriageway => 800
  | .oneWayCarriageway => 600
  | .sidewalkClearance => 300

def widthProhibitsMarking (context : WidthContext) (widthCm : Nat) : Prop :=
  widthCm < widthLimit context

theorem narrowSegmentProhibitsMarking (context : WidthContext) (widthCm : Nat)
    (hWidth : widthCm < 300) : widthProhibitsMarking context widthCm := by
  have hLimit : 300 ≤ widthLimit context := by
    cases context <;> decide
  exact Nat.lt_of_lt_of_le hWidth hLimit

example : widthProhibitsMarking .twoWayCarriageway 799 := by
  unfold widthProhibitsMarking widthLimit
  decide

example : ¬ widthProhibitsMarking .sidewalkClearance 300 := by
  unfold widthProhibitsMarking widthLimit
  decide
```

</details>

> 第十条　居民区周边道路在不影响通行的条件下应当施划二十四小时免费停车泊位。
> 对于不能施划二十四小时免费停车泊位的居民区周边道路，具备夜间、节假日等时段性停车条件的，市公安机关交通管理部门可以设置限时段道路停车泊位。
> 大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段可以施划收费道路停车泊位。

[第 10 条 · 居民区周边道路的停车泊位 · 查看 Lean 形式化](哈尔滨市城市道路机动车停车泊位管理规定.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民区周边道路的停车泊位。不影响通行时应施划全天免费泊位。不能施划全天免费泊位但具备时段停车条件时，交管部门可以设置限时段泊位。 -/
def mustMarkAllDayFree (nearResidential passageUnaffected : Bool) : Bool :=
  nearResidential && passageUnaffected

def maySetTimedResidential (nearResidential allDayFeasible timedConditions : Bool) : Bool :=
  nearResidential && !allDayFeasible && timedConditions

theorem residentialParkingBranches (nearResidential passageUnaffected allDayFeasible
    timedConditions : Bool) (hResidential : nearResidential = true) :
    (passageUnaffected = true → mustMarkAllDayFree nearResidential passageUnaffected = true) ∧
    (allDayFeasible = false → timedConditions = true →
      maySetTimedResidential nearResidential allDayFeasible timedConditions = true) := by
  constructor
  · intro hPassage
    simp [mustMarkAllDayFree, hResidential, hPassage]
  · intro hAllDay hTimed
    simp [maySetTimedResidential, hResidential, hAllDay, hTimed]

example : mustMarkAllDayFree true true = true := by decide
example : mustMarkAllDayFree true false = false := by decide
example : maySetTimedResidential true false true = true := by decide
example : maySetTimedResidential true true true = false := by decide
```

</details>

> 第十六条　道路停车泊位禁止停放装载易燃、易爆、有毒、有害等危险物品的机动车。

[第 16 条 · 路内机动车泊位禁停范围 · 查看 Lean 形式化](哈尔滨市城市道路机动车停车泊位管理规定.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路内机动车泊位禁停范围。道路停车泊位禁止停放装载所列危险物品的机动车 -/
def hazardousCargoRoadParkingBan (roadParkingSpace motorVehicle loadedWithListedDangerousGoods : Bool) : Bool :=
  roadParkingSpace && motorVehicle && loadedWithListedDangerousGoods

theorem hazardousCargoRoadParkingBanBoundary :
    hazardousCargoRoadParkingBan true true true = true ∧ hazardousCargoRoadParkingBan true true false = false := by decide

example : hazardousCargoRoadParkingBan true true true = true := by decide
example : hazardousCargoRoadParkingBan true true false = false := by decide
```

</details>

> 第十八条　道路停车泊位有下列情形之一需要暂停使用的，市公安机关交通管理部门可以决定暂停使用：
> （一）冬季道路清雪；
> （二）紧急疏导交通；
> （三）经批准的大型群众性活动；
> （四）其他依法需要暂停使用的情形。
> 除突发情况外需要暂停使用道路停车泊位的，市公安机关交通管理部门应当提前予以公告。

[第 18 条 · 交管部门暂停道路停车泊位使用及公告 · 查看 Lean 形式化](哈尔滨市城市道路机动车停车泊位管理规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交管部门暂停道路停车泊位使用及公告。冬季清雪、紧急疏导交通、经批准的大型群众性活动或其他法定事由下，确需暂停时可以暂停。需要暂停且非突发时应提前公告。 -/
def maySuspendRoadBays (needed snow emergencyTraffic approvedLargeEvent otherLegalGround : Bool) :
    Bool :=
  needed && (snow || emergencyTraffic || approvedLargeEvent || otherLegalGround)

def mustAnnounceSuspensionInAdvance (needed sudden : Bool) : Bool :=
  needed && !sudden

theorem approvedEventSuspensionAndNotice (needed snow emergencyTraffic approvedLargeEvent
    otherLegalGround sudden : Bool) (hNeed : needed = true)
    (hEvent : approvedLargeEvent = true) (hSudden : sudden = false) :
    maySuspendRoadBays needed snow emergencyTraffic approvedLargeEvent otherLegalGround = true ∧
    mustAnnounceSuspensionInAdvance needed sudden = true := by
  simp [maySuspendRoadBays, mustAnnounceSuspensionInAdvance, hNeed, hEvent, hSudden]

example : maySuspendRoadBays true false false true false = true := by decide
example : maySuspendRoadBays true false false false false = false := by decide
example : mustAnnounceSuspensionInAdvance true false = true := by decide
example : mustAnnounceSuspensionInAdvance true true = false := by decide
```

</details>

### [哈尔滨市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第三十三条　经批准占用、挖掘城市道路的，除非经营性的公益设施免交城市道路占用费外，应当按照规定的标准，向城管部门缴纳城市道路占用费和城市道路挖掘修复费。
> 对未按照规定缴纳城市道路占用费、挖道修复费的，限期补缴，逾期未补缴的，按日加收百分之一的滞纳金。拒不交纳的，城管部门可以依法申请人民法院强制执行。

[第 33 条 · 经批准占用城市道路并涉及城市道路占用费 · 查看 Lean 形式化](哈尔滨市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准占用城市道路并涉及城市道路占用费。非经营性的公益设施免交城市道路占用费，其余经批准占用情形按规定缴费。 -/
def owesOccupancyFee (approved nonprofit publicFacility : Bool) : Bool :=
  approved && !(nonprofit && publicFacility)

theorem noncommercialPublicFacilityExempt (approved : Bool) :
    owesOccupancyFee approved true true = false := by
  cases approved <;> rfl

example : owesOccupancyFee true false true = true := rfl
example : owesOccupancyFee true true true = false := rfl
```

</details>

> 第三十八条　下列情形城管部门不得批准临时占用城市道路：
> （一）占用快速路、主干路和距主干路道路红线十米以内设置除公益设施以外经营性设施的；
> （二）占压盲道、地下管线检查井的；
> （三）占道设施预留人行通道宽度少于1.5米的；
> （四）占道设施高度与周围建筑物门窗间距少于1：1.5比例的；
> （五）建设永久性围挡设施的；
> （六）搭建门斗、阳台的；
> （七）其他不得占用行为。

[第 38 条 · 拟批准临时占用的城市道路中占道设施预留的人行通道 · 查看 Lean 形式化](哈尔滨市城市道路管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟批准临时占用的城市道路中占道设施预留的人行通道。预留人行通道宽度少于一点五米时，城管部门不得批准。 -/
def barredByPedestrianWidth (widthCm : Nat) : Prop := widthCm < 150

theorem narrowPassageBarsApproval (widthCm : Nat) (narrow : widthCm < 150) :
    barredByPedestrianWidth widthCm := narrow

example : barredByPedestrianWidth 149 := by unfold barredByPedestrianWidth; decide
example : ¬ barredByPedestrianWidth 150 := by unfold barredByPedestrianWidth; decide
```

</details>

> 第四十三条　需要挖掘城市道路的单位应当向市城管部门申报挖掘城市道路年度计划。除特殊情况外，未纳入挖掘城市道路年度计划的，不得挖掘城市道路。
> 市城管部门应当根据申报单位提出的挖掘城市道路年度计划，会同住房和城乡建设、自然资源和规划、公安交通等主管部门共同研究编制挖掘城市道路计划。各有关主管部门和挖道单位，应当严格执行挖掘城市道路计划。

[第 43 条 · 城市道路挖掘年度计划 · 查看 Lean 形式化](哈尔滨市城市道路管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路挖掘年度计划。除特殊情况外，未纳入年度计划的不得挖掘。 -/
def excavationBarredByPlan (inAnnualPlan specialCircumstances : Bool) : Bool :=
  !(inAnnualPlan || specialCircumstances)

theorem unplannedOrdinaryExcavationBarred :
    excavationBarredByPlan false false = true := rfl

example : excavationBarredByPlan false false = true := rfl
example : excavationBarredByPlan false true = false := rfl
```

</details>

### [哈尔滨市城市道路限制交通若干规定](https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa)

索引公布日 2023-06-30，施行日 2023-06-30。

> 第三条　本规定所称限制交通，是指市公安交通管理部门依法对机动车、非机动车、行人采取的疏导、限制通行、禁止通行等交通管理措施。

[第 3 条 · 限制交通的定义 · 查看 Lean 形式化](哈尔滨市城市道路限制交通若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制交通的定义。市公安交通管理部门依法对机动车、非机动车和行人采取疏导、限制通行、禁止通行等措施。 -/
inductive TrafficSubject where
  | motorVehicle | nonMotorVehicle | pedestrian | outsideListedSubjects

inductive TrafficAction where
  | diversion | restrictedPassage | prohibitedPassage | otherTrafficMeasure

def countsAsTrafficRestriction (subject : TrafficSubject) (action : TrafficAction)
    (cityTrafficPolice lawful comparableMeasure : Bool) : Bool :=
  cityTrafficPolice && lawful &&
    (match subject with | .outsideListedSubjects => false | _ => true) &&
    (match action with | .otherTrafficMeasure => comparableMeasure | _ => true)

theorem nonMotorPassageRestriction :
    countsAsTrafficRestriction .nonMotorVehicle .restrictedPassage true true false = true := rfl

example : countsAsTrafficRestriction .pedestrian .diversion true true false = true := by decide
example : countsAsTrafficRestriction .motorVehicle .prohibitedPassage true false false = false := by decide
```

</details>

### [哈尔滨市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb)

国家库快照版本 4028abcc612777930161281c8f585dbb。

> 第四条　市、区、县（市）妇女儿童工作委员会是同级人民政府的妇女权益保障机构，负责组织、协调、指导、督促有关部门、单位在职责范围内做好妇女权益保障工作。

[第 4 条 · 妇女权益保障机构的层级和职责 · 查看 Lean 形式化](哈尔滨市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妇女权益保障机构的层级和职责。市、区、县（市）妇女儿童工作委员会在同级人民政府承担组织、协调、指导和督促职责。 -/
inductive GovernmentLevel where
  | municipal | district | countyLevel
  deriving DecidableEq

inductive RightsCommitteeFunction where
  | organize | coordinate | guide | supervise

def coversRightsWork (committee government : GovernmentLevel) (withinDepartmentMandate : Bool) :
    List RightsCommitteeFunction :=
  if committee = government ∧ withinDepartmentMandate = true then
    [.organize, .coordinate, .guide, .supervise]
  else []

theorem districtCommitteeMatchesDistrictGovernment :
    (coversRightsWork .district .district true).length = 4 := rfl

example : (coversRightsWork .municipal .municipal true).length = 4 := by decide
example : (coversRightsWork .district .countyLevel true).length = 0 := by decide
```

</details>

> 第二十七条　家庭暴力受害妇女要求提供受害情况证明的，公安机关、社区居民委员会、村民委员会、当事人所在单位、医疗机构等应当及时为其提供。

[第 27 条 · 受害情况证明的提供 · 查看 Lean 形式化](哈尔滨市妇女权益保障条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受害情况证明的提供。家庭暴力受害妇女提出证明请求时，条文列举的机构等应及时提供证明。 -/
inductive ProofProvider where
  | police | residentsCommittee | villagersCommittee | employer | medicalInstitution | other

def timelyProofRequired (womanVictim requested : Bool) (provider : ProofProvider)
    (otherCoveredProvider : Bool) : Bool :=
  womanVictim && requested &&
    (match provider with | .other => otherCoveredProvider | _ => true)

theorem communityCommitteeMustRespond :
    timelyProofRequired true true .residentsCommittee false = true := rfl

example : timelyProofRequired true true .medicalInstitution false = true := by decide
example : timelyProofRequired true false .police false = false := by decide
```

</details>

### [哈尔滨市学校食品安全管理规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148)

索引公布日 2019-07-01，施行日 2019-08-25。

> 第十七条　学校食堂、配餐单位使用的接触直接入口食品的餐用具，应当符合食品安全国家标准或者有关规定，使用前应当洗净、消毒，并存放在专用密闭保洁设施内备用。

[第 17 条 · 接触直接入口食品的餐用具 · 查看 Lean 形式化](哈尔滨市学校食品安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接触直接入口食品的餐用具。学校食堂和配餐单位的相关餐用具须符合国家食品安全标准或有关规定，并落实使用前洗净、消毒及专用密闭存放要求 -/
def meetsUtensilRequirements (meetsNationalStandards meetsRelevantRules
    cleaned disinfected storedInDedicatedClosedFacility : Bool) : Bool :=
  (meetsNationalStandards || meetsRelevantRules) &&
    cleaned && disinfected && storedInDedicatedClosedFacility

theorem compliantUtensilRequiresProtectedStorage
    (national relevant cleaned disinfected stored : Bool)
    (compliant : meetsUtensilRequirements national relevant cleaned disinfected stored = true) :
    stored = true := by
  cases stored
  · simp [meetsUtensilRequirements] at compliant
  · rfl

example : meetsUtensilRequirements false true true true true = true := by decide
example : meetsUtensilRequirements true false true true false = false := by decide
example : meetsUtensilRequirements true false true false true = false := by decide
```

</details>

### [哈尔滨市学生身心健康促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76)

索引公布日 2025-09-26，施行日 2025-11-01。

> 第七条　学校和家庭共同担负促进学生身心健康的责任，互相配合引导学生思想道德素质、科学文化素质和身心健康素质协调发展，保障和促进学生健康成长。

[第 7 条 · 学校与家庭共同责任 · 查看 Lean 形式化](哈尔滨市学生身心健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与家庭共同责任。学校与家庭共同承担促进责任并相互配合，指导涵盖三类素质。 -/
inductive Dimension where
  | moral | scientificAndCultural | physicalAndMental
  deriving DecidableEq

def coordinatingParties (dimension : Dimension) : List String :=
  if dimension ∈ [Dimension.moral, .scientificAndCultural, .physicalAndMental] then
    ["学校", "家庭"]
  else []

theorem schoolAndFamilyGuideAllListedDimensions (dimension : Dimension) :
    coordinatingParties dimension = ["学校", "家庭"] := by
  cases dimension <;> decide

example : "家庭" ∈ coordinatingParties .moral := by decide
example : coordinatingParties .scientificAndCultural ≠ ["学校"] := by decide
```

</details>

### [哈尔滨市应用散装水泥和预拌混凝土管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第十一条　市区以及县（市）建制镇内禁止在建设工程施工现场搅拌混凝土,但法规规定可以现场搅拌的情形除外。

[第 11 条 · 规定区域的施工现场 · 查看 Lean 形式化](哈尔滨市应用散装水泥和预拌混凝土管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定区域的施工现场。市区及县（市）建制镇原则上禁止现场搅拌混凝土，符合依法允许现场搅拌的情形除外 -/
def onSiteMixingProhibited (inUrbanDistrict inEstablishedCountyTown
    statutoryException : Bool) : Bool :=
  (inUrbanDistrict || inEstablishedCountyTown) && !statutoryException

theorem coveredSiteBanIffNoException (urban town exception : Bool)
    (covered : (urban || town) = true) :
    onSiteMixingProhibited urban town exception = true ↔ exception = false := by
  unfold onSiteMixingProhibited
  rw [covered]
  cases exception <;> decide

example : onSiteMixingProhibited false true false = true := by decide
example : onSiteMixingProhibited true false true = false := by decide
example : onSiteMixingProhibited false false false = false := by decide
```

</details>

### [哈尔滨市房地产经纪管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041)

索引公布日 2021-11-03，施行日 2022-01-01。

> 第四十六条　本条例所称存量房，是指已取得房屋权属证书的房屋，但房地产开发企业办理首次登记的房屋除外。

[第 46 条 · 存量房定义和首次登记例外 · 查看 Lean 形式化](哈尔滨市房地产经纪管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 存量房定义和首次登记例外。有房屋权属证书的房屋纳入，开发企业办理首次登记的房屋除外 -/
def existingHomeScope (house hasTitleCertificate firstRegisteredByRealEstateDeveloper : Bool) : Bool :=
  house && hasTitleCertificate && !firstRegisteredByRealEstateDeveloper

theorem existingHomeScopeBoundary :
    existingHomeScope true true false = true ∧ existingHomeScope true true true = false := by decide

example : existingHomeScope true true false = true := by decide
example : existingHomeScope true true true = false := by decide
```

</details>

### [哈尔滨市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b)

索引公布日 2021-06-28，施行日 2021-09-01。

> 第七条　任何组织和个人发现有危害房屋使用安全的行为，有权进行投诉、举报。
> 区县（市）住房和城乡建设主管部门应当向社会公布投诉、举报电话，及时调查处理投诉、举报案件，将处理情况反馈投诉、举报人，并为其保密。
> 房屋使用安全责任

[第 7 条 · 投诉、举报受理 · 查看 Lean 形式化](哈尔滨市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉、举报受理。区县（市）住建主管部门处理投诉、举报案件时，应及时调查处理、反馈处理情况并保护投诉举报人信息。 -/
def complaintHandlingComplete (prompt handlingFeedback confidentiality : Bool) : Bool :=
  prompt && handlingFeedback && confidentiality

theorem noConfidentialityFailsComplaintHandling (prompt handlingFeedback : Bool) :
    complaintHandlingComplete prompt handlingFeedback false = false := by
  cases prompt <;> cases handlingFeedback <;> rfl

example : complaintHandlingComplete true true true = true := rfl
example : complaintHandlingComplete true true false = false := rfl
```

</details>

> 第十一条　房屋出租、出借时，房屋使用人应当按照约定和有关规定合理、审慎使用房屋，不得擅自改变房屋结构和使用性质，发现房屋存在安全隐患的，立即告知房屋使用安全责任人。

[第 11 条 · 房屋出租、出借 · 查看 Lean 形式化](哈尔滨市房屋使用安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋出租、出借。出租或出借房屋的使用人发现安全隐患的，应立即告知房屋使用安全责任人。 -/
def immediateNoticeRequired (rented lent hazardDiscovered : Bool) : Bool :=
  (rented || lent) && hazardDiscovered

theorem rentalAndDiscoveredHazardRequireNotice (lent : Bool) :
    immediateNoticeRequired true lent true = true := rfl

example : immediateNoticeRequired false true true = true := rfl
example : immediateNoticeRequired true false false = false := rfl
```

</details>

> 第十八条　区县（市）住房和城乡建设主管部门接到报告后，应当及时到现场调查，对违法变动房屋建筑主体或者承重结构的，应当责令立即停止施工，并依法处理。
> 房屋使用安全责任人和施工人员以及有关组织和个人，不得拒绝、阻挠住房和城乡建设主管部门依法对房屋装饰装修行为实施监督检查。
> 房屋安全鉴定与危险房屋治理

[第 18 条 · 装修违法变动的现场处理 · 查看 Lean 形式化](哈尔滨市房屋使用安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修违法变动的现场处理。区县（市）住建主管部门接到报告后应及时到现场调查，确认违法变动建筑主体或承重结构时，应责令立即停止施工并依法处理。 -/
def stopOrderRequired (reportReceived illegalMainStructure illegalLoadBearing : Bool) : Bool :=
  reportReceived && (illegalMainStructure || illegalLoadBearing)

theorem illegalLoadBearingAlterationRequiresStop (illegalMainStructure : Bool) :
    stopOrderRequired true illegalMainStructure true = true := by
  cases illegalMainStructure <;> rfl

example : stopOrderRequired true true false = true := rfl
example : stopOrderRequired true false false = false := rfl
```

</details>

### [哈尔滨市技术市场条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第一条　为维护技术市场秩序，保障技术交易当事人合法权益，促进技术进步和经济发展，根据有关法律、法规，结合本市情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](哈尔滨市技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def technicalMarketStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem technicalMarketStatedPurposePositive : technicalMarketStatedPurpose 2 = true := by decide

example : technicalMarketStatedPurpose 2 = true := by decide
example : technicalMarketStatedPurpose 3 = false := by decide
```

</details>

> 第十二条　自然人、法人和其他组织设立技术贸易机构，应当有明确的专业技术领域和与其相适应的专业技术人员；有与业务范围相适应的场所、设施和独立支配的资金。

[第 12 条 · 设立技术贸易机构的条件 · 查看 Lean 形式化](哈尔滨市技术市场条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立技术贸易机构的条件。机构须有明确技术领域、适配的技术人员和配套场所设施及可独立支配的资金。 -/
def technicalTradeInstitutionConditions (definedField qualifiedPersonnel suitablePremises suitableFacilities independentlyControlledFunds : Bool) : Bool :=
  definedField && qualifiedPersonnel && suitablePremises && suitableFacilities && independentlyControlledFunds

theorem technicalTradeInstitutionConditionsPositive : technicalTradeInstitutionConditions true true true true true = true := by decide

example : technicalTradeInstitutionConditions true true true true true = true := by decide
example : technicalTradeInstitutionConditions true true true true false = false := by decide
```

</details>

> 第二十二条　市科学技术行政部门设立的技术合同认定登记机构，具体负责技术合同的认定登记工作。

[第 22 条 · 技术合同认定登记机构 · 查看 Lean 形式化](哈尔滨市技术市场条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术合同认定登记机构。由市科技行政部门设立的技术合同认定登记机构负责认定登记。 -/
def municipalContractRegistrationAssigned (registrationBody establishedByMunicipalScienceAuthority : Bool) : Bool :=
  registrationBody && establishedByMunicipalScienceAuthority

theorem municipalContractRegistrationAssignedPositive : municipalContractRegistrationAssigned true true = true := by decide

example : municipalContractRegistrationAssigned true true = true := by decide
example : municipalContractRegistrationAssigned true false = false := by decide
```

</details>

> 第三十二条　违反本条例规定技术交易会的举办者作虚假宣传的，由县级以上科学技术行政部门予以警告；通过虚假宣传非法牟利的，没收违法所得，可以按照违法所得1倍以上3倍以下处以罚款。给当事人造成损失的，依法承担民事责任。

[第 32 条 · 虚假宣传非法获利的罚款 · 查看 Lean 形式化](哈尔滨市技术市场条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假宣传非法获利的罚款。技术交易会举办者通过虚假宣传非法获利的，裁量罚款为违法所得的一至三倍。 -/
def tradeFairFineWithinRange (falsePublicity illicitGain : Bool) (proceeds amount : Nat) : Bool :=
  falsePublicity && illicitGain && decide (proceeds ≤ amount ∧ amount ≤ 3 * proceeds)

theorem tradeFairFineWithinRangePositive : tradeFairFineWithinRange true true 100 300 = true := by decide

example : tradeFairFineWithinRange true true 100 300 = true := by decide
example : tradeFairFineWithinRange true true 100 301 = false := by decide
```

</details>

### [哈尔滨市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189)

索引公布日 2019-12-24，施行日 2020-03-01。

> 第十七条　鼓励公民无偿献血、依法捐献造血干细胞或者人体器官（组织）、遗体。
> 无偿献血者及其配偶、直系亲属临床用血依法享有优惠待遇。

[第 17 条 · 临床用血优惠待遇的人员范围 · 查看 Lean 形式化](哈尔滨市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血优惠待遇的人员范围。无偿献血者本人及其配偶、直系亲属属于依法享有临床用血优惠待遇的人员范围 -/
inductive RelationToDonor where
  | self | spouse | directRelative | other
  deriving DecidableEq

def inClinicalBloodPreferenceGroup (donorGaveUnpaid : Bool)
    (relation : RelationToDonor) : Bool :=
  donorGaveUnpaid && (relation != .other)

theorem unpaidDonorsSpouseCoveredAndOtherExcluded :
    inClinicalBloodPreferenceGroup true .spouse = true ∧
      inClinicalBloodPreferenceGroup true .other = false := by decide

example : inClinicalBloodPreferenceGroup true .directRelative = true := by decide
example : inClinicalBloodPreferenceGroup false .self = false := by decide
```

</details>

### [哈尔滨市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第二十三条　市公安机关交通管理部门会同市自然资源和规划等管理部门，在征得权利人同意后，可以利用政府预留土地或者单位、个人待建土地设置临时公共停车场。

[第 23 条 · 利用政府预留土地或待建土地设置临时公共停车场 · 查看 Lean 形式化](哈尔滨市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用政府预留土地或待建土地设置临时公共停车场。市交管部门会同有关部门，经权利人同意，可以在符合条文所列类型的地块设置临时公共停车场。 -/
def maySetTemporaryPublicLot (jointAction consent governmentReserved unitPending individualPending :
    Bool) : Bool :=
  jointAction && consent && (governmentReserved || unitPending || individualPending)

theorem rightHolderConsentRequired (jointAction governmentReserved unitPending individualPending :
    Bool) :
    maySetTemporaryPublicLot jointAction false governmentReserved unitPending individualPending =
      false := by
  simp [maySetTemporaryPublicLot]

example : maySetTemporaryPublicLot true true false true false = true := by decide
example : maySetTemporaryPublicLot true false true false false = false := by decide
```

</details>

> 第三十五条　下列区域或者路段不得施划道路停车泊位：
> （一）消防通道、盲道、无障碍坡道以及检查井上方区域；
> （二）双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道；
> （三）不能保证预留三米以上通道的人行道；
> （四）学校出入口、公共交通站点两侧各十五米范围内；
> （五）法律、法规和国家标准规定不得设置道路停车泊位的区域、路段。

[第 35 条 · 机动车车行道、人行道及学校出入口或公交站点两侧的禁划范围 · 查看 Lean 形式化](哈尔滨市机动车停车场管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车车行道、人行道及学校出入口或公交站点两侧的禁划范围。车行道宽度不足双向八米或单向六米、人行道通道不足三米、学校出入口或公交站点任一侧十五米内，均触发禁止施划。用厘米表示距离，输入的布尔变量标记是否位于相应两侧。 -/
def dimensionalMarkingBan (twoWay oneWay sidewalk besideSchool besideTransit : Bool)
    (carriagewayCm clearanceCm distanceCm : Nat) : Bool :=
  (twoWay && decide (carriagewayCm < 800)) ||
  (oneWay && decide (carriagewayCm < 600)) ||
  (sidewalk && decide (clearanceCm < 300)) ||
  ((besideSchool || besideTransit) && decide (distanceCm ≤ 1500))

theorem nearSchoolOrTransitProhibitsMarking (twoWay oneWay sidewalk besideSchool besideTransit :
    Bool) (carriagewayCm clearanceCm distanceCm : Nat)
    (hSite : (besideSchool || besideTransit) = true) (hDistance : distanceCm ≤ 1500) :
    dimensionalMarkingBan twoWay oneWay sidewalk besideSchool besideTransit carriagewayCm
      clearanceCm distanceCm = true := by
  simp [dimensionalMarkingBan, hSite, hDistance]

example : dimensionalMarkingBan true false true true false 800 300 1500 = true := by decide
example : dimensionalMarkingBan true false true true false 800 300 1501 = false := by decide
```

</details>

### [哈尔滨市档案管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645)

索引公布日 2018-12-27，施行日 2018-12-27。

> 第三条　本条例所称档案，是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保存价值的各种文字、图表、声像等不同形式的历史记录。

[第 3 条 · 历史记录的档案属性 · 查看 Lean 形式化](哈尔滨市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史记录的档案属性。国家机构、社会组织或者个人从事活动直接形成且对国家和社会有保存价值的各种形式的历史记录属于档案。 -/
def qualifiesAsArchive (coveredCreator formedDirectly historical preservationValue : Bool) : Bool :=
  coveredCreator && formedDirectly && historical && preservationValue

theorem indirectRecordExcluded (c h v : Bool) :
    qualifiesAsArchive c false h v = false := by
  simp [qualifiesAsArchive]

example : qualifiesAsArchive true true true true = true := by decide
example : qualifiesAsArchive true true true false = false := by decide
```

</details>

> 第七条　机关、团体、企业事业单位和其他组织在职务活动中形成的应当归档的材料，由本单位的文书或者业务机构工作人员收集、整理，按照规定时限移交本单位的档案工作机构或者档案工作人员集中管理。

[第 7 条 · 职务活动材料的归档 · 查看 Lean 形式化](哈尔滨市档案管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务活动材料的归档。应归档材料由本单位文书或业务机构工作人员收集整理，并按时限移交本单位档案机构或档案工作人员集中管理。 -/
def meetsFilingProcedure (officialActivity mustArchive properCollector organized
    onTime properRecipient centrallyManaged : Bool) : Bool :=
  !(officialActivity && mustArchive) ||
    (properCollector && organized && onTime && properRecipient && centrallyManaged)

theorem lateTransferFails (collector organized recipient managed : Bool) :
    meetsFilingProcedure true true collector organized false recipient managed = false := by
  simp [meetsFilingProcedure]

example : meetsFilingProcedure true true true true true true true = true := by decide
example : meetsFilingProcedure true true true true true false true = false := by decide
```

</details>

> 第二十五条　档案工作人员利用职务便利，篡改、损毁、变造和伪造档案，依照有关规定从重处罚。

[第 25 条 · 档案工作人员的从重处罚情形 · 查看 Lean 形式化](哈尔滨市档案管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案工作人员的从重处罚情形。档案工作人员利用职务便利篡改、损毁、变造或者伪造档案的，依照有关规定从重处罚。 -/
inductive ArchiveMisconduct where
  | tampering | destruction | alteration | forgery | other

def aggravatedArchivePenalty (staff usedOffice : Bool) (conduct : ArchiveMisconduct) : Bool :=
  staff && usedOffice && (match conduct with | .other => false | _ => true)

theorem forgeryUsingOfficeTriggersAggravation :
    aggravatedArchivePenalty true true .forgery = true := rfl

example : aggravatedArchivePenalty true true .destruction = true := by decide
example : aggravatedArchivePenalty true false .tampering = false := by decide
```

</details>

### [哈尔滨市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c)

索引公布日 2020-10-23，施行日 2020-10-23。

> 第一条　为加强殡葬管理，改革丧葬习俗，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合我市情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](哈尔滨市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以加强管理、改革习俗及促进精神文明建设为目的 -/
def funeralPurposes (management reform civilization : Bool) : Bool :=
  management && reform && civilization

theorem funeralPurposes_needCustomReform (management civilization : Bool) :
    funeralPurposes management false civilization = false := by
  simp [funeralPurposes]

example : funeralPurposes true true true = true := by decide
example : funeralPurposes true false true = false := by decide
```

</details>

> 第十条　遗体火化后，提倡不保留骨灰。保留骨灰的，可寄存在殡仪馆骨灰堂或者在公墓、公益性墓地采取以树代墓等多种形式安葬。

[第 10 条 · 保留骨灰的安置方式 · 查看 Lean 形式化](哈尔滨市殡葬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保留骨灰的安置方式。殡仪馆骨灰堂寄存和公墓、公益性墓地安葬为明示方式 -/
inductive AshPlacement
  | funeralHomeColumbarium | publicCemeteryBurial | welfareCemeteryBurial | other

def listedAshPlacement : AshPlacement → Bool
  | .funeralHomeColumbarium | .publicCemeteryBurial | .welfareCemeteryBurial => true
  | .other => false

theorem columbariumDeposit_isListed :
    listedAshPlacement .funeralHomeColumbarium = true := rfl

example : listedAshPlacement .welfareCemeteryBurial = true := by decide
example : listedAshPlacement .other = false := by decide
```

</details>

### [哈尔滨市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4)

索引公布日 2021-04-22，施行日 2021-05-25。

> 第四十条　报纸、广播、电视、网络等媒体在传染病疫情防控期间，应当按照统一部署，准确、客观报道疫情防控工作，宣传相关法律法规和政策措施，普及科学防护知识。

[第 40 条 · 疫情期间媒体报道宣传义务 · 查看 Lean 形式化](哈尔滨市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情期间媒体报道宣传义务。条列媒体在防控期间按统一部署准确客观报道，宣传法律政策及科学防护知识 -/
def outbreakMediaReportingResponsibility (listedMedia outbreakControlPeriod coordinatedDeployment accurateAndObjective publicLegalPolicyEducation : Bool) : Bool :=
  listedMedia && outbreakControlPeriod && coordinatedDeployment && accurateAndObjective && publicLegalPolicyEducation

theorem outbreakMediaReportingResponsibilityBoundary :
    outbreakMediaReportingResponsibility true true true true true = true ∧ outbreakMediaReportingResponsibility true true true true false = false := by decide

example : outbreakMediaReportingResponsibility true true true true true = true := by decide
example : outbreakMediaReportingResponsibility true true true true false = false := by decide
```

</details>

### [哈尔滨市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab)

2020年6月30日修正，2020年10月22日黑龙江省人大常委会批准。

> 第二十八条  电梯存在无法消除的严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用管理单位应当按照相关规定予以报废，采取必要措施消除报废电梯及重要零部件的使用功能，并自报废之日起三十日内向原登记部门办理使用登记证书注销手续。

[第 28 条 · 全文 · 查看 Lean 形式化](哈尔滨市电梯安全管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def cancellationMeetsRule (daysSinceScrapping : Nat) (atOriginalAuthority : Bool) : Prop :=
  daysSinceScrapping ≤ 30 ∧ atOriginalAuthority = true

theorem cancellation_at_deadline (atOriginalAuthority : Bool) :
    cancellationMeetsRule 30 atOriginalAuthority ↔ atOriginalAuthority = true := by
  simp [cancellationMeetsRule]

example : cancellationMeetsRule 30 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 31 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 29 false := by
  unfold cancellationMeetsRule
  decide
```

</details>

### [哈尔滨市磨盘山水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13)

国家库快照版本 4028abcc6127779301612887bccd3f13。

> 第八条　水源保护区分为一级保护区、二级保护区，在水源保护区外围划定准保护区。
> 一级保护区水域范围：水库正常蓄水318米水位线（以下简称318米水位线）以下的全部水域面积，水库上游的入库河流拉林河、大沙河、洒沙河由入库口（318米水位线）沿河道上溯1000米的水域，水库坝址下游100米的拉林河水域；一级保护区陆域范围：水库318米水位线外延200米范围的陆域,拉林河、大沙河、洒沙河入库口（318米水位线）上溯1000米相对应的陆域沿岸纵深与河岸（大沙河、洒沙河平均河宽为10米，拉林河平均河宽15米）的水平距离100米范围。
> 二级保护区水域范围：大沙河水域范围从一级保护区的上游边界上溯11.5公里,洒沙河水域范围从一级保护区的上游边界上溯8.6公里；二级保护区陆域范围：水库（318米水位线）一级保护区陆域边界外延5公里范围的区域，大沙河、洒沙河二级水域对应的现有河道两岸横向外延1000米范围，拉林河从一级保护区水域的上边界起上溯至10.6公里所对应的现有河道两岸横向外延1000米范围。
> 准保护区水域范围：大沙河二级保护区的上游边界上溯15.8公里，洒沙河二级保护区的上游边界上溯11.4公里；准保护区陆域范围：水库沿二级保护区边界向外延伸5公里的区域（遇分水岭以分水岭为界），大沙河、洒沙河相应水域沿岸与河岸水平距离2000米范围内，拉林河从距离一级保护区上游边界10.6公里处起至上游16.8公里水域范围所对应的现有河道两岸横向外延2000米范围。

[第 8 条 · 水源保护区的法定分区 · 查看 Lean 形式化](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护区的法定分区。一级和二级属水源保护区，外围划定准保护区 -/
def mopanshanWaterSourceZones (withinRegulatedBasin withinPrimaryBoundary withinSecondaryBoundary outsideProtectionZones designatedQuasiProtectionArea : Bool) : Bool :=
  withinRegulatedBasin && (withinPrimaryBoundary || withinSecondaryBoundary || (outsideProtectionZones && designatedQuasiProtectionArea))

theorem mopanshanWaterSourceZonesBoundary :
    mopanshanWaterSourceZones true true true true true = true ∧ mopanshanWaterSourceZones false true true true true = false := by decide

example : mopanshanWaterSourceZones true true true true true = true := by decide
example : mopanshanWaterSourceZones false true true true true = false := by decide
```

</details>

> 第二十三条　水源枢纽工程保护区范围：坝轴线上游150米，坝左端（南侧）向外延长200米，坝右端（北侧）向外延长100米，大坝背水坡从堤脚线至坝下交通桥，永一路和永二路之间的范围，以及水文观测断面上下游各1000米以内护坝用地和水文观测保护范围。

[第 23 条 · 枢纽保护区的法定组成 · 查看 Lean 形式化](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 枢纽保护区的法定组成。本条将大坝对应的法定保护范围、护坝用地和水文观测保护用地纳入划定范围 -/
def waterworksProtectionComponents (regulatedWaterworks designatedDamProtectionArea designatedDamSupportLand designatedHydrologicalProtectionLand : Bool) : Bool :=
  regulatedWaterworks && (designatedDamProtectionArea || designatedDamSupportLand || designatedHydrologicalProtectionLand)

theorem waterworksProtectionComponentsBoundary :
    waterworksProtectionComponents true true true true = true ∧ waterworksProtectionComponents false true true true = false := by decide

example : waterworksProtectionComponents true true true true = true := by decide
example : waterworksProtectionComponents false true true true = false := by decide
```

</details>

> 第四十二条　违反本条例规定应当由其他有关行政管理部门处罚的，按照有关法律、法规、规章的规定执行。

[第 42 条 · 跨部门处罚规则的适用 · 查看 Lean 形式化](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨部门处罚规则的适用。违反本条例规定且依法应当由其他有关行政管理部门处罚的，依有关法律、法规、规章执行。 -/
def applyOtherDepartmentPenaltyRules
    (ordinanceViolated otherDepartmentMustPenalize : Bool) : Bool :=
  ordinanceViolated && otherDepartmentMustPenalize

theorem noViolationDoesNotTriggerReferral (otherDepartmentMustPenalize : Bool) :
    applyOtherDepartmentPenaltyRules false otherDepartmentMustPenalize = false := rfl

example : applyOtherDepartmentPenaltyRules true true = true := rfl
example : applyOtherDepartmentPenaltyRules true false = false := rfl
```

</details>

### [哈尔滨市社会信用体系建设促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64)

索引公布日 2020-12-25，施行日 2021-02-01。

> 第三十条　对信用状况良好的社会信用主体，有关部门在法定权限范围内采取下列激励措施：
> （一）在政府采购、招标投标、财政性资金项目安排、公共资源配置、荣誉评选等活动中，同等条件下列为优先选择对象；
> （二）在日常监管中，合理降低抽查比例和频次；
> （三）对于从事非营利性的民生工程项目，根据有关规定给予政策支持；
> （四）在信用门户网站等媒体宣传推介；
> （五）国家、省和市规定的其他激励措施。

[第 30 条 · 各项适用条件 · 查看 Lean 形式化](哈尔滨市社会信用体系建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各项适用条件。信用良好主体在所列活动中同等条件优先，在法定权限内可获其他激励。 -/
def goodCreditPreference30 (goodCredit competentDepartment statutoryAuthority coveredSelection equalConditions : Bool) : Bool := goodCredit && competentDepartment && statutoryAuthority && coveredSelection && equalConditions
theorem goodCreditPreference30Positive : goodCreditPreference30 true true true true true = true := rfl
example : goodCreditPreference30 true true true true true = true := rfl
example : goodCreditPreference30 true true true true false = false := rfl
def creditSupport30 (goodCredit statutoryAuthority nonprofit livelihood accordingToRules : Bool) : Bool :=
  goodCredit && statutoryAuthority && nonprofit && livelihood && accordingToRules
def generalCreditIncentive30 (goodCredit lawfulAuthority reducedInspection mediaPromotion otherwisePrescribed : Bool) : Bool :=
  goodCredit && lawfulAuthority && (reducedInspection || mediaPromotion || otherwisePrescribed)
example : creditSupport30 true true true true true = true := rfl
example : creditSupport30 true true false true true = false := rfl
example : generalCreditIncentive30 true true true false false = true := rfl
example : generalCreditIncentive30 false true true false false = false := rfl
```

</details>

### [哈尔滨市立法听证规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff)

国家库快照版本 4028abcc612777930161281aeef55bff。

> 第二条　市人民代表大会及其常务委员会在制定地方性法规或者市人民政府在制定规章过程中，以举行听证会的形式，直接听取公民、法人或者其他组织对地方性法规草案、规章草案意见的活动，适用本规定。

[第 2 条 · 听证规定适用范围 · 查看 Lean 形式化](哈尔滨市立法听证规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证规定适用范围。制定地方性法规或市政府规章过程中，以听证会直接听取所列主体的草案意见 -/
inductive DraftProcess
  | cityCongressLegislation | standingCommitteeLegislation | cityGovernmentRule | other

def coveredDraftProcess : DraftProcess → Bool
  | .cityCongressLegislation | .standingCommitteeLegislation | .cityGovernmentRule => true
  | .other => false

def coveredLegislativeHearing (process : DraftProcess)
    (hearingMeeting directDraftOpinions : Bool) : Bool :=
  coveredDraftProcess process && hearingMeeting && directDraftOpinions

theorem legislativeHearing_requiresMeeting (process : DraftProcess) (opinions : Bool) :
    coveredLegislativeHearing process false opinions = false := by
  simp [coveredLegislativeHearing]

example : coveredLegislativeHearing .cityGovernmentRule true true = true := by decide
example : coveredLegislativeHearing .other true true = false := by decide
```

</details>

> 第二十六条　听证陈述人享有平等的发言权。

[第 26 条 · 听证陈述人的发言资格 · 查看 Lean 形式化](哈尔滨市立法听证规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证陈述人的发言资格。听证陈述人享有平等的发言权 -/
def hasHearingSpeakingRight (isPresenter : Bool) : Prop :=
  isPresenter = true

theorem hearingPresenters_equalSpeakingRights (first second : Bool)
    (firstPresenter : first = true) (secondPresenter : second = true) :
    hasHearingSpeakingRight first ↔ hasHearingSpeakingRight second := by
  simp [hasHearingSpeakingRight, firstPresenter, secondPresenter]

example : hasHearingSpeakingRight true := by simp [hasHearingSpeakingRight]
example : ¬ hasHearingSpeakingRight false := by simp [hasHearingSpeakingRight]
```

</details>

> 第三十五条　听证会的全部活动应当记入听证记录，由听证主持人、听证陈述人或者其代理人、证人和记录人员签名，并存档备查。

[第 35 条 · 听证记录与存档 · 查看 Lean 形式化](哈尔滨市立法听证规定.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证记录与存档。全部活动入记录，相关人员签名并存档备查 -/
def completeHearingRecord (allActivities chair presenterOrAgent witness
    recorder archived : Bool) : Bool :=
  allActivities && chair && presenterOrAgent && witness && recorder && archived

theorem hearingRecord_requiresArchiving (activities chair presenter witness recorder : Bool) :
    completeHearingRecord activities chair presenter witness recorder false = false := by
  simp [completeHearingRecord]

example : completeHearingRecord true true true true true true = true := by decide
example : completeHearingRecord true true true false true true = false := by decide
```

</details>

### [哈尔滨市金上京遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531)

索引公布日 2021-04-25，施行日 2021-06-01。

> 第十五条　在遗址重点保护区和特别保护区内，除遵守本条例第十四条规定外,还应当遵守《黑龙江省文物管理条例》相关禁止规定。

[第 15 条 · 遗址重点保护区及特别保护区 · 查看 Lean 形式化](哈尔滨市金上京遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址重点保护区及特别保护区。区内须同时符合本条例第十四条及省文物管理条例的相关禁止规定 -/
def meetsArticle15 (keyZone specialZone meetsArticle14 meetsProvincialBans : Bool) :
    Bool :=
  !(keyZone || specialZone) || (meetsArticle14 && meetsProvincialBans)

theorem complianceRequiresBothRules (keyZone specialZone article14 provincial : Bool)
    (covered : (keyZone || specialZone) = true) :
    meetsArticle15 keyZone specialZone article14 provincial = true ↔
      article14 = true ∧ provincial = true := by
  unfold meetsArticle15
  rw [covered]
  cases article14 <;> cases provincial <;> decide

example : meetsArticle15 true false true true = true := by decide
example : meetsArticle15 false true true false = false := by decide
example : meetsArticle15 true false false true = false := by decide
```

</details>

### [哈尔滨市雷电灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c)

索引公布日 2024-12-20，施行日 2025-03-01。

> 第八条　建（构）筑物、场所和设施应当按照国家规定的技术标准和技术规范安装雷电防护装置。
> 新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。

[第 8 条 · 新建、改建、扩建项目 · 查看 Lean 形式化](哈尔滨市雷电灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建项目。雷电防护装置应与主体工程同时设计、同时施工、同时投入使用。 -/
def synchronizedProtectionProject (design construction operation : Bool) : Bool :=
  design && construction && operation

theorem missingSynchronizedUseFailsProjectRequirement (design construction : Bool) :
    synchronizedProtectionProject design construction false = false := by
  cases design <;> cases construction <;> rfl

example : synchronizedProtectionProject true true true = true := rfl
example : synchronizedProtectionProject true true false = false := rfl
```

</details>

> 第十条　投入使用的雷电防护装置由所有权人或者管理人承担管理、维护责任。所有权人或者管理人发现问题应当及时处理。
> 管理人按照下列规定确定：
> （一）机关、社会团体、企业事业单位、其他组织的办公区域和生产经营等场所，本单位为管理人。
> （二）住宅小区的管理人为物业服务人；没有物业服务人的，由街道办事处或者乡镇人民政府确定管理人。
> （三）机场、火车站、客运站、轨道交通车站、公园、旅游景区等公共场所，经营管理单位为管理人。

[第 10 条 · 住宅小区雷电防护装置管理人 · 查看 Lean 形式化](哈尔滨市雷电灾害防御条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区雷电防护装置管理人。住宅小区由物业服务人担任管理人。没有物业服务人的，由街道办事处或者乡镇人民政府确定管理人。 -/
inductive ResidentialManagerRule where
  | propertyServiceProvider
  | determinedBySubdistrict
  | determinedByTownship
  deriving DecidableEq

def residentialManagerRule (hasPropertyService usesSubdistrict : Bool) :
    ResidentialManagerRule :=
  if hasPropertyService then .propertyServiceProvider
  else if usesSubdistrict then .determinedBySubdistrict
  else .determinedByTownship

theorem existingPropertyServiceDeterminesManager (usesSubdistrict : Bool) :
    residentialManagerRule true usesSubdistrict = .propertyServiceProvider := rfl

example : residentialManagerRule true false = .propertyServiceProvider := rfl
example : residentialManagerRule false true = .determinedBySubdistrict := rfl
example : residentialManagerRule false false ≠ .propertyServiceProvider := by decide
```

</details>

> 第十一条　市、区县（市）主管部门按照谁主管、谁监管的原则，对所有权人或者管理人管理、维护雷电防护装置情况进行监督管理。

[第 11 条 · 全文 · 查看 Lean 形式化](哈尔滨市雷电灾害防御条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市区县主管部门按权责监督装置所有权人或管理人的管理维护。 -/
def lightningDeviceOversight11 (municipalOrCountyAuthority assignedJurisdiction deviceOwner deviceManager maintenanceOversight : Bool) : Bool := municipalOrCountyAuthority && assignedJurisdiction && (deviceOwner || deviceManager) && maintenanceOversight
theorem lightningDeviceOversight11Positive : lightningDeviceOversight11 true true false true true = true := rfl
example : lightningDeviceOversight11 true true false true true = true := rfl
example : lightningDeviceOversight11 true false false true true = false := rfl
```

</details>

> 第十四条　下列单位应当列入雷电灾害防御重点单位目录：
> （一）油库、气库、弹药库、化学品仓库和烟花爆竹、民用爆炸物品、石化等易燃易爆品的生产、储存、经营单位；
> （二）雷电易发区内的矿区、旅游景点，或者投入使用的建（构）筑物、设施等需要单独安装雷电防护装置场所的经营管理单位；
> （三）雷电风险高且没有雷电灾害防御标准规范、需要进行特殊论证的大型项目建设单位；
> （四）其他应当列入雷电灾害防御重点单位目录的单位。

[第 14 条 · 行政名录 · 查看 Lean 形式化](哈尔滨市雷电灾害防御条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政名录。高风险设施、雷电易发区需独立防护场所及无规范须特别论证的大型项目纳入重点名录。 -/
def lightningPriorityUnits14 (listedHazardousFacility lightningProneSiteNeedingIndependentProtection largeProject highRisk noApplicableStandards requiresSpecialReview otherwisePrescribed : Bool) : Bool := listedHazardousFacility || lightningProneSiteNeedingIndependentProtection || (largeProject && highRisk && noApplicableStandards && requiresSpecialReview) || otherwisePrescribed
theorem lightningPriorityUnits14Positive : lightningPriorityUnits14 false false true true true true false = true := rfl
example : lightningPriorityUnits14 false false true true true true false = true := rfl
example : lightningPriorityUnits14 false false true true false true false = false := rfl
```

</details>

### [哈尔滨市高水平开放促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60)

索引公布日 2026-07-31，施行日 2026-10-01。

> 第九条　市人民政府持续巩固和深化友城关系，利用定期会晤等交流活动，进一步加强与国际友城在文化、体育、经贸等领域的友好往来与务实合作，实现更高水平互利共赢。

[第 9 条 · 国际友城交流职责 · 查看 Lean 形式化](哈尔滨市高水平开放促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际友城交流职责。市人民政府通过定期会晤等交流活动深化关系，在文化、体育、经贸等领域加强合作。 -/
inductive Field where
  | culture | sports | economyAndTrade | other
  deriving DecidableEq

def governmentCooperation (internationalFriendshipCity exchangeActivity : Bool) (field : Field) : Bool :=
  internationalFriendshipCity && exchangeActivity &&
    decide (field ∈ [Field.culture, .sports, .economyAndTrade])

theorem regularMeetingsCoverListedCooperationFields (field : Field)
    (listed : field ∈ [Field.culture, .sports, .economyAndTrade]) :
    governmentCooperation true true field = true := by
  simp [governmentCooperation, listed]

example : governmentCooperation true true .sports = true := by decide
example : governmentCooperation false true .sports = false := by decide
```

</details>

> 第十八条　本条例自2026年10月1日起施行。

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [哈尔滨市中央大街步行街区条例](原文/哈尔滨市中央大街步行街区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](哈尔滨市中央大街步行街区条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L84) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L108) · [第 18 条 · 义务](行为规范001.lean#L112) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L116) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L120) · [第 23 条 · 义务](行为规范001.lean#L124) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L128) · [第 27 条 · 义务](行为规范001.lean#L132) · [第 28 条 · 并列两项任务](条文补录1101.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L136) · [第 30 条 · 义务](行为规范001.lean#L140) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L27) |
| [哈尔滨市中小学校用地保护条例](原文/哈尔滨市中小学校用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 6 条 · 数量下限](条文补录101.lean#L13) · [第 7 条 · 条件义务](条文补录401.lean#L54) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 17 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [21](哈尔滨市中小学校用地保护条例.lean#L11) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 23 条 · 何时开始施行](条文补录14202.lean#L14) |
| [哈尔滨市人工影响天气管理条例](原文/哈尔滨市人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823) | 37 | [1](哈尔滨市人工影响天气管理条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [3](哈尔滨市人工影响天气管理条例.lean#L24) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 制定文件](条文补录1601.lean#L25) · [8](哈尔滨市人工影响天气管理条例.lean#L37) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [11](哈尔滨市人工影响天气管理条例.lean#L52) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 14 条 · 三项资格结论的并列关系](条文补录48103.lean#L8) · [第 15 条 · 并列义务](条文补录401.lean#L80) · [第 16 条 · 分句明示条件·完整前件与应办分支](条文补录16701.lean#L11) · [17](哈尔滨市人工影响天气管理条例.lean#L89) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 20 条 · 任一情形](条文补录001.lean#L40) · [21](哈尔滨市人工影响天气管理条例.lean#L66) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 制定编制主体](条文补录2201.lean#L12) · [第 26 条 · 全部条件](条文补录001.lean#L56) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 28 条 · 立即办理](条文补录1201.lean#L26) · [第 29 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 30 条 · 及时办理](条文补录1201.lean#L39) · [第 31 条 · 及时办理](条文补录1201.lean#L52) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 37 条 · 何时开始施行](条文补录14202.lean#L28) |
| [哈尔滨市侵华日军第七三一部队旧址保护条例](原文/哈尔滨市侵华日军第七三一部队旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb) | 32 | [1](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [3](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L24) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 听取职责核对](条文补录2801.lean#L39) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 11 条 · 义务](行为规范001.lean#L189) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 禁止行为](条文补录001.lean#L92) · [第 14 条 · 禁止行为](条文补录001.lean#L110) · [15](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L37) · [第 16 条 · 禁止行为](条文补录001.lean#L128) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [19](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L51) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L193) · [第 22 条 · 并列时效核对](条文补录2301.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L197) · [第 24 条 · 义务](行为规范001.lean#L201) · [第 25 条 · 任一情形](条文补录001.lean#L144) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [27](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L64) · [第 28 条 · 罚款区间](数值规则.lean#L39) · [第 29 条 · 罚款区间](条文补录001.lean#L162) · [30](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L79) · [31](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L92) · [32](哈尔滨市侵华日军第七三一部队旧址保护条例.lean#L105) |
| [哈尔滨市养犬管理条例](原文/哈尔滨市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815) | 67 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 7 条 · 分项义务](条文补录301.lean#L104) · [第 8 条 · 分项义务](条文补录301.lean#L127) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [11](哈尔滨市养犬管理条例.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 13 条 · 配合职责核对](条文补录2801.lean#L52) · [第 14 条 · 义务](行为规范001.lean#L208) · [第 15 条 · 义务](行为规范001.lean#L212) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [17](哈尔滨市养犬管理条例.lean#L29) · [18](哈尔滨市养犬管理条例.lean#L49) · [第 19 条 · 禁止行为与对象同案核对](条文补录14809.lean#L12) · [第 20 条 · 全部条件](条文补录001.lean#L177) · [第 21 条 · 完整前件与应办分支](条文补录14805.lean#L11) · [第 22 条 · 全部条件](条文补录001.lean#L192) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 24 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L60) · [第 25 条 · 工作日数余量](条文补录001.lean#L210) · [26](哈尔滨市养犬管理条例.lean#L64) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 期限余量](数值规则.lean#L54) · [第 29 条 · 日数余量](条文补录001.lean#L225) · [第 30 条 · 及时办理](条文补录1201.lean#L78) · [第 31 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 33 条 · 数量上限](条文补录101.lean#L80) · [第 34 条 · 禁令和义务分句分别核对](条文补录10301.lean#L76) · [35](哈尔滨市养犬管理条例.lean#L79) · [第 36 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 40 条 · 分句条件义务](条文补录601.lean#L92) · [第 41 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [42](哈尔滨市养犬管理条例.lean#L100) · [第 43 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 44 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 45 条 · 工作日数余量](条文补录001.lean#L240) · [第 46 条 · 日数余量](条文补录001.lean#L253) · [第 47 条 · 条件义务](条文补录401.lean#L158) · [48](哈尔滨市养犬管理条例.lean#L115) · [49](哈尔滨市养犬管理条例.lean#L133) · [第 50 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 51 条 · 列举情形之一](条文补录301.lean#L146) · [第 52 条 · 罚款上限](条文补录101.lean#L98) · [第 53 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 54 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 55 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 56 条 · 罚款区间](条文补录001.lean#L266) · [第 57 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 58 条 · 罚款区间](条文补录001.lean#L279) · [59](哈尔滨市养犬管理条例.lean#L148) · [第 60 条 · 任一情形](条文补录001.lean#L292) · [第 61 条 · 任一情形](条文补录001.lean#L309) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 63 条 · 罚款区间](条文补录001.lean#L326) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 65 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L28) · [第 66 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 67 条 · 何时开始施行](条文补录14202.lean#L70) |
| [哈尔滨市农村环境卫生条例](原文/哈尔滨市农村环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L168) · [3](哈尔滨市农村环境卫生条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L219) · [第 7 条 · 义务](行为规范001.lean#L223) · [第 8 条 · 各级职责](条文补录701.lean#L14) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 加强工作](条文补录1701.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L227) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L231) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L235) · [第 16 条 · 义务](行为规范001.lean#L239) · [第 17 条 · 阶段义务](条文补录501.lean#L67) · [第 18 条 · 分句条件义务](条文补录601.lean#L105) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 21 条 · 罚款区间](数值规则.lean#L68) · [第 22 条 · 并列四项任务](条文补录1101.lean#L104) · [第 23 条 · 禁止行为](条文补录001.lean#L339) · [第 24 条 · 明示途径核对](条文补录2701.lean#L12) · [第 25 条 · 开展活动](条文补录1701.lean#L64) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 27 条 · 何时开始施行](条文补录001.lean#L356) |
| [哈尔滨市历史文化名城保护条例](原文/哈尔滨市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L97) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [7](哈尔滨市历史文化名城保护条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L272) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 14 条 · 组织实施主体](条文补录2201.lean#L51) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 可选行为记录](条文补录9901.lean#L31) · [第 17 条 · 期限余量](数值规则.lean#L98) · [第 18 条 · 日数余量](条文补录001.lean#L428) · [第 19 条 · 日数余量](条文补录001.lean#L442) · [第 20 条 · 主体许可行为](条文补录901.lean#L64) · [第 21 条 · 主体权利行使](条文补录901.lean#L77) · [第 22 条 · 层级职责核对](条文补录4701.lean#L13) · [第 23 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L276) · [第 25 条 · 明确事项核对](条文补录3001.lean#L38) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 清单义务适用](条文补录2001.lean#L13) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 29 条 · 数量下限](条文补录101.lean#L122) · [第 30 条 · 日数余量](条文补录001.lean#L457) · [第 31 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 32 条 · 及时办理](条文补录1201.lean#L104) · [第 33 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 35 条 · 主体许可行为](条文补录901.lean#L90) · [第 36 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 37 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 38 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 39 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 40 条 · 协调关系核对](条文补录2701.lean#L38) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 45 条 · 日数余量](条文补录001.lean#L470) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 分项禁止](条文补录301.lean#L239) · [第 48 条 · 分句条件义务](条文补录601.lean#L144) · [第 49 条 · 义务](行为规范001.lean#L280) · [第 50 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 51 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 52 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 54 条 · 条件许可行为](条文补录901.lean#L103) · [第 55 条 · 阶段义务](条文补录501.lean#L106) · [第 56 条 · 向字限定与同案行为核对](条文补录14802.lean#L11) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 59 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 60 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 61 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 63 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 64 条 · 支持职责核对](条文补录2801.lean#L104) · [第 65 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 66 条 · 任一情形](条文补录001.lean#L486) · [第 67 条 · 罚款区间](条文补录001.lean#L502) · [第 68 条 · 罚款区间](条文补录001.lean#L515) · [第 69 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 70 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 71 条 · 何时开始施行](条文补录001.lean#L528) |
| [哈尔滨市城乡容貌和环境卫生条例](原文/哈尔滨市城乡容貌和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05) | 81 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](哈尔滨市城乡容貌和环境卫生条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 8 条 · 组织开展活动](条文补录1701.lean#L103) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 决定审批主体](条文补录2201.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L287) · [第 13 条 · 罚款区间](条文补录001.lean#L541) · [第 14 条 · 罚款区间](条文补录001.lean#L556) · [第 15 条 · 罚款区间](条文补录001.lean#L575) · [第 16 条 · 罚款区间](条文补录001.lean#L589) · [第 17 条 · 罚款区间](条文补录001.lean#L606) · [第 18 条 · 罚款区间](数值规则.lean#L112) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 20 条 · 及时办理](条文补录1201.lean#L117) · [第 21 条 · 罚款区间](条文补录001.lean#L622) · [第 22 条 · 分项义务](条文补录301.lean#L259) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 24 条 · 条件义务](条文补录401.lean#L210) · [第 25 条 · 罚款区间](条文补录001.lean#L640) · [第 26 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 27 条 · 罚款区间](条文补录001.lean#L654) · [第 28 条 · 阶段义务](条文补录501.lean#L119) · [29](哈尔滨市城乡容貌和环境卫生条例.lean#L26) · [第 30 条 · 条件许可行为](条文补录901.lean#L116) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L669) · [第 33 条 · 罚款区间](条文补录001.lean#L683) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 35 条 · 罚款区间](条文补录001.lean#L698) · [第 36 条 · 罚款区间](条文补录001.lean#L715) · [第 37 条 · 周期办理](条文补录1201.lean#L130) · [第 38 条 · 罚款区间](条文补录001.lean#L730) · [第 39 条 · 罚款区间](条文补录001.lean#L744) · [第 40 条 · 罚款区间](条文补录001.lean#L758) · [第 41 条 · 罚款区间](条文补录001.lean#L773) · [第 42 条 · 向字限定与同案行为核对](条文补录8101.lean#L86) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 44 条 · 及时办理](条文补录1201.lean#L143) · [第 45 条 · 依规办理核对](条文补录3801.lean#L26) · [第 46 条 · 罚款区间](条文补录001.lean#L789) · [第 47 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 48 条 · 义务](行为规范001.lean#L291) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 54 条 · 罚款区间](条文补录001.lean#L812) · [第 55 条 · 罚款区间](条文补录001.lean#L828) · [第 56 条 · 罚款区间](条文补录001.lean#L845) · [第 57 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 58 条 · 义务](行为规范001.lean#L295) · [第 59 条 · 义务](行为规范001.lean#L299) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 61 条 · 罚款区间](条文补录001.lean#L861) · [第 62 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 63 条 · 罚款区间](条文补录001.lean#L875) · [第 64 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 65 条 · 罚款区间](条文补录001.lean#L890) · [第 66 条 · 义务](行为规范001.lean#L303) · [第 67 条 · 罚款区间](条文补录001.lean#L905) · [第 68 条 · 罚款区间](条文补录001.lean#L920) · [第 69 条 · 组织实施主体](条文补录2201.lean#L77) · [第 70 条 · 条件许可行为](条文补录901.lean#L129) · [第 71 条 · 并列两项任务](条文补录1101.lean#L117) · [第 72 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 73 条 · 义务](行为规范001.lean#L307) · [第 74 条 · 及时办理](条文补录1201.lean#L169) · [第 75 条 · 加强工作](条文补录1701.lean#L116) · [第 76 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 77 条 · 义务和禁令分句分别核对](条文补录10301.lean#L140) · [78](哈尔滨市城乡容貌和环境卫生条例.lean#L46) · [第 79 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 80 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 81 条 · 何时开始施行](条文补录14202.lean#L98) |
| [哈尔滨市城乡规划条例](原文/哈尔滨市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 6 条 · 并列行为核对](条文补录2301.lean#L54) · [第 7 条 · 普遍义务](条文补录701.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L314) · [第 9 条 · 义务](行为规范001.lean#L318) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 阶段义务](条文补录501.lean#L145) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 14 条 · 分句条件义务](条文补录601.lean#L157) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 18 条 · 阶段义务](条文补录501.lean#L171) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 20 条 · 任一情形](条文补录001.lean#L934) · [第 21 条 · 数量下限](条文补录101.lean#L134) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 25 条 · 规定要求核对](条文补录1401.lean#L65) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 28 条 · 义务](行为规范001.lean#L322) · [第 29 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 30 条 · 义务](行为规范001.lean#L326) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 32 条 · 制定编制主体](条文补录2201.lean#L90) · [第 33 条 · 任一情形](条文补录001.lean#L952) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 35 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 37 条 · 工作日数余量](条文补录001.lean#L969) · [第 38 条 · 在字限定与同案行为核对](条文补录8101.lean#L116) · [39](哈尔滨市城乡规划条例.lean#L11) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 41 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 42 条 · 阶段义务](条文补录501.lean#L184) · [第 43 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 44 条 · 标准规范核对](条文补录1401.lean#L78) · [第 45 条 · 条件义务](条文补录401.lean#L236) · [第 46 条 · 列举情形之一](条文补录301.lean#L281) · [第 47 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 48 条 · 数量下限](条文补录101.lean#L147) · [第 49 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 50 条 · 期限余量](数值规则.lean#L126) · [第 51 条 · 日数余量](条文补录001.lean#L987) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [53](哈尔滨市城乡规划条例.lean#L32) · [第 54 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 55 条 · 逐年办理](条文补录1201.lean#L182) · [第 56 条 · 加强工作](条文补录1701.lean#L129) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 58 条 · 加强工作](条文补录1701.lean#L142) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 61 条 · 完整前件与行权分支](条文补录13201.lean#L28) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 64 条 · 限期指令核对](条文补录2601.lean#L26) · [第 65 条 · 限期指令核对](条文补录2601.lean#L40) · [第 66 条 · 罚款区间](条文补录001.lean#L1002) · [第 67 条 · 倍数罚款](条文补录101.lean#L158) · [第 68 条 · 责令事项核对](条文补录2601.lean#L54) · [第 69 条 · 任一情形](条文补录001.lean#L1015) · [第 70 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 71 条 · 同一记录可选事项核对](条文补录6701.lean#L123) · [第 72 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 73 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 74 条 · 何时开始施行](条文补录18101.lean#L14) |
| [哈尔滨市城市供水条例](原文/哈尔滨市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 义务](行为规范001.lean#L333) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 11 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L197) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 制定编制主体](条文补录2201.lean#L103) · [第 16 条 · 条件禁止](条文补录401.lean#L249) · [第 17 条 · 义务](行为规范001.lean#L337) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 20 条 · 分句条件义务](条文补录601.lean#L196) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 22 条 · 义务](行为规范001.lean#L341) · [第 23 条 · 禁止行为](条文补录001.lean#L1034) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 25 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L262) · [第 27 条 · 分项禁止](条文补录301.lean#L318) · [第 28 条 · 普遍禁止](条文补录701.lean#L40) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 30 条 · 加强工作](条文补录1701.lean#L155) · [第 31 条 · 义务](行为规范001.lean#L345) · [第 32 条 · 阶段义务](条文补录501.lean#L210) · [33](哈尔滨市城市供水条例.lean#L11) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 36 条 · 条件义务](条文补录401.lean#L275) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 39 条 · 普遍禁止](条文补录701.lean#L53) · [第 40 条 · 及时办理](条文补录1201.lean#L195) · [第 41 条 · 条件义务](条文补录401.lean#L288) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 43 条 · 数量下限](条文补录101.lean#L172) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 45 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 46 条 · 义务](行为规范001.lean#L349) · [第 47 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 48 条 · 义务](行为规范001.lean#L353) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 罚款区间](条文补录001.lean#L1052) · [第 51 条 · 罚款区间](数值规则.lean#L139) · [第 52 条 · 任一情形](条文补录001.lean#L1067) · [第 53 条 · 罚款区间](条文补录001.lean#L1083) · [第 54 条 · 任一情形](条文补录001.lean#L1100) · [第 55 条 · 罚款区间](条文补录001.lean#L1115) · [第 56 条 · 罚款区间](条文补录001.lean#L1132) · [第 57 条 · 决定审批主体](条文补录2201.lean#L116) · [第 58 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 59 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [哈尔滨市城市公共汽车电车轮渡船客运管理条例](原文/哈尔滨市城市公共汽车电车轮渡船客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L360) · [第 8 条 · 义务](行为规范001.lean#L364) · [第 9 条 · 义务](行为规范001.lean#L368) · [第 10 条 · 通知告知要求](条文补录2401.lean#L50) · [第 11 条 · 条件义务](条文补录401.lean#L301) · [第 12 条 · 义务](行为规范001.lean#L372) · [第 13 条 · 义务](行为规范001.lean#L376) · [14](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L81) · [第 15 条 · 禁止](行为规范001.lean#L380) · [16](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L11) · [第 17 条 · 可选行为记录](条文补录9901.lean#L50) · [第 18 条 · 全部条件](条文补录001.lean#L1145) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 21 条 · 期限余量](数值规则.lean#L152) · [第 22 条 · 工作日数余量](条文补录001.lean#L1164) · [第 23 条 · 工作日数余量](条文补录001.lean#L1177) · [第 24 条 · 禁止](行为规范001.lean#L384) · [第 25 条 · 义务](行为规范001.lean#L388) · [第 26 条 · 标准规范核对](条文补录1401.lean#L104) · [第 27 条 · 同句分段核对义务与禁止](条文补录14808.lean#L12) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 29 条 · 义务](行为规范001.lean#L392) · [第 30 条 · 工作日数余量](条文补录001.lean#L1191) · [第 31 条 · 提前量](条文补录101.lean#L192) · [第 32 条 · 提前量](条文补录101.lean#L205) · [第 33 条 · 阶段义务](条文补录501.lean#L223) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 35 条 · 分项义务](条文补录301.lean#L338) · [第 36 条 · 条件许可行为](条文补录901.lean#L142) · [第 37 条 · 可选行为记录](条文补录9901.lean#L69) · [第 38 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 39 条 · 义务](行为规范001.lean#L396) · [第 40 条 · 工作日数余量](条文补录001.lean#L1204) · [第 41 条 · 分句条件义务](条文补录601.lean#L209) · [第 42 条 · 禁止行为](条文补录001.lean#L1221) · [第 43 条 · 办理管理主体](条文补录2201.lean#L129) · [第 44 条 · 规定要求核对](条文补录1401.lean#L117) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 46 条 · 义务](行为规范001.lean#L400) · [第 47 条 · 义务](行为规范001.lean#L404) · [第 48 条 · 义务](行为规范001.lean#L408) · [第 49 条 · 工作日数余量](条文补录001.lean#L1238) · [第 50 条 · 数量上限](条文补录101.lean#L217) · [第 51 条 · 任一情形](条文补录001.lean#L1252) · [第 52 条 · 分项义务](条文补录301.lean#L359) · [第 53 条 · 责令事项核对](条文补录2601.lean#L68) · [第 54 条 · 责令事项核对](条文补录2601.lean#L82) · [第 55 条 · 任一情形](条文补录001.lean#L1269) · [第 56 条 · 限期指令核对](条文补录2601.lean#L96) · [第 57 条 · 任一情形](条文补录001.lean#L1289) · [第 58 条 · 任一情形](条文补录001.lean#L1308) · [第 59 条 · 罚款区间](条文补录001.lean#L1332) · [第 60 条 · 罚款区间](条文补录001.lean#L1353) · [第 61 条 · 任一情形](条文补录001.lean#L1369) · [62](哈尔滨市城市公共汽车电车轮渡船客运管理条例.lean#L43) · [第 63 条 · 责令事项核对](条文补录2601.lean#L110) · [第 64 条 · 责令事项核对](条文补录2601.lean#L124) · [第 65 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 66 条 · 责令事项核对](条文补录2601.lean#L138) · [第 67 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 68 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 69 条 · 何时开始施行](条文补录14202.lean#L112) |
| [哈尔滨市城市居民居住环境保护条例](原文/哈尔滨市城市居民居住环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731) | 47 | [1](哈尔滨市城市居民居住环境保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 5 条 · 期限余量](数值规则.lean#L166) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 7 条 · 条件义务](条文补录401.lean#L314) · [第 8 条 · 分句条件义务](条文补录601.lean#L222) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 办理程度核对](条文补录2501.lean#L65) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [15](哈尔滨市城市居民居住环境保护条例.lean#L24) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 18 条 · 禁止行为](条文补录001.lean#L1388) · [第 19 条 · 条件义务](条文补录401.lean#L327) · [第 20 条 · 适用语境与禁止行为](条文补录13801.lean#L96) · [21](哈尔滨市城市居民居住环境保护条例.lean#L38) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L221) · [24](哈尔滨市城市居民居住环境保护条例.lean#L55) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 27 条 · 分句条件义务](条文补录601.lean#L235) · [第 28 条 · 明示途径核对](条文补录2701.lean#L103) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 30 条 · 罚款区间](条文补录001.lean#L1405) · [第 31 条 · 罚款区间](条文补录001.lean#L1418) · [第 32 条 · 罚款区间](条文补录001.lean#L1431) · [第 33 条 · 罚款区间](条文补录001.lean#L1444) · [第 34 条 · 罚款区间](条文补录001.lean#L1457) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 36 条 · 罚款区间](条文补录001.lean#L1470) · [第 37 条 · 罚款区间](条文补录001.lean#L1485) · [38](哈尔滨市城市居民居住环境保护条例.lean#L69) · [第 39 条 · 罚款区间](条文补录001.lean#L1505) · [第 40 条 · 罚款区间](条文补录001.lean#L1520) · [第 41 条 · 罚款区间](条文补录001.lean#L1533) · [第 42 条 · 分句条件义务](条文补录601.lean#L248) · [第 43 条 · 任一情形](条文补录001.lean#L1546) · [第 44 条 · 条件许可行为](条文补录901.lean#L155) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 47 条 · 何时开始施行](条文补录14202.lean#L126) |
| [哈尔滨市城市排水与污水处理条例](原文/哈尔滨市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L380) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 分句条件义务](条文补录601.lean#L261) · [第 9 条 · 阶段义务](条文补录501.lean#L236) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 11 条 · 工作日数余量](条文补录001.lean#L1564) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 义务](行为规范001.lean#L415) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 18 条 · 分句条件义务](条文补录601.lean#L274) · [第 19 条 · 当时履责分支核对](条文补录3701.lean#L54) · [20](哈尔滨市城市排水与污水处理条例.lean#L11) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 24 条 · 标准规范核对](条文补录1401.lean#L130) · [第 25 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 27 条 · 义务](行为规范001.lean#L419) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 29 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 30 条 · 标准规范核对](条文补录1401.lean#L143) · [第 31 条 · 义务](行为规范001.lean#L423) · [第 32 条 · 鼓励职责核对](条文补录2801.lean#L130) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 罚款区间](数值规则.lean#L180) · [第 35 条 · 罚款区间](条文补录001.lean#L1578) · [第 36 条 · 罚款区间](条文补录001.lean#L1593) · [第 37 条 · 罚款上限](条文补录101.lean#L229) · [第 38 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 39 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 40 条 · 何时开始施行](条文补录14202.lean#L140) |
| [哈尔滨市城市绿化条例](原文/哈尔滨市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L453) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 9 条 · 并列义务](条文补录401.lean#L353) · [第 10 条 · 阶段义务](条文补录501.lean#L301) · [第 11 条 · 阶段义务](条文补录501.lean#L314) · [第 12 条 · 期限余量](数值规则.lean#L210) · [第 13 条 · 提前量](条文补录101.lean#L242) · [第 14 条 · 条件义务](条文补录401.lean#L366) · [第 15 条 · 义务](行为规范001.lean#L457) · [第 16 条 · 罚款区间](条文补录001.lean#L1608) · [第 17 条 · 倍数罚款](条文补录101.lean#L255) · [第 18 条 · 倍数罚款](条文补录101.lean#L277) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 20 条 · 阶段义务](条文补录501.lean#L327) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 24 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 25 条 · 罚款区间](条文补录001.lean#L1624) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 分句条件义务](条文补录601.lean#L313) · [第 29 条 · 义务](行为规范001.lean#L461) · [第 30 条 · 分项义务](条文补录301.lean#L396) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 32 条 · 比例下限](条文补录101.lean#L292) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 34 条 · 分项义务](条文补录301.lean#L416) · [第 35 条 · 阶段义务](条文补录501.lean#L340) · [第 36 条 · 义务](行为规范001.lean#L465) · [第 37 条 · 义务](行为规范001.lean#L469) · [第 38 条 · 义务](行为规范001.lean#L473) · [第 39 条 · 义务](行为规范001.lean#L477) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 41 条 · 罚款区间](条文补录001.lean#L1638) · [第 42 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 43 条 · 工作日数余量](条文补录001.lean#L1660) · [第 44 条 · 数量上限](条文补录101.lean#L306) · [第 45 条 · 倍数罚款](条文补录101.lean#L317) · [第 46 条 · 罚款区间](条文补录001.lean#L1675) · [第 47 条 · 罚款区间](条文补录001.lean#L1689) · [第 48 条 · 倍数罚款](条文补录101.lean#L332) · [第 49 条 · 罚款区间](条文补录001.lean#L1703) · [第 50 条 · 罚款区间](条文补录001.lean#L1717) · [51](哈尔滨市城市绿化条例.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L481) · [第 53 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 54 条 · 及时办理](条文补录1201.lean#L221) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 56 条 · 义务](行为规范001.lean#L485) · [第 57 条 · 工作日数余量](条文补录001.lean#L1737) · [第 58 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 60 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 61 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 62 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 63 条 · 何时开始施行](条文补录14202.lean#L168) |
| [哈尔滨市城市轨道交通管理条例](原文/哈尔滨市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L492) · [第 5 条 · 机构身份与职责记录](条文补录15002.lean#L10) · [第 6 条 · 决定审批主体](条文补录2201.lean#L142) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 并列三项任务](条文补录1101.lean#L143) · [第 9 条 · 规划方案核对](条文补录1401.lean#L156) · [第 10 条 · 分句条件义务](条文补录601.lean#L326) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 12 条 · 可选办理方式](条文补录3101.lean#L222) · [第 13 条 · 分句条件义务](条文补录601.lean#L339) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 15 条 · 条件义务](条文补录401.lean#L379) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L353) · [第 18 条 · 阶段义务](条文补录501.lean#L366) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 20 条 · 义务](行为规范001.lean#L496) · [21](哈尔滨市城市轨道交通管理条例.lean#L11) · [第 22 条 · 工作日数余量](条文补录001.lean#L1750) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 义务](行为规范001.lean#L500) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 27 条 · 义务](行为规范001.lean#L504) · [第 28 条 · 及时办理](条文补录1201.lean#L247) · [第 29 条 · 条件义务](条文补录401.lean#L392) · [第 30 条 · 条件义务](条文补录401.lean#L405) · [第 31 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L508) · [第 33 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 34 条 · 加强工作](条文补录1701.lean#L181) · [第 35 条 · 义务](行为规范001.lean#L512) · [第 36 条 · 期限余量](数值规则.lean#L225) · [第 37 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 39 条 · 并列两项任务](条文补录1101.lean#L156) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 41 条 · 禁止行为](条文补录001.lean#L1772) · [第 42 条 · 义务](行为规范001.lean#L516) · [第 43 条 · 义务](行为规范001.lean#L520) · [第 44 条 · 义务](行为规范001.lean#L524) · [第 45 条 · 分句条件义务](条文补录601.lean#L378) · [46](哈尔滨市城市轨道交通管理条例.lean#L31) · [第 47 条 · 及时办理](条文补录1201.lean#L260) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 49 条 · 罚款区间](条文补录001.lean#L1791) · [第 50 条 · 罚款上限](条文补录101.lean#L349) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 52 条 · 罚款区间](条文补录001.lean#L1810) · [第 53 条 · 罚款上限](条文补录101.lean#L364) · [第 54 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 56 条 · 何时开始施行](条文补录001.lean#L1828) |
| [哈尔滨市城市道路机动车停车泊位管理规定](原文/哈尔滨市城市道路机动车停车泊位管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L41) · [第 3 条 · 直接负责事项](条文补录801.lean#L206) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 5 条 · 分项义务](条文补录301.lean#L435) · [6](哈尔滨市城市道路机动车停车泊位管理规定.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 8 条 · 任一情形](条文补录001.lean#L1841) · [第 9 条 · 适用语境与履行义务](条文补录14203.lean#L11) · [10](哈尔滨市城市道路机动车停车泊位管理规定.lean#L47) · [第 11 条 · 决定审批主体](条文补录2201.lean#L155) · [第 12 条 · 任一情形](条文补录001.lean#L1859) · [第 13 条 · 主体许可行为](条文补录901.lean#L168) · [第 14 条 · 分项义务](条文补录301.lean#L455) · [第 15 条 · 分项义务](条文补录301.lean#L477) · [16](哈尔滨市城市道路机动车停车泊位管理规定.lean#L115) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [18](哈尔滨市城市道路机动车停车泊位管理规定.lean#L76) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 20 条 · 期限余量](数值规则.lean#L239) · [第 21 条 · 依法办理主体核对](条文补录14806.lean#L12) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 23 条 · 何时开始施行](条文补录14202.lean#L182) |
| [哈尔滨市城市道路管理条例](原文/哈尔滨市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 6 条 · 义务](行为规范001.lean#L531) · [第 7 条 · 义务](行为规范001.lean#L535) · [第 8 条 · 条件义务](条文补录401.lean#L418) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 10 条 · 规定要求核对](条文补录1401.lean#L169) · [第 11 条 · 阶段义务](条文补录501.lean#L379) · [第 12 条 · 办理管理主体](条文补录2201.lean#L168) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 全部条件](条文补录001.lean#L1875) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 16 条 · 工作日数余量](条文补录001.lean#L1892) · [第 17 条 · 并列两项任务](条文补录1101.lean#L169) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 19 条 · 义务](行为规范001.lean#L539) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 21 条 · 办理程度核对](条文补录2501.lean#L143) · [第 22 条 · 义务](行为规范001.lean#L543) · [第 23 条 · 义务](行为规范001.lean#L547) · [第 24 条 · 义务](行为规范001.lean#L551) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 26 条 · 办理管理主体](条文补录2201.lean#L181) · [第 27 条 · 分句条件义务](条文补录601.lean#L391) · [第 28 条 · 义务](行为规范001.lean#L555) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 禁止行为](条文补录001.lean#L1905) · [第 31 条 · 义务](行为规范001.lean#L559) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [33](哈尔滨市城市道路管理条例.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L444) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 37 条 · 禁止](行为规范001.lean#L563) · [38](哈尔滨市城市道路管理条例.lean#L27) · [第 39 条 · 数量上限](条文补录101.lean#L375) · [第 40 条 · 条件义务](条文补录401.lean#L470) · [第 41 条 · 义务](行为规范001.lean#L567) · [第 42 条 · 禁止](行为规范001.lean#L571) · [43](哈尔滨市城市道路管理条例.lean#L47) · [第 44 条 · 分项义务](条文补录301.lean#L496) · [第 45 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 46 条 · 两处明示条件及对应事项核对](条文补录14804.lean#L12) · [第 47 条 · 义务](行为规范001.lean#L575) · [第 48 条 · 数量上限](条文补录101.lean#L388) · [第 49 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 51 条 · 办理管理主体](条文补录2201.lean#L194) · [第 52 条 · 日数余量](条文补录001.lean#L1923) · [第 53 条 · 义务](行为规范001.lean#L579) · [第 54 条 · 禁止行为](条文补录001.lean#L1936) · [第 55 条 · 义务](行为规范001.lean#L583) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 57 条 · 分句条件义务](条文补录601.lean#L404) · [第 58 条 · 义务](行为规范001.lean#L587) · [第 59 条 · 罚款区间](数值规则.lean#L252) · [第 60 条 · 罚款区间](条文补录001.lean#L1953) · [第 61 条 · 罚款区间](条文补录001.lean#L1966) · [第 62 条 · 罚款区间](条文补录001.lean#L1992) · [第 63 条 · 罚款区间](条文补录001.lean#L2007) · [第 64 条 · 罚款区间](条文补录001.lean#L2024) · [第 65 条 · 分句条件义务](条文补录601.lean#L417) · [第 66 条 · 责令事项核对](条文补录2601.lean#L152) · [第 67 条 · 可选参照与事项核对](条文补录8501.lean#L137) · [第 68 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 69 条 · 何时开始施行](条文补录14202.lean#L196) |
| [哈尔滨市城市道路限制交通若干规定](原文/哈尔滨市城市道路限制交通若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [3](哈尔滨市城市道路限制交通若干规定.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L594) · [第 7 条 · 日数余量](条文补录001.lean#L2037) · [第 8 条 · 日数余量](条文补录001.lean#L2054) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 10 条 · 条件义务](条文补录401.lean#L483) · [第 11 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 13 条 · 期限余量](数值规则.lean#L265) · [第 14 条 · 义务](行为规范001.lean#L598) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 义务](行为规范001.lean#L602) · [第 17 条 · 何时开始施行](条文补录14202.lean#L210) |
| [哈尔滨市妇女权益保障条例](原文/哈尔滨市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [4](哈尔滨市妇女权益保障条例.lean#L11) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 8 条 · 阶段义务](条文补录501.lean#L392) · [第 9 条 · 并列行为核对](条文补录2301.lean#L82) · [第 10 条 · 明示途径核对](条文补录2701.lean#L129) · [第 11 条 · 明示途径核对](条文补录2701.lean#L142) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L131) · [第 14 条 · 义务](行为规范001.lean#L609) · [第 15 条 · 分句条件义务](条文补录601.lean#L430) · [第 16 条 · 义务](行为规范001.lean#L613) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 19 条 · 机构身份与禁止事项记录](条文补录13401.lean#L28) · [第 20 条 · 条件义务](条文补录401.lean#L509) · [第 21 条 · 条件义务](条文补录401.lean#L522) · [第 22 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L62) · [第 23 条 · 义务](行为规范001.lean#L617) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 25 条 · 村居委员会职责](条文补录701.lean#L66) · [第 26 条 · 阶段义务](条文补录501.lean#L405) · [27](哈尔滨市妇女权益保障条例.lean#L35) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 义务](行为规范001.lean#L621) · [第 30 条 · 期限余量](数值规则.lean#L278) · [第 31 条 · 依规办理核对](条文补录3801.lean#L54) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 35 条 · 何时开始施行](条文补录14401.lean#L28) |
| [哈尔滨市学校食品安全管理规定](原文/哈尔滨市学校食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L519) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L628) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L182) · [第 9 条 · 并列义务](条文补录401.lean#L535) · [第 10 条 · 义务](行为规范001.lean#L632) · [第 11 条 · 义务](行为规范001.lean#L636) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 13 条 · 并列两项任务](条文补录1101.lean#L195) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 15 条 · 分项禁止](条文补录301.lean#L536) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [17](哈尔滨市学校食品安全管理规定.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L640) · [第 19 条 · 义务](行为规范001.lean#L644) · [第 20 条 · 义务](行为规范001.lean#L648) · [第 21 条 · 义务](行为规范001.lean#L652) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 24 条 · 罚款区间](数值规则.lean#L292) · [第 25 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 26 条 · 另有规定转致核对](条文补录3301.lean#L180) · [第 27 条 · 何时开始施行](条文补录14202.lean#L224) |
| [哈尔滨市学生身心健康促进条例](原文/哈尔滨市学生身心健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L564) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [7](哈尔滨市学生身心健康促进条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L659) · [第 9 条 · 义务](行为规范001.lean#L663) · [第 10 条 · 义务](行为规范001.lean#L667) · [第 11 条 · 数量下限](条文补录101.lean#L404) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 13 条 · 义务](行为规范001.lean#L671) · [第 14 条 · 逐年办理](条文补录1201.lean#L273) · [第 15 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L675) · [第 17 条 · 义务](行为规范001.lean#L679) · [第 18 条 · 适用语境与履行义务](条文补录14203.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L683) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 义务](行为规范001.lean#L687) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 25 条 · 义务](行为规范001.lean#L691) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 27 条 · 可选办理方式](条文补录3101.lean#L236) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 29 条 · 义务](行为规范001.lean#L695) · [第 30 条 · 义务](行为规范001.lean#L699) · [第 31 条 · 义务](行为规范001.lean#L703) · [第 32 条 · 义务](行为规范001.lean#L707) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 34 条 · 义务](行为规范001.lean#L711) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 39 条 · 义务](行为规范001.lean#L715) · [第 40 条 · 义务](行为规范001.lean#L719) · [第 41 条 · 并列义务](条文补录401.lean#L548) · [第 42 条 · 并列两项任务](条文补录1101.lean#L208) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 44 条 · 义务](行为规范001.lean#L723) · [第 45 条 · 义务](行为规范001.lean#L727) · [第 46 条 · 义务](行为规范001.lean#L731) · [第 47 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 48 条 · 并列三项任务](条文补录1101.lean#L221) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 50 条 · 并列三项任务](条文补录1101.lean#L234) · [第 51 条 · 应为事项正反记录核对](条文补录14803.lean#L12) · [第 52 条 · 何时开始施行](条文补录001.lean#L2068) |
| [哈尔滨市应用散装水泥和预拌混凝土管理条例](原文/哈尔滨市应用散装水泥和预拌混凝土管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L815) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 义务](行为规范001.lean#L768) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 7 条 · 义务](行为规范001.lean#L772) · [第 8 条 · 鼓励职责核对](条文补录2801.lean#L182) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [11](哈尔滨市应用散装水泥和预拌混凝土管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L776) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 14 条 · 分项义务](条文补录301.lean#L831) · [第 15 条 · 义务](行为规范001.lean#L780) · [第 16 条 · 义务](行为规范001.lean#L784) · [第 17 条 · 并列义务](条文补录401.lean#L639) · [第 18 条 · 义务](行为规范001.lean#L788) · [第 19 条 · 将字限定与同案行为核对](条文补录8101.lean#L146) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 22 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 23 条 · 符合要求核对](条文补录3801.lean#L68) · [第 24 条 · 义务](行为规范001.lean#L792) · [第 25 条 · 罚款区间](数值规则.lean#L324) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L222) · [第 28 条 · 何时开始施行](条文补录14202.lean#L266) |
| [哈尔滨市房地产经纪管理条例](原文/哈尔滨市房地产经纪管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 并列三项任务](条文补录1101.lean#L273) · [第 7 条 · 义务](行为规范001.lean#L806) · [第 8 条 · 义务](行为规范001.lean#L810) · [第 9 条 · 义务](行为规范001.lean#L814) · [第 10 条 · 主体权利行使](条文补录901.lean#L233) · [第 11 条 · 日数余量](条文补录001.lean#L2403) · [第 12 条 · 期限余量](数值规则.lean#L361) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 14 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 15 条 · 公示公开要求](条文补录2401.lean#L63) · [第 16 条 · 条件义务](条文补录401.lean#L665) · [第 17 条 · 并列行为核对](条文补录2301.lean#L124) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 19 条 · 任一情形](条文补录001.lean#L2417) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 21 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 22 条 · 义务](行为规范001.lean#L818) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 24 条 · 义务](行为规范001.lean#L822) · [第 25 条 · 阶段义务](条文补录501.lean#L431) · [第 26 条 · 明示途径核对](条文补录2701.lean#L194) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 28 条 · 禁止行为](条文补录001.lean#L2433) · [第 29 条 · 工作日数余量](条文补录001.lean#L2456) · [第 30 条 · 分项禁止](条文补录301.lean#L875) · [第 31 条 · 义务](行为规范001.lean#L826) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 33 条 · 义务](行为规范001.lean#L830) · [第 34 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 35 条 · 义务](行为规范001.lean#L834) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 37 条 · 义务和禁令分句分别核对](条文补录10301.lean#L188) · [第 38 条 · 义务](行为规范001.lean#L838) · [第 39 条 · 罚款区间](条文补录001.lean#L2470) · [第 40 条 · 罚款区间](条文补录001.lean#L2485) · [第 41 条 · 任一情形](条文补录001.lean#L2509) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 44 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 45 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [46](哈尔滨市房地产经纪管理条例.lean#L11) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L138) · [第 48 条 · 已有规定转致核对](条文补录3301.lean#L236) · [第 49 条 · 何时开始施行](条文补录23801.lean#L14) |
| [哈尔滨市房屋使用安全管理条例](原文/哈尔滨市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 并列两项任务](条文补录1101.lean#L286) · [7](哈尔滨市房屋使用安全管理条例.lean#L11) · [第 8 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 9 条 · 条件禁止](条文补录401.lean#L678) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [11](哈尔滨市房屋使用安全管理条例.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L845) · [第 13 条 · 义务](行为规范001.lean#L849) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 16 条 · 条件义务](条文补录401.lean#L691) · [第 17 条 · 阶段义务](条文补录501.lean#L444) · [18](哈尔滨市房屋使用安全管理条例.lean#L42) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L281) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 21 条 · 并列行为核对](条文补录2301.lean#L138) · [第 22 条 · 并列行为核对](条文补录2301.lean#L152) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 24 条 · 期限余量](数值规则.lean#L374) · [第 25 条 · 立即办理](条文补录1201.lean#L325) · [第 26 条 · 制定编制主体](条文补录2201.lean#L207) · [第 27 条 · 义务](行为规范001.lean#L853) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 29 条 · 条件下的义务与禁止](条文补录601.lean#L482) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 31 条 · 条件义务](条文补录401.lean#L704) · [第 32 条 · 罚款区间](条文补录001.lean#L2530) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 34 条 · 罚款区间](条文补录001.lean#L2543) · [第 35 条 · 罚款区间](条文补录001.lean#L2558) · [第 36 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 37 条 · 法律法规转致](条文补录1001.lean#L65) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 39 条 · 排除适用与事项核对](条文补录8501.lean#L179) · [第 40 条 · 何时开始施行](条文补录14202.lean#L294) |
| [哈尔滨市技术市场条例](原文/哈尔滨市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1) | 35 | [1](哈尔滨市技术市场条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 4 条 · 义务和禁令分句分别核对](条文补录10301.lean#L204) · [第 5 条 · 义务](行为规范001.lean#L860) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 8 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 10 条 · 并列行为核对](条文补录2301.lean#L166) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L207) · [12](哈尔滨市技术市场条例.lean#L24) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 15 条 · 禁止行为](条文补录001.lean#L2571) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L864) · [第 18 条 · 义务](行为规范001.lean#L868) · [第 19 条 · 义务](行为规范001.lean#L872) · [第 20 条 · 义务](行为规范001.lean#L876) · [第 21 条 · 义务](行为规范001.lean#L880) · [22](哈尔滨市技术市场条例.lean#L37) · [第 23 条 · 禁止](行为规范001.lean#L884) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 26 条 · 日数余量](条文补录001.lean#L2590) · [第 27 条 · 可选决策程序](条文补录3101.lean#L250) · [第 28 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 29 条 · 比例下限](条文补录101.lean#L449) · [第 30 条 · 条件许可行为](条文补录901.lean#L246) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [32](哈尔滨市技术市场条例.lean#L50) · [第 33 条 · 罚款区间](数值规则.lean#L388) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 35 条 · 何时开始施行](条文补录14202.lean#L308) |
| [哈尔滨市文明行为促进条例](原文/哈尔滨市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L931) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 7 条 · 办理程度核对](条文补录2501.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L46) · [第 14 条 · 义务](行为规范001.lean#L50) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [17](哈尔滨市文明行为促进条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 19 条 · 鼓励事项](条文补录1501.lean#L138) · [第 20 条 · 鼓励事项](条文补录1501.lean#L152) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 22 条 · 义务](行为规范001.lean#L54) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 27 条 · 义务](行为规范001.lean#L58) · [第 28 条 · 鼓励职责核对](条文补录2801.lean#L195) · [第 29 条 · 开展活动](条文补录1701.lean#L207) · [第 30 条 · 并列义务](条文补录401.lean#L756) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 32 条 · 法律法规转致](条文补录1001.lean#L78) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 35 条 · 何时开始施行](条文补录14202.lean#L336) |
| [哈尔滨市机动车停车场管理条例](原文/哈尔滨市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L221) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 义务](行为规范001.lean#L891) · [第 7 条 · 条件义务](条文补录401.lean#L769) · [第 8 条 · 义务](行为规范001.lean#L895) · [第 9 条 · 义务](行为规范001.lean#L899) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L364) · [第 12 条 · 义务](行为规范001.lean#L903) · [第 13 条 · 义务](行为规范001.lean#L907) · [第 14 条 · 义务](行为规范001.lean#L911) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 17 条 · 分句条件义务](条文补录601.lean#L495) · [第 18 条 · 义务与禁止](条文补录601.lean#L508) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 20 条 · 阶段义务](条文补录501.lean#L470) · [第 21 条 · 阶段义务](条文补录501.lean#L483) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L325) · [23](哈尔滨市机动车停车场管理条例.lean#L11) · [第 24 条 · 明示途径核对](条文补录2701.lean#L233) · [第 25 条 · 日数余量](条文补录001.lean#L2617) · [第 26 条 · 日数余量](条文补录001.lean#L2635) · [第 27 条 · 期限余量](数值规则.lean#L416) · [第 28 条 · 分项义务](条文补录301.lean#L948) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 32 条 · 向字限定与同案行为核对](条文补录8101.lean#L161) · [第 33 条 · 适用语境与履行义务](条文补录14203.lean#L45) · [第 34 条 · 分项义务](条文补录301.lean#L971) · [35](哈尔滨市机动车停车场管理条例.lean#L29) · [第 36 条 · 任一情形](条文补录001.lean#L2648) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 38 条 · 分项义务](条文补录301.lean#L991) · [第 39 条 · 两项禁止](条文补录601.lean#L521) · [第 40 条 · 分句条件义务](条文补录601.lean#L534) · [第 41 条 · 制定编制主体](条文补录2201.lean#L220) · [第 42 条 · 义务](行为规范001.lean#L915) · [第 43 条 · 义务](行为规范001.lean#L919) · [第 44 条 · 义务](行为规范001.lean#L923) · [第 45 条 · 义务](行为规范001.lean#L927) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 48 条 · 罚款区间](条文补录001.lean#L2666) · [第 49 条 · 责令事项及前提核对](条文补录14201.lean#L11) · [第 50 条 · 处理依据转引核对](条文补录14201.lean#L29) · [第 51 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 52 条 · 可选参照与事项核对](条文补录8501.lean#L221) · [第 53 条 · 何时开始施行](条文补录14202.lean#L350) |
| [哈尔滨市档案管理条例](原文/哈尔滨市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [3](哈尔滨市档案管理条例.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 5 条 · 鼓励事项](条文补录1501.lean#L166) · [第 6 条 · 日数余量](条文补录002.lean#L101) · [7](哈尔滨市档案管理条例.lean#L26) · [第 8 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 11 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L48) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 15 条 · 分项义务](条文补录301.lean#L1062) · [第 16 条 · 义务](行为规范001.lean#L994) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 18 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 19 条 · 条件许可行为](条文补录901.lean#L259) · [第 20 条 · 条件义务](条文补录401.lean#L795) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 23 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 24 条 · 分项义务](条文补录301.lean#L1079) · [25](哈尔滨市档案管理条例.lean#L43) · [第 26 条 · 罚款区间](条文补录002.lean#L116) · [第 27 条 · 罚款区间](数值规则.lean#L470) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 29 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 30 条 · 何时开始施行](条文补录14202.lean#L378) |
| [哈尔滨市殡葬管理条例](原文/哈尔滨市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c) | 37 | [1](哈尔滨市殡葬管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1098) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 4 条 · 义务](行为规范001.lean#L1001) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 6 条 · 职责分工事项](条文补录801.lean#L401) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [10](哈尔滨市殡葬管理条例.lean#L26) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 12 条 · 办理程度核对](条文补录2501.lean#L260) · [第 13 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L220) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 17 条 · 周期办理](条文补录1201.lean#L364) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 19 条 · 选项和义务分句分别核对](条文补录10301.lean#L236) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 21 条 · 义务](行为规范001.lean#L1005) · [第 22 条 · 按项核对明列禁止](条文补录9301.lean#L182) · [第 23 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L48) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L206) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 28 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L252) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 30 条 · 罚款区间](条文补录002.lean#L131) · [第 31 条 · 罚款区间](数值规则.lean#L483) · [第 32 条 · 倍数罚款](条文补录101.lean#L473) · [第 33 条 · 倍数罚款](条文补录101.lean#L487) · [第 34 条 · 倍数罚款](条文补录101.lean#L501) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 37 条 · 何时开始施行](条文补录14202.lean#L392) |
| [哈尔滨市爱国卫生条例](原文/哈尔滨市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1218) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 分项义务](条文补录301.lean#L1234) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 8 条 · 加强工作](条文补录1701.lean#L337) · [第 9 条 · 义务](行为规范001.lean#L1137) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 11 条 · 推进职责核对](条文补录2801.lean#L247) · [第 12 条 · 推进职责核对](条文补录2801.lean#L260) · [第 13 条 · 及时办理](条文补录1201.lean#L403) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 15 条 · 并列三项任务](条文补录1101.lean#L403) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 17 条 · 并列三项任务](条文补录1101.lean#L416) · [第 18 条 · 鼓励事项](条文补录1501.lean#L180) · [第 19 条 · 并列五项任务](条文补录1101.lean#L429) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L337) · [第 21 条 · 条件许可行为](条文补录901.lean#L272) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L355) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 25 条 · 义务](行为规范001.lean#L1141) · [第 26 条 · 标准规范核对](条文补录1401.lean#L286) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 28 条 · 加强工作](条文补录1701.lean#L350) · [第 29 条 · 义务](行为规范001.lean#L1145) · [第 30 条 · 组织开展职责核对](条文补录2801.lean#L273) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 33 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 34 条 · 义务](行为规范001.lean#L1149) · [第 35 条 · 义务](行为规范001.lean#L1153) · [第 36 条 · 义务](行为规范001.lean#L1157) · [第 37 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 38 条 · 义务](行为规范001.lean#L1161) · [第 39 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [40](哈尔滨市爱国卫生条例.lean#L11) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 42 条 · 罚款区间](数值规则.lean#L540) · [第 43 条 · 罚款区间](条文补录002.lean#L341) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 45 条 · 任一情形](条文补录002.lean#L354) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L320) · [第 47 条 · 何时开始施行](条文补录14202.lean#L451) |
| [哈尔滨市电梯安全管理条例](原文/哈尔滨市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1301) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 加强工作](条文补录1701.lean#L363) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 7 条 · 工作日数余量](条文补录002.lean#L390) · [第 8 条 · 标准规范核对](条文补录1401.lean#L299) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 10 条 · 条件义务](条文补录401.lean#L886) · [第 11 条 · 数量下限](条文补录101.lean#L517) · [第 12 条 · 分句条件禁止](条文补录601.lean#L651) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 14 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 17 条 · 日数余量](条文补录002.lean#L404) · [第 18 条 · 义务](行为规范002.lean#L39) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 22 条 · 条件义务](条文补录401.lean#L899) · [第 23 条 · 条件义务](条文补录401.lean#L912) · [第 24 条 · 组织职责核对](条文补录2801.lean#L286) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 26 条 · 主体权利行使](条文补录901.lean#L298) · [第 27 条 · 并列行为核对](条文补录2301.lean#L194) · [28](哈尔滨市电梯安全管理条例.lean#L15) · [第 29 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 30 条 · 工作日数余量](条文补录002.lean#L429) · [第 31 条 · 义务](行为规范002.lean#L43) · [第 32 条 · 义务](行为规范002.lean#L47) · [第 33 条 · 日数余量](条文补录002.lean#L443) · [第 34 条 · 阶段义务](条文补录501.lean#L561) · [第 35 条 · 工作日数余量](条文补录002.lean#L469) · [第 36 条 · 义务](行为规范002.lean#L51) · [第 37 条 · 日数余量](条文补录002.lean#L482) · [第 38 条 · 工作日数余量](条文补录002.lean#L496) · [第 39 条 · 分句条件义务](条文补录601.lean#L664) · [第 40 条 · 任一情形](条文补录002.lean#L510) · [第 41 条 · 数量下限](条文补录101.lean#L536) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 44 条 · 义务](行为规范002.lean#L55) · [第 45 条 · 义务](行为规范002.lean#L59) · [第 46 条 · 义务](行为规范002.lean#L63) · [第 47 条 · 及时办理](条文补录1201.lean#L416) · [第 48 条 · 阶段义务](条文补录501.lean#L574) · [第 49 条 · 义务](行为规范002.lean#L67) · [第 50 条 · 义务](行为规范002.lean#L71) · [第 51 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 52 条 · 义务](行为规范002.lean#L75) · [第 53 条 · 任一情形](条文补录002.lean#L527) · [第 54 条 · 罚款区间](条文补录002.lean#L545) · [第 55 条 · 罚款区间](条文补录002.lean#L561) · [第 56 条 · 罚款区间](条文补录002.lean#L580) · [第 57 条 · 罚款区间](条文补录002.lean#L598) · [第 58 条 · 任一情形](条文补录002.lean#L622) · [第 59 条 · 已有规定转致核对](条文补录3301.lean#L348) · [第 60 条 · 何时开始施行](条文补录14202.lean#L479) |
| [哈尔滨市磨盘山水库饮用水水源保护条例](原文/哈尔滨市磨盘山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 5 条 · 义务](行为规范002.lean#L82) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L67) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [8](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L36) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L391) · [第 10 条 · 义务](行为规范002.lean#L86) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L334) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 14 条 · 分项禁止](条文补录301.lean#L1317) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 义务](行为规范002.lean#L90) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 20 条 · 义务](行为规范002.lean#L94) · [第 21 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [23](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L53) · [第 24 条 · 禁止行为](条文补录002.lean#L638) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 27 条 · 义务](行为规范002.lean#L98) · [第 28 条 · 义务](行为规范002.lean#L102) · [第 29 条 · 义务](行为规范002.lean#L106) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L236) · [第 31 条 · 义务](行为规范002.lean#L110) · [第 32 条 · 及时办理](条文补录1201.lean#L429) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 34 条 · 义务](行为规范002.lean#L114) · [第 35 条 · 任一情形](条文补录002.lean#L656) · [第 36 条 · 罚款区间](条文补录002.lean#L672) · [第 37 条 · 罚款区间](条文补录002.lean#L685) · [第 38 条 · 罚款区间](条文补录002.lean#L698) · [第 39 条 · 罚款区间](数值规则.lean#L566) · [第 40 条 · 任一情形](条文补录002.lean#L721) · [第 41 条 · 罚款区间](条文补录002.lean#L743) · [42](哈尔滨市磨盘山水库饮用水水源保护条例.lean#L11) · [第 43 条 · 任一情形](条文补录002.lean#L756) · [第 44 条 · 何时开始施行](条文补录14202.lean#L493) |
| [哈尔滨市社会信用体系建设促进条例](原文/哈尔滨市社会信用体系建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1341) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 6 条 · 职责分工事项](条文补录801.lean#L461) · [第 7 条 · 义务](行为规范002.lean#L121) · [第 8 条 · 并列两项任务](条文补录1101.lean#L442) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 11 条 · 条件义务](条文补录401.lean#L925) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 13 条 · 办理程度核对](条文补录2501.lean#L273) · [第 14 条 · 义务](行为规范002.lean#L125) · [第 15 条 · 阶段义务](条文补录501.lean#L587) · [第 16 条 · 加强工作](条文补录1701.lean#L376) · [第 17 条 · 义务](行为规范002.lean#L129) · [第 18 条 · 并列两项任务](条文补录1101.lean#L455) · [第 19 条 · 并列两项任务](条文补录1101.lean#L468) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 21 条 · 义务](行为规范002.lean#L133) · [第 22 条 · 并列两项任务](条文补录1101.lean#L481) · [第 23 条 · 义务](行为规范002.lean#L137) · [第 24 条 · 公示公开要求](条文补录2401.lean#L89) · [第 25 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 29 条 · 义务](行为规范002.lean#L141) · [30](哈尔滨市社会信用体系建设促进条例.lean#L11) · [第 31 条 · 条件义务](条文补录401.lean#L938) · [第 32 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 34 条 · 分项禁止](条文补录301.lean#L1357) · [第 35 条 · 批准或同意等前提](条文补录501.lean#L600) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 37 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 39 条 · 工作日数余量](条文补录002.lean#L774) · [第 40 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 41 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 43 条 · 罚款区间](数值规则.lean#L579) · [第 44 条 · 已有规定转致核对](条文补录3301.lean#L362) · [第 45 条 · 何时开始施行](条文补录14202.lean#L507) |
| [哈尔滨市立法听证规定](原文/哈尔滨市立法听证规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [2](哈尔滨市立法听证规定.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 5 条 · 任一情形](条文补录002.lean#L788) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L266) · [第 7 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 8 条 · 主体许可行为](条文补录901.lean#L311) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 12 条 · 义务](行为规范002.lean#L148) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 14 条 · 数量下限](条文补录101.lean#L548) · [第 15 条 · 义务](行为规范002.lean#L152) · [第 16 条 · 明列依据与可选行为核对](条文补录7401.lean#L86) · [第 17 条 · 条件许可行为](条文补录901.lean#L324) · [第 18 条 · 义务](行为规范002.lean#L156) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 20 条 · 按时办理](条文补录1201.lean#L455) · [第 21 条 · 主体许可行为](条文补录901.lean#L337) · [第 22 条 · 列举情形之一](条文补录301.lean#L1375) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L292) · [第 24 条 · 办理程度核对](条文补录2501.lean#L286) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [26](哈尔滨市立法听证规定.lean#L34) · [第 27 条 · 分句条件义务](条文补录601.lean#L677) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 29 条 · 条件许可行为](条文补录901.lean#L350) · [第 30 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 32 条 · 可选行为记录](条文补录9901.lean#L88) · [第 33 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 34 条 · 同一记录可选事项核对](条文补录6701.lean#L379) · [35](哈尔滨市立法听证规定.lean#L50) · [第 36 条 · 期限余量](数值规则.lean#L592) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 38 条 · 分句条件义务](条文补录601.lean#L690) · [第 39 条 · 分项义务](条文补录301.lean#L1395) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 41 条 · 任一情形](条文补录002.lean#L806) · [第 42 条 · 主体许可行为](条文补录901.lean#L363) · [第 43 条 · 条件义务](条文补录401.lean#L951) · [第 44 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 45 条 · 义务](行为规范002.lean#L160) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 48 条 · 分句条件义务](条文补录601.lean#L703) · [第 49 条 · 条件许可行为](条文补录901.lean#L376) · [第 50 条 · 办理管理主体](条文补录2201.lean#L272) · [第 51 条 · 何时开始施行](条文补录14202.lean#L521) |
| [哈尔滨市金上京遗址保护条例](原文/哈尔滨市金上京遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 义务](行为规范002.lean#L178) · [第 6 条 · 义务](行为规范002.lean#L182) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L312) · [第 9 条 · 日数余量](条文补录002.lean#L864) · [第 10 条 · 层级履行核对](条文补录4701.lean#L88) · [第 11 条 · 组织活动](条文补录1701.lean#L402) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 14 条 · 分项禁止](条文补录301.lean#L1417) · [15](哈尔滨市金上京遗址保护条例.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 18 条 · 条件义务](条文补录401.lean#L977) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 20 条 · 阶段义务](条文补录501.lean#L626) · [第 21 条 · 义务](行为规范002.lean#L186) · [第 22 条 · 义务](行为规范002.lean#L190) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 24 条 · 义务](行为规范002.lean#L194) · [第 25 条 · 义务](行为规范002.lean#L198) · [第 26 条 · 义务](行为规范002.lean#L202) · [第 27 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 28 条 · 罚款区间](数值规则.lean#L620) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L390) · [第 30 条 · 何时开始施行](条文补录002.lean#L878) |
| [哈尔滨市雷电灾害防御条例](原文/哈尔滨市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1478) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 7 条 · 鼓励事项](条文补录1501.lean#L222) · [8](哈尔滨市雷电灾害防御条例.lean#L11) · [第 9 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [10](哈尔滨市雷电灾害防御条例.lean#L27) · [11](哈尔滨市雷电灾害防御条例.lean#L65) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 13 条 · 鼓励事项](条文补录1501.lean#L236) · [14](哈尔滨市雷电灾害防御条例.lean#L75) · [第 15 条 · 逐年办理](条文补录1201.lean#L481) · [第 16 条 · 分项义务](条文补录301.lean#L1494) · [第 17 条 · 及时办理](条文补录1201.lean#L494) · [第 18 条 · 并列行为核对](条文补录2301.lean#L222) · [第 19 条 · 阶段义务](条文补录501.lean#L639) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 21 条 · 周期办理](条文补录1201.lean#L507) · [第 22 条 · 罚款区间](数值规则.lean#L639) · [第 23 条 · 追责前提及认定核对](条文补录13701.lean#L299) · [第 24 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 25 条 · 已有规定转致核对](条文补录3301.lean#L404) · [第 26 条 · 何时开始施行](条文补录002.lean#L904) |
| [哈尔滨市高水平开放促进条例](原文/哈尔滨市高水平开放促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60) | 18 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1518) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 及时办理](条文补录1201.lean#L520) · [第 6 条 · 义务](行为规范002.lean#L228) · [第 7 条 · 支持职责核对](条文补录2801.lean#L325) · [第 8 条 · 义务](行为规范002.lean#L232) · [9](哈尔滨市高水平开放促进条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L236) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 义务](行为规范002.lean#L240) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 14 条 · 义务](行为规范002.lean#L244) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L363) · [第 16 条 · 义务](行为规范002.lean#L248) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [18](施行日期.lean#L1) |
| [哈尔滨市东北抗联文化保护传承条例](原文/哈尔滨市东北抗联文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L65) · [第 6 条 · 及时办理](条文补录1201.lean#L13) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 8 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 9 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 10 条 · 组织开展活动](条文补录1701.lean#L25) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 并列原则核对](条文补录1401.lean#L13) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 21 条 · 并列义务](条文补录401.lean#L28) · [第 22 条 · 分句条件义务](条文补录601.lean#L14) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L14) |
| [哈尔滨市人民代表大会及其常务委员会立法条例](原文/哈尔滨市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 5 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 13 条 · 义务](行为规范001.lean#L158) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 15 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L162) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L166) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L93) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 派员职责核对](条文补录2801.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 38 条 · 过半数](条文补录101.lean#L25) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 40 条 · 派员职责核对](条文补录2801.lean#L26) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 并列义务](条文补录401.lean#L106) · [第 43 条 · 分句条件义务](条文补录601.lean#L66) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 报告报送要求](条文补录2401.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L170) · [第 48 条 · 义务](行为规范001.lean#L174) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 50 条 · 过半数](条文补录101.lean#L38) · [第 51 条 · 可选办理方式](条文补录3101.lean#L96) · [第 52 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 53 条 · 决定审批主体](条文补录2201.lean#L25) · [第 54 条 · 报告报送要求](条文补录2401.lean#L24) · [第 55 条 · 登记备案要求](条文补录2401.lean#L37) · [第 56 条 · 阶段义务](条文补录501.lean#L41) · [第 57 条 · 直接负责事项](条文补录801.lean#L41) · [第 58 条 · 义务](行为规范001.lean#L178) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 61 条 · 决定审批主体](条文补录2201.lean#L38) · [第 62 条 · 过半数](条文补录101.lean#L53) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 65 条 · 期限余量](数值规则.lean#L24) · [第 66 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 67 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 68 条 · 义务](行为规范001.lean#L182) · [第 69 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 70 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 71 条 · 条件义务](条文补录401.lean#L119) · [第 72 条 · 并列行为核对](条文补录2301.lean#L12) · [第 73 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 74 条 · 可选决策程序](条文补录3101.lean#L110) · [第 75 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 76 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 77 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 78 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 79 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 80 条 · 日数余量](条文补录001.lean#L77) · [第 81 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 82 条 · 何时开始施行](条文补录14202.lean#L42) |
| [哈尔滨市全民体育健身条例](原文/哈尔滨市全民体育健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 并列三项任务](条文补录1101.lean#L65) · [第 13 条 · 鼓励事项](条文补录1501.lean#L68) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 标准规范核对](条文补录1401.lean#L39) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 数量下限](条文补录101.lean#L66) · [第 22 条 · 明确事项核对](条文补录3001.lean#L25) · [第 23 条 · 分项义务](条文补录301.lean#L84) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 及时办理](条文补录1201.lean#L65) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 30 条 · 何时开始施行](条文补录14202.lean#L56) |
| [哈尔滨市冰雪运动及冰雪运动产业发展促进条例](原文/哈尔滨市冰雪运动及冰雪运动产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L184) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 及时办理](条文补录1201.lean#L91) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 义务](行为规范001.lean#L246) · [第 9 条 · 义务](行为规范001.lean#L250) · [第 10 条 · 组织活动](条文补录1701.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L254) · [第 12 条 · 并列义务](条文补录401.lean#L171) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 15 条 · 并列义务](条文补录401.lean#L184) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L258) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 并列义务](条文补录401.lean#L197) · [第 22 条 · 何时开始施行](条文补录001.lean#L369) |
| [哈尔滨市劳动保障监察条例](原文/哈尔滨市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录14810.lean#L12) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 听取职责核对](条文补录2801.lean#L65) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L265) · [第 11 条 · 条件权利行使](条文补录901.lean#L38) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 14 条 · 分项义务](条文补录301.lean#L200) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 17 条 · 工作日数余量](条文补录001.lean#L382) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 19 条 · 数量上限](条文补录101.lean#L109) · [第 20 条 · 列举情形之一](条文补录301.lean#L220) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 22 条 · 期限余量](数值规则.lean#L83) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 24 条 · 分句条件义务](条文补录601.lean#L131) · [第 25 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 26 条 · 罚款区间](条文补录001.lean#L399) · [第 27 条 · 罚款区间](条文补录001.lean#L414) · [第 28 条 · 何时开始施行](条文补录14202.lean#L84) |
| [哈尔滨市城市环卫作业人员安全保障条例](原文/哈尔滨市城市环卫作业人员安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L430) · [第 10 条 · 并列三项任务](条文补录1101.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L434) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 加强工作](条文补录1701.lean#L168) · [第 14 条 · 义务](行为规范001.lean#L438) · [第 15 条 · 义务](行为规范001.lean#L442) · [第 16 条 · 阶段义务](条文补录501.lean#L262) · [第 17 条 · 阶段义务](条文补录501.lean#L275) · [第 18 条 · 机构身份与禁止事项记录](条文补录13401.lean#L10) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 20 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 21 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L446) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 24 条 · 阶段义务](条文补录501.lean#L288) · [第 25 条 · 义务与禁止](条文补录601.lean#L300) · [第 26 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 27 条 · 罚款区间](数值规则.lean#L193) · [第 28 条 · 何时开始施行](条文补录14202.lean#L154) |
| [哈尔滨市客运出租汽车管理条例](原文/哈尔滨市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L580) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L738) · [第 5 条 · 职责分工事项](条文补录801.lean#L251) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L742) · [第 9 条 · 条件义务](条文补录401.lean#L561) · [第 10 条 · 工作日数余量](条文补录001.lean#L2081) · [第 11 条 · 工作日数余量](条文补录001.lean#L2096) · [第 12 条 · 义务](行为规范001.lean#L746) · [第 13 条 · 条件义务](条文补录401.lean#L574) · [第 14 条 · 条件义务](条文补录401.lean#L587) · [第 15 条 · 列举情形之一](条文补录301.lean#L597) · [第 16 条 · 全部条件](条文补录001.lean#L2111) · [第 17 条 · 全部条件](条文补录001.lean#L2129) · [第 18 条 · 分项义务](条文补录301.lean#L624) · [第 19 条 · 工作日数余量](条文补录001.lean#L2149) · [第 20 条 · 任一情形](条文补录001.lean#L2165) · [第 21 条 · 任一情形](条文补录001.lean#L2183) · [第 22 条 · 参加职责核对](条文补录2801.lean#L156) · [第 23 条 · 日数余量](条文补录001.lean#L2201) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 25 条 · 期限余量](数值规则.lean#L310) · [第 26 条 · 条件义务](条文补录401.lean#L600) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 29 条 · 逐项履行和适用性核对](条文补录7901.lean#L67) · [第 30 条 · 分项义务](条文补录301.lean#L645) · [第 31 条 · 分项义务](条文补录301.lean#L670) · [第 32 条 · 分项义务](条文补录301.lean#L689) · [第 33 条 · 分项义务](条文补录301.lean#L710) · [第 34 条 · 分项义务](条文补录301.lean#L736) · [第 35 条 · 分项义务](条文补录301.lean#L754) · [第 36 条 · 周期办理](条文补录1201.lean#L299) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 38 条 · 义务](行为规范001.lean#L750) · [第 39 条 · 并列行为核对](条文补录2301.lean#L96) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 41 条 · 日数余量](条文补录001.lean#L2219) · [第 42 条 · 条件义务](条文补录401.lean#L613) · [第 43 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 44 条 · 任一情形](条文补录001.lean#L2234) · [第 45 条 · 分项义务](条文补录301.lean#L779) · [第 46 条 · 任一情形](条文补录001.lean#L2251) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 48 条 · 任一情形](条文补录001.lean#L2266) · [第 49 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L148) · [第 50 条 · 罚款区间](条文补录001.lean#L2282) · [第 51 条 · 罚款区间](条文补录001.lean#L2306) · [第 52 条 · 罚款区间](条文补录001.lean#L2329) · [第 53 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 54 条 · 所列节点之后的承办核对](条文补录10601.lean#L80) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L194) · [第 56 条 · 何时开始施行](条文补录14202.lean#L238) |
| [哈尔滨市寒冷季节室外劳动保护规定](原文/哈尔滨市寒冷季节室外劳动保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 3 条 · 职责分工事项](条文补录801.lean#L266) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 义务限定核对·接收方](条文补录10001.lean#L54) · [第 7 条 · 禁止](行为规范001.lean#L35) · [第 8 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 10 条 · 何时开始施行](条文补录14202.lean#L252) |
| [哈尔滨市居家养老服务设施条例](原文/哈尔滨市居家养老服务设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域和事项](条文补录301.lean#L799) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列三项任务](条文补录1101.lean#L247) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 会同办理](条文补录1201.lean#L312) · [第 7 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 8 条 · 阶段义务](条文补录501.lean#L418) · [第 9 条 · 并列义务](条文补录401.lean#L626) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 12 条 · 主体许可行为](条文补录901.lean#L181) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 14 条 · 条件许可行为](条文补录901.lean#L194) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 21 条 · 义务](行为规范001.lean#L757) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L208) · [第 24 条 · 义务](行为规范001.lean#L761) · [第 25 条 · 何时开始施行](条文补录001.lean#L2342) |
| [哈尔滨市建筑市场管理规定](原文/哈尔滨市建筑市场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 普遍禁止](条文补录701.lean#L118) · [第 7 条 · 期限余量](数值规则.lean#L346) · [第 8 条 · 罚款区间](条文补录001.lean#L2355) · [第 9 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 10 条 · 数量上限](条文补录101.lean#L416) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 12 条 · 倍数罚款](条文补录101.lean#L432) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L316) · [第 14 条 · 罚款区间](条文补录001.lean#L2370) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 16 条 · 条件义务](条文补录401.lean#L652) · [第 17 条 · 完整前件与应办分支](条文补录13201.lean#L62) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 19 条 · 主体许可行为](条文补录901.lean#L207) · [第 20 条 · 选项和选项分句分别核对](条文补录10301.lean#L172) · [第 21 条 · 分句条件义务](条文补录601.lean#L443) · [第 22 条 · 义务与禁止](条文补录601.lean#L456) · [第 23 条 · 主体许可行为](条文补录901.lean#L220) · [第 24 条 · 罚款区间](条文补录001.lean#L2387) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 26 条 · 标准规范核对](条文补录1401.lean#L208) · [第 27 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 分项禁止](条文补录301.lean#L851) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 30 条 · 义务](行为规范001.lean#L799) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 33 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 36 条 · 何时开始施行](条文补录14202.lean#L280) |
| [哈尔滨市摩托车管理规定](原文/哈尔滨市摩托车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda) | 11 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 4 条 · 制定文件](条文补录1601.lean#L272) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 9 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 11 条 · 何时开始施行](条文补录001.lean#L2604) |
| [哈尔滨市改造后老旧住宅小区物业管理规定](原文/哈尔滨市改造后老旧住宅小区物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L894) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 分项义务](条文补录301.lean#L910) · [第 6 条 · 周期办理](条文补录1201.lean#L338) · [第 7 条 · 条件义务](条文补录401.lean#L717) · [第 8 条 · 阶段义务](条文补录501.lean#L457) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 10 条 · 条件义务](条文补录401.lean#L730) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L743) · [第 15 条 · 期限余量](数值规则.lean#L401) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [第 17 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L250) · [第 19 条 · 何时开始施行](条文补录14202.lean#L322) |
| [哈尔滨市松花江新发饮用水水源保护条例](原文/哈尔滨市松花江新发饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L1011) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L934) · [第 6 条 · 开展活动](条文补录1701.lean#L220) · [第 7 条 · 并列行为核对](条文补录2301.lean#L180) · [第 8 条 · 标准规范核对](条文补录1401.lean#L234) · [第 9 条 · 义务](行为规范001.lean#L938) · [第 10 条 · 禁止行为](条文补录001.lean#L2681) · [第 11 条 · 禁止行为](条文补录001.lean#L2696) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 14 条 · 组织开展活动](条文补录1701.lean#L233) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L942) · [第 17 条 · 加强工作](条文补录1701.lean#L246) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L946) · [第 21 条 · 阶段义务](条文补录501.lean#L496) · [第 22 条 · 分句条件义务](条文补录601.lean#L547) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 24 条 · 并列三项任务](条文补录1101.lean#L299) · [第 25 条 · 义务](行为规范001.lean#L950) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L176) · [第 27 条 · 义务](行为规范001.lean#L954) · [第 28 条 · 义务](行为规范001.lean#L958) · [第 29 条 · 义务](行为规范001.lean#L962) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 31 条 · 罚款区间](条文补录001.lean#L2713) · [第 32 条 · 罚款区间](条文补录002.lean#L14) · [第 33 条 · 罚款区间](数值规则.lean#L429) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L264) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 36 条 · 何时开始施行](条文补录002.lean#L29) |
| [哈尔滨市松花江沿江旅游发展促进条例](原文/哈尔滨市松花江沿江旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L1028) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 6 条 · 阶段禁止](条文补录501.lean#L509) · [第 7 条 · 并列三项任务](条文补录1101.lean#L312) · [第 8 条 · 并列四项任务](条文补录1101.lean#L325) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 10 条 · 加强工作](条文补录1701.lean#L259) · [第 11 条 · 支持职责核对](条文补录2801.lean#L208) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L969) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 18 条 · 鼓励支持职责核对](条文补录2801.lean#L221) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 20 条 · 结合情形核对](条文补录2701.lean#L246) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 23 条 · 加强工作](条文补录1701.lean#L272) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 25 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 26 条 · 引导职责核对](条文补录2801.lean#L234) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 30 条 · 加强工作](条文补录1701.lean#L285) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 32 条 · 并列两项任务](条文补录1101.lean#L338) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 34 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 38 条 · 加强工作](条文补录1701.lean#L298) · [第 39 条 · 并列五项任务](条文补录1101.lean#L351) · [第 40 条 · 并列义务](条文补录401.lean#L782) · [第 41 条 · 办理程度核对](条文补录2501.lean#L247) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L278) · [第 43 条 · 何时开始施行](条文补录002.lean#L42) |
| [哈尔滨市查处假冒巡游出租汽车若干规定](原文/哈尔滨市查处假冒巡游出租汽车若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132) | 9 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 2 条 · 地域和事项](条文补录301.lean#L1045) · [第 3 条 · 决定审批主体](条文补录2201.lean#L233) · [第 4 条 · 义务](行为规范001.lean#L976) · [第 5 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L412) · [第 7 条 · 分句条件义务](条文补录601.lean#L573) · [第 8 条 · 期限余量](数值规则.lean#L442) · [第 9 条 · 何时开始施行](条文补录14202.lean#L364) |
| [哈尔滨市校车安全管理条例](原文/哈尔滨市校车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 并列三项任务](条文补录1101.lean#L364) · [第 5 条 · 加强工作](条文补录1701.lean#L311) · [第 6 条 · 明示途径核对](条文补录2701.lean#L259) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 8 条 · 工作日数余量](条文补录002.lean#L55) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 10 条 · 分句条件义务](条文补录601.lean#L586) · [第 11 条 · 期限余量](数值规则.lean#L456) · [第 12 条 · 全部条件](条文补录002.lean#L70) · [第 13 条 · 数量下限](条文补录101.lean#L462) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 15 条 · 登记备案要求](条文补录2401.lean#L76) · [第 16 条 · 义务](行为规范001.lean#L983) · [第 17 条 · 义务](行为规范001.lean#L987) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 19 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L292) · [第 24 条 · 何时开始施行](条文补录002.lean#L88) |
| [哈尔滨市民营企业促进条例](原文/哈尔滨市民营企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 义务](行为规范001.lean#L1012) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 及时办理](条文补录1201.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L1016) · [第 8 条 · 义务](行为规范001.lean#L1020) · [第 9 条 · 义务限定核对·实施方](条文补录10001.lean#L75) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L97) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 12 条 · 阶段禁止](条文补录501.lean#L522) · [第 13 条 · 条件义务](条文补录401.lean#L808) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 15 条 · 义务](行为规范001.lean#L1024) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 17 条 · 决定审批主体](条文补录2201.lean#L246) · [第 18 条 · 义务](行为规范001.lean#L1028) · [第 19 条 · 义务](行为规范001.lean#L1032) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 22 条 · 完整前件与禁止分支](条文补录13201.lean#L79) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 24 条 · 义务](行为规范001.lean#L1036) · [第 25 条 · 义务](行为规范001.lean#L1040) · [第 26 条 · 义务](行为规范001.lean#L1044) · [第 27 条 · 义务](行为规范001.lean#L1048) · [第 28 条 · 义务](行为规范001.lean#L1052) · [第 29 条 · 分项义务](条文补录301.lean#L1114) · [第 30 条 · 期限余量](数值规则.lean#L496) · [第 31 条 · 义务](行为规范001.lean#L1056) · [第 32 条 · 并列三项任务](条文补录1101.lean#L377) · [第 33 条 · 义务](行为规范001.lean#L1060) · [第 34 条 · 义务](行为规范001.lean#L1064) · [第 35 条 · 分项禁止](条文补录301.lean#L1135) · [第 36 条 · 条件义务](条文补录401.lean#L821) · [第 37 条 · 义务与禁止](条文补录601.lean#L599) · [第 38 条 · 义务](行为规范001.lean#L1068) · [第 39 条 · 义务](行为规范001.lean#L1072) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 任一情形](条文补录002.lean#L144) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 46 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 47 条 · 何时开始施行](条文补录14202.lean#L409) |
| [哈尔滨市水生态监测条例](原文/哈尔滨市水生态监测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3) | 34 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1157) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L431) · [第 5 条 · 并列三项任务](条文补录1101.lean#L390) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 7 条 · 义务](行为规范001.lean#L1079) · [第 8 条 · 义务](行为规范001.lean#L1083) · [第 9 条 · 全部条件](条文补录002.lean#L163) · [第 10 条 · 义务](行为规范001.lean#L1087) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L535) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 15 条 · 条件义务](条文补录401.lean#L834) · [第 16 条 · 义务](行为规范001.lean#L1091) · [第 17 条 · 义务](行为规范001.lean#L1095) · [第 18 条 · 义务](行为规范001.lean#L1099) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 21 条 · 义务](行为规范001.lean#L1103) · [第 22 条 · 义务](行为规范001.lean#L1107) · [第 23 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L96) · [第 24 条 · 义务](行为规范001.lean#L1111) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L300) · [第 26 条 · 办理管理主体](条文补录2201.lean#L259) · [第 27 条 · 任一情形](条文补录002.lean#L180) · [第 28 条 · 罚款区间](条文补录002.lean#L199) · [第 29 条 · 罚款区间](数值规则.lean#L512) · [第 30 条 · 任一情形](条文补录002.lean#L212) · [第 31 条 · 任一情形](条文补录002.lean#L228) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L306) · [第 34 条 · 何时开始施行](条文补录14202.lean#L423) |
| [哈尔滨市河道管理条例](原文/哈尔滨市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 5 条 · 义务](行为规范001.lean#L1118) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 7 条 · 规定要求核对](条文补录1401.lean#L260) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 16 条 · 分句条件义务](条文补录601.lean#L625) · [第 17 条 · 工作日数余量](条文补录002.lean#L244) · [第 18 条 · 阶段义务](条文补录501.lean#L548) · [第 19 条 · 义务](行为规范001.lean#L1122) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L208) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [第 22 条 · 条件义务](条文补录401.lean#L847) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 24 条 · 适用语境与履行义务](条文补录15003.lean#L11) · [第 25 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 26 条 · 分项禁止](条文补录301.lean#L1173) · [第 27 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 28 条 · 普遍禁止](条文补录701.lean#L144) · [第 29 条 · 义务](行为规范001.lean#L1126) · [第 30 条 · 规划方案核对](条文补录1401.lean#L273) · [第 31 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L267) · [第 32 条 · 期限余量](数值规则.lean#L525) · [第 33 条 · 分项义务](条文补录301.lean#L1197) · [第 34 条 · 义务](行为规范001.lean#L1130) · [第 35 条 · 罚款区间](条文补录002.lean#L257) · [第 36 条 · 罚款区间](条文补录002.lean#L274) · [第 37 条 · 罚款区间](条文补录002.lean#L289) · [第 38 条 · 罚款区间](条文补录002.lean#L302) · [第 39 条 · 罚款区间](条文补录002.lean#L315) · [第 40 条 · 限期指令核对](条文补录2601.lean#L166) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 42 条 · 罚款区间](条文补录002.lean#L328) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 何时开始施行](条文补录14202.lean#L437) |
| [哈尔滨市生活垃圾分类管理条例](原文/哈尔滨市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 首项核对办理规定](条文补录17501.lean#L75) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L157) · [第 8 条 · 义务](行为规范002.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L194) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 11 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 12 条 · 义务](行为规范002.lean#L16) · [第 13 条 · 义务](行为规范002.lean#L20) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 15 条 · 义务](行为规范002.lean#L24) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L373) · [第 17 条 · 制度运行与推行核对](条文补录14807.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L860) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 20 条 · 分项义务](条文补录301.lean#L1260) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 22 条 · 分项义务](条文补录301.lean#L1281) · [第 23 条 · 并列义务](条文补录401.lean#L873) · [第 24 条 · 义务](行为规范002.lean#L28) · [第 25 条 · 义务](行为规范002.lean#L32) · [第 26 条 · 条件许可行为](条文补录901.lean#L285) · [第 27 条 · 罚款区间](条文补录002.lean#L370) · [第 28 条 · 罚款区间](数值规则.lean#L553) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 31 条 · 追责前提及认定核对](条文补录13701.lean#L227) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L334) · [第 33 条 · 何时开始施行](条文补录14202.lean#L465) |
| [哈尔滨市违法建设防控和查处条例](原文/哈尔滨市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 7 条 · 规划方案核对](条文补录1401.lean#L312) · [第 8 条 · 组织开展活动](条文补录1701.lean#L389) · [第 9 条 · 日数余量](条文补录002.lean#L823) · [第 10 条 · 义务](行为规范002.lean#L167) · [第 11 条 · 分句条件义务](条文补录601.lean#L716) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 13 条 · 工作日数余量](条文补录002.lean#L838) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 15 条 · 期限余量](数值规则.lean#L605) · [第 16 条 · 数量下限](条文补录101.lean#L559) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L320) · [第 18 条 · 条件义务](条文补录401.lean#L964) · [第 19 条 · 并列行为核对](条文补录2301.lean#L208) · [第 20 条 · 阶段义务](条文补录501.lean#L613) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L479) · [第 23 条 · 义务](行为规范002.lean#L171) · [第 24 条 · 层级履行核对](条文补录4701.lean#L73) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 26 条 · 罚款区间](条文补录002.lean#L851) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L376) · [第 30 条 · 何时开始施行](条文补录14202.lean#L535) |
| [哈尔滨市院前医疗急救条例](原文/哈尔滨市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1440) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L325) · [第 5 条 · 条件义务](条文补录401.lean#L990) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 7 条 · 职责分工事项](条文补录801.lean#L506) · [第 8 条 · 分项义务](条文补录301.lean#L1456) · [第 9 条 · 义务](行为规范002.lean#L209) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 11 条 · 义务](行为规范002.lean#L213) · [第 12 条 · 禁止](行为规范002.lean#L217) · [第 13 条 · 周期办理](条文补录1201.lean#L468) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 15 条 · 加强工作](条文补录1701.lean#L415) · [第 16 条 · 义务](行为规范002.lean#L221) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 19 条 · 分句条件义务](条文补录601.lean#L729) · [第 20 条 · 条件义务](条文补录401.lean#L1003) · [第 21 条 · 义务与禁止](条文补录601.lean#L742) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 26 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 27 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 28 条 · 何时开始施行](条文补录002.lean#L891) |
| [哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释](原文/哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161d00793fa0868) | 待核 | [原文第 30 行](原文/哈尔滨市人大常委会关于《哈尔滨市城市规划条例》第七十七条使用问题的解释.md?plain=1#L30) · [节选 · 日照间距旧规可选条件](条文节选.lean#L8) |
| [哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定](原文/哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9a9530d4784) | 待核 | [原文第 22 行](原文/哈尔滨市人大常委会关于禁止燃放烟花爆竹的决定.md?plain=1#L22) · [节选 · 禁放区域中的四处](条文节选.lean#L32) |
| [哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b215b0e8c19e4) | 待核 | [原文第 25 行](原文/哈尔滨市人民代表大会常务委员会关于机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L25) · [节选 · 原机关继续承担职责](条文节选.lean#L56) |
| [哈尔滨市机动车排气污染防治条例](原文/哈尔滨市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f14e42b023f) | 待核 | [原文第 28 行](原文/哈尔滨市机动车排气污染防治条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L78) |
| [哈尔滨市燃煤污染防治条例](原文/哈尔滨市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b6a05d2597e) | 待核 | [原文第 29 行](原文/哈尔滨市燃煤污染防治条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L98) |
| [哈尔滨市节约用水条例](原文/哈尔滨市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128850b8d3d01) | 待核 | [原文第 42 行](原文/哈尔滨市节约用水条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L118) |
| [哈尔滨市防止二手烟草烟雾危害条例](原文/哈尔滨市防止二手烟草烟雾危害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b46a82558c2) | 待核 | [原文第 21 行](原文/哈尔滨市防止二手烟草烟雾危害条例.md?plain=1#L21) · [节选 · 适用范围](条文节选.lean#L138) |
