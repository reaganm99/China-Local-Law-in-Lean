# 吉安市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 415 / 415 个可计条号，其中 406 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吉安市“井冈山”农产品区域公用品牌促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834)

索引公布日 2026-06-08，施行日 2026-09-01。

> 第三条　“井冈山”农产品区域公用品牌实行统一标识，标识由以下元素组合构成：
> （一）黄色、毛体文字“井岡山”；
> （二）水波纹轮廓背景；
> （三）红色底色。
> “井冈山”农产品区域公用品牌的名称、标识、宣传用语等应当规范使用。

[第 3 条 · 统一标识的三项组成元素 · 查看 Lean 形式化](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一标识的三项组成元素。标识须同时具备黄色毛体文字“井岡山”、水波纹轮廓背景及红色底色 -/
def hasRequiredMarkElements (yellowMaoText rippleOutline redBackground : Bool) : Bool :=
  yellowMaoText && rippleOutline && redBackground

theorem missingRedBackgroundFails (yellowMaoText rippleOutline : Bool) :
    hasRequiredMarkElements yellowMaoText rippleOutline false = false := by
  cases yellowMaoText <;> cases rippleOutline <;> decide

example : hasRequiredMarkElements true true true = true := by decide
example : hasRequiredMarkElements true true false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当将“井冈山”农产品区域公用品牌建设、保护和发展工作纳入本级国民经济和社会发展规划，将品牌建设、保护和发展资金列入本级财政预算。
> 乡镇人民政府、街道办事处应当做好本辖区内的“井冈山”农产品区域公用品牌发展工作，协助有关部门做好品牌保护的相关工作。

[第 5 条 · 第一款的市县政府规划和财政预算义务 · 查看 Lean 形式化](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的市县政府规划和财政预算义务。市、县（市、区）人民政府须将品牌工作纳入本级发展规划，并将相关资金列入本级财政预算 -/
def fulfillsPlanningAndBudget (workInPlan fundsInBudget : Bool) : Bool :=
  workInPlan && fundsInBudget

theorem planningStillRequiresBudget (fundsInBudget : Bool) :
    fulfillsPlanningAndBudget true fundsInBudget = fundsInBudget := by
  cases fundsInBudget <;> decide

example : fulfillsPlanningAndBudget true true = true := by decide
example : fulfillsPlanningAndBudget true false = false := by decide
```

</details>

> 第二十一条　本条例自2026年9月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [吉安市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c)

索引公布日 2024-06-13，施行日 2024-06-13。

> 第三条　将物业管理纳入城乡社区治理体系，鼓励符合条件的物业服务企业和业主委员会成立基层党组织，构建党建引领下的居（村）民委员会、业主委员会（物业管理委员会）、业主、物业服务企业等共同参与的治理机制。

[第 3 条 · 设立基层党组织的鼓励条件 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立基层党组织的鼓励条件。鼓励符合条件的物业服务企业和业主委员会成立基层党组织 -/
def article3Rule (eligible provider ownersCommittee : Bool) : Bool := eligible && (provider || ownersCommittee)
theorem article3Positive : article3Rule true false true = true := by decide
example : article3Rule true false true = true := by decide
example : article3Rule false true false = false := by decide
```

</details>

> 第十一条　物业服务区域内的下列部分属于业主共有：
> （一）物业服务区域内除城镇公共道路以外的其他道路，除城镇公共绿地或者明示属于个人以外的其他绿地；
> （二）共用部位，即房屋的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面，门厅、楼梯间、电梯间、走廊通道、管道井等根据法律、法规、规章和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主及与之结构相连的非住宅业主共有的部位；
> （三）共用设施设备，即电梯、天线、照明、消防设施、路灯、沟渠、池、湖、井、非经营性车场车库、公益性文体设施和共用设施设备使用的房屋等根据法律、法规、规章和房屋买卖合同，由住宅业主或者住宅业主及有关非住宅业主共有的附属设施设备；
> （四）建设单位以房屋买卖合同或者其他书面形式承诺归全体业主共有的物业；
> （五）其他不属于业主专有部分，也不属于市政公用部分或者其他权利人所有的场所及设施设备；
> （六）法律、法规规定的其他共有部分。

[第 11 条 · 道路绿地共有 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路绿地共有。物业服务区域内的道路排除城镇公共道路，绿地排除城镇公共绿地及明示个人所有的绿地 -/
def article11Rule (inside road publicRoad greenSpace publicGreenSpace designatedIndividual : Bool) : Bool := inside && ((road && !publicRoad) || (greenSpace && !publicGreenSpace && !designatedIndividual))
theorem article11Positive : article11Rule true false false true false false = true := by decide
example : article11Rule true false false true false false = true := by decide
example : article11Rule true false false true false true = false := by decide
```

</details>

> 第三十一条　前期住宅物业服务合同双方可以约定履约保证金，专项用于前期物业服务企业擅自退出后的临时接管以及影响居民正常生活的重大突发事件应急处置等情况。

[第 31 条 · 履约保证金约定及列举用途 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履约保证金约定及列举用途。前期住宅物业服务合同双方可以约定履约保证金，用途包括擅自退出后的临时接管和法条所列重大突发事件应急处置 -/
def article31Rule (preliminaryContract mutualAgreement temporaryTakeover qualifyingEmergency : Bool) : Bool := preliminaryContract && mutualAgreement && (temporaryTakeover || qualifyingEmergency)
theorem article31Positive : article31Rule true true false true = true := by decide
example : article31Rule true true false true = true := by decide
example : article31Rule true false true false = false := by decide
```

</details>

> 第三十八条　物业服务企业一般提供下列基本服务项目：
> （一）物业共用部位和共用设施设备的使用、管理和维护以及车位、车库、电梯、变配电房、视频监控系统、防雷装置、消防设施和器材的日常安全管理；
> （二）公共绿地、林木以及绿化设施设备的养护、管理；
> （三）公共卫生维护；
> （四）进出人员和车辆登记、定期巡逻，以及管理视频监控装置等维护公共秩序、安全防范事项；
> （五）车辆行驶和停放秩序的服务、管理；
> （六）物业装饰装修管理，对物业使用纠纷进行调解；
> （七）物业及其附属设施设备维修、更新、改造、检测、检验和养护费用的账务管理；
> （八）物业服务、财务档案和物业档案的保管。
> 物业服务企业可以将前款规定的基本服务项目中的专项服务事项委托给专业性服务组织或者其他第三人。
> 电梯、消防、视频监控系统等涉及人身、财产安全以及其他有特定要求的设施设备，物业服务企业应当委托专业机构进行维修、养护。

[第 38 条 · 专项服务委托 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项服务委托。物业服务企业可将基本服务项目中的专项服务事项委托专业服务组织或其他第三人 -/
def article38Rule (specializedBasicService professionalOrganization otherThirdParty : Bool) : Bool := specializedBasicService && (professionalOrganization || otherThirdParty)
theorem article38Positive : article38Rule true false true = true := by decide
example : article38Rule true false true = true := by decide
example : article38Rule false true false = false := by decide
```

</details>

> 第五十七条　县（市、区）人民政府物业管理、城市管理、自然资源、发展改革、公安、人民防空、应急管理、消防救援、市场监管等部门，应当按照各自职责，加强物业服务区域内公共秩序、物业服务收费、房屋使用、治安秩序、消防、环境卫生、园林绿化等方面的监督管理，并由物业管理主管部门统一制作公示牌在物业服务区域内显著位置公布工作职责、举报投诉方式。
> 前款规定的部门应当及时受理业主和相关单位的投诉，依法对举报投诉的违法行为进行调查处理，并自收到举报、投诉之日起十五个工作日之内将调查或者处理结果答复举报、投诉人。

[第 57 条 · 投诉举报结果答复期限 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报结果答复期限。自收到举报投诉之日起十五个工作日之内答复举报投诉人 -/
def article57Rule (receivedComplaintOrReport responseToSubmitter : Bool) (workdays : Nat) : Bool := receivedComplaintOrReport && responseToSubmitter && workdays <= 15
theorem article57Positive : article57Rule true true 15 = true := by decide
example : article57Rule true true 15 = true := by decide
example : article57Rule true true 16 = false := by decide
```

</details>

> 第六十九条　本条例自2020年6月1日起施行。

[第 69 条 · 何时开始施行 · 查看 Lean 形式化](吉安市住宅物业管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码判断是否达到原文所定2020年6月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article69Rule (date : Nat) : Bool := date >= 20200601
theorem article69Positive : article69Rule 20200601 = true := by decide
example : article69Rule 20200601 = true := by decide
example : article69Rule 20200531 = false := by decide
```

</details>

### [吉安市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6)

索引公布日 2020-12-22，施行日 2020-12-22。

> 第三条　城市市容和环境卫生工作，实行统一领导、分级负责、属地管理、公众参与的原则。

[第 3 条 · 城市市容和环境卫生工作原则 · 查看 Lean 形式化](吉安市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市容和环境卫生工作原则。统一领导、分级负责、属地管理和公众参与均为本条列明的工作原则。 -/
def article3Principles (unifiedLeadership gradedResponsibility territorialManagement publicParticipation : Bool) : Bool :=
  unifiedLeadership && gradedResponsibility && territorialManagement && publicParticipation

theorem article3RequiresPublicParticipation (leadership responsibility territorial : Bool) :
    article3Principles leadership responsibility territorial false = false := by
  cases leadership <;> cases responsibility <;> cases territorial <;> decide

example : article3Principles true true true true = true := by decide
example : article3Principles true true true false = false := by decide
```

</details>

> 第二十二条　闲置用地的使用权人应当对闲置用地的临街面规范设置围墙等隔离设施，其外观应当与周边环境相协调。

[第 22 条 · 闲置用地临街面 · 查看 Lean 形式化](吉安市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置用地临街面。闲置用地使用权人应规范设置围墙等隔离设施，且设施外观须与周边环境协调。 -/
def article22StreetFrontCompliant (properBarrier coordinatedAppearance : Bool) : Bool :=
  properBarrier && coordinatedAppearance

theorem article22RequiresVisualCoordination (properBarrier : Bool) :
    article22StreetFrontCompliant properBarrier false = false := by
  cases properBarrier <;> decide

example : article22StreetFrontCompliant true true = true := by decide
example : article22StreetFrontCompliant true false = false := by decide
example : article22StreetFrontCompliant false true = false := by decide
```

</details>

> 第五十三条　违反本条例第三十六条规定，未及时对堵塞、外溢的化粪池进行疏通、掏挖、消毒处置的，由所辖乡镇人民政府、街道办事处组织处置，其费用由产权人或者管理者承担。

[第 53 条 · 违反第三十六条且未及时处置时的组织和费用承担 · 查看 Lean 形式化](吉安市城市市容和环境卫生管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第三十六条且未及时处置时的组织和费用承担。未及时处置堵塞或外溢的化粪池并违反第三十六条时，由属地乡镇人民政府或街道办事处组织处置，费用由产权人或管理者承担。 -/
inductive Article53Organizer where
  | townshipGovernment
  | subdistrictOffice
  deriving DecidableEq

inductive Article53Payer where
  | owner
  | manager
  deriving DecidableEq

def article53Organizer (violatesArticle36 delayed isTownship : Bool) :
    Option Article53Organizer :=
  if violatesArticle36 && delayed then
    if isTownship then some .townshipGovernment else some .subdistrictOffice
  else none

def article53PayerEligible (violatesArticle36 delayed : Bool)
    (payer : Option Article53Payer) : Bool :=
  violatesArticle36 && delayed && payer.isSome

theorem article53CostFallsOnOwnerOrManager (payer : Option Article53Payer) :
    article53PayerEligible true true payer = true ↔
      payer = some .owner ∨ payer = some .manager := by
  cases payer with
  | none => decide
  | some role => cases role <;> decide

example : article53Organizer true true true = some .townshipGovernment := by decide
example : article53Organizer true true false = some .subdistrictOffice := by decide
example : article53Organizer true false false = none := by decide
example : article53PayerEligible false true (some .owner) = false := by decide
```

</details>

### [吉安市工业固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924)

索引公布日 2024-12-06，施行日 2025-03-01。

> 第二条　本市行政区域内工业固体废物污染环境的防治，适用本条例。法律、法规对工业固体废物污染环境的防治另有规定的，从其规定。
> 本条例所称工业固体废物，是指在工业生产活动中产生的固体废物，包括工业危险废物和一般工业固体废物。
> 本条例所称工业危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物。
> 本条例所称一般工业固体废物，是指不属于工业危险废物的工业固体废物。

[第 2 条 · 本市范围与其他规定优先 · 查看 Lean 形式化](吉安市工业固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市范围与其他规定优先。本市工业生产产生的固体废物污染环境防治适用本条例，有其他法律法规另作规定时从其规定 -/
def article2Rule (inCity industrialSolidWaste separateProvision : Bool) : Bool := inCity && industrialSolidWaste && !separateProvision
theorem article2Positive : article2Rule true true false = true := by decide
example : article2Rule true true false = true := by decide
example : article2Rule true true true = false := by decide
```

</details>

### [吉安市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397)

索引公布日 2021-08-16，施行日 2022-01-01。

> 第二条　本市行政区域内的殡葬活动及其管理适用本条例。
> 对英雄烈士、军人、遗体捐献者、少数民族居民、宗教教职人员、港澳台居民、华侨和外国人的殡葬活动及其管理，国家、本省另有规定的，从其规定｡

[第 2 条 · 地域范围与其他规定优先 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域范围与其他规定优先。本市殡葬活动及管理适用条例，列举人员有国家或省另行规定时从其规定 -/
def article2Rule (inCity funeralMatter listedPerson separateRule : Bool) : Bool := inCity && funeralMatter && !(listedPerson && separateRule)
theorem article2Positive : article2Rule true true true false = true := by decide
example : article2Rule true true true false = true := by decide
example : article2Rule true true true true = false := by decide
```

</details>

> 第十条　自然人、法人或者非法人组织对违反本条例规定的有关情形，可以向民政、公安、自然资源、市场监督管理、城市管理等部门投诉、举报。

[第 10 条 · 投诉举报 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报。自然人、法人、非法人组织均可向有关部门投诉举报违法情形，主体按条文顺序编码0至2 -/
def article10Rule (complainant : Nat) (violation addressedToRelevantAgency : Bool) : Bool := complainant < 3 && violation && addressedToRelevantAgency
theorem article10Positive : article10Rule 2 true true = true := by decide
example : article10Rule 2 true true = true := by decide
example : article10Rule 3 true true = false := by decide
```

</details>

> 第十八条　接运遗体应当使用专用运输车辆，由殡葬服务机构承运。除特殊情况外，不得使用非专用运输车辆接运遗体。
> 接运遗体时应对遗体进行卫生防疫处理，实行封闭运输，防止污染环境。

[第 18 条 · 接运承办主体与车辆 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接运承办主体与车辆。由殡葬服务机构承运，通常须用专用运输车辆，特殊情况允许例外 -/
def article18Rule (funeralService dedicatedVehicle exceptionalCase : Bool) : Bool := funeralService && (dedicatedVehicle || exceptionalCase)
theorem article18Positive : article18Rule true false true = true := by decide
example : article18Rule true false true = true := by decide
example : article18Rule false true false = false := by decide
```

</details>

> 第二十六条　下列死亡人员的骨灰安置在公益性公墓或者公益性骨灰堂的，应当免收墓位或者骨灰安放格位的维护管理费：
> （一）特困供养人员；
> （二）见义勇为牺牲人员；
> （三）遗体和人体器官捐献人员；
> （四）无法查实身份、住所、工作单位和社会关系人员。

[第 26 条 · 维护管理费免收 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理费免收。属于列举对象且骨灰安置于公益性公墓或公益性骨灰堂时免收相应维护管理费 -/
def article26Rule (listedPerson publicCemetery publicColumbarium : Bool) : Bool := listedPerson && (publicCemetery || publicColumbarium)
theorem article26Positive : article26Rule true false true = true := by decide
example : article26Rule true false true = true := by decide
example : article26Rule false true false = false := by decide
```

</details>

> 第二十八条　殡葬服务机构及其从业人员，应当遵守法律法规、操作规程和职业道德，实行规范、文明服务，不得利用工作之便索取、收受财物。

[第 28 条 · 财物限制 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财物限制。殡葬服务机构及其从业人员不得利用工作便利索取或收受财物 -/
def article28Rule (coveredActor usesPosition solicits accepts : Bool) : Bool := coveredActor && usesPosition && (solicits || accepts)
theorem article28Positive : article28Rule true true false true = true := by decide
example : article28Rule true true false true = true := by decide
example : article28Rule true false true false = false := by decide
```

</details>

> 第三十条　办理丧事活动应当遵守法律法规、社会公德，不得妨碍公共秩序、危害公共安全，不得侵害他人的合法权益。
> 鼓励丧事承办人在殡仪馆、殡仪服务站等公共治丧场所办理丧事活动。
> 在城镇办理丧事活动不得占用其他公共场所停放遗体、搭设灵棚，不得沿街游丧、燃放烟花爆竹、抛撒纸钱、焚烧祭品等。

[第 30 条 · 公共治丧场所 · 查看 Lean 形式化](吉安市殡葬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共治丧场所。本条鼓励丧事承办人在殡仪馆、殡仪服务站等公共治丧场所办理丧事 -/
def article30Rule (funeralOrganizer publicFuneralVenue : Bool) : Bool := funeralOrganizer && publicFuneralVenue
theorem article30Positive : article30Rule true true = true := by decide
example : article30Rule true true = true := by decide
example : article30Rule true false = false := by decide
```

</details>

### [吉安市水库水质保护条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa)

索引公布日 2020-12-22，施行日 2020-12-22。

> 第三条　水库水质保护实行政府主导、社会参与、属地管理、分级负责、保护优先、综合治理的原则。

[第 3 条 · 水库水质保护原则 · 查看 Lean 形式化](吉安市水库水质保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库水质保护原则。水库水质保护同时实行所列六项原则。 -/
structure ReservoirProtectionPlan where
  governmentLed : Bool
  publicParticipation : Bool
  territorialManagement : Bool
  tieredResponsibility : Bool
  protectionFirst : Bool
  integratedGovernance : Bool

def followsReservoirPrinciples (p : ReservoirProtectionPlan) : Prop :=
  ((((p.governmentLed = true ∧ p.publicParticipation = true) ∧
    p.territorialManagement = true) ∧ p.tieredResponsibility = true) ∧
    p.integratedGovernance = true) ∧ p.protectionFirst = true

theorem reservoirPrinciplesPrioritizeProtection (p : ReservoirProtectionPlan)
    (h : followsReservoirPrinciples p) : p.protectionFirst = true := h.2

example : followsReservoirPrinciples ⟨true, true, true, true, true, true⟩ := by
  unfold followsReservoirPrinciples
  decide
example : ¬ followsReservoirPrinciples ⟨true, true, true, true, false, true⟩ := by
  unfold followsReservoirPrinciples
  decide
```

</details>

> 第十三条　水库水质保护区的具体范围应当结合水库面积、功能、地形地貌、生态环境、汇水状况等情况，一般按照下列标准划定：
> （一）水域范围：库区内校核洪水位以下对应的水域；
> （二）陆域范围：大中型水库以库区内校核洪水位以上500米范围内的陆域（不超过库区流域分水岭）；小型水库以库区内校核洪水位以上200米范围内的陆域（不超过库区流域分水岭）。

[第 13 条 · 一般划定标准中的陆域范围 · 查看 Lean 形式化](吉安市水库水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般划定标准中的陆域范围。大中型水库的陆域距离上限为五百米，小型水库为二百米，两者均不得超过流域分水岭 -/
def inOrdinaryLandBoundary (largeOrMedium : Bool) (metresAboveFloodLevel : Nat)
    (withinWatershedDivide : Bool) : Bool :=
  decide (metresAboveFloodLevel ≤ (if largeOrMedium then 500 else 200)) &&
    withinWatershedDivide

theorem smallReservoirOverLimit (metresAboveFloodLevel : Nat)
    (h : 200 < metresAboveFloodLevel) (withinWatershedDivide : Bool) :
    inOrdinaryLandBoundary false metresAboveFloodLevel withinWatershedDivide = false := by
  have tooFar : ¬ metresAboveFloodLevel ≤ 200 := Nat.not_le_of_gt h
  simp [inOrdinaryLandBoundary, tooFar]

example : inOrdinaryLandBoundary false 200 true = true := by decide
example : inOrdinaryLandBoundary true 500 false = false := by decide
example : inOrdinaryLandBoundary true 501 true = false := by decide
```

</details>

> 第三十五条　乡镇人民政府、街道办事处、水库管理单位、所有权人或者使用权人应当加强对水库水域的日常巡查，对危害水库水质的行为进行劝阻和制止，劝阻和制止无效的，应当及时向有关主管部门报告，并协助有关主管部门依法处理。

[第 35 条 · 巡查主体对危害水质行为的报告义务 · 查看 Lean 形式化](吉安市水库水质保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡查主体对危害水质行为的报告义务。乡镇政府、街道办事处、水库管理单位、所有权人或使用权人劝阻和制止危害水质行为无效时，应及时向主管部门报告 -/
inductive PatrolRole where
  | townshipGovernment | subdistrictOffice | reservoirManager | owner | user | other
  deriving DecidableEq

def mustReportWaterHarm (role : PatrolRole) (harmsWater interventionEffective : Bool) : Bool :=
  decide (role ≠ .other) && harmsWater && !interventionEffective

theorem ineffectiveInterventionRequiresReport (role : PatrolRole)
    (h : role ≠ .other) :
    mustReportWaterHarm role true false = true := by
  simp [mustReportWaterHarm, h]

example : mustReportWaterHarm .owner true false = true := by decide
example : mustReportWaterHarm .owner true true = false := by decide
example : mustReportWaterHarm .other true false = false := by decide
```

</details>

### [吉安市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6)

索引公布日 2020-12-22，施行日 2020-12-22。

> 第一条　为了加强烟花爆竹燃放管理，减少大气污染，净化市容环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。大气污染减少与市容环境净化均为条文明列目的 -/
def article1Rule (purpose : Nat) : Bool := purpose == 0 || purpose == 1
theorem article1Positive : article1Rule 1 = true := by decide
example : article1Rule 1 = true := by decide
example : article1Rule 2 = false := by decide
```

</details>

> 第二条　本市行政区域内烟花爆竹燃放管理适用本条例。

[第 2 条 · 地域范围 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域范围。本市境内的燃放管理适用条例 -/
def article2Rule (inCity concernsManagement : Bool) : Bool := inCity && concernsManagement
theorem article2Positive : article2Rule true true = true := by decide
example : article2Rule true true = true := by decide
example : article2Rule false true = false := by decide
```

</details>

> 第三条　市、县（市）人民政府应当根据本辖区的实际情况依法合理确定禁止或者限制燃放烟花爆竹的区域、时段和种类，并向社会公布。
> 吉州区人民政府、青原区人民政府、井冈山经济技术开发区管委会、庐陵新区管委会应当根据本辖区的实际情况拟定禁止或者限制燃放烟花爆竹的区域、时段和种类，报市人民政府同意并公布。

[第 3 条 · 辖区方案的报同意程序 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区方案的报同意程序。所列区政府和管委会拟定的方案须报市政府同意并公布 -/
def article3Rule (cityApproved published : Bool) : Bool := cityApproved && published
theorem article3Positive : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule false true = false := by decide
```

</details>

> 第四条　下列地点，任何时段禁止燃放烟花爆竹：
> （一）机关办公场所；
> （二）医疗机构、养老机构、儿童福利院、幼儿园、学校；
> （三）商场、集贸市场、公园、室内公共娱乐场所等人员密集区域；
> （四）车站、码头、机场等交通枢纽，高速公路、隧道、高架路、立交桥等交通设施以及铁路线路安全保护区；
> （五）易燃易爆物品生产、经营、储存场所和输油（气）管线、输变电设施、通讯设施安全保护区；
> （六）山林等重点防火区；
> （七）文物保护单位；
> （八）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 前款规定禁止燃放烟花爆竹的地点，由市、县（市、区）人民政府设置警示标识。

[第 4 条 · 警示标识职责 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识职责。政府在本条所列禁止燃放地点设置警示标识 -/
def article4Rule (listedLocation governmentPlaced : Bool) : Bool := listedLocation && governmentPlaced
theorem article4Positive : article4Rule true true = true := by decide
example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide
```

</details>

> 第五条　在非禁止燃放烟花爆竹区域的公墓区，应当设置集中燃放的设施。

[第 5 条 · 公墓区设施设置义务 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓区设施设置义务。公墓区不在禁止燃放区域内时触发集中设施设置义务 -/
def article5Rule (cemetery prohibitedArea : Bool) : Bool := cemetery && !prohibitedArea
theorem article5Positive : article5Rule true false = true := by decide
example : article5Rule true false = true := by decide
example : article5Rule true true = false := by decide
```

</details>

> 第六条　在非禁止燃放烟花爆竹的区域、地点和时段，不得以下列方式燃放烟花爆竹：
> （一）在房屋楼道、走廊、阳台、窗台、楼顶燃放或者抛掷；
> （二）向行人、车辆、建（构）筑物、公共绿地、地下管网等投掷；
> （三）妨碍行人、影响道路交通安全；
> （四）其他危害公共安全和人身、财产安全的方式。

[第 6 条 · 管制适用前提 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管制适用前提。即使区域、地点和时段均非禁止，本条规定的方式仍受管制 -/
def article6Rule (areaAllowed placeAllowed timeAllowed restrictedManner : Bool) : Bool := areaAllowed && placeAllowed && timeAllowed && restrictedManner
theorem article6Positive : article6Rule true true true true = true := by decide
example : article6Rule true true true true = true := by decide
example : article6Rule true true true false = false := by decide
```

</details>

> 第七条　在重污染天气预警期间，本市行政区域全域禁止燃放烟花爆竹。
> 重污染天气预警信息由市人民政府按照规定程序向社会发布。

[第 7 条 · 预警信息发布 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警信息发布。预警信息须由市政府按规定程序向社会发布 -/
def article7Rule (cityGovernment requiredProcedure publicRelease : Bool) : Bool := cityGovernment && requiredProcedure && publicRelease
theorem article7Positive : article7Rule true true true = true := by decide
example : article7Rule true true true = true := by decide
example : article7Rule true false true = false := by decide
```

</details>

> 第九条　公安机关是烟花爆竹燃放管理工作的主管机关，负责烟花爆竹的公共安全管理，查处违法燃放烟花爆竹的行为。
> 应急管理部门是烟花爆竹生产销售管理工作的主管机关，负责烟花爆竹的安全生产经营监督管理。
> 生态环境、自然资源、住房和城乡建设、民政、城市管理、宣传、文化广电新闻出版旅游、教育体育等部门和供销社按照职责分工，共同做好烟花爆竹燃放监督管理工作。

[第 9 条 · 部门职责分工 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责分工。应急管理部门主管生产销售管理，公安机关主管燃放管理；编码0与1分别表示两组机关及其主管事项 -/
def article9Rule (agency task : Nat) : Bool := (agency == 0 && task == 0) || (agency == 1 && task == 1)
theorem article9Positive : article9Rule 1 1 = true := by decide
example : article9Rule 1 1 = true := by decide
example : article9Rule 1 0 = false := by decide
```

</details>

> 第十条　在禁止燃放烟花爆竹的区域、地点，禁止销售烟花爆竹。
> 本条例实施前，在禁止燃放烟花爆竹范围内已经核发、尚在有效期内的《烟花爆竹经营（零售）许可证》，由原发证部门在本条例实施后一个月内依法撤回，由此给已经取得许可销售烟花爆竹的经营者造成财产损失的，应当依法给予补偿。

[第 10 条 · 零售许可撤回对象 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售许可撤回对象。实施前核发、仍有效且位于禁止燃放范围内的零售许可证属于撤回对象 -/
def article10Rule (issuedBefore valid inProhibitedArea : Bool) : Bool := issuedBefore && valid && inProhibitedArea
theorem article10Positive : article10Rule true true true = true := by decide
example : article10Rule true true true = true := by decide
example : article10Rule true false true = false := by decide
```

</details>

> 第十一条　因重大公共庆典等活动，需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向市、县（市、区）公安机关提出申请，取得燃放许可证，按照燃放安全规程和作业方案进行燃放。

[第 11 条 · 大型活动申请许可 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动申请许可。适用本条的大型活动由主办单位向有权公安机关提出申请并取得许可证 -/
def article11Rule (organizerApplied appliedToPolice obtainedPermit : Bool) : Bool := organizerApplied && appliedToPolice && obtainedPermit
theorem article11Positive : article11Rule true true true = true := by decide
example : article11Rule true true true = true := by decide
example : article11Rule true true false = false := by decide
```

</details>

> 第十二条　广播、电视、报刊、网络等媒体应当开展烟花爆竹燃放管理和移风易俗的公益宣传，引导市民自觉遵守烟花爆竹燃放管理有关规定，对违法燃放烟花爆竹行为进行舆论监督。

[第 12 条 · 媒体公益宣传 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体公益宣传。广播、电视、报刊、网络媒体承担所列公益宣传职责；按条文顺序编码0至3 -/
def article12Rule (mediaKind : Nat) : Bool := mediaKind < 4
theorem article12Positive : article12Rule 3 = true := by decide
example : article12Rule 3 = true := by decide
example : article12Rule 4 = false := by decide
```

</details>

> 第十三条　中小学校和未成年人监护人应当对未成年人进行依法、文明、安全燃放烟花爆竹的教育。

[第 13 条 · 未成年人教育职责 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人教育职责。中小学校和未成年人监护人承担面向未成年人的教育职责 -/
def article13Rule (school guardian minorAudience : Bool) : Bool := (school || guardian) && minorAudience
theorem article13Positive : article13Rule false true true = true := by decide
example : article13Rule false true true = true := by decide
example : article13Rule false true false = false := by decide
```

</details>

> 第十四条　行业主管部门应当对其管理服务对象开展的庆典、丧葬、祭祀等活动进行监督，告知不得违法燃放烟花爆竹的规定；对活动中违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。

[第 14 条 · 行业主管部门报告 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业主管部门报告。活动中出现违法燃放且劝阻无效时，及时向公安机关报告 -/
def article14Rule (regulatedEvent violation warningIgnored : Bool) : Bool := regulatedEvent && violation && warningIgnored
theorem article14Positive : article14Rule true true true = true := by decide
example : article14Rule true true true = true := by decide
example : article14Rule true true false = false := by decide
```

</details>

> 第十五条　在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点提供婚庆、宴席等服务的经营者，应当在提供服务前告知服务对象不得违法燃放烟花爆竹的规定；对在其卫生责任区或者经营场所内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。

[第 15 条 · 服务前告知 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务前告知。在规定区域或地点提供所列服务的经营者应当在提供服务前告知 -/
def article15Rule (coveredLocation coveredService informedBeforeService : Bool) : Bool := coveredLocation && coveredService && informedBeforeService
theorem article15Positive : article15Rule true true true = true := by decide
example : article15Rule true true true = true := by decide
example : article15Rule true true false = false := by decide
```

</details>

> 第十六条　在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点内的物业服务企业，应当书面告知服务对象不得违法燃放烟花爆竹的规定；对在其服务区域内违法燃放烟花爆竹的行为予以劝阻，不听劝阻的，及时向公安机关报告。

[第 16 条 · 物业书面告知 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业书面告知。规定区域或地点内的物业服务企业须书面告知服务对象 -/
def article16Rule (coveredLocation propertyProvider informedInWriting : Bool) : Bool := coveredLocation && propertyProvider && informedInWriting
theorem article16Positive : article16Rule true true true = true := by decide
example : article16Rule true true true = true := by decide
example : article16Rule true true false = false := by decide
```

</details>

> 第十八条　违反本条例规定，在禁止燃放烟花爆竹的区域、地点和时段燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款。
> 违反本条例第六条规定，在非禁止燃放烟花爆竹的区域、地点和时段，以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处二百元以上五百元以下罚款。
> 违反本条例第七条规定，在重污染天气预警期间燃放烟花爆竹的，由公安机关责令停止燃放，处五百元罚款。

[第 18 条 · 处罚金额 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚金额。在禁燃区域地点时段或以本条规定的危害方式燃放的罚款范围为200至500元，违反第七条为500元 -/
def article18Rule (warningViolation : Bool) (yuan : Nat) : Bool := if warningViolation then yuan == 500 else 200 <= yuan && yuan <= 500
theorem article18Positive : article18Rule true 500 = true := by decide
example : article18Rule true 500 = true := by decide
example : article18Rule true 499 = false := by decide
```

</details>

> 第二十条　违反本条例第十五条规定，在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点提供婚庆、宴席等服务的经营者，未履行提前告知、劝阻或者报告义务，并在其卫生责任区或者经营场所内发生违法燃放烟花爆竹行为的，由公安机关处二百元以上一千元以下罚款。
> 违反本条例第十六条规定，在禁止、限制燃放烟花爆竹区域和禁止燃放烟花爆竹地点内的物业服务企业，未履行书面告知、劝阻或者报告义务，并在其服务区域内发生违法燃放烟花爆竹行为的，由公安机关处二百元以上一千元以下罚款。

[第 20 条 · 经营者和物业服务企业罚款条件 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者和物业服务企业罚款条件。主体及发生地点符合本条范围，且有违法燃放并未履行相应义务，罚款200至1000元 -/
def article20Rule (coveredProvider coveredLocation violation dutyOmitted : Bool) (yuan : Nat) : Bool := coveredProvider && coveredLocation && violation && dutyOmitted && (200 <= yuan && yuan <= 1000)
theorem article20Positive : article20Rule true true true true 1000 = true := by decide
example : article20Rule true true true true 1000 = true := by decide
example : article20Rule true true true false 1000 = false := by decide
```

</details>

> 第二十四条　行政管理部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法依规给予问责处理；构成犯罪的，依法追究刑事责任：
> （一）对非法经营和违法燃放烟花爆竹的行为不依法查处的；
> （二）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
> （三）对举报人的举报不受理、不及时调查处理的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 24 条 · 直接责任人员问责 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员问责。对直接责任人员，违反规定且存在未依法查处或不及时处理举报等列举行为时触发问责 -/
def article24Rule (directlyResponsible violatesRegulation listedConduct : Bool) : Bool := directlyResponsible && violatesRegulation && listedConduct
theorem article24Positive : article24Rule true true true = true := by decide
example : article24Rule true true true = true := by decide
example : article24Rule false true true = false := by decide
```

</details>

> 第二十五条　本条例自2019年1月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](吉安市烟花爆竹燃放管理条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码判断是否达到原文所定2019年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article25Rule (date : Nat) : Bool := date >= 20190101
theorem article25Positive : article25Rule 20190101 = true := by decide
example : article25Rule 20190101 = true := by decide
example : article25Rule 20181231 = false := by decide
```

</details>

### [吉安市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553)

按索引 2017-03-29 公布版本，2017-03-29 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吉安市立法条例.lean#L13)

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

> 第六十条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
> 交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。

[第 60 条 · 法规案重新提出程序 · 查看 Lean 形式化](吉安市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案重新提出程序。原表决未通过或原会议通过但省人大常委会不予批准，且提案人认为必须制定时，可以依程序向原审议机关重新提出。市人大主席团或市人大常委会主任会议决定是否列入本机关会议议程。 -/
inductive CityLegislativeBody where
  | peoplesCongress
  | standingCommittee

inductive OriginalBillOutcome where
  | failedVote
  | passedButProvinceStandingCommitteeRefusedApproval
  | other

inductive AgendaDecider where
  | presidium
  | directorsMeeting

def resubmittedBillAgendaDecider (originalBody : CityLegislativeBody)
    (outcome : OriginalBillOutcome) (sponsorFindsNecessary followsPrescribedProcedure : Bool) :
    Option AgendaDecider :=
  if sponsorFindsNecessary && followsPrescribedProcedure then
    match outcome, originalBody with
    | .other, _ => none
    | _, .peoplesCongress => some .presidium
    | _, .standingCommittee => some .directorsMeeting
  else none

theorem rejectedStandingCommitteeBillReturnsToDirectors :
    resubmittedBillAgendaDecider .standingCommittee
      .passedButProvinceStandingCommitteeRefusedApproval true true =
      some .directorsMeeting := rfl

example : resubmittedBillAgendaDecider .peoplesCongress .failedVote true true =
    some .presidium := rfl
example : resubmittedBillAgendaDecider .standingCommittee .failedVote false true = none := rfl
example : resubmittedBillAgendaDecider .peoplesCongress .other true true = none := rfl
```

</details>

### [江西武功山风景名胜区——吉安武功山景区条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb)

索引公布日 2021-10-20，施行日 2022-01-01。

> 第十八条　吉安武功山景区内的宗教事务由宗教事务部门或者由宗教事务部门依法委托安福武功山管委会进行管理。

[第 18 条 · 景区内宗教事务管理 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内宗教事务管理。宗教事务部门可以管理景区宗教事务，安福武功山管委会须经宗教事务部门依法委托。 -/
inductive ReligiousAffairsManager where
  | religiousAffairsDepartment
  | anfuManagementCommittee
  | other

def mayManageScenicReligiousAffairs :
    ReligiousAffairsManager → Bool → Bool
  | .religiousAffairsDepartment, _ => true
  | .anfuManagementCommittee, lawfullyDelegatedByDepartment => lawfullyDelegatedByDepartment
  | .other, _ => false

theorem committeeReligiousManagementNeedsDelegation (delegated : Bool)
    (h : mayManageScenicReligiousAffairs .anfuManagementCommittee delegated = true) :
    delegated = true := h

example : mayManageScenicReligiousAffairs .religiousAffairsDepartment false = true := by decide
example : mayManageScenicReligiousAffairs .anfuManagementCommittee true = true := by decide
example : mayManageScenicReligiousAffairs .anfuManagementCommittee false = false := by decide
```

</details>

> 第二十一条　安福武功山管委会应当建立健全环境保护、野生动植物保护、文物保护、有害生物防治、森林[（草甸）防火、水土保持、地质遗迹保护、地质灾害防治等各项管理制度，明确保护的内容和实施步骤等。]{.mark}

[第 21 条 · 管理制度节选 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理制度节选。安福武功山管委会应建立健全列举的环境、野生动植物、文物、水土保持、地质遗迹和地质灾害管理制度，并明确保护内容及实施步骤。 -/
structure ScenicManagementSystems where
  environmentalProtection : Bool
  wildlifeAndPlantProtection : Bool
  culturalRelicProtection : Bool
  soilAndWaterConservation : Bool
  geologicalRelicProtection : Bool
  geologicalDisasterPrevention : Bool
  protectionDefined : Bool
  implementationDefined : Bool

def meetsSelectedScenicSystemDuties (s : ScenicManagementSystems) : Prop :=
  (s.environmentalProtection = true ∧ s.wildlifeAndPlantProtection = true ∧
    s.culturalRelicProtection = true ∧ s.soilAndWaterConservation = true ∧
    s.geologicalRelicProtection = true ∧ s.geologicalDisasterPrevention = true) ∧
    (s.protectionDefined = true ∧ s.implementationDefined = true)

theorem scenicSystemsSpecifyProtectionAndSteps (s : ScenicManagementSystems)
    (h : meetsSelectedScenicSystemDuties s) :
    s.protectionDefined = true ∧ s.implementationDefined = true := h.2

example : meetsSelectedScenicSystemDuties ⟨true, true, true, true, true, true, true, true⟩ := by
  unfold meetsSelectedScenicSystemDuties
  decide
example : ¬ meetsSelectedScenicSystemDuties ⟨true, true, true, true, true, true, true, false⟩ := by
  unfold meetsSelectedScenicSystemDuties
  decide
```

</details>

> 第二十二条　[禁止对]{.mark}吉安武功山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，[进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。]{.mark}
> 吉安武功山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。

[第 22 条 · 第一款的地表水域改变及例外 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的地表水域改变及例外。景区内的湖泊等水域原则上禁止截流、改向或以其他方式改变，法律或行政法规另有规定的除外 -/
def waterAlterationProhibited (inScenicArea altersSurfaceWater
    lawException administrativeRegulationException : Bool) : Bool :=
  inScenicArea && altersSurfaceWater && !(lawException || administrativeRegulationException)

theorem statutoryExceptionRemovesProhibition (inScenicArea altersSurfaceWater
    administrativeRegulationException : Bool) :
    waterAlterationProhibited inScenicArea altersSurfaceWater true
      administrativeRegulationException = false := by
  simp [waterAlterationProhibited]

example : waterAlterationProhibited true true false false = true := by decide
example : waterAlterationProhibited true true false true = false := by decide
```

</details>

> 第二十八条　吉安武功山景区内禁止下列行为：
> 1.  [移动、损毁界碑、界桩；]{.mark}
> （二）开山、采石、开矿、开荒、修坟立碑、河道采砂等破坏景观、植被和地形地貌的活动；
> （三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （四）违规修建货运索道；
> （五）擅自采伐林木、猎捕野生动物；
> （六）践踏高山草甸或者擅自在规定范围外宿营、搭设帐篷毁坏高山草甸；
> （七）随意丢弃、倾倒、堆放固体废物或者排放未经处理达标的污水；
> （八）在森林[（草甸）防]{.mark}火区域内吸烟、生火、野外涉火祭祀、燃放烟花爆竹等违规用火活动；
> （九）在景物或者设施上刻划、涂污；
> （十）擅自开展攀岩等影响景区资源安全和人身安全的活动；
> （十一）损坏游览、服务、公共交通设施以及其他设施；
> （十二）法律、法规禁止的其他行为。

[第 28 条 · 景区禁止行为第一、二、四至七及九至十二项节选 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区禁止行为第一、二、四至七及九至十二项节选。在景区内列举的破坏界标或景观等行为、违规货运索道、擅自采伐捕猎、损害草甸、违规排放处置、刻划涂污、擅自开展影响资源和人身安全的活动、损坏设施及其他法定禁止行为受禁止。 -/
inductive ScenicConduct where
  | moveOrDamageBoundaryMarker
  | activityDamagingLandscapeVegetationAndLandforms
  | buildFreightCableway (inViolation : Bool)
  | fellTreesOrHuntWildAnimals (unauthorized : Bool)
  | trampleAlpineMeadow
  | campOrPitchTent (unauthorized outsideDesignatedArea damagesAlpineMeadow : Bool)
  | discardDumpOrPileSolidWaste (indiscriminately : Bool)
  | dischargeSewage (treatedToStandard : Bool)
  | carveOrDefaceSceneryOrFacility
  | activitySuchAsClimbing (unauthorized affectsResourceAndPersonalSafety : Bool)
  | damageFacility
  | other (prohibitedByLawOrRegulation : Bool)

def prohibitedScenicConduct (inScenicArea : Bool) (conduct : ScenicConduct) : Bool :=
  inScenicArea && (match conduct with
  | .moveOrDamageBoundaryMarker | .activityDamagingLandscapeVegetationAndLandforms
  | .trampleAlpineMeadow | .carveOrDefaceSceneryOrFacility | .damageFacility => true
  | .buildFreightCableway inViolation => inViolation
  | .fellTreesOrHuntWildAnimals unauthorized => unauthorized
  | .campOrPitchTent unauthorized outsideDesignatedArea damagesAlpineMeadow =>
      unauthorized && outsideDesignatedArea && damagesAlpineMeadow
  | .discardDumpOrPileSolidWaste indiscriminately => indiscriminately
  | .dischargeSewage treatedToStandard => !treatedToStandard
  | .activitySuchAsClimbing unauthorized affectsResourceAndPersonalSafety =>
      unauthorized && affectsResourceAndPersonalSafety
  | .other prohibitedByLawOrRegulation => prohibitedByLawOrRegulation)

theorem unauthorizedCampingDamagingMeadowProhibited :
    prohibitedScenicConduct true (.campOrPitchTent true true true) = true := by decide

example : prohibitedScenicConduct true (.dischargeSewage false) = true := by decide
example : prohibitedScenicConduct true (.campOrPitchTent true true false) = false := by decide
example : prohibitedScenicConduct false .moveOrDamageBoundaryMarker = false := by decide
```

</details>

> 第二十九条　在吉安武功山景区内从事本条例[第二十六条、第二十八条]{.mark}禁止范围以外的建设活动，应当经安福武功山管委会审核后，依照有关法律、法规的规定办理审批手续。

[第 29 条 · 景区建设审核和审批 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区建设审核和审批。景区内第二十六条、第二十八条禁止范围外的建设活动，须经安福武功山管委会审核后依法办理审批。 -/
def scenicConstructionProcedureMet
    (inScenicArea isConstruction prohibitedBy26 prohibitedBy28
      reviewedBeforeApproval lawfullyProcessedApproval : Bool) : Prop :=
  (inScenicArea = true ∧ isConstruction = true ∧ prohibitedBy26 = false ∧
    prohibitedBy28 = false) →
    reviewedBeforeApproval = true ∧ lawfullyProcessedApproval = true

theorem scenicConstructionNeedsPriorReview (reviewed processed : Bool)
    (h : scenicConstructionProcedureMet true true false false reviewed processed) :
    reviewed = true := (h ⟨rfl, rfl, rfl, rfl⟩).1

example : scenicConstructionProcedureMet true true false false true true := by
  unfold scenicConstructionProcedureMet
  decide
example : ¬ scenicConstructionProcedureMet true true false false false true := by
  unfold scenicConstructionProcedureMet
  decide
```

</details>

> 第三十八条　吉安武功山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，各景区不得向旅游者强行出售通票、联票。

[第 38 条 · 统一通票和联票的价格上限 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一通票和联票的价格上限。通票、联票的价格不得超过各单项票的价格之和 -/
def bundlePriceWithinCap (bundlePrice : Nat) (singleTicketPrices : List Nat) : Bool :=
  decide (bundlePrice ≤ singleTicketPrices.sum)

theorem bundleAboveSumFails (bundlePrice : Nat) (singleTicketPrices : List Nat)
    (h : singleTicketPrices.sum < bundlePrice) :
    bundlePriceWithinCap bundlePrice singleTicketPrices = false := by
  simp [bundlePriceWithinCap, Nat.not_le_of_gt h]

example : bundlePriceWithinCap 50 [20, 30] = true := by decide
example : bundlePriceWithinCap 51 [20, 30] = false := by decide
```

</details>

> 第四十七条　违反本条例规定的其他[行为]{.mark}，法律、行政法规已有法律责任规定的，适用其规定。

[第 47 条 · 其他违反条例行为的法律责任 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违反条例行为的法律责任。其他违反条例的行为已有法律或行政法规规定法律责任的，适用其规定。 -/
def appliesExistingLiability
    (isOtherViolation liabilityInLaw liabilityInAdministrativeRegulation : Bool) : Bool :=
  isOtherViolation && (liabilityInLaw || liabilityInAdministrativeRegulation)

theorem existingAdministrativeLiabilityApplies (liabilityInLaw : Bool) :
    appliesExistingLiability true liabilityInLaw true = true := by
  cases liabilityInLaw <;> decide

example : appliesExistingLiability true true false = true := by decide
example : appliesExistingLiability true false false = false := by decide
example : appliesExistingLiability false true true = false := by decide
```

</details>

> 第四十八条　[本条例自2022年1月1日起施行]{.mark}。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2022年1月1日起施行。日期输入按年月日比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def scenicOrdinanceStartReached (year month day : Nat) : Prop :=
  year > 2022 ∨ (year = 2022 ∧ (month > 1 ∨ (month = 1 ∧ day ≥ 1)))

theorem scenicOrdinanceStartsOnJanuaryFirst :
    scenicOrdinanceStartReached 2022 1 1 := by
  unfold scenicOrdinanceStartReached
  decide

example : scenicOrdinanceStartReached 2022 1 2 := by
  unfold scenicOrdinanceStartReached
  decide
example : ¬ scenicOrdinanceStartReached 2021 12 31 := by
  unfold scenicOrdinanceStartReached
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [吉安市“井冈山”农产品区域公用品牌促进条例](原文/吉安市“井冈山”农产品区域公用品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14206.lean#L11) · [5](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L30) · [第 6 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 7 条 · 协同职责核对](条文补录2801.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14205.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 机构身份与应办事项记录](条文补录14205.lean#L28) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录14206.lean#L28) · [第 16 条 · 推动职责核对](条文补录2801.lean#L26) · [第 17 条 · 并列义务](条文补录401.lean#L15) · [第 18 条 · 机构身份与应办事项记录](条文补录14205.lean#L46) · [第 19 条 · 处分对象及认定核对](条文补录14201.lean#L11) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L11) · [21](施行日期.lean#L1) |
| [吉安市住宅物业管理条例](原文/吉安市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [3](吉安市住宅物业管理条例.lean#L11) · [第 4 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 9 条 · 全部条件](条文补录001.lean#L14) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [11](吉安市住宅物业管理条例.lean#L21) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L34) · [第 16 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 17 条 · 日数余量](条文补录001.lean#L50) · [第 18 条 · 日数余量](条文补录001.lean#L74) · [第 19 条 · 业主参与及过半同意](条文补录201.lean#L32) · [第 20 条 · 义务](行为规范001.lean#L19) · [第 21 条 · 列举情形之一](条文补录301.lean#L50) · [第 22 条 · 数量下限](条文补录101.lean#L13) · [第 23 条 · 并列义务](条文补录401.lean#L54) · [第 24 条 · 日数余量](条文补录001.lean#L89) · [第 25 条 · 日数余量](条文补录001.lean#L111) · [第 26 条 · 日数余量](条文补录001.lean#L127) · [第 27 条 · 工作日数余量](条文补录001.lean#L143) · [第 28 条 · 数量上限](条文补录101.lean#L35) · [第 29 条 · 义务](行为规范001.lean#L23) · [第 30 条 · 期限余量](数值规则.lean#L11) · [31](吉安市住宅物业管理条例.lean#L37) · [第 32 条 · 两项禁止分句核对](条文补录4901.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L58) · [第 34 条 · 分句条件义务](条文补录601.lean#L14) · [第 35 条 · 日数余量](条文补录001.lean#L157) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 37 条 · 日数余量](条文补录001.lean#L178) · [38](吉安市住宅物业管理条例.lean#L47) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L205) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 43 条 · 分句条件禁止](条文补录601.lean#L40) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 45 条 · 禁止](行为规范001.lean#L27) · [第 46 条 · 数量下限](条文补录101.lean#L77) · [第 47 条 · 禁止行为](条文补录001.lean#L221) · [第 48 条 · 义务](行为规范001.lean#L31) · [第 49 条 · 日数余量](条文补录001.lean#L242) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 分项禁止](条文补录301.lean#L71) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [第 53 条 · 数量上限](条文补录101.lean#L96) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 55 条 · 数量上限](条文补录101.lean#L110) · [第 56 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [57](吉安市住宅物业管理条例.lean#L67) · [第 58 条 · 数量下限](条文补录101.lean#L124) · [第 59 条 · 义务](行为规范001.lean#L35) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 61 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 62 条 · 罚款区间](条文补录001.lean#L257) · [第 63 条 · 罚款区间](条文补录001.lean#L273) · [第 64 条 · 罚款区间](条文补录001.lean#L287) · [第 65 条 · 罚款区间](条文补录001.lean#L300) · [第 66 条 · 任一情形](条文补录001.lean#L314) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 68 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [69](吉安市住宅物业管理条例.lean#L78) |
| [吉安市城市市容和环境卫生管理条例](原文/吉安市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [3](吉安市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L42) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 依规办理核对](条文补录3801.lean#L12) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 15 条 · 禁止](行为规范001.lean#L46) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 17 条 · 义务与禁止](条文补录601.lean#L66) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 禁止](行为规范001.lean#L50) · [第 21 条 · 分项义务](条文补录301.lean#L116) · [22](吉安市城市市容和环境卫生管理条例.lean#L26) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 禁止行为](条文补录001.lean#L331) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 27 条 · 两项禁止](条文补录601.lean#L79) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 及时办理](条文补录1201.lean#L26) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 禁止](行为规范001.lean#L58) · [第 32 条 · 义务](行为规范001.lean#L62) · [第 33 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 35 条 · 分项义务](条文补录301.lean#L138) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L352) · [第 39 条 · 罚款区间](条文补录001.lean#L365) · [第 40 条 · 罚款区间](条文补录001.lean#L378) · [第 41 条 · 罚款区间](条文补录001.lean#L392) · [第 42 条 · 罚款区间](条文补录001.lean#L405) · [第 43 条 · 限期指令核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L420) · [第 45 条 · 罚款区间](条文补录001.lean#L435) · [第 46 条 · 罚款区间](条文补录001.lean#L448) · [第 47 条 · 罚款区间](条文补录001.lean#L462) · [第 48 条 · 罚款区间](数值规则.lean#L28) · [第 49 条 · 罚款区间](条文补录001.lean#L478) · [第 50 条 · 罚款区间](条文补录001.lean#L492) · [第 51 条 · 罚款区间](条文补录001.lean#L505) · [第 52 条 · 罚款区间](条文补录001.lean#L520) · [53](吉安市城市市容和环境卫生管理条例.lean#L42) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 57 条 · 何时开始施行](条文补录14401.lean#L14) |
| [吉安市工业固体废物污染环境防治条例](原文/吉安市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](吉安市工业固体废物污染环境防治条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L39) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L73) · [第 16 条 · 义务](行为规范001.lean#L77) · [第 17 条 · 数量上限](条文补录101.lean#L138) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 并列依据核对](条文补录2301.lean#L26) · [第 21 条 · 数量下限](条文补录101.lean#L150) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 23 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 罚款区间](条文补录001.lean#L533) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 罚款区间](数值规则.lean#L41) · [第 30 条 · 倍数罚款](条文补录101.lean#L162) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L65) · [第 32 条 · 法律法规转致](条文补录1001.lean#L78) · [第 33 条 · 何时开始施行](条文补录001.lean#L547) |
| [吉安市殡葬管理条例](原文/吉安市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](吉安市殡葬管理条例.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L84) · [10](吉安市殡葬管理条例.lean#L22) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 制定编制主体](条文补录2201.lean#L12) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 禁止行为](条文补录001.lean#L560) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [18](吉安市殡葬管理条例.lean#L32) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L88) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 23 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [26](吉安市殡葬管理条例.lean#L43) · [第 27 条 · 义务](行为规范001.lean#L92) · [28](吉安市殡葬管理条例.lean#L57) · [第 29 条 · 义务](行为规范001.lean#L96) · [30](吉安市殡葬管理条例.lean#L67) · [第 31 条 · 数量上限](条文补录101.lean#L176) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 倍数罚款](条文补录101.lean#L190) · [第 35 条 · 倍数罚款](条文补录101.lean#L204) · [第 36 条 · 倍数罚款](条文补录101.lean#L218) · [第 37 条 · 限期指令核对](条文补录2601.lean#L26) · [第 38 条 · 倍数罚款](条文补录101.lean#L232) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 倍数罚款](条文补录101.lean#L248) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L581) |
| [吉安市水库水质保护条例](原文/吉安市水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [3](吉安市水库水质保护条例.lean#L64) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 并列义务](条文补录401.lean#L67) · [第 8 条 · 层级履行核对](条文补录4701.lean#L43) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [13](吉安市水库水质保护条例.lean#L11) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 并列公开核对](条文补录2301.lean#L40) · [第 16 条 · 普遍禁止](条文补录701.lean#L40) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 24 条 · 规定要求核对](条文补录1401.lean#L39) · [第 25 条 · 编制文件](条文补录1601.lean#L90) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 标准规范核对](条文补录1401.lean#L52) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 层级履行核对](条文补录4701.lean#L73) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 32 条 · 推进职责核对](条文补录2801.lean#L65) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L116) · [35](吉安市水库水质保护条例.lean#L33) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 37 条 · 义务](行为规范001.lean#L107) · [第 38 条 · 法律法规转致](条文补录1001.lean#L117) · [第 39 条 · 任一情形](条文补录001.lean#L594) · [第 40 条 · 罚款区间](数值规则.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L612) · [第 42 条 · 罚款区间](条文补录001.lean#L625) · [第 43 条 · 罚款区间](条文补录001.lean#L645) · [第 44 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L659) · [第 46 条 · 罚款区间](条文补录001.lean#L672) · [第 47 条 · 罚款区间](条文补录001.lean#L687) · [第 48 条 · 罚款区间](条文补录001.lean#L701) · [第 49 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 51 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 52 条 · 何时开始施行](条文补录14202.lean#L14) |
| [吉安市烟花爆竹燃放管理条例](原文/吉安市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6) | 25 | [1](吉安市烟花爆竹燃放管理条例.lean#L11) · [2](吉安市烟花爆竹燃放管理条例.lean#L21) · [3](吉安市烟花爆竹燃放管理条例.lean#L31) · [4](吉安市烟花爆竹燃放管理条例.lean#L42) · [5](吉安市烟花爆竹燃放管理条例.lean#L61) · [6](吉安市烟花爆竹燃放管理条例.lean#L71) · [7](吉安市烟花爆竹燃放管理条例.lean#L85) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L53) · [9](吉安市烟花爆竹燃放管理条例.lean#L96) · [10](吉安市烟花爆竹燃放管理条例.lean#L108) · [11](吉安市烟花爆竹燃放管理条例.lean#L119) · [12](吉安市烟花爆竹燃放管理条例.lean#L129) · [13](吉安市烟花爆竹燃放管理条例.lean#L139) · [14](吉安市烟花爆竹燃放管理条例.lean#L149) · [15](吉安市烟花爆竹燃放管理条例.lean#L159) · [16](吉安市烟花爆竹燃放管理条例.lean#L169) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [18](吉安市烟花爆竹燃放管理条例.lean#L179) · [第 19 条 · 未满周岁](条文补录101.lean#L262) · [20](吉安市烟花爆竹燃放管理条例.lean#L191) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 23 条 · 法律法规转致](条文补录1001.lean#L156) · [24](吉安市烟花爆竹燃放管理条例.lean#L202) · [25](吉安市烟花爆竹燃放管理条例.lean#L216) |
| [吉安市立法条例](原文/吉安市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 13 条 · 征求职责核对](条文补录2801.lean#L78) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 征求职责核对](条文补录2801.lean#L91) · [第 17 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L144) · [第 19 条 · 报告报送要求](条文补录2401.lean#L11) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L104) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 30 条 · 全体过半数核对](条文补录14802.lean#L12) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L80) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L25) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L117) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 条件义务](条文补录401.lean#L93) · [第 40 条 · 阶段义务](条文补录501.lean#L67) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [42](吉安市立法条例.lean#L13) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L274) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 48 条 · 可选办理方式](条文补录3101.lean#L82) · [第 49 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 50 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 51 条 · 并列行为核对](条文补录2301.lean#L68) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 阶段义务](条文补录501.lean#L80) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 55 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 56 条 · 义务](行为规范001.lean#L118) · [第 57 条 · 过半数](条文补录101.lean#L289) · [第 58 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 59 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [60](吉安市立法条例.lean#L43) · [第 61 条 · 义务](行为规范001.lean#L122) · [第 62 条 · 及时办理](条文补录1201.lean#L78) · [第 63 条 · 日数余量](条文补录001.lean#L714) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 义务](行为规范001.lean#L126) · [第 66 条 · 何时开始施行](条文补录14202.lean#L28) |
| [江西武功山风景名胜区——吉安武功山景区条例](原文/江西武功山风景名胜区——吉安武功山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L133) · [第 5 条 · 清单职责适用](条文补录2001.lean#L27) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L137) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 12 条 · 会同办理](条文补录1201.lean#L91) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 16 条 · 主语或事项与履行记录](条文补录14801.lean#L30) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [18](江西武功山风景名胜区——吉安武功山景区条例.lean#L56) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 20 条 · 主体权利行使](条文补录901.lean#L51) · [21](江西武功山风景名胜区——吉安武功山景区条例.lean#L80) · [22](江西武功山风景名胜区——吉安武功山景区条例.lean#L11) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 主语或事项与履行记录](条文补录14801.lean#L48) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [28](江西武功山风景名胜区——吉安武功山景区条例.lean#L112) · [29](江西武功山风景名胜区——吉安武功山景区条例.lean#L164) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 书面方式](条文补录1201.lean#L104) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 主体许可行为](条文补录901.lean#L64) · [第 37 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [38](江西武功山风景名胜区——吉安武功山景区条例.lean#L30) · [第 39 条 · 义务](行为规范001.lean#L141) · [第 40 条 · 义务](行为规范001.lean#L145) · [第 41 条 · 罚款区间](数值规则.lean#L67) · [第 42 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L728) · [第 44 条 · 罚款区间](条文补录001.lean#L742) · [第 45 条 · 罚款区间](条文补录001.lean#L755) · [第 46 条 · 罚款区间](条文补录001.lean#L772) · [47](江西武功山风景名胜区——吉安武功山景区条例.lean#L187) · [48](江西武功山风景名胜区——吉安武功山景区条例.lean#L204) |
| [吉安市文明行为促进条例](原文/吉安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175e3b571c514e3) | 待核 | [原文第 44 行](原文/吉安市文明行为促进条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L8) |
