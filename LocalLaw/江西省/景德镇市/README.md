# 景德镇市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 469 / 469 个可计条号，其中 457 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [“景德镇制”陶瓷保护条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a)

2023年11月23日通过，2024年3月26日江西省人大常委会批准，2024年4月3日公布，2024年5月1日施行。

> 第十五条（节录）
> 陶瓷生产主体申请使用“景德镇制”地理标志证明商标的，应当同时申请使用“景德镇制”陶瓷专用标识。

[第 15 条 · 第三款（节录） · 查看 Lean 形式化](“景德镇制”陶瓷保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定申请人为本条例所涉陶瓷生产主体。记录同一次提交是否包含两项使用申请。
只核对是否同时申请，申请资格、手续及许可结果另行审查。 -/
structure Filing where
  requestsCertificationMark : Bool
  requestsSpecialLabel : Bool

def MeetsConcurrentApplicationRequirement (filing : Filing) : Prop :=
  filing.requestsCertificationMark = true → filing.requestsSpecialLabel = true

theorem trademark_application_requires_concurrent_label_application
    (filing : Filing) (h : filing.requestsCertificationMark = true) :
    MeetsConcurrentApplicationRequirement filing ↔ filing.requestsSpecialLabel = true := by
  simp [MeetsConcurrentApplicationRequirement, h]

example : MeetsConcurrentApplicationRequirement ⟨true, true⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : ¬ MeetsConcurrentApplicationRequirement ⟨true, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : MeetsConcurrentApplicationRequirement ⟨false, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
```

</details>

### [景德镇市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644)

索引公布日 2021-04-13，施行日 2021-05-01。

> 第三十二条　禁止下列行为:
> 1.  擅自占压地下管线及其养护管理通道进行建设活动;
> 2.  损坏或者擅自占用、挪移、接驳地下管线;
> （三）损坏或者擅自覆盖、涂改、拆除、移动地下管线的安全保护警示标志;
> （四）堆放、排放易燃、易爆、有腐蚀性的物质影响地下管线安全;
> （五）擅自向管沟、井室内倾倒垃圾、排放污水;
> （六）其他危及地下管线安全、妨碍地下管线正常使用的行为。

[第 32 条 · 第一项、第五项 · 查看 Lean 形式化](景德镇市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项、第五项。按第一项识别擅自占压地下管线或其养护管理通道进行的建设活动，按第五项识别擅自向管沟或井室倾倒垃圾、排放污水。 -/
def prohibitedConstructionOrDisposal
    (constructionAuthorized disposalAuthorized construction
     occupiesPipeline occupiesMaintenancePassage inTrench inChamber
     dumpsGarbage dischargesSewage : Bool) : Bool :=
  (!constructionAuthorized && construction &&
    (occupiesPipeline || occupiesMaintenancePassage)) ||
  (!disposalAuthorized && (inTrench || inChamber) &&
    (dumpsGarbage || dischargesSewage))

theorem unauthorizedConstructionOrDisposal
    (construction occupiesPipeline occupiesMaintenancePassage inTrench
     inChamber dumpsGarbage dischargesSewage : Bool) :
    prohibitedConstructionOrDisposal false false construction occupiesPipeline
      occupiesMaintenancePassage inTrench inChamber dumpsGarbage dischargesSewage =
    ((construction && (occupiesPipeline || occupiesMaintenancePassage)) ||
      ((inTrench || inChamber) && (dumpsGarbage || dischargesSewage))) := by
  rfl

example : prohibitedConstructionOrDisposal
    false true true false true false false false false = true := by decide
example : prohibitedConstructionOrDisposal
    true false false false false false true false true = true := by decide
example : prohibitedConstructionOrDisposal
    true true true true false true false true false = false := by decide
example : prohibitedConstructionOrDisposal
    false false false true false false false false true = false := by decide
```

</details>

### [景德镇市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6)

索引公布日 2024-08-05，施行日 2024-12-01。

> 第八条　辖区责任包括下列内容：
> （一）保持市容整洁，无违反规定实施搭建、停车、设摊、张贴、涂写、刻画、吊挂、堆放等行为；
> （二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
> （三）保持绿地整洁，无污物杂物；
> （四）保持水域水体清洁，水面无漂浮物聚集；
> （五）按照规定设置环境卫生设施，并保持其整洁、完好；
> （六）本条例规定的其他市容和环境卫生责任。

[第 8 条 · 责任区绿地和水域保洁 · 查看 Lean 形式化](景德镇市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区绿地和水域保洁。绿地应无污物杂物，水域应保持清洁且水面无漂浮物聚集。 -/
def greenAndWaterAreaDuties (greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation : Bool) : Bool :=
  greenAreasFreeOfDebris && waterCleanWithoutFloatingAccumulation

theorem greenAndWaterAreaDutiesRequiresBoth (greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation : Bool)
    (h : greenAndWaterAreaDuties greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation = true) : greenAreasFreeOfDebris = true ∧ waterCleanWithoutFloatingAccumulation = true := by
  exact Bool.and_eq_true_iff.mp h

example : greenAndWaterAreaDuties true true = true := by decide
example : greenAndWaterAreaDuties true false = false := by decide
```

</details>

> 第三十五条　从事生活垃圾分类收集、运输的单位，应当执行行业规范和操作规程，并遵守下列规定：
> （一）配备符合要求的专用运输工具和人员，运输工具按照国家和本省有关规定保持密闭、整洁、完好，有符合国家标准的标志；
> （二）不得将已分类投放的生活垃圾混合收集、运输；
> （三）按照规定的时间、路线和要求将分类后的生活垃圾运送至指定的场所，保持生活垃圾收集设施和周边环境干净整洁，运输过程中不得随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液；
> （四）向社会公开服务电话，按照约定时间或者采取预约方式收集可回收物和有害垃圾，每天定时收集、运输厨余垃圾和其他垃圾，做到日产日清；
> （五）建立健全台账管理制度，记录生活垃圾来源、类别、数量和去向等信息；
> （六）制定生活垃圾污染突发事件应急预案，应对设施故障、事故等突发事件，并按照国家和本省有关规定及时向所在地人民政府或者有关部门报备；
> （七）从事有害垃圾经营活动的，应当具有危险废物经营许可证，法律、行政法规另有规定的除外。

[第 35 条 · 第四、五项公开与台账程序 · 查看 Lean 形式化](景德镇市市容和环境卫生管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四、五项公开与台账程序。分类收集运输单位应公开服务电话，建立台账记录垃圾来源、类别、数量和去向。 -/
def wasteOperatorDisclosureAndRecords (publicServicePhone ledgerWithSourceCategoryQuantityDestination : Bool) : Bool :=
  publicServicePhone && ledgerWithSourceCategoryQuantityDestination

theorem wasteOperatorDisclosureAndRecordsRequiresBoth (publicServicePhone ledgerWithSourceCategoryQuantityDestination : Bool)
    (h : wasteOperatorDisclosureAndRecords publicServicePhone ledgerWithSourceCategoryQuantityDestination = true) : publicServicePhone = true ∧ ledgerWithSourceCategoryQuantityDestination = true := by
  exact Bool.and_eq_true_iff.mp h

example : wasteOperatorDisclosureAndRecords true true = true := by decide
example : wasteOperatorDisclosureAndRecords true false = false := by decide
```

</details>

### [景德镇市御窑厂遗址保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42)

索引公布日 2018-04-10，施行日 2018-05-01。

> 第七条　御窑厂遗址按照依法公布的景德镇市御窑厂遗址保护规划划定的保护范围和建设控制地带，实行分层次保护。
> 保护范围四至边界为：东至中华北路道路东侧线及迎祥弄、湖口弄一线，南至珠山中路道路南侧线，西至中山北路道路西侧线，北至斗富弄道路北侧线。
> 建设控制地带四至边界为：东至胜利路北段、抚州弄一线，南至珠山中路道路南侧线以南35米麻石弄一线，西至昌江西侧沿江西路东侧一线，北至浮桥、中渡口、莲社北路一线。

[第 7 条 · 保护范围和建设控制地带的分层保护 · 查看 Lean 形式化](景德镇市御窑厂遗址保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围和建设控制地带的分层保护。分层保护按照依法公布的保护规划划定保护范围和建设控制地带。 -/
def publishedPlanLayers (protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan : Bool) : Bool :=
  protectionAreaFromPublishedPlan && constructionControlAreaFromPublishedPlan

theorem publishedPlanLayersRequiresBoth (protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan : Bool)
    (h : publishedPlanLayers protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan = true) : protectionAreaFromPublishedPlan = true ∧ constructionControlAreaFromPublishedPlan = true := by
  exact Bool.and_eq_true_iff.mp h

example : publishedPlanLayers true true = true := by decide
example : publishedPlanLayers true false = false := by decide
```

</details>

> 第十三条　任何单位和个人不得擅自修改、变更已经批准的御窑厂遗址保护规划以及御窑厂遗址保护方案，确需调整或者变更，应当按照原批准程序报批。

[第 13 条 · 已批准规划与方案的变更程序 · 查看 Lean 形式化](景德镇市御窑厂遗址保护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准规划与方案的变更程序。确需变更已批准的规划或方案时，按原批准程序报批。 -/
inductive PlanChangeProcedure where
  | applies
  | outsideClause
  deriving DecidableEq

def originalApprovalProcedure (changeToApprovedPlanOrSchemeNeeded : Bool) : PlanChangeProcedure :=
  if changeToApprovedPlanOrSchemeNeeded then .applies else .outsideClause

theorem originalApprovalProcedureWhenTriggered : originalApprovalProcedure true = .applies := rfl

example : originalApprovalProcedure true = .applies := by decide
example : originalApprovalProcedure false = .outsideClause := by decide
```

</details>

> 第二十五条　在御窑厂遗址保护范围内不得进行与遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行下列建设工程或者作业的，按照法定程序报批，有关部门在审批时应当事先征求御窑厂遗址保护管理机构的意见：
> （一）新建、改建、扩建保护文物的建设工程；
> （二）新设、改造通信、供水、供电、供气、排污等管线；
> （三）其他符合相关法律法规要求的建设工程或者作业。

[第 25 条 · 特殊情况下项目报批部分 · 查看 Lean 形式化](景德镇市御窑厂遗址保护管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况下项目报批部分。条文所列特殊情况项目须依法报批，审批部门应事先征求遗址保护管理机构意见。 -/
def exceptionalProjectApproval (statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval : Bool) : Bool :=
  statutoryApprovalSubmission && heritageAuthorityConsultedBeforeApproval

theorem exceptionalProjectApprovalRequiresBoth (statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval : Bool)
    (h : exceptionalProjectApproval statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval = true) : statutoryApprovalSubmission = true ∧ heritageAuthorityConsultedBeforeApproval = true := by
  exact Bool.and_eq_true_iff.mp h

example : exceptionalProjectApproval true true = true := by decide
example : exceptionalProjectApproval true false = false := by decide
```

</details>

> 第三十七条　御窑厂遗址保护范围以及建设控制地带的四至边界因考古发现等原因依法调整时，以调整后的御窑厂遗址保护规划为准。

[第 37 条 · 四至边界依法调整后的规划适用 · 查看 Lean 形式化](景德镇市御窑厂遗址保护管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四至边界依法调整后的规划适用。保护范围或建设控制地带四至依法调整时，以调整后保护规划为准。 -/
inductive AdjustedPlanRule where
  | applies
  | outsideClause
  deriving DecidableEq

def adjustedPlanControls (boundariesLawfullyAdjusted : Bool) : AdjustedPlanRule :=
  if boundariesLawfullyAdjusted then .applies else .outsideClause

theorem adjustedPlanControlsWhenTriggered : adjustedPlanControls true = .applies := rfl

example : adjustedPlanControls true = .applies := by decide
example : adjustedPlanControls false = .outsideClause := by decide
```

</details>

### [景德镇市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295)

索引公布日 2019-10-14，施行日 2020-01-01。

> 第一条　为了加强烟花爆竹燃放安全管理，减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境与权益 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境与权益。立法目的同时涵盖减少环境污染和保障公共、人身、财产安全。 -/
def statedPublicPurposes (pollutionReduction publicPersonalPropertySafety : Bool) : Bool :=
  pollutionReduction && publicPersonalPropertySafety

theorem statedPublicPurposesRequiresBoth (pollutionReduction publicPersonalPropertySafety : Bool)
    (h : statedPublicPurposes pollutionReduction publicPersonalPropertySafety = true) : pollutionReduction = true ∧ publicPersonalPropertySafety = true := by
  exact Bool.and_eq_true_iff.mp h

example : statedPublicPurposes true true = true := by decide
example : statedPublicPurposes true false = false := by decide
```

</details>

> 第二条　本市行政区域内烟花爆竹燃放管理适用本条例。
> 市、县（市、区）人民政府应当根据本行政区域的实际情况依法确定禁止燃放烟花爆竹的区域，并向社会公布。

[第 2 条 · 第二款禁放区域行政决定 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款禁放区域行政决定。市、县（市、区）政府依法确定禁放区域，并向社会公布。 -/
def zoneDesignationSteps (lawfulDesignation publicAnnouncement : Bool) : Bool :=
  lawfulDesignation && publicAnnouncement

theorem zoneDesignationStepsRequiresBoth (lawfulDesignation publicAnnouncement : Bool)
    (h : zoneDesignationSteps lawfulDesignation publicAnnouncement = true) : lawfulDesignation = true ∧ publicAnnouncement = true := by
  exact Bool.and_eq_true_iff.mp h

example : zoneDesignationSteps true true = true := by decide
example : zoneDesignationSteps true false = false := by decide
```

</details>

> 第三条　下列地点，禁止燃放烟花爆竹：
> （一）文物保护、保存单位和自然保护区；
> （二）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （三）加油站、液化石油站、煤气站及粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用单位；
> （四）输变电设施安全保护区内和架空通讯线路附近；
> （五）国家机关、医疗机构、幼儿园、学校、敬老院；
> （六）工厂、矿山内严禁烟火的场所，山林、绿地等重点防火区；
> （七）公园、商场、集贸市场、公共娱乐场所等人员密集的场所；
> （八）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的地点及周边具体范围，由市、县（市、区）人民政府设置明显的禁止燃放烟花爆竹警示标志，任何单位和个人不得擅自移动、损毁。

[第 3 条 · 第二款警示标志设置责任 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款警示标志设置责任。禁放地点及周边具体范围由市、县（市、区）政府设置明显警示标志。 -/
inductive SignDuty where
  | applies
  | outsideClause
  deriving DecidableEq

def governmentSignDuty (withinDesignatedSignScope : Bool) : SignDuty :=
  if withinDesignatedSignScope then .applies else .outsideClause

theorem governmentSignDutyWhenTriggered : governmentSignDuty true = .applies := rfl

example : governmentSignDuty true = .applies := by decide
example : governmentSignDuty false = .outsideClause := by decide
```

</details>

> 第五条　市、县（市、区）人民政府负责本行政区域内烟花爆竹燃放管理工作，建立工作协调机制，督促有关部门履行监督管理职责。

[第 5 条 · 市县政府协调与督促职责 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府协调与督促职责。市、县（市、区）政府建立工作协调机制，督促有关部门履责。 -/
def governmentCoordinationDuties (coordinationMechanism departmentOversight : Bool) : Bool :=
  coordinationMechanism && departmentOversight

theorem governmentCoordinationDutiesRequiresBoth (coordinationMechanism departmentOversight : Bool)
    (h : governmentCoordinationDuties coordinationMechanism departmentOversight = true) : coordinationMechanism = true ∧ departmentOversight = true := by
  exact Bool.and_eq_true_iff.mp h

example : governmentCoordinationDuties true true = true := by decide
example : governmentCoordinationDuties true false = false := by decide
```

</details>

> 第七条　各级人民政府及其有关部门和街道办事处、居（村）民委员会应当开展禁止燃放烟花爆竹的宣传教育活动。
> 广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的宣传工作。
> 学校应当对学生进行依法、文明、安全燃放烟花爆竹的教育。
> 监护人应当对被监护人燃放烟花爆竹的行为进行教育和管理。

[第 7 条 · 学校与监护人教育职责 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与监护人教育职责。学校承担学生教育职责，监护人承担被监护人燃放行为的教育和管理职责。 -/
def studentAndGuardianDuties (schoolEducation guardianEducationAndManagement : Bool) : Bool :=
  schoolEducation && guardianEducationAndManagement

theorem studentAndGuardianDutiesRequiresBoth (schoolEducation guardianEducationAndManagement : Bool)
    (h : studentAndGuardianDuties schoolEducation guardianEducationAndManagement = true) : schoolEducation = true ∧ guardianEducationAndManagement = true := by
  exact Bool.and_eq_true_iff.mp h

example : studentAndGuardianDuties true true = true := by decide
example : studentAndGuardianDuties true false = false := by decide
```

</details>

> 第十二条　违反本条例规定，在禁止燃放烟花爆竹的区域非法销售烟花爆竹的，依照国务院《烟花爆竹安全管理条例》的有关规定予以处罚。

[第 12 条 · 处罚依据转引 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据转引。对禁放区域内的非法销售，适用国务院条例有关处罚规定。 -/
inductive PenaltyReferral where
  | applies
  | outsideClause
  deriving DecidableEq

def stateCouncilPenaltyReferral (illegalSaleInProhibitedArea : Bool) : PenaltyReferral :=
  if illegalSaleInProhibitedArea then .applies else .outsideClause

theorem stateCouncilPenaltyReferralWhenTriggered : stateCouncilPenaltyReferral true = .applies := rfl

example : stateCouncilPenaltyReferral true = .applies := by decide
example : stateCouncilPenaltyReferral false = .outsideClause := by decide
```

</details>

> 第十四条　违反本条例规定，企业被处罚的，处罚记录录入企业信用信息公示系统。

[第 14 条 · 企业信用记录程序 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业信用记录程序。企业因违反本条例受到处罚时，其处罚记录录入企业信用信息公示系统。 -/
inductive CreditRecordDuty where
  | applies
  | outsideClause
  deriving DecidableEq

def enterpriseCreditRecord (enterprisePenalizedUnderOrdinance : Bool) : CreditRecordDuty :=
  if enterprisePenalizedUnderOrdinance then .applies else .outsideClause

theorem enterpriseCreditRecordWhenTriggered : enterpriseCreditRecord true = .applies := rfl

example : enterpriseCreditRecord true = .applies := by decide
example : enterpriseCreditRecord false = .outsideClause := by decide
```

</details>

> 第十五条　市、县（市、区）人民政府及其有关部门在烟花爆竹燃放管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 15 条 · 违法履职的直接责任人员 · 查看 Lean 形式化](景德镇市烟花爆竹燃放管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法履职的直接责任人员。符合条文所列违法履职情形时，对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def directPersonnelDiscipline (responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined : Bool) : Bool :=
  responsibleSupervisorsDisciplined && otherDirectPersonnelDisciplined

theorem directPersonnelDisciplineRequiresBoth (responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined : Bool)
    (h : directPersonnelDiscipline responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined = true) : responsibleSupervisorsDisciplined = true ∧ otherDirectPersonnelDisciplined = true := by
  exact Bool.and_eq_true_iff.mp h

example : directPersonnelDiscipline true true = true := by decide
example : directPersonnelDiscipline true false = false := by decide
```

</details>

### [景德镇市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e)

国家库快照版本 4028abcc6127779301612813a9f6543e。

> 第十条　向市人民代表大会及其常务委员会提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。修改法规的，还应当提交修改前后的对照文本。法规草案的说明应当包括制定或者修改法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况。
> 2.  市人民代表大会立法程序

[第 10 条 · 向市人民代表大会或其常务委员会提出法规案的随附材料 · 查看 Lean 形式化](景德镇市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市人民代表大会或其常务委员会提出法规案的随附材料。草案、说明和必要参阅资料均须提供，修改案还须提交修改前后对照文本。 -/
def filingMaterialsComplete (amending draft explanation references comparison : Bool) : Bool :=
  draft && explanation && references && (!amending || comparison)

theorem amendment_needs_comparison (draft explanation references : Bool) :
    filingMaterialsComplete true draft explanation references false = false := by
  cases draft <;> cases explanation <;> cases references <;> decide

example : filingMaterialsComplete false true true true false = true := by decide
example : filingMaterialsComplete true true true true false = false := by decide
```

</details>

> 第四十五条　常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当拟订法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。

[第 45 条 · 法规解释要求经审查后的草案和议程决定 · 查看 Lean 形式化](景德镇市立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释要求经审查后的草案和议程决定。法制工作机构审查后认为有必要作出解释的，应拟订草案，并由主任会议决定列入议程。 -/
def interpretationStepsComplete (needed draft agendaDecision : Bool) : Bool :=
  !needed || (draft && agendaDecision)

theorem necessary_interpretation_needs_draft (agendaDecision : Bool) :
    interpretationStepsComplete true false agendaDecision = false := by
  cases agendaDecision <;> decide

example : interpretationStepsComplete true true true = true := by decide
example : interpretationStepsComplete true true false = false := by decide
```

</details>

> 第五十八条　法规根据内容需要，可以分章、节、条、款、项、目。章、节、条的序号用中文数字依次表述，款不编序号，项的序号用中文数字加括号依次表述，目的序号用阿拉伯数字依次表述。
> 法规标题的题注应当载明制定机关、通过日期。经过修改的法规，应当依次载明修改机关、修改日期。
> 6.  附则

[第 58 条 · 法规标题题注中的机关和日期 · 查看 Lean 形式化](景德镇市立法条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规标题题注中的机关和日期。题注须记载制定机关和通过日期，修改后还须按顺序记载历次修改机关和日期。 -/
def captionComplete (amended adoptingBody adoptionDate orderedRevisionRecord : Bool) : Bool :=
  adoptingBody && adoptionDate && (!amended || orderedRevisionRecord)

theorem amended_caption_needs_revision_record (adoptingBody adoptionDate : Bool) :
    captionComplete true adoptingBody adoptionDate false = false := by
  cases adoptingBody <;> cases adoptionDate <;> decide

example : captionComplete false true true false = true := by decide
example : captionComplete true true true false = false := by decide
```

</details>

### [景德镇市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第十五条　经国家机动车产品主管部门许可生产的机动车、符合国家标准的电动自行车应当依法注册登记、悬挂正式号牌。禁止任何单位、个人以任何形式对未经国家机动车产品主管部门许可生产的机动车、不符合国家标准的电动自行车进行注册登记。
> 驾驶未依法注册登记的车辆上道路行驶时，因道路交通违法行为被查获或者发生道路交通事故的，公安机关交通管理部门应当对车辆的类型先行认定，再依法进行处理。

[第 15 条 · 未依法登记的车辆上道路行驶后被查获或发生事故的处理顺序 · 查看 Lean 形式化](景德镇市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未依法登记的车辆上道路行驶后被查获或发生事故的处理顺序。车辆未依法登记而上道路行驶，且因道路交通违法行为被查获或者发生道路交通事故的，应先认定车辆类型，再依法处理。 -/
def priorClassificationRequired (registered onRoad caughtForViolation crash : Bool) : Bool :=
  !registered && onRoad && (caughtForViolation || crash)

theorem crash_triggers_prior_classification (caughtForViolation : Bool) :
    priorClassificationRequired false true caughtForViolation true = true := by
  cases caughtForViolation <;> decide

example : priorClassificationRequired false true false true = true := by decide
example : priorClassificationRequired true true true true = false := by decide
```

</details>

> 第二十六条　发生一次死亡一人以上道路交通事故的，公安机关交通管理部门应当依法调查处理，并根据需要组织开展深度调查，分析事故原因，查找安全隐患和管理漏洞，提出针对性的意见和建议；对造成其他严重后果或者存在严重安全问题的道路交通事故，可以组织开展深度调查。深度调查报告应当报同级人民政府。
> 对深度调查发现的问题，有关地方人民政府和部门应当开展督办整改。

[第 26 条 · 道路交通事故的深度调查 · 查看 Lean 形式化](景德镇市道路交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路交通事故的深度调查。单次死亡至少一人的事故在有需要时应组织深度调查；造成其他严重后果或者存在严重安全问题时，条文允许组织深度调查。 -/
def deepInquiryRequired (deaths : Nat) (needed : Bool) : Prop :=
  1 ≤ deaths ∧ needed = true

theorem fatal_crash_with_need_requires_deep_inquiry (additionalDeaths : Nat) (needed : Bool)
    (h : needed = true) : deepInquiryRequired (additionalDeaths + 1) needed :=
  ⟨Nat.succ_le_succ (Nat.zero_le additionalDeaths), h⟩

example : deepInquiryRequired 1 true := by unfold deepInquiryRequired; decide
example : ¬ deepInquiryRequired 1 false := by unfold deepInquiryRequired; decide
```

</details>

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [景德镇市陶瓷文化传承创新条例](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d)

索引公布日 2021-10-12，施行日 2022-01-01。

> 第二十四条　市、县（市、区）人民政府应当在土地储备或者开发利用时，对于可能存在文物遗存的土地，在依法完成考古调查、勘探、发掘前不得入库或者开发利用。

[第 24 条 · 土地储备或开发利用中可能存在文物遗存的土地 · 查看 Lean 形式化](景德镇市陶瓷文化传承创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地储备或开发利用中可能存在文物遗存的土地。可能存在文物遗存的土地，在依法完成考古调查、勘探、发掘前不得入库或者开发利用。 -/
inductive LandAction where
  | other
  | enterReserve
  | develop

def landActionProhibited (action : LandAction) (possibleRelics archaeologyComplete : Bool) : Bool :=
  match action with
  | .other => false
  | .enterReserve | .develop => possibleRelics && !archaeologyComplete

theorem possible_relics_block_both_land_actions (archaeologyComplete : Bool) :
    landActionProhibited .enterReserve true archaeologyComplete = !archaeologyComplete ∧
    landActionProhibited .develop true archaeologyComplete = !archaeologyComplete := by
  cases archaeologyComplete <;> decide

example : landActionProhibited .enterReserve true false = true := by decide
example : landActionProhibited .develop true true = false := by decide
```

</details>

### [景德镇市高岭-瑶里风景名胜区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99)

索引公布日 2019-08-21，施行日 2019-11-01。

> 第五条　景德镇市高岭-瑶里风景名胜区管理委员会（以下简称风景名胜区管委会）为市人民政府的派出机构，负责风景名胜区的保护、利用和统一管理工作。

[第 5 条 · 管委会的机构性质与职责 · 查看 Lean 形式化](景德镇市高岭-瑶里风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会的机构性质与职责。管委会为市政府派出机构，承担保护、利用和统一管理职责。 -/
def committeeMandate (municipalDispatchedBody protectionUseUnifiedManagement : Bool) : Bool :=
  municipalDispatchedBody && protectionUseUnifiedManagement

theorem committeeMandateRequiresBoth (municipalDispatchedBody protectionUseUnifiedManagement : Bool)
    (h : committeeMandate municipalDispatchedBody protectionUseUnifiedManagement = true) : municipalDispatchedBody = true ∧ protectionUseUnifiedManagement = true := by
  exact Bool.and_eq_true_iff.mp h

example : committeeMandate true true = true := by decide
example : committeeMandate true false = false := by decide
```

</details>

> 第三十五条　风景名胜区的门票收入和风景名胜资源有偿使用费，实行收支两条线管理。
> 风景名胜区的门票收入和风景名胜资源有偿使用费，应当专门用于风景名胜资源的保护和管理以及风景名胜区内财产的所有权人、使用权人损失的补偿。

[第 35 条 · 景区两类收入管理 · 查看 Lean 形式化](景德镇市高岭-瑶里风景名胜区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区两类收入管理。门票收入和资源有偿使用费实行收支两条线管理，并专用于条文规定的管理、保护和损失补偿。 -/
def scenicRevenueControls (separateReceiptsAndSpending earmarkedUses : Bool) : Bool :=
  separateReceiptsAndSpending && earmarkedUses

theorem scenicRevenueControlsRequiresBoth (separateReceiptsAndSpending earmarkedUses : Bool)
    (h : scenicRevenueControls separateReceiptsAndSpending earmarkedUses = true) : separateReceiptsAndSpending = true ∧ earmarkedUses = true := by
  exact Bool.and_eq_true_iff.mp h

example : scenicRevenueControls true true = true := by decide
example : scenicRevenueControls true false = false := by decide
```

</details>

> 第四十条　违反本条例第十四条第二款、第三款规定的，由有关主管部门按照《中华人民共和国森林法》《江西省古树名木保护条例》等相关法律、法规的规定进行处罚。

[第 40 条 · 处罚机关与依据 · 查看 Lean 形式化](景德镇市高岭-瑶里风景名胜区条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关与依据。违反第十四条第二款或第三款时，由有关主管部门按条文援引的相关法律法规处罚。 -/
inductive ScenicPenaltyReferral where
  | applies
  | outsideClause
  deriving DecidableEq

def competentAuthorityPenalty (violatesArticle14Paragraph2Or3 : Bool) : ScenicPenaltyReferral :=
  if violatesArticle14Paragraph2Or3 then .applies else .outsideClause

theorem competentAuthorityPenaltyWhenTriggered : competentAuthorityPenalty true = .applies := rfl

example : competentAuthorityPenalty true = .applies := by decide
example : competentAuthorityPenalty false = .outsideClause := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [“景德镇制”陶瓷保护条例](原文/“景德镇制”陶瓷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 机构身份与职责记录](条文补录14803.lean#L10) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 义务](行为规范001.lean#L28) · [15](“景德镇制”陶瓷保护条例.lean#L13) · [第 16 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 17 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 18 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 19 条 · 列举情形之一](条文补录301.lean#L30) · [第 20 条 · 任一情形](条文补录001.lean#L14) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 22 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 23 条 · 罚款上限](条文补录101.lean#L13) · [第 24 条 · 罚款区间](条文补录001.lean#L30) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L44) |
| [景德镇市城市地下管线管理条例](原文/景德镇市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644) | 57 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L35) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L39) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 普遍禁止](条文补录701.lean#L14) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L43) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 工作日数余量](条文补录001.lean#L57) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 办理程度核对](条文补录2501.lean#L13) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 21 条 · 分项义务](条文补录301.lean#L51) · [第 22 条 · 分项义务](条文补录301.lean#L73) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 并列行为核对](条文补录2301.lean#L12) · [第 26 条 · 日数余量](条文补录001.lean#L71) · [第 27 条 · 条件禁止](条文补录401.lean#L54) · [第 28 条 · 义务](行为规范001.lean#L51) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L55) · [第 31 条 · 义务](行为规范001.lean#L59) · [32](景德镇市城市地下管线管理条例.lean#L11) · [第 33 条 · 县级以上职责](条文补录701.lean#L27) · [第 34 条 · 义务](行为规范001.lean#L63) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 阶段义务](条文补录501.lean#L28) · [第 37 条 · 条件许可行为](条文补录901.lean#L12) · [第 38 条 · 分项义务](条文补录301.lean#L96) · [第 39 条 · 清单义务适用](条文补录2001.lean#L13) · [第 40 条 · 制定编制主体](条文补录2201.lean#L12) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 42 条 · 禁止行为](条文补录001.lean#L84) · [第 43 条 · 并列义务](条文补录401.lean#L67) · [第 44 条 · 日数余量](条文补录001.lean#L100) · [第 45 条 · 义务](行为规范001.lean#L67) · [第 46 条 · 条件义务](条文补录401.lean#L80) · [第 47 条 · 责令事项核对](条文补录2601.lean#L12) · [第 48 条 · 罚款区间](条文补录001.lean#L117) · [第 49 条 · 罚款区间](条文补录001.lean#L130) · [第 50 条 · 责令事项核对](条文补录2601.lean#L26) · [第 51 条 · 罚款区间](条文补录001.lean#L143) · [第 52 条 · 同版引款前件](条文补录10201.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L156) · [第 54 条 · 罚款区间](条文补录001.lean#L169) · [第 55 条 · 罚款区间](条文补录001.lean#L182) · [第 56 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 57 条 · 何时开始施行](条文补录001.lean#L195) |
| [景德镇市市容和环境卫生管理条例](原文/景德镇市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L119) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L26) · [第 6 条 · 主体许可行为](条文补录901.lean#L25) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [8](景德镇市市容和环境卫生管理条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 主体许可行为](条文补录901.lean#L38) · [第 11 条 · 分项义务](条文补录301.lean#L135) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 分项义务](条文补录301.lean#L155) · [第 14 条 · 分项义务](条文补录301.lean#L174) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 会同办理](条文补录1201.lean#L26) · [第 19 条 · 分项义务](条文补录301.lean#L195) · [第 20 条 · 禁止行为](条文补录001.lean#L263) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 22 条 · 周期办理](条文补录1201.lean#L39) · [第 23 条 · 及时办理](条文补录1201.lean#L52) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 25 条 · 禁止行为](条文补录001.lean#L282) · [第 26 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L74) · [第 28 条 · 层级权限核对](条文补录4701.lean#L13) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 30 条 · 清单义务适用](条文补录2001.lean#L27) · [第 31 条 · 决定审批主体](条文补录2201.lean#L25) · [第 32 条 · 分项义务](条文补录301.lean#L214) · [第 33 条 · 直接负责事项](条文补录801.lean#L71) · [第 34 条 · 及时办理](条文补录1201.lean#L65) · [35](景德镇市市容和环境卫生管理条例.lean#L32) · [第 36 条 · 分项义务](条文补录301.lean#L236) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 39 条 · 分项义务](条文补录301.lean#L256) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 42 条 · 鼓励事项](条文补录1501.lean#L40) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 44 条 · 并列行为核对](条文补录2301.lean#L54) · [第 45 条 · 罚款区间](条文补录001.lean#L302) · [第 46 条 · 罚款区间](条文补录001.lean#L315) · [第 47 条 · 罚款区间](条文补录001.lean#L328) · [第 48 条 · 罚款区间](数值规则.lean#L24) · [第 49 条 · 罚款区间](条文补录001.lean#L347) · [第 50 条 · 罚款区间](条文补录001.lean#L363) · [第 51 条 · 罚款区间](条文补录001.lean#L381) · [第 52 条 · 罚款区间](条文补录001.lean#L396) · [第 53 条 · 罚款区间](条文补录001.lean#L413) · [第 54 条 · 罚款区间](条文补录001.lean#L433) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 57 条 · 决定审批主体](条文补录2201.lean#L38) · [第 58 条 · 何时开始施行](条文补录001.lean#L446) |
| [景德镇市御窑厂遗址保护管理条例](原文/景德镇市御窑厂遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 义务](行为规范001.lean#L81) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [7](景德镇市御窑厂遗址保护管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L85) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 组织活动](条文补录1701.lean#L25) · [第 12 条 · 听取职责核对](条文补录2801.lean#L13) · [13](景德镇市御窑厂遗址保护管理条例.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L97) · [第 16 条 · 立即办理](条文补录1201.lean#L78) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 18 条 · 工作日数余量](条文补录001.lean#L459) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L101) · [第 21 条 · 禁止行为](条文补录001.lean#L472) · [第 22 条 · 义务](行为规范001.lean#L105) · [第 23 条 · 义务](行为规范001.lean#L109) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [25](景德镇市御窑厂遗址保护管理条例.lean#L46) · [第 26 条 · 规划方案核对](条文补录1401.lean#L39) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L113) · [第 29 条 · 规划方案核对](条文补录1401.lean#L52) · [第 30 条 · 并列行为核对](条文补录2301.lean#L68) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 32 条 · 罚款上限](条文补录101.lean#L24) · [第 33 条 · 罚款区间](条文补录001.lean#L491) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L504) · [第 36 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [37](景德镇市御窑厂遗址保护管理条例.lean#L64) · [第 38 条 · 何时开始施行](条文补录001.lean#L517) |
| [景德镇市烟花爆竹燃放管理条例](原文/景德镇市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295) | 17 | [1](景德镇市烟花爆竹燃放管理条例.lean#L11) · [2](景德镇市烟花爆竹燃放管理条例.lean#L26) · [3](景德镇市烟花爆竹燃放管理条例.lean#L42) · [第 4 条 · 分句条件义务](条文补录601.lean#L66) · [5](景德镇市烟花爆竹燃放管理条例.lean#L69) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [7](景德镇市烟花爆竹燃放管理条例.lean#L84) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 9 条 · 日数余量](条文补录001.lean#L684) · [第 10 条 · 分句条件义务](条文补录601.lean#L92) · [第 11 条 · 罚款区间](数值规则.lean#L50) · [12](景德镇市烟花爆竹燃放管理条例.lean#L102) · [第 13 条 · 罚款区间](条文补录001.lean#L699) · [14](景德镇市烟花爆竹燃放管理条例.lean#L120) · [15](景德镇市烟花爆竹燃放管理条例.lean#L138) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 17 条 · 何时开始施行](条文补录001.lean#L712) |
| [景德镇市立法条例](原文/景德镇市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 机关边界与适用事项比对](条文补录14205.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 6 条 · 办理程度核对](条文补录2501.lean#L78) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 8 条 · 直接负责事项](条文补录801.lean#L116) · [第 9 条 · 行动时效性核对](条文补录2501.lean#L91) · [10](景德镇市立法条例.lean#L11) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L39) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 28 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 报告报送要求](条文补录2401.lean#L11) · [第 33 条 · 数量下限](条文补录101.lean#L35) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L46) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录14801.lean#L12) · [第 39 条 · 期限余量](数值规则.lean#L63) · [第 40 条 · 登记备案要求](条文补录2401.lean#L24) · [第 41 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 42 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [45](景德镇市立法条例.lean#L27) · [第 46 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L61) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 义务](行为规范001.lean#L150) · [第 50 条 · 适用语境与行使权利](条文补录14206.lean#L11) · [第 51 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 52 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 54 条 · 条件义务](条文补录401.lean#L145) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 56 条 · 主体许可行为](条文补录901.lean#L64) · [第 57 条 · 条件履责分支核对](条文补录3701.lean#L54) · [58](景德镇市立法条例.lean#L42) · [第 59 条 · 何时开始施行](条文补录14202.lean#L14) |
| [景德镇市道路交通安全管理条例](原文/景德镇市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 11 条 · 并列三项任务](条文补录1101.lean#L65) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [15](景德镇市道路交通安全管理条例.lean#L11) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 17 条 · 数量上限](条文补录101.lean#L76) · [第 18 条 · 分项义务](条文补录301.lean#L312) · [第 19 条 · 分项义务](条文补录301.lean#L335) · [第 20 条 · 主体许可行为](条文补录901.lean#L77) · [第 21 条 · 组织活动](条文补录1701.lean#L51) · [第 22 条 · 标准规范核对](条文补录1401.lean#L78) · [第 23 条 · 义务](行为规范001.lean#L157) · [第 24 条 · 义务](行为规范001.lean#L161) · [第 25 条 · 并列三项任务](条文补录1101.lean#L78) · [26](景德镇市道路交通安全管理条例.lean#L27) · [第 27 条 · 罚款区间](条文补录001.lean#L772) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 30 条 · 罚款区间](条文补录001.lean#L787) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [33](施行日期.lean#L1) |
| [景德镇市陶瓷文化传承创新条例](原文/景德镇市陶瓷文化传承创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L358) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 会同办理](条文补录1201.lean#L91) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L168) · [第 10 条 · 鼓励事项](条文补录1501.lean#L82) · [第 11 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L172) · [第 17 条 · 鼓励事项](条文补录1501.lean#L96) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 19 条 · 会同办理](条文补录1201.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L176) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 并列行为核对](条文补录2301.lean#L82) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [24](景德镇市陶瓷文化传承创新条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 义务](行为规范001.lean#L180) · [第 27 条 · 层级履行核对](条文补录4701.lean#L43) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 29 条 · 并列三项任务](条文补录1101.lean#L104) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 加强工作](条文补录1701.lean#L77) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 34 条 · 并列两项任务](条文补录1101.lean#L117) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 37 条 · 制定文件](条文补录1601.lean#L90) · [第 38 条 · 并列三项任务](条文补录1101.lean#L130) · [第 39 条 · 并列三项任务](条文补录1101.lean#L143) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 41 条 · 并列两项任务](条文补录1101.lean#L156) · [第 42 条 · 层级履行核对](条文补录4701.lean#L58) · [第 43 条 · 层级履行核对](条文补录4701.lean#L73) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 46 条 · 罚款上限](条文补录101.lean#L96) · [第 47 条 · 处分对象及认定核对](条文补录14201.lean#L11) · [第 48 条 · 何时开始施行](条文补录001.lean#L801) |
| [景德镇市高岭-瑶里风景名胜区条例](原文/景德镇市高岭-瑶里风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [5](景德镇市高岭-瑶里风景名胜区条例.lean#L11) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 规划方案核对](条文补录1401.lean#L91) · [第 10 条 · 条件禁止](条文补录401.lean#L158) · [第 11 条 · 规划方案核对](条文补录1401.lean#L104) · [第 12 条 · 规划方案核对](条文补录1401.lean#L117) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 15 条 · 普遍禁止](条文补录701.lean#L92) · [第 16 条 · 禁止行为](条文补录001.lean#L814) · [第 17 条 · 禁止行为](条文补录001.lean#L835) · [第 18 条 · 分项禁止](条文补录301.lean#L374) · [第 19 条 · 禁止行为](条文补录001.lean#L850) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 普遍禁止](条文补录701.lean#L105) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 29 条 · 办理程度核对](条文补录2501.lean#L104) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 32 条 · 规定要求核对](条文补录1401.lean#L130) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [35](景德镇市高岭-瑶里风景名胜区条例.lean#L26) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L187) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [40](景德镇市高岭-瑶里风景名胜区条例.lean#L42) · [第 41 条 · 罚款区间](条文补录001.lean#L868) · [第 42 条 · 罚款区间](条文补录001.lean#L885) · [第 43 条 · 任一情形](条文补录001.lean#L901) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 罚款区间](条文补录001.lean#L917) · [第 46 条 · 责令事项核对](条文补录2601.lean#L54) · [第 47 条 · 罚款区间](条文补录001.lean#L937) · [第 48 条 · 罚款区间](条文补录001.lean#L950) · [第 49 条 · 任一情形](条文补录001.lean#L966) · [第 50 条 · 罚款区间](数值规则.lean#L76) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 53 条 · 何时开始施行](条文补录001.lean#L981) |
| [景德镇市城市山体保护条例](原文/景德镇市城市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 7 条 · 组织开展活动](条文补录1701.lean#L12) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 会同办理](条文补录1201.lean#L13) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 13 条 · 任一情形](条文补录001.lean#L208) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 禁止行为](条文补录001.lean#L225) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 规划方案核对](条文补录1401.lean#L26) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 限期指令核对](条文补录2601.lean#L40) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 27 条 · 何时开始施行](条文补录001.lean#L250) |
| [景德镇市文明行为促进条例](原文/景德镇市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 9 条 · 禁止行为](条文补录001.lean#L530) · [第 10 条 · 禁止行为](条文补录001.lean#L552) · [第 11 条 · 禁止行为](条文补录001.lean#L570) · [第 12 条 · 禁止行为](条文补录001.lean#L589) · [第 13 条 · 禁止行为](条文补录001.lean#L613) · [第 14 条 · 禁止行为](条文补录001.lean#L632) · [第 15 条 · 禁止行为](条文补录001.lean#L650) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 22 条 · 明示途径核对](条文补录2701.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 主体权利行使](条文补录901.lean#L51) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 30 条 · 何时开始施行](条文补录001.lean#L671) |
| [景德镇市瓷业文化遗产保护条例](原文/景德镇市瓷业文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L127) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L135) · [第 9 条 · 禁止行为](条文补录001.lean#L725) · [第 10 条 · 禁止行为](条文补录001.lean#L743) · [第 11 条 · 征求职责核对](条文补录2801.lean#L26) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L139) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L143) · [第 18 条 · 并列四项任务](条文补录1101.lean#L39) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 21 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 22 条 · 何时开始施行](条文补录001.lean#L759) |
| [景德镇市爱国卫生条例](原文/景德镇市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018538e78df203ca) | 待核 | [原文第 25 行](原文/景德镇市爱国卫生条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L8) |
