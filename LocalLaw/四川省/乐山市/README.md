# 乐山市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **475 条**，0 件条数待核。已开始 13 件，含 442 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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

### [乐山市东风堰世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79)

索引公布日 2026-05-29。

> 第二十条　本条例自2026年8月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [乐山市三江岸线保护条例](原文/乐山市三江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](乐山市三江岸线保护条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 数量下限](条文补录101.lean#L26) · [第 6 条 · 数量下限](条文补录101.lean#L39) · [7](乐山市三江岸线保护条例.lean#L28) · [第 8 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L52) · [第 10 条 · 分项义务](条文补录301.lean#L35) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 明示途径核对](条文补录2701.lean#L25) · [15](乐山市三江岸线保护条例.lean#L45) · [第 16 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 17 条 · 规定要求核对](条文补录1401.lean#L26) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 禁止行为](条文补录001.lean#L44) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 22 条 · 罚款区间](数值规则.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L63) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L42) · [第 26 条 · 施行日](条文补录14201.lean#L14) |
| [乐山市人民代表大会及其常务委员会立法条例](原文/乐山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](乐山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L106) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 6 条 · 数量下限](条文补录101.lean#L66) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 征求职责核对](条文补录2801.lean#L39) · [第 9 条 · 公示公开要求](条文补录2401.lean#L24) · [第 10 条 · 组织实施主体](条文补录2201.lean#L38) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 15 条 · 列举情形之一](条文补录301.lean#L55) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L52) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L82) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L78) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L145) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 42 条 · 报告报送要求](条文补录2401.lean#L37) · [第 43 条 · 数量下限](条文补录101.lean#L91) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 46 条 · 并列行为核对](条文补录2301.lean#L96) · [第 47 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 48 条 · 过半数](条文补录101.lean#L103) · [第 49 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [51](乐山市人民代表大会及其常务委员会立法条例.lean#L26) · [第 52 条 · 日数余量](条文补录001.lean#L214) · [第 53 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 55 条 · 阶段义务](条文补录501.lean#L54) · [第 56 条 · 期限余量](数值规则.lean#L51) · [第 57 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 58 条 · 主体许可行为](条文补录901.lean#L12) · [第 59 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 60 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 61 条 · 登记备案要求](条文补录2401.lean#L50) · [第 62 条 · 条件义务](条文补录401.lean#L158) · [第 63 条 · 主体许可行为](条文补录901.lean#L25) · [第 64 条 · 施行日](条文补录14201.lean#L42) |
| [乐山市扬尘污染防治条例](原文/乐山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [5](乐山市扬尘污染防治条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L124) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 并列四项任务](条文补录1101.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L128) · [10](乐山市扬尘污染防治条例.lean#L27) · [第 11 条 · 日数余量](条文补录001.lean#L415) · [12](乐山市扬尘污染防治条例.lean#L54) · [13](乐山市扬尘污染防治条例.lean#L74) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [15](乐山市扬尘污染防治条例.lean#L89) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 清单义务适用](条文补录2001.lean#L41) · [18](乐山市扬尘污染防治条例.lean#L108) · [19](乐山市扬尘污染防治条例.lean#L126) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 义务](行为规范001.lean#L136) · [第 22 条 · 义务](行为规范001.lean#L140) · [第 23 条 · 配合职责核对](条文补录2801.lean#L91) · [第 24 条 · 主体权利行使](条文补录901.lean#L38) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 罚款区间](条文补录001.lean#L431) · [第 27 条 · 罚款区间](条文补录001.lean#L447) · [第 28 条 · 罚款区间](条文补录001.lean#L460) · [第 29 条 · 罚款区间](条文补录001.lean#L473) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L514) · [第 33 条 · 罚款区间](数值规则.lean#L80) · [34](乐山市扬尘污染防治条例.lean#L147) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 义务](行为规范001.lean#L144) · [37](乐山市扬尘污染防治条例.lean#L162) |
| [乐山市海绵城市建设管理条例](原文/乐山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 并列四项任务](条文补录1101.lean#L117) · [第 6 条 · 报告报送要求](条文补录2401.lean#L63) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 10 条 · 办理程度核对](条文补录2501.lean#L39) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L151) · [第 13 条 · 义务](行为规范001.lean#L155) · [第 14 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [16](乐山市海绵城市建设管理条例.lean#L15) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L159) · [第 21 条 · 擅自行为限制](条文补录14803.lean#L13) · [第 22 条 · 罚款区间](条文补录001.lean#L527) · [第 23 条 · 限期指令核对](条文补录2601.lean#L26) · [第 24 条 · 责任转致核对](条文补录3301.lean#L54) · [第 25 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 26 条 · 施行日](条文补录001.lean#L540) |
| [乐山市畜禽水产养殖污染防治条例](原文/乐山市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](乐山市畜禽水产养殖污染防治条例.lean#L11) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 4 条 · 及时办理](条文补录1201.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 组织活动](条文补录1701.lean#L77) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 15 条 · 义务](行为规范001.lean#L166) · [第 16 条 · 义务](行为规范001.lean#L170) · [第 17 条 · 并列四项任务](条文补录1101.lean#L130) · [第 18 条 · 并列义务](条文补录401.lean#L197) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 20 条 · 罚款区间](条文补录001.lean#L553) · [第 21 条 · 罚款区间](条文补录001.lean#L566) · [第 22 条 · 罚款区间](数值规则.lean#L93) · [第 23 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 24 条 · 施行日](条文补录14201.lean#L73) |
| [乐山大佛世界文化和自然遗产保护条例](原文/乐山大佛世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 办理管理主体](条文补录2201.lean#L12) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 并列三项任务](条文补录1101.lean#L13) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 数量下限](条文补录101.lean#L13) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L31) · [第 31 条 · 征求职责核对](条文补录2801.lean#L26) · [第 32 条 · 规定要求核对](条文补录1401.lean#L13) · [第 33 条 · 两项禁止](条文补录601.lean#L14) · [第 34 条 · 法律法规转致](条文补录1001.lean#L13) · [第 35 条 · 罚款区间](条文补录001.lean#L14) · [第 36 条 · 罚款区间](条文补录001.lean#L30) · [第 37 条 · 责令事项核对](条文补录2601.lean#L12) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L35) · [第 42 条 · 施行日](条文补录14401.lean#L14) |
| [乐山市东风堰世界灌溉工程遗产保护条例](原文/乐山市东风堰世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L53) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 禁止行为](条文补录001.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 义务](行为规范001.lean#L61) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 17 条 · 法律法规转致](条文补录1001.lean#L26) · [第 18 条 · 罚款区间](条文补录001.lean#L93) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [20](施行日期.lean#L1) |
| [乐山市中心城区绿心保护条例](原文/乐山市中心城区绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列义务](条文补录401.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 报告报送要求](条文补录2401.lean#L11) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 协调关系核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L72) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 禁止行为](条文补录001.lean#L106) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 23 条 · 罚款区间](条文补录001.lean#L128) · [第 24 条 · 罚款区间](条文补录001.lean#L141) · [第 25 条 · 罚款区间](数值规则.lean#L38) · [第 26 条 · 罚款区间](条文补录001.lean#L155) · [第 27 条 · 罚款区间](条文补录001.lean#L168) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 及时办理](条文补录1201.lean#L26) · [第 30 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 31 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 施行日](条文补录14201.lean#L28) |
| [乐山市主城区规划建设管理条例](原文/乐山市主城区规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 制定文件](条文补录1601.lean#L25) · [第 9 条 · 组织实施主体](条文补录2201.lean#L25) · [第 10 条 · 及时办理](条文补录1201.lean#L39) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 13 条 · 义务](行为规范001.lean#L83) · [第 14 条 · 分句条件禁止](条文补录601.lean#L40) · [第 15 条 · 任一情形](条文补录001.lean#L183) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L87) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L99) · [第 24 条 · 并列公开核对](条文补录2301.lean#L40) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 27 条 · 法律法规转致](条文补录1001.lean#L52) · [第 28 条 · 施行日](条文补录001.lean#L201) |
| [乐山市城市管理条例](原文/乐山市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 11 条 · 必经手续要求](条文补录3501.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L227) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 禁止行为](条文补录001.lean#L242) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [第 19 条 · 分项义务](条文补录301.lean#L76) · [第 20 条 · 禁止行为](条文补录001.lean#L260) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 23 条 · 数量上限](条文补录101.lean#L116) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 25 条 · 层级职责核对](条文补录4701.lean#L28) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 禁止行为](条文补录001.lean#L280) · [第 28 条 · 义务](行为规范001.lean#L113) · [第 29 条 · 分项义务](条文补录301.lean#L95) · [第 30 条 · 分项义务](条文补录301.lean#L119) · [第 31 条 · 禁止行为](条文补录001.lean#L298) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 34 条 · 鼓励事项](条文补录1501.lean#L54) · [第 35 条 · 并列三项任务](条文补录1101.lean#L78) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 38 条 · 并列两项任务](条文补录1101.lean#L91) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 42 条 · 罚款区间](条文补录001.lean#L318) · [第 43 条 · 罚款区间](条文补录001.lean#L332) · [第 44 条 · 罚款区间](条文补录001.lean#L346) · [第 45 条 · 罚款区间](条文补录001.lean#L359) · [第 46 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 47 条 · 罚款区间](条文补录001.lean#L374) · [第 48 条 · 罚款区间](条文补录001.lean#L389) · [第 49 条 · 罚款区间](条文补录001.lean#L402) · [第 50 条 · 期限余量](数值规则.lean#L65) · [第 51 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 52 条 · 义务](行为规范001.lean#L117) · [第 53 条 · 施行日](条文补录14201.lean#L59) |
| [乐山市文明行为促进条例](原文/乐山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 社会公开](条文补录1201.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 25 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 26 条 · 适用语境与选择办理](条文补录14402.lean#L11) · [第 27 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 31 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 33 条 · 会同职责核对](条文补录2801.lean#L104) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 施行日](条文补录14401.lean#L28) |
| [乐山市集中式饮用水水源保护管理条例](原文/乐山市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 6 条 · 制定编制主体](条文补录2201.lean#L51) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 14 条 · 并列义务](条文补录401.lean#L223) · [第 15 条 · 制定文件](条文补录1601.lean#L90) · [第 17 条 · 分项禁止](条文补录301.lean#L173) · [第 18 条 · 禁止行为](条文补录001.lean#L579) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 20 条 · 并列三项任务](条文补录1101.lean#L156) · [第 21 条 · 周期办理](条文补录1201.lean#L117) · [第 22 条 · 同句分段核对义务与义务](条文补录14801.lean#L12) · [第 23 条 · 周期办理](条文补录1201.lean#L130) · [第 24 条 · 并列四项任务](条文补录1101.lean#L169) · [第 25 条 · 立即办理](条文补录1201.lean#L143) · [第 26 条 · 清单义务适用](条文补录2001.lean#L55) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 清单义务适用](条文补录2001.lean#L69) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 法律法规转致](条文补录1001.lean#L104) · [第 31 条 · 罚款区间](条文补录001.lean#L598) · [第 32 条 · 罚款区间](条文补录001.lean#L611) · [第 33 条 · 罚款区间](数值规则.lean#L106) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L625) · [第 37 条 · 施行日](条文补录14201.lean#L87) |
| [峨眉山世界文化和自然遗产保护条例](原文/峨眉山世界文化和自然遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L177) · [第 5 条 · 义务](行为规范001.lean#L181) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 办理管理主体](条文补录2201.lean#L64) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 并列三项任务](条文补录1101.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L185) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 20 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 24 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 26 条 · 数量下限](条文补录101.lean#L139) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 分项禁止](条文补录301.lean#L199) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 34 条 · 规定要求核对](条文补录1401.lean#L78) · [第 35 条 · 征求职责核对](条文补录2801.lean#L130) · [第 36 条 · 义务](行为规范001.lean#L189) · [第 37 条 · 义务](行为规范001.lean#L193) · [第 38 条 · 规定要求核对](条文补录1401.lean#L91) · [第 39 条 · 两项禁止](条文补录601.lean#L105) · [第 40 条 · 法律法规转致](条文补录1001.lean#L117) · [第 41 条 · 罚款区间](条文补录001.lean#L638) · [第 42 条 · 罚款区间](条文补录001.lean#L653) · [第 43 条 · 责令事项核对](条文补录2601.lean#L40) · [第 44 条 · 罚款区间](条文补录001.lean#L667) · [第 45 条 · 罚款区间](数值规则.lean#L119) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 48 条 · 义务](行为规范001.lean#L197) · [第 49 条 · 施行日](条文补录14401.lean#L42) |
