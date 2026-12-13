# 乐山市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 475 / 475 个可计条号，其中 463 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [乐山大佛世界文化和自然遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十二条　巨型睡佛是由乌尤、凌云、龟城三山轮廓形成的自然景观。对构成巨型睡佛景观要素的山体、植被等进行整体保护、系统修复、综合治理，保持山体及其轮廓的自然形态。
> 加强地质灾害隐患排查，实时监测、联网监控存在地质灾害隐患的山体，对已破损或者存在安全隐患的山体，按照谁管理谁负责、谁破坏谁修复的原则及时修复治理。

[第 12 条 · 第二款山体修复触发条件 · 查看 Lean 形式化](乐山大佛世界文化和自然遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款山体修复触发条件。对已破损或者存在安全隐患的山体，应及时修复治理。 -/
def landformRepairRequiredRule (alreadyDamaged : Bool) (hasSafetyHazard : Bool) : Bool :=
  alreadyDamaged || hasSafetyHazard

theorem landformRepairRequired (alreadyDamaged : Bool) (hasSafetyHazard : Bool) :
    landformRepairRequiredRule alreadyDamaged hasSafetyHazard = true ↔ alreadyDamaged = true ∨ hasSafetyHazard = true := by
  cases alreadyDamaged <;> cases hasSafetyHazard <;> decide

example : landformRepairRequiredRule false true = true := by decide
example : landformRepairRequiredRule false false = false := by decide
```

</details>

> 第十五条　保护岷江、大渡河、青衣江三江汇流自然景观的完整性，建立健全水体、岸线、水上活动的保护管理制度。
> 在乐山大佛保护范围内水域干流和支流沿岸划定生态缓冲带，禁止侵占水域岸线、填河造地等行为，严格控制与生态保护无关的开发活动；在不影响行洪和防洪工程设施安全的前提下，因地制宜建设人工湿地、水源涵养林、河岸生态公益林等生态环境治理与保护工程，大力修复沿江沿河生态系统，提高水环境承载能力。
> 船舶应当按照国家相关规定和标准配备相应的防污设备和器材，船舶产生的垃圾、污水等废弃物、污染物应当收集回收上岸处理，禁止直接向水体排放或者倾倒；严格执行船舶水污染物排放控制标准，淘汰不符合标准要求的高污染、高能耗、老旧落后船舶。
> 乐山大佛保护管理机构应当会同有关部门在征求社会公众意见后，划定禁止游泳、垂钓、捕鱼等污染损害水环境行为的水域和时段，并向社会公布。

[第 15 条 · 第四款划定水域和时段的程序 · 查看 Lean 形式化](乐山大佛世界文化和自然遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款划定水域和时段的程序。乐山大佛保护管理机构应会同有关部门在征求公众意见后划定相关水域和时段，并向社会公布。 -/
def waterAreaDesignationProcedureRule (coordinatesWithDepartments : Bool) (consultsBeforeDesignation : Bool) (publishesDesignation : Bool) : Bool :=
  coordinatesWithDepartments && consultsBeforeDesignation && publishesDesignation

theorem waterAreaDesignationProcedure (coordinatesWithDepartments : Bool) (consultsBeforeDesignation : Bool) (publishesDesignation : Bool) :
    waterAreaDesignationProcedureRule coordinatesWithDepartments consultsBeforeDesignation publishesDesignation = true ↔ coordinatesWithDepartments = true ∧ consultsBeforeDesignation = true ∧ publishesDesignation = true := by
  cases coordinatesWithDepartments <;> cases consultsBeforeDesignation <;> cases publishesDesignation <;> decide

example : waterAreaDesignationProcedureRule true true true = true := by decide
example : waterAreaDesignationProcedureRule true false true = false := by decide
```

</details>

> 第十六条　践行绿水青山就是金山银山理念，建立森林资源保护和培育、森林防火、森林病虫害防治等制度，保障森林生态安全。
> 对古树名木进行调查、鉴定、登记造册，建立档案，设立保护标志，落实保护措施。

[第 16 条 · 第二款古树名木保护 · 查看 Lean 形式化](乐山大佛世界文化和自然遗产保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款古树名木保护。对古树名木进行调查、鉴定、登记造册，建立档案，设立保护标志，落实保护措施。 -/
def heritageTreeProtectionRule (surveyIdentifyRegisterAndArchive : Bool) (markedAndProtected : Bool) : Bool :=
  surveyIdentifyRegisterAndArchive && markedAndProtected

theorem heritageTreeProtection (surveyIdentifyRegisterAndArchive : Bool) (markedAndProtected : Bool) :
    heritageTreeProtectionRule surveyIdentifyRegisterAndArchive markedAndProtected = true ↔ surveyIdentifyRegisterAndArchive = true ∧ markedAndProtected = true := by
  cases surveyIdentifyRegisterAndArchive <;> cases markedAndProtected <;> decide

example : heritageTreeProtectionRule true true = true := by decide
example : heritageTreeProtectionRule true false = false := by decide
```

</details>

> 第十七条　乐山大佛保护范围内禁止下列活动：
> （一）擅自出让或者变相出让世界遗产资源；
> （二）建设污染环境、破坏生态和造成水土流失的设施；
> （三）非法砍伐林木、采挖野生植物、损害古树名木，毁林开垦、毁林采种、砍柴以及违反操作技术规程采脂、挖笋、掘根、剥树皮、过度修枝等毁林行为；
> （四）非法猎捕野生动物；
> （五）在文物古迹、人文景物或者设施上刻划、涂污；
> （六）非法从事开山、采石、垦荒、开矿、取土等破坏地表、地貌的活动；
> （七）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性等物品设施；
> （八）设立各类开发区、度假区，从事别墅建设和房地产开发经营；
> （九）违法建设宾馆、招待所、疗养院及各类培训中心等建筑物、构筑物和其他设施；
> （十）擅自引进外来植物和动物物种；
> （十一）擅自改变水系自然环境现状；
> （十二）在禁止水域、禁止时段游泳、垂钓、捕鱼或者其他污染损害水环境的行为；
> （十三）在禁火区域内吸烟、生火；
> （十四）向水域或者陆地乱扔废弃物；
> （十五）敞放牲畜、违法放牧，建设畜禽养殖场、养殖小区；
> （十六）擅自设置、张贴商业广告；
> （十七）擅自移动或者破坏界碑标识；
> （十八）其他损害世界遗产原真性和完整性、破坏生态环境的行为。

[第 17 条 · 第五项刻划涂污 · 查看 Lean 形式化](乐山大佛世界文化和自然遗产保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项刻划涂污。乐山大佛保护范围内禁止在文物古迹、人文景物或者设施上刻划、涂污。 -/
def heritageDefacementProhibitionRule (insideProtectionScope : Bool) (marksListedSiteOrFacility : Bool) : Bool :=
  insideProtectionScope && marksListedSiteOrFacility

theorem heritageDefacementProhibition (insideProtectionScope : Bool) (marksListedSiteOrFacility : Bool) :
    heritageDefacementProhibitionRule insideProtectionScope marksListedSiteOrFacility = true ↔ insideProtectionScope = true ∧ marksListedSiteOrFacility = true := by
  cases insideProtectionScope <;> cases marksListedSiteOrFacility <;> decide

example : heritageDefacementProhibitionRule true true = true := by decide
example : heritageDefacementProhibitionRule false true = false := by decide
```

</details>

### [乐山市三江岸线保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第二条　乐山市行政区域内三江干流河道管理范围边界向陆域水平延伸一定距离的区域，属于三江岸线保护控制区，其规划、保护、利用、管理等活动，适用本条例。
> 河道管理范围边界内的区域按照《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律法规的规定执行。
> 法律法规对乐山大佛风景名胜区、沙湾大渡河国家湿地公园、饮用水水源保护区等特定地理区域、空间涉及三江岸线保护的规定严于本条例规定的，严格执行有关法律法规的规定。

[第 2 条 · 岸线保护控制区及特定地域 · 查看 Lean 形式化](乐山市三江岸线保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线保护控制区及特定地域。在控制区开展规划、保护、利用或管理适用本条例，特定地域适用更严格规定。 -/
def art2Rule (controlZone coveredActivity specialArea stricter : Bool) : Bool :=
  controlZone && coveredActivity && specialArea && stricter

theorem stricterSpecificProtectionApplies (controlZone coveredActivity specialArea stricter : Bool)
    (h : (controlZone && coveredActivity && specialArea && stricter) = true) : art2Rule controlZone coveredActivity specialArea stricter = true := by
  exact h

example : art2Rule true true true true = true := by decide
example : art2Rule true true true false = false := by decide
```

</details>

> 第七条　严格保护区，是需要实行特殊保护的滨水开敞空间，除事关公共安全及公众利益的生态环境保护、综合立体交通、防灾减灾、休闲健身、历史文化保护传承利用等必要的公共服务设施、基础设施以及国家和省重大项目建设外，禁止从事其他任何开发性、生产性建设活动。
> 严格保护区内，除军事管理区、港口作业区、临港装备制造作业区等经依法批准封闭的特殊管理区外，任何组织和个人不得占用三江岸线破坏滨水开敞空间的连通性和完整性。
> 严格保护区内既有的建（构）筑物及其设施和建设项目，由市、县级人民政府或其确定的主管部门采取措施，实行分区分类管控。不符合三江岸线保护要求的，依法依规逐步予以搬迁；应当给予补偿的，按照有关法律法规的规定执行。

[第 7 条 · 严格保护区开发性或生产性建设 · 查看 Lean 形式化](乐山市三江岸线保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格保护区开发性或生产性建设。严格保护区禁止开发性、生产性建设，法定必要公共服务设施、基础设施和国家、省重大项目属于例外。 -/
def art7Rule (strictZone developmentalOrProductive publicFacility majorProject : Bool) : Bool :=
  strictZone && developmentalOrProductive && !publicFacility && !majorProject

theorem strictZoneDevelopmentProhibited (strictZone developmentalOrProductive publicFacility majorProject : Bool)
    (h : (strictZone && developmentalOrProductive && !publicFacility && !majorProject) = true) : art7Rule strictZone developmentalOrProductive publicFacility majorProject = true := by
  exact h

example : art7Rule true true false false = true := by decide
example : art7Rule true true false true = false := by decide
```

</details>

> 第十五条　市、县级人民政府应当坚持山水林田湖草整体保护、系统修复、综合治理，根据三江岸线保护规划制定岸线生态保护修复、造林绿化等方案，以自然恢复为主、自然恢复与人工修复相结合，组织实施重大生态环境修复工程，加强森林、河流、湿地、山体等生态系统保护修复，因地制宜建设沿江生态缓冲带，科学开展国土绿化，建设林水相依、岸绿景美的绿色生态廊道体系，提升生态系统水源涵养、生物多样性、水土保持、固碳增汇、面源污染缓冲消纳等功能，提升生态保护修复的人文属性，增强岸线生态系统的连通性和完整性，筑牢三江岸线生态屏障。

[第 15 条 · 市县级人民政府岸线修复方案 · 查看 Lean 形式化](乐山市三江岸线保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县级人民政府岸线修复方案。市县级人民政府应依规划制定修复方案，以自然恢复为主并结合人工修复。 -/
def art15Rule (followsPlan naturePrimary combinesAssistedRecovery : Bool) : Bool :=
  followsPlan && naturePrimary && combinesAssistedRecovery

theorem shorelineRestorationPrinciplesMet (followsPlan naturePrimary combinesAssistedRecovery : Bool)
    (h : (followsPlan && naturePrimary && combinesAssistedRecovery) = true) : art15Rule followsPlan naturePrimary combinesAssistedRecovery = true := by
  exact h

example : art15Rule true true true = true := by decide
example : art15Rule true false true = false := by decide
```

</details>

### [乐山市中心城区绿心保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第六条　绿心保护所需经费列入市、市中区人民政府同级财政预算。

[第 6 条 · 财政预算 · 查看 Lean 形式化](乐山市中心城区绿心保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。绿心经费列入市人民政府、市中区人民政府各自同级财政预算。 -/
def greenHeartBudgetRule (municipalBudgetIncludes : Bool) (districtBudgetIncludes : Bool) : Bool :=
  municipalBudgetIncludes && districtBudgetIncludes

theorem greenHeartBudget (municipalBudgetIncludes : Bool) (districtBudgetIncludes : Bool) :
    greenHeartBudgetRule municipalBudgetIncludes districtBudgetIncludes = true ↔ municipalBudgetIncludes = true ∧ districtBudgetIncludes = true := by
  cases municipalBudgetIncludes <;> cases districtBudgetIncludes <;> decide

example : greenHeartBudgetRule true true = true := by decide
example : greenHeartBudgetRule true false = false := by decide
```

</details>

> 第十六条　农业、林业行政主管部门应当会同绿心管理机构维护绿心范围内生物多样性和特有性，加强外来物种和转基因物种监控和管理，防止外来物种的入侵。

[第 16 条 · 绿心保护的会同职责 · 查看 Lean 形式化](乐山市中心城区绿心保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿心保护的会同职责。仅核对绿心范围内维护生物多样性和特有性这一事项的协作主体。农业、林业行政主管部门均须会同绿心管理机构。具体履职措施另核。 -/
def greenHeartJointDuty (agriculture forestry withParkAuthority : Bool) : Bool :=
  agriculture && forestry && withParkAuthority

theorem greenHeartJointDutyAll (a f m : Bool) :
    greenHeartJointDuty a f m = true ↔ a = true ∧ f = true ∧ m = true := by
  cases a <;> cases f <;> cases m <;> decide

example : greenHeartJointDuty true true true = true := rfl
example : greenHeartJointDuty true true false = false := rfl
example : greenHeartJointDuty false true true = false := rfl
```

</details>

### [乐山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3)

索引公布日 2017-04-06。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和报批地方性法规，对市人民政府规章的备案审查，适用本条例。

[第 2 条 · 地方性法规与政府规章备案审查 · 查看 Lean 形式化](乐山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规与政府规章备案审查。地方性法规制定、修改、废止和报批，以及市政府规章备案审查适用本条例。 -/
def art2Rule (localLawAction municipalRuleFilingReview : Bool) : Bool :=
  localLawAction || municipalRuleFilingReview

theorem localLegislativeProcedureCovered (localLawAction municipalRuleFilingReview : Bool)
    (h : (localLawAction || municipalRuleFilingReview) = true) : art2Rule localLawAction municipalRuleFilingReview = true := by
  exact h

example : art2Rule false true = true := by decide
example : art2Rule false false = false := by decide
```

</details>

> 第五十一条　市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在本级人民代表大会会议或者常务委员会会议审议表决一个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。

[第 51 条 · 地方性法规草案报送征询 · 查看 Lean 形式化](乐山市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规草案报送征询。制定、修改或废止地方性法规时，须在审议表决至少一个月前送省人大法制委员会及其常委会法制工作机构征求意见。 -/
def art51Rule (lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore : Bool) : Bool :=
  lawAction && sentToCommittee && sentToWorkingBody && atLeastOneMonthBefore

theorem bothProvincialBodiesConsultedInTime (lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore : Bool)
    (h : (lawAction && sentToCommittee && sentToWorkingBody && atLeastOneMonthBefore) = true) : art51Rule lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore = true := by
  exact h

example : art51Rule true true true true = true := by decide
example : art51Rule true true true false = false := by decide
```

</details>

### [乐山市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第五条　生态环境主管部门对扬尘污染防治实施统一监督管理。
> 城市管理行政执法、住房城乡建设、发展改革、经济信息化、教育、公安、财政、自然资源、交通运输、水行政、农业农村、商务、文化广电旅游、应急管理、市场监督管理、林业园林等有关部门在法律、法规规定和本级人民政府依法确定的职责范围内，协同做好扬尘污染防治监督管理工作。

[第 5 条 · 扬尘污染防治行政监督 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治行政监督。生态环境主管部门实行统一监督，其他有关部门在职责范围内协同。 -/
def art5Rule (relatedDepartment withinRemit : Bool) : Bool :=
  relatedDepartment && withinRemit

theorem relatedDepartmentCoordinatesWithinRemit (relatedDepartment withinRemit : Bool)
    (h : (relatedDepartment && withinRemit) = true) : art5Rule relatedDepartment withinRemit = true := by
  exact h

example : art5Rule true true = true := by decide
example : art5Rule true false = false := by decide
```

</details>

> 第十条　城镇建成区和其他人口集中地区，以及公路两侧一定范围等需要重点保护的区域内的房屋建筑、交通、水利等建设工程施工，应当采取下列措施防治扬尘污染：
> （一）施工单位在施工工地公示扬尘污染防治措施、负责人、监督管理主管部门以及举报电话等信息；
> （二）施工工地按照规范要求设置围墙或者硬质密闭围挡，并安装喷淋等防尘设施，围挡应当坚固、稳定、整洁、美观；
> （三）对施工现场进出口通道、场内道路、材料存放区、加工区等场所地坪硬化，或者铺设其他功能相当的材料，并采取洒水、冲洗等防尘措施；对施工作业以外的其他裸露地面进行覆盖或者临时绿化；
> （四）施工现场出入口设置车辆冲洗设施，出场前对车身及车轮进行清理；
> （五）施工脚手架外侧设置符合标准的密目防尘网（布），拆除时采取洒水等防尘措施；
> （六）土方施工、主体施工、总坪施工以及拆除、爆破、切割、钻孔、凿槽等易产生扬尘的作业，采取洒水或者喷淋等防尘措施；
> （七）使用预拌混凝土、预拌砂浆等建筑材料；按照国家和省有关规定可以现场搅拌的，采取密闭搅拌方式，禁止现场露天搅拌；
> （八）建筑土方、工程渣土、建筑垃圾及时清运；在场地内堆存的，采用密闭式防尘网遮盖；
> （九）按照国家和省有关规定需要安装在线监测和视频监控设备的，应当安装并与有关部门联网；
> （十）法律、法规规定的其他措施。
> 市、县级人民政府和乡（镇）人民政府、街道办事处应当参照前款规定，推动农村自建房等建设活动扬尘污染防治。
> 市、县级人民政府应当推动建造方式创新，推广装配式建筑和绿色建材，加强建设工程扬尘污染源头治理。

[第 10 条 · 重点区域施工信息公示 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点区域施工信息公示。重点保护区域建设工程的施工单位须公示防治措施、负责人、主管部门及举报电话。 -/
def art10Rule (coveredSite measuresPosted contactPosted authorityPosted hotlinePosted : Bool) : Bool :=
  coveredSite && !(measuresPosted && contactPosted && authorityPosted && hotlinePosted)

theorem requiredConstructionDisclosureMissing (coveredSite measuresPosted contactPosted authorityPosted hotlinePosted : Bool)
    (h : (coveredSite && !(measuresPosted && contactPosted && authorityPosted && hotlinePosted)) = true) : art10Rule coveredSite measuresPosted contactPosted authorityPosted hotlinePosted = true := by
  exact h

example : art10Rule true true true true false = true := by decide
example : art10Rule true true true true true = false := by decide
```

</details>

> 第十二条　在城镇建成区和其他人口集中地区进行房屋或者其他建（构）筑物拆除工程施工，除执行本条例第十条第二项、第四项、第五项、第六项、第八项规定外，还应当采取下列措施防治扬尘污染：
> （一）对拟拆除物体先喷淋、后拆除，拆除过程中持续加压洒水或者喷淋，整理破碎构建和收储废料作业采取有效防尘措施；
> （二）城市主要干道、景观地区、繁华区域的拆除工程，设置防护排架并外挂密目防尘网；
> （三）未完全拆除或者需要停止拆除施工超过一个月的，使用防尘网围挡建（构）筑物；
> （四）拆除工程已完工的，及时移交拆除工程委托人接管场地；不能及时移交的，拆除单位应当对裸露地面采取覆盖等防尘措施；
> （五）法律、法规规定的其他措施。

[第 12 条 · 适用区域拆除施工的场地移交 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用区域拆除施工的场地移交。已完工拆除工程须及时移交；不能及时移交时拆除单位须采取裸地防尘措施。 -/
def art12Rule (coveredArea finished timelyHandoverPossible : Bool) : Bool :=
  coveredArea && finished && !timelyHandoverPossible

theorem completedDemolitionGroundProtectionRequired (coveredArea finished timelyHandoverPossible : Bool)
    (h : (coveredArea && finished && !timelyHandoverPossible) = true) : art12Rule coveredArea finished timelyHandoverPossible = true := by
  exact h

example : art12Rule true true false = true := by decide
example : art12Rule true true true = false := by decide
```

</details>

> 第十三条　在城镇建成区和其他人口集中地区进行建（构）筑物外部装饰装修工程施工，除执行本条例第十条第二项、第四项、第五项、第六项、第八项规定外，还应当设置立体防尘网（布）或者采取其他有效措施防治扬尘污染。

[第 13 条 · 适用区域建构筑物外部装修附加防尘 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用区域建构筑物外部装修附加防尘。城镇建成区及其他人口集中地区的外部装饰装修须设置立体防尘网或采取其他有效措施。 -/
def art13Rule (coveredExteriorWork netInstalled otherEffectiveMeasure : Bool) : Bool :=
  coveredExteriorWork && (netInstalled || otherEffectiveMeasure)

theorem exteriorDecorationSupplementaryProtectionMet (coveredExteriorWork netInstalled otherEffectiveMeasure : Bool)
    (h : (coveredExteriorWork && (netInstalled || otherEffectiveMeasure)) = true) : art13Rule coveredExteriorWork netInstalled otherEffectiveMeasure = true := by
  exact h

example : art13Rule true false true = true := by decide
example : art13Rule true false false = false := by decide
```

</details>

> 第十五条　城镇园林绿化施工和养护作业应当采取下列措施防治扬尘污染：
> （一）种植土、弃土、余土以及其他作业物料及时清运；不能及时清运的，采取覆盖、洒水等防尘措施；
> （二）栽植行道树时，所挖洞穴不能及时栽植的，对种植土和所挖树穴采取覆盖、洒水等防尘措施；
> （三）道路两旁、中心隔离带、分车带进行绿化时，回填土边缘应当低于路沿石；
> （四）法律、法规规定的其他措施。

[第 15 条 · 城镇园林绿化作业物料管理 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇园林绿化作业物料管理。作业物料应及时清运；不能及时清运时应采取覆盖、洒水等防尘措施。 -/
def art15Rule (urbanLandscaping workMaterial promptRemovalPossible : Bool) : Bool :=
  urbanLandscaping && workMaterial && !promptRemovalPossible

theorem landscapingMaterialProtectionRequired (urbanLandscaping workMaterial promptRemovalPossible : Bool)
    (h : (urbanLandscaping && workMaterial && !promptRemovalPossible) = true) : art15Rule urbanLandscaping workMaterial promptRemovalPossible = true := by
  exact h

example : art15Rule true true false = true := by decide
example : art15Rule true true true = false := by decide
```

</details>

> 第十八条　贮存矿石、矿渣、砂石、水泥、煤炭、建筑垃圾、石灰等易产生扬尘的物料堆放场所应当采取下列措施防治扬尘污染：
> （一）采用密闭方式贮存；不能密闭的，设置不低于堆放物高度的严密围挡，或者采取其他有效覆盖措施；
> （二）装卸物料采取密闭或者喷淋等防尘措施；
> （三）法律、法规规定的其他措施。

[第 18 条 · 易产生扬尘物料堆场贮存 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易产生扬尘物料堆场贮存。应密闭贮存；无法密闭时须设置高度达标的严密围挡或采取其他有效覆盖。 -/
def art18Rule (enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover : Bool) : Bool :=
  enclosed || (!enclosurePossible && ((tightBarrier && heightSufficient) || otherEffectiveCover))

theorem dustyStorageProtectionMet (enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover : Bool)
    (h : (enclosed || (!enclosurePossible && ((tightBarrier && heightSufficient) || otherEffectiveCover))) = true) : art18Rule enclosurePossible enclosed tightBarrier heightSufficient otherEffectiveCover = true := by
  exact h

example : art18Rule false false true true false = true := by decide
example : art18Rule false false true false false = false := by decide
```

</details>

> 第十九条　运输矿石、矿渣、煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆，应当采取下列措施防治扬尘污染：
> （一）出场前对车身及车轮进行清理，车辆经除泥、冲洗干净后方可上路行驶，并保持车容整洁；
> （二）上路行驶应当采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒；
> （三）须经公安机关核定运输时间、运输路线的，按照核定的时间和路线行驶；
> （四）法律、法规规定的其他措施。
> 市、县级人民政府应当建立建筑垃圾分类处理制度，加强建筑垃圾填埋消纳设施建设，保障处置安全，推进综合利用，防止污染环境。
> 市、县级人民政府应当推行建筑垃圾、工程渣土专业化运输，划定实行建筑垃圾、工程渣土专业化运输的区域。

[第 19 条 · 散装及流体物料车辆核定要求 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装及流体物料车辆核定要求。需要公安机关核定运输时间、路线的车辆，须同时按核定时段与路线行驶。 -/
def art19Rule (approvalRequired timeCompliant routeCompliant : Bool) : Bool :=
  approvalRequired && !(timeCompliant && routeCompliant)

theorem approvedTransportConditionsBreached (approvalRequired timeCompliant routeCompliant : Bool)
    (h : (approvalRequired && !(timeCompliant && routeCompliant)) = true) : art19Rule approvalRequired timeCompliant routeCompliant = true := by
  exact h

example : art19Rule true true false = true := by decide
example : art19Rule false true false = false := by decide
```

</details>

> 第三十四条　企业事业单位和其他生产经营者违反本条例规定，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续实施该违法行为的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。

[第 34 条 · 原处罚机关按日连续处罚权限 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原处罚机关按日连续处罚权限。受罚款罚且责令改正的生产经营主体，经原处罚机关复查发现继续实施违法的，可自改正命令次日起按原数额按日处罚。 -/
def art34Rule (coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay : Bool) : Bool :=
  coveredOperator && fined && correctionOrdered && originalAuthority && recheckContinued && afterOrderDay

theorem dailyPenaltyAuthorized (coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay : Bool)
    (h : (coveredOperator && fined && correctionOrdered && originalAuthority && recheckContinued && afterOrderDay) = true) : art34Rule coveredOperator fined correctionOrdered originalAuthority recheckContinued afterOrderDay = true := by
  exact h

example : art34Rule true true true true true true = true := by decide
example : art34Rule true true true true false true = false := by decide
```

</details>

> 第三十七条　本条例自2021年1月1日起施行。

[第 37 条 · 施行日期 · 查看 Lean 形式化](乐山市扬尘污染防治条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。以公历年月日的顺序编码比较本条例施行日。 -/
def art37Rule (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem ordinanceInForceFromEffectiveDate (date : Nat)
    (h : 20210101 ≤ date) : art37Rule date = true := by
  simp [art37Rule, h]

example : art37Rule 20210101 = true := by decide
example : art37Rule 20201231 = false := by decide
```

</details>

### [乐山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十一条　在历史文化保护方面，遵守下列行为规范：
> （一）保护峨眉山—乐山大佛世界文化和自然遗产、夹江东风堰世界灌溉工程遗产，遵守《峨眉山世界文化和自然遗产保护条例》、《乐山大佛世界文化和自然遗产保护条例》以及相关法律法规，维护世界遗产的原真性和完整性；
> （二）保护嘉州古城、清溪古镇、箭板镇顺河古街等乐山历史文化名城、名镇和传统村落，保护郭沫若故居等文物古迹；
> （三）保护和传承竹纸制作技艺、峨眉武术、沐川草龙和夹江年画等非物质文化遗产；
> （四）挖掘、整理和合理利用历史文化资源，开展文化展示、非遗传承、爱国教育和民俗活动；
> （五）其他历史文化保护的行为规范。

[第 11 条 · 第一项世界遗产保护 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项世界遗产保护。同时维护世界遗产原真性和完整性。 -/
def worldHeritagePreservationRule (authenticityPreserved : Bool) (integrityPreserved : Bool) : Bool :=
  authenticityPreserved && integrityPreserved

theorem worldHeritagePreservation (authenticityPreserved : Bool) (integrityPreserved : Bool) :
    worldHeritagePreservationRule authenticityPreserved integrityPreserved = true ↔ authenticityPreserved = true ∧ integrityPreserved = true := by
  cases authenticityPreserved <;> cases integrityPreserved <;> decide

example : worldHeritagePreservationRule true true = true := by decide
example : worldHeritagePreservationRule true false = false := by decide
```

</details>

> 第十二条　在生态文明方面，遵守下列行为规范：
> （一）保护峨眉山—乐山大佛、黑竹沟、大风顶、绿心等生态环境，维护生态系统多样性和生物多样性，保持动植物基因库的原始特性；
> （二）保护岷江、大渡河、青衣江干流、支流以及湖泊、湿地原生态自然山水格局和原真性地域人文资源，遵守《乐山市三江岸线保护条例》以及相关法律法规，不违规占用水域、滩涂、岸线，不违规倾倒排泄物、污染物和废弃物；
> （三）保护野生动物，不破坏野生动物栖息地，不非法捕捉、猎杀、买卖、食用野生动物，不非法买卖、食用野生动物制品；
> （四）不违法违规垂钓、捕捞水生生物，不放流不符合生态要求的水生生物；
> （五）科学开展国土绿化，保护和培育森林植被，保护珙桐、桫椤等珍稀野生植物，保护野生中药材资源，严格执行政府禁火令，严防森林火灾；
> （六）不违规露天焚烧垃圾、秸秆、落叶等产生烟尘污染的物质，控制化学洗涤剂、化肥、农药的过量使用，防止环境污染；
> （七）爱护绿地、公园，不攀折花草树木，不侵占或者损毁草坪；
> （八）其他维护生态文明的行为规范。

[第 12 条 · 第二项三江等水域岸线维护 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项三江等水域岸线维护。不得违规占用水域、滩涂、岸线。 -/
def unlawfulWaterfrontOccupationRule (occupiesProtectedArea : Bool) (occupationViolatesRules : Bool) : Bool :=
  occupiesProtectedArea && occupationViolatesRules

theorem unlawfulWaterfrontOccupation (occupiesProtectedArea : Bool) (occupationViolatesRules : Bool) :
    unlawfulWaterfrontOccupationRule occupiesProtectedArea occupationViolatesRules = true ↔ occupiesProtectedArea = true ∧ occupationViolatesRules = true := by
  cases occupiesProtectedArea <;> cases occupationViolatesRules <;> decide

example : unlawfulWaterfrontOccupationRule true true = true := by decide
example : unlawfulWaterfrontOccupationRule false true = false := by decide
```

</details>

> 第十四条　在公共场所文明方面，遵守下列行为规范：
> （一）遵循公共礼仪，言行举止得体，礼貌待人，着装整洁；
> （二）讲究公共卫生，保持公共场所干净整洁，文明如厕，不乱扔垃圾，咳嗽、打喷嚏时遮掩口鼻，患有传染性疾病时遵守医疗卫生防疫规定；
> （三）不在禁止吸烟的场所吸烟或者使用产生烟雾的香烟替代品；
> （四）控制噪声污染，公共场所轻声接打电话，依照规定使用外放音响设施、设备，控制外放音量，不影响他人正常的工作和生活；
> （五）娱乐、健身时合理使用场地、设施、设备，不以噪音或者其他方式影响他人；
> （六）维护公共秩序，遵从公共场所“一米线”等文明标识的引导，等候服务有序排队，乘坐电梯先出后进，上下楼梯靠右侧通行；
> （七）爱护公共设施，合理使用和保护园林绿化、文化娱乐、道路照明、城乡绿道等设施，不在公共设施设备上乱涂乱画或者张贴小广告；
> （八）不违规摆摊设点、占道经营；
> （九）集贸市场管理人应当加强市场环境卫生管理，保持市场及周边环境整洁有序；
> （十）设置门店牌匾应当符合城市管理有关要求，遵循公序良俗，体现城市人文特色和业态特点，并与区域环境、建筑风格相协调；
> （十一）其他维护公共场所文明的行为规范。

[第 14 条 · 第三项公共场所吸烟 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项公共场所吸烟。禁烟场所不得吸烟或使用产生烟雾的香烟替代品。 -/
def publicSmokingProhibitionRule (smokeFreeVenue : Bool) (smokingOrSmokeProducingSubstitute : Bool) : Bool :=
  smokeFreeVenue && smokingOrSmokeProducingSubstitute

theorem publicSmokingProhibition (smokeFreeVenue : Bool) (smokingOrSmokeProducingSubstitute : Bool) :
    publicSmokingProhibitionRule smokeFreeVenue smokingOrSmokeProducingSubstitute = true ↔ smokeFreeVenue = true ∧ smokingOrSmokeProducingSubstitute = true := by
  cases smokeFreeVenue <;> cases smokingOrSmokeProducingSubstitute <;> decide

example : publicSmokingProhibitionRule true true = true := by decide
example : publicSmokingProhibitionRule false true = false := by decide
```

</details>

> 第十五条　在交通文明方面，遵守下列行为规范：
> （一）文明驾驶，行经斑马线礼让行人，不随意鸣笛，在出入口和拥堵缓行路段等道路互相礼让、有序通行，通过积水路段防止积水溅起妨碍他人；
> （二）文明停车，在划定的停车位内按规定的朝向规范停放车辆，不占用无障碍停车位、盲道等无障碍设施；
> （三）文明营运，营运车辆驾驶人不得实施甩客、欺客和拒载等行为，做到用语文明、服务规范；
> （四）文明乘车，公共交通工具乘坐人不得实施滋扰其他乘客、占座等行为，遵从引导、自觉排队、先下后上，主动为老弱病残孕等有需要的乘客让座；
> （五）文明骑行，骑行摩托车、电动自行车不实施乱穿道路、违规载人载物等违反交通规则的行为，不加装遮阳伞、雨棚等妨碍行车安全的装置，规范佩戴头盔，注意避让行人和其他车辆；
> （六）文明行路，行人不实施违反交通信号指示乱穿道路等行为，通过路口或者横过道路时不嬉闹、不攀爬道路隔离设施；
> （七）爱护共享交通工具，规范有序使用和停放；
> （八）机动车驾乘人员不得向外抛掷物品；
> （九）其他维护交通文明的行为规范。

[第 15 条 · 第三项文明营运 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项文明营运。营运车辆驾驶人不得甩客、欺客或拒载。 -/
def commercialDriverMisconductRule (commercialVehicleDriver : Bool) (abandonsDeceivesOrRefusesPassenger : Bool) : Bool :=
  commercialVehicleDriver && abandonsDeceivesOrRefusesPassenger

theorem commercialDriverMisconduct (commercialVehicleDriver : Bool) (abandonsDeceivesOrRefusesPassenger : Bool) :
    commercialDriverMisconductRule commercialVehicleDriver abandonsDeceivesOrRefusesPassenger = true ↔ commercialVehicleDriver = true ∧ abandonsDeceivesOrRefusesPassenger = true := by
  cases commercialVehicleDriver <;> cases abandonsDeceivesOrRefusesPassenger <;> decide

example : commercialDriverMisconductRule true true = true := by decide
example : commercialDriverMisconductRule false true = false := by decide
```

</details>

> 第十六条　在网络文明方面，遵守下列行为规范：
> （一）尊重他人合法权益，不得利用网络进行侵犯他人名誉、隐私、知识产权和其他合法权益等活动；
> （二）文明互动，理性表达，抵制谩骂、侮辱、诽谤、恐吓等网络暴力行为；
> （三）传播先进文化，抵制恐怖、暴力、迷信、色情、低俗等不良信息；
> （四）不传播含有丑化民族形象、破坏国家统一和诋毁英模烈士的言论、图片等信息；
> （五）抵制网络谣言，不造谣、不信谣、不传谣；
> （六）互联网上网服务营业场所的经营者不得接纳未成年人进入营业场所，应当在营业场所入口处的显著位置悬挂未成年人禁入标志；
> （七）网络信息内容服务平台应当加强本平台网络信息内容生态治理，培育积极健康、向上向善的网络文化；
> （八）其他维护网络文明的行为规范。

[第 16 条 · 第六项禁入标志 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项禁入标志。上网服务营业场所经营者应在入口处显著位置悬挂未成年人禁入标志。 -/
def internetVenueSignRule (minorEntryBanSignAtEntrance : Bool) (signConspicuous : Bool) : Bool :=
  minorEntryBanSignAtEntrance && signConspicuous

theorem internetVenueSign (minorEntryBanSignAtEntrance : Bool) (signConspicuous : Bool) :
    internetVenueSignRule minorEntryBanSignAtEntrance signConspicuous = true ↔ minorEntryBanSignAtEntrance = true ∧ signConspicuous = true := by
  cases minorEntryBanSignAtEntrance <;> cases signConspicuous <;> decide

example : internetVenueSignRule true true = true := by decide
example : internetVenueSignRule true false = false := by decide
```

</details>

> 第十八条　在医疗文明方面，遵守下列行为规范：
> （一）医务人员应当恪守医德，关心爱护、平等对待患者，尊重患者的知情权和隐私权，维护患者合法权益；
> （二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范，不对患者实施过度医疗；
> （三）遵守诊疗制度和医疗卫生服务秩序，不影响医务人员的诊疗活动；
> （四）尊重和理解医务人员，通过合法途径处理医疗纠纷，不扰乱医疗秩序；
> （五）其他维护医疗文明的行为规范。

[第 18 条 · 第四项医疗纠纷处理 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项医疗纠纷处理。通过合法途径处理医疗纠纷，并且不得扰乱医疗秩序。 -/
def medicalDisputeConductRule (usesLawfulChannel : Bool) (maintainsMedicalOrder : Bool) : Bool :=
  usesLawfulChannel && maintainsMedicalOrder

theorem medicalDisputeConduct (usesLawfulChannel : Bool) (maintainsMedicalOrder : Bool) :
    medicalDisputeConductRule usesLawfulChannel maintainsMedicalOrder = true ↔ usesLawfulChannel = true ∧ maintainsMedicalOrder = true := by
  cases usesLawfulChannel <;> cases maintainsMedicalOrder <;> decide

example : medicalDisputeConductRule true true = true := by decide
example : medicalDisputeConductRule true false = false := by decide
```

</details>

> 第十九条　在社区文明方面，遵守下列行为规范：
> （一）不违法违规将住宅改变为经营性用房；
> （二）不私搭乱建，不擅自改变、破坏建筑物结构和外观；
> （三）不占用共有楼梯间、楼道、巷道，不占用、堵塞、封闭疏散通道、消防通道、安全出口，不侵占公共绿地、物业共用部位及共用设施设备；
> （四）不从建筑物内向外抛掷物品；
> （五）不私拉乱接电源，不在楼梯间、公共门厅、安全出口泊车充电；
> （六）控制室内活动噪音，避免干扰他人正常生活；
> （七）文明饲养宠物，采取控制宠物牵引绳等必要措施，避免伤害、惊扰他人，及时清理宠物粪便；
> （八）不在城镇建成区内饲养家禽家畜，不占用公共区域种植蔬果；
> （九）其他维护社区文明的行为规范。

[第 19 条 · 第一项住宅用途变更 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项住宅用途变更。不得违法违规将住宅改为经营性用房。 -/
def unlawfulResidentialConversionRule (convertsResidenceToBusinessUse : Bool) (conversionViolatesRules : Bool) : Bool :=
  convertsResidenceToBusinessUse && conversionViolatesRules

theorem unlawfulResidentialConversion (convertsResidenceToBusinessUse : Bool) (conversionViolatesRules : Bool) :
    unlawfulResidentialConversionRule convertsResidenceToBusinessUse conversionViolatesRules = true ↔ convertsResidenceToBusinessUse = true ∧ conversionViolatesRules = true := by
  cases convertsResidenceToBusinessUse <;> cases conversionViolatesRules <;> decide

example : unlawfulResidentialConversionRule true true = true := by decide
example : unlawfulResidentialConversionRule false true = false := by decide
```

</details>

> 第二十二条　在家庭文明方面，遵守下列行为规范：
> （一）尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结，树立优良家风，弘扬家庭美德；
> （二）家庭成员之间互相扶持，不得遗弃、虐待，不得实施家庭暴力；
> （三）成年子女对父母履行赡养、扶助和保护的义务，关心照料和看望问候父母；
> （四）监护人对未成年人不溺爱、不放任、不纵容，正确履行监护职责和抚养、家庭教育义务；
> （五）其他维护家庭文明的行为规范。

[第 22 条 · 第三项成年子女对父母的义务 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项成年子女对父母的义务。成年子女应履行赡养、扶助和保护义务，并关心照料、看望问候父母。 -/
def adultChildDutiesRule (supportsAssistsAndProtects : Bool) (caresForAndVisitsParents : Bool) : Bool :=
  supportsAssistsAndProtects && caresForAndVisitsParents

theorem adultChildDuties (supportsAssistsAndProtects : Bool) (caresForAndVisitsParents : Bool) :
    adultChildDutiesRule supportsAssistsAndProtects caresForAndVisitsParents = true ↔ supportsAssistsAndProtects = true ∧ caresForAndVisitsParents = true := by
  cases supportsAssistsAndProtects <;> cases caresForAndVisitsParents <;> decide

example : adultChildDutiesRule true true = true := by decide
example : adultChildDutiesRule true false = false := by decide
```

</details>

> 第二十八条　市、县级人民政府应当按照全国文明城市创建标准，科学规划、合理布局，建设完善下列设施：
> （一）道路、桥梁、隔离带和交通标志标线等交通设施；
> （二）人行横道、过街天桥、地下通道、绿化照明和停车场及充电桩等市政设施；
> （三）盲道、无障碍坡道、残疾人专用停车泊位和电梯等设施以及公共聚集场所的急救设施；
> （四）行政区划、住宅小区、街道、楼栋和门牌等地名标志设施；
> （五）景区、景点的指示标志，界碑、世界遗产徽志、标志说明等旅游服务设施；
> （六）未成年人活动场所及服务设施；
> （七）体育场（馆）、文化馆（站）、图书馆和影剧院等公共文化设施；
> （八）公园、广场等休闲娱乐场所公共设施；
> （九）商场、超市、农贸市场和集市市场等经营场所服务设施；
> （十）公共厕所、垃圾存放清运和污水收集处理等环卫设施；
> （十一）广告栏、宣传栏等广告宣传设施；
> （十二）其他与文明行为促进有关的设施。
> 相关部门和经营管理单位应当加强对前款设施的日常维护和管理，保证设施完好、使用安全、整洁有序、干净卫生。

[第 28 条 · 第二款设施维护 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款设施维护。相关部门和经营管理单位应加强日常维护和管理，并保证设施完好、安全、整洁卫生。 -/
def civicFacilityMaintenanceRule (routineMaintenanceAndManagement : Bool) (intactSafeOrderlyAndClean : Bool) : Bool :=
  routineMaintenanceAndManagement && intactSafeOrderlyAndClean

theorem civicFacilityMaintenance (routineMaintenanceAndManagement : Bool) (intactSafeOrderlyAndClean : Bool) :
    civicFacilityMaintenanceRule routineMaintenanceAndManagement intactSafeOrderlyAndClean = true ↔ routineMaintenanceAndManagement = true ∧ intactSafeOrderlyAndClean = true := by
  cases routineMaintenanceAndManagement <;> cases intactSafeOrderlyAndClean <;> decide

example : civicFacilityMaintenanceRule true true = true := by decide
example : civicFacilityMaintenanceRule true false = false := by decide
```

</details>

> 第三十二条　市、县级精神文明建设工作机构对有关单位未履行文明行为促进工作职责的，可以会同有关主管部门发出提示函，要求其限期改正；拒不改正的，自责令改正之日起不得参加下一届本市文明称号评选；已经获得文明称号的，依法提请撤销其称号。

[第 32 条 · 拒不改正与下一届评选 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正与下一届评选。有关单位受责令改正后拒不改正的，自责令改正之日起不得参加下一届本市文明称号评选。 -/
def civilTitleIneligibilityRule (correctionOrdered : Bool) (refusesCorrection : Bool) : Bool :=
  correctionOrdered && refusesCorrection

theorem civilTitleIneligibility (correctionOrdered : Bool) (refusesCorrection : Bool) :
    civilTitleIneligibilityRule correctionOrdered refusesCorrection = true ↔ correctionOrdered = true ∧ refusesCorrection = true := by
  cases correctionOrdered <;> cases refusesCorrection <;> decide

example : civilTitleIneligibilityRule true true = true := by decide
example : civilTitleIneligibilityRule true false = false := by decide
```

</details>

> 第三十六条　违反本条例规定，应当受到罚款行政处罚的，违法行为人可以向实施该行政处罚的行政机关申请参加志愿者组织、助残、助医、维持道路交通、社会治安公共秩序等公益性社会服务，行政机关可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政机关认定的，可以依法从轻、减轻或者不予罚款处罚。

[第 36 条 · 罚款裁量条件 · 查看 Lean 形式化](乐山市文明行为促进条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款裁量条件。对本应受罚款的行为人，完成相应公益服务且经相关行政机关认定的，可以依法从轻、减轻或者不予罚款。 -/
def serviceBasedFineDiscretionRule (liableToFine : Bool) (completedAssignedService : Bool) (recognizedByAuthority : Bool) : Bool :=
  liableToFine && completedAssignedService && recognizedByAuthority

theorem serviceBasedFineDiscretion (liableToFine : Bool) (completedAssignedService : Bool) (recognizedByAuthority : Bool) :
    serviceBasedFineDiscretionRule liableToFine completedAssignedService recognizedByAuthority = true ↔ liableToFine = true ∧ completedAssignedService = true ∧ recognizedByAuthority = true := by
  cases liableToFine <;> cases completedAssignedService <;> cases recognizedByAuthority <;> decide

example : serviceBasedFineDiscretionRule true true true = true := by decide
example : serviceBasedFineDiscretionRule true true false = false := by decide
```

</details>

### [乐山市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212)

2025年4月28日通过，2025年5月28日四川省人大常委会批准，2025年5月30日公布。

> 第十六条　海绵城市建设内容纳入建设工程竣工验收范围，未经验收或者验收不合格的，不得交付使用。
> 建设单位应当在工程竣工验收合格后，向城市建设档案管理机构移交符合规定的海绵城市建设工程档案资料。

[第 16 条 · 全文 · 查看 Lean 形式化](乐山市海绵城市建设管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Acceptance where
  | pending
  | failed
  | passed
  deriving DecidableEq

def meetsArticleDeliveryCondition (includedInAcceptance : Bool) (result : Acceptance) : Prop :=
  includedInAcceptance = true ∧ result = .passed

def mustTransferArchives (completionAcceptance : Acceptance) : Prop :=
  completionAcceptance = .passed

theorem delivery_requires_inclusion_and_passed_acceptance (includedInAcceptance : Bool)
    (result : Acceptance) (h : meetsArticleDeliveryCondition includedInAcceptance result) :
    includedInAcceptance = true ∧ result = .passed := h

example : meetsArticleDeliveryCondition true .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition false .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .pending := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .failed := by unfold meetsArticleDeliveryCondition; decide
example : mustTransferArchives .passed := by unfold mustTransferArchives; decide
example : ¬ mustTransferArchives .pending := by unfold mustTransferArchives; decide
```

</details>

### [乐山市畜禽水产养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内，规模以下畜禽养殖专业户、散养户（以下统称畜禽养殖者）和水产养殖者从事以经营为目的的养殖活动的污染防治，其具体认定标准由市人民政府制定并公布。
> 畜禽规模养殖污染防治依照国务院《畜禽规模养殖污染防治条例》执行。

[第 2 条 · 养殖污染防治行政适用范围 · 查看 Lean 形式化](乐山市畜禽水产养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖污染防治行政适用范围。乐山市内经营性规模以下畜禽养殖或经营性水产养殖的污染防治适用本条例。 -/
def art2Rule (inCity commercial belowScaleLivestock aquaculture : Bool) : Bool :=
  inCity && commercial && (belowScaleLivestock || aquaculture)

theorem commercialAquacultureWithinScope (inCity commercial belowScaleLivestock aquaculture : Bool)
    (h : (inCity && commercial && (belowScaleLivestock || aquaculture)) = true) : art2Rule inCity commercial belowScaleLivestock aquaculture = true := by
  exact h

example : art2Rule true true false true = true := by decide
example : art2Rule true false false true = false := by decide
```

</details>

> 第十四条　染疫畜禽和水生动物、病死畜禽和水生动物、病害畜禽和水生动物产品，应当按照有关法律法规和国家规定进行深埋、化制、焚烧等无害化处理，不得随意处置。鼓励交由专业无害化处理单位集中处理，市、县级人民政府对处理费用按照国家有关规定给予适当补助。

[第 14 条 · 市、县级人民政府对处理费用的补助 · 查看 Lean 形式化](乐山市畜禽水产养殖污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级人民政府对处理费用的补助。市、县级人民政府对本条所涉处理费用，按照国家有关规定给予适当补助。 -/
inductive SubsidyAuthority where
  | cityGovernment
  | countyGovernment
  | townshipGovernment
  deriving DecidableEq

def Article14SubsidyDuty (authority : SubsidyAuthority)
    (coveredCost meetsNationalRules : Prop) : Prop :=
  (authority = .cityGovernment ∨ authority = .countyGovernment) ∧
    coveredCost ∧ meetsNationalRules

theorem subsidyDutyForCityAndCounty {coveredCost meetsNationalRules : Prop}
    (cost : coveredCost) (rules : meetsNationalRules) :
    Article14SubsidyDuty .cityGovernment coveredCost meetsNationalRules ∧
      Article14SubsidyDuty .countyGovernment coveredCost meetsNationalRules :=
  ⟨⟨Or.inl rfl, cost, rules⟩, ⟨Or.inr rfl, cost, rules⟩⟩

example : Article14SubsidyDuty .countyGovernment True True :=
  (subsidyDutyForCityAndCounty True.intro True.intro).2

example : ¬ Article14SubsidyDuty .townshipGovernment True True := by
  unfold Article14SubsidyDuty
  decide

example : ¬ Article14SubsidyDuty .cityGovernment True False := by
  unfold Article14SubsidyDuty
  decide
```

</details>

### [乐山市集中式饮用水水源保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十二条　单一水源供水城镇的县（市、区）人民政府应当建设应急水源或者备用水源，并按照集中式饮用水水源相关规定实施保护和管理，保障可以及时启用。

[第 12 条 · 单一水源城镇储备水源建设 · 查看 Lean 形式化](乐山市集中式饮用水水源保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单一水源城镇储备水源建设。单一水源供水城镇的县级政府应建设应急水源或备用水源，并按相关规定保护管理，保障及时启用。 -/
def reserveWaterSupplyProvisionRule (hasEmergencySource : Bool) (hasBackupSource : Bool) (managedUnderWaterSourceRules : Bool) (availablePromptly : Bool) : Bool :=
  (hasEmergencySource || hasBackupSource) && managedUnderWaterSourceRules && availablePromptly

theorem reserveWaterSupplyProvision (hasEmergencySource : Bool) (hasBackupSource : Bool) (managedUnderWaterSourceRules : Bool) (availablePromptly : Bool) :
    reserveWaterSupplyProvisionRule hasEmergencySource hasBackupSource managedUnderWaterSourceRules availablePromptly = true ↔ (hasEmergencySource = true ∨ hasBackupSource = true) ∧ managedUnderWaterSourceRules = true ∧ availablePromptly = true := by
  cases hasEmergencySource <;> cases hasBackupSource <;> cases managedUnderWaterSourceRules <;> cases availablePromptly <;> decide

example : reserveWaterSupplyProvisionRule false true true true = true := by decide
example : reserveWaterSupplyProvisionRule true false true false = false := by decide
```

</details>

> 第十六条　集中式饮用水水源准保护区内禁止下列行为：
> （一）设置排污口；
> （二）建设畜禽养殖场、养殖小区；
> （三）使用剧毒、高毒、高残留农药或者滥用化肥；
> （四）丢弃农药、农药包装物或者清洗施药器械；
> （五）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
> （六）向水体排放油类、酸液、碱液或者有毒废液；
> （七）在水体清洗装贮过油类或者有毒污染物的车辆和容器；
> （八）向水体排放、倾倒废水、含病原体的污水、放射性固体废物；
> （九）向水体排放、倾倒工业废渣、城镇垃圾和医疗垃圾等其他废弃物；
> （十）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
> （十一）船舶向水体倾倒垃圾或者排放残油、废油以及含油污水、生活污水；
> （十二）设置化工原料、矿物油类及有毒有害矿产品的贮存场所，以及工业固体废物和危险废物的堆放、转运、贮存、处置的设施、场所；
> （十三）设置生活垃圾堆放、转运和填埋场所；
> （十四）进行可能严重影响饮用水水源水质的矿产勘查、开采等活动；
> （十五）非更新性、非抚育性砍伐和破坏饮用水水源涵养林、护岸林和其他植被；
> （十六）炸鱼、毒鱼、电鱼；
> （十七）利用渗井、渗坑、裂隙或者溶洞排放、倾倒含有毒污染物的废水、含病原体污水或者其他废弃物；
> （十八）利用透水层孔隙、裂隙、溶洞和废弃矿坑储存油类、放射性物质、有毒有害化工物品、农药等；
> （十九）法律、法规禁止的其他行为。
> 集中式饮用水水源准保护区内禁止通行装载剧毒化学品或者危险废物的船舶、车辆。装载其他危险品的船舶、车辆确需驶入的，应当在驶入该区域的二十四小时前向当地海事管理机构或者公安机关交通管理部门报告，配备防止污染物散落、溢流、渗漏的设施设备，指定专人保障危险品运输安全。

[第 16 条 · 第一款第一项排污口 · 查看 Lean 形式化](乐山市集中式饮用水水源保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项排污口。集中式饮用水水源准保护区内禁止设置排污口。 -/
def waterDischargeOutletProhibitionRule (insideQuasiProtectionZone : Bool) (installsDischargeOutlet : Bool) : Bool :=
  insideQuasiProtectionZone && installsDischargeOutlet

theorem waterDischargeOutletProhibition (insideQuasiProtectionZone : Bool) (installsDischargeOutlet : Bool) :
    waterDischargeOutletProhibitionRule insideQuasiProtectionZone installsDischargeOutlet = true ↔ insideQuasiProtectionZone = true ∧ installsDischargeOutlet = true := by
  cases insideQuasiProtectionZone <;> cases installsDischargeOutlet <;> decide

example : waterDischargeOutletProhibitionRule true true = true := by decide
example : waterDischargeOutletProhibitionRule false true = false := by decide
```

</details>

> 第三十六条　负有监督管理职责的部门、单位或者个人失职、渎职或者未按照本条例规定履行职责的，依法予以处理。

[第 36 条 · 监督管理职责未履行 · 查看 Lean 形式化](乐山市集中式饮用水水源保护管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理职责未履行。负有监督管理职责的部门、单位或者个人失职、渎职或者未按条例履责的，依法予以处理。 -/
def waterOversightAccountabilityRule (hasOversightDuty : Bool) (neglectsDuty : Bool) (commitsDereliction : Bool) (failsStatutoryDuty : Bool) : Bool :=
  hasOversightDuty && (neglectsDuty || commitsDereliction || failsStatutoryDuty)

theorem waterOversightAccountability (hasOversightDuty : Bool) (neglectsDuty : Bool) (commitsDereliction : Bool) (failsStatutoryDuty : Bool) :
    waterOversightAccountabilityRule hasOversightDuty neglectsDuty commitsDereliction failsStatutoryDuty = true ↔ hasOversightDuty = true ∧ (neglectsDuty = true ∨ commitsDereliction = true ∨ failsStatutoryDuty = true) := by
  cases hasOversightDuty <;> cases neglectsDuty <;> cases commitsDereliction <;> cases failsStatutoryDuty <;> decide

example : waterOversightAccountabilityRule true false false true = true := by decide
example : waterOversightAccountabilityRule false true true true = false := by decide
```

</details>

### [乐山市东风堰世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79)

索引公布日 2026-05-29。

> 第二十条　本条例自2026年8月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [乐山大佛世界文化和自然遗产保护条例](原文/乐山大佛世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 办理管理主体](条文补录2201.lean#L12) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [12](乐山大佛世界文化和自然遗产保护条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 并列三项任务](条文补录1101.lean#L13) · [15](乐山大佛世界文化和自然遗产保护条例.lean#L27) · [16](乐山大佛世界文化和自然遗产保护条例.lean#L45) · [17](乐山大佛世界文化和自然遗产保护条例.lean#L61) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 数量下限](条文补录101.lean#L13) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L31) · [第 31 条 · 征求职责核对](条文补录2801.lean#L26) · [第 32 条 · 规定要求核对](条文补录1401.lean#L13) · [第 33 条 · 两项禁止](条文补录601.lean#L14) · [第 34 条 · 法律法规转致](条文补录1001.lean#L13) · [第 35 条 · 罚款区间](条文补录001.lean#L14) · [第 36 条 · 罚款区间](条文补录001.lean#L30) · [第 37 条 · 责令事项核对](条文补录2601.lean#L12) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L35) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [乐山市三江岸线保护条例](原文/乐山市三江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](乐山市三江岸线保护条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 数量下限](条文补录101.lean#L26) · [第 6 条 · 数量下限](条文补录101.lean#L39) · [7](乐山市三江岸线保护条例.lean#L28) · [第 8 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L52) · [第 10 条 · 分项义务](条文补录301.lean#L35) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [15](乐山市三江岸线保护条例.lean#L45) · [第 16 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 17 条 · 规定要求核对](条文补录1401.lean#L26) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 禁止行为](条文补录001.lean#L44) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 22 条 · 罚款区间](数值规则.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L63) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L42) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [乐山市中心城区绿心保护条例](原文/乐山市中心城区绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列义务](条文补录401.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [6](乐山市中心城区绿心保护条例.lean#L11) · [第 7 条 · 报告报送要求](条文补录2401.lean#L11) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 协调关系核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [16](乐山市中心城区绿心保护条例.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L72) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 禁止行为](条文补录001.lean#L106) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 23 条 · 罚款区间](条文补录001.lean#L128) · [第 24 条 · 罚款区间](条文补录001.lean#L141) · [第 25 条 · 罚款区间](数值规则.lean#L38) · [第 26 条 · 罚款区间](条文补录001.lean#L155) · [第 27 条 · 罚款区间](条文补录001.lean#L168) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 及时办理](条文补录1201.lean#L26) · [第 30 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 31 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 何时开始施行](条文补录14201.lean#L28) |
| [乐山市人民代表大会及其常务委员会立法条例](原文/乐山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](乐山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L106) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 6 条 · 数量下限](条文补录101.lean#L66) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 征求职责核对](条文补录2801.lean#L39) · [第 9 条 · 公示公开要求](条文补录2401.lean#L24) · [第 10 条 · 组织实施主体](条文补录2201.lean#L38) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 15 条 · 列举情形之一](条文补录301.lean#L55) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L52) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L82) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L78) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L145) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 42 条 · 报告报送要求](条文补录2401.lean#L37) · [第 43 条 · 数量下限](条文补录101.lean#L91) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 46 条 · 并列行为核对](条文补录2301.lean#L96) · [第 47 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 48 条 · 过半数](条文补录101.lean#L103) · [第 49 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [51](乐山市人民代表大会及其常务委员会立法条例.lean#L26) · [第 52 条 · 日数余量](条文补录001.lean#L214) · [第 53 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 55 条 · 阶段义务](条文补录501.lean#L54) · [第 56 条 · 期限余量](数值规则.lean#L51) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 58 条 · 主体许可行为](条文补录901.lean#L12) · [第 59 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 60 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 61 条 · 登记备案要求](条文补录2401.lean#L50) · [第 62 条 · 条件义务](条文补录401.lean#L158) · [第 63 条 · 主体许可行为](条文补录901.lean#L25) · [第 64 条 · 何时开始施行](条文补录14201.lean#L42) |
| [乐山市扬尘污染防治条例](原文/乐山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [5](乐山市扬尘污染防治条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L124) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 并列四项任务](条文补录1101.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L128) · [10](乐山市扬尘污染防治条例.lean#L27) · [第 11 条 · 日数余量](条文补录001.lean#L415) · [12](乐山市扬尘污染防治条例.lean#L54) · [13](乐山市扬尘污染防治条例.lean#L74) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [15](乐山市扬尘污染防治条例.lean#L89) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [18](乐山市扬尘污染防治条例.lean#L108) · [19](乐山市扬尘污染防治条例.lean#L126) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 义务](行为规范001.lean#L136) · [第 22 条 · 义务](行为规范001.lean#L140) · [第 23 条 · 配合职责核对](条文补录2801.lean#L91) · [第 24 条 · 主体权利行使](条文补录901.lean#L38) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 罚款区间](条文补录001.lean#L431) · [第 27 条 · 罚款区间](条文补录001.lean#L447) · [第 28 条 · 罚款区间](条文补录001.lean#L460) · [第 29 条 · 罚款区间](条文补录001.lean#L473) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L514) · [第 33 条 · 罚款区间](数值规则.lean#L80) · [34](乐山市扬尘污染防治条例.lean#L147) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 义务](行为规范001.lean#L144) · [37](乐山市扬尘污染防治条例.lean#L162) |
| [乐山市文明行为促进条例](原文/乐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 社会公开](条文补录1201.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [11](乐山市文明行为促进条例.lean#L11) · [12](乐山市文明行为促进条例.lean#L31) · [第 13 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [14](乐山市文明行为促进条例.lean#L54) · [15](乐山市文明行为促进条例.lean#L80) · [16](乐山市文明行为促进条例.lean#L104) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [18](乐山市文明行为促进条例.lean#L127) · [19](乐山市文明行为促进条例.lean#L147) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L46) · [22](乐山市文明行为促进条例.lean#L171) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 25 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 26 条 · 适用语境与选择办理](条文补录14402.lean#L11) · [第 27 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [28](乐山市文明行为促进条例.lean#L191) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 31 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [32](乐山市文明行为促进条例.lean#L219) · [第 33 条 · 会同职责核对](条文补录2801.lean#L104) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [36](乐山市文明行为促进条例.lean#L234) · [第 37 条 · 何时开始施行](条文补录14401.lean#L28) |
| [乐山市海绵城市建设管理条例](原文/乐山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 并列四项任务](条文补录1101.lean#L117) · [第 6 条 · 报告报送要求](条文补录2401.lean#L63) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 10 条 · 办理程度核对](条文补录2501.lean#L39) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L151) · [第 13 条 · 义务](行为规范001.lean#L155) · [第 14 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [16](乐山市海绵城市建设管理条例.lean#L15) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L159) · [第 21 条 · 擅自行为限制](条文补录14803.lean#L13) · [第 22 条 · 罚款区间](条文补录001.lean#L527) · [第 23 条 · 限期指令核对](条文补录2601.lean#L26) · [第 24 条 · 责任转致核对](条文补录3301.lean#L54) · [第 25 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 26 条 · 何时开始施行](条文补录001.lean#L540) |
| [乐山市畜禽水产养殖污染防治条例](原文/乐山市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](乐山市畜禽水产养殖污染防治条例.lean#L11) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 4 条 · 及时办理](条文补录1201.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 组织活动](条文补录1701.lean#L77) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L91) · [14](乐山市畜禽水产养殖污染防治条例.lean#L37) · [第 15 条 · 义务](行为规范001.lean#L166) · [第 16 条 · 义务](行为规范001.lean#L170) · [第 17 条 · 并列四项任务](条文补录1101.lean#L130) · [第 18 条 · 并列义务](条文补录401.lean#L197) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 20 条 · 罚款区间](条文补录001.lean#L553) · [第 21 条 · 罚款区间](条文补录001.lean#L566) · [第 22 条 · 罚款区间](数值规则.lean#L93) · [第 23 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 24 条 · 何时开始施行](条文补录14201.lean#L73) |
| [乐山市集中式饮用水水源保护管理条例](原文/乐山市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 6 条 · 制定编制主体](条文补录2201.lean#L51) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [12](乐山市集中式饮用水水源保护管理条例.lean#L11) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 14 条 · 并列义务](条文补录401.lean#L223) · [第 15 条 · 制定文件](条文补录1601.lean#L90) · [16](乐山市集中式饮用水水源保护管理条例.lean#L26) · [第 17 条 · 分项禁止](条文补录301.lean#L173) · [第 18 条 · 禁止行为](条文补录001.lean#L579) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 20 条 · 并列三项任务](条文补录1101.lean#L156) · [第 21 条 · 周期办理](条文补录1201.lean#L117) · [第 22 条 · 同句分段核对义务与义务](条文补录14801.lean#L12) · [第 23 条 · 周期办理](条文补录1201.lean#L130) · [第 24 条 · 并列四项任务](条文补录1101.lean#L169) · [第 25 条 · 立即办理](条文补录1201.lean#L143) · [第 26 条 · 清单义务适用](条文补录2001.lean#L55) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 清单义务适用](条文补录2001.lean#L69) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 法律法规转致](条文补录1001.lean#L104) · [第 31 条 · 罚款区间](条文补录001.lean#L598) · [第 32 条 · 罚款区间](条文补录001.lean#L611) · [第 33 条 · 罚款区间](数值规则.lean#L106) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L625) · [36](乐山市集中式饮用水水源保护管理条例.lean#L61) · [第 37 条 · 何时开始施行](条文补录14201.lean#L87) |
| [乐山市东风堰世界灌溉工程遗产保护条例](原文/乐山市东风堰世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L53) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 禁止行为](条文补录001.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 义务](行为规范001.lean#L61) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 17 条 · 法律法规转致](条文补录1001.lean#L26) · [第 18 条 · 罚款区间](条文补录001.lean#L93) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [20](施行日期.lean#L1) |
| [乐山市主城区规划建设管理条例](原文/乐山市主城区规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 制定文件](条文补录1601.lean#L25) · [第 9 条 · 组织实施主体](条文补录2201.lean#L25) · [第 10 条 · 及时办理](条文补录1201.lean#L39) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 13 条 · 义务](行为规范001.lean#L83) · [第 14 条 · 分句条件禁止](条文补录601.lean#L40) · [第 15 条 · 任一情形](条文补录001.lean#L183) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L87) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L99) · [第 24 条 · 并列公开核对](条文补录2301.lean#L40) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 27 条 · 法律法规转致](条文补录1001.lean#L52) · [第 28 条 · 何时开始施行](条文补录001.lean#L201) |
| [乐山市城市管理条例](原文/乐山市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 11 条 · 必经手续要求](条文补录3501.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L227) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 禁止行为](条文补录001.lean#L242) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [第 19 条 · 分项义务](条文补录301.lean#L76) · [第 20 条 · 禁止行为](条文补录001.lean#L260) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 23 条 · 数量上限](条文补录101.lean#L116) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 25 条 · 层级职责核对](条文补录4701.lean#L28) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 禁止行为](条文补录001.lean#L280) · [第 28 条 · 义务](行为规范001.lean#L113) · [第 29 条 · 分项义务](条文补录301.lean#L95) · [第 30 条 · 分项义务](条文补录301.lean#L119) · [第 31 条 · 禁止行为](条文补录001.lean#L298) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 34 条 · 鼓励事项](条文补录1501.lean#L54) · [第 35 条 · 并列三项任务](条文补录1101.lean#L78) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 38 条 · 并列两项任务](条文补录1101.lean#L91) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 42 条 · 罚款区间](条文补录001.lean#L318) · [第 43 条 · 罚款区间](条文补录001.lean#L332) · [第 44 条 · 罚款区间](条文补录001.lean#L346) · [第 45 条 · 罚款区间](条文补录001.lean#L359) · [第 46 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 47 条 · 罚款区间](条文补录001.lean#L374) · [第 48 条 · 罚款区间](条文补录001.lean#L389) · [第 49 条 · 罚款区间](条文补录001.lean#L402) · [第 50 条 · 期限余量](数值规则.lean#L65) · [第 51 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L117) · [第 53 条 · 何时开始施行](条文补录14201.lean#L59) |
| [峨眉山世界文化和自然遗产保护条例](原文/峨眉山世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L177) · [第 5 条 · 义务](行为规范001.lean#L181) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 办理管理主体](条文补录2201.lean#L64) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 并列三项任务](条文补录1101.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L185) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 20 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 24 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 26 条 · 数量下限](条文补录101.lean#L139) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 分项禁止](条文补录301.lean#L199) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 35 条 · 征求职责核对](条文补录2801.lean#L130) · [第 36 条 · 义务](行为规范001.lean#L189) · [第 37 条 · 义务](行为规范001.lean#L193) · [第 38 条 · 规定要求核对](条文补录1401.lean#L91) · [第 39 条 · 两项禁止](条文补录601.lean#L105) · [第 40 条 · 法律法规转致](条文补录1001.lean#L117) · [第 41 条 · 罚款区间](条文补录001.lean#L638) · [第 42 条 · 罚款区间](条文补录001.lean#L653) · [第 43 条 · 责令事项核对](条文补录2601.lean#L40) · [第 44 条 · 罚款区间](条文补录001.lean#L667) · [第 45 条 · 罚款区间](数值规则.lean#L119) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 48 条 · 义务](行为规范001.lean#L197) · [第 49 条 · 何时开始施行](条文补录14401.lean#L42) |
