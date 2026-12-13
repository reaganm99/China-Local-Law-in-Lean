# 柳州市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 630 / 630 个可计条号，其中 614 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [柳州市公园广场条例](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94)

索引公布日 2022-04-11，施行日 2022-06-01。

> 第二条　本市行政区域内公园广场的规划、建设、管理和服务，适用于本条例。

[第 2 条 · 地域和事项适用范围 · 查看 Lean 形式化](柳州市公园广场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项适用范围。公园广场事项位于本市行政区域内时，规划、建设、管理和服务适用本条例。 -/
inductive ParkActivity where
  | planning | construction | management | service | unrelated

def parkOrSquareInScope (insideCity : Bool) (activity : ParkActivity) : Bool :=
  match activity with
  | .planning | .construction | .management | .service => insideCity
  | .unrelated => false

theorem localParkPlanningInScope :
    parkOrSquareInScope true .planning = true := rfl

example : parkOrSquareInScope true .service = true := rfl
example : parkOrSquareInScope false .construction = false := rfl
example : parkOrSquareInScope true .unrelated = false := rfl
```

</details>

> 第十六条　公园广场管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：
> （一）在主要出入口的显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口设置导向标识；
> （二）对有历史意义和文化内涵的建（构）筑物和园林景观设置介绍牌；
> （三）工作人员经培训上岗，言行举止文明规范，有条件的公园广场为游客提供导游讲解服务；
> （四）设置橱窗、展牌等科普设施，普及宣传科学知识和社会主义核心价值观；为公益性宣传活动提供宣传栏以及宣传单发放点；
> （五）为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好，有条件的应当配备医疗急救设备；
> （六）保持公共厕所正常使用和清洁卫生；
> （七）法律法规及园林绿化主管部门规定的其他要求。

[第 16 条 · 公园广场入口和主要路口标识 · 查看 Lean 形式化](柳州市公园广场条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园广场入口和主要路口标识。主要出入口的显著位置应有游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口应有导向标识。 -/
def parkSignageMet (map intro visitorGuidance agency phone directions : Bool) : Bool :=
  map && intro && visitorGuidance && agency && phone && directions

theorem missingPhoneFailsParkSignage (map intro visitorGuidance agency directions : Bool) :
    parkSignageMet map intro visitorGuidance agency false directions = false := by
  simp [parkSignageMet]

example : parkSignageMet true true true true true true = true := rfl
example : parkSignageMet true true true true true false = false := rfl
```

</details>

### [柳州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c)

索引公布日 2023-06-12，施行日 2023-07-01。

> 第五条　市场监督管理部门主管农贸市场的监督管理工作，负责农贸市场管理协调的日常工作，受理消费投诉和举报，监督管理市场内食品安全、经营秩序、环境卫生等工作。
> 商务主管部门负责组织编制农贸市场专项规划，制定农贸市场建设规范，指导督促农贸市场建设和升级改造工作。
> 卫生健康主管部门负责监督指导农贸市场爱国卫生、病媒生物预防控制和公共卫生事件处置等工作。
> 农业农村主管部门负责农贸市场动物防疫条件的监督检查，指导农贸市场重大动物疫病防控工作。
> 城市管理综合执法部门负责农贸市场周边环境卫生的日常监督管理和市容环境整治工作。
> 公安、自然资源和规划、住房和城乡建设、应急管理、林业和园林、生态环境等部门，按照各自职责做好农贸市场监督管理工作。

[第 5 条 · 投诉举报受理 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理。限定市场监督管理部门受理农贸市场消费投诉和举报的职责。 -/
def marketSupervisionReceives (atMarket complaint report : Bool) : Bool := atMarket && (complaint || report)
theorem marketSupervisionReceivesRule (atMarket complaint report : Bool) (h₁ : atMarket = true) (h₂ : report = true) :
    marketSupervisionReceives atMarket complaint report = true := by simp [marketSupervisionReceives, *]
example : marketSupervisionReceives true false true = true := by decide
example : marketSupervisionReceives false true true = false := by decide
```

</details>

> 第十四条　本条例实施前已建成的不符合本市农贸市场建设规范的农贸市场，市、县（区）人民政府应当采取有效措施，引导、鼓励、督促农贸市场开办者进行升级改造。

[第 14 条 · 存量市场升级 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 存量市场升级。实施前已建成且不符合本市建设规范的农贸市场触发政府引导、鼓励和督促改造。 -/
def existingMarketUpgrade (builtBefore meetsCityStandards : Bool) : Bool := builtBefore && !meetsCityStandards
theorem existingMarketUpgradeRule (builtBefore meetsCityStandards : Bool) (h₁ : builtBefore = true) (h₂ : meetsCityStandards = false) :
    existingMarketUpgrade builtBefore meetsCityStandards = true := by simp [existingMarketUpgrade, *]
example : existingMarketUpgrade true false = true := by decide
example : existingMarketUpgrade true true = false := by decide
```

</details>

> 第十五条　县（区）人民政府在本辖区设定用于销售农产品、农副产品的临时经营区域，应当结合农贸市场专项规划和农贸市场建设规范进行合理设置，必要时听取周边农贸市场开办者、场内经营者和村（居）民委员会、村（居）民代表等意见。

[第 15 条 · 临时经营区域 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时经营区域。从区县设定的农产品临时区域识别必要时听取意见的责任。 -/
def temporaryMarketConsultation (countySetting designatedProducts needed : Bool) : Bool := countySetting && designatedProducts && needed
theorem temporaryMarketConsultationRule (countySetting designatedProducts needed : Bool) (h₁ : countySetting = true) (h₂ : designatedProducts = true) (h₃ : needed = true) :
    temporaryMarketConsultation countySetting designatedProducts needed = true := by simp [temporaryMarketConsultation, *]
example : temporaryMarketConsultation true true true = true := by decide
example : temporaryMarketConsultation true true false = false := by decide
```

</details>

> 第二十一条　农贸市场开办者应当建立健全并组织落实市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、受理投诉举报等管理制度；在农贸市场显著位置设置宣传栏和公示栏，公布农贸市场基本信息、服务项目、收费标准、管理制度、食品安全信息、投诉举报电话等有关事项。

[第 21 条 · 市场信息公示 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场信息公示。刻画市场显著位置设置宣传栏和公示栏的要求。 -/
def marketBoards (conspicuous publicityBoard noticeBoard : Bool) : Bool := conspicuous && publicityBoard && noticeBoard
theorem marketBoardsRule (conspicuous publicityBoard noticeBoard : Bool) (h₁ : conspicuous = true) (h₂ : publicityBoard = true) (h₃ : noticeBoard = true) :
    marketBoards conspicuous publicityBoard noticeBoard = true := by simp [marketBoards, *]
example : marketBoards true true true = true := by decide
example : marketBoards true true false = false := by decide
```

</details>

> 第二十三条　农贸市场开办者应当承担下列食品安全管理责任：
> （一）配备专职或者兼职食品安全管理人员、专业技术人员，明确场内经营者的食品安全管理责任，组织食品安全知识培训；
> （二）建立食品场内经营者档案，如实记录场内经营者名称或者姓名、社会信用代码或者身份证号码、联系方式、住所、食用农产品主要品种、进货渠道、产地等信息，信息保存期限不少于食品场内经营者停止销售后六个月；
> （三）查验食用农产品产地证明或者购货凭证、合格证明文件；对无法提供相关文件的食用农产品，应当进行抽样检验或者快速检测，检验检测合格的，方可入场销售，但是农民个人销售其自产自销的少量食用农产品除外；
> （四）配备检验设备和检验人员，或者委托具有资质的食品检验机构，开展食用农产品抽样检验或者快速检测；
> （五）法律、法规规定的其他责任。

[第 23 条 · 经营者档案保存 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者档案保存。刻画停止销售后不少于六个月的档案保存期限。 -/
def sufficientRetention (months : Nat) : Prop := 6 ≤ months
theorem sixMonthsSuffice : sufficientRetention 6 := by unfold sufficientRetention; decide
example : sufficientRetention 7 := by unfold sufficientRetention; decide
example : ¬ sufficientRetention 5 := by unfold sufficientRetention; decide
```

</details>

> 第二十四条　农贸市场开办者应当承担下列公共安全管理责任：
> （一）按照标准配置完好有效的消防设施、器材，设置消防安全标志，确定消防安全管理人员，组织实施消防安全管理工作；
> （二）建立健全并落实生产安全事故隐患排查治理制度，及时发现并消除事故隐患，事故隐患排查治理情况应当如实记录，并向场内经营者通报；制定突发事件应急预案，定期组织开展应急培训和应急演练，加强安全检查与保障；
> （三）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
> （四）法律、法规规定的其他责任。

[第 24 条 · 事故隐患记录与通报 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故隐患记录与通报。仅刻画事故隐患排查治理情况的如实记录及经营者通报。 -/
def hazardRecords (recordedTruthfully notifiedOperators : Bool) : Bool := recordedTruthfully && notifiedOperators
theorem hazardRecordsRule (recordedTruthfully notifiedOperators : Bool) (h₁ : recordedTruthfully = true) (h₂ : notifiedOperators = true) :
    hazardRecords recordedTruthfully notifiedOperators = true := by simp [hazardRecords, *]
example : hazardRecords true true = true := by decide
example : hazardRecords true false = false := by decide
```

</details>

> 第二十六条　农贸市场开办者应当按照防疫要求，承担防疫责任：
> （一）落实传染病疫情、重大动物疫病防控管理工作；
> （二）做好农贸市场防疫消毒和病媒生物防控工作，完善和落实防范、消除病媒生物的制度和措施；
> （三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
> （四）法律、法规规定的其他义务。

[第 26 条 · 第二十六条首句 · 查看 Lean 形式化](柳州市农贸市场管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条首句。农贸市场开办者应当按照防疫要求承担防疫责任。 -/
inductive MarketRole where
  | operator
  | individualVendor
  deriving DecidableEq

def bearsPreventionDuty (role : MarketRole) : Bool :=
  decide (role = .operator)

theorem marketOperatorHasDuty : bearsPreventionDuty .operator = true := by
  decide

example : bearsPreventionDuty .operator = true := by decide
example : bearsPreventionDuty .individualVendor = false := by decide
```

</details>

### [柳州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69)

索引公布日 2021-02-03，施行日 2021-05-01。

> 第九条　鼓励单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术支持、开展志愿者活动等多种方式，依法参与历史文化名城保护工作。

[第 9 条 · 社会参与保护 · 查看 Lean 形式化](柳州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会参与保护。刻画单位个人依法采取所列方式参与名城保护的鼓励。 -/
def encouragedParticipation (unitOrIndividual lawful coveredMethod : Bool) : Bool := unitOrIndividual && lawful && coveredMethod
theorem encouragedParticipationRule (unitOrIndividual lawful coveredMethod : Bool) (h₁ : unitOrIndividual = true) (h₂ : lawful = true) (h₃ : coveredMethod = true) :
    encouragedParticipation unitOrIndividual lawful coveredMethod = true := by simp [encouragedParticipation, *]
example : encouragedParticipation true true true = true := by decide
example : encouragedParticipation true false true = false := by decide
```

</details>

> 第十三条　未被确定公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合以下条件之一的，可以确定为历史建筑：
> （一）能够反映柳州历史文化和民俗传统，具有特定时代特征和地域特色；
> （二）与重要政治、经济、文化、军事等历史事件或者著名人物相关；
> （三）代表性、标志性建筑物、构筑物或者著名建筑师的代表作品；
> （四）建筑样式、结构、材料、施工工艺或者工程技术反映柳州地域建筑特点、民族特色或者具有科学研究价值；
> （五）在柳州工业发展史上具有代表性或者典型性；
> （六）建筑形体、空间、细部和装饰等具有一定艺术特色和历史文化价值；
> （七）具有其他重大历史意义的建筑物、构筑物。

[第 13 条 · 历史建筑认定 · 查看 Lean 形式化](柳州市历史文化名城保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑认定。排除已确定公布为文保单位或已登记为不可移动文物的建筑物构筑物；其余须符合七项情形之一。 -/
def historicalBuildingEligibility (isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance : Bool) : Bool := isBuildingOrStructure && !protectedUnit && !registeredRelic && (localHistory || historicAssociation || landmark || architecture || industrialHistory || art || otherSignificance)
theorem historicalBuildingEligibilityRule (isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance : Bool) (h₁ : isBuildingOrStructure = true) (h₂ : protectedUnit = false) (h₃ : registeredRelic = false) (h₄ : industrialHistory = true) :
    historicalBuildingEligibility isBuildingOrStructure protectedUnit registeredRelic localHistory historicAssociation landmark architecture industrialHistory art otherSignificance = true := by simp [historicalBuildingEligibility, *]
example : historicalBuildingEligibility true false false false false false false true false false = true := by decide
example : historicalBuildingEligibility true false true false false false false true false false = false := by decide
```

</details>

> 第三十四条　住房和城乡建设主管部门应当对历史文化街区、历史地段、历史建筑的核心保护范围内的建筑物、构筑物结构安全进行监管，发现建筑物、构筑物有损毁危险的，应当及时通知其所有权人、使用权人或者代管人按照相关规定履行修缮义务。

[第 34 条 · 核心保护范围结构安全 · 查看 Lean 形式化](柳州市历史文化名城保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围结构安全。核心保护范围内建筑物构筑物发现有损毁危险时应及时通知适格人员修缮。 -/
def repairNoticeDuty (coreArea isBuildingOrStructure atRisk : Bool) : Bool := coreArea && isBuildingOrStructure && atRisk
theorem repairNoticeDutyRule (coreArea isBuildingOrStructure atRisk : Bool) (h₁ : coreArea = true) (h₂ : isBuildingOrStructure = true) (h₃ : atRisk = true) :
    repairNoticeDuty coreArea isBuildingOrStructure atRisk = true := by simp [repairNoticeDuty, *]
example : repairNoticeDuty true true true = true := by decide
example : repairNoticeDuty false true true = false := by decide
```

</details>

> 第四十七条　市、区人民政府鼓励和支持单位、个人以下列方式参与保护对象的传承利用：
> （一）设立博物馆、陈列馆、纪念馆、主题公园、科普基地等；
> （二）开设非物质文化遗产传播、展示场所；
> （三）开办文化客栈、民宿；
> （四）开设传统作坊、传统商铺；
> （五）开展地方传统文化研究、民间艺术表演活动；
> （六）其他保护性利用活动。

[第 47 条 · 保护对象传承利用 · 查看 Lean 形式化](柳州市历史文化名城保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护对象传承利用。刻画单位个人以列举方式参与保护对象传承利用时的市区政府鼓励支持。 -/
def protectedHeritageSupport (unitOrIndividual protectedObject listedProtectiveUse : Bool) : Bool := unitOrIndividual && protectedObject && listedProtectiveUse
theorem protectedHeritageSupportRule (unitOrIndividual protectedObject listedProtectiveUse : Bool) (h₁ : unitOrIndividual = true) (h₂ : protectedObject = true) (h₃ : listedProtectiveUse = true) :
    protectedHeritageSupport unitOrIndividual protectedObject listedProtectiveUse = true := by simp [protectedHeritageSupport, *]
example : protectedHeritageSupport true true true = true := by decide
example : protectedHeritageSupport true false true = false := by decide
```

</details>

> 第五十四条　违反本条例规定的行政处罚，属于经国务院或者自治区人民政府批准的相对集中行政处罚权范围的，由确定的行政机关实施。

[第 54 条 · 集中处罚权实施 · 查看 Lean 形式化](柳州市历史文化名城保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中处罚权实施。刻画国务院或自治区政府批准相对集中行政处罚权范围后由确定机关实施。 -/
def heritagePenaltyAuthority (stateCouncilApprovedScope regionalApprovedScope designatedAgency : Bool) : Bool := (stateCouncilApprovedScope || regionalApprovedScope) && designatedAgency
theorem heritagePenaltyAuthorityRule (stateCouncilApprovedScope regionalApprovedScope designatedAgency : Bool) (h₁ : stateCouncilApprovedScope = true) (h₂ : designatedAgency = true) :
    heritagePenaltyAuthority stateCouncilApprovedScope regionalApprovedScope designatedAgency = true := by simp [heritagePenaltyAuthority, *]
example : heritagePenaltyAuthority true false true = true := by decide
example : heritagePenaltyAuthority true true false = false := by decide
```

</details>

### [柳州市天然水域垂钓管理规定](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440)

索引公布日 2022-12-14，施行日 2023-01-01。

> 第七条　禁止垂钓国家、自治区重点保护水生野生动物。
> 垂钓应当主动避让小于最低可钓标准的幼体及禁钓品种，对误钓的应当立即放回原水体，外来入侵物种除外。垂钓区域内渔业资源的保护品种、最低可钓标准按照国家、自治区有关规定执行。

[第 7 条 · 误钓后放回原水体义务 · 查看 Lean 形式化](柳州市天然水域垂钓管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 误钓后放回原水体义务。误钓低于最低可钓标准的幼体或禁钓品种时，应立即放回原水体，外来入侵物种适用本款例外。 -/
def immediateReturnToOriginalWaterRequired
    (accidentallyCaught undersizedJuvenile prohibitedSpecies invasiveAlienSpecies : Bool) : Bool :=
  accidentallyCaught && (undersizedJuvenile || prohibitedSpecies) && !invasiveAlienSpecies

theorem invasiveSpeciesExceptedFromReleaseDuty :
    immediateReturnToOriginalWaterRequired true false true true = false := rfl

example : immediateReturnToOriginalWaterRequired true true false false = true := rfl
example : immediateReturnToOriginalWaterRequired true false false false = false := rfl
```

</details>

> 第十四条　柳江河道白露大桥起至红花水电站大坝止的主河道及其范围内的市区支流河道的水域，由市城市管理综合执法主管部门进行处罚；其他水域，由渔业行政主管部门进行处罚。

[第 14 条 · 按水域划分处罚机关 · 查看 Lean 形式化](柳州市天然水域垂钓管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按水域划分处罚机关。白露大桥至红花水电站大坝之间的柳江主河道及该范围内的市区支流由市城市管理综合执法主管部门处罚，其余水域由渔业行政主管部门处罚。 -/
inductive LiuzhouWaterArea where
  | specifiedMainReach | urbanTributaryWithinReach | other

inductive FishingPenaltyAuthority where
  | municipalUrbanManagementEnforcement | fisheriesAdministration

def fishingPenaltyAuthority : LiuzhouWaterArea → FishingPenaltyAuthority
  | .specifiedMainReach | .urbanTributaryWithinReach => .municipalUrbanManagementEnforcement
  | .other => .fisheriesAdministration

theorem urbanTributaryEnforcementAuthority :
    fishingPenaltyAuthority .urbanTributaryWithinReach = .municipalUrbanManagementEnforcement := rfl

example : fishingPenaltyAuthority .specifiedMainReach = .municipalUrbanManagementEnforcement := rfl
example : fishingPenaltyAuthority .other = .fisheriesAdministration := rfl
```

</details>

### [柳州市新能源汽车充电基础设施条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16)

索引公布日 2024-06-07，施行日 2024-08-01。

> 第二十一条　充电基础设施所有权人或者管理人是充电基础设施的安全责任人，承担安全管理责任。

[第 21 条 · 充电基础设施安全管理责任主体 · 查看 Lean 形式化](柳州市新能源汽车充电基础设施条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 充电基础设施安全管理责任主体。充电基础设施的所有权人或管理人承担相应安全管理责任。 -/
inductive InfrastructureKind where
  | charging | other

def carriesSafetyResponsibility
    (infrastructure : InfrastructureKind) (owner manager : Bool) : Bool :=
  match infrastructure with
  | .charging => owner || manager
  | .other => false

theorem managerCarriesSafetyResponsibility (owner : Bool) :
    carriesSafetyResponsibility .charging owner true = true := by
  cases owner <;> decide

example : carriesSafetyResponsibility .charging true false = true := by decide
example : carriesSafetyResponsibility .charging false false = false := by decide
```

</details>

### [柳州市木结构房屋连片村寨消防条例](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65)

索引公布日 2024-02-05，施行日 2024-03-01。

> 第十五条　村寨中的志愿消防队应当按照消防安全规范配备灭火器材、破拆器材、个人防护器材等必要的消防器材装备，并由专人负责进行保管维护，不足或者破损的，应当及时补充和更新。

[第 15 条 · 村寨志愿消防队的器材保管维护及补充更新 · 查看 Lean 形式化](柳州市木结构房屋连片村寨消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村寨志愿消防队的器材保管维护及补充更新。器材应由专人负责保管维护。不足或破损时，应及时补充和更新。 -/
def equipmentAdministrationCompliant
    (assignedCustodian insufficient damaged timelyReplenishmentAndRenewal : Bool) : Bool :=
  assignedCustodian &&
    ((!insufficient && !damaged) || timelyReplenishmentAndRenewal)

theorem damagedEquipmentTriggersRenewal (insufficient : Bool) :
    equipmentAdministrationCompliant true insufficient true false = false := by
  cases insufficient <;> decide

example : equipmentAdministrationCompliant true false false false = true := by decide
example : equipmentAdministrationCompliant true false true true = true := by decide
example : equipmentAdministrationCompliant false false false true = false := by decide
```

</details>

> 第二十一条　任何单位和个人禁止有下列影响村寨消防安全的行为：
> （一）损坏、挪用或者擅自拆除、停用消防水池、给水管网等消防设施、器材；
> （二）在防火间距内堆放木材、柴草等可燃物；
> （三）堆放可燃物未与明火保持安全距离；
> （四）在未经不燃材料硬化的灶台、火塘上使用明火；
> （五）使用不符合标准的电器产品、燃气用具、电气线路保险丝，或者超负荷使用电器；
> （六）私拉乱接电气线路或者在电气线路上搭、挂物品；
> （七）法律、法规禁止的其他行为。

[第 21 条 · 第一项规定的消防设施、器材保护 · 查看 Lean 形式化](柳州市木结构房屋连片村寨消防条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项规定的消防设施、器材保护。损坏或挪用消防设施、器材，以及未经授权拆除或停用，属于禁止行为。 -/
def interferenceWithFireEquipmentProhibited
    (fireEquipment damaged diverted removed suspended authorized : Bool) : Bool :=
  fireEquipment && (damaged || diverted || ((removed || suspended) && !authorized))

theorem unauthorizedSuspensionIsProhibited (removed : Bool) :
    interferenceWithFireEquipmentProhibited true false false removed true false = true := by
  cases removed <;> decide

example : interferenceWithFireEquipmentProhibited true false true false false true = true := by decide
example : interferenceWithFireEquipmentProhibited true false false true false true = false := by decide
```

</details>

### [柳州市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8)

索引公布日 2022-05-26，施行日 2022-08-01。

> 第三条　本条例所称机动车停车场，是指供机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位，不包括公交车、客运车、货运车等专业运输车辆的停车场。
> 公共停车场，是指在城市道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设工程配建的作为公共服务设施的公共停车场。
> 专用停车场，是指在城市道路外，为特定对象提供停车服务的场所，包括住宅小区、机关、企事业单位停车场等。
> 道路停车泊位，是指在城市道路上依法设置的供机动车临时停放的场所，包括车行道停车泊位和人行道停车泊位。

[第 3 条 · 停车场范围 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场范围。停车设施按三类判断，并排除专业运输车辆停车场。 -/
def coveredParking (publicLot dedicatedLot roadSpace professionalTransport : Bool) : Bool := (publicLot || dedicatedLot || roadSpace) && !professionalTransport
theorem coveredParkingRule (publicLot dedicatedLot roadSpace professionalTransport : Bool) (h₁ : roadSpace = true) (h₂ : professionalTransport = false) :
    coveredParking publicLot dedicatedLot roadSpace professionalTransport = true := by simp [coveredParking, *]
example : coveredParking false false true false = true := by decide
example : coveredParking true false false true = false := by decide
```

</details>

> 第十条　市、县自然资源和规划主管部门应当会同发展改革、公安机关交通管理、住房和城乡建设等主管部门根据国土空间规划、城市综合交通体系规划及交通需求状况，编制机动车停车场专项规划，报本级人民政府批准后，纳入控制性详细规划。
> 机动车停车场专项规划应当统筹地上地下空间，合理布局停车场、新能源汽车充电设施，并将停车场与城市交通枢纽、城市交通换乘站等公共建筑或者场所衔接。

[第 10 条 · 停车专项规划 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车专项规划。刻画编制停车专项规划后、经本级政府批准再纳入控制性详细规划的条件。 -/
def parkingPlanInclusion (compiled governmentApproved : Bool) : Bool := compiled && governmentApproved
theorem parkingPlanInclusionRule (compiled governmentApproved : Bool) (h₁ : compiled = true) (h₂ : governmentApproved = true) :
    parkingPlanInclusion compiled governmentApproved = true := by simp [parkingPlanInclusion, *]
example : parkingPlanInclusion true true = true := by decide
example : parkingPlanInclusion true false = false := by decide
```

</details>

> 第十一条　市、县自然资源和规划主管部门应当征求发展改革、公安机关交通管理、住房和城乡建设、人民防空等主管部门以及社会各界意见，综合人口规模和密度、土地开发强度、机动车保有量、道路交通承载能力和公共交通服务水平等相关因素，科学合理确定建筑物停车场配建标准，报本级人民政府批准后向社会公布并实施。
> 建筑物停车场配建标准应当定期评估，并根据评估结果进行调整。

[第 11 条 · 停车配建标准 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车配建标准。刻画配建标准报同级政府批准后公布实施的环节。 -/
def parkingStandardsPublication (standardDetermined approvedByGovernment : Bool) : Bool := standardDetermined && approvedByGovernment
theorem parkingStandardsPublicationRule (standardDetermined approvedByGovernment : Bool) (h₁ : standardDetermined = true) (h₂ : approvedByGovernment = true) :
    parkingStandardsPublication standardDetermined approvedByGovernment = true := by simp [parkingStandardsPublication, *]
example : parkingStandardsPublication true true = true := by decide
example : parkingStandardsPublication true false = false := by decide
```

</details>

> 第十七条　停车矛盾突出的住宅小区、夜市等周边道路具备时段性停车条件的，公安机关交通管理部门可以会同城市管理综合执法、住房和城乡建设等主管部门划定时段性道路停车泊位，设置警示标志，规定停放时间，禁止机动车超时停放。

[第 17 条 · 时段性道路泊位 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时段性道路泊位。刻画停车矛盾突出且邻近道路具备时段停车条件时可划定。 -/
def timedSpacesPossible (parkingConflict suitableNearbyRoad : Bool) : Bool := parkingConflict && suitableNearbyRoad
theorem timedSpacesPossibleRule (parkingConflict suitableNearbyRoad : Bool) (h₁ : parkingConflict = true) (h₂ : suitableNearbyRoad = true) :
    timedSpacesPossible parkingConflict suitableNearbyRoad = true := by simp [timedSpacesPossible, *]
example : timedSpacesPossible true true = true := by decide
example : timedSpacesPossible true false = false := by decide
```

</details>

> 第二十一条　医院、国家机关等停车泊位不足的单位，应当充分挖掘停车资源，合理安排专用停车泊位与公共停车泊位的使用，为办事群众提供一定比例的停车泊位。

[第 21 条 · 办事群众泊位 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办事群众泊位。抽象第21条所指泊位不足单位及其向办事群众提供一定比例泊位的要求。 -/
def visitorParkingDuty (coveredUnit shortage : Bool) : Bool := coveredUnit && shortage
theorem visitorParkingDutyRule (coveredUnit shortage : Bool) (h₁ : coveredUnit = true) (h₂ : shortage = true) :
    visitorParkingDuty coveredUnit shortage = true := by simp [visitorParkingDuty, *]
example : visitorParkingDuty true true = true := by decide
example : visitorParkingDuty true false = false := by decide
```

</details>

> 第二十四条　新建、改建、扩建城市交通枢纽、交通换乘场站、大中型商场、农贸市场、学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
> 在不影响道路交通安全、畅通的情况下，公安机关交通管理部门可以会同城市管理综合执法、住房和城乡建设等主管部门或者城市道路产权单位在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位，并明示临时停靠时长。

[第 24 条 · 项目用地内落客区 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目用地内落客区。刻画所列或其他客流集中公共场所新建改建扩建时的用地内落客区义务。 -/
def dropOffDuty (coveredVenue newBuild renovation expansion : Bool) : Bool := coveredVenue && (newBuild || renovation || expansion)
theorem dropOffDutyRule (coveredVenue newBuild renovation expansion : Bool) (h₁ : coveredVenue = true) (h₂ : expansion = true) :
    dropOffDuty coveredVenue newBuild renovation expansion = true := by simp [dropOffDuty, *]
example : dropOffDuty true false false true = true := by decide
example : dropOffDuty true false false false = false := by decide
```

</details>

> 第三十三条　违反本条例第二十九条规定的，由公安机关交通管理部门、城市管理综合执法部门根据各自权限按照下列规定处理：
> （一）违反第一项规定，在道路停车泊位未按照规定的停放方向、时段、准停车型停放车辆的，责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
> （二）违反第二项规定，占用道路上的新能源汽车专用泊位停放非新能源汽车或者不充电的新能源汽车占用配备有充电设备泊位停放的，责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款；
> （三）违反第五项规定，在同一免费道路停车泊位上车辆持续停放时间超过四十八小时的，处一百五十元罚款。

[第 33 条 · 停车违法处理 · 查看 Lean 形式化](柳州市机动车停车条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车违法处理。前两项均责令改正，驾驶人不在现场或在场拒绝立即改正时罚一百五十元；同一免费泊位连续超过四十八小时也罚一百五十元。 -/
def firstTwoParkingCases (violation driverPresent refusesImmediateCorrection : Bool) : Bool × Nat :=
  (violation, if violation && (!driverPresent || refusesImmediateCorrection) then 150 else 0)
def prolongedParkingFine (sameFreeRoadSpace : Bool) (continuousHours : Nat) : Nat :=
  if sameFreeRoadSpace && decide (48 < continuousHours) then 150 else 0
theorem exactly48NoFine : prolongedParkingFine true 48 = 0 := by decide
example : prolongedParkingFine true 49 = 150 := by decide
example : firstTwoParkingCases true false false = (true, 150) := by decide
example : firstTwoParkingCases true true false = (true, 0) := by decide
```

</details>

### [柳州市柳州螺蛳粉产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f)

索引公布日 2022-10-11，施行日 2022-11-01。

> 第三十二条　市市场监督管理部门应当加强"柳州螺蛳粉"地理标志证明商标使用情况的监督管理，鼓励、支持和推动柳州螺蛳粉生产经营主体申请、使用"柳州螺蛳粉"地理标志证明商标和专用标志，规范地理标志专用标志的使用行为，保护消费者和经营者的合法权益。
> 柳州螺蛳粉生产经营主体依法申请使用"柳州螺蛳粉"地理标志证明商标和专用标志，经公告备案成为合法使用人后，可在其生产的柳州螺蛳粉及其产品的包装、标识、标签、说明书或者广告宣传上使用柳州螺蛳粉地理标志证明商标和专用标志。

[第 32 条 · 经公告备案成为合法使用人后的地理标志使用 · 查看 Lean 形式化](柳州市柳州螺蛳粉产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经公告备案成为合法使用人后的地理标志使用。生产经营主体依法申请，经公告备案成为合法使用人后，可以在自产产品及其包装、标签等法定载体使用。 -/
inductive MarkUseMedium where
  | product | packaging | identification | label | instructions | advertising | other

def listedMedium : MarkUseMedium → Bool
  | .other => false
  | _ => true

def geographicalMarkUse
    (producer lawfulApplication noticeAndFiling ownProduct : Bool)
    (medium : MarkUseMedium) : Bool :=
  producer && lawfulApplication && noticeAndFiling && ownProduct && listedMedium medium

theorem filingRequiredForPackagingUse :
    geographicalMarkUse true true false true .packaging = false := by decide

example : geographicalMarkUse true true true true .advertising = true := by decide
example : geographicalMarkUse true true true false .label = false := by decide
example : geographicalMarkUse true true true true .other = false := by decide
```

</details>

### [柳州市柳江流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e)

索引公布日 2021-08-11，施行日 2021-10-01。

> 第二条　在柳江流域生态环境保护范围内从事水资源、植被景观、生物多样性保护以及开发建设、旅游观光、科学研究、生产生活等活动，适用本条例。
> 柳江流域生态环境保护范围是指在本市行政区域内柳江干流以及向柳江干流汇水的支流、湖泊、水库、渠道等的集水区域。具体保护范围见附件。

[第 2 条 · 保护范围与活动适用 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围与活动适用。抽象保护范围及列举活动的认定。 -/
def basinScope (inCity catchment listedActivity : Bool) : Bool := inCity && catchment && listedActivity
theorem basinScopeRule (inCity catchment listedActivity : Bool) (h₁ : inCity = true) (h₂ : catchment = true) (h₃ : listedActivity = true) :
    basinScope inCity catchment listedActivity = true := by simp [basinScope, *]
example : basinScope true true true = true := by decide
example : basinScope false true true = false := by decide
```

</details>

> 第二十一条　在柳江干流和主要支流岸线外侧五百米范围内，禁止新建下列设施、项目：
> （一）剧毒物质、危险化学品的贮存、输送设施；固体废物转运、集中处置等设施、项目；
> （二）造纸、制革、印染、染料、含磷洗涤用品、炼焦、炼硫、炼砷、炼汞、炼铅锌、炼油、电镀、酿造、农药、石棉、水泥、玻璃、钢铁、火电等生产项目；
> （三）其他严重污染水环境的设施、项目。
> 在现有工业园区内新建符合产业规划和环境控制要求的前款规定的生产项目除外。
> 改建、扩建本条例实施前已合法建成、符合国家产业政策的第一款规定的设施、项目的，不得增加排污量。

[第 21 条 · 岸线新建生产项目限制 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线新建生产项目限制。刻画严重污染水环境生产项目的岸线限制与现有园区例外。 -/
def otherPollutingProductionBan (within500m seriousPollution existingPark industryPlan environmentalControls : Bool) : Bool := within500m && seriousPollution && !(existingPark && industryPlan && environmentalControls)
theorem otherPollutingProductionBanRule (within500m seriousPollution existingPark industryPlan environmentalControls : Bool) (h₁ : within500m = true) (h₂ : seriousPollution = true) (h₃ : existingPark = false) :
    otherPollutingProductionBan within500m seriousPollution existingPark industryPlan environmentalControls = true := by simp [otherPollutingProductionBan, *]
example : otherPollutingProductionBan true true true true false = true := by decide
example : otherPollutingProductionBan true true true true true = false := by decide
```

</details>

> 第二十六条　农业农村、林业和园林等主管部门应当在柳江流域生态环境保护范围推广使用高效、低毒、低残留农药和有机肥以及可降解、无污染农用薄膜，指导农业、林业生产经营者科学合理使用农药、肥料等农业投入品，推行废弃农业投入品及其包装回收利用和无害化处理。
> 县（区）农业农村主管部门应当指导乡镇人民政府建立或者指定农药、肥料等农业投入品的包装废弃物和废弃农用薄膜的回收站点，乡镇人民政府应当配合开展工作。农业投入品生产者、经营者和使用者应当将废弃农业投入品及其包装送回收站点回收、处理，不得随意丢弃。
> 县（区）人民政府负责对乡镇人民政府收集的废弃农业投入品及其包装进行无害化处理，可以对具体回收者给予适当补助。

[第 26 条 · 农业投入品废弃物回收 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业投入品废弃物回收。刻画流域内生产者、经营者和使用者送回回收站点及不得随意丢弃的要求。 -/
def agriculturalReturnCompliance (returnedToStation discardedAtWill : Bool) : Bool := returnedToStation && !discardedAtWill
theorem agriculturalReturnComplianceRule (returnedToStation discardedAtWill : Bool) (h₁ : returnedToStation = true) (h₂ : discardedAtWill = false) :
    agriculturalReturnCompliance returnedToStation discardedAtWill = true := by simp [agriculturalReturnCompliance, *]
example : agriculturalReturnCompliance true false = true := by decide
example : agriculturalReturnCompliance false false = false := by decide
```

</details>

> 第三十二条　市、县（区）、乡镇人民政府应当在柳江流域生态环境保护范围内采取天然林和护堤护岸林保护、封山育林、退耕还林、植树种草以及预防火灾、防治病虫害等措施，提高森林覆盖率，优化林种结构，涵养水源，改善柳江流域生态环境。

[第 32 条 · 流域森林保护措施 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域森林保护措施。刻画流域内市、县区、乡镇人民政府的天然林和护堤护岸林保护任务。 -/
def forestProtectionDuty (coveredGovernment inBasin : Bool) : Bool := coveredGovernment && inBasin
theorem forestProtectionDutyRule (coveredGovernment inBasin : Bool) (h₁ : coveredGovernment = true) (h₂ : inBasin = true) :
    forestProtectionDuty coveredGovernment inBasin = true := by simp [forestProtectionDuty, *]
example : forestProtectionDuty true true = true := by decide
example : forestProtectionDuty true false = false := by decide
```

</details>

> 第三十三条　严格保护柳江干流河道两岸自治区级以上重点公益林，对于符合自治区级以上公益林区划要求的森林资源，可作为公益林后备资源，逐步纳入公益林管理，严格控制使用林
> 地限额。

[第 33 条 · 公益林后备资源 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益林后备资源。将达到自治区级以上公益林区划要求的森林资源作为后备资源的资格。 -/
def reservePublicForest (forest meetsDesignation : Bool) : Bool := forest && meetsDesignation
theorem reservePublicForestRule (forest meetsDesignation : Bool) (h₁ : forest = true) (h₂ : meetsDesignation = true) :
    reservePublicForest forest meetsDesignation = true := by simp [reservePublicForest, *]
example : reservePublicForest true true = true := by decide
example : reservePublicForest true false = false := by decide
```

</details>

> 第五十七条　本条例规定的行政处罚，属于经国务院决定或者自治区人民政府批准的相对集中行政处罚权范围的，由市人民政府确定的行政机关实施。

[第 57 条 · 集中处罚权实施机关 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中处罚权实施机关。刻画国务院决定或自治区政府批准的集中处罚范围及市政府确定的实施机关。 -/
def concentratedPenaltyAuthority (stateCouncilScope regionalScope selectedByCity : Bool) : Bool := (stateCouncilScope || regionalScope) && selectedByCity
theorem concentratedPenaltyAuthorityRule (stateCouncilScope regionalScope selectedByCity : Bool) (h₁ : regionalScope = true) (h₂ : selectedByCity = true) :
    concentratedPenaltyAuthority stateCouncilScope regionalScope selectedByCity = true := by simp [concentratedPenaltyAuthority, *]
example : concentratedPenaltyAuthority false true true = true := by decide
example : concentratedPenaltyAuthority true false false = false := by decide
```

</details>

> 第五十八条　本条例所称柳江干流包括经贵州自三江县梅林乡石碑屯入境至老堡乡与浔江汇合的都柳江段、自老堡乡至柳城县凤山镇与龙江汇合的融江段、自凤山镇至鱼峰区白沙乡水山村出境的柳江段。
> 柳江主要支流包括古宜河、西坡河、泗维河、保江河、浪溪河、贝江、阴江、中回河、沙埔河、东泉河、龙江、凤山河、新圩河、浪江、大桥河、洛清江、石榴河、洛江。

[第 58 条 · 柳江干流与主要支流 · 查看 Lean 形式化](柳州市柳江流域生态环境保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柳江干流与主要支流。使用封闭的干流河段和主要支流枚举保留条文列举。 -/
inductive LiuRiverSegment where
  | duliu | rong | liu
  | guyi | xipo | siwei | bao | langxi | bei | yin | zhonghui | shapu
  | dongquan | long | fengshan | xinxu | lang | daqiao | luoqing | shiliu | luo
  | other
def isMainStem : LiuRiverSegment → Bool
  | .duliu | .rong | .liu => true
  | _ => false
def isMajorTributary : LiuRiverSegment → Bool
  | .guyi | .xipo | .siwei | .bao | .langxi | .bei | .yin | .zhonghui | .shapu
  | .dongquan | .long | .fengshan | .xinxu | .lang | .daqiao | .luoqing | .shiliu | .luo => true
  | _ => false
theorem designatedRiverSegments : isMainStem .duliu = true ∧ isMajorTributary .long = true := by decide
example : isMajorTributary .luoqing = true := by decide
example : isMainStem .long = false := by decide
```

</details>

### [柳州市立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11)

按索引 2025-06-18 公布版本，2025-06-18 施行。

> 第四十一条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](柳州市立法条例.lean#L13)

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

> 第六十四条　报请批准的地方性法规，自治区人民代表大会常务委员会不予批准的，如果提案人认为必须制定，可以按照本条例规定的程序重新提出法规案。

[第 64 条 · 第六十四条 · 查看 Lean 形式化](柳州市立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十四条。报请批准的地方性法规未获自治区人大常委会批准，且提案人认为必须制定时，可以依条例规定的程序重新提出法规案。 -/
def mayResubmit (submittedForApproval approvalRefused proposerDeemsNecessary : Bool) : Bool :=
  submittedForApproval && approvalRefused && proposerDeemsNecessary

theorem resubmissionAllowedWhenConditionsMet
    (submittedForApproval approvalRefused proposerDeemsNecessary : Bool) :
    mayResubmit submittedForApproval approvalRefused proposerDeemsNecessary = true ↔
    submittedForApproval = true ∧ approvalRefused = true ∧ proposerDeemsNecessary = true := by
  cases submittedForApproval <;> cases approvalRefused <;> cases proposerDeemsNecessary <;> decide

example : mayResubmit true true true = true := by decide
example : mayResubmit true false true = false := by decide
example : mayResubmit true true false = false := by decide
```

</details>

### [柳州市职业教育产教融合促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第十条　市、县（区）人民政府应当支持职业学校、企业、科研机构聚焦重点行业和新兴产业共建产教融合示范基地（园区）、产教融合实践中心、重点实验室等职业教育产教融合创新平台，开展协同创新，推动基础研究成果向产业技术转化。

[第 10 条 · 市、县（区）人民政府支持共建产教融合创新平台 · 查看 Lean 形式化](柳州市职业教育产教融合促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府支持共建产教融合创新平台。支持职业学校、企业和科研机构围绕重点行业、新兴产业共建创新平台。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | other
  deriving DecidableEq

def innovationPlatformSupport (government : GovernmentLevel)
    (eligibleCoBuilders keyIndustry emergingIndustry innovationPlatform : Bool) : Bool :=
  (decide (government = .city) || decide (government = .countyOrDistrict)) &&
    eligibleCoBuilders && (keyIndustry || emergingIndustry) && innovationPlatform

theorem researchPlatformSupport (government : GovernmentLevel)
    (localGovernment : government = .city ∨ government = .countyOrDistrict) :
    innovationPlatformSupport government true false true true = true := by
  rcases localGovernment with h | h <;> rw [h] <;> decide

example : innovationPlatformSupport .city true true false true = true := by decide
example : innovationPlatformSupport .countyOrDistrict true false false true = false := by decide
example : innovationPlatformSupport .other true false true true = false := by decide
```

</details>

> 第三十四条　本条例自2026年5月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [柳州市莲花山保护条例](https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c)

索引公布日 2019-12-09，施行日 2019-12-09。

> 第四条　莲花山保护坚持保护优先、科学规划、严格管理、公众参与的原则。

[第 4 条 · 莲花山保护原则 · 查看 Lean 形式化](柳州市莲花山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 莲花山保护原则。模型以四项原则的共同遵循判断是否符合本条所列原则。 -/
def protectionPrinciplesMet (priority scientificPlanning strictManagement publicParticipation : Bool) :
    Bool :=
  priority && scientificPlanning && strictManagement && publicParticipation

theorem publicParticipationNeeded :
    protectionPrinciplesMet true true true false = false := rfl

example : protectionPrinciplesMet true true true true = true := rfl
example : protectionPrinciplesMet false true true true = false := rfl
```

</details>

> 第十六条　在文物保护单位的保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法办理审批手续，并由市文物行政部门通报莲花山保护管理机构。

[第 16 条 · 保护范围内其他建设工程的例外程序 · 查看 Lean 形式化](柳州市莲花山保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内其他建设工程的例外程序。文物保护单位保护范围内的其他建设工程，适用例外时须有特殊情况、依法审批，并由市文物行政部门通报莲花山保护管理机构。 -/
def protectedAreaConstructionExceptionMet
    (specialCircumstances lawfullyApproved cityCulturalAgencyNotifiedManagement : Bool) : Bool :=
  specialCircumstances && lawfullyApproved && cityCulturalAgencyNotifiedManagement

theorem approvedProtectedAreaProjectStillNeedsNotice :
    protectedAreaConstructionExceptionMet true true false = false := rfl

example : protectedAreaConstructionExceptionMet true true true = true := rfl
example : protectedAreaConstructionExceptionMet true false true = false := rfl
```

</details>

### [柳州市餐厨垃圾管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f)

索引公布日 2021-12-01，施行日 2022-04-01。

> 第三条　本规定所称餐厨垃圾，是指从事食品加工、餐饮服务、集体供餐活动的单位和个体工商户（以下简称餐厨垃圾产生者）在食品生产经营活动过程中产生的食物残余、食品加工废料、过期食品和废弃食用油脂。
> 前款所称废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。

[第 3 条 · 餐厨垃圾的来源和类别 · 查看 Lean 形式化](柳州市餐厨垃圾管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾的来源和类别。单位或个体工商户从事食品加工、餐饮服务或集体供餐，在食品生产经营过程中产生的四类废弃物属于餐厨垃圾。 -/
inductive FoodBusiness where
  | processing | catering | groupMeals | other

inductive KitchenWasteKind where
  | leftovers | processingScrap | expiredFood | discardedEdibleOil | other

def isKitchenWaste (unitOrSoleProprietor duringFoodOperations : Bool)
    (business : FoodBusiness) (waste : KitchenWasteKind) : Bool :=
  let qualifyingBusiness :=
    match business with
    | .processing | .catering | .groupMeals => true
    | .other => false
  let qualifyingWaste :=
    match waste with
    | .leftovers | .processingScrap | .expiredFood | .discardedEdibleOil => true
    | .other => false
  unitOrSoleProprietor && duringFoodOperations && qualifyingBusiness && qualifyingWaste

theorem expiredFoodFromQualifyingActivity :
    isKitchenWaste true true .catering .expiredFood = true := rfl

example : isKitchenWaste true true .processing .processingScrap = true := rfl
example : isKitchenWaste true false .groupMeals .leftovers = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [柳州市公园广场条例](原文/柳州市公园广场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](柳州市公园广场条例.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 决定审批主体](条文补录2201.lean#L12) · [第 8 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 协调关系核对](条文补录2701.lean#L12) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [第 13 条 · 制定文件](条文补录1601.lean#L38) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 分项义务](条文补录301.lean#L35) · [16](柳州市公园广场条例.lean#L31) · [第 17 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 18 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 19 条 · 免费办理](条文补录1201.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 条件义务](条文补录401.lean#L41) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 义务](行为规范001.lean#L39) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 26 条 · 分句条件义务](条文补录601.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L43) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 禁止行为](条文补录001.lean#L103) · [第 30 条 · 责任转致核对](条文补录3301.lean#L12) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 罚款区间](条文补录001.lean#L126) · [第 33 条 · 罚款区间](条文补录001.lean#L141) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 罚款区间](条文补录001.lean#L155) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 何时开始施行](条文补录14201.lean#L14) |
| [柳州市农贸市场管理条例](原文/柳州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [5](柳州市农贸市场管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [14](柳州市农贸市场管理条例.lean#L27) · [15](柳州市农贸市场管理条例.lean#L38) · [第 16 条 · 会同职责核对](条文补录2801.lean#L13) · [第 17 条 · 全部条件](条文补录001.lean#L170) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 19 条 · 提前量](条文补录101.lean#L25) · [第 20 条 · 规定要求核对](条文补录1401.lean#L52) · [21](柳州市农贸市场管理条例.lean#L49) · [第 22 条 · 清单义务适用](条文补录2001.lean#L13) · [23](柳州市农贸市场管理条例.lean#L60) · [24](柳州市农贸市场管理条例.lean#L75) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [26](柳州市农贸市场管理条例.lean#L100) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 分项义务](条文补录301.lean#L59) · [第 30 条 · 法律法规转致](条文补录1001.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L187) · [第 32 条 · 罚款区间](数值规则.lean#L37) · [第 33 条 · 罚款区间](条文补录001.lean#L201) · [第 34 条 · 罚款区间](条文补录001.lean#L216) · [第 35 条 · 罚款区间](条文补录001.lean#L229) · [第 36 条 · 罚款区间](条文补录001.lean#L243) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 39 条 · 何时开始施行](条文补录001.lean#L256) |
| [柳州市历史文化名城保护条例](原文/柳州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [9](柳州市历史文化名城保护条例.lean#L11) · [第 10 条 · 公示公开要求](条文补录2401.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L61) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L25) · [13](柳州市历史文化名城保护条例.lean#L22) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L65) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 分项义务](条文补录301.lean#L83) · [第 19 条 · 义务](行为规范001.lean#L69) · [第 20 条 · 组织实施主体](条文补录2201.lean#L25) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 期限余量](数值规则.lean#L50) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 24 条 · 规定要求核对](条文补录1401.lean#L78) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 日数余量](条文补录001.lean#L269) · [第 27 条 · 清单义务适用](条文补录2001.lean#L41) · [第 28 条 · 清单义务适用](条文补录2001.lean#L55) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 33 条 · 分句条件义务](条文补录601.lean#L66) · [34](柳州市历史文化名城保护条例.lean#L40) · [第 35 条 · 条件义务](条文补录401.lean#L67) · [第 36 条 · 条件义务](条文补录401.lean#L80) · [第 37 条 · 义务](行为规范001.lean#L73) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 禁止行为](条文补录001.lean#L286) · [第 40 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 41 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 42 条 · 普遍禁止](条文补录701.lean#L40) · [第 43 条 · 数量上限](条文补录101.lean#L37) · [第 44 条 · 义务](行为规范001.lean#L77) · [第 45 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 46 条 · 按项核对可选方式](条文补录9301.lean#L12) · [47](柳州市历史文化名城保护条例.lean#L51) · [第 48 条 · 明示途径核对](条文补录2701.lean#L38) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 50 条 · 责任转致核对](条文补录3301.lean#L40) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 52 条 · 同版引项前件](条文补录10201.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L310) · [54](柳州市历史文化名城保护条例.lean#L68) · [第 55 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 56 条 · 何时开始施行](条文补录001.lean#L323) |
| [柳州市天然水域垂钓管理规定](原文/柳州市天然水域垂钓管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440) | 17 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 4 条 · 可选行为记录](条文补录15002.lean#L12) · [第 5 条 · 禁止行为](条文补录001.lean#L413) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [7](柳州市天然水域垂钓管理规定.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L123) · [第 9 条 · 提前量](条文补录101.lean#L78) · [第 10 条 · 义务与禁止](条文补录601.lean#L79) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 罚款区间](条文补录001.lean#L431) · [第 13 条 · 罚款区间](数值规则.lean#L83) · [14](柳州市天然水域垂钓管理规定.lean#L27) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 16 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 17 条 · 何时开始施行](条文补录14201.lean#L42) |
| [柳州市新能源汽车充电基础设施条例](原文/柳州市新能源汽车充电基础设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 3 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 义务](行为规范001.lean#L130) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L142) · [第 18 条 · 义务](行为规范001.lean#L146) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L150) · [21](柳州市新能源汽车充电基础设施条例.lean#L11) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 列举情形之一](条文补录301.lean#L121) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 29 条 · 鼓励事项](条文补录1501.lean#L68) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 32 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 34 条 · 何时开始施行](条文补录001.lean#L444) |
| [柳州市木结构房屋连片村寨消防条例](原文/柳州市木结构房屋连片村寨消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 分项义务](条文补录301.lean#L140) · [第 7 条 · 分项义务](条文补录301.lean#L161) · [第 8 条 · 分项义务](条文补录301.lean#L181) · [第 9 条 · 分项义务](条文补录301.lean#L200) · [第 10 条 · 分项义务](条文补录301.lean#L219) · [第 11 条 · 数量下限](条文补录101.lean#L90) · [第 12 条 · 分句条件义务](条文补录601.lean#L92) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [15](柳州市木结构房屋连片村寨消防条例.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 分项义务](条文补录301.lean#L241) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [第 20 条 · 立即办理](条文补录1201.lean#L91) · [21](柳州市木结构房屋连片村寨消防条例.lean#L29) · [第 22 条 · 罚款区间](数值规则.lean#L96) · [第 23 条 · 何时开始施行](条文补录001.lean#L457) |
| [柳州市机动车停车条例](原文/柳州市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [3](柳州市机动车停车条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 主体权利行使](条文补录901.lean#L51) · [10](柳州市机动车停车条例.lean#L25) · [11](柳州市机动车停车条例.lean#L37) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 规定要求核对](条文补录1401.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L157) · [第 16 条 · 列举情形之一](条文补录301.lean#L262) · [17](柳州市机动车停车条例.lean#L49) · [第 18 条 · 办理程度核对](条文补录2501.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L161) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [21](柳州市机动车停车条例.lean#L60) · [第 22 条 · 条件许可行为](条文补录901.lean#L64) · [第 23 条 · 制定文件](条文补录1601.lean#L155) · [24](柳州市机动车停车条例.lean#L71) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 28 条 · 分项义务](条文补录301.lean#L284) · [第 29 条 · 数量上限](条文补录101.lean#L108) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 31 条 · 责任转致核对](条文补录3301.lean#L54) · [第 32 条 · 罚款区间](数值规则.lean#L109) · [33](柳州市机动车停车条例.lean#L83) · [第 34 条 · 罚款区间](条文补录001.lean#L470) · [第 35 条 · 何时开始施行](条文补录001.lean#L485) |
| [柳州市柳州螺蛳粉产业发展条例](原文/柳州市柳州螺蛳粉产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L168) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 7 条 · 义务](行为规范001.lean#L172) · [第 8 条 · 义务](行为规范001.lean#L176) · [第 9 条 · 义务](行为规范001.lean#L180) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 主体权利行使](条文补录901.lean#L77) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 16 条 · 数量下限](条文补录101.lean#L125) · [第 17 条 · 并列三项任务](条文补录1101.lean#L65) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 19 条 · 义务](行为规范001.lean#L184) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 政策表述与资格](条文补录1901.lean#L181) · [第 25 条 · 并列三项任务](条文补录1101.lean#L78) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 数量下限](条文补录101.lean#L138) · [第 28 条 · 并列两项任务](条文补录1101.lean#L104) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 义务](行为规范001.lean#L188) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L51) · [32](柳州市柳州螺蛳粉产业发展条例.lean#L11) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 35 条 · 义务](行为规范001.lean#L192) · [第 36 条 · 义务](行为规范001.lean#L196) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 40 条 · 并列两项任务](条文补录1101.lean#L117) · [第 41 条 · 并列三项任务](条文补录1101.lean#L130) · [第 42 条 · 并列两项任务](条文补录1101.lean#L143) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 47 条 · 并列三项任务](条文补录1101.lean#L156) · [第 48 条 · 并列义务](条文补录401.lean#L145) · [第 49 条 · 责任转致核对](条文补录3301.lean#L68) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 52 条 · 何时开始施行](条文补录001.lean#L498) |
| [柳州市柳江流域生态环境保护条例](原文/柳州市柳江流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](柳州市柳江流域生态环境保护条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L203) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 9 条 · 主体权利行使](条文补录901.lean#L90) · [第 10 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L207) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 13 条 · 加强工作](条文补录1701.lean#L103) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 义务](行为规范001.lean#L211) · [第 18 条 · 义务](行为规范001.lean#L215) · [第 19 条 · 义务](行为规范001.lean#L219) · [第 20 条 · 符合要求核对](条文补录3801.lean#L40) · [21](柳州市柳江流域生态环境保护条例.lean#L23) · [第 22 条 · 义务](行为规范001.lean#L223) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 24 条 · 组织活动](条文补录1701.lean#L116) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [26](柳州市柳江流域生态环境保护条例.lean#L39) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 29 条 · 办理管理主体](条文补录2201.lean#L64) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 并列义务](条文补录401.lean#L184) · [32](柳州市柳江流域生态环境保护条例.lean#L52) · [33](柳州市柳江流域生态环境保护条例.lean#L63) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 37 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 38 条 · 并列义务](条文补录401.lean#L197) · [第 39 条 · 加强工作](条文补录1701.lean#L142) · [第 40 条 · 加强工作](条文补录1701.lean#L155) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 42 条 · 规划方案核对](条文补录1401.lean#L130) · [第 43 条 · 条件下的义务与禁止](条文补录601.lean#L144) · [第 44 条 · 决定审批主体](条文补录2201.lean#L77) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 48 条 · 并列三项任务](条文补录1101.lean#L169) · [第 49 条 · 责任转致核对](条文补录3301.lean#L82) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 51 条 · 同版引条前件](条文补录10201.lean#L30) · [第 52 条 · 罚款区间](条文补录001.lean#L511) · [第 53 条 · 罚款区间](条文补录001.lean#L524) · [第 54 条 · 罚款区间](数值规则.lean#L124) · [第 55 条 · 罚款区间](条文补录001.lean#L537) · [第 56 条 · 条件许可行为](条文补录901.lean#L103) · [57](柳州市柳江流域生态环境保护条例.lean#L75) · [58](柳州市柳江流域生态环境保护条例.lean#L86) · [第 59 条 · 何时开始施行](条文补录15001.lean#L14) |
| [柳州市立法条例](原文/柳州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L230) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 8 条 · 义务](行为规范001.lean#L234) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 10 条 · 主体许可行为](条文补录901.lean#L116) · [第 11 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 条件义务](条文补录401.lean#L236) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L150) · [第 29 条 · 日数余量](条文补录001.lean#L581) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 派员职责核对](条文补录2801.lean#L39) · [第 38 条 · 条件义务](条文补录401.lean#L262) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 报告报送要求](条文补录2401.lean#L24) · [41](柳州市立法条例.lean#L13) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L82) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L163) · [第 46 条 · 可选决策程序](条文补录3101.lean#L68) · [第 47 条 · 可选办理方式](条文补录3101.lean#L82) · [第 48 条 · 日数余量](条文补录001.lean#L594) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 50 条 · 分项义务](条文补录301.lean#L339) · [第 51 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 52 条 · 日数余量](条文补录001.lean#L607) · [第 53 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 54 条 · 日数余量](条文补录001.lean#L622) · [第 55 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 56 条 · 条件许可行为](条文补录901.lean#L129) · [第 57 条 · 义务和选项分句分别核对](条文补录10301.lean#L44) · [第 58 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 59 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 61 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 62 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 63 条 · 条件义务](条文补录401.lean#L275) · [64](柳州市立法条例.lean#L44) · [第 65 条 · 及时办理](条文补录1201.lean#L143) · [第 66 条 · 条件义务](条文补录401.lean#L288) · [第 67 条 · 日数余量](条文补录001.lean#L636) · [第 68 条 · 条件许可行为](条文补录901.lean#L142) · [第 69 条 · 义务](行为规范001.lean#L242) · [第 70 条 · 义务](行为规范001.lean#L246) · [第 71 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 72 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 73 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 74 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 75 条 · 何时开始施行](条文补录14201.lean#L56) |
| [柳州市职业教育产教融合促进条例](原文/柳州市职业教育产教融合促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 义务](行为规范001.lean#L253) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L257) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [10](柳州市职业教育产教融合促进条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L261) · [第 12 条 · 义务](行为规范001.lean#L265) · [第 13 条 · 义务](行为规范001.lean#L269) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 16 条 · 义务](行为规范001.lean#L273) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 并列义务](条文补录401.lean#L301) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L277) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 25 条 · 鼓励事项](条文补录1501.lean#L152) · [第 26 条 · 对字限定与同案行为核对](条文补录14801.lean#L11) · [第 27 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L166) · [第 30 条 · 会同办理](条文补录1201.lean#L156) · [第 31 条 · 并列两项任务](条文补录1101.lean#L182) · [第 32 条 · 义务](行为规范001.lean#L281) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [34](施行日期.lean#L1) |
| [柳州市莲花山保护条例](原文/柳州市莲花山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 条件下的两项义务](条文补录601.lean#L170) · [4](柳州市莲花山保护条例.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 主体权利行使](条文补录901.lean#L155) · [第 8 条 · 鼓励事项](条文补录1501.lean#L180) · [第 9 条 · 组织实施主体](条文补录2201.lean#L103) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 13 条 · 条件义务](条文补录401.lean#L314) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 15 条 · 及时办理](条文补录1201.lean#L169) · [16](柳州市莲花山保护条例.lean#L26) · [第 17 条 · 并列四项任务](条文补录1101.lean#L195) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L288) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L292) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 明示途径核对](条文补录2701.lean#L116) · [第 26 条 · 禁止行为](条文补录001.lean#L649) · [第 27 条 · 义务](行为规范001.lean#L296) · [第 28 条 · 义务](行为规范001.lean#L300) · [第 29 条 · 义务](行为规范001.lean#L304) · [第 30 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 31 条 · 罚款区间](条文补录001.lean#L670) · [第 32 条 · 罚款区间](数值规则.lean#L150) · [第 33 条 · 罚款区间](条文补录001.lean#L686) · [第 34 条 · 罚款区间](条文补录001.lean#L699) · [第 35 条 · 罚款区间](条文补录001.lean#L714) · [第 36 条 · 倍数罚款](条文补录101.lean#L178) · [第 37 条 · 及时办理](条文补录1201.lean#L182) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 何时开始施行](条文补录14201.lean#L73) |
| [柳州市餐厨垃圾管理规定](原文/柳州市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [3](柳州市餐厨垃圾管理规定.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L311) · [第 6 条 · 分句条件义务](条文补录601.lean#L196) · [第 7 条 · 义务](行为规范001.lean#L315) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 条件禁止](条文补录401.lean#L327) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 11 条 · 分项义务](条文补录301.lean#L374) · [第 12 条 · 分项义务](条文补录301.lean#L393) · [第 13 条 · 分项义务](条文补录301.lean#L413) · [第 14 条 · 禁止行为](条文补录001.lean#L727) · [第 15 条 · 义务](行为规范001.lean#L319) · [第 16 条 · 提前量](条文补录101.lean#L192) · [第 17 条 · 义务](行为规范001.lean#L323) · [第 18 条 · 义务](行为规范001.lean#L327) · [第 19 条 · 责令事项核对](条文补录2601.lean#L26) · [第 20 条 · 罚款区间](条文补录001.lean#L746) · [第 21 条 · 罚款区间](数值规则.lean#L163) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 23 条 · 法律法规转致](条文补录1001.lean#L130) · [第 24 条 · 何时开始施行](条文补录001.lean#L760) |
| [柳州市传统村落保护条例](原文/柳州市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L12) · [第 10 条 · 主体权利行使](条文补录901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L14) · [第 13 条 · 工作日数余量](条文补录001.lean#L14) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L13) · [第 19 条 · 期限余量](数值规则.lean#L11) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 27 条 · 普遍禁止](条文补录701.lean#L14) · [第 28 条 · 禁止行为](条文补录001.lean#L31) · [第 29 条 · 义务](行为规范001.lean#L24) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 34 条 · 加强工作](条文补录1701.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L32) · [第 36 条 · 周期办理](条文补录1201.lean#L26) · [第 37 条 · 鼓励事项](条文补录1501.lean#L26) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 39 条 · 主体许可行为](条文补录901.lean#L38) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 41 条 · 加强工作](条文补录1701.lean#L38) · [第 42 条 · 会同办理](条文补录1201.lean#L39) · [第 43 条 · 分句条件义务](条文补录601.lean#L14) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L50) · [第 46 条 · 罚款区间](条文补录001.lean#L63) · [第 47 条 · 罚款区间](条文补录001.lean#L76) · [第 48 条 · 法律法规转致](条文补录1001.lean#L13) · [第 49 条 · 何时开始施行](条文补录001.lean#L90) |
| [柳州市城市绿化条例](原文/柳州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L84) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 工作日数余量](条文补录001.lean#L336) · [第 10 条 · 比例下限](条文补录101.lean#L49) · [第 11 条 · 并列原则核对](条文补录1401.lean#L91) · [第 12 条 · 比例下限](条文补录101.lean#L62) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 加强工作](条文补录1701.lean#L64) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 20 条 · 禁止](行为规范001.lean#L88) · [第 21 条 · 禁止](行为规范001.lean#L92) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 24 条 · 办理管理主体](条文补录2201.lean#L38) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 27 条 · 禁止](行为规范001.lean#L96) · [第 28 条 · 工作日数余量](条文补录001.lean#L351) · [第 29 条 · 组织实施主体](条文补录2201.lean#L51) · [第 30 条 · 条件义务](条文补录401.lean#L106) · [第 31 条 · 义务](行为规范001.lean#L100) · [第 32 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 33 条 · 义务](行为规范001.lean#L104) · [第 34 条 · 义务](行为规范001.lean#L108) · [第 35 条 · 义务](行为规范001.lean#L112) · [第 36 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 37 条 · 期限余量](数值规则.lean#L65) · [第 38 条 · 义务](行为规范001.lean#L116) · [第 39 条 · 工作日数余量](条文补录001.lean#L364) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 41 条 · 任一情形](条文补录001.lean#L379) · [第 42 条 · 罚款区间](条文补录001.lean#L398) · [第 43 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 44 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 45 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [柳州市电动车停放充电消防安全规定](原文/柳州市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c) | 11 | [第 1 条 · 地域和事项](条文补录301.lean#L322) · [第 2 条 · 分句条件义务](条文补录601.lean#L157) · [第 3 条 · 并列义务](条文补录401.lean#L210) · [第 4 条 · 及时办理](条文补录1201.lean#L130) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 禁止行为](条文补录001.lean#L550) · [第 8 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 9 条 · 罚款区间](数值规则.lean#L137) · [第 10 条 · 制定编制主体](条文补录2201.lean#L90) · [第 11 条 · 何时开始施行](条文补录001.lean#L568) |
