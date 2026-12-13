# 宝鸡市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 469 / 469 个可计条号，其中 459 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宝鸡市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713)

索引公布日 2021-05-12，施行日 2021-08-01。

> 第五条　市、县（区）公安机关负责犬只的登记和年检，捕捉流浪犬，捕杀狂犬，查处相关违法行为等工作。
> 城市管理执法部门负责查处犬只影响市容环境卫生的行为，指导、监督公共场所禁止犬只进入的标志设置等工作。
> 农业农村部门负责犬只的免疫、检疫，流浪犬只的收容管理，犬只尸体的无害化处理，犬类狂犬病疫情监测等工作。
> 卫生健康部门负责对人患狂犬病的防治和疫情监测、健康教育等工作。
> 市场监督管理部门负责犬只经营活动的监督管理。
> 住房和城乡建设部门负责督促物业服务企业或者其他管理人做好管理区域内违法养犬行为的劝阻、报告等工作。

[第 5 条 · 养犬登记和年检 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记和年检。市、县（区）公安机关负责犬只登记和年检。 -/
inductive DogAdministration where
  | registration | annualReview | businessSupervision
def responsibleOrgan : DogAdministration → String
  | .registration | .annualReview => "公安机关"
  | .businessSupervision => "市场监督管理部门"
theorem registrationAndReview :
    responsibleOrgan .registration = responsibleOrgan .annualReview := rfl
example : responsibleOrgan .annualReview = "公安机关" := by decide
example : responsibleOrgan .businessSupervision ≠ "公安机关" := by decide
```

</details>

> 第六条　社区居民委员会、村民委员会应当协助相关部门做好本辖区犬只登记、防疫以及养犬纠纷调解等管理工作，开展依法养犬、文明养犬宣传活动，引导、督促养犬人遵守养犬行为规范。
> 业主大会可以将有关养犬事项纳入管理规约，并监督实施。
> 物业服务企业或者其他管理人应当开展依法文明养犬的宣传教育，对违法养犬行为进行劝阻，并向有关行政管理部门报告。

[第 6 条 · 物业管理人对违法养犬的处置 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理人对违法养犬的处置。物业服务企业或者其他管理人应当劝阻并向有关行政管理部门报告。 -/
def managerResponse (unlawful warned reported : Bool) : Bool :=
  !unlawful || (warned && reported)
theorem warningAloneInsufficient : managerResponse true true false = false := by decide
example : managerResponse true true true = true := by decide
example : managerResponse false false false = true := by decide
```

</details>

> 第十三条　重点管理区内申请养犬登记，应具备下列条件：
> （一）具有完全民事行为能力；
> （二）具有本市户籍或者居住证；
> （三）已为犬只接种狂犬病疫苗；
> （四）无遗弃、虐待犬只的处罚记录；
> （五）三年内无犬只被没收的记录；
> （六）饲养犬只未列入禁养名录，养犬数量符合规定。
> 鼓励养犬人对饲养的犬只实施绝育，对绝育的犬只登记或年检时可以适当减免限制养犬管理费用。

[第 13 条 · 重点管理区养犬登记的民事能力与身份条件 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区养犬登记的民事能力与身份条件。申请人须具有完全民事行为能力，并具有本市户籍或者居住证。 -/
def applicantCapacityAndResidence (fullCapacity localHousehold permit : Bool) : Bool :=
  fullCapacity && (localHousehold || permit)
theorem residencePermitSufficesForIdentity :
    applicantCapacityAndResidence true false true = true := by decide
example : applicantCapacityAndResidence true true false = true := by decide
example : applicantCapacityAndResidence false true true = false := by decide
```

</details>

> 第十八条　养犬人发现饲养的犬只疑似感染狂犬病或者其他严重人畜共患传染性疫病的，应当立即向所在地农业农村部门或者动物疫病预防控制机构报告，并迅速采取隔离等控制措施，防止动物疫情扩散。
> 发生狂犬病疫情时，市、县（区）人民政府及有关部门应当根据疫情划定疫点、疫区，并依法采取紧急防控措施，养犬人应当无条件予以配合。

[第 18 条 · 养犬人发现疑似动物疫病时立即报告 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人发现疑似动物疫病时立即报告。养犬人发现饲养犬只疑似狂犬病或其他严重人畜共患传染性疫病，立即报所在地农业农村部门或动物疫病防控机构 -/
def suspectedZoonosisReporting (keeper suspectedRabies suspectedSeriousZoonosis reportedImmediately localAgricultureAuthority localAnimalDiseaseAgency : Bool) : Bool :=
  keeper && (suspectedRabies || suspectedSeriousZoonosis) && reportedImmediately && (localAgricultureAuthority || localAnimalDiseaseAgency)

theorem suspectedZoonosisReportingBoundary :
    suspectedZoonosisReporting true true true true true true = true ∧ suspectedZoonosisReporting true true true false true true = false := by decide

example : suspectedZoonosisReporting true true true true true true = true := by decide
example : suspectedZoonosisReporting true true true false true true = false := by decide
```

</details>

> 第二十二条　禁止携犬进入下列场所：
> （一）党政机关、医疗机构、教育机构、公共服务办事大厅等；
> （二）影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育场馆、档案馆、纪念馆、城市展览馆等；
> （三）宾馆、商场、餐饮场所；
> （四）风景名胜区、文物保护单位；
> （五）公共交通工具；
> （六）法律、法规规定的其他公共场所。
> 前款规定以外的场所，禁止携犬进入的，应当设置明显标识。

[第 22 条 · 禁入场所及标识 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁入场所及标识。列举场所禁止携犬进入，列举外实行禁入的场所应当设置明显标识。 -/
def entryRule (listed otherwiseProhibited : Bool) : Bool × Bool :=
  (listed || otherwiseProhibited, !listed && otherwiseProhibited)
theorem otherProhibitionNeedsSign : entryRule false true = (true, true) := by decide
example : entryRule true false = (true, false) := by decide
example : entryRule false false = (false, false) := by decide
```

</details>

> 第二十三条　重点管理区内个人携犬外出，应当遵守下列规范：
> （1） 为犬只佩戴有效犬牌，由完全民事行为能力人使用牵引带牵领；牵引带不得超过1.5米，在行人拥挤时自觉收紧牵引带；
> （二）为犬只佩戴嘴套；
> （三）主动避让老年人、残疾人、孕妇和未成年人；
> （四）携犬乘坐电梯时，应避开电梯运行的高峰时间，并采取有效管控措施，主动避让他人；
> （五）即时清理犬只排泄物。

[第 23 条 · 重点管理区牵引带长度及拥挤情形 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区牵引带长度及拥挤情形。牵引带不得超过一百五十厘米，行人拥挤时应当收紧。 -/
def leashRule (lengthCm : Nat) (crowded tightened : Bool) : Bool :=
  decide (lengthCm ≤ 150) && (!crowded || tightened)
theorem crowdedRequiresTightening : leashRule 150 true false = false := by decide
example : leashRule 150 true true = true := by decide
example : leashRule 151 false true = false := by decide
```

</details>

> 第二十四条　一般管理区内，为犬只佩戴有效免疫牌。烈性犬、大型犬因免疫、诊疗等原因确需外出的，养犬人应当使用牵引带牵领，并为犬只带上嘴套或将其装入犬笼。

[第 24 条 · 一般管理区烈性犬和大型犬确需外出的牵领约束 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区烈性犬和大型犬确需外出的牵领约束。确需外出时须使用牵引带，并带上嘴套或装入犬笼。 -/
def necessaryOutingRestraints (leashed muzzled caged : Bool) : Bool :=
  leashed && (muzzled || caged)
theorem cageDoesNotReplaceLeash : necessaryOutingRestraints false false true = false := by decide
example : necessaryOutingRestraints true false true = true := by decide
example : necessaryOutingRestraints true false false = false := by decide
```

</details>

> 第二十七条　从事犬只养殖、销售和犬只诊疗、美容、寄养等经营活动的，应当具备法律规定的动物防疫条件，依法办理相关许可证件。

[第 27 条 · 犬只经营活动的许可证件 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营活动的许可证件。从事列举的犬只经营活动，应当依法办理相关许可证件。 -/
inductive DogBusiness where
  | breeding | sales | treatment | grooming | boarding | unrelated
def licenseRequired : DogBusiness → Bool
  | .unrelated => false
  | _ => true
theorem boardingRequiresLicensing : licenseRequired .boarding = true := by decide
example : licenseRequired .sales = true := by decide
example : licenseRequired .unrelated = false := by decide
```

</details>

> 第三十一条　市、县（区）人民政府应当设立犬只收容场所，接收、检验、处理流浪犬和没收的犬只，设置无害化处理场所。
> 犬只收容场所应当符合动物防疫条件，制定专门工作规范，采取措施防止犬只繁殖。

[第 31 条 · 犬只收容场所设置责任 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收容场所设置责任。市、县（区）人民政府应当设立犬只收容场所。 -/
inductive GovernmentLevel where
  | municipal | county | district | township
def mustEstablishShelter : GovernmentLevel → Bool
  | .municipal | .county | .district => true
  | .township => false
theorem districtMustEstablishShelter : mustEstablishShelter .district = true := by decide
example : mustEstablishShelter .county = true := by decide
example : mustEstablishShelter .township = false := by decide
```

</details>

> 第四十九条　阻碍养犬管理工作人员依法执行职务的，由公安机关依法处理。

[第 49 条 · 阻碍依法执行养犬管理职务的处理 · 查看 Lean 形式化](宝鸡市养犬管理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍依法执行养犬管理职务的处理。阻碍养犬管理工作人员依法执行职务的，由公安机关依法处理。 -/
def publicSecurityHandles (obstructed lawfulDuty : Bool) : Bool :=
  obstructed && lawfulDuty
theorem lawfulDutyObstructionHandled : publicSecurityHandles true true = true := by decide
example : publicSecurityHandles true false = false := by decide
example : publicSecurityHandles false true = false := by decide
```

</details>

### [宝鸡市周原遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6)

索引公布日 2024-12-02，施行日 2025-03-01。

> 第十六条　在周原遗址保护范围内，不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，应当经国务院文物行政主管部门同意后，报省人民政府批准，并采取相应措施，确保文物安全。

[第 16 条 · 保护范围内的非文物保护建设工程 · 查看 Lean 形式化](宝鸡市周原遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的非文物保护建设工程。特殊情形下，经国务院文物行政主管部门同意后报省政府批准，并须采取保护措施。 -/
def exceptionalConstruction (specialNeed safeguards : Bool)
    (consentEvent submissionEvent approvalEvent : Option Nat) : Bool :=
  match consentEvent, submissionEvent, approvalEvent with
  | some consent, some submission, some approval =>
      specialNeed && safeguards && decide (consent < submission) && decide (submission < approval)
  | _, _, _ => false

theorem submission_requires_prior_consent (specialNeed safeguards : Bool)
    (consent submission approval : Nat) (submittedEarly : submission ≤ consent) :
    exceptionalConstruction specialNeed safeguards (some consent) (some submission)
      (some approval) = false := by
  simp [exceptionalConstruction, Nat.not_lt_of_ge submittedEarly]

example : exceptionalConstruction true true (some 4) (some 5) (some 6) = true := by decide
example : exceptionalConstruction true true none (some 5) (some 6) = false := by decide
```

</details>

> 第三十二条　违反本条例第二十二条规定，由有关部门依法处理：
> （一）违反第二项规定的，由县级以上生态环境主管部门依照有关法律、法规的规定给予处罚；
> （二）违反第四项规定的，由县级以上人民政府责令限期整改。

[第 32 条 · 第二十二条两类违反事项的处理机关 · 查看 Lean 形式化](宝鸡市周原遗址保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条两类违反事项的处理机关。违反第二项的，由县级以上生态环境主管部门依法处罚。违反第四项的，由县级以上政府责令限期整改。 -/
inductive HeritageResponse where
  | environmentalPenalty
  | governmentRectification
  deriving DecidableEq

def heritageResponse (item : Nat) (countyOrHigher : Bool) : Option HeritageResponse :=
  if !countyOrHigher then none
  else if item = 2 then some .environmentalPenalty
  else if item = 4 then some .governmentRectification
  else none

theorem item_four_requires_rectification :
    heritageResponse 4 true = some .governmentRectification := by decide

example : heritageResponse 2 true = some .environmentalPenalty := by decide
example : heritageResponse 4 false = none := by decide
```

</details>

### [宝鸡市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c)

按索引 2024-09-29 公布版本，2024-09-29 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宝鸡市地方立法条例.lean#L13)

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

### [宝鸡市城市公共交通条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20)

索引公布日 2025-07-30，施行日 2025-12-01。

> 第七条　加强绿色出行宣传，鼓励、引导公众优先选择公共交通作为机动化出行方式。

[第 7 条 · 绿色出行宣传的鼓励方向 · 查看 Lean 形式化](宝鸡市城市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色出行宣传的鼓励方向。鼓励公众优先选择公共交通作为机动化出行方式。 -/
inductive TravelMode where
  | publicTransit | privateMotorVehicle | walking
def encouragedPriority (motorized : Bool) (mode : TravelMode) : Bool :=
  motorized && (match mode with | .publicTransit => true | _ => false)
theorem transitPriorityForMotorizedTrips : encouragedPriority true .publicTransit = true := by decide
example : encouragedPriority true .privateMotorVehicle = false := by decide
example : encouragedPriority false .walking = false := by decide
```

</details>

> 第十二条　市自然资源和规划部门在审批应当进行交通影响评价的项目前，应当要求建设单位组织开展交通影响评价，并报公安交通管理部门进行审查，交通影响评价报告的审查意见作为规划管理决策的重要依据。

[第 12 条 · 交通影响评价项目审批前程序 · 查看 Lean 形式化](宝鸡市城市公共交通条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通影响评价项目审批前程序。审批应评价项目之前，应要求建设单位组织评价并报公安交通管理部门审查。 -/
def trafficReviewProcedure (required organized submitted : Bool) : Bool :=
  !required || (organized && submitted)
theorem assessmentAloneIsInsufficient : trafficReviewProcedure true true false = false := by decide
example : trafficReviewProcedure true true true = true := by decide
example : trafficReviewProcedure false false false = true := by decide
```

</details>

> 第二十二条　城市公共交通企业不得擅自变更运营线路、停靠站点、运营时间或者中断运营服务；因特殊原因需要临时变更运营线路、停靠站点、运营时间或者暂时中断运营服务的，除发生突发事件或者为保障运营安全等采取紧急措施外，应当提前向社会公告，并向市交通运输主管部门报告。

[第 22 条 · 临时运营调整的公告与报告 · 查看 Lean 形式化](宝鸡市城市公共交通条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时运营调整的公告与报告。因特殊原因临时调整运营且不适用紧急例外，应当提前公告并报告。 -/
def temporaryChangeProcedure (special emergency advanceNotice reported : Bool) : Bool :=
  !(special && !emergency) || (advanceNotice && reported)
theorem noticeAloneIsInsufficient : temporaryChangeProcedure true false true false = false := by decide
example : temporaryChangeProcedure true false true true = true := by decide
example : temporaryChangeProcedure true true false false = true := by decide
```

</details>

> 第四十条　市交通运输、公安、教育、应急管理等部门，城市公共交通企业以及社区、学校、新闻媒体等相关单位，应当加强安全乘车和应急知识的宣传教育。

[第 40 条 · 安全乘车与应急知识宣传教育 · 查看 Lean 形式化](宝鸡市城市公共交通条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全乘车与应急知识宣传教育。列举的部门、企业和相关单位应加强安全乘车和应急知识宣传教育。 -/
def educationCompliance (responsible safeRiding emergencyKnowledge : Bool) : Bool :=
  !responsible || (safeRiding && emergencyKnowledge)
theorem bothEducationTopicsRequired : educationCompliance true true false = false := by decide
example : educationCompliance true true true = true := by decide
example : educationCompliance false false false = true := by decide
```

</details>

### [宝鸡市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34)

索引公布日 2024-01-02，施行日 2024-05-01。

> 第十一条　市容环卫责任人由市容环卫行政主管部门按照以下规定确定：
> （一）市政设施、公用设施、环卫设施、人防设施以及其他城市公共基础设施等，由维修养护单位和清洁作业单位根据职责分工负责；
> （二）穿越城市的铁路、隧道、公路及其两侧界定的管理范围和河道、水库等水域及其界定的周边范围，由经营管理单位负责；
> （三）车站、公交站点、停车场、公园、商场（店）、宾馆、饭店、集贸市场、旅游景区和文化、宗教、体育、娱乐等公共场所，由经营管理单位负责；无经营管理单位的，由所有权人负责；
> （四）实行物业管理的居住区，由物业服务人负责；未实行物业管理的居住区，由所有权人或者使用权人负责；所有权人或者使用权人不明的，由居（村）民委员会负责；
> （五）建设工地由施工单位和建设单位负责，待建地块由土地使用权人负责，政府储备用地由土地储备机构负责；
> （六）废弃的厂房、建（构）筑物由所有权人负责，所有权人无法确定或者联系的，由所在地镇人民政府或街道办事处负责；
> （七）机关、团体、部队、企事业等单位的管理区域，由本单位负责；
> （八）沿街店铺门前划定的区域，由经营管理单位负责。
> 按照前款规定责任人仍不明确或者存在争议的，由市容环卫行政主管部门会同街道办事处或镇人民政府确定。

[第 11 条 · 公共场所责任人及争议处理 · 查看 Lean 形式化](宝鸡市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所责任人及争议处理。列举公共场所由经营管理单位负责，无此类单位则由所有权人负责，责任不明确或有争议时由主管部门会同属地机关确定。 -/
inductive VenueAssignment where
  | operator | owner | jointDetermination
  deriving DecidableEq
def venueAssignment (operator unresolvedOrDisputed : Bool) : VenueAssignment :=
  if unresolvedOrDisputed then .jointDetermination
  else if operator then .operator else .owner
theorem publicVenueOwnerFallback : venueAssignment false false = .owner := by decide
example : venueAssignment true false = .operator := by decide
example : venueAssignment true true = .jointDetermination := by decide
```

</details>

> 第二十三条　道路、广场上设置的窨井、井盖、雨箅等应当保持完好，出现损坏、丢失、移位的，维护管理单位应当立即设置警示标志，采取安全防护措施，并及时维修、更换、正位。

[第 23 条 · 道路广场设施异常维护 · 查看 Lean 形式化](宝鸡市城市市容和环境卫生管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路广场设施异常维护。设施异常时立即设置警示标志、采取防护措施并及时修复。 -/
def facilityResponse (defect warned safeguarded repaired : Bool) : Bool :=
  !defect || (warned && safeguarded && repaired)
theorem defectRequiresProtection : facilityResponse true true false true = false := by decide
example : facilityResponse true true true true = true := by decide
example : facilityResponse false false false false = true := by decide
```

</details>

> 第二十四条　户外广告设置应当由自然资源和规划行政主管部门统一规划，明确规定允许或者禁止设置户外广告的区域、街道和建筑物，以及广告设施设置的条件、地点、种类、规模、规格和有效期限等。

[第 24 条 · 户外广告设置规划内容 · 查看 Lean 形式化](宝鸡市城市市容和环境卫生管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设置规划内容。规划须明确允许或者禁止设置的空间范围及设施设置要求。 -/
def outdoorAdPlan (planningAuthority areaRules facilityRules : Bool) : Bool :=
  planningAuthority && areaRules && facilityRules
theorem planningNeedsFacilityRequirements : outdoorAdPlan true true false = false := by decide
example : outdoorAdPlan true true true = true := by decide
example : outdoorAdPlan false true true = false := by decide
```

</details>

### [宝鸡市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　向大气排放工业废气、含有毒有害物质的大气污染物的企业事业单位和其他生产经营者，集中供热设施的燃煤热源生产运营单位，以及其他依法应当取得排污许可证方可排放大气污染物的单位，应当依法向市级以上生态环境主管部门申请排污许可证。

[第 12 条 · 排污许可申请 · 查看 Lean 形式化](宝鸡市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可申请。三类主体向市级以上生态环境主管部门申请。 -/
def permitApplication (industrialOrToxic coalHeating otherwiseRequired cityOrHigher : Bool) : Bool :=
  (industrialOrToxic || coalHeating || otherwiseRequired) && cityOrHigher

theorem permit_requires_city_level (industrialOrToxic coalHeating otherwiseRequired : Bool) :
    permitApplication industrialOrToxic coalHeating otherwiseRequired false = false := by
  simp [permitApplication]

example : permitApplication true false false true = true := by decide
example : permitApplication false true false false = false := by decide
```

</details>

> 第三十五条　城市道路园林绿化作业应当采取下列措施，防治扬尘污染：
> （一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘；
> （二）道路中心隔离带、分车带及路边绿化管控时，回填土边缘低于道沿；
> （三）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。

[第 35 条 · 道路园林绿化扬尘防治 · 查看 Lean 形式化](宝鸡市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路园林绿化扬尘防治。弃土和垃圾不能及时清运时，应覆盖并洒水。 -/
def debrisControl (timelyRemoval covered watered : Bool) : Bool :=
  timelyRemoval || (covered && watered)

theorem cover_alone_insufficient : debrisControl false true false = false := by decide

example : debrisControl false true true = true := by decide
example : debrisControl false false true = false := by decide
```

</details>

> 第四十六条　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
> 禁止生产、销售和燃放不符合质量标准的烟花爆竹。任何单位和个人不得在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹。

[第 46 条 · 集中地区及特殊保护区域的垃圾焚烧 · 查看 Lean 形式化](宝鸡市大气污染防治条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中地区及特殊保护区域的垃圾焚烧。在人口集中地区或依法需要特殊保护的区域，禁止焚烧垃圾。 -/
def wasteBurningProhibited (populated speciallyProtected burnsWaste : Bool) : Bool :=
  (populated || speciallyProtected) && burnsWaste

theorem protected_area_waste_burning (populated : Bool) :
    wasteBurningProhibited populated true true = true := by
  simp [wasteBurningProhibited]

example : wasteBurningProhibited true false true = true := by decide
example : wasteBurningProhibited true true false = false := by decide
```

</details>

### [宝鸡市市区餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十条　餐厨废弃物处置单位应当遵守下列规定：
> （一）按照规定的时间和要求接收餐厨废弃物，并按相关规定和技术标准处置餐厨废弃物；
> （二）保持餐厨废弃物处置设备设施运行良好；
> （三）在餐厨废弃物处置场所设置餐厨废弃物贮存设施，并符合国家环保标准；
> （四）使用微生物菌剂处理方法处置餐厨废弃物的，应当符合国家有关规定并采取相应的安全防控措施；
> （五）按要求进行环境影响监测，对餐厨废弃物处置设备设施的性能和环保指标进行检测、评价，并向市城市管理执法主管部门及生态环境主管部门报告检测、评价结果；
> （六）生产的产品应当符合相关质量标准，产生的废水、废气、废渣应当符合环保标准，防止二次污染；
> （七）建立餐厨废弃物处置台账，并保存两年以上。

[第 20 条 · 监测结果报告及处置台账 · 查看 Lean 形式化](宝鸡市市区餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测结果报告及处置台账。检测、评价结果须向市城市管理执法主管部门及生态环境主管部门报告，处置台账须保存至少两年。 -/
def reportingAndRetention (reportedToCityManagement reportedToEnvironment : Bool) (years : Nat) : Bool :=
  reportedToCityManagement && reportedToEnvironment && decide (2 ≤ years)

theorem environmental_report_required (reportedToCityManagement : Bool) (years : Nat) :
    reportingAndRetention reportedToCityManagement false years = false := by
  simp [reportingAndRetention]

example : reportingAndRetention true true 2 = true := by decide
example : reportingAndRetention true true 1 = false := by decide
```

</details>

### [宝鸡市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab)

索引公布日 2025-12-01，施行日 2026-03-01。

> 第四条　非物质文化遗产保护工作坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地管理和分级负责相结合的原则，注重其真实性、整体性和传承性。

[第 4 条 · 属地管理与分级负责 · 查看 Lean 形式化](宝鸡市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地管理与分级负责。保护工作采用两种原则相结合的方式。 -/
def protectionManagement (territorial tiered : Bool) : Bool := territorial && tiered
theorem territorialAloneInsufficient : protectionManagement true false = false := by decide
example : protectionManagement true true = true := by decide
example : protectionManagement false true = false := by decide
```

</details>

> 第二十条　在有效保护的前提下，鼓励代表性传承人、传承团体（群体）和相关工坊、企业对非物质文化遗产进行合理利用：
> （一）开展传统技艺产品设计研发，促进非物质文化遗产技术研究和成果转化应用推广；
> （二）建立非物质文化遗产工坊、传承体验设施等，为非物质文化遗产传播提供平台；
> （三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，提供具有宝鸡特色的文化产品和文化服务；
> （四）开展以弘扬优秀非物质文化遗产为主题的文化艺术创作，加强非物质文化遗产代表性项目对外合作与交流。

[第 20 条 · 合理利用的鼓励范围 · 查看 Lean 形式化](宝鸡市非物质文化遗产条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合理利用的鼓励范围。在有效保护的前提下，鼓励列举主体进行列举类型的合理利用。 -/
inductive HeritageUse where
  | design | workshop | market | culturalExchange | other
def encouragesUse (safeguarded eligible : Bool) (activity : HeritageUse) : Bool :=
  safeguarded && eligible && (match activity with | .other => false | _ => true)
theorem useRequiresProtection (eligible : Bool) (activity : HeritageUse) :
    encouragesUse false eligible activity = false := rfl
example : encouragesUse true true .workshop = true := by decide
example : encouragesUse true false .market = false := by decide
```

</details>

> 第二十七条　本条例自2026年3月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [宝鸡市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十八条　在饮用水水源保护区和准保护区内，禁止以下行为：
> （一）向水体排放油类、酸液、碱液、剧毒废液；
> （二）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
> （三）在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
> （四）违反国家有关规定或者标准，向水体排放热废水或者含病原体的污水；
> （五）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物或者向江河湖泊、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
> （六）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
> （七）法律法规规定的其他可能污染饮用水水体的行为。
> 禁止运输危险化学品的车辆通过饮用水地表水水源保护区，确需通过的，应当依照国务院《危险化学品安全管理条例》的有关规定执行。

[第 18 条 · 保护区和准保护区的城镇垃圾排放、倾倒 · 查看 Lean 形式化](宝鸡市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区和准保护区的城镇垃圾排放、倾倒。饮用水水源保护区和准保护区均禁止向水体排放或倾倒城镇垃圾。 -/
def urbanWasteDischargeProhibited (protectedZone quasiProtected intoWater : Bool) : Bool :=
  (protectedZone || quasiProtected) && intoWater

theorem quasi_zone_waste_discharge_prohibited :
    urbanWasteDischargeProhibited false true true = true := by decide

example : urbanWasteDischargeProhibited true false true = true := by decide
example : urbanWasteDischargeProhibited true true false = false := by decide
```

</details>

> 第二十四条　在分散式饮用水水源地保护范围内禁止以下行为：
> （一）新建、改建、扩建排放污染物的建设项目；
> （二）设置畜禽养殖场、养殖小区；
> （三）使用剧毒、高毒农药；
> （四）修建渗水的厕所、化粪池和渗水坑；
> （五）设立粪便、生活垃圾的收集、转运站，堆放医疗垃圾；
> （六）设立有毒、有害化学物品仓库、堆栈；
> （七）向水体倾倒排放生活垃圾、污水以及其他可能污染水体的物质；
> （八）法律法规规定的其他可能污染饮用水水体的行为。
> 在分散式饮用水水源地保护范围内已建成排放污染物的建设项目，应依法予以拆除或关闭。
> 在分散式饮用水水源地保护范围内禁止擅自改变、破坏地理界标和警示标志。

[第 24 条 · 已建成的排污建设项目 · 查看 Lean 形式化](宝鸡市饮用水水源地保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成的排污建设项目。分散式水源地保护范围内已建成且排放污染物的建设项目，应依法拆除或关闭。 -/
def removalOrClosureRequired (withinDispersedSource built discharges : Bool) : Bool :=
  withinDispersedSource && built && discharges

theorem completed_polluting_project_triggers_removal_or_closure :
    removalOrClosureRequired true true true = true := by decide

example : removalOrClosureRequired true true true = true := by decide
example : removalOrClosureRequired true false true = false := by decide
```

</details>

> 第二十六条　市、县（区）相关部门，应依照各自职责对饮用水水源地保护实施监督管理：
> （一）水行政主管部门对饮用水水资源实施统一监督管理。负责饮用水水源地水资源保护工作；合理配置水资源，优先保障饮用水取水；做好饮用水水源地水土保持工作；负责农村安全饮水工作；建设农村饮用水备用水源地；
> （二）自然资源和规划主管部门负责涉及饮用水水源地矿山地质环境恢复治理工作；配合相关部门做好地下水污染防治、监测工作；编制国土空间规划时，应当充分考虑饮用水水源保护需要，严格控制饮用水水源保护区内的规划用地和项目建设；
> （三）生态环境、农业农村（畜牧）主管部门会同有关部门划定畜牧业禁养区或者限养区并组织实施；农业农村主管部门监督管理饮用水水源地内种植业和畜禽养殖业的生产经营，禁止在饮用水源保护区内滥用化肥；
> （四）林业主管部门负责饮用水水源地森林、林地、自然植被和湿地的保护管理；
> （五）文化和旅游主管部门负责饮用水水源地旅游活动的环境保护工作；
> （六）公安机关负责对通过饮用水水源保护区的危化品运输车辆进行监督管理；依法打击涉及饮用水水源地保护的违法犯罪行为；
> （七）卫生健康主管部门负责饮用水水源地卫生防疫等工作。
> 市区和县城饮用水供水专项规划编制、饮水安全工作、备用水源建设由供水主管部门负责。

[第 26 条 · 饮用水供水及旅游环境保护的职责 · 查看 Lean 形式化](宝鸡市饮用水水源地保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水供水及旅游环境保护的职责。市区和县城的供水专项规划、饮水安全与备用水源建设由供水主管部门负责。水源地旅游活动环境保护由文化和旅游主管部门负责。 -/
inductive WaterFunction where
  | supplyPlan | drinkingWaterSafety | backupSource | tourismProtection

inductive WaterAuthority where
  | supply | cultureAndTourism
  deriving DecidableEq

def waterAuthority : WaterFunction → WaterAuthority
  | .supplyPlan | .drinkingWaterSafety | .backupSource => .supply
  | .tourismProtection => .cultureAndTourism

theorem urban_supply_functions_assigned_to_supply :
    waterAuthority .supplyPlan = .supply ∧
    waterAuthority .drinkingWaterSafety = .supply ∧
    waterAuthority .backupSource = .supply := by decide

example : waterAuthority .tourismProtection = .cultureAndTourism := by decide
example : waterAuthority .supplyPlan ≠ .cultureAndTourism := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宝鸡市养犬管理条例](原文/宝鸡市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [5](宝鸡市养犬管理条例.lean#L11) · [6](宝鸡市养犬管理条例.lean#L31) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 并列主体的权利行使](条文补录14804.lean#L11) · [第 10 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L29) · [13](宝鸡市养犬管理条例.lean#L44) · [第 14 条 · 期限余量](数值规则.lean#L31) · [第 15 条 · 任一情形](条文补录001.lean#L44) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [18](宝鸡市养犬管理条例.lean#L158) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L27) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [22](宝鸡市养犬管理条例.lean#L63) · [23](宝鸡市养犬管理条例.lean#L81) · [24](宝鸡市养犬管理条例.lean#L97) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 26 条 · 立即办理](条文补录1201.lean#L13) · [27](宝鸡市养犬管理条例.lean#L108) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [31](宝鸡市养犬管理条例.lean#L122) · [第 32 条 · 通知告知要求](条文补录2401.lean#L11) · [第 33 条 · 主体许可行为](条文补录901.lean#L38) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L61) · [第 36 条 · 罚款区间](条文补录001.lean#L74) · [第 37 条 · 罚款区间](条文补录001.lean#L87) · [第 38 条 · 罚款区间](条文补录001.lean#L100) · [第 39 条 · 罚款区间](条文补录001.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L126) · [第 41 条 · 罚款区间](条文补录001.lean#L139) · [第 42 条 · 罚款区间](条文补录001.lean#L152) · [第 43 条 · 罚款区间](条文补录001.lean#L165) · [第 44 条 · 罚款区间](条文补录001.lean#L178) · [第 45 条 · 罚款区间](条文补录001.lean#L191) · [第 46 条 · 罚款区间](条文补录001.lean#L204) · [第 47 条 · 罚款区间](条文补录001.lean#L217) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L13) · [49](宝鸡市养犬管理条例.lean#L137) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 52 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L31) |
| [宝鸡市周原遗址保护条例](原文/宝鸡市周原遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 义务](行为规范001.lean#L34) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 清单职责适用](条文补录2001.lean#L13) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 义务](行为规范001.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L42) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [16](宝鸡市周原遗址保护条例.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L46) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L50) · [第 21 条 · 禁止行为](条文补录001.lean#L230) · [第 22 条 · 禁止行为](条文补录001.lean#L249) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 组织活动](条文补录1701.lean#L25) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 28 条 · 工作日数余量](条文补录001.lean#L267) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 义务](行为规范001.lean#L54) · [第 31 条 · 罚款区间](数值规则.lean#L44) · [32](宝鸡市周原遗址保护条例.lean#L32) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L26) · [第 35 条 · 何时开始施行](条文补录001.lean#L282) |
| [宝鸡市地方立法条例](原文/宝鸡市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L26) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 9 条 · 可选决策程序](条文补录3101.lean#L26) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L39) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 过半数](条文补录101.lean#L24) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 可选行为记录](条文补录9901.lean#L31) · [第 27 条 · 派员职责核对](条文补录2801.lean#L52) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 29 条 · 条件义务](条文补录401.lean#L80) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L54) · [33](宝鸡市地方立法条例.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L37) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 条件义务](条文补录401.lean#L93) · [第 41 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 43 条 · 及时办理](条文补录1201.lean#L39) · [第 44 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 45 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 46 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 47 条 · 决定审批主体](条文补录2201.lean#L12) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 过半数](条文补录101.lean#L52) · [第 50 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 51 条 · 制定编制主体](条文补录2201.lean#L25) · [第 52 条 · 督促职责核对](条文补录2801.lean#L65) · [第 53 条 · 义务](行为规范001.lean#L61) · [第 54 条 · 阶段义务](条文补录501.lean#L28) · [第 55 条 · 清单义务适用](条文补录2001.lean#L27) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 58 条 · 数量下限](条文补录101.lean#L65) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 62 条 · 条件义务](条文补录401.lean#L106) · [第 63 条 · 义务](行为规范001.lean#L65) · [第 64 条 · 阶段义务](条文补录501.lean#L41) · [第 65 条 · 义务](行为规范001.lean#L69) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 67 条 · 义务](行为规范001.lean#L73) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 70 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 71 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 72 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 73 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 74 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 75 条 · 决定审批主体](条文补录2201.lean#L38) · [第 76 条 · 过半数](条文补录101.lean#L77) · [第 77 条 · 任一情形](条文补录001.lean#L295) · [第 78 条 · 主体权利行使](条文补录901.lean#L51) · [第 79 条 · 日数余量](条文补录001.lean#L312) · [第 80 条 · 日数余量](条文补录001.lean#L325) · [第 81 条 · 条件与行为同案核对](条文补录14803.lean#L11) · [第 82 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 83 条 · 条件许可行为](条文补录901.lean#L64) · [第 84 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 85 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 86 条 · 何时开始施行](条文补录14201.lean#L45) |
| [宝鸡市城市公共交通条例](原文/宝鸡市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [7](宝鸡市城市公共交通条例.lean#L11) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 义务](行为规范001.lean#L84) · [12](宝鸡市城市公共交通条例.lean#L24) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L88) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 18 条 · 禁止行为](条文补录001.lean#L338) · [第 19 条 · 义务](行为规范001.lean#L92) · [第 20 条 · 义务](行为规范001.lean#L96) · [第 21 条 · 义务](行为规范001.lean#L100) · [22](宝鸡市城市公共交通条例.lean#L35) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 24 条 · 可选办理方式](条文补录3101.lean#L110) · [第 25 条 · 可选办理方式](条文补录3101.lean#L124) · [第 26 条 · 义务](行为规范001.lean#L104) · [第 27 条 · 加强工作](条文补录1701.lean#L38) · [第 28 条 · 分项义务](条文补录301.lean#L35) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 30 条 · 并列公开核对](条文补录2301.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L108) · [第 32 条 · 义务](行为规范001.lean#L112) · [第 33 条 · 义务](行为规范001.lean#L116) · [第 34 条 · 制定文件](条文补录1601.lean#L64) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 36 条 · 分项禁止](条文补录301.lean#L58) · [第 37 条 · 义务](行为规范001.lean#L120) · [第 38 条 · 可选决策程序](条文补录3101.lean#L138) · [第 39 条 · 义务](行为规范001.lean#L124) · [40](宝鸡市城市公共交通条例.lean#L46) · [第 41 条 · 义务](行为规范001.lean#L128) · [第 42 条 · 义务](行为规范001.lean#L132) · [第 43 条 · 义务](行为规范001.lean#L136) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 45 条 · 罚款区间](数值规则.lean#L60) · [第 46 条 · 罚款区间](条文补录001.lean#L356) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 48 条 · 责任转致核对](条文补录3301.lean#L40) · [第 49 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 50 条 · 何时开始施行](条文补录001.lean#L371) |
| [宝鸡市城市市容和环境卫生管理条例](原文/宝鸡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [11](宝鸡市城市市容和环境卫生管理条例.lean#L11) · [第 12 条 · 并列公开核对](条文补录2301.lean#L26) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 15 条 · 标准规范核对](条文补录1401.lean#L26) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 标准规范核对](条文补录1401.lean#L39) · [第 19 条 · 禁止](行为规范001.lean#L143) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 22 条 · 义务](行为规范001.lean#L147) · [23](宝鸡市城市市容和环境卫生管理条例.lean#L35) · [24](宝鸡市城市市容和环境卫生管理条例.lean#L46) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 禁止](行为规范001.lean#L151) · [第 29 条 · 标准规范核对](条文补录1401.lean#L52) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 标准规范核对](条文补录1401.lean#L65) · [第 32 条 · 义务](行为规范001.lean#L155) · [第 33 条 · 义务](行为规范001.lean#L159) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 35 条 · 罚款区间](条文补录001.lean#L384) · [第 36 条 · 罚款区间](条文补录001.lean#L398) · [第 37 条 · 罚款区间](数值规则.lean#L73) · [第 38 条 · 罚款区间](条文补录001.lean#L412) · [第 39 条 · 罚款上限](条文补录101.lean#L90) · [第 40 条 · 罚款区间](条文补录001.lean#L425) · [第 41 条 · 罚款区间](条文补录001.lean#L438) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L39) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L451) |
| [宝鸡市大气污染防治条例](原文/宝鸡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L166) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 10 条 · 公示公开要求](条文补录2401.lean#L24) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [12](宝鸡市大气污染防治条例.lean#L11) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L170) · [第 15 条 · 标准规范核对](条文补录1401.lean#L78) · [第 16 条 · 如实提供](条文补录1201.lean#L65) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 明示途径核对](条文补录2701.lean#L51) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 条件义务](条文补录401.lean#L145) · [第 23 条 · 分句条件禁止](条文补录601.lean#L79) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 27 条 · 并列三项任务](条文补录1101.lean#L52) · [第 28 条 · 层级权限核对](条文补录4701.lean#L28) · [第 29 条 · 条件禁止](条文补录401.lean#L158) · [第 30 条 · 分句条件义务](条文补录601.lean#L92) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L174) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [35](宝鸡市大气污染防治条例.lean#L26) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 38 条 · 加强工作](条文补录1701.lean#L64) · [第 39 条 · 层级履行核对](条文补录4701.lean#L43) · [第 40 条 · 明示途径核对](条文补录2701.lean#L64) · [第 41 条 · 鼓励事项](条文补录1501.lean#L40) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 43 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 44 条 · 阶段义务](条文补录501.lean#L67) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L104) · [46](宝鸡市大气污染防治条例.lean#L42) · [第 47 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 48 条 · 加强工作](条文补录1701.lean#L77) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 50 条 · 条件义务](条文补录401.lean#L171) · [第 51 条 · 指定事件之后的办理记录](条文补录14801.lean#L10) · [第 52 条 · 罚款区间](条文补录001.lean#L464) · [第 53 条 · 罚款区间](条文补录001.lean#L481) · [第 54 条 · 罚款区间](条文补录001.lean#L496) · [第 55 条 · 任一情形](条文补录001.lean#L512) · [第 56 条 · 责令事项核对](条文补录2601.lean#L12) · [第 57 条 · 罚款区间](条文补录001.lean#L525) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 59 条 · 罚款区间](条文补录001.lean#L540) · [第 60 条 · 罚款区间](条文补录001.lean#L556) · [第 61 条 · 罚款区间](条文补录001.lean#L569) · [第 62 条 · 罚款区间](条文补录001.lean#L586) · [第 63 条 · 罚款区间](条文补录001.lean#L600) · [第 64 条 · 罚款区间](条文补录001.lean#L613) · [第 65 条 · 罚款区间](条文补录001.lean#L626) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 67 条 · 罚款区间](数值规则.lean#L86) · [第 68 条 · 罚款区间](条文补录001.lean#L639) · [第 69 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 70 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 71 条 · 何时开始施行](条文补录14201.lean#L62) |
| [宝鸡市市区餐厨废弃物管理条例](原文/宝鸡市市区餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L181) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L185) · [第 8 条 · 义务](行为规范001.lean#L189) · [第 9 条 · 规定要求核对](条文补录1401.lean#L91) · [第 10 条 · 条件禁止](条文补录401.lean#L184) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 分项义务](条文补录301.lean#L99) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 数量下限](条文补录101.lean#L101) · [第 17 条 · 禁止行为](条文补录001.lean#L654) · [第 18 条 · 办理管理主体](条文补录2201.lean#L64) · [第 19 条 · 清单义务适用](条文补录2001.lean#L55) · [20](宝鸡市市区餐厨废弃物管理条例.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L671) · [第 22 条 · 义务](行为规范001.lean#L197) · [第 23 条 · 直接负责事项](条文补录801.lean#L56) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 提前量](条文补录101.lean#L116) · [第 26 条 · 义务](行为规范001.lean#L201) · [第 27 条 · 罚款区间](数值规则.lean#L99) · [第 28 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 29 条 · 责令改正主体](条文补录2201.lean#L77) · [第 30 条 · 任一情形](条文补录001.lean#L690) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 33 条 · 何时开始施行](条文补录14201.lean#L76) |
| [宝鸡市非物质文化遗产条例](原文/宝鸡市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [4](宝鸡市非物质文化遗产条例.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列三项任务](条文补录1101.lean#L65) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 立即办理](条文补录1201.lean#L78) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 13 条 · 组织职责核对](条文补录2801.lean#L78) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 18 条 · 并列义务](条文补录401.lean#L236) · [第 19 条 · 并列两项任务](条文补录1101.lean#L91) · [20](宝鸡市非物质文化遗产条例.lean#L21) · [第 21 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 加强工作](条文补录1701.lean#L90) · [第 24 条 · 组织活动](条文补录1701.lean#L103) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L29) · [27](施行日期.lean#L1) |
| [宝鸡市饮用水水源地保护条例](原文/宝鸡市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 并列三项任务](条文补录1101.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 组织活动](条文补录1701.lean#L116) · [第 10 条 · 层级履行核对](条文补录4701.lean#L88) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 12 条 · 制定编制主体](条文补录2201.lean#L90) · [第 13 条 · 公告发布主体](条文补录2201.lean#L103) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 15 条 · 层级履行核对](条文补录4701.lean#L103) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [18](宝鸡市饮用水水源地保护条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 分句条件义务](条文补录601.lean#L118) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 分项义务](条文补录301.lean#L134) · [24](宝鸡市饮用水水源地保护条例.lean#L33) · [第 25 条 · 分项义务](条文补录301.lean#L152) · [26](宝鸡市饮用水水源地保护条例.lean#L57) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 组织职责核对](条文补录2801.lean#L91) · [第 30 条 · 周期办理](条文补录1201.lean#L91) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 32 条 · 并列两项任务](条文补录1101.lean#L130) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 34 条 · 罚款区间](条文补录001.lean#L708) · [第 35 条 · 罚款区间](条文补录001.lean#L727) · [第 36 条 · 罚款区间](条文补录001.lean#L741) · [第 37 条 · 罚款区间](数值规则.lean#L114) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 41 条 · 何时开始施行](条文补录14201.lean#L90) |
| [宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法](原文/宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 期限余量](数值规则.lean#L11) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 工作日数余量](条文补录001.lean#L14) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L25) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 数量上限](条文补录101.lean#L13) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 24 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 25 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L20) · [第 29 条 · 何时开始施行](条文补录14201.lean#L14) |
