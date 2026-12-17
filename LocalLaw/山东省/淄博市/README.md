# 淄博市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 50 件**　共归档 50 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,937 / 1,937 个可计条号，其中 1,889 条涉及具体规则，另有 48 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淄博市人民防空工程建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321)

索引公布日 2004-06-01。

> 第一条　为了加强人民防空工程（以下简称人防工程）的建设和管理，保护人民生命和财产安全，根据《中华人民共和国人民防空法》和《山东省实施＜中华人民共和国人民防空法＞办法》，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以加强建设管理及保护生命财产为目的。 -/
def civilPurpose (management life property : Bool) : Bool := management && life && property

theorem civilPurpose_rule (management life property : Bool) :
    civilPurpose management life property = (management && life && property) := rfl

example : civilPurpose true true true = true := by decide
example : civilPurpose true true false = false := by decide
```

</details>

> 第二条　本条例所称人防工程是指为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。

[第 2 条 · 法规划分的工程类别 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规划分的工程类别。范围包括单独修建的地下防护建筑及结合地面建筑修建的防空地下室。 -/
def classifiedCivilWorks (independentProtectiveBuilding integratedCivilBasement : Bool) : Bool := independentProtectiveBuilding || integratedCivilBasement

theorem classifiedCivilWorks_rule (independentProtectiveBuilding integratedCivilBasement : Bool) :
    classifiedCivilWorks independentProtectiveBuilding integratedCivilBasement = (independentProtectiveBuilding || integratedCivilBasement) := rfl

example : classifiedCivilWorks false true = true := by decide
example : classifiedCivilWorks false false = false := by decide
```

</details>

> 第六条　市、区县人民政府和同级军事机关领导本行政区域内的人民防空工作。
> 市人民防空主管部门统一负责本市行政区域内人防工程的建设和管理工作；区县人民防空主管部门负责本行政区域内人防工程的建设和管理工作。
> 计划、规划、建设、国土资源、财政、公安消防等部门，应当按照各自职责，做好人防工程建设管理的相关工作。

[第 6 条 · 行政职责 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政职责。市级主管部门统一负责，区县主管部门负责本行政区域。 -/
def districtRemit (districtOffice withinDistrict : Bool) : Bool := districtOffice && withinDistrict

theorem districtRemit_rule (districtOffice withinDistrict : Bool) :
    districtRemit districtOffice withinDistrict = (districtOffice && withinDistrict) := rfl

example : districtRemit true true = true := by decide
example : districtRemit true false = false := by decide
```

</details>

> 第八条　一切组织和个人都有得到人民防空保护的权利；都必须依法履行人民防空的义务。

[第 8 条 · 主体范围 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主体范围。组织或个人均属于权利义务主体。 -/
def civilSubject (organization individual : Bool) : Bool := organization || individual

theorem civilSubject_rule (organization individual : Bool) :
    civilSubject organization individual = (organization || individual) := rfl

example : civilSubject false true = true := by decide
example : civilSubject false false = false := by decide
```

</details>

> 第十一条　对在人防工程建设和管理工作中做出显著成绩的单位和个人，市、区县人民政府和同级军事机关给予表彰和奖励。

[第 11 条 · 表彰条件 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰条件。单位或个人在建设管理中做出显著成绩的，属于表彰奖励对象。 -/
def commendation (organization individual distinguished : Bool) : Bool := (organization || individual) && distinguished

theorem commendation_rule (organization individual distinguished : Bool) :
    commendation organization individual distinguished = ((organization || individual) && distinguished) := rfl

example : commendation true false true = true := by decide
example : commendation true false false = false := by decide
```

</details>

> 第十五条　市、区县人民防空主管部门应当依据人防工程建设规划，编制本级人防工程建设中长期计划，经本级人民政府发展计划主管部门审核，报上一级人民防空主管部门批准后实施。

[第 15 条 · 计划审批程序 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划审批程序。依规划编制的中长期计划经本级发展计划主管部门审核，并由上一级主管部门批准后实施。 -/
def planImplementation (basedOnPlan reviewed approved : Bool) : Bool := basedOnPlan && reviewed && approved

theorem planImplementation_rule (basedOnPlan reviewed approved : Bool) :
    planImplementation basedOnPlan reviewed approved = (basedOnPlan && reviewed && approved) := rfl

example : planImplementation true true true = true := by decide
example : planImplementation true true false = false := by decide
```

</details>

> 第十七条　城市供电、供水、供气、供热、通信、交通等公用基础设施及其重要物资储备工程、重要经济目标的规划和建设，应当注重开发利用地下空间，采取可靠的防护技术措施，增强防空抗毁能力。
> 城市地下交通干线、地下过街道、地下停车场及其他地下工程的建设应当兼顾人民防空需要。

[第 17 条 · 规划统筹义务 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划统筹义务。城市地下交通、地下过街道、地下停车场及其他地下工程的建设应兼顾法定人民防空需要。 -/
def undergroundPlanningDuty (urbanUndergroundProject considersStatutoryNeeds : Bool) : Bool := urbanUndergroundProject && considersStatutoryNeeds

theorem undergroundPlanningDuty_rule (urbanUndergroundProject considersStatutoryNeeds : Bool) :
    undergroundPlanningDuty urbanUndergroundProject considersStatutoryNeeds = (urbanUndergroundProject && considersStatutoryNeeds) := rfl

example : undergroundPlanningDuty true true = true := by decide
example : undergroundPlanningDuty true false = false := by decide
```

</details>

> 第十八条　人防工程建设分工和经费来源按下列规定执行：
> （一）人民防空指挥工程，由人民防空主管部门组织修建，建设经费由本级人民政府预算安排；
> （二）公用的人员掩蔽工程和疏散干道工程，由人民防空主管部门组织修建，建设经费由各级人民政府预算安排、国家预算补助和人民防空主管部门筹措解决；
> （三）医疗救护、物资储备、重要经济目标和防空专业队防护等专用工程，由有关部门负责组织修建，建设经费列入基本建设投资计划；
> （四）单位的人员、物资掩蔽工程，由单位负责组织修建，建设经费由单位自筹；
> （五）防空地下室工程，由有关单位或者个人负责组织修建，建设经费由单位或者个人筹措。

[第 18 条 · 单位工程经费来源 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位工程经费来源。单位的人员及物资掩蔽工程由单位组织建设且经费自筹。 -/
def unitFunding (unitOrganizes selfFinanced : Bool) : Bool := unitOrganizes && selfFinanced

theorem unitFunding_rule (unitOrganizes selfFinanced : Bool) :
    unitFunding unitOrganizes selfFinanced = (unitOrganizes && selfFinanced) := rfl

example : unitFunding true true = true := by decide
example : unitFunding true false = false := by decide
```

</details>

> 第十九条　城市规划区内的新建民用建筑，建设单位应当按照国家规定同步建设符合防护标准的防空地下室。

[第 19 条 · 建设单位义务触发条件 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位义务触发条件。城市规划区内新建民用建筑的建设单位负有同步建设义务。 -/
def concurrentConstructionDuty (inUrbanPlanningArea newConstruction civilBuilding : Bool) : Bool := inUrbanPlanningArea && newConstruction && civilBuilding

theorem concurrentConstructionDuty_rule (inUrbanPlanningArea newConstruction civilBuilding : Bool) :
    concurrentConstructionDuty inUrbanPlanningArea newConstruction civilBuilding = (inUrbanPlanningArea && newConstruction && civilBuilding) := rfl

example : concurrentConstructionDuty true true true = true := by decide
example : concurrentConstructionDuty true false true = false := by decide
```

</details>

> 第二十一条　应当修建防空地下室的新建民用建筑，因地质、地形等原因不宜修建的，应当报人民防空主管部门批准，并按照规定缴纳易地建设费，由人民防空主管部门组织易地修建。

[第 21 条 · 易地建设审批和缴费 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设审批和缴费。因地质、地形等不宜修建时，办理易地建设需经主管部门批准并依规定缴费。 -/
def relocationProcedure (unsuitable approved feePaid : Bool) : Bool := unsuitable && approved && feePaid

theorem relocationProcedure_rule (unsuitable approved feePaid : Bool) :
    relocationProcedure unsuitable approved feePaid = (unsuitable && approved && feePaid) := rfl

example : relocationProcedure true true true = true := by decide
example : relocationProcedure true false true = false := by decide
```

</details>

> 第二十三条　除国家和省规定的减免项目外，任何部门和个人不得批准减少应建防空地下室建筑面积和减免易地建设费，或者降低防空地下室防护标准。

[第 23 条 · 减免审批边界 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 减免审批边界。无国家或省规定的减免项目时，不得批准减免易地建设费。 -/
def feeReliefException (nationalProject provincialProject : Bool) : Bool := nationalProject || provincialProject

theorem feeReliefException_rule (nationalProject provincialProject : Bool) :
    feeReliefException nationalProject provincialProject = (nationalProject || provincialProject) := rfl

example : feeReliefException false true = true := by decide
example : feeReliefException false false = false := by decide
```

</details>

> 第二十五条　防空地下室竣工后，由人民防空主管部门按照《人防工程施工及验收规范》和《人民防空工程质量检验评定标准》的规定，实行备案审查，审查不合格的，不得投入使用。

[第 25 条 · 竣工备案审查 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工备案审查。竣工后备案审查未合格不得投入使用。 -/
def passedFilingReview (filed passed : Bool) : Bool := filed && passed

theorem passedFilingReview_rule (filed passed : Bool) :
    passedFilingReview filed passed = (filed && passed) := rfl

example : passedFilingReview true true = true := by decide
example : passedFilingReview true false = false := by decide
```

</details>

> 第二十九条　任何单位和个人不得实施下列行为：
> （一）侵占人防工程；
> （二）向人防工程内排放废水、废气和倾倒废弃物；
> （三）在人防工程出入口设置障碍、堆放物品，妨碍人防工程维护、管理和使用；
> （四）在单独修建的人防工程口部预留建筑物倒塌半径防护范围内新建、改建、扩建其他建筑物；
> （五）未经批准，在单独修建的人防工程五十米范围内采石、取土、爆破、挖洞；
> （六）改变人防工程主体结构、拆除人防工程设备设施或者其他危害人防工程安全和使用效能的行为；
> （七）故意损坏人防设施或者在人防工程内生产或者储存易燃、易爆、剧毒、放射性和腐蚀性等危险品。

[第 29 条 · 环保禁止条款 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环保禁止条款。排放废水、废气或倾倒废弃物均属禁止行为。 -/
def prohibitedDischarge (wastewater exhaust dumping : Bool) : Bool := wastewater || exhaust || dumping

theorem prohibitedDischarge_rule (wastewater exhaust dumping : Bool) :
    prohibitedDischarge wastewater exhaust dumping = (wastewater || exhaust || dumping) := rfl

example : prohibitedDischarge false true false = true := by decide
example : prohibitedDischarge false false false = false := by decide
```

</details>

> 第三十一条　人防工程确需拆除的，应当经市人民防空主管部门审核，报原批准机关批准，并由拆除单位按照相同防护等级和建筑面积重建或者按照重置价格补偿。

[第 31 条 · 拆除审批、重建或补偿 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除审批、重建或补偿。确需拆除需经市主管部门审核及原批准机关批准，并按规定重建或补偿。 -/
def removalProcedure (necessary reviewed approved rebuilt compensated : Bool) : Bool := necessary && reviewed && approved && (rebuilt || compensated)

theorem removalProcedure_rule (necessary reviewed approved rebuilt compensated : Bool) :
    removalProcedure necessary reviewed approved rebuilt compensated = (necessary && reviewed && approved && (rebuilt || compensated)) := rfl

example : removalProcedure true true true false true = true := by decide
example : removalProcedure true true false true true = false := by decide
```

</details>

> 第三十六条　国家机关及其工作人员在人防工程的建设和管理工作中，有下列行为之一的，依法给予行政处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
> （一）收取防空地下室易地建设费后，未按规定建设人防工程的；
> （二）索取、收受贿赂的；
> （三）截留、克扣、挪用、贪污人防工程建设资金的；
> （四）玩忽职守、滥用职权、徇私舞弊、弄虚作假的。

[第 36 条 · 赔偿责任 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿责任。列举违法行为造成损失时，依法承担赔偿责任。 -/
def civilCompensation (listedMisconduct loss : Bool) : Bool := listedMisconduct && loss

theorem civilCompensation_rule (listedMisconduct loss : Bool) :
    civilCompensation listedMisconduct loss = (listedMisconduct && loss) := rfl

example : civilCompensation true true = true := by decide
example : civilCompensation true false = false := by decide
```

</details>

> 第三十八条　本条例所称民用建筑，是指除工业生产厂房及配套设施以外的所有非生产性建筑。

[第 38 条 · 民用建筑定义 · 查看 Lean 形式化](淄博市人民防空工程建设管理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建筑定义。民用建筑属于非生产性建筑，排除工业生产厂房及配套设施。 -/
def civilBuilding (nonproductive industrialPlant ancillary : Bool) : Bool := nonproductive && !(industrialPlant || ancillary)

theorem civilBuilding_rule (nonproductive industrialPlant ancillary : Bool) :
    civilBuilding nonproductive industrialPlant ancillary = (nonproductive && !(industrialPlant || ancillary)) := rfl

example : civilBuilding true false false = true := by decide
example : civilBuilding true false true = false := by decide
```

</details>

### [淄博市企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37)

索引公布日 2015-09-25。

> 第三十条　厂务公开的基本形式和主要载体是职工代表大会。
> 厂务公开的形式还包括厂务公开栏、厂情发布会、厂务联席会、向职工董事和职工监事通报、企业内部信息网络、广播、电视、厂报等。

[第 30 条 · 厂务公开途径 · 查看 Lean 形式化](淄博市企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厂务公开途径。职工代表大会是基本形式和主要载体，其余公开形式包括所列公告、通报和媒介。 -/
inductive DisclosureChannel where
  | workersCongress | noticeBoard | briefing | jointMeeting | notifyEmployeeDirectorsAndSupervisors
  | internalNetwork | radio | television | factoryNewspaper | other
  deriving DecidableEq
inductive DisclosureRole where
  | primary | supplemental | unclassified
  deriving DecidableEq
def factoryDisclosureRole : DisclosureChannel → DisclosureRole
  | .workersCongress => .primary
  | .other => .unclassified
  | _ => .supplemental
theorem workersCongressIsPrimaryIff (channel : DisclosureChannel) :
    factoryDisclosureRole channel = .primary ↔ channel = .workersCongress := by
  cases channel <;> decide
example : factoryDisclosureRole .noticeBoard = .supplemental := by decide
example : factoryDisclosureRole .noticeBoard ≠ .primary := by decide
```

</details>

> 第三十七条　工资集体协商一般每年进行一次，协商双方可以就下列内容开展协商:
> （一）工资分配制度、工资标准和工资分配形式；
> （二）职工年度平均工资水平及其调整幅度；
> （三）奖金、津贴、补贴等分配办法；
> （四）工资支付办法；
> （五）计时工资、计件单价、劳动定额标准；
> （六）加班加点工资待遇；
> （七）试用期以及病、事假等期间的工资待遇；
> （八）其他福利待遇；
> （九）工资协议的起止时间；
> （十）变更、解除工资协议的程序；
> （十一）工资协议的终止条件；
> （十二）工资协议的违约责任；
> （十三）双方认为应当协商约定的其他事项。

[第 37 条 · 年度协商与议题 · 查看 Lean 形式化](淄博市企业民主管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度协商与议题。工资集体协商原则上每年一次，可协商所列十二类议题及双方认为应当约定的其他议题。 -/
inductive WageTopic where
  | distributionSystemsStandardsForm | averageWageAndAdjustment | bonusesAllowancesSubsidies
  | payment | timePieceAndQuotas | overtime | probationAndLeave | otherBenefits | dates
  | amendmentAndRescission | termination | breachLiability | other
def isOrdinaryAnnualBargainingSchedule (sessionsPerYear : Nat) : Bool := sessionsPerYear == 1
def wageBargainingTopicAllowed (topic : WageTopic) (agreedByBothParties : Bool) : Bool :=
  match topic with
  | .other => agreedByBothParties
  | _ => true
theorem additionalWageTopicIff (agreedByBothParties : Bool) :
    wageBargainingTopicAllowed .other agreedByBothParties = true ↔ agreedByBothParties = true := by rfl
example : wageBargainingTopicAllowed .breachLiability false = true := by decide
example : wageBargainingTopicAllowed .other false = false := by decide
example : isOrdinaryAnnualBargainingSchedule 1 = true := by decide
example : isOrdinaryAnnualBargainingSchedule 2 = false := by decide
```

</details>

> 第五十一条　工资协议期满前三个月内，职工和企业双方均可向对方书面提出协商要约，进行下一轮的工资集体协商。

[第 51 条 · 下一轮协商要约期限 · 查看 Lean 形式化](淄博市企业民主管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 下一轮协商要约期限。员工方和企业方可在期满前三个月内书面向对方要约。模型传入已按历法计算的窗口起点。 -/
def wageOfferAllowed (authorizedParty written deliveredToOtherParty : Bool) (windowStart expiry day : Nat) : Bool :=
  authorizedParty && written && deliveredToOtherParty && decide (windowStart ≤ day ∧ day < expiry)
theorem wageOfferWindowIff (windowStart expiry day : Nat) :
    wageOfferAllowed true true true windowStart expiry day = true ↔ windowStart ≤ day ∧ day < expiry := by
  simp [wageOfferAllowed]
example : wageOfferAllowed true true true 100 192 100 = true := by decide
example : wageOfferAllowed true true true 100 192 99 = false := by decide
example : wageOfferAllowed true true true 100 192 192 = false := by decide
```

</details>

### [淄博市公共场所禁止吸烟的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7)

索引公布日 1995-06-14。

> 第三条　本行政区域内的地方国家机关、企业事业单位、社会团体以及其他组织，可以对其内部的会议室、图书室、非营业性娱乐场所等，设定为禁止吸烟的场所，并做好监督管理工作。

[第 3 条 · 内部场所禁烟设定 · 查看 Lean 形式化](淄博市公共场所禁止吸烟的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部场所禁烟设定。本行政区域内的组织可以对其内部会议室等场所设定禁烟并做好监督管理。 -/
def mayDesignateInternalNoSmoking (localOrganization internalVenue : Bool) : Bool := localOrganization && internalVenue
theorem mayDesignateInternalNoSmokingConditions (localOrganization internalVenue : Bool) :
    mayDesignateInternalNoSmoking localOrganization internalVenue = (localOrganization && internalVenue) := rfl
example : mayDesignateInternalNoSmoking true true = true := by decide
example : mayDesignateInternalNoSmoking true false = false := by decide
```

</details>

> 第七条　在禁止吸烟场所内，被动吸烟者有权要求该场所内吸烟者停止吸烟。
> 被动吸烟者有权要求禁止吸烟场所的所在单位履行本规定的职责，并有权向市、区（县）卫生行政管理部门举报违反本规定的行为。

[第 7 条 · 被动吸烟者的请求权 · 查看 Lean 形式化](淄博市公共场所禁止吸烟的规定.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被动吸烟者的请求权。在禁烟场所内，被动吸烟者可以要求该场所内的吸烟者停止吸烟。 -/
def mayRequestSmokingStop (passiveSmoker insideNoSmokingVenue : Bool) : Bool := passiveSmoker && insideNoSmokingVenue
theorem mayRequestSmokingStopConditions (passiveSmoker insideNoSmokingVenue : Bool) :
    mayRequestSmokingStop passiveSmoker insideNoSmokingVenue = (passiveSmoker && insideNoSmokingVenue) := rfl
example : mayRequestSmokingStop true true = true := by decide
example : mayRequestSmokingStop true false = false := by decide
```

</details>

### [淄博市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5)

索引公布日 2001-12-10。

> 第一条　为了加强公共汽车客运管理，维护营运秩序，提高服务质量，保障乘客和经营者的合法权益，根据本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淄博市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例目的包括维护营运秩序、提高服务质量并保障乘客和经营者的合法权益。 -/
def busPurpose (order quality passengerRights operatorRights : Bool) : Bool := order && quality && passengerRights && operatorRights

theorem busPurpose_rule (order quality passengerRights operatorRights : Bool) :
    busPurpose order quality passengerRights operatorRights = (order && quality && passengerRights && operatorRights) := rfl

example : busPurpose true true true true = true := by decide
example : busPurpose true true false true = false := by decide
```

</details>

> 第二十四条　遇有抢险救灾或者其他特殊情况时，经营者和驾驶员应当服从交通行政主管部门或者公安交通管理部门统一调度用车。

[第 24 条 · 特殊情形调度义务 · 查看 Lean 形式化](淄博市公共汽车客运管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情形调度义务。遇抢险救灾或其他特殊情形，经营者或驾驶员服从两类主管机关之一的统一用车调度。 -/
def dispatchDuty (rescue special operator driver transportAgency trafficPolice : Bool) : Bool := (rescue || special) && (operator || driver) && (transportAgency || trafficPolice)

theorem dispatchDuty_rule (rescue special operator driver transportAgency trafficPolice : Bool) :
    dispatchDuty rescue special operator driver transportAgency trafficPolice = ((rescue || special) && (operator || driver) && (transportAgency || trafficPolice)) := rfl

example : dispatchDuty true false false true true false = true := by decide
example : dispatchDuty false false true true true true = false := by decide
```

</details>

### [淄博市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727)

索引公布日 2022-04-08，施行日 2022-07-01。

> 第十三条　本市实行犬只狂犬病免疫制度和养犬登记制度。

[第 13 条 · 淄博市养犬管理制度 · 查看 Lean 形式化](淄博市养犬管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 淄博市养犬管理制度。市内实行犬只狂犬病免疫制度及养犬登记制度 -/
def dogManagementDualRegimes (withinZibo dogKeeping rabiesImmunizationRegime registrationRegime : Bool) : Bool :=
  withinZibo && dogKeeping && (rabiesImmunizationRegime || registrationRegime)

theorem dogManagementDualRegimesBoundary :
    dogManagementDualRegimes true true true true = true ∧ dogManagementDualRegimes true false true true = false := by decide

example : dogManagementDualRegimes true true true true = true := by decide
example : dogManagementDualRegimes true false true true = false := by decide
```

</details>

> 第二十三条　一般管理区内，养犬人应当持有效证件和合法有效的犬只免疫证办理养犬登记手续，由公安机关为养犬人发放养犬登记证、登记标识。

[第 23 条 · 一般管理区的养犬登记 · 查看 Lean 形式化](淄博市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区的养犬登记。办理登记应持有效证件及合法有效的犬只免疫证。 -/
def dogRegistrationDocuments (validID validImmunityCertificate : Bool) : Bool :=
  validID && validImmunityCertificate
theorem dogRegistrationNeedsBothDocuments :
    dogRegistrationDocuments true false = false := by decide
example : dogRegistrationDocuments true true = true := by decide
example : dogRegistrationDocuments false true = false := by decide
```

</details>

> 第二十七条　公安、农业农村部门可以按照方便居民的原则，在社区、动物诊疗机构等场所实施犬只免疫、登记等工作。

[第 27 条 · 便民受理场所和主管部门 · 查看 Lean 形式化](淄博市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 便民受理场所和主管部门。公安农业农村部门可按便民原则在社区动物诊疗机构等设置免疫登记服务 -/
def localDogServiceSiteAuthority (publicSecurity agricultureRuralDepartment residentConvenience communityVenue veterinaryFacility similarVenue immunizationService registrationService : Bool) : Bool :=
  (publicSecurity || agricultureRuralDepartment) && residentConvenience && (communityVenue || veterinaryFacility || similarVenue) && (immunizationService || registrationService)

theorem localDogServiceSiteAuthorityBoundary :
    localDogServiceSiteAuthority true true true true true true true true = true ∧ localDogServiceSiteAuthority true true false true true true true true = false := by decide

example : localDogServiceSiteAuthority true true true true true true true true = true := by decide
example : localDogServiceSiteAuthority true true false true true true true true = false := by decide
```

</details>

> 第三十条　养犬人携犬出户，应当为犬只佩戴登记标识，用不长于二米的犬绳（链）牵领，并随身携带工具，即时清除犬粪；在楼道、电梯以及其他拥挤场所主动避让他人。

[第 30 条 · 携犬出户的登记标识、牵领及便溺清理义务 · 查看 Lean 形式化](淄博市养犬管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬出户的登记标识、牵领及便溺清理义务。以正整数厘米表示犬绳长度，并合取佩戴标识、牵领、携带工具及即时清除犬粪条件。本模型限于出户时发生犬只排便的情形。 -/
def dogOutingCleanup (marked led hasTool cleaned : Bool) (leashCm : Nat) : Bool :=
  marked && led && decide (leashCm ≤ 200) && hasTool && cleaned
theorem dogLeashOverTwoMetersFails :
    dogOutingCleanup true true true true 201 = false := by decide
example : dogOutingCleanup true true true true 200 = true := by decide
example : dogOutingCleanup true true true false 180 = false := by decide
```

</details>

> 第三十七条　犬只收容留检场所应当查验收容犬只的登记信息，对能够查询到养犬人的，通知养犬人携带有效证件在十日内认领，拒绝认领的，视为无主犬；对无法查询或者无法联系到养犬人的，在养犬管理服务信息系统发布犬只招领公告。

[第 37 条 · 收容犬只的招领公告 · 查看 Lean 形式化](淄博市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容犬只的招领公告。无法查询养犬人或无法联系养犬人时，在养犬管理服务信息系统发布犬只招领公告。 -/
def dogClaimNotice (keeperIdentified keeperReachable : Bool) : Bool :=
  !keeperIdentified || !keeperReachable
theorem unreachableDogKeeperRequiresNotice :
    dogClaimNotice true false = true := by decide
example : dogClaimNotice false false = true := by decide
example : dogClaimNotice true true = false := by decide
```

</details>

### [淄博市农业综合开发项目管护办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f)

索引公布日 2006-04-03。

> 第九条　土地治理项目的机井、水渠、管线、电器、泵机等水利设施由受益农户共同负责管护。

[第 9 条 · 土地治理项目水利设施 · 查看 Lean 形式化](淄博市农业综合开发项目管护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地治理项目水利设施。受益农户共同负责管护。 -/
def jointCareRequired (landImprovement waterFacility beneficiary : Bool) : Bool :=
  landImprovement && waterFacility && beneficiary

theorem jointCareForBeneficiaryHouseholds :
    jointCareRequired true true true = true := rfl

example : jointCareRequired false true true = false := rfl
example : jointCareRequired true true false = false := rfl
```

</details>

### [淄博市国土绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40)

索引公布日 2018-09-25，施行日 2018-09-25。

> 第十一条　下列区域可以规划为林地:
> （一）荒山、荒滩、荒坡、荒沟的宜林地;
> （二）坡度25度以上的坡地、坡耕地;
> （三）采矿废弃地;
> （四）主要河流上游、水库周围需要建设防护林的区域。

[第 11 条 · 可以规划为林地的区域 · 查看 Lean 形式化](淄博市国土绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可以规划为林地的区域。列举荒山等宜林地、坡度达25度的坡地或坡耕地、采矿废弃地、主要河流上游或水库周围需建防护林的区域。坡度以百分之一度计。 -/
def forestPlanningEligible (barrenSuitable slopingLand miningWaste
    designatedWaterVicinity needsShelterForest : Bool) (slopeHundredths : Nat) : Bool :=
  barrenSuitable || (slopingLand && decide (2500 ≤ slopeHundredths)) ||
    miningWaste || (designatedWaterVicinity && needsShelterForest)
theorem forestPlanningIncludesTwentyFiveDegrees :
    forestPlanningEligible false true false false false 2500 = true := by decide
example : forestPlanningEligible false false false true true 0 = true := by decide
example : forestPlanningEligible false true false true false 2499 = false := by decide
```

</details>

> 第十二条　市级国土绿化规划应当合理确定生态公益林和商品林的比例,其中生态公益林面积应当占森林总面积的50%以上。

[第 12 条 · 市级国土绿化规划中的生态公益林面积下限 · 查看 Lean 形式化](淄博市国土绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级国土绿化规划中的生态公益林面积下限。在森林总面积为正时，用同一面积单位比较生态公益林面积的两倍与森林总面积。 -/
def publicWelfareForestShare (publicArea totalArea : Nat) : Bool :=
  decide (0 < totalArea ∧ totalArea ≤ 2 * publicArea)
theorem roundedDownHalfFailsForestShare :
    publicWelfareForestShare 50 101 = false := by decide
example : publicWelfareForestShare 50 100 = true := by decide
example : publicWelfareForestShare 49 100 = false := by decide
```

</details>

> 第二十三条　部门、单位、个人的年度绿化任务由区县、乡镇人民政府下达。
> 部门、单位、个人应当完成年度绿化任务，除特别干旱年份或者其他不可抗力外，造林成活率应当达到85％以上。

[第 23 条 · 年度绿化任务中的造林成活率 · 查看 Lean 形式化](淄博市国土绿化条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度绿化任务中的造林成活率。造林成活率通常须达到85％，特别干旱年份或其他不可抗力情形例外。以实际成活量和造林量比较比例。 -/
def annualTreeSurvival (exceptionalDrought otherForceMajeure : Bool)
    (surviving planted : Nat) : Bool :=
  exceptionalDrought || otherForceMajeure ||
    decide (0 < planted ∧ 85 * planted ≤ 100 * surviving)
theorem forceMajeureExceptsSurvivalThreshold :
    annualTreeSurvival false true 84 100 = true := by decide
example : annualTreeSurvival false false 85 100 = true := by decide
example : annualTreeSurvival false false 84 100 = false := by decide
```

</details>

> 第三十条　生态公益林建设,以政府投资为主,吸收社会资金共同建设;商品林建设,以收益人投资为主,政府给予适当扶持。

[第 30 条 · 生态公益林和商品林投资分工 · 查看 Lean 形式化](淄博市国土绿化条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态公益林和商品林投资分工。生态公益林政府投资为主吸收社会资金，商品林收益人投资为主政府扶持 -/
def forestDevelopmentFundingModel (publicWelfareForest governmentPrimaryInvestor commercialForest beneficiaryPrimaryInvestor : Bool) : Bool :=
  (publicWelfareForest && governmentPrimaryInvestor) || (commercialForest && beneficiaryPrimaryInvestor)

theorem forestDevelopmentFundingModelBoundary :
    forestDevelopmentFundingModel true true true true = true ∧ forestDevelopmentFundingModel true false true false = false := by decide

example : forestDevelopmentFundingModel true true true true = true := by decide
example : forestDevelopmentFundingModel true false true false = false := by decide
```

</details>

### [淄博市地下管线管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511)

索引公布日 2016-11-28。

> 第四十条　在地下综合管廊建成区域，除因技术要求无法纳入综合管廊的管线外，各类管线应当全部纳入地下综合管廊，不得在地下综合管廊以外建设管线。

[第 40 条 · 已建成地下综合管廊区域的管线纳入义务 · 查看 Lean 形式化](淄博市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成地下综合管廊区域的管线纳入义务。区域已建成综合管廊且管线未因技术要求无法纳入时，应将该管线纳入管廊。 -/
def corridorInclusionRequired (corridorBuilt technicallyExcluded : Bool) : Bool :=
  corridorBuilt && !technicallyExcluded
theorem technicalExceptionRemovesCorridorDuty :
    corridorInclusionRequired true true = false := by decide
example : corridorInclusionRequired true false = true := by decide
example : corridorInclusionRequired false false = false := by decide
```

</details>

> 第五十三条　本章规定的行政处罚，依照集中行使行政处罚权有关规定应当由城市管理和行政执法部门处罚的，由城市管理和行政执法部门实施处罚。

[第 53 条 · 集中行使行政处罚权时的实施机关 · 查看 Lean 形式化](淄博市地下管线管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中行使行政处罚权时的实施机关。本章规定的处罚依集中行使行政处罚权规定应由城市管理和行政执法部门处罚的，由该部门实施。 -/
def urbanManagementImplementsPenalty (penaltyInChapter assignedUnderCentralization : Bool) : Bool :=
  penaltyInChapter && assignedUnderCentralization
theorem centralizedAssignmentDeterminesEnforcer :
    urbanManagementImplementsPenalty true true = true := by decide
example : urbanManagementImplementsPenalty true false = false := by decide
example : urbanManagementImplementsPenalty false true = false := by decide
```

</details>

### [淄博市地方史志工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8)

索引公布日 2009-11-30。

> 第十二条　市、区县人民政府地方史志工作机构依法向本行政区域内机关、社会团体、企业事业单位及个人征集地方史志资料。有关单位和个人应当在规定时限内提供真实、准确的资料。地方史志工作机构可以对所需资料进行阅读、摘抄和复制，但涉及国家秘密、商业秘密和个人隐私以及不符合档案开放条件的除外。
> 地方史志资料所有者或者持有者提供有关资料，可以获得适当报酬。地方史志资料所有者或者持有者不得故意提供虚假资料。

[第 12 条 · 地方史志工作机构对所需资料的阅读、摘抄和复制 · 查看 Lean 形式化](淄博市地方史志工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方史志工作机构对所需资料的阅读、摘抄和复制。涉及国家秘密、商业秘密、个人隐私或者不符合档案开放条件时，排除本款所列资料利用权限。 -/
def canUseRequiredMaterial
    (stateSecret tradeSecret privateInfo archiveOpen : Bool) : Bool :=
  archiveOpen && !stateSecret && !tradeSecret && !privateInfo

theorem canUseRequiredMaterial_iff
    (stateSecret tradeSecret privateInfo archiveOpen : Bool) :
    canUseRequiredMaterial stateSecret tradeSecret privateInfo archiveOpen = true ↔
      archiveOpen = true ∧ stateSecret = false ∧ tradeSecret = false ∧ privateInfo = false := by
  cases stateSecret <;> cases tradeSecret <;> cases privateInfo <;>
    cases archiveOpen <;> decide

example : canUseRequiredMaterial false false false true = true := rfl
example : canUseRequiredMaterial false true false true = false := rfl
example : canUseRequiredMaterial false false false false = false := rfl
```

</details>

> 第十六条　地方志书、地方综合年鉴文稿上报后，审查机构应当认真审查，及时出具审查意见；审查未通过的，不得公开出版；在审查过程中发现存在重大质量问题的，应当退回重修；已经通过审查，需要作重大调整和修改的，应当重新报审。

[第 16 条 · 地方志书、地方综合年鉴稿件审查中的重修和重新报审 · 查看 Lean 形式化](淄博市地方史志工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方志书、地方综合年鉴稿件审查中的重修和重新报审。审查中发现重大质量问题应退回重修；通过审查后需要作重大调整和修改，应重新报审。 -/
inductive ReviewStage where
  | underReview
  | notPassed
  | passed
  deriving DecidableEq

def reviewRevisionDuties
    (stage : ReviewStage) (majorQualityIssue majorRevisionNeeded : Bool) : Bool × Bool :=
  (decide (stage = .underReview) && majorQualityIssue,
    decide (stage = .passed) && majorRevisionNeeded)

theorem reviewRevisionDuties_iff
    (stage : ReviewStage) (majorQualityIssue majorRevisionNeeded : Bool) :
    ((reviewRevisionDuties stage majorQualityIssue majorRevisionNeeded).1 = true ↔
      stage = .underReview ∧ majorQualityIssue = true) ∧
    ((reviewRevisionDuties stage majorQualityIssue majorRevisionNeeded).2 = true ↔
      stage = .passed ∧ majorRevisionNeeded = true) := by
  cases stage <;> cases majorQualityIssue <;> cases majorRevisionNeeded <;> decide

example : reviewRevisionDuties .underReview true false = (true, false) := rfl
example : reviewRevisionDuties .passed false true = (false, true) := rfl
example : reviewRevisionDuties .passed false false = (false, false) := rfl
```

</details>

> 第十七条　地方志书、地方综合年鉴和相关地情文献为职务作品，其著作权由组织编纂的机构享有，参与编纂的人员依法享有署名权。

[第 17 条 · 史志著作权及署名权主体 · 查看 Lean 形式化](淄博市地方史志工作条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 史志著作权及署名权主体。地方志年鉴及地情文献属职务作品，组织编纂机构有著作权，参与编者有署名权 -/
def localHistoryCompilationCopyright (listedLocalHistoryWork copyrightClaim institutionOrganizedCompilation attributionClaim participatedInCompilation : Bool) : Bool :=
  listedLocalHistoryWork && ((copyrightClaim && institutionOrganizedCompilation) || (attributionClaim && participatedInCompilation))

theorem localHistoryCompilationCopyrightBoundary :
    localHistoryCompilationCopyright true true true true true = true ∧ localHistoryCompilationCopyright false true true true true = false := by decide

example : localHistoryCompilationCopyright true true true true true = true := by decide
example : localHistoryCompilationCopyright false true true true true = false := by decide
```

</details>

### [淄博市城市绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304)

索引公布日 2005-08-08。

> 第十八条　城市公园、绿化广场应当以植物造景为主，其绿化面积不得低于总面积的70％。

[第 18 条 · 城市公园和绿化广场 · 查看 Lean 形式化](淄博市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公园和绿化广场。以植物造景为主，且绿化面积达到总面积百分之七十。 -/
def parkLandscapingCompliant (plantLed : Bool) (greenArea totalArea : Nat) : Bool :=
  plantLed && decide (70 * totalArea ≤ 100 * greenArea)

theorem exactlySeventyPercentMeetsThreshold (greenArea totalArea : Nat)
    (exactRatio : 100 * greenArea = 70 * totalArea) :
    parkLandscapingCompliant true greenArea totalArea = true := by
  simp [parkLandscapingCompliant, exactRatio]

example : parkLandscapingCompliant true 70 100 = true := rfl
example : parkLandscapingCompliant true 69 100 = false := rfl
example : parkLandscapingCompliant false 80 100 = false := rfl
```

</details>

> 第二十三条　城市绿化管理责任分工：
> （一）政府投资建设的公共绿地、防护绿地、风景林地、道路绿地和行道树，由城市园林绿化管理机构负责；
> （二）单位和个人投资建设的绿地，由投资者负责；
> （三）居住区、居住小区绿地，由其管理单位或者产权单位负责。

[第 23 条 · 城市绿化管理责任分工 · 查看 Lean 形式化](淄博市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化管理责任分工。政府投资建设的五类绿化由城市园林绿化管理机构负责，单位或个人投资的绿地由投资者负责，居住区和居住小区绿地由管理单位或者产权单位负责。 -/
inductive GreenSpaceCategory where
  | governmentPublic | governmentProtective | governmentScenic
  | governmentRoadside | governmentStreetTree | privatelyFunded | residential

inductive GreenSpaceManager where
  | cityGreeningAuthority | investor | managingEntity | propertyOwner
  deriving DecidableEq

def responsibleForGreening (category : GreenSpaceCategory)
    (manager : GreenSpaceManager) : Bool :=
  match category with
  | .governmentPublic | .governmentProtective | .governmentScenic
  | .governmentRoadside | .governmentStreetTree => decide (manager = .cityGreeningAuthority)
  | .privatelyFunded => decide (manager = .investor)
  | .residential => decide (manager = .managingEntity ∨ manager = .propertyOwner)

theorem residentialResponsibilityIncludesBothRoles :
    responsibleForGreening .residential .managingEntity = true ∧
    responsibleForGreening .residential .propertyOwner = true := by decide

example : responsibleForGreening .governmentStreetTree .cityGreeningAuthority = true := rfl
example : responsibleForGreening .privatelyFunded .cityGreeningAuthority = false := rfl
```

</details>

### [淄博市基本农田保护办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7)

索引公布日 2018-09-25，施行日 2018-09-25。

> 第三条　基本农田保护应当贯彻"全面规划、合理利用、用养结合、严格管理"的方针。

[第 3 条 · 基本农田保护方针 · 查看 Lean 形式化](淄博市基本农田保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本农田保护方针。基本农田保护并行贯彻全面规划、合理利用、用养结合和严格管理。 -/
def implementsFarmlandPolicy (comprehensivePlanning reasonableUse useAndConservation strictManagement : Bool) : Bool := comprehensivePlanning && reasonableUse && useAndConservation && strictManagement
theorem implementsFarmlandPolicyConditions (comprehensivePlanning reasonableUse useAndConservation strictManagement : Bool) :
    implementsFarmlandPolicy comprehensivePlanning reasonableUse useAndConservation strictManagement = (comprehensivePlanning && reasonableUse && useAndConservation && strictManagement) := rfl
example : implementsFarmlandPolicy true true true true = true := by decide
example : implementsFarmlandPolicy true true true false = false := by decide
```

</details>

### [淄博市太河水库饮用水源地保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2)

索引公布日 2026-07-28，施行日 2026-08-15。

> 第二条　本条例适用于太河水库饮用水源地（以下简称水源地）的保护管理。
> 水源地保护范围，包括太河水库饮用水水源地一级保护区、二级保护区、准保护区。

[第 2 条 · 水源地保护区域 · 查看 Lean 形式化](淄博市太河水库饮用水源地保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源地保护区域。条例覆盖太河水库饮用水水源地的一级、二级及准保护区。 -/
inductive TaiheZone where
  | primary | secondary | quasi | outside

def taiheZoneCovered (isTaihe : Bool) (zone : TaiheZone) : Bool :=
  isTaihe && match zone with
  | .primary | .secondary | .quasi => true
  | .outside => false

theorem taiheQuasiZoneCovered : taiheZoneCovered true .quasi = true := by decide

example : taiheZoneCovered true .primary = true := by decide
example : taiheZoneCovered true .outside = false := by decide
```

</details>

> 第三条　水源地的水质按照国家《地表水环境质量标准》Ⅱ类水实施保护。

[第 3 条 · 水源地水质保护标准 · 查看 Lean 形式化](淄博市太河水库饮用水源地保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源地水质保护标准。水源地实施地表水环境质量Ⅱ类水标准。 -/
def taiheQualityClass (classNumber : Nat) : Bool :=
  classNumber == 2

theorem taiheQualityClassIsTwo (classNumber : Nat)
    (h : taiheQualityClass classNumber = true) : classNumber = 2 := by
  simpa [taiheQualityClass] using h

example : taiheQualityClass 2 = true := by decide
example : taiheQualityClass 3 = false := by decide
```

</details>

> 第十条　太河水库百年一遇防洪水位线（高程236.71米）水平向外延伸一百米以内的水域和陆域，饮用水引水渠两侧水平向外延伸十米以内的区域，为一级保护区。
> 除一级保护区以外，北起水库大坝，南至源泉镇淄河桥，西起辛大铁路，东至洪峨公路东太河村北段及东太河村以南、西皮峪村以北，淄河东岸向外延伸五百米的区域，为二级保护区。区域内含源泉东村、源泉西村、源泉北村、西皮峪村、郑家村、城子村、南镇后村、北镇后村、西石门村、东石门村、淄河村、前怀村、马陵村、孙家庄村、西南牟村、东南牟村、北牟村、南阳村、太河村、东崖村、东太河村、后庄村、东峪村。
> 除一级、二级保护区以外，太河水库大坝以上淄河流域为准保护区。区域内含博山区石马镇、博山镇、池上镇全境，以及博山区源泉镇、淄川区太河镇、西河镇位于淄河与孝妇河分水岭以东区域。

[第 10 条 · 一级保护区水平向外延伸范围 · 查看 Lean 形式化](淄博市太河水库饮用水源地保护管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区水平向外延伸范围。以厘米表示距离，库区基线外一百米和引水渠两侧十米均含界。 -/
def taihePrimaryBuffers (fromFloodLine fromIntakeCanal : Nat) : Bool :=
  decide (fromFloodLine ≤ 10000 ∨ fromIntakeCanal ≤ 1000)

theorem taihePrimaryIncludesEndpoints :
    taihePrimaryBuffers 10000 1001 = true ∧ taihePrimaryBuffers 10001 1000 = true := by decide

example : taihePrimaryBuffers 9999 1001 = true := by decide
example : taihePrimaryBuffers 10001 1001 = false := by decide
```

</details>

> 第十六条　在二级保护区内禁止下列行为：
> （一）新建、改建、扩建排放污染物的建设项目；
> （二）设置油库、炸药库和化学物品仓库；
> （三）向河道倾倒、填埋工业废渣、废液以及建筑、生产、生活垃圾或者堆放秸秆；
> （四）未采取防溢、防渗、防漏、防挥发和防火防爆措施运输油类以及其他有毒有害物质；
> （五）未按规定采取措施从事网箱养殖、旅游；
> （六）建设畜禽养殖场；
> （七）其他违反法律、法规规定可能对水体造成危害的行为。
> 在二级保护区内禁止的行为，在一级保护区内同时禁止。

[第 16 条 · 一级与二级保护区的排污建设项目 · 查看 Lean 形式化](淄博市太河水库饮用水源地保护管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级与二级保护区的排污建设项目。一级和二级保护区都禁止新建、改建或扩建排放污染物的建设项目。 -/
def taihePollutingWorksBan (primary secondary regulatedPollutingWorks : Bool) : Bool :=
  (primary || secondary) && regulatedPollutingWorks

theorem taihePollutingWorksBanCondition : taihePollutingWorksBan true false true = true := by
  decide

example : taihePollutingWorksBan false true true = true := by decide
example : taihePollutingWorksBan false false true = false := by decide
```

</details>

### [淄博市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f)

2024年12月20日通过，2025年1月18日山东省人大常委会批准，2025年1月21日公布。

> 第十三条　区县人民政府应当以镇、街道为单位，至少配置一处综合性养老服务设施，辐射带动周边村（社区）居家养老服务发展。

[第 13 条 · 全文 · 查看 Lean 形式化](淄博市居家养老服务条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMinimumFacilityCoverage (unitFacilityCounts : List Nat) : Prop :=
  ∀ count ∈ unitFacilityCounts, 1 ≤ count

theorem unserved_unit_precludes_minimum_coverage (unitFacilityCounts : List Nat)
    (unserved : 0 ∈ unitFacilityCounts) : ¬ meetsMinimumFacilityCoverage unitFacilityCounts := by
  intro meets
  exact (by decide : ¬ (1 ≤ 0)) (meets 0 unserved)

example : meetsMinimumFacilityCoverage [1, 2] := by
  intro count member
  simp at member
  rcases member with rfl | rfl <;> decide

example : ¬ meetsMinimumFacilityCoverage [5, 0, 2] := by
  apply unserved_unit_precludes_minimum_coverage
  simp
```

</details>

### [淄博市户外广告设置和建筑物外立面保持整洁管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454)

索引公布日 2020-09-28，施行日 2020-09-28。

> 第六条　任何单位和个人对违反本条例的行为有权举报、投诉，城市管理主管部门和其他相关部门应当及时调查处理。

[第 6 条 · 投诉举报与部门处理 · 查看 Lean 形式化](淄博市户外广告设置和建筑物外立面保持整洁管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报与部门处理。单位或个人可以举报投诉违反条例的行为；主管部门和相关部门应及时调查处理 -/
def complaintHandlingDue (isUnit isPerson violation report complaint relevantDepartment : Bool) : Bool :=
  (isUnit || isPerson) && violation && (report || complaint) && relevantDepartment

theorem individualComplaintRequiresPromptHandling :
    complaintHandlingDue false true true false true true = true := by decide

example : complaintHandlingDue true false true true false true = true := by decide
example : complaintHandlingDue false true false false true true = false := by decide
```

</details>

> 第三十八条　违反本条例规定，区县城市管理主管部门责令设置人限期拆除户外广告设施或者牌匾，逾期不拆除的，依法强制拆除。

[第 38 条 · 依法强制拆除的条件 · 查看 Lean 形式化](淄博市户外广告设置和建筑物外立面保持整洁管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法强制拆除的条件。区县城市管理主管部门责令设置人限期拆除违法户外广告设施或牌匾，逾期未拆除时依法强制拆除 -/
def removalEnforcementApplies (violation districtOrder outdoorAd signboard expired removed : Bool) : Bool :=
  violation && districtOrder && (outdoorAd || signboard) && expired && !removed

theorem overdueSignRemovalTriggersEnforcement :
    removalEnforcementApplies true true false true true false = true := by decide

example : removalEnforcementApplies true true true false true false = true := by decide
example : removalEnforcementApplies true true true false true true = false := by decide
```

</details>

### [淄博市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2)

索引公布日 2023-12-06，施行日 2024-03-01。

> 第四十九条　本条例相关用语含义如下：
> （一）基础设施包括：开发项目区划红线内道路、景观绿化、雨污水管线、路灯、环卫、公共健身设施、雨水收集、非机动车停车棚、机动车停车场（库）、充电桩、智能化监控、安防、消防等设施设备；封闭运行的太阳能热水、管道直饮水系统、地源热泵等设施设备；供水、供电、供气、供暖、通信、有线电视等专业经营设施设备以及相关管线和计量装置。
> （二）公共服务配套设施包括：开发项目内教育、卫生健康、养老服务、文化体育、邮政、社区服务、商业服务、物业管理与服务等房屋建筑。

[第 49 条 · 设施分类 · 查看 Lean 形式化](淄博市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施分类。基础设施条目按红线内设施、封闭运行系统和专业经营设施分类；公共服务配套涵盖项目内条文所列用途的房屋建筑。 -/
inductive FacilityGroup where
  | redLineInfrastructure | closedUtilitySystem | specializedUtility | publicServiceBuilding | other
inductive DevelopmentFacilityClass where
  | infrastructure | publicServiceSupport | outsideScope
  deriving DecidableEq
def classifyDevelopmentFacility (group : FacilityGroup) (insideProjectOrRedLine : Bool) :
    DevelopmentFacilityClass :=
  match group with
  | .closedUtilitySystem | .specializedUtility => .infrastructure
  | .redLineInfrastructure => if insideProjectOrRedLine then .infrastructure else .outsideScope
  | .publicServiceBuilding => if insideProjectOrRedLine then .publicServiceSupport else .outsideScope
  | .other => .outsideScope
theorem supportBuildingClassificationIff (insideProject : Bool) :
    classifyDevelopmentFacility .publicServiceBuilding insideProject = .publicServiceSupport ↔
    insideProject = true := by
  cases insideProject <;> decide
example : classifyDevelopmentFacility .specializedUtility true = .infrastructure := by decide
example : classifyDevelopmentFacility .publicServiceBuilding false ≠ .publicServiceSupport := by decide
```

</details>

### [淄博市新型墙体材料发展应用与民用建筑节能条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621)

索引公布日 2020-09-28，施行日 2020-09-28。

> 第九条　鼓励研制、开发、引进、推广、使用建筑节能新技术、新工艺、新材料和新设备，限制使用或者禁止使用能源消耗高的技术、工艺、材料和设备。建设单位、设计单位、施工单位不得在民用建筑活动中使用国家、省列入禁止使用目录的技术、工艺、材料和设备。

[第 9 条 · 民用建筑节能技术、工艺、材料和设备 · 查看 Lean 形式化](淄博市新型墙体材料发展应用与民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建筑节能技术、工艺、材料和设备。鼓励节能创新；高耗能项目受限制或禁止；建设、设计和施工单位不得在民用建筑活动中使用国家或省目录所列禁用项目。 -/
inductive BuildingActor where
| developer | designer | contractor | other

inductive EnergyEfficiencyAction where
  | research | develop | introduce | promote | use

def encouragedEnergyEfficiencyAction (action : EnergyEfficiencyAction)
    (energySavingInnovation : Bool) : Bool :=
  match action, energySavingInnovation with
  | .research, true | .develop, true | .introduce, true | .promote, true | .use, true => true
  | _, _ => false

inductive EnergyUseControl where
  | restrictionOrProhibition | noHighConsumptionControl

def controlForEnergyConsumption (highConsumption : Bool) : EnergyUseControl :=
  if highConsumption then .restrictionOrProhibition else .noHighConsumptionControl

def catalogUseProhibited (actor : BuildingActor)
    (civilBuilding inNationalCatalog inProvincialCatalog : Bool) : Bool :=
  match actor with
  | .developer | .designer | .contractor =>
      civilBuilding && (inNationalCatalog || inProvincialCatalog)
  | .other => false

theorem eitherCatalogTriggersProhibition (national provincial : Bool)
    (listed : national || provincial = true) :
    catalogUseProhibited .developer true national provincial = true ∧
    catalogUseProhibited .designer true national provincial = true ∧
    catalogUseProhibited .contractor true national provincial = true := by
  simpa [catalogUseProhibited] using listed

example : catalogUseProhibited .contractor true false true = true := rfl
example : catalogUseProhibited .designer true false false = false := rfl
example : catalogUseProhibited .developer false true true = false := rfl
```

</details>

### [淄博市林木保护管理规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b)

索引公布日 2018-09-25，施行日 2018-09-25。

> 第七条　国有和集体所有的林木林地，个人所有的林木和使用的林地，由区、县以上人民政府登记造册，核发林权证书，确认所有权或者使用权。

[第 7 条 · 林权登记发证 · 查看 Lean 形式化](淄博市林木保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林权登记发证。区、县以上人民政府登记造册并核发林权证书，确认对应所有权或使用权 -/
inductive ForestRight where
  | stateOwned | collectivelyOwned | individuallyOwnedTrees | individuallyUsedLand | other

def forestRightRegistrationDue (atLeastDistrictOrCounty : Bool) (right : ForestRight) : Bool :=
  atLeastDistrictOrCounty && (match right with
    | .other => false
    | _ => true)

theorem individualForestLandUseIsRegistrable :
    forestRightRegistrationDue true .individuallyUsedLand = true := by decide

example : forestRightRegistrationDue true .collectivelyOwned = true := by decide
example : forestRightRegistrationDue false .individuallyOwnedTrees = false := by decide
```

</details>

### [淄博市殡葬管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45)

索引公布日 2012-08-02，施行日 2012-08-02。

> 第一条　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本市实际，制定本条例。\

[第 1 条 · 立法目的 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强殡葬管理、推进改革及促进社会主义精神文明建设。 -/
def funeralPurpose (management reform civility : Bool) : Bool := management && reform && civility

theorem funeralPurpose_rule (management reform civility : Bool) :
    funeralPurpose management reform civility = (management && reform && civility) := rfl

example : funeralPurpose true true true = true := by decide
example : funeralPurpose true false true = false := by decide
```

</details>

> 第二条　本市行政区域内的殡葬活动、殡葬服务和管理，适用本条例。\

[第 2 条 · 地域及事项 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项。市行政区域内的殡葬活动、服务或管理在适用范围内。 -/
def funeralScope (inCity activity service management : Bool) : Bool := inCity && (activity || service || management)

theorem funeralScope_rule (inCity activity service management : Bool) :
    funeralScope inCity activity service management = (inCity && (activity || service || management)) := rfl

example : funeralScope true false true false = true := by decide
example : funeralScope false true true true = false := by decide
```

</details>

> 第三条　殡葬管理工作坚持实行火葬、破除丧葬陋俗、文明节俭办丧事的原则。\
> 尊重少数民族的丧葬习俗。自愿改革丧葬习俗的，他人不得干涉。\

[第 3 条 · 自愿改革丧葬习俗 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿改革丧葬习俗。不得干涉他人自愿改革丧葬习俗。 -/
def interferenceProhibited (voluntaryReform interference : Bool) : Bool := voluntaryReform && interference

theorem interferenceProhibited_rule (voluntaryReform interference : Bool) :
    interferenceProhibited voluntaryReform interference = (voluntaryReform && interference) := rfl

example : interferenceProhibited true true = true := by decide
example : interferenceProhibited true false = false := by decide
```

</details>

> 第五条　市、区(县)人民政府应当制定殡葬设施建设规划，将新建和改建殡仪馆(含火葬场，下同)、公墓(含骨灰堂等骨灰安放设施，下同)等纳入城乡建设规划和土地利用计划。\

[第 5 条 · 纳入相关规划 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入相关规划。新建或改建设施纳入城乡建设规划和土地利用计划。 -/
def facilityPlan (newBuild renovation urbanRuralPlan landPlan : Bool) : Bool := (newBuild || renovation) && urbanRuralPlan && landPlan

theorem facilityPlan_rule (newBuild renovation urbanRuralPlan landPlan : Bool) :
    facilityPlan newBuild renovation urbanRuralPlan landPlan = ((newBuild || renovation) && urbanRuralPlan && landPlan) := rfl

example : facilityPlan false true true true = true := by decide
example : facilityPlan true false true false = false := by decide
```

</details>

> 第六条　建设殡葬设施应当根据全市殡葬设施建设规划，履行审批手续：\
> （一）新建和改建殡仪馆，由市、区(县)民政部门会同有关部门提出方案，报同级人民政府审批；\
> （二）农村为村民设置的公益性墓地应当经乡(镇)人民政府审核同意后，报区(县)民政部门审批；\
> （三）建设经营性公墓，由区(县)民政部门会同有关部门提出方案，经市民政部门审核同意后，报省民政部门审批。\

[第 6 条 · 经营性公墓审批 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性公墓审批。区县联合提出方案，市民政审核同意后报省民政审批。 -/
def commercialCemeteryApproval (districtProposal cityConsent provincialApproval : Bool) : Bool := districtProposal && cityConsent && provincialApproval

theorem commercialCemeteryApproval_rule (districtProposal cityConsent provincialApproval : Bool) :
    commercialCemeteryApproval districtProposal cityConsent provincialApproval = (districtProposal && cityConsent && provincialApproval) := rfl

example : commercialCemeteryApproval true true true = true := by decide
example : commercialCemeteryApproval true false true = false := by decide
```

</details>

> 第七条　禁止在下列区域建造坟墓：\
> （一）耕地、林地；\
> （二）城市公园、风景名胜区、文物保护区；\
> （三）水库、河流堤坝附近和水源保护区；\
> （四）铁路、公路主干线两侧500米内；\
> （五）城市总体规划区内的建成区及村镇规划区范围内。\
> 前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的予以保留外，应当限期迁移或者深埋不留坟头。\

[第 7 条 · 部分禁建区域 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分禁建区域。耕地、林地、城市公园、风景名胜区或文物保护区不得建造坟墓。 -/
def graveRestrictedArea (farmland forest park scenic cultural : Bool) : Bool := farmland || forest || park || scenic || cultural

theorem graveRestrictedArea_rule (farmland forest park scenic cultural : Bool) :
    graveRestrictedArea farmland forest park scenic cultural = (farmland || forest || park || scenic || cultural) := rfl

example : graveRestrictedArea false true false false false = true := by decide
example : graveRestrictedArea false false false false false = false := by decide
```

</details>

> 第八条　禁止建立和恢复宗族墓地和宗族祠堂。禁止建立寿穴。禁止在公墓以外建造坟墓、树立墓碑。\

[第 8 条 · 公墓外禁止事项 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓外禁止事项。禁止在公墓外建墓或立碑。 -/
def outsideCemetery (outside grave monument : Bool) : Bool := outside && (grave || monument)

theorem outsideCemetery_rule (outside grave monument : Bool) :
    outsideCemetery outside grave monument = (outside && (grave || monument)) := rfl

example : outsideCemetery true false true = true := by decide
example : outsideCemetery false true true = false := by decide
```

</details>

> 第九条　殡葬设备必须符合国家规定的技术标准，禁止制造、销售不符合国家技术标准的殡葬设备。\
> 禁止沿街露天经营摆放花圈等殡葬用品。\

[第 9 条 · 设备质量限制 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设备质量限制。禁止制造或销售不符合国家技术标准的殡葬设备。 -/
def substandardEquipment (manufacture sale meetsStandard : Bool) : Bool := (manufacture || sale) && !meetsStandard

theorem substandardEquipment_rule (manufacture sale meetsStandard : Bool) :
    substandardEquipment manufacture sale meetsStandard = ((manufacture || sale) && !meetsStandard) := rfl

example : substandardEquipment false true false = true := by decide
example : substandardEquipment true true true = false := by decide
```

</details>

> 第十条　禁止制造销售封建迷信殡葬用品及棺材等土葬用品。\

[第 10 条 · 用品产销禁令 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用品产销禁令。禁止制造或销售条文列举的迷信殡葬用品及棺材等土葬用品。 -/
def prohibitedGoods (superstitious burial manufacture sale : Bool) : Bool := (superstitious || burial) && (manufacture || sale)

theorem prohibitedGoods_rule (superstitious burial manufacture sale : Bool) :
    prohibitedGoods superstitious burial manufacture sale = ((superstitious || burial) && (manufacture || sale)) := rfl

example : prohibitedGoods false true true false = true := by decide
example : prohibitedGoods true true false false = false := by decide
```

</details>

> 第十二条　殡葬活动不得妨碍社会公共秩序、危害公共安全、侵害他人合法权益，不得借机敛财、搞封建迷信活动。\
> 禁止在广场、学校、医院、住宅小区、城乡道路、林地搭设灵棚、停放遗体(医院太平间除外)和抛撒、焚烧祭祀品。\

[第 12 条 · 一般活动约束 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般活动约束。妨碍公共秩序、危害公共安全、侵害权益、借机敛财或搞封建迷信活动均属禁止。 -/
def funeralMisconduct (disorder endangersSafety infringes profiteering superstition : Bool) : Bool := disorder || endangersSafety || infringes || profiteering || superstition

theorem funeralMisconduct_rule (disorder endangersSafety infringes profiteering superstition : Bool) :
    funeralMisconduct disorder endangersSafety infringes profiteering superstition = (disorder || endangersSafety || infringes || profiteering || superstition) := rfl

example : funeralMisconduct false false true false false = true := by decide
example : funeralMisconduct false false false false false = false := by decide
```

</details>

> 第十三条　死者有亲属的，亲属是丧事承办人；死者有亲属又有工作单位的，单位应当协助丧事承办人办理丧事。死者没有亲属的，其生前工作单位或者临终居住地的村(居)民委员会是丧事承办人。\

[第 13 条 · 单位协助义务 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位协助义务。死者同时有亲属和工作单位时，单位应协助承办丧事。 -/
def employerAssistance (relatives employer : Bool) : Bool := relatives && employer

theorem employerAssistance_rule (relatives employer : Bool) :
    employerAssistance relatives employer = (relatives && employer) := rfl

example : employerAssistance true true = true := by decide
example : employerAssistance false true = false := by decide
```

</details>

> 第十四条　村(居)民委员会的殡葬服务组织应当帮助村(居)民文明节俭办丧事。\

[第 14 条 · 村居殡葬服务组织义务 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居殡葬服务组织义务。村居殡葬服务组织应帮助村居民文明节俭办丧事。 -/
def communityAssistance (communityFuneralGroup resident funeral : Bool) : Bool := communityFuneralGroup && resident && funeral

theorem communityAssistance_rule (communityFuneralGroup resident funeral : Bool) :
    communityAssistance communityFuneralGroup resident funeral = (communityFuneralGroup && resident && funeral) := rfl

example : communityAssistance true true true = true := by decide
example : communityAssistance false true true = false := by decide
```

</details>

> 第十五条　在本市死亡的，遗体应当就近就地火化。遗体火化时，正常死亡的，丧事承办人应当持国务院卫生行政部门规定的医疗机构或者死者所在村(居)民委员会出具的死亡证明；非正常死亡的，丧事承办人应当持公安机关或者司法机关出具的死亡证明。\
> 遗体火化后，殡仪馆应当向丧事承办人出具火化证明。\

[第 15 条 · 火化证明出具 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火化证明出具。火化后殡仪馆应向丧事承办人出具火化证明。 -/
def cremationCertificate (cremated funeralHome organizer : Bool) : Bool := cremated && funeralHome && organizer

theorem cremationCertificate_rule (cremated funeralHome organizer : Bool) :
    cremationCertificate cremated funeralHome organizer = (cremated && funeralHome && organizer) := rfl

example : cremationCertificate true true true = true := by decide
example : cremationCertificate false true true = false := by decide
```

</details>

> 第十六条　丧事承办人应当自知道死者死亡之日起三日内通知殡葬服务单位将遗体运至殡仪馆。\
> 无名遗体、无主遗体由公安机关通知殡仪馆接运。涉及刑事案件的遗体由公安机关或者司法机关通知死者亲属或者殡仪馆接运。
> 涉及医疗事故死亡及捐献的遗体按照国家有关规定办理。\

[第 16 条 · 通知期限 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通知期限。以知悉死亡后经过的日数检验三日内通知。 -/
def notificationTimely (elapsedDays : Nat) : Bool := elapsedDays ≤ 3

theorem notification_boundary : notificationTimely 3 = true ∧ notificationTimely 4 = false := by decide

example : notificationTimely 3 = true := by decide
example : notificationTimely 4 = false := by decide
```

</details>

> 第十七条　运送遗体应当采用封闭式专用设施，确保卫生，防止环境污染。\
> 遗体运送由殡仪馆或者乡(镇)、村殡葬服务组织承办。其他单位和个人不得从事以营利为目的的遗体运送业务。\

[第 17 条 · 营利性运送主体 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营利性运送主体。殡仪馆或乡镇、村殡葬服务组织以外的主体不得营利性运送。 -/
def forbiddenPaidTransport (paid funeralHome townshipGroup villageGroup : Bool) : Bool := paid && !(funeralHome || townshipGroup || villageGroup)

theorem forbiddenPaidTransport_rule (paid funeralHome townshipGroup villageGroup : Bool) :
    forbiddenPaidTransport paid funeralHome townshipGroup villageGroup = (paid && !(funeralHome || townshipGroup || villageGroup)) := rfl

example : forbiddenPaidTransport true false false false = true := by decide
example : forbiddenPaidTransport true false true false = false := by decide
```

</details>

> 第十八条　运至殡仪馆的遗体应当及时火化。对死因难以确定的遗体，经区(县)以上公安机关或者司法机关批准，可以暂缓火化，但存放时间一般不超过九十日。逾期不办理火化手续，又不续办暂缓火化手续的，经所在区(县)公安机关或者司法机关批准后予以火化。\

[第 18 条 · 暂缓火化审批 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂缓火化审批。死因难以确定时，暂缓火化须有区县以上公安机关或司法机关批准。 -/
def cremationDeferral (uncertainCause eligiblePoliceApproval eligibleJudicialApproval : Bool) : Bool := uncertainCause && (eligiblePoliceApproval || eligibleJudicialApproval)

theorem cremationDeferral_rule (uncertainCause eligiblePoliceApproval eligibleJudicialApproval : Bool) :
    cremationDeferral uncertainCause eligiblePoliceApproval eligibleJudicialApproval = (uncertainCause && (eligiblePoliceApproval || eligibleJudicialApproval)) := rfl

example : cremationDeferral true false true = true := by decide
example : cremationDeferral true false false = false := by decide
```

</details>

> 第十九条　少数民族公民死亡后，按照其丧葬习俗土葬的，应当在规定的地点埋葬。\

[第 19 条 · 规定地点安葬 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定地点安葬。少数民族公民按丧葬习俗土葬的，应在规定地点安葬。 -/
def customaryBurialLocation (minority customaryBurial designatedLocation : Bool) : Bool := minority && customaryBurial && designatedLocation

theorem customaryBurialLocation_rule (minority customaryBurial designatedLocation : Bool) :
    customaryBurialLocation minority customaryBurial designatedLocation = (minority && customaryBurial && designatedLocation) := rfl

example : customaryBurialLocation true true true = true := by decide
example : customaryBurialLocation true true false = false := by decide
```

</details>

> 第二十条　患传染病死亡的，应当将遗体消毒后火化。患鼠疫、霍乱和炭疽病死亡的，遗体必须立即消毒，就近火化。\
> 少数民族公民患传染病死亡实行土葬的，必须按照规定消毒、深埋。\

[第 20 条 · 因传染病死亡者的遗体处理制度及例外 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L462)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因传染病死亡者的遗体处理制度及例外。传染病死亡原则火化，少数民族公民依法适用土葬时仍须遵守专门规定 -/
def infectiousDeathFuneralRegime (deathFromInfectiousDisease lawfullyEligibleMinorityBurial : Bool) : Bool :=
  deathFromInfectiousDisease && !lawfullyEligibleMinorityBurial

theorem infectiousDeathFuneralRegimeBoundary :
    infectiousDeathFuneralRegime true false = true ∧ infectiousDeathFuneralRegime true true = false := by decide

example : infectiousDeathFuneralRegime true false = true := by decide
example : infectiousDeathFuneralRegime true true = false := by decide
```

</details>

> 第二十一条　无名遗体火化后，骨灰超过一百八十日无人认领的，由殡仪馆按照无主骨灰处理。\

[第 21 条 · 无名骨灰处理时限 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无名骨灰处理时限。超过一百八十日无人认领时由殡仪馆按无主骨灰处理。 -/
def unclaimedAshes (anonymous claimed : Bool) (days : Nat) : Bool :=
  anonymous && !claimed && decide (days > 180)

theorem unclaimed_boundary :
    unclaimedAshes true false 180 = false ∧ unclaimedAshes true false 181 = true := by decide

example : unclaimedAshes true false 181 = true := by decide
example : unclaimedAshes true false 180 = false := by decide
```

</details>

> 第二十二条　骨灰应当在殡仪馆或者经批准建设的经营性骨灰公墓、公益性墓地内安葬、存放。\
> 提倡采用播撒、植树葬、深埋不留坟头等方式处理骨灰。\

[第 22 条 · 安葬存放场所 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安葬存放场所。安葬存放场所在条文中包括殡仪馆或经批准的经营性骨灰公墓、公益性墓地。 -/
def approvedAshesSite (funeralHome approved commercial publicInterest : Bool) : Bool := funeralHome || (approved && (commercial || publicInterest))

theorem approvedAshesSite_rule (funeralHome approved commercial publicInterest : Bool) :
    approvedAshesSite funeralHome approved commercial publicInterest = (funeralHome || (approved && (commercial || publicInterest))) := rfl

example : approvedAshesSite false true false true = true := by decide
example : approvedAshesSite false false true false = false := by decide
```

</details>

> 第二十三条　购买经营性骨灰公墓墓穴(含骨灰存放格位，下同)的，应当持殡仪馆的火化证明。公益性墓地不得对村民以外的人员提供墓穴用地。\
> 禁止出售寿穴。禁止炒买炒卖墓穴。\

[第 23 条 · 购买凭证 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L275)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购买凭证。购买经营性骨灰公墓墓穴或格位需持殡仪馆火化证明。 -/
def commercialPlotEvidence (commercialPlot certificate : Bool) : Bool := commercialPlot && certificate

theorem commercialPlotEvidence_rule (commercialPlot certificate : Bool) :
    commercialPlotEvidence commercialPlot certificate = (commercialPlot && certificate) := rfl

example : commercialPlotEvidence true true = true := by decide
example : commercialPlotEvidence true false = false := by decide
```

</details>

> 第二十四条　严格限制墓穴占地面积和碑高。单穴占地不得超过零点八平方米，双穴占地不得超过一点二平方米，墓碑高不得超过零点八米。\

[第 24 条 · 尺寸限制 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L289)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尺寸限制。面积用平方分米，碑高用分米，按单穴八十、双穴一百二十、碑高八比较。 -/
def plotSizeAllowed (double : Bool) (area height : Nat) : Bool :=
  decide (area ≤ (if double then 120 else 80)) && decide (height ≤ 8)

theorem plot_boundary :
    plotSizeAllowed true 120 8 = true ∧ plotSizeAllowed true 120 9 = false := by decide

example : plotSizeAllowed true 120 8 = true := by decide
example : plotSizeAllowed false 81 8 = false := by decide
```

</details>

> 第二十五条　在经营性骨灰公墓内安葬骨灰的，应当同公墓主办单位签订骨灰安葬协议，并一次性缴纳有关费用。缴费期按年计算，最长不超过二十年。期满仍需保留的，公墓主办单位应当在期满一百八十日前通知当事人办理继续使用手续；期满不办理的，按照无主墓处理。\

[第 25 条 · 缴费期限 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L303)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缴费期限。骨灰安葬费用缴费期按年计算，最长二十年。 -/
def paymentTermAllowed (years : Nat) : Bool := years ≤ 20

theorem fee_term_boundary : paymentTermAllowed 20 = true ∧ paymentTermAllowed 21 = false := by decide

example : paymentTermAllowed 20 = true := by decide
example : paymentTermAllowed 21 = false := by decide
```

</details>

> 第二十六条　殡葬服务单位工作人员应当遵守操作规程和职业道德，文明服务，不得利用工作之便索取财物，不得出具虚假证明。\

[第 26 条 · 工作人员禁止事项 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L315)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员禁止事项。利用工作之便索财及出具虚假证明均属禁止。 -/
def funeralStaffMisconduct (solicits falseCertificate : Bool) : Bool := solicits || falseCertificate

theorem funeralStaffMisconduct_rule (solicits falseCertificate : Bool) :
    funeralStaffMisconduct solicits falseCertificate = (solicits || falseCertificate) := rfl

example : funeralStaffMisconduct true false = true := by decide
example : funeralStaffMisconduct false false = false := by decide
```

</details>

> 第二十七条　殡葬服务单位应当严格执行物价部门规定的收费标准，不得超范围、超标准收费。\

[第 27 条 · 收费约束 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L328)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费约束。收费须在物价部门规定的范围内且不超标准。 -/
def funeralFeeAllowed (withinScope withinStandard : Bool) : Bool := withinScope && withinStandard

theorem funeralFeeAllowed_rule (withinScope withinStandard : Bool) :
    funeralFeeAllowed withinScope withinStandard = (withinScope && withinStandard) := rfl

example : funeralFeeAllowed true true = true := by decide
example : funeralFeeAllowed true false = false := by decide
```

</details>

> 第二十九条　违反本条例，有下列情形之一的，由民政部门分别会同建设、土地管理、工商行政管理部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款：\
> (一)未经批准擅自兴建殡葬设施的；\
> (二)沿街露天经营摆放花圈等殡葬用品的；\
> (三)制造销售封建迷信殡葬用品及棺材等土葬用品的；\
> (四)墓穴面积和碑高超过规定标准的；\
> (五)出售寿穴或者炒买炒卖墓穴的。\
> 前款第(一)项除按照规定予以处罚外，还应当责令恢复土地原状。\

[第 29 条 · 恢复土地原状 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L341)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复土地原状。擅自兴建设施的，除处罚外还应责令恢复土地原状。 -/
def restoreLand (constructsFacility approved : Bool) : Bool := constructsFacility && !approved

theorem restoreLand_rule (constructsFacility approved : Bool) :
    restoreLand constructsFacility approved = (constructsFacility && !approved) := rfl

example : restoreLand true false = true := by decide
example : restoreLand true true = false := by decide
```

</details>

> 第三十条　违反本条例，在广场、学校、医院、住宅小区、城乡道路、林地搭设灵棚或者停放遗体(医院太平间除外)的，由民政部门会同有关部门责令改正，可以处五十元以上三百元以下罚款。\

[第 30 条 · 罚款区间 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L360)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款区间。可处罚款金额五十至三百元，均含本数。 -/
def structureFine (yuan : Nat) : Bool := decide (50 ≤ yuan ∧ yuan ≤ 300)

theorem structure_fine_boundary : structureFine 50 = true ∧ structureFine 301 = false := by decide

example : structureFine 300 = true := by decide
example : structureFine 49 = false := by decide
```

</details>

> 第三十一条　违反本条例，擅自从事以营利为目的的遗体运送业务的，由民政部门会同交通等部门责令改正，没收违法所得，可以并处二百元以上五百元以下罚款。\

[第 31 条 · 并处罚款区间 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L372)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 并处罚款区间。擅自营利运送遗体时，可并处二百至五百元的罚款，均含本数。 -/
def transportFine (yuan : Nat) : Bool := decide (200 ≤ yuan ∧ yuan ≤ 500)

theorem transport_fine_boundary : transportFine 200 = true ∧ transportFine 501 = false := by decide

example : transportFine 500 = true := by decide
example : transportFine 199 = false := by decide
```

</details>

> 第三十二条　违反本条例，有下列行为之一的，由民政部门责令限期改正；逾期不改正的，依法予以处理：\
> （一）建立宗族墓地和宗族祠堂的；\
> （二）在公墓以外建造坟墓、树立墓碑的；\
> （三）将应当火化的遗体土葬的；\
> （四）除夫妻健在一方、高龄老人、危重病人以外建立寿穴的。\

[第 32 条 · 限期改正后的处理 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L384)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正后的处理。对列举行为责令限期改正，逾期不改依法处理。 -/
def uncorrectedViolation (listed deadlinePassed corrected : Bool) : Bool := listed && deadlinePassed && !corrected

theorem uncorrectedViolation_rule (listed deadlinePassed corrected : Bool) :
    uncorrectedViolation listed deadlinePassed corrected = (listed && deadlinePassed && !corrected) := rfl

example : uncorrectedViolation true true false = true := by decide
example : uncorrectedViolation true true true = false := by decide
```

</details>

> 第三十三条　威胁、阻碍殡葬管理人员依法执行公务，扰乱殡葬服务单位工作秩序，故意毁坏殡葬设施或者侮辱、殴打殡葬工作人员，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。\

[第 33 条 · 治安处罚条件 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L401)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安处罚条件。列举行为构成违反治安管理行为的，由公安机关依法给予治安管理处罚。 -/
def publicOrderPenalty (listed qualifies : Bool) : Bool := listed && qualifies

theorem publicOrderPenalty_rule (listed qualifies : Bool) :
    publicOrderPenalty listed qualifies = (listed && qualifies) := rfl

example : publicOrderPenalty true true = true := by decide
example : publicOrderPenalty true false = false := by decide
```

</details>

> 第三十四条　殡葬服务工作人员利用工作之便索取财物、出具虚假证明，或者违反服务规范造成重大事故的，由民政部门责令改正；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。\

[第 34 条 · 损失赔偿 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L414)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损失赔偿。工作人员实施列举的行为并造成损失时，依法赔偿。 -/
def funeralCompensation (listed loss : Bool) : Bool := listed && loss

theorem funeralCompensation_rule (listed loss : Bool) :
    funeralCompensation listed loss = (listed && loss) := rfl

example : funeralCompensation true true = true := by decide
example : funeralCompensation true false = false := by decide
```

</details>

> 第三十五条　民政部门及其工作人员在殡葬管理中徇私舞弊、索贿受贿、玩忽职守的，由有关部门对责任人给予行政处分；构成犯罪的，依法追究刑事责任。\

[第 35 条 · 行政处分 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L427)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。民政部门及工作人员在殡葬管理中徇私舞弊、索贿受贿或玩忽职守的，对责任人给予处分。 -/
def funeralAdministrativeDiscipline (duringManagement favoritism bribery neglect : Bool) : Bool := duringManagement && (favoritism || bribery || neglect)

theorem funeralAdministrativeDiscipline_rule (duringManagement favoritism bribery neglect : Bool) :
    funeralAdministrativeDiscipline duringManagement favoritism bribery neglect = (duringManagement && (favoritism || bribery || neglect)) := rfl

example : funeralAdministrativeDiscipline true true false false = true := by decide
example : funeralAdministrativeDiscipline false true true true = false := by decide
```

</details>

> 第三十七条　本条例自2000年1月1日起施行

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](淄博市殡葬管理条例.lean#L440)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日顺序编码比较原文施行日起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def originalFuneralCommencement (date : Nat) : Bool := date ≥ 20000101

theorem originalFuneralCommencement_boundary : originalFuneralCommencement 20000101 = true ∧ originalFuneralCommencement 19991231 = false := by decide

example : originalFuneralCommencement 20000101 = true := by decide
example : originalFuneralCommencement 19991231 = false := by decide
```

</details>

### [淄博市水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff)

索引公布日 2024-07-30，施行日 2024-10-01。

> 第一条　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》《山东省水土保持条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 水土资源立法目的 · 查看 Lean 形式化](淄博市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土资源立法目的。预防治理水土流失、保护和合理利用水土资源均为立法目的。 -/
def soilConservationPurpose (prevention treatment protection prudentUse : Bool) : Bool := prevention && treatment && protection && prudentUse

theorem soilConservationPurpose_rule (prevention treatment protection prudentUse : Bool) :
    soilConservationPurpose prevention treatment protection prudentUse = (prevention && treatment && protection && prudentUse) := rfl

example : soilConservationPurpose true true true true = true := by decide
example : soilConservationPurpose true true false true = false := by decide
```

</details>

> 第二十一条　依法应当编制水土保持方案的生产建设项目，生产建设单位对生产建设活动中排弃的砂、石、土、矸石、尾矿、废渣等应当综合利用；不能综合利用，确需废弃的，应当堆放在水土保持方案确定的弃渣场或者专门存放地，并落实防治措施。
> 下列区域不得设置弃渣场或者专门存放地：
> （一）饮用水水源保护区、泥石流易发区和崩塌、滑坡危险区；
> （二）河道及水库、大型塘坝等水利工程项目管理范围；
> （三）危及重要基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域；
> （四）其他依法不能设置弃渣场或者专门存放地的区域。

[第 21 条 · 弃渣存放条件 · 查看 Lean 形式化](淄博市水土保持条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 弃渣存放条件。应编方案的项目，其不能综合利用且确需废弃的材料应堆放于方案确定场所并落实防治措施。 -/
def soilWasteStorage (planRequired cannotReuse necessary designated mitigation : Bool) : Bool := planRequired && cannotReuse && necessary && designated && mitigation

theorem soilWasteStorage_rule (planRequired cannotReuse necessary designated mitigation : Bool) :
    soilWasteStorage planRequired cannotReuse necessary designated mitigation = (planRequired && cannotReuse && necessary && designated && mitigation) := rfl

example : soilWasteStorage true true true true true = true := by decide
example : soilWasteStorage true true true false true = false := by decide
```

</details>

### [淄博市水资源保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f)

索引公布日 2018-09-25，施行日 2018-09-25。

> 第二十六条　禁止利用渗坑、渗井、水井、矿坑、溶洞、钻孔、裂缝向地下灌注、排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物。

[第 26 条 · 地下排放禁止范围 · 查看 Lean 形式化](淄博市水资源保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下排放禁止范围。禁止利用本条所列通道向地下灌注、排放、倾倒本条列明的危险污废物。 -/
def groundwaterDisposalBanned (listedPassage undergroundDischarge listedWaste : Bool) : Bool :=
  listedPassage && undergroundDischarge && listedWaste
theorem groundwaterDisposalProhibitionIff (listedPassage undergroundDischarge listedWaste : Bool) :
    groundwaterDisposalBanned listedPassage undergroundDischarge listedWaste = true ↔
    listedPassage = true ∧ undergroundDischarge = true ∧ listedWaste = true := by
  simp [groundwaterDisposalBanned, Bool.and_eq_true, and_assoc]
example : groundwaterDisposalBanned true true true = true := by decide
example : groundwaterDisposalBanned true false true = false := by decide
```

</details>

### [淄博市消防条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591)

索引公布日 2012-06-01。

> 第八条　各级人民政府及相关部门主要负责人是本行政区域、本部门消防安全第一责任人，对消防安全工作负领导责任；分管负责人对消防安全工作负直接领导责任。

[第 8 条 · 各级政府及相关部门领导责任 · 查看 Lean 形式化](淄博市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府及相关部门领导责任。主要负责人为消防安全第一责任人并负领导责任，分管负责人负直接领导责任 -/
inductive FireLeadershipRole where
  | principal | supervising | other

inductive FireLeadershipDuty where
  | firstAndLeadership | directLeadership | unspecified
  deriving DecidableEq

def fireLeadershipDuty (governmentOrRelevantDepartment : Bool)
    (role : FireLeadershipRole) : FireLeadershipDuty :=
  if governmentOrRelevantDepartment then
    match role with
    | .principal => .firstAndLeadership
    | .supervising => .directLeadership
    | .other => .unspecified
  else .unspecified

theorem supervisingOfficialBearsDirectLeadershipResponsibility :
    fireLeadershipDuty true .supervising = .directLeadership := by decide

example : fireLeadershipDuty true .principal = .firstAndLeadership := by decide
example : fireLeadershipDuty false .principal = .unspecified := by decide
```

</details>

> 第二十二条　禁止在公众聚集场所、居民住宅区、高层建筑、文物保护单位、营业性地下场所内违法存放易燃易爆危险物品。
> 禁止违反消防安全规定，在高层建筑、地下工程、人员密集场所、易燃易爆场所、储存可燃物资仓库等场所的安全距离内或其他容易引起火灾的场所焚烧物品、动用明火。

[第 22 条 · 条示场所违法存放危险品禁令 · 查看 Lean 形式化](淄博市消防条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条示场所违法存放危险品禁令。禁止在公众聚集场所、住宅区、高层建筑、文保单位及营业性地下场所违法存放条示物品 -/
def hazardousStorageProhibition (listedPublicOrResidentialLocation flammableOrExplosiveDangerousGoods unlawfulStorage : Bool) : Bool :=
  listedPublicOrResidentialLocation && flammableOrExplosiveDangerousGoods && unlawfulStorage

theorem hazardousStorageProhibitionBoundary :
    hazardousStorageProhibition true true true = true ∧ hazardousStorageProhibition true true false = false := by decide

example : hazardousStorageProhibition true true true = true := by decide
example : hazardousStorageProhibition true true false = false := by decide
```

</details>

> 第二十七条　建设工程施工现场的消防安全管理由施工单位负责，建设单位协助。

[第 27 条 · 施工现场管理分工 · 查看 Lean 形式化](淄博市消防条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场管理分工。施工单位负责建设工程施工现场消防安全管理，建设单位协助 -/
inductive ConstructionParty where
  | contractor | projectOwner

inductive SiteFireDuty where
  | manage | assist | unspecified
  deriving DecidableEq

def siteFireDuty (constructionSite : Bool) (party : ConstructionParty) : SiteFireDuty :=
  if constructionSite then
    match party with
    | .contractor => .manage
    | .projectOwner => .assist
  else .unspecified

theorem contractorManagesConstructionSiteFireSafety :
    siteFireDuty true .contractor = .manage := by decide

example : siteFireDuty true .projectOwner = .assist := by decide
example : siteFireDuty false .contractor = .unspecified := by decide
```

</details>

### [淄博市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837)

索引公布日 2025-11-24，施行日 2025-11-24。

> 第八十七条　村民委员会的物业管理职责参照本条例规定的居民委员会职责执行。

[第 87 条 · 参照执行的主体 · 查看 Lean 形式化](淄博市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行的主体。村民委员会办理物业管理职责，参照居民委员会的条例职责。 -/
def appliesResidentsCommitteeDutiesByReference (villageCommittee propertyManagementDuty : Bool) : Bool :=
  villageCommittee && propertyManagementDuty
theorem villagePropertyManagementReference (villageCommittee propertyManagementDuty : Bool) :
    appliesResidentsCommitteeDutiesByReference villageCommittee propertyManagementDuty = true ↔
    villageCommittee = true ∧ propertyManagementDuty = true := by
  simp [appliesResidentsCommitteeDutiesByReference, Bool.and_eq_true]
example : appliesResidentsCommitteeDutiesByReference true true = true := by decide
example : appliesResidentsCommitteeDutiesByReference true false = false := by decide
```

</details>

### [淄博市生活饮用水卫生监督管理办法](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a)

索引公布日 2020-01-16，施行日 2020-04-01。

> 第一条　为了加强生活饮用水卫生监督管理，保证生活饮用水卫生安全，保障城乡居民身体健康，根据《中华人民共和国传染病防治法》等法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淄博市生活饮用水卫生监督管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。监督管理兼顾饮用水卫生安全和城乡居民身体健康。 -/
def waterOversightPurpose (oversight waterSafety residentHealth : Bool) : Bool :=
  oversight && waterSafety && residentHealth

theorem waterOversightPurposeCondition (oversight waterSafety residentHealth : Bool) (h : waterOversightPurpose oversight waterSafety residentHealth = true) : waterSafety = true := by
  cases oversight <;> cases waterSafety <;> cases residentHealth <;> simp_all [waterOversightPurpose]

example : waterOversightPurpose true true true = true := by decide
example : waterOversightPurpose true false true = false := by decide
```

</details>

> 第十八条　直接从事生活饮用水供、管水人员和直接从事水质处理器（材料）生产的人员，取得健康合格证明后方可上岗工作，且每年至少进行一次健康检查。
> 患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎、活动性肺结核、化脓性或者渗出性皮肤病以及其他影响生活饮用水卫生安全疾病的人员和病原携带者，不得直接从事生活饮用水供、管水或者水质处理器（材料）生产的工作。

[第 18 条 · 直接从业人员上岗与年度检查 · 查看 Lean 形式化](淄博市生活饮用水卫生监督管理办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接从业人员上岗与年度检查。直接从业须先取得健康合格证明，每年至少检查一次。 -/
def directWorkCredentials (hasCertificate annualCheck : Bool) : Bool :=
  hasCertificate && annualCheck

theorem directWorkCredentialsCondition (certificate check : Bool) (h : directWorkCredentials certificate check = true) : certificate = true := by
  cases certificate <;> cases check <;> simp_all [directWorkCredentials]

example : directWorkCredentials true true = true := by decide
example : directWorkCredentials false true = false := by decide
```

</details>

> 第二十三条　被责令停止供水的集中式供水单位、二次供水单位、现制现售饮用水经营者，恢复供水前应当及时查明原因，消除卫生安全隐患，水质检测合格后方可供水。

[第 23 条 · 责令停止供水后的恢复条件 · 查看 Lean 形式化](淄博市生活饮用水卫生监督管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止供水后的恢复条件。恢复供水前查明原因，消除隐患并通过水质检测。 -/
def waterRestart (causeFound hazardRemoved testPassed : Bool) : Bool :=
  causeFound && hazardRemoved && testPassed

theorem waterRestartCondition (cause hazard : Bool) : waterRestart cause hazard false = false := by
  cases cause <;> cases hazard <;> decide

example : waterRestart true true true = true := by decide
example : waterRestart true true false = false := by decide
```

</details>

> 第二十五条　新建、改建、扩建集中式供水建设项目、二次供水设施工程项目，应当符合卫生要求，水质净化处理设施、消毒设施和其他卫生设施应当与主体工程同时设计、同时施工、同时交付使用。

[第 25 条 · 供水建设项目卫生设施配套 · 查看 Lean 形式化](淄博市生活饮用水卫生监督管理办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水建设项目卫生设施配套。卫生设施须与主体工程同时设计、施工和交付使用。 -/
def sanitaryFacilitiesConcurrent (sameDesign sameConstruction sameDelivery : Bool) : Bool :=
  sameDesign && sameConstruction && sameDelivery

theorem sanitaryFacilitiesConcurrentCondition (design construction : Bool) : sanitaryFacilitiesConcurrent design construction false = false := by
  cases design <;> cases construction <;> decide

example : sanitaryFacilitiesConcurrent true true true = true := by decide
example : sanitaryFacilitiesConcurrent true true false = false := by decide
```

</details>

### [淄博市生猪屠宰管理办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c)

索引公布日 2018-09-25，施行日 2018-09-25。

> 第八条　定点屠宰厂（场）应当建立健全生猪屠宰加工、检疫检验、定期消毒、财务、统计制度。

[第 8 条 · 定点屠宰厂制度管理 · 查看 Lean 形式化](淄博市生猪屠宰管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定点屠宰厂制度管理。定点屠宰厂应健全屠宰加工、检疫检验、定期消毒、财务和统计制度 -/
def slaughterSystemsBreach (designated processing inspection sanitation accounts statistics : Bool) : Bool :=
  designated && !(processing && inspection && sanitation && accounts && statistics)

theorem missingStatisticsSystemViolatesDesignatedFacilityDuty :
    slaughterSystemsBreach true true true true true false = true := by decide

example : slaughterSystemsBreach true true false true true true = true := by decide
example : slaughterSystemsBreach true true true true true true = false := by decide
```

</details>

> 第十一条　定点屠宰厂（场）屠宰的生猪，必须具有生猪产地动物卫生监督机构出具的检疫证明。
> 定点屠宰厂（场）的屠宰检疫，由动物卫生监督机构负责，其中国家确定实行自行检疫的肉联厂、屠宰厂的检疫，由厂方自行负责，并接受动物卫生监督机构的监督。经检疫合格的的生猪产品，必须出具动物卫生监督机构统一的检疫证明，并加盖验讫标志。

[第 11 条 · 检疫证明和职责 · 查看 Lean 形式化](淄博市生猪屠宰管理办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫证明和职责。定点屠宰的生猪须有产地动物卫生监督机构的检疫证明；自行检疫须经国家确定并接受监督；检疫合格产品须有统一证明和验讫标志 -/
inductive SlaughterInspectionParty where
  | animalHealthAgency | plantUnderAgencyOversight
  deriving DecidableEq

def slaughterInspectionParty (nationallyDesignatedSelfInspection : Bool) : SlaughterInspectionParty :=
  if nationallyDesignatedSelfInspection then .plantUnderAgencyOversight else .animalHealthAgency

def slaughterCertificateBreach (designated originCertificate passed uniformCertificate inspectionMark : Bool) : Bool :=
  designated && (!originCertificate || (passed && !(uniformCertificate && inspectionMark)))

theorem designatedSelfInspectionRemainsUnderOversight :
    slaughterInspectionParty true = .plantUnderAgencyOversight := by decide

example : slaughterInspectionParty false = .animalHealthAgency := by decide
example : slaughterCertificateBreach true true true true false = true := by decide
example : slaughterCertificateBreach true true true true true = false := by decide
```

</details>

> 第十四条　国家确定实行自行检疫、检验的单位应当根据检疫、检验任务，配备相应的检疫、检验人员和必要的检疫、检验设施。

[第 14 条 · 自行检疫检验的人员设施 · 查看 Lean 形式化](淄博市生猪屠宰管理办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自行检疫检验的人员设施。国家确定自行检疫检验的单位须配备任务对应人员和必要设施 -/
def selfInspectionStaffingBreach (nationallyDesignated assignedStaff necessaryFacilities : Bool) : Bool :=
  nationallyDesignated && !(assignedStaff && necessaryFacilities)

theorem missingFacilitiesViolatesSelfInspectionDuty :
    selfInspectionStaffingBreach true true false = true := by decide

example : selfInspectionStaffingBreach true false true = true := by decide
example : selfInspectionStaffingBreach true true true = false := by decide
```

</details>

> 第二十三条　市场销售的生猪产品未按规定进行检疫或者检疫不合格的，或者未经肉品品质检验或者经检验不合格的，由食品药品监督管理部门依法给予处罚。

[第 23 条 · 生猪产品销售处罚条件 · 查看 Lean 形式化](淄博市生猪屠宰管理办法.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生猪产品销售处罚条件。市场销售的生猪产品检疫不符合规定或不合格，或未经肉品品质检验或检验不合格，由食品药品监督管理部门依法处罚 -/
def porkMarketPenaltyApplies (marketSale properQuarantine quarantinePassed qualityInspected qualityPassed : Bool) : Bool :=
  marketSale && !(properQuarantine && quarantinePassed && qualityInspected && qualityPassed)

theorem saleWithoutQualityInspectionTriggersPenalty :
    porkMarketPenaltyApplies true true true false false = true := by decide

example : porkMarketPenaltyApplies true false true true true = true := by decide
example : porkMarketPenaltyApplies true true true true true = false := by decide
```

</details>

### [淄博市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd)

索引公布日 2021-12-10，施行日 2021-12-10。

> 第二十五条　电梯所有权人应当承担电梯运行、维护保养、检验检测、修理、改造、更新等所需的费用，另有约定的除外。

[第 25 条 · 电梯相关费用承担 · 查看 Lean 形式化](淄博市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯相关费用承担。所有权人默认承担电梯运行、维护保养、检验检测、修理、改造和更新费用，另有约定的除外。 -/
inductive ElevatorCost where
  | operation | maintenance | inspection | repair | retrofit | renewal | other

def ownerPaysByDefault (cost : ElevatorCost) (differentAgreement : Bool) : Bool :=
  match cost with
  | .operation | .maintenance | .inspection | .repair | .retrofit | .renewal =>
      !differentAgreement
  | .other => false

theorem listedCostsDefaultToOwner (cost : ElevatorCost) (listed : cost ≠ .other) :
    ownerPaysByDefault cost false = true := by
  cases cost <;> simp_all [ownerPaysByDefault]

example : ownerPaysByDefault .renewal false = true := rfl
example : ownerPaysByDefault .inspection true = false := rfl
```

</details>

### [淄博市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766)

索引公布日 2021-01-29，施行日 2021-05-01。

> 第三条　市、区县人民政府应当加强禁止燃放烟花爆竹工作的组织领导，建立工作协调机制，统筹协调禁止燃放烟花爆竹的重大事项。
> 镇人民政府和街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治理，加强组织协调和指导监督。
> 居民委员会、村民委员会应当配合有关部门做好禁止燃放烟花爆竹的相关工作。

[第 3 条 · 区县和市政府的工作职责 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县和市政府的工作职责。市、区县政府应加强组织领导、建立协调机制并统筹重大事项。 -/
def meetsFireworksCoordinationDuties (leadership coordinationMechanism majorIssueCoordination : Bool) : Bool := leadership && coordinationMechanism && majorIssueCoordination
theorem meetsFireworksCoordinationDutiesConditions (leadership coordinationMechanism majorIssueCoordination : Bool) :
    meetsFireworksCoordinationDuties leadership coordinationMechanism majorIssueCoordination = (leadership && coordinationMechanism && majorIssueCoordination) := rfl
example : meetsFireworksCoordinationDuties true true true = true := by decide
example : meetsFireworksCoordinationDuties true false true = false := by decide
```

</details>

> 第六条　有关部门在办理市场主体登记、婚姻登记、户籍登记、不动产登记等业务时，应当通过设立宣传牌或者发放宣传材料等形式，宣传禁止燃放烟花爆竹的规定。

[第 6 条 · 有关部门登记宣传义务 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门登记宣传义务。有关部门办理市场主体、婚姻、户籍、不动产登记等业务时，应宣传禁放规定。 -/
def registrationPublicityRequired (relevantAgency registrationBusiness : Bool) : Bool := relevantAgency && registrationBusiness
theorem registrationPublicityRequiredConditions (relevantAgency registrationBusiness : Bool) :
    registrationPublicityRequired relevantAgency registrationBusiness = (relevantAgency && registrationBusiness) := rfl
example : registrationPublicityRequired true true = true := by decide
example : registrationPublicityRequired false true = false := by decide
```

</details>

> 第七条　鼓励志愿者组织和志愿者开展禁止燃放烟花爆竹志愿服务活动。

[第 7 条 · 志愿服务鼓励 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务鼓励。鼓励志愿者组织和志愿者开展禁放志愿服务活动。 -/
def encouragedNoFireworksVolunteerWork (volunteerOrganizationOrPerson noFireworksVolunteerService : Bool) : Bool := volunteerOrganizationOrPerson && noFireworksVolunteerService
theorem encouragedNoFireworksVolunteerWorkConditions (volunteerOrganizationOrPerson noFireworksVolunteerService : Bool) :
    encouragedNoFireworksVolunteerWork volunteerOrganizationOrPerson noFireworksVolunteerService = (volunteerOrganizationOrPerson && noFireworksVolunteerService) := rfl
example : encouragedNoFireworksVolunteerWork true true = true := by decide
example : encouragedNoFireworksVolunteerWork true false = false := by decide
```

</details>

> 第八条　区县城市建成区禁止燃放烟花爆竹，城市建成区范围由区县人民政府划定。区县人民政府可以根据实际需要划定其他禁止燃放烟花爆竹的区域。禁止燃放烟花爆竹的区域，区县人民政府应当向社会公布。
> 在禁止燃放烟花爆竹的区域外，区县人民政府可以根据实际情况确定限制燃放烟花爆竹的时间、地点和种类，并向社会公布。

[第 8 条 · 区县禁放区域公布 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县禁放区域公布。区县政府应公布其划定的城市建成区禁放区域和其他禁放区域。 -/
def mustPublishFireworksBanArea (designatedBuiltUpArea otherDesignatedBanArea : Bool) : Bool := designatedBuiltUpArea || otherDesignatedBanArea
theorem mustPublishFireworksBanAreaConditions (designatedBuiltUpArea otherDesignatedBanArea : Bool) :
    mustPublishFireworksBanArea designatedBuiltUpArea otherDesignatedBanArea = (designatedBuiltUpArea || otherDesignatedBanArea) := rfl
example : mustPublishFireworksBanArea false true = true := by decide
example : mustPublishFireworksBanArea false false = false := by decide
```

</details>

> 第九条　禁止燃放烟花爆竹区域以外的下列场所一并禁止燃放烟花爆竹：
> （一）重要物资仓库、重要军事设施周围；
> （二）加油（气）站，液化气储存库、供应站（点），油库，输油输气管线，以及其他生产、经营、储存易燃易爆物品场所的安全保护区；
> （三）高压电线、变电所、变压器等输变电设施的安全保护区；
> （四）车站、码头、机场等交通枢纽，高速公路、隧道、立交桥以及铁路线路安全保护区；
> （五）机关、学校以及医疗、养老、托幼机构等场所；
> （六）公园、商场、超市、专业市场、集贸市场、影剧院、停车场、体育场馆等公共场所；
> （七）多（高）层建筑物楼顶、走廊、楼道、阳台、窗口、地下空间以及施工现场；
> （八）林地、绿地、苗圃等禁止烟火的区域；
> （九）殡仪馆、公墓等殡葬场所；
> （十）文物保护单位、宗教活动场所；
> （十一）大中型水库的管理范围；
> （十二）区县人民政府规定的禁止燃放烟花爆竹的其他场所。

[第 9 条 · 区县确定的其他禁放场所 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县确定的其他禁放场所。即使位于禁放区域外，区县政府规定的其他禁放场所也禁止燃放。 -/
def outsideAreaVenueBan (outsideDesignatedBanArea countyDesignatedVenue : Bool) : Bool := outsideDesignatedBanArea && countyDesignatedVenue
theorem outsideAreaVenueBanConditions (outsideDesignatedBanArea countyDesignatedVenue : Bool) :
    outsideAreaVenueBan outsideDesignatedBanArea countyDesignatedVenue = (outsideDesignatedBanArea && countyDesignatedVenue) := rfl
example : outsideAreaVenueBan true true = true := by decide
example : outsideAreaVenueBan true false = false := by decide
```

</details>

> 第十条　本市行政区域内，下列时间全域禁止燃放烟花爆竹、举办焰火晚会以及其他焰火燃放活动：
> （一）市人民政府发布的重污染天气应急响应期间；
> （二）中考、高考期间；
> （三）国家公祭日、哀悼日、烈士纪念日等；
> （四）法律、法规规定的其他时间。

[第 10 条 · 全域禁放时间 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全域禁放时间。重污染天气应急响应、中考高考、法定纪念时间及其他法定时间触发全域禁放。 -/
def citywideFireworksBanTime (pollutionResponse publicEntranceExam memorialTime otherStatutoryTime : Bool) : Bool := pollutionResponse || publicEntranceExam || memorialTime || otherStatutoryTime
theorem citywideFireworksBanTimeConditions (pollutionResponse publicEntranceExam memorialTime otherStatutoryTime : Bool) :
    citywideFireworksBanTime pollutionResponse publicEntranceExam memorialTime otherStatutoryTime = (pollutionResponse || publicEntranceExam || memorialTime || otherStatutoryTime) := rfl
example : citywideFireworksBanTime false true false false = true := by decide
example : citywideFireworksBanTime false false false false = false := by decide
```

</details>

> 第十二条　本市行政区域内，禁止生产、制作烟花爆竹。

[第 12 条 · 生产制作禁令 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产制作禁令。本市行政区域内禁止生产、制作烟花爆竹。 -/
def fireworksProductionProhibited (insideMunicipality producesFireworks : Bool) : Bool := insideMunicipality && producesFireworks
theorem fireworksProductionProhibitedConditions (insideMunicipality producesFireworks : Bool) :
    fireworksProductionProhibited insideMunicipality producesFireworks = (insideMunicipality && producesFireworks) := rfl
example : fireworksProductionProhibited true true = true := by decide
example : fireworksProductionProhibited true false = false := by decide
```

</details>

> 第十三条　在禁止燃放烟花爆竹的区域和场所内，任何单位和个人不得销售烟花爆竹。

[第 13 条 · 禁放区域和场所销售禁令 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域和场所销售禁令。在禁放区域或禁放场所销售烟花爆竹属于本条禁止行为。 -/
def fireworksSaleProhibited (sellsFireworks insideBanArea insideBanVenue : Bool) : Bool := sellsFireworks && (insideBanArea || insideBanVenue)
theorem fireworksSaleProhibitedConditions (sellsFireworks insideBanArea insideBanVenue : Bool) :
    fireworksSaleProhibited sellsFireworks insideBanArea insideBanVenue = (sellsFireworks && (insideBanArea || insideBanVenue)) := rfl
example : fireworksSaleProhibited true false true = true := by decide
example : fireworksSaleProhibited true false false = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的区域内，从事庆典、婚庆、殡仪服务的经营者和承接婚庆事宜的酒店、宾馆应当告知服务对象禁止燃放烟花爆竹的相关规定，不得为其提供燃放烟花爆竹相关服务；对服务对象燃放烟花爆竹的行为，应当予以劝阻，对不听劝阻的应当及时向公安机关报告，公安机关应当依法查处。

[第 14 条 · 服务经营者的告知义务 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务经营者的告知义务。在禁放区域内，从事庆典、婚庆、殡仪服务或承接婚庆的酒店宾馆应向服务对象告知禁放规定。 -/
def mustNotifyCustomersOfFireworksBan (insideBanArea coveredServiceProvider : Bool) : Bool := insideBanArea && coveredServiceProvider
theorem mustNotifyCustomersOfFireworksBanConditions (insideBanArea coveredServiceProvider : Bool) :
    mustNotifyCustomersOfFireworksBan insideBanArea coveredServiceProvider = (insideBanArea && coveredServiceProvider) := rfl
example : mustNotifyCustomersOfFireworksBan true true = true := by decide
example : mustNotifyCustomersOfFireworksBan false true = false := by decide
```

</details>

> 第十六条　在禁止燃放烟花爆竹的区域内，居民委员会、村民委员会、物业服务人发现违法销售、燃放烟花爆竹的，应当及时采取合理措施制止，向公安机关、应急管理部门或者市场监管部门报告，并协助处理。

[第 16 条 · 有关基层主体报告义务 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关基层主体报告义务。在禁放区域内，居委会、村委会或物业服务人发现违法销售或燃放，应及时向有关主管机关报告。 -/
def mustReportFireworksViolation (insideBanArea coveredLocalActor illegalSaleOrDischargeFound : Bool) : Bool := insideBanArea && coveredLocalActor && illegalSaleOrDischargeFound
theorem mustReportFireworksViolationConditions (insideBanArea coveredLocalActor illegalSaleOrDischargeFound : Bool) :
    mustReportFireworksViolation insideBanArea coveredLocalActor illegalSaleOrDischargeFound = (insideBanArea && coveredLocalActor && illegalSaleOrDischargeFound) := rfl
example : mustReportFireworksViolation true true true = true := by decide
example : mustReportFireworksViolation true true false = false := by decide
```

</details>

> 第十八条　鼓励烟花爆竹持有人将尚未燃放的烟花爆竹就近上交公安派出所。
> 对收交和依法没收的烟花爆竹，公安机关应当依法组织销毁、处置。

[第 18 条 · 鼓励交存未燃放烟花爆竹 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励交存未燃放烟花爆竹。鼓励持有人就近向公安派出所上交尚未燃放的烟花爆竹。 -/
def encouragedToSurrenderFireworks (fireworksHolder unusedFireworks : Bool) : Bool := fireworksHolder && unusedFireworks
theorem encouragedToSurrenderFireworksConditions (fireworksHolder unusedFireworks : Bool) :
    encouragedToSurrenderFireworks fireworksHolder unusedFireworks = (fireworksHolder && unusedFireworks) := rfl
example : encouragedToSurrenderFireworks true true = true := by decide
example : encouragedToSurrenderFireworks true false = false := by decide
```

</details>

> 第二十三条　违反本规定第十三条规定，在禁止燃放烟花爆竹的区域和场所内销售烟花爆竹的，由应急管理部门依据《烟花爆竹安全管理条例》等法律、法规予以处理。

[第 23 条 · 违法销售处理机关 · 查看 Lean 形式化](淄博市禁止燃放烟花爆竹规定.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法销售处理机关。禁放区域或场所内销售烟花爆竹的，由应急管理部门依法处理。 -/
def emergencyManagementHandlesSale (sellsFireworks inBanArea inBanVenue : Bool) : Bool := sellsFireworks && (inBanArea || inBanVenue)
theorem emergencyManagementHandlesSaleConditions (sellsFireworks inBanArea inBanVenue : Bool) :
    emergencyManagementHandlesSale sellsFireworks inBanArea inBanVenue = (sellsFireworks && (inBanArea || inBanVenue)) := rfl
example : emergencyManagementHandlesSale true true false = true := by decide
example : emergencyManagementHandlesSale false true true = false := by decide
```

</details>

### [淄博市节约能源条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e)

索引公布日 2020-09-28，施行日 2020-09-28。

> 第二条　本条例所称能源，是指煤炭、石油、天然气、生物质能和电力、热力以及其他直接或者通过加工、转换而取得有用能的各种资源。\
> 本条例所称节约能源（以下简称节能），是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，有效、合理地利用能源。\

[第 2 条 · 节能措施条件 · 查看 Lean 形式化](淄博市节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节能措施条件。节能措施在技术上可行、经济上合理，并为环境和社会可承受。 -/
def energySavingMeasure (technical economic environmental social : Bool) : Bool :=
  technical && economic && environmental && social

theorem energySavingMeasureCondition (technical economic social : Bool) : energySavingMeasure technical economic false social = false := by
  cases technical <;> cases economic <;> cases social <;> decide

example : energySavingMeasure true true true true = true := by decide
example : energySavingMeasure true true false true = false := by decide
```

</details>

### [淄博市萌山水库保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d)

索引公布日 2026-07-28，施行日 2026-08-15。

> 第二条　本条例适用于萌山水库（以下简称水库）库区、工程设施、水体和集水区域的保护和管理。

[第 2 条 · 萌山水库保护管理对象 · 查看 Lean 形式化](淄博市萌山水库保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 萌山水库保护管理对象。条例适用于库区、工程设施、水体及集水区域。 -/
inductive MengshanObject where
  | reservoirArea | facilities | waterBody | catchment | other

def mengshanProtection (object : MengshanObject) : Bool :=
  match object with
  | .reservoirArea | .facilities | .waterBody | .catchment => true
  | .other => false

theorem mengshanCatchmentCovered : mengshanProtection .catchment = true := by decide

example : mengshanProtection .facilities = true := by decide
example : mengshanProtection .other = false := by decide
```

</details>

### [淄博市院前医疗急救管理条例](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730)

索引公布日 2021-05-31，施行日 2021-05-31。

> 第四条　 **院前医疗急救应当遵循统一受理、统一指挥调度和快速救治的原则。

[第 4 条 · 统一受理和调度原则 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一受理和调度原则。院前医疗急救遵循统一受理和统一指挥调度的行政组织原则。 -/
def followsUnifiedEmergencyCoordination (unifiedIntake unifiedDispatch : Bool) : Bool := unifiedIntake && unifiedDispatch
theorem followsUnifiedEmergencyCoordinationConditions (unifiedIntake unifiedDispatch : Bool) :
    followsUnifiedEmergencyCoordination unifiedIntake unifiedDispatch = (unifiedIntake && unifiedDispatch) := rfl
example : followsUnifiedEmergencyCoordination true true = true := by decide
example : followsUnifiedEmergencyCoordination false true = false := by decide
```

</details>

> 第九条　本市院前医疗急救网络，由市医疗急救指挥机构和"120"急救医院组成。

[第 9 条 · 急救网络的组织构成 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救网络的组织构成。本市院前医疗急救网络由市医疗急救指挥机构和120急救医院组成。 -/
def hasEmergencyNetworkComponents (municipalCommandBody emergencyHospitals : Bool) : Bool := municipalCommandBody && emergencyHospitals
theorem hasEmergencyNetworkComponentsConditions (municipalCommandBody emergencyHospitals : Bool) :
    hasEmergencyNetworkComponents municipalCommandBody emergencyHospitals = (municipalCommandBody && emergencyHospitals) := rfl
example : hasEmergencyNetworkComponents true true = true := by decide
example : hasEmergencyNetworkComponents true false = false := by decide
```

</details>

> 第十三条　在医疗急救资源短缺区域，市卫生健康主管部门应当根据实际需要，指定镇卫生院或者中心卫生院为"120"急救医院，承担院前医疗急救任务，并向社会公布。
> 市、区县人民政府应当采取措施，加强对指定的"120"急救医院院前医疗急救能力建设，使其具备承担院前医疗急救任务的能力和条件。

[第 13 条 · 急救医院指定和公布 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救医院指定和公布。在急救资源短缺区域，市卫生健康主管部门应根据实际需要指定镇卫生院或中心卫生院并公布。 -/
def mustDesignateAndPublishEmergencyHospital (resourceShortageArea designationNeeded : Bool) : Bool := resourceShortageArea && designationNeeded
theorem mustDesignateAndPublishEmergencyHospitalConditions (resourceShortageArea designationNeeded : Bool) :
    mustDesignateAndPublishEmergencyHospital resourceShortageArea designationNeeded = (resourceShortageArea && designationNeeded) := rfl
example : mustDesignateAndPublishEmergencyHospital true true = true := by decide
example : mustDesignateAndPublishEmergencyHospital true false = false := by decide
```

</details>

> 第十八条　 "120"急救车辆应当按照规定喷涂统一的急救标志，安装、使用统一的警示灯具、警报器，安装卫星定位、无线通讯、车载音视频监控和急救信息传输等系统。
> "120"急救车辆标志的图案和位置以及"120"急救医院的急救标志，由市卫生健康主管部门统一规定。

[第 18 条 · 主管部门统一规定急救标志 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门统一规定急救标志。市卫生健康主管部门统一规定120车辆标志图案和位置以及120急救医院的急救标志。 -/
def cityHealthAuthoritySetsMark (municipalHealthAuthority coveredEmergencyMark : Bool) : Bool := municipalHealthAuthority && coveredEmergencyMark
theorem cityHealthAuthoritySetsMarkConditions (municipalHealthAuthority coveredEmergencyMark : Bool) :
    cityHealthAuthoritySetsMark municipalHealthAuthority coveredEmergencyMark = (municipalHealthAuthority && coveredEmergencyMark) := rfl
example : cityHealthAuthoritySetsMark true true = true := by decide
example : cityHealthAuthoritySetsMark true false = false := by decide
```

</details>

> 第十九条　"120"急救医院应当定期对急救车辆及其医疗急救器械、设备进行维护、保养、清洁和消毒，保持车况良好。"120"急救车辆使用年限超过八年或者行驶里程超过四十万公里的，应当及时更新。
> "120"急救医院应当设立"120"急救车辆专用通道和停车位，除"120"急救车辆以外禁止停车。

[第 19 条 · 车辆及时更新阈值 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆及时更新阈值。120急救车辆使用年限超过八年或者行驶里程超过四十万公里的，应当及时更新。 -/
def ambulanceReplacementRequired (years kilometers : Nat) : Bool :=
  decide (8 < years ∨ 400000 < kilometers)
theorem ambulanceReplacementThreshold (years kilometers : Nat) :
    ambulanceReplacementRequired years kilometers = true ↔
      8 < years ∨ 400000 < kilometers := by simp [ambulanceReplacementRequired]
example : ambulanceReplacementRequired 9 400000 = true := by decide
example : ambulanceReplacementRequired 8 400001 = true := by decide
example : ambulanceReplacementRequired 8 400000 = false := by decide
```

</details>

> 第二十条　本市探索建立陆、空立体化院前医疗急救网络。
> 鼓励有条件的"120"急救医院，探索实施陆、空一体化救援。

[第 20 条 · 有条件医院的救援网络探索 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有条件医院的救援网络探索。鼓励有条件的120急救医院探索陆空一体化救援。 -/
def encouragedLandAirCoordination (isEmergencyHospital hasCapacity : Bool) : Bool := isEmergencyHospital && hasCapacity
theorem encouragedLandAirCoordinationConditions (isEmergencyHospital hasCapacity : Bool) :
    encouragedLandAirCoordination isEmergencyHospital hasCapacity = (isEmergencyHospital && hasCapacity) := rfl
example : encouragedLandAirCoordination true true = true := by decide
example : encouragedLandAirCoordination true false = false := by decide
```

</details>

> 第二十一条　 本市行政区域内院前医疗急救专用呼叫号码为"120"。
> 市医疗急救指挥机构应当根据日常呼救业务量，设置足够数量的"120"呼救线路、应急通信终端、受理席位和指挥调度人员，保障及时接听公众的呼救电话。

[第 21 条 · 院前医疗急救专用号码 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前医疗急救专用号码。本市行政区域内的院前医疗急救专用呼叫号码为120。 -/
def isDesignatedEmergencyNumber (insideCity : Bool) (number : Nat) : Bool :=
  insideCity && (number == 120)
theorem designatedEmergencyNumber (number : Nat) :
    isDesignatedEmergencyNumber true number = true ↔ number = 120 := by
  simp [isDesignatedEmergencyNumber]
example : isDesignatedEmergencyNumber true 120 = true := by decide
example : isDesignatedEmergencyNumber true 119 = false := by decide
```

</details>

> 第二十四条　 **"120"急救医院应当在接到调度指令后四分钟内派出急救车辆,不得以任何理由推诿、拖延。"120"急救车辆因特殊情况无法到达施救地点的，应当立即向市医疗急救指挥机构报告，市医疗急救指挥机构应当采取补救措施。
> 急救人员执行任务时应当统一着装，佩戴急救标志，携带相应的药品、设备和个人防护用品。

[第 24 条 · 接令后派车的行政调度时限 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接令后派车的行政调度时限。120急救医院接到调度指令后应在四分钟内派出车辆。 -/
def dispatchTimely (receivedOrder : Bool) (elapsedMinutes : Nat) : Bool :=
  receivedOrder && decide (elapsedMinutes ≤ 4)
theorem dispatchWithinFourMinutes (elapsedMinutes : Nat) :
    dispatchTimely true elapsedMinutes = true ↔ elapsedMinutes ≤ 4 := by
  simp [dispatchTimely]
example : dispatchTimely true 4 = true := by decide
example : dispatchTimely true 5 = false := by decide
```

</details>

> 第二十六条　 **急救人员到达现场后，应当按照医疗急救操作规范立即对急危重症患者进行救治，并及时、准确地填写电子病历。
> 急救人员认为患者需要送至医疗机构救治的，应当在征得患者或者其近亲属、监护人同意后，及时将其送往派出"120"急救车辆的医疗机构救治，并通知医疗机构做好收治和院内抢救的准备。派出"120"急救车辆的首诊医疗机构不具备相应救治能力的，急救人员应当立即将急危重症患者就近送往具备救治能力的医疗机构，并立即向市医疗急救指挥机构报告。

[第 26 条 · 电子病历填写义务 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子病历填写义务。急救人员到达现场后，应及时准确填写电子病历。 -/
def mustCompleteElectronicRecord (isEmergencyPersonnel arrivedAtScene : Bool) : Bool := isEmergencyPersonnel && arrivedAtScene
theorem mustCompleteElectronicRecordConditions (isEmergencyPersonnel arrivedAtScene : Bool) :
    mustCompleteElectronicRecord isEmergencyPersonnel arrivedAtScene = (isEmergencyPersonnel && arrivedAtScene) := rfl
example : mustCompleteElectronicRecord true true = true := by decide
example : mustCompleteElectronicRecord true false = false := by decide
```

</details>

> 第二十九条　"120"急救医院应当按照医疗机构病历管理相关规定，做好现场抢救、监护运送、途中救治和医疗机构接收等记录以及资料保管工作。

[第 29 条 · 急救医院记录和资料保管 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救医院记录和资料保管。120急救医院应按规定记录现场抢救、监护运送、途中救治和接收，并保管资料。 -/
def meetsEmergencyRecordDuties (sceneRecord transportRecord transitCareRecord receptionRecord filesRetained : Bool) : Bool := sceneRecord && transportRecord && transitCareRecord && receptionRecord && filesRetained
theorem meetsEmergencyRecordDutiesConditions (sceneRecord transportRecord transitCareRecord receptionRecord filesRetained : Bool) :
    meetsEmergencyRecordDuties sceneRecord transportRecord transitCareRecord receptionRecord filesRetained = (sceneRecord && transportRecord && transitCareRecord && receptionRecord && filesRetained) := rfl
example : meetsEmergencyRecordDuties true true true true true = true := by decide
example : meetsEmergencyRecordDuties true true true false true = false := by decide
```

</details>

> 第三十一条　身份不明或者身份明确但无力支付费用的人员发生急危重症的，接收的"120"急救医院应当给予救治，不得拒绝、推诿或者延误救治。
> 对于身份不明的急危重症患者，接收的"120"急救医院应当通知公安机关、民政部门及时甄别其身份。
> 属于身份不明或者身份明确但无力支付费用的急危重症患者，"120"急救医院可以依据国家疾病应急救助基金管理的有关规定申请补助。

[第 31 条 · 疾病应急救助基金的补助申请 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疾病应急救助基金的补助申请。对身份不明或身份明确但无力支付费用的急危重症患者，120急救医院可以依基金规定申请补助。 -/
def mayApplyForEmergencySubsidy (coveredHospital criticalCondition identityUnknown unableToPay : Bool) : Bool := coveredHospital && criticalCondition && (identityUnknown || unableToPay)
theorem mayApplyForEmergencySubsidyConditions (coveredHospital criticalCondition identityUnknown unableToPay : Bool) :
    mayApplyForEmergencySubsidy coveredHospital criticalCondition identityUnknown unableToPay = (coveredHospital && criticalCondition && (identityUnknown || unableToPay)) := rfl
example : mayApplyForEmergencySubsidy true true true false = true := by decide
example : mayApplyForEmergencySubsidy true true false false = false := by decide
```

</details>

> 第三十三条　 **禁止下列扰乱院前医疗急救秩序的行为：
> （一）冒用市医疗急救指挥机构、"120"急救医院或者"120"的名称以及"120"急救车辆的标志图案；
> （二）设置"120"以外的急救服务电话；
> （三）假冒"120"急救车辆开展院前医疗急救活动；
> （四）恶意拨打"120"急救服务电话；
> （五）阻碍"120"急救车辆通行；
> （六）损毁"120"急救车辆及急救器械、设备；
> （七）侮辱、殴打急救人员；
> （八）阻碍急救人员施救；
> （九）扰乱院前医疗急救秩序的其他行为。
> 有本条第一款第五项至第八项情形之一的，急救人员可以向"110"求助，公安机关接到求助后应当及时派出警力到达现场处置。

[第 33 条 · 急救服务电话的设置限制 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救服务电话的设置限制。设置120以外的急救服务电话属于本条所列禁止行为。 -/
def prohibitedAlternativeEmergencyNumber (setsEmergencyServiceNumber numberOtherThan120 : Bool) : Bool := setsEmergencyServiceNumber && numberOtherThan120
theorem prohibitedAlternativeEmergencyNumberConditions (setsEmergencyServiceNumber numberOtherThan120 : Bool) :
    prohibitedAlternativeEmergencyNumber setsEmergencyServiceNumber numberOtherThan120 = (setsEmergencyServiceNumber && numberOtherThan120) := rfl
example : prohibitedAlternativeEmergencyNumber true true = true := by decide
example : prohibitedAlternativeEmergencyNumber true false = false := by decide
```

</details>

> 第四十二条　 **"120"急救车辆可以依法使用警报器、标志灯具，在禁停区域或者路段临时停放，使用消防通道、应急车道。
> "120"急救车辆在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，车辆和行人应当主动让行。
> 对车辆或者行人因让行执行急救任务的"120"急救车辆而导致的违反交通法规的行为，公安机关交通管理部门应当免予行政处罚；对不依法让行的，"120"急救医院可以将其阻碍"120"急救车辆通行的情形通过视频记录固定证据并转交公安机关，公安机关应当依法处罚。
> "120"急救车辆非执行院前医疗急救任务时，不享有本条第一款、第二款规定的道路优先通行权。

[第 42 条 · 让行引起交通违法的免予处罚 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 让行引起交通违法的免予处罚。车辆或行人因让行执行急救任务的120急救车辆而违反交通法规的，应免予行政处罚。 -/
def mustWaiveTrafficPenalty (ambulancePerformingEmergencyTask violationCausedByYielding : Bool) : Bool := ambulancePerformingEmergencyTask && violationCausedByYielding
theorem mustWaiveTrafficPenaltyConditions (ambulancePerformingEmergencyTask violationCausedByYielding : Bool) :
    mustWaiveTrafficPenalty ambulancePerformingEmergencyTask violationCausedByYielding = (ambulancePerformingEmergencyTask && violationCausedByYielding) := rfl
example : mustWaiveTrafficPenalty true true = true := by decide
example : mustWaiveTrafficPenalty true false = false := by decide
```

</details>

> 第四十三条　 **市人民政府可以在市医疗急救指挥机构设立公益性岗位，用于协助指挥调度、开展急救知识宣传工作。
> 5.  法律责任

[第 43 条 · 公益性岗位设置主体和地点 · 查看 Lean 形式化](淄博市院前医疗急救管理条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性岗位设置主体和地点。市人民政府可以在市医疗急救指挥机构设立公益性岗位。 -/
def mayEstablishEmergencyPublicServicePosts (municipalGovernment municipalEmergencyCommandBody : Bool) : Bool := municipalGovernment && municipalEmergencyCommandBody
theorem mayEstablishEmergencyPublicServicePostsConditions (municipalGovernment municipalEmergencyCommandBody : Bool) :
    mayEstablishEmergencyPublicServicePosts municipalGovernment municipalEmergencyCommandBody = (municipalGovernment && municipalEmergencyCommandBody) := rfl
example : mayEstablishEmergencyPublicServicePosts true true = true := by decide
example : mayEstablishEmergencyPublicServicePosts true false = false := by decide
```

</details>

### [淄博市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d)

索引公布日 2026-09-29。

> 第四十七条　本条例自2026年12月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [淄博市人民防空工程建设管理条例](原文/淄博市人民防空工程建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321) | 39 | [1](淄博市人民防空工程建设管理条例.lean#L11) · [2](淄博市人民防空工程建设管理条例.lean#L24) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [6](淄博市人民防空工程建设管理条例.lean#L37) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L12) · [8](淄博市人民防空工程建设管理条例.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [11](淄博市人民防空工程建设管理条例.lean#L65) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 13 条 · 分项义务](条文补录301.lean#L30) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [15](淄博市人民防空工程建设管理条例.lean#L78) · [第 16 条 · 符合要求核对](条文补录3801.lean#L26) · [17](淄博市人民防空工程建设管理条例.lean#L91) · [18](淄博市人民防空工程建设管理条例.lean#L105) · [19](淄博市人民防空工程建设管理条例.lean#L123) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L28) · [21](淄博市人民防空工程建设管理条例.lean#L136) · [第 22 条 · 制定编制主体](条文补录2201.lean#L25) · [23](淄博市人民防空工程建设管理条例.lean#L149) · [第 24 条 · 义务](行为规范001.lean#L105) · [25](淄博市人民防空工程建设管理条例.lean#L162) · [第 26 条 · 阶段义务](条文补录501.lean#L41) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L109) · [29](淄博市人民防空工程建设管理条例.lean#L175) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L40) · [31](淄博市人民防空工程建设管理条例.lean#L195) · [第 32 条 · 罚款上限](条文补录101.lean#L13) · [第 33 条 · 罚款区间](数值规则.lean#L24) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [36](淄博市人民防空工程建设管理条例.lean#L208) · [第 37 条 · 条件许可行为](条文补录901.lean#L25) · [38](淄博市人民防空工程建设管理条例.lean#L225) · [第 39 条 · 何时开始施行](条文补录14202.lean#L28) |
| [淄博市企业民主管理条例](原文/淄博市企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 并列行为核对](条文补录2301.lean#L12) · [第 7 条 · 组织职责核对](条文补录2801.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L116) · [第 9 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 11 条 · 数量下限](条文补录101.lean#L24) · [第 12 条 · 义务](行为规范001.lean#L120) · [第 13 条 · 过半数](条文补录101.lean#L35) · [第 14 条 · 过半数](条文补录101.lean#L49) · [第 15 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 16 条 · 数量下限](条文补录101.lean#L65) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 比例下限](条文补录101.lean#L81) · [第 19 条 · 过半数](条文补录101.lean#L96) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 21 条 · 期限余量](数值规则.lean#L37) · [第 22 条 · 比例下限](条文补录101.lean#L109) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 26 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 27 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L124) · [30](淄博市企业民主管理条例.lean#L11) · [第 31 条 · 组织职责核对](条文补录2801.lean#L26) · [第 32 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 33 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 34 条 · 日数余量](条文补录001.lean#L27) · [第 35 条 · 日数余量](条文补录001.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L128) · [37](淄博市企业民主管理条例.lean#L34) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 日数余量](条文补录001.lean#L59) · [第 40 条 · 数量下限](条文补录101.lean#L124) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 42 条 · 条件许可行为](条文补录901.lean#L38) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 44 条 · 主体许可行为](条文补录901.lean#L51) · [第 45 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 46 条 · 分句条件义务](条文补录601.lean#L53) · [第 47 条 · 日数余量](条文补录001.lean#L74) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 50 条 · 日数余量](条文补录001.lean#L88) · [51](淄博市企业民主管理条例.lean#L68) · [第 52 条 · 并列两项任务](条文补录1101.lean#L26) · [第 53 条 · 日数余量](条文补录001.lean#L101) · [第 54 条 · 条件许可行为](条文补录901.lean#L64) · [第 55 条 · 义务](行为规范001.lean#L132) · [第 56 条 · 过半数](条文补录101.lean#L135) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 58 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L115) · [第 61 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 62 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 66 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 67 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 68 条 · 何时开始施行](条文补录14202.lean#L42) |
| [淄博市公共场所禁止吸烟的规定](原文/淄博市公共场所禁止吸烟的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7) | 13 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 2 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [3](淄博市公共场所禁止吸烟的规定.lean#L11) · [第 4 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 6 条 · 分项义务](条文补录301.lean#L51) · [7](淄博市公共场所禁止吸烟的规定.lean#L22) · [第 8 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 11 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 何时开始施行](条文补录14202.lean#L70) |
| [淄博市公共汽车客运管理条例](原文/淄博市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5) | 44 | [1](淄博市公共汽车客运管理条例.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L170) · [第 6 条 · 适应关系核对](条文补录2701.lean#L25) · [第 7 条 · 并列原则核对](条文补录1401.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L174) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 全部条件](条文补录001.lean#L148) · [第 11 条 · 日数余量](条文补录001.lean#L165) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 13 条 · 条件禁止](条文补录401.lean#L106) · [第 14 条 · 条件许可行为](条文补录901.lean#L77) · [第 15 条 · 参加职责核对](条文补录2801.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L178) · [第 17 条 · 分项义务](条文补录301.lean#L69) · [第 18 条 · 分项义务](条文补录301.lean#L89) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 分项义务](条文补录301.lean#L110) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 分项义务](条文补录301.lean#L136) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [24](淄博市公共汽车客运管理条例.lean#L24) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 期限余量](数值规则.lean#L63) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 30 条 · 决定审批主体](条文补录2201.lean#L38) · [第 31 条 · 禁止行为](条文补录001.lean#L178) · [第 32 条 · 并列两项任务](条文补录1101.lean#L143) · [第 33 条 · 日数余量](条文补录001.lean#L195) · [第 34 条 · 日数余量](条文补录001.lean#L209) · [第 35 条 · 罚款区间](条文补录001.lean#L223) · [第 36 条 · 罚款区间](条文补录001.lean#L236) · [第 37 条 · 罚款区间](条文补录001.lean#L249) · [第 38 条 · 任一情形](条文补录001.lean#L262) · [第 39 条 · 罚款区间](条文补录001.lean#L279) · [第 40 条 · 任一情形](条文补录001.lean#L298) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 条件许可行为](条文补录901.lean#L90) · [第 44 条 · 何时开始施行](条文补录14202.lean#L84) |
| [淄博市养犬管理条例](原文/淄博市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14206.lean#L11) · [第 3 条 · 公示公开要求](条文补录2401.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 8 条 · 村居委员会职责](条文补录701.lean#L14) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 制定文件](条文补录1601.lean#L116) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [13](淄博市养犬管理条例.lean#L57) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 鼓励事项](条文补录1501.lean#L12) · [第 16 条 · 数量上限](条文补录101.lean#L165) · [第 17 条 · 日数余量](条文补录001.lean#L316) · [第 18 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 19 条 · 日数余量](条文补录001.lean#L332) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 期限余量](数值规则.lean#L76) · [23](淄博市养犬管理条例.lean#L11) · [第 24 条 · 任一情形](条文补录001.lean#L347) · [第 25 条 · 义务](行为规范001.lean#L185) · [第 26 条 · 日数余量](条文补录001.lean#L364) · [27](淄博市养犬管理条例.lean#L71) · [第 28 条 · 分句条件义务](条文补录601.lean#L79) · [第 29 条 · 禁止行为](条文补录001.lean#L379) · [30](淄博市养犬管理条例.lean#L23) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 32 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 35 条 · 义务](行为规范001.lean#L189) · [第 36 条 · 义务](行为规范001.lean#L193) · [37](淄博市养犬管理条例.lean#L35) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 40 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 41 条 · 义务](行为规范001.lean#L197) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 43 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 44 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L399) · [第 46 条 · 罚款区间](条文补录001.lean#L412) · [第 47 条 · 罚款区间](条文补录001.lean#L435) · [第 48 条 · 责令事项及前提核对](条文补录14201.lean#L29) · [第 49 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 50 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 51 条 · 罚款区间](条文补录001.lean#L451) · [第 52 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 54 条 · 何时开始施行](条文补录001.lean#L464) |
| [淄博市农业综合开发项目管护办法](原文/淄博市农业综合开发项目管护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L154) · [第 4 条 · 并列义务](条文补录401.lean#L132) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 及时办理](条文补录1201.lean#L65) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [9](淄博市农业综合开发项目管护办法.lean#L11) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 11 条 · 列举前两项禁止核对](条文补录6101.lean#L11) · [第 12 条 · 禁止](行为规范001.lean#L204) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 罚款区间](数值规则.lean#L89) · [第 17 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 20 条 · 条件许可行为](条文补录901.lean#L103) · [第 21 条 · 何时开始施行](条文补录14202.lean#L98) |
| [淄博市国土绿化条例](原文/淄博市国土绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14205.lean#L12) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 会同办理](条文补录1201.lean#L78) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [11](淄博市国土绿化条例.lean#L11) · [12](淄博市国土绿化条例.lean#L29) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 19 条 · 适用语境与履行义务](条文补录14207.lean#L11) · [第 20 条 · 公告发布主体](条文补录2201.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L34) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [23](淄博市国土绿化条例.lean#L41) · [第 24 条 · 并列两项任务](条文补录1101.lean#L156) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 27 条 · 组织实施主体](条文补录2201.lean#L64) · [第 28 条 · 并列时效核对](条文补录2301.lean#L40) · [第 29 条 · 列举事项的分项归属](条文补录14204.lean#L12) · [30](淄博市国土绿化条例.lean#L66) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 32 条 · 分句条件义务](条文补录601.lean#L105) · [第 33 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 37 条 · 何时开始施行](条文补录14202.lean#L112) |
| [淄博市地下管线管理条例](原文/淄博市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14205.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 义务](行为规范001.lean#L211) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L215) · [第 12 条 · 分项义务](条文补录301.lean#L170) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 期限余量](数值规则.lean#L102) · [第 16 条 · 义务](行为规范001.lean#L219) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 23 条 · 提前量](条文补录101.lean#L176) · [第 24 条 · 阶段义务](条文补录501.lean#L106) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 28 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 29 条 · 日数余量](条文补录001.lean#L477) · [第 30 条 · 禁止行为](条文补录001.lean#L491) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 32 条 · 并列原则核对](条文补录1401.lean#L78) · [第 33 条 · 义务](行为规范001.lean#L223) · [第 34 条 · 日数余量](条文补录001.lean#L512) · [第 35 条 · 义务](行为规范001.lean#L227) · [第 36 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 37 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 38 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 39 条 · 鼓励事项](条文补录1501.lean#L40) · [40](淄博市地下管线管理条例.lean#L11) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 42 条 · 义务](行为规范001.lean#L231) · [第 43 条 · 罚款区间](条文补录001.lean#L526) · [第 44 条 · 罚款区间](条文补录001.lean#L539) · [第 45 条 · 罚款上限](条文补录101.lean#L187) · [第 46 条 · 罚款区间](条文补录001.lean#L552) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 48 条 · 罚款上限](条文补录101.lean#L198) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 50 条 · 罚款区间](条文补录001.lean#L565) · [第 51 条 · 罚款区间](条文补录001.lean#L578) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L182) · [53](淄博市地下管线管理条例.lean#L23) · [第 54 条 · 本法规术语与完整定义的双向比对](条文补录14205.lean#L48) · [第 55 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 56 条 · 何时开始施行](条文补录14202.lean#L126) |
| [淄博市地方史志工作条例](原文/淄博市地方史志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 6 条 · 普遍禁止](条文补录701.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 明确事项核对](条文补录3001.lean#L25) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 11 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [12](淄博市地方史志工作条例.lean#L11) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [16](淄博市地方史志工作条例.lean#L32) · [17](淄博市地方史志工作条例.lean#L70) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 23 条 · 何时开始施行](条文补录14202.lean#L140) |
| [淄博市城市绿化条例](原文/淄博市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L223) · [第 7 条 · 并列四项任务](条文补录1101.lean#L182) · [第 8 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L268) · [第 12 条 · 义务](行为规范001.lean#L272) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 14 条 · 义务](行为规范001.lean#L276) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 17 条 · 条件义务](条文补录401.lean#L236) · [18](淄博市城市绿化条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L280) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 21 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 22 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [23](淄博市城市绿化条例.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L284) · [第 25 条 · 两项禁止](条文补录601.lean#L144) · [第 26 条 · 禁止](行为规范001.lean#L288) · [第 27 条 · 禁止行为](条文补录001.lean#L673) · [第 28 条 · 禁止](行为规范001.lean#L292) · [第 29 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L157) · [第 31 条 · 及时办理](条文补录1201.lean#L143) · [第 32 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L47) · [第 33 条 · 义务](行为规范001.lean#L296) · [第 34 条 · 罚款区间](数值规则.lean#L142) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 36 条 · 条件许可行为](条文补录901.lean#L129) · [第 37 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 39 条 · 何时开始施行](条文补录14202.lean#L182) |
| [淄博市基本农田保护办法](原文/淄博市基本农田保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [3](淄博市基本农田保护办法.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 分句条件义务](条文补录601.lean#L170) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 8 条 · 会同分工核对](条文补录4401.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 10 条 · 分项义务](条文补录301.lean#L223) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 14 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 15 条 · 禁止行为](条文补录001.lean#L691) · [第 16 条 · 分句条件义务](条文补录601.lean#L183) · [第 17 条 · 组织实施主体](条文补录2201.lean#L90) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L303) · [第 21 条 · 义务](行为规范001.lean#L307) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 24 条 · 罚款区间](条文补录001.lean#L710) · [第 25 条 · 罚款区间](数值规则.lean#L161) · [第 26 条 · 倍数罚款](条文补录101.lean#L258) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 28 条 · 同版引条前件](条文补录10201.lean#L30) · [第 29 条 · 条件许可行为](条文补录901.lean#L142) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 32 条 · 何时开始施行](条文补录14202.lean#L196) |
| [淄博市太河水库饮用水源地保护管理条例](原文/淄博市太河水库饮用水源地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [2](淄博市太河水库饮用水源地保护管理条例.lean#L11) · [3](淄博市太河水库饮用水源地保护管理条例.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 职责分工事项](条文补录801.lean#L146) · [第 8 条 · 义务](行为规范001.lean#L314) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [10](淄博市太河水库饮用水源地保护管理条例.lean#L45) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L318) · [第 13 条 · 义务](行为规范001.lean#L322) · [第 14 条 · 普遍禁止](条文补录701.lean#L40) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [16](淄博市太河水库饮用水源地保护管理条例.lean#L61) · [第 17 条 · 分项禁止](条文补录301.lean#L244) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 19 条 · 禁止行为](条文补录001.lean#L724) · [第 20 条 · 义务](行为规范001.lean#L326) · [第 21 条 · 义务](行为规范001.lean#L330) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 23 条 · 义务](行为规范001.lean#L334) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 25 条 · 分项义务](条文补录301.lean#L269) · [第 26 条 · 分项义务](条文补录301.lean#L290) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 28 条 · 分项义务](条文补录301.lean#L310) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 30 条 · 罚款区间](数值规则.lean#L174) · [第 31 条 · 罚款区间](条文补录001.lean#L746) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 33 条 · 何时开始施行](条文补录14202.lean#L213) |
| [淄博市居家养老服务条例](原文/淄博市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L331) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 8 条 · 村居委员会职责](条文补录701.lean#L53) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [13](淄博市居家养老服务条例.lean#L16) · [第 14 条 · 义务](行为规范001.lean#L341) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 17 条 · 禁止](行为规范001.lean#L345) · [第 18 条 · 并列两项任务](条文补录1101.lean#L195) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 20 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 21 条 · 条件义务](条文补录401.lean#L249) · [第 22 条 · 支持职责核对](条文补录2801.lean#L182) · [第 23 条 · 会同办理](条文补录1201.lean#L156) · [第 24 条 · 支持事项](条文补录1501.lean#L68) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 26 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L349) · [第 29 条 · 支持职责核对](条文补录2801.lean#L195) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 31 条 · 并列义务](条文补录401.lean#L262) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 33 条 · 及时办理](条文补录1201.lean#L169) · [第 34 条 · 清单权利适用](条文补录2001.lean#L69) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 38 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 并列行为核对](条文补录2301.lean#L82) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 44 条 · 罚款区间](条文补录001.lean#L765) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 46 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 47 条 · 何时开始施行](条文补录001.lean#L778) |
| [淄博市户外广告设置和建筑物外立面保持整洁管理条例](原文/淄博市户外广告设置和建筑物外立面保持整洁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L382) · [6](淄博市户外广告设置和建筑物外立面保持整洁管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L386) · [第 8 条 · 规定要求核对](条文补录1401.lean#L130) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 10 条 · 列举情形之一](条文补录301.lean#L426) · [第 11 条 · 义务](行为规范001.lean#L390) · [第 12 条 · 日数余量](条文补录001.lean#L878) · [第 13 条 · 工作日数余量](条文补录001.lean#L899) · [第 14 条 · 工作日数余量](条文补录001.lean#L913) · [第 15 条 · 日数余量](条文补录001.lean#L926) · [第 16 条 · 逐项要求的履行记录](条文补录12801.lean#L46) · [第 17 条 · 期限余量](数值规则.lean#L220) · [第 18 条 · 条件义务](条文补录401.lean#L327) · [第 19 条 · 及时办理](条文补录1201.lean#L234) · [第 20 条 · 前件和对应事项之期间办理](条文补录19501.lean#L44) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 24 条 · 条件义务](条文补录401.lean#L340) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 26 条 · 规划方案核对](条文补录1401.lean#L143) · [第 27 条 · 条件义务](条文补录401.lean#L353) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 29 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 义务](行为规范001.lean#L394) · [第 31 条 · 分句条件禁止](条文补录601.lean#L300) · [第 32 条 · 罚款区间](条文补录001.lean#L942) · [第 33 条 · 罚款区间](条文补录001.lean#L955) · [第 34 条 · 罚款区间](条文补录001.lean#L968) · [第 35 条 · 罚款区间](条文补录001.lean#L985) · [第 36 条 · 罚款区间](条文补录001.lean#L1000) · [第 37 条 · 罚款区间](条文补录001.lean#L1013) · [38](淄博市户外广告设置和建筑物外立面保持整洁管理条例.lean#L25) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 42 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 43 条 · 何时开始施行](条文补录14202.lean#L258) |
| [淄博市房地产开发经营管理条例](原文/淄博市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 6 条 · 标准规范核对](条文补录1401.lean#L156) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 8 条 · 义务](行为规范001.lean#L401) · [第 9 条 · 义务](行为规范001.lean#L405) · [第 10 条 · 义务](行为规范001.lean#L409) · [第 11 条 · 义务](行为规范001.lean#L413) · [第 12 条 · 义务](行为规范001.lean#L417) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 14 条 · 书面方式](条文补录1201.lean#L247) · [第 15 条 · 阶段义务](条文补录501.lean#L171) · [第 16 条 · 义务](行为规范001.lean#L421) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 18 条 · 阶段义务](条文补录501.lean#L184) · [第 19 条 · 阶段义务](条文补录501.lean#L197) · [第 20 条 · 分句条件义务](条文补录601.lean#L313) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 22 条 · 分句条件义务](条文补录601.lean#L326) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 24 条 · 义务](行为规范001.lean#L425) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 27 条 · 分项义务](条文补录301.lean#L448) · [第 28 条 · 数量下限](条文补录101.lean#L300) · [第 29 条 · 阶段义务](条文补录501.lean#L210) · [第 30 条 · 义务](行为规范001.lean#L429) · [第 31 条 · 鼓励事项](条文补录1501.lean#L110) · [第 32 条 · 登记备案要求](条文补录2401.lean#L24) · [第 33 条 · 条件下的两项禁止](条文补录601.lean#L339) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 35 条 · 阶段义务](条文补录501.lean#L223) · [第 36 条 · 公示公开要求](条文补录2401.lean#L37) · [第 37 条 · 阶段义务](条文补录501.lean#L236) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 39 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 40 条 · 数量下限](条文补录101.lean#L312) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 42 条 · 义务](行为规范001.lean#L433) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 45 条 · 罚款区间](条文补录001.lean#L1028) · [第 46 条 · 罚款区间](数值规则.lean#L235) · [第 47 条 · 罚款区间](条文补录001.lean#L1044) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L312) · [49](淄博市房地产开发经营管理条例.lean#L11) · [第 50 条 · 何时开始施行](条文补录001.lean#L1057) |
| [淄博市新型墙体材料发展应用与民用建筑节能条例](原文/淄博市新型墙体材料发展应用与民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L522) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 并列三项任务](条文补录1101.lean#L299) · [第 6 条 · 逐年办理](条文补录1201.lean#L273) · [第 7 条 · 机构身份与应办事项记录](条文补录14811.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L459) · [9](淄博市新型墙体材料发展应用与民用建筑节能条例.lean#L11) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 11 条 · 义务](行为规范001.lean#L463) · [第 12 条 · 分句条件禁止](条文补录601.lean#L417) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 14 条 · 条件禁止](条文补录401.lean#L483) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 16 条 · 义务](行为规范001.lean#L467) · [第 17 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 18 条 · 义务](行为规范001.lean#L471) · [第 19 条 · 分句条件义务](条文补录601.lean#L430) · [第 20 条 · 并列行为核对](条文补录2301.lean#L124) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 23 条 · 条件义务](条文补录401.lean#L496) · [第 24 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 28 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 32 条 · 义务](行为规范001.lean#L475) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 34 条 · 义务](行为规范001.lean#L479) · [第 35 条 · 义务](行为规范001.lean#L483) · [第 36 条 · 义务](行为规范001.lean#L487) · [第 37 条 · 并列三项任务](条文补录1101.lean#L312) · [第 38 条 · 罚款区间](条文补录001.lean#L1387) · [第 39 条 · 罚款区间](条文补录001.lean#L1400) · [第 40 条 · 责令事项核对](条文补录2601.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L1417) · [第 42 条 · 责令事项核对](条文补录2601.lean#L40) · [第 43 条 · 罚款区间](条文补录001.lean#L1430) · [第 44 条 · 罚款区间](条文补录001.lean#L1446) · [第 45 条 · 罚款区间](数值规则.lean#L287) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 47 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 48 条 · 任一情形](条文补录001.lean#L1461) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 50 条 · 条件许可行为](条文补录901.lean#L181) · [第 51 条 · 何时开始施行](条文补录14202.lean#L314) |
| [淄博市林木保护管理规定](原文/淄博市林木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 可选行为及其限定核对](条文补录7601.lean#L204) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [7](淄博市林木保护管理规定.lean#L11) · [第 8 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L494) · [第 10 条 · 分项禁止](条文补录301.lean#L538) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 13 条 · 禁止行为与对象同案核对](条文补录15001.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L312) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 19 条 · 倍数罚款](条文补录101.lean#L381) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 21 条 · 罚款区间](条文补录001.lean#L1477) · [第 22 条 · 罚款区间](条文补录001.lean#L1491) · [第 23 条 · 赔偿和致损归属核对](条文补录13701.lean#L65) · [第 24 条 · 罚款区间](数值规则.lean#L300) · [第 25 条 · 同版引条前件](条文补录10201.lean#L48) · [第 26 条 · 倍数罚款](条文补录101.lean#L395) · [第 27 条 · 倍数罚款](条文补录101.lean#L409) · [第 28 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 30 条 · 条件许可行为](条文补录901.lean#L194) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 32 条 · 决定审批主体](条文补录2201.lean#L103) · [第 33 条 · 何时开始施行](条文补录14202.lean#L328) |
| [淄博市殡葬管理条例](原文/淄博市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45) | 37 | [1](淄博市殡葬管理条例.lean#L11) · [2](淄博市殡葬管理条例.lean#L24) · [3](淄博市殡葬管理条例.lean#L37) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [5](淄博市殡葬管理条例.lean#L51) · [6](淄博市殡葬管理条例.lean#L64) · [7](淄博市殡葬管理条例.lean#L80) · [8](淄博市殡葬管理条例.lean#L99) · [9](淄博市殡葬管理条例.lean#L112) · [10](淄博市殡葬管理条例.lean#L126) · [第 11 条 · 义务](行为规范001.lean#L64) · [12](淄博市殡葬管理条例.lean#L139) · [13](淄博市殡葬管理条例.lean#L153) · [14](淄博市殡葬管理条例.lean#L166) · [15](淄博市殡葬管理条例.lean#L179) · [16](淄博市殡葬管理条例.lean#L193) · [17](淄博市殡葬管理条例.lean#L207) · [18](淄博市殡葬管理条例.lean#L221) · [19](淄博市殡葬管理条例.lean#L234) · [20](淄博市殡葬管理条例.lean#L462) · [21](淄博市殡葬管理条例.lean#L247) · [22](淄博市殡葬管理条例.lean#L261) · [23](淄博市殡葬管理条例.lean#L275) · [24](淄博市殡葬管理条例.lean#L289) · [25](淄博市殡葬管理条例.lean#L303) · [26](淄博市殡葬管理条例.lean#L315) · [27](淄博市殡葬管理条例.lean#L328) · [第 28 条 · 阶段义务](条文补录501.lean#L262) · [29](淄博市殡葬管理条例.lean#L341) · [30](淄博市殡葬管理条例.lean#L360) · [31](淄博市殡葬管理条例.lean#L372) · [32](淄博市殡葬管理条例.lean#L384) · [33](淄博市殡葬管理条例.lean#L401) · [34](淄博市殡葬管理条例.lean#L414) · [35](淄博市殡葬管理条例.lean#L427) · [第 36 条 · 条件许可行为](条文补录901.lean#L207) · [37](淄博市殡葬管理条例.lean#L440) |
| [淄博市水土保持条例](原文/淄博市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff) | 28 | [1](淄博市水土保持条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 7 条 · 鼓励职责核对](条文补录2801.lean#L247) · [第 8 条 · 及时办理](条文补录1201.lean#L286) · [第 9 条 · 周期办理](条文补录1201.lean#L299) · [第 10 条 · 义务](行为规范001.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L75) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 并列行为核对](条文补录2301.lean#L138) · [第 18 条 · 义务](行为规范001.lean#L79) · [第 19 条 · 分句条件义务](条文补录601.lean#L482) · [第 20 条 · 普遍禁止](条文补录701.lean#L66) · [21](淄博市水土保持条例.lean#L24) · [第 22 条 · 组织职责核对](条文补录2801.lean#L260) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 标准规范核对](条文补录1401.lean#L208) · [第 25 条 · 分句条件义务](条文补录601.lean#L495) · [第 26 条 · 义务](行为规范001.lean#L83) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 28 条 · 何时开始施行](条文补录14202.lean#L342) |
| [淄博市水资源保护管理条例](原文/淄博市水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L562) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 5 条 · 鼓励职责核对](条文补录2801.lean#L273) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 直接负责事项](条文补录801.lean#L326) · [第 8 条 · 职责分工事项](条文补录801.lean#L341) · [第 9 条 · 并列义务](条文补录401.lean#L509) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 11 条 · 义务](行为规范001.lean#L501) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 13 条 · 期限余量](数值规则.lean#L313) · [第 14 条 · 条件义务](条文补录401.lean#L522) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 16 条 · 阶段义务](条文补录501.lean#L275) · [第 17 条 · 日数余量](条文补录001.lean#L1504) · [第 18 条 · 条件义务](条文补录401.lean#L535) · [第 19 条 · 分项义务](条文补录301.lean#L580) · [第 20 条 · 义务](行为规范001.lean#L505) · [第 21 条 · 会同办理](条文补录1201.lean#L312) · [第 22 条 · 分句条件义务](条文补录601.lean#L508) · [第 23 条 · 及时办理](条文补录1201.lean#L325) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L338) · [26](淄博市水资源保护管理条例.lean#L11) · [第 27 条 · 并列行为核对](条文补录2301.lean#L152) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 30 条 · 明示途径核对](条文补录2701.lean#L155) · [第 31 条 · 义务](行为规范001.lean#L509) · [第 32 条 · 清单义务适用](条文补录2001.lean#L97) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 35 条 · 义务](行为规范001.lean#L513) · [第 36 条 · 义务](行为规范001.lean#L517) · [第 37 条 · 义务](行为规范001.lean#L521) · [第 38 条 · 并列义务](条文补录401.lean#L548) · [第 39 条 · 义务](行为规范001.lean#L525) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 41 条 · 义务](行为规范001.lean#L529) · [第 42 条 · 义务](行为规范001.lean#L533) · [第 43 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 44 条 · 鼓励职责核对](条文补录2801.lean#L286) · [第 45 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 46 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 47 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 48 条 · 罚款区间](条文补录001.lean#L1518) · [第 49 条 · 罚款上限](条文补录101.lean#L423) · [第 50 条 · 责令事项核对](条文补录2601.lean#L54) · [第 51 条 · 罚款区间](条文补录001.lean#L1533) · [第 52 条 · 罚款区间](条文补录001.lean#L1547) · [第 53 条 · 罚款区间](条文补录001.lean#L1560) · [第 54 条 · 罚款区间](条文补录001.lean#L1578) · [第 55 条 · 罚款区间](条文补录001.lean#L1591) · [第 56 条 · 罚款区间](条文补录001.lean#L1604) · [第 57 条 · 罚款区间](条文补录001.lean#L1617) · [第 58 条 · 倍数罚款](条文补录101.lean#L434) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 60 条 · 何时开始施行](条文补录14202.lean#L356) |
| [淄博市消防条例](原文/淄博市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L598) · [第 3 条 · 义务](行为规范001.lean#L540) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L544) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [8](淄博市消防条例.lean#L11) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L198) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L548) · [第 19 条 · 义务](行为规范001.lean#L552) · [第 20 条 · 提前量](条文补录101.lean#L448) · [第 21 条 · 条件义务](条文补录401.lean#L574) · [22](淄博市消防条例.lean#L73) · [第 23 条 · 期限余量](数值规则.lean#L328) · [第 24 条 · 工作日数余量](条文补录001.lean#L1645) · [第 25 条 · 工作日数余量](条文补录001.lean#L1660) · [第 26 条 · 条件禁止](条文补录401.lean#L587) · [27](淄博市消防条例.lean#L38) · [第 28 条 · 阶段禁止](条文补录501.lean#L327) · [第 29 条 · 义务](行为规范001.lean#L556) · [第 30 条 · 另有约定援引核对](条文补录8001.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L560) · [第 32 条 · 义务](行为规范001.lean#L564) · [第 33 条 · 义务](行为规范001.lean#L568) · [第 34 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 35 条 · 阶段禁止](条文补录501.lean#L340) · [第 36 条 · 规定要求核对](条文补录1401.lean#L221) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 38 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 39 条 · 义务](行为规范001.lean#L572) · [第 40 条 · 义务](行为规范001.lean#L576) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 42 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 43 条 · 周期办理](条文补录1201.lean#L364) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 45 条 · 普遍禁止](条文补录701.lean#L79) · [第 46 条 · 周期办理](条文补录1201.lean#L377) · [第 47 条 · 义务](行为规范001.lean#L580) · [第 48 条 · 及时办理](条文补录1201.lean#L390) · [第 49 条 · 分句条件义务](条文补录601.lean#L521) · [第 50 条 · 日数余量](条文补录001.lean#L1675) · [第 51 条 · 义务](行为规范001.lean#L584) · [第 52 条 · 工作日数余量](条文补录001.lean#L1689) · [第 53 条 · 主体权利行使](条文补录901.lean#L233) · [第 54 条 · 罚款区间](条文补录001.lean#L1702) · [第 55 条 · 罚款区间](条文补录001.lean#L1718) · [第 56 条 · 罚款区间](条文补录001.lean#L1735) · [第 57 条 · 罚款区间](条文补录001.lean#L1748) · [第 58 条 · 罚款区间](条文补录001.lean#L1766) · [第 59 条 · 罚款上限](条文补录101.lean#L459) · [第 60 条 · 罚款区间](条文补录001.lean#L1783) · [第 61 条 · 罚款区间](条文补录001.lean#L1798) · [第 62 条 · 罚款区间](条文补录001.lean#L1815) · [第 63 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 65 条 · 何时开始施行](条文补录14401.lean#L14) |
| [淄博市物业管理条例](原文/淄博市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 并列五项任务](条文补录1101.lean#L338) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L672) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L106) · [第 12 条 · 制定编制主体](条文补录2201.lean#L129) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 15 条 · 日数余量](条文补录001.lean#L2081) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 17 条 · 日数余量](条文补录001.lean#L2096) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 20 条 · 分项义务](条文补录301.lean#L692) · [第 21 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 23 条 · 工作日数余量](条文补录001.lean#L2116) · [第 24 条 · 分项义务](条文补录301.lean#L717) · [第 25 条 · 期限余量](数值规则.lean#L370) · [第 26 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 27 条 · 通知告知要求](条文补录2401.lean#L63) · [第 28 条 · 阶段义务](条文补录501.lean#L392) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 31 条 · 日数余量](条文补录001.lean#L2132) · [第 32 条 · 过半数](条文补录101.lean#L532) · [第 33 条 · 过半数](条文补录101.lean#L560) · [第 34 条 · 分项禁止](条文补录301.lean#L740) · [第 35 条 · 日数余量](条文补录001.lean#L2147) · [第 36 条 · 日数余量](条文补录001.lean#L2160) · [第 37 条 · 任一情形](条文补录001.lean#L2176) · [第 38 条 · 组织实施主体](条文补录2201.lean#L142) · [第 39 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 40 条 · 日数余量](条文补录001.lean#L2192) · [第 41 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 43 条 · 日数余量](条文补录001.lean#L2205) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 45 条 · 日数余量](条文补录001.lean#L2221) · [第 46 条 · 条件义务](条文补录401.lean#L652) · [第 47 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 48 条 · 另有约定例外核对](条文补录8001.lean#L26) · [第 49 条 · 日数余量](条文补录001.lean#L2234) · [第 50 条 · 两项禁止](条文补录601.lean#L560) · [第 51 条 · 数量上限](条文补录101.lean#L575) · [第 52 条 · 制定文件](条文补录1601.lean#L311) · [第 53 条 · 阶段义务](条文补录501.lean#L405) · [第 54 条 · 两项禁止](条文补录601.lean#L573) · [第 55 条 · 数量下限](条文补录101.lean#L588) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 57 条 · 义务](行为规范001.lean#L641) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 59 条 · 义务](行为规范001.lean#L645) · [第 60 条 · 数量下限](条文补录101.lean#L603) · [第 61 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L334) · [第 62 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 63 条 · 条件下的义务与禁止](条文补录601.lean#L586) · [第 64 条 · 义务](行为规范001.lean#L649) · [第 65 条 · 日数余量](条文补录001.lean#L2250) · [第 66 条 · 列举情形之一](条文补录301.lean#L765) · [第 67 条 · 数量下限](条文补录101.lean#L621) · [第 68 条 · 可选行为记录](条文补录9901.lean#L69) · [第 69 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 70 条 · 通知告知要求](条文补录2401.lean#L76) · [第 71 条 · 分项义务](条文补录301.lean#L789) · [第 72 条 · 分项义务](条文补录301.lean#L814) · [第 73 条 · 分项义务](条文补录301.lean#L837) · [第 74 条 · 分项义务](条文补录301.lean#L866) · [第 75 条 · 分项义务](条文补录301.lean#L890) · [第 76 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 77 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 78 条 · 条件义务](条文补录401.lean#L665) · [第 79 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 80 条 · 罚款区间](条文补录001.lean#L2265) · [第 81 条 · 罚款区间](条文补录001.lean#L2278) · [第 82 条 · 罚款区间](条文补录001.lean#L2291) · [第 83 条 · 罚款区间](条文补录001.lean#L2304) · [第 84 条 · 罚款区间](条文补录001.lean#L2317) · [第 85 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 86 条 · 列举行为处分核对](条文补录3401.lean#L82) · [87](淄博市物业管理条例.lean#L11) · [第 88 条 · 何时开始施行](条文补录14401.lean#L28) |
| [淄博市生活饮用水卫生监督管理办法](原文/淄博市生活饮用水卫生监督管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a) | 41 | [1](淄博市生活饮用水卫生监督管理办法.lean#L11) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 3 条 · 并列四项任务](条文补录1101.lean#L351) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 7 条 · 日数余量](条文补录001.lean#L2330) · [第 8 条 · 条件义务](条文补录401.lean#L678) · [第 9 条 · 分项义务](条文补录301.lean#L910) · [第 10 条 · 标准规范核对](条文补录1401.lean#L234) · [第 11 条 · 分项义务](条文补录301.lean#L930) · [第 12 条 · 分项义务](条文补录301.lean#L951) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 14 条 · 日数余量](条文补录001.lean#L2344) · [第 15 条 · 义务](行为规范001.lean#L656) · [第 16 条 · 义务](行为规范001.lean#L660) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L599) · [18](淄博市生活饮用水卫生监督管理办法.lean#L25) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 20 条 · 分项义务](条文补录301.lean#L972) · [第 21 条 · 并列义务](条文补录401.lean#L691) · [第 22 条 · 分项义务](条文补录301.lean#L995) · [23](淄博市生活饮用水卫生监督管理办法.lean#L40) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L116) · [25](淄博市生活饮用水卫生监督管理办法.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L664) · [第 27 条 · 分项义务](条文补录301.lean#L1015) · [第 28 条 · 组织活动](条文补录1701.lean#L129) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 30 条 · 罚款区间](条文补录001.lean#L2358) · [第 31 条 · 罚款区间](条文补录001.lean#L2371) · [第 32 条 · 罚款区间](条文补录001.lean#L2384) · [第 33 条 · 罚款区间](数值规则.lean#L384) · [第 34 条 · 罚款区间](条文补录001.lean#L2397) · [第 35 条 · 罚款区间](条文补录001.lean#L2410) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 38 条 · 罚款区间](条文补录001.lean#L2423) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 41 条 · 何时开始施行](条文补录001.lean#L2440) |
| [淄博市生猪屠宰管理办法](原文/淄博市生猪屠宰管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L1037) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 分项义务](条文补录301.lean#L1053) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 7 条 · 义务接收对象核对](条文补录2901.lean#L12) · [8](淄博市生猪屠宰管理办法.lean#L11) · [第 9 条 · 可选办理方式](条文补录3101.lean#L110) · [第 10 条 · 义务](行为规范001.lean#L671) · [11](淄博市生猪屠宰管理办法.lean#L25) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L403) · [14](淄博市生猪屠宰管理办法.lean#L48) · [第 15 条 · 义务](行为规范001.lean#L675) · [第 16 条 · 周期办理](条文补录1201.lean#L416) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 19 条 · 符合要求核对](条文补录3801.lean#L138) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 21 条 · 罚款区间](数值规则.lean#L397) · [第 22 条 · 罚款区间](条文补录001.lean#L2453) · [23](淄博市生猪屠宰管理办法.lean#L62) · [第 24 条 · 罚款区间](条文补录001.lean#L2467) · [第 25 条 · 罚款区间](条文补录001.lean#L2481) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 28 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 29 条 · 条件许可行为](条文补录901.lean#L259) · [第 30 条 · 主体权利行使](条文补录901.lean#L272) · [第 31 条 · 何时开始施行](条文补录14202.lean#L412) |
| [淄博市电梯安全条例](原文/淄博市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd) | 59 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1077) · [第 3 条 · 原则适用核对](条文补录3801.lean#L152) · [第 4 条 · 机构身份与应办事项记录](条文补录14811.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L709) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 规定要求核对](条文补录1401.lean#L260) · [第 9 条 · 标准规范核对](条文补录1401.lean#L273) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 11 条 · 鼓励事项](条文补录1501.lean#L180) · [第 12 条 · 编制文件](条文补录1601.lean#L337) · [第 13 条 · 日数余量](条文补录001.lean#L2525) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 16 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 工作日数余量](条文补录002.lean#L14) · [第 18 条 · 日数余量](条文补录002.lean#L33) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 20 条 · 义务](行为规范001.lean#L713) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 22 条 · 期限余量](数值规则.lean#L423) · [第 23 条 · 义务](行为规范001.lean#L717) · [第 24 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L69) · [25](淄博市电梯安全条例.lean#L11) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 27 条 · 条件许可行为](条文补录901.lean#L285) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 29 条 · 工作日数余量](条文补录002.lean#L60) · [第 30 条 · 数量下限](条文补录101.lean#L638) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L122) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 34 条 · 择一事由和适用性核对](条文补录7901.lean#L91) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 36 条 · 择一事由的触发](条文补录12801.lean#L80) · [第 37 条 · 义务](行为规范001.lean#L721) · [第 38 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 39 条 · 义务](行为规范001.lean#L725) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 41 条 · 工作日数余量](条文补录002.lean#L73) · [第 42 条 · 制定文件](条文补录1601.lean#L363) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 44 条 · 阶段义务](条文补录501.lean#L418) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 47 条 · 明确要求的前件与履行记录](条文补录17201.lean#L66) · [第 48 条 · 转引和本地补充规定](条文补录10501.lean#L126) · [第 49 条 · 罚款区间](条文补录002.lean#L87) · [第 50 条 · 罚款区间](条文补录002.lean#L100) · [第 51 条 · 罚款区间](条文补录002.lean#L113) · [第 52 条 · 罚款区间](条文补录002.lean#L127) · [第 53 条 · 罚款区间](条文补录002.lean#L140) · [第 54 条 · 罚款区间](条文补录002.lean#L153) · [第 55 条 · 罚款区间](条文补录002.lean#L169) · [第 56 条 · 罚款区间](条文补录002.lean#L182) · [第 57 条 · 履职行为处分核对](条文补录14801.lean#L12) · [第 58 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 59 条 · 何时开始施行](条文补录14401.lean#L42) |
| [淄博市禁止燃放烟花爆竹规定](原文/淄博市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1110) · [3](淄博市禁止燃放烟花爆竹规定.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [6](淄博市禁止燃放烟花爆竹规定.lean#L24) · [7](淄博市禁止燃放烟花爆竹规定.lean#L35) · [8](淄博市禁止燃放烟花爆竹规定.lean#L46) · [9](淄博市禁止燃放烟花爆竹规定.lean#L58) · [10](淄博市禁止燃放烟花爆竹规定.lean#L81) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L703) · [12](淄博市禁止燃放烟花爆竹规定.lean#L96) · [13](淄博市禁止燃放烟花爆竹规定.lean#L107) · [14](淄博市禁止燃放烟花爆竹规定.lean#L118) · [第 15 条 · 条件义务](条文补录401.lean#L743) · [16](淄博市禁止燃放烟花爆竹规定.lean#L129) · [第 17 条 · 立即办理](条文补录1201.lean#L468) · [18](淄博市禁止燃放烟花爆竹规定.lean#L140) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 21 条 · 罚款区间](条文补录002.lean#L198) · [第 22 条 · 罚款区间](数值规则.lean#L437) · [23](淄博市禁止燃放烟花爆竹规定.lean#L152) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 26 条 · 何时开始施行](条文补录002.lean#L211) |
| [淄博市节约能源条例](原文/淄博市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14807.lean#L11) · [2](淄博市节约能源条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14806.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14802.lean#L28) · [第 5 条 · 机构身份与应办事项记录](条文补录14811.lean#L46) · [第 6 条 · 并列五项任务](条文补录1101.lean#L403) · [第 7 条 · 机构身份与职责记录](条文补录14811.lean#L64) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 9 条 · 直接负责事项](条文补录801.lean#L506) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L779) · [第 12 条 · 并列义务](条文补录401.lean#L756) · [第 13 条 · 条件禁止](条文补录401.lean#L769) · [第 14 条 · 任一情形](条文补录002.lean#L224) · [第 15 条 · 义务](行为规范001.lean#L783) · [第 16 条 · 义务](行为规范001.lean#L787) · [第 17 条 · 义务](行为规范001.lean#L791) · [第 18 条 · 义务](行为规范001.lean#L795) · [第 19 条 · 义务](行为规范001.lean#L799) · [第 20 条 · 并列两项任务](条文补录1101.lean#L416) · [第 21 条 · 义务](行为规范001.lean#L803) · [第 22 条 · 义务](行为规范001.lean#L807) · [第 23 条 · 义务](行为规范001.lean#L811) · [第 24 条 · 标准规范核对](条文补录1401.lean#L286) · [第 25 条 · 义务](行为规范001.lean#L815) · [第 26 条 · 义务与禁止](条文补录601.lean#L716) · [第 27 条 · 义务](行为规范001.lean#L819) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 29 条 · 义务](行为规范001.lean#L823) · [第 30 条 · 义务](行为规范001.lean#L827) · [第 31 条 · 义务](行为规范001.lean#L831) · [第 32 条 · 义务](行为规范001.lean#L835) · [第 33 条 · 任一情形](条文补录002.lean#L242) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 37 条 · 义务](行为规范001.lean#L839) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 44 条 · 罚款区间](条文补录002.lean#L259) · [第 45 条 · 罚款区间](数值规则.lean#L450) · [第 46 条 · 罚款区间](条文补录002.lean#L272) · [第 47 条 · 罚款区间](条文补录002.lean#L285) · [第 48 条 · 罚款区间](条文补录002.lean#L298) · [第 49 条 · 罚款区间](条文补录002.lean#L311) · [第 50 条 · 任一情形](条文补录002.lean#L324) · [第 51 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 53 条 · 何时开始施行](条文补录14202.lean#L443) |
| [淄博市萌山水库保护管理条例](原文/淄博市萌山水库保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [2](淄博市萌山水库保护管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L853) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 9 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L385) · [第 10 条 · 禁止行为](条文补录002.lean#L341) · [第 11 条 · 义务](行为规范001.lean#L857) · [第 12 条 · 义务](行为规范001.lean#L861) · [第 13 条 · 规定要求核对](条文补录1401.lean#L299) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 15 条 · 义务](行为规范001.lean#L865) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 并列行为核对](条文补录2301.lean#L180) · [第 19 条 · 分项义务](条文补录301.lean#L1127) · [第 20 条 · 分项义务](条文补录301.lean#L1146) · [第 21 条 · 分项义务](条文补录301.lean#L1167) · [第 22 条 · 义务](行为规范001.lean#L869) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 24 条 · 罚款区间](条文补录002.lean#L360) · [第 25 条 · 分句条件义务](条文补录601.lean#L729) · [第 26 条 · 罚款区间](数值规则.lean#L481) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 28 条 · 何时开始施行](条文补录14202.lean#L471) |
| [淄博市院前医疗急救管理条例](原文/淄博市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1187) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [4](淄博市院前医疗急救管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 6 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 并列两项任务](条文补录1101.lean#L429) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [9](淄博市院前医疗急救管理条例.lean#L22) · [第 10 条 · 义务](行为规范001.lean#L876) · [第 11 条 · 分项义务](条文补录301.lean#L1203) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L96) · [13](淄博市院前医疗急救管理条例.lean#L33) · [第 14 条 · 分项义务](条文补录301.lean#L1228) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 16 条 · 条件许可行为](条文补录901.lean#L311) · [第 17 条 · 义务](行为规范001.lean#L880) · [18](淄博市院前医疗急救管理条例.lean#L45) · [19](淄博市院前医疗急救管理条例.lean#L57) · [20](淄博市院前医疗急救管理条例.lean#L72) · [21](淄博市院前医疗急救管理条例.lean#L84) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 23 条 · 数量下限](条文补录101.lean#L656) · [24](淄博市院前医疗急救管理条例.lean#L98) · [第 25 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L102) · [26](淄博市院前医疗急救管理条例.lean#L112) · [第 27 条 · 列举情形之一](条文补录301.lean#L1253) · [第 28 条 · 阶段义务](条文补录501.lean#L431) · [29](淄博市院前医疗急救管理条例.lean#L124) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [31](淄博市院前医疗急救管理条例.lean#L135) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L181) · [33](淄博市院前医疗急救管理条例.lean#L148) · [第 34 条 · 分句条件义务](条文补录601.lean#L742) · [第 35 条 · 阶段义务](条文补录501.lean#L444) · [第 36 条 · 提前量](条文补录101.lean#L669) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 38 条 · 制定文件](条文补录1601.lean#L428) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 40 条 · 并列义务](条文补录401.lean#L782) · [第 41 条 · 分句条件义务](条文补录601.lean#L755) · [42](淄博市院前医疗急救管理条例.lean#L169) · [43](淄博市院前医疗急救管理条例.lean#L183) · [第 44 条 · 罚款区间](条文补录002.lean#L378) · [第 45 条 · 罚款区间](数值规则.lean#L494) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 47 条 · 何时开始施行](条文补录14401.lean#L56) |
| [淄博市专利管理若干规定](原文/淄博市专利管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L90) · [第 7 条 · 签署事项核对](条文补录3001.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 规定要求核对](条文补录1401.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 义务与禁止](条文补录601.lean#L14) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 办理管理主体](条文补录2201.lean#L12) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L94) · [第 29 条 · 义务](行为规范001.lean#L98) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 罚款区间](数值规则.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 同版引条前件](条文补录10201.lean#L12) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 35 条 · 何时开始施行](条文补录14202.lean#L14) |
| [淄博市信息化条例](原文/淄博市信息化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 制定文件](条文补录1601.lean#L51) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 征求职责核对](条文补录2801.lean#L39) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 14 条 · 条件禁止](条文补录401.lean#L67) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 并列三项任务](条文补录1101.lean#L39) · [第 22 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 28 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 29 条 · 倍数罚款](条文补录101.lean#L151) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 何时开始施行](条文补录14202.lean#L56) |
| [淄博市全域公园城市建设管理条例](原文/淄博市全域公园城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列四项任务](条文补录1101.lean#L65) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L139) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 11 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 并列原则核对](条文补录1401.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L143) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L147) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L151) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 组织实施事项](条文补录1701.lean#L25) · [第 26 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 27 条 · 推进职责核对](条文补录2801.lean#L91) · [第 28 条 · 组织开展活动](条文补录1701.lean#L38) · [第 29 条 · 并列三项任务](条文补录1101.lean#L78) · [第 30 条 · 并列五项任务](条文补录1101.lean#L91) · [第 31 条 · 并列三项任务](条文补录1101.lean#L104) · [第 32 条 · 引导职责核对](条文补录2801.lean#L104) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 34 条 · 并列三项任务](条文补录1101.lean#L117) · [第 35 条 · 并列三项任务](条文补录1101.lean#L130) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 37 条 · 义务](行为规范001.lean#L155) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 39 条 · 及时办理](条文补录1201.lean#L26) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L159) · [第 42 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 48 条 · 周期办理](条文补录1201.lean#L52) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 50 条 · 制定文件](条文补录1601.lean#L103) · [第 51 条 · 义务](行为规范001.lean#L163) · [第 52 条 · 并列义务](条文补录401.lean#L93) · [第 53 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 54 条 · 罚款区间](数值规则.lean#L50) · [第 55 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 56 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 57 条 · 何时开始施行](条文补录001.lean#L135) |
| [淄博市城乡建设档案管理条例](原文/淄博市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L238) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 10 条 · 适用语境与履行义务](条文补录14812.lean#L11) · [第 11 条 · 分类列举的正向归入](条文补录21201.lean#L34) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 17 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 20 条 · 条件义务](条文补录401.lean#L197) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 清单义务适用](条文补录2001.lean#L55) · [第 23 条 · 工作日数余量](条文补录001.lean#L591) · [第 24 条 · 明确事项核对](条文补录3001.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L242) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 28 条 · 依规办理核对](条文补录3801.lean#L54) · [第 29 条 · 主体许可行为](条文补录901.lean#L116) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L246) · [第 34 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 36 条 · 义务](行为规范001.lean#L250) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 38 条 · 义务](行为规范001.lean#L254) · [第 39 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 40 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 41 条 · 责任转致核对](条文补录3301.lean#L12) · [第 42 条 · 罚款区间](数值规则.lean#L116) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 44 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 45 条 · 何时开始施行](条文补录14202.lean#L154) |
| [淄博市城乡规划管理办法](原文/淄博市城乡规划管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 制定编制主体](条文补录2201.lean#L77) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 9 条 · 并列义务](条文补录401.lean#L210) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 分句条件义务](条文补录601.lean#L131) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 数量上限](条文补录101.lean#L209) · [第 15 条 · 数量上限](条文补录101.lean#L221) · [第 16 条 · 数量上限](条文补录101.lean#L234) · [第 17 条 · 数量上限](条文补录101.lean#L246) · [第 18 条 · 日数余量](条文补录001.lean#L604) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 20 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 日数余量](条文补录001.lean#L619) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 23 条 · 两处明示条件及对应事项核对](条文补录14805.lean#L12) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 26 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 27 条 · 阶段义务](条文补录501.lean#L132) · [第 28 条 · 期限余量](数值规则.lean#L129) · [第 29 条 · 阶段义务](条文补录501.lean#L145) · [第 30 条 · 工作日数余量](条文补录001.lean#L632) · [第 31 条 · 义务](行为规范001.lean#L261) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 33 条 · 工作日数余量](条文补录001.lean#L646) · [第 34 条 · 罚款区间](条文补录001.lean#L660) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 38 条 · 何时开始施行](条文补录14202.lean#L168) |
| [淄博市市容和环境卫生管理办法](原文/淄博市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5) | 40 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 2 条 · 地域和事项](条文补录301.lean#L355) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 标准规范核对](条文补录1401.lean#L104) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 13 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 14 条 · 分句条件义务](条文补录601.lean#L209) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 20 条 · 禁止行为](条文补录001.lean#L791) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 24 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 25 条 · 及时办理](条文补录1201.lean#L195) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 27 条 · 义务限定核对·时机与频次](条文补录10001.lean#L33) · [第 28 条 · 义务](行为规范001.lean#L356) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 分句条件禁止](条文补录601.lean#L222) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 32 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 34 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 35 条 · 任一情形](条文补录001.lean#L809) · [第 36 条 · 罚款区间](数值规则.lean#L191) · [第 37 条 · 罚款区间](条文补录001.lean#L829) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 40 条 · 何时开始施行](条文补录14202.lean#L227) |
| [淄博市市政基础设施管理条例](原文/淄博市市政基础设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 并列三项任务](条文补录1101.lean#L208) · [第 7 条 · 义务](行为规范001.lean#L363) · [第 8 条 · 并列义务](条文补录401.lean#L275) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 11 条 · 规定要求核对](条文补录1401.lean#L117) · [第 12 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 16 条 · 条件禁止](条文补录401.lean#L288) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 18 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 19 条 · 禁止行为](条文补录001.lean#L842) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [第 22 条 · 分项义务](条文补录301.lean#L388) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 25 条 · 数量下限](条文补录101.lean#L272) · [第 26 条 · 并列时效核对](条文补录2301.lean#L96) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 28 条 · 禁止](行为规范001.lean#L367) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 30 条 · 鼓励事项](条文补录1501.lean#L82) · [第 31 条 · 清单禁止适用](条文补录2001.lean#L83) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 33 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 34 条 · 编制文件](条文补录1601.lean#L246) · [第 35 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 38 条 · 条件义务](条文补录401.lean#L314) · [第 39 条 · 分句条件义务](条文补录601.lean#L261) · [第 40 条 · 数量下限](条文补录101.lean#L288) · [第 41 条 · 义务](行为规范001.lean#L371) · [第 42 条 · 义务](行为规范001.lean#L375) · [第 43 条 · 并列三项任务](条文补录1101.lean#L221) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 45 条 · 罚款区间](数值规则.lean#L204) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 47 条 · 释义及其明列示例核对](条文补录9201.lean#L131) · [第 48 条 · 何时开始施行](条文补录001.lean#L865) |
| [淄博市志愿服务条例](原文/淄博市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L410) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 5 条 · 原则适用核对](条文补录3801.lean#L96) · [第 6 条 · 义务](行为规范001.lean#L41) · [第 7 条 · 并列两项任务](条文补录1101.lean#L234) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 11 条 · 社会公开](条文补录1201.lean#L208) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L45) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 18 条 · 两项禁止](条文补录601.lean#L274) · [第 19 条 · 与字限定与同案行为核对](条文补录14804.lean#L11) · [第 20 条 · 及时办理](条文补录1201.lean#L221) · [第 21 条 · 义务](行为规范001.lean#L49) · [第 22 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 23 条 · 禁止](行为规范001.lean#L53) · [第 24 条 · 鼓励事项](条文补录1501.lean#L96) · [第 25 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 27 条 · 义务](行为规范001.lean#L57) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 29 条 · 可选办理方式](条文补录3101.lean#L96) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 32 条 · 何时开始施行](条文补录14202.lean#L244) |
| [淄博市招标投标条例](原文/淄博市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 两项禁止](条文补录601.lean#L365) · [第 6 条 · 义务](行为规范001.lean#L440) · [第 7 条 · 两项禁止](条文补录14803.lean#L14) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 9 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L114) · [第 10 条 · 两项禁止](条文补录601.lean#L378) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 13 条 · 条件义务](条文补录401.lean#L379) · [第 14 条 · 工作日数余量](条文补录001.lean#L1070) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 19 条 · 数量下限](条文补录101.lean#L325) · [第 20 条 · 条件义务](条文补录401.lean#L418) · [第 21 条 · 条件义务](条文补录401.lean#L431) · [第 22 条 · 日数余量](条文补录001.lean#L1085) · [第 23 条 · 日数余量](条文补录001.lean#L1100) · [第 24 条 · 登记备案要求](条文补录2401.lean#L50) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L391) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 27 条 · 条件义务](条文补录401.lean#L444) · [第 28 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 29 条 · 主体许可行为](条文补录901.lean#L155) · [第 30 条 · 并列行为核对](条文补录2301.lean#L110) · [第 31 条 · 可选办理事项与权限核对](条文补录9801.lean#L84) · [第 32 条 · 义务](行为规范001.lean#L444) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 34 条 · 义务](行为规范001.lean#L448) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 37 条 · 比例下限](条文补录101.lean#L337) · [第 38 条 · 日数余量](条文补录001.lean#L1113) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 41 条 · 义务](行为规范001.lean#L452) · [第 42 条 · 阶段义务](条文补录501.lean#L249) · [第 43 条 · 日数余量](条文补录001.lean#L1129) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 45 条 · 期限余量](数值规则.lean#L248) · [第 46 条 · 日数余量](条文补录001.lean#L1144) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 49 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 50 条 · 工作日数余量](条文补录001.lean#L1158) · [第 51 条 · 逐项权限核对](条文补录4301.lean#L108) · [第 52 条 · 日数余量](条文补录001.lean#L1176) · [第 53 条 · 工作日数余量](条文补录001.lean#L1190) · [第 54 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 55 条 · 罚款区间](条文补录001.lean#L1203) · [第 56 条 · 罚款区间](条文补录001.lean#L1218) · [第 57 条 · 罚款区间](条文补录001.lean#L1231) · [第 58 条 · 罚款上限](条文补录101.lean#L359) · [第 59 条 · 罚款上限](条文补录101.lean#L370) · [第 60 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 61 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 62 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 63 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 65 条 · 何时开始施行](条文补录14202.lean#L272) |
| [淄博市散装水泥管理办法](原文/淄博市散装水泥管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L487) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 并列原则核对](条文补录1401.lean#L182) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 并列两项任务](条文补录1101.lean#L247) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 8 条 · 规定要求核对](条文补录1401.lean#L195) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 11 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 12 条 · 并列三项任务](条文补录1101.lean#L260) · [第 13 条 · 条件义务](条文补录401.lean#L457) · [第 14 条 · 罚款区间](条文补录001.lean#L1244) · [第 15 条 · 罚款区间](数值规则.lean#L261) · [第 16 条 · 责令事项核对](条文补录2601.lean#L12) · [第 17 条 · 罚款区间](条文补录001.lean#L1257) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 20 条 · 条件许可行为](条文补录901.lean#L168) · [第 21 条 · 何时开始施行](条文补录14202.lean#L286) |
| [淄博市文物保护管理办法](原文/淄博市文物保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L506) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 7 条 · 并列三项任务](条文补录1101.lean#L273) · [第 8 条 · 适用语境与履行义务](条文补录14812.lean#L28) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 10 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L27) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 13 条 · 协调关系核对](条文补录2701.lean#L142) · [第 14 条 · 分句条件义务](条文补录601.lean#L404) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 16 条 · 条件义务](条文补录401.lean#L470) · [第 17 条 · 可选行为记录](条文补录9901.lean#L50) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 19 条 · 工作日数余量](条文补录001.lean#L1270) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 22 条 · 期限余量](数值规则.lean#L274) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 25 条 · 立即办理](条文补录1201.lean#L260) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 27 条 · 并列四项任务](条文补录1101.lean#L286) · [第 28 条 · 鼓励事项](条文补录1501.lean#L124) · [第 29 条 · 明确事项核对](条文补录3001.lean#L64) · [第 30 条 · 日数余量](条文补录001.lean#L1283) · [第 31 条 · 罚款区间](条文补录001.lean#L1296) · [第 32 条 · 罚款区间](条文补录001.lean#L1309) · [第 33 条 · 罚款区间](条文补录001.lean#L1322) · [第 34 条 · 罚款区间](条文补录001.lean#L1335) · [第 35 条 · 罚款区间](条文补录001.lean#L1348) · [第 36 条 · 罚款区间](条文补录001.lean#L1361) · [第 37 条 · 罚款区间](条文补录001.lean#L1374) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 何时开始施行](条文补录14202.lean#L300) |
| [淄博市油区管理若干规定](原文/淄博市油区管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 及时办理](条文补录1201.lean#L338) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L288) · [第 7 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 9 条 · 立即办理](条文补录1201.lean#L351) · [第 10 条 · 条件义务](条文补录401.lean#L561) · [第 11 条 · 阶段义务](条文补录501.lean#L301) · [第 12 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L314) · [第 14 条 · 禁止行为](条文补录001.lean#L1630) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L148) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 17 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 20 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 21 条 · 条件许可行为](条文补录901.lean#L220) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 23 条 · 何时开始施行](条文补录14202.lean#L370) |
| [淄博市烟草专卖管理办法](原文/淄博市烟草专卖管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9) | 24 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L614) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L353) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L366) · [第 8 条 · 期限余量](数值规则.lean#L342) · [第 9 条 · 全部条件](条文补录001.lean#L1828) · [第 10 条 · 义务](行为规范001.lean#L591) · [第 11 条 · 并列行为核对](条文补录2301.lean#L166) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 13 条 · 分项禁止](条文补录301.lean#L630) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 15 条 · 数量下限](条文补录101.lean#L474) · [第 16 条 · 日数余量](条文补录001.lean#L1845) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 21 条 · 罚款区间](条文补录001.lean#L1858) · [第 22 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 23 条 · 条件许可行为](条文补录901.lean#L246) · [第 24 条 · 何时开始施行](条文补录14202.lean#L384) |
| [淄博市燃气管理条例](原文/淄博市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 并列义务](条文补录401.lean#L600) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 并列三项任务](条文补录1101.lean#L325) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 7 条 · 适用语境与履行义务](条文补录14812.lean#L45) · [第 8 条 · 条件义务](条文补录401.lean#L613) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 10 条 · 期限余量](数值规则.lean#L356) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 13 条 · 转引依据与办理记录](条文补录14810.lean#L10) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 15 条 · 条件禁止](条文补录401.lean#L626) · [第 16 条 · 义务](行为规范001.lean#L598) · [第 17 条 · 义务](行为规范001.lean#L602) · [第 18 条 · 禁止行为](条文补录001.lean#L1880) · [第 19 条 · 分项义务](条文补录301.lean#L651) · [第 20 条 · 提前量](条文补录101.lean#L485) · [第 21 条 · 义务](行为规范001.lean#L606) · [第 22 条 · 义务中的两项关联记录](条文补录14809.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L639) · [第 24 条 · 禁止行为](条文补录001.lean#L1899) · [第 25 条 · 阶段义务](条文补录501.lean#L379) · [第 26 条 · 工作日数余量](条文补录001.lean#L1919) · [第 27 条 · 办理管理主体](条文补录2201.lean#L116) · [第 28 条 · 普遍禁止](条文补录701.lean#L92) · [第 29 条 · 指定事件之后的办理记录](条文补录14808.lean#L10) · [第 30 条 · 禁止](行为规范001.lean#L610) · [第 31 条 · 义务](行为规范001.lean#L614) · [第 32 条 · 义务](行为规范001.lean#L618) · [第 33 条 · 职责分工事项](条文补录801.lean#L416) · [第 34 条 · 义务](行为规范001.lean#L622) · [第 35 条 · 工作日数余量](条文补录001.lean#L1933) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 38 条 · 义务](行为规范001.lean#L626) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 40 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 42 条 · 义务](行为规范001.lean#L630) · [第 43 条 · 义务](行为规范001.lean#L634) · [第 44 条 · 立即办理](条文补录1201.lean#L403) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 46 条 · 任一情形](条文补录001.lean#L1948) · [第 47 条 · 罚款区间](条文补录001.lean#L1967) · [第 48 条 · 罚款区间](条文补录001.lean#L1981) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 50 条 · 罚款上限](条文补录101.lean#L498) · [第 51 条 · 罚款区间](条文补录001.lean#L2002) · [第 52 条 · 罚款上限](条文补录101.lean#L510) · [第 53 条 · 罚款上限](条文补录101.lean#L521) · [第 54 条 · 罚款区间](条文补录001.lean#L2015) · [第 55 条 · 罚款区间](条文补录001.lean#L2028) · [第 56 条 · 罚款区间](条文补录001.lean#L2042) · [第 57 条 · 罚款区间](条文补录001.lean#L2055) · [第 58 条 · 罚款区间](条文补录001.lean#L2068) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 61 条 · 征求职责核对](条文补录2801.lean#L299) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 63 条 · 何时开始施行](条文补录14202.lean#L398) |
| [淄博市田庄水库保护管理条例](原文/淄博市田庄水库保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 3 条 · 义务](行为规范001.lean#L682) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L368) · [第 9 条 · 标准规范核对](条文补录1401.lean#L247) · [第 10 条 · 义务](行为规范001.lean#L686) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 12 条 · 两项禁止](条文补录601.lean#L625) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 14 条 · 义务](行为规范001.lean#L690) · [第 15 条 · 义务](行为规范001.lean#L694) · [第 16 条 · 义务](行为规范001.lean#L698) · [第 17 条 · 义务](行为规范001.lean#L702) · [第 18 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 19 条 · 罚款区间](条文补录001.lean#L2496) · [第 20 条 · 罚款区间](条文补录001.lean#L2509) · [第 21 条 · 罚款区间](数值规则.lean#L410) · [第 22 条 · 分句条件义务](条文补录601.lean#L651) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 24 条 · 何时开始施行](条文补录14202.lean#L429) |
| [淄博市矛盾纠纷预防化解条例](原文/淄博市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L1094) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [第 5 条 · 义务](行为规范001.lean#L732) · [第 6 条 · 并列四项任务](条文补录1101.lean#L364) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 9 条 · 并列三项任务](条文补录1101.lean#L377) · [第 10 条 · 义务](行为规范001.lean#L736) · [第 11 条 · 组织开展职责核对](条文补录2801.lean#L325) · [第 12 条 · 义务](行为规范001.lean#L740) · [第 13 条 · 义务](行为规范001.lean#L744) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 16 条 · 义务](行为规范001.lean#L748) · [第 17 条 · 义务](行为规范001.lean#L752) · [第 18 条 · 义务](行为规范001.lean#L756) · [第 19 条 · 会同办理](条文补录1201.lean#L442) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L338) · [第 21 条 · 配合职责核对](条文补录2801.lean#L351) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 25 条 · 鼓励事项](条文补录1501.lean#L194) · [第 26 条 · 主体许可行为](条文补录901.lean#L298) · [第 27 条 · 条件义务](条文补录401.lean#L717) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 29 条 · 义务](行为规范001.lean#L760) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 31 条 · 并列义务](条文补录401.lean#L730) · [第 32 条 · 义务](行为规范001.lean#L764) · [第 33 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 34 条 · 分句条件义务](条文补录601.lean#L690) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 36 条 · 并列两项任务](条文补录1101.lean#L390) · [第 37 条 · 义务](行为规范001.lean#L768) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 41 条 · 义务](行为规范001.lean#L772) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 43 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 44 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [47](施行日期.lean#L1) |
| [淄博市荣誉市民称号授予办法](原文/淄博市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1) | 11 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 列举条件择一核对](条文补录4201.lean#L179) · [第 4 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L521) · [第 6 条 · 期限余量](数值规则.lean#L463) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L846) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 10 条 · 司法机关追究分支](条文补录1001.lean#L494) · [第 11 条 · 何时开始施行](条文补录14202.lean#L457) |
| [淄博市陶瓷琉璃产业发展促进条例](原文/淄博市陶瓷琉璃产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L312) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 依规办理核对](条文补录3801.lean#L166) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 7 条 · 义务](行为规范001.lean#L887) · [第 8 条 · 制定文件](条文补录1601.lean#L441) · [第 9 条 · 并列四项任务](条文补录1101.lean#L442) · [第 10 条 · 制定编制主体](条文补录2201.lean#L155) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 12 条 · 并列行为核对](条文补录2301.lean#L194) · [第 13 条 · 会同办理](条文补录1201.lean#L481) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 15 条 · 支持职责核对](条文补录2801.lean#L377) · [第 16 条 · 并列四项任务](条文补录1101.lean#L455) · [第 17 条 · 并列两项任务](条文补录1101.lean#L468) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 19 条 · 加强工作](条文补录1701.lean#L155) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 21 条 · 鼓励事项](条文补录1501.lean#L222) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 23 条 · 义务](行为规范001.lean#L891) · [第 24 条 · 并列两项任务](条文补录1101.lean#L481) · [第 25 条 · 会同办理](条文补录1201.lean#L494) · [第 26 条 · 并列三项任务](条文补录1101.lean#L494) · [第 27 条 · 何时开始施行](条文补录002.lean#L399) |
| [淄博市黄河水资源节约集约利用办法](原文/淄博市黄河水资源节约集约利用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 明示途径核对](条文补录2701.lean#L168) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 7 条 · 会同办理](条文补录1201.lean#L507) · [第 8 条 · 并列义务](条文补录401.lean#L795) · [第 9 条 · 分句条件义务](条文补录601.lean#L768) · [第 10 条 · 义务](行为规范001.lean#L898) · [第 11 条 · 并列三项任务](条文补录1101.lean#L507) · [第 12 条 · 实施事项](条文补录1701.lean#L168) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 16 条 · 组织开展职责核对](条文补录2801.lean#L416) · [第 17 条 · 并列两项任务](条文补录1101.lean#L520) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 20 条 · 何时开始施行](条文补录002.lean#L412) |
| [淄博市制定地方性法规条例](原文/淄博市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb61755c1e016178ac225d006c) | 待核 | [原文第 248 行](原文/淄博市制定地方性法规条例.md?plain=1#L248) · [节选 · 行为要求](条文节选.lean#L8) |
| [淄博市文明行为促进条例](原文/淄博市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1058447154de) | 待核 | [原文第 41 行](原文/淄博市文明行为促进条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L33) |
