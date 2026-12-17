# 百色市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 507 / 507 个可计条号，其中 494 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [百色市万峰湖保护条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第二条　在本市行政区域万峰湖保护范围内从事万峰湖保护、资源利用以及有关管理活动，适用本条例。
> 从事前款规定活动，涉及自然保护区、风景名胜区、饮用水水源保护区等，有关法律法规已有规定的，从其规定。

[第 2 条 · 保护范围内活动的适用顺序 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内活动的适用顺序。在本市湖区内从事相关活动，涉及特别保护区且已有规定时，从其规定 -/
def ordinaryLakeApplication (inCity inLakeScope relevantActivity specialArea existingRule : Bool) : Bool :=
  inCity && inLakeScope && relevantActivity && !(specialArea && existingRule)

theorem ordinaryLakeApplicationRule (c l a : Bool) : ordinaryLakeApplication c l a true true = false := by
  simp_all [ordinaryLakeApplication]

example : ordinaryLakeApplication true true true true false = true := by decide
example : ordinaryLakeApplication true true true true true = false := by decide
```

</details>

> 第三条　万峰湖保护范围包括保护区和控制区。
> 保护区是指万峰湖正常蓄水位（珠江基面高程：780米）以下的区域，包括湖泊水体和消落区。
> 控制区是指保护区以外至分水岭之间根据自然环境、污染物排放、环境风险等因素划定的区域，具体范围由市人民政府划定，并向社会公布。

[第 3 条 · 控制区划定 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控制区划定。控制区位于保护区之外至分水岭之间，具体范围由市政府划定并公布 -/
def lakeControlArea (outsideProtection withinWatershed cityDesignated announced : Bool) : Bool :=
  outsideProtection && withinWatershed && cityDesignated && announced

theorem lakeControlAreaRule (w d a : Bool) : lakeControlArea false w d a = false := by
  simp_all [lakeControlArea]

example : lakeControlArea true true true true = true := by decide
example : lakeControlArea false true true true = false := by decide
```

</details>

> 第十二条　市人民政府应当协同贵州省黔西南州人民政府、云南省曲靖市人民政府共同组织有关部门和县级人民政府，按照万峰湖生态保护与发展要求编制水质、水资源、水生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系。持续保持万峰湖生态环境状况指数、总体水质、森林覆盖率稳定向好。
> 市人民政府应当协同贵州省黔西南州人民政府、云南省曲靖市人民政府联合定期对生态环境各项指标执行情况进行评估，除法律法规另有规定之外，评估结果应当向社会公布。

[第 12 条 · 联合评估结果公开 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合评估结果公开。三地联合定期评估指标，除法律法规另有规定外公布结果 -/
def lakeAssessmentPublication (baise qianxinan qujing periodic existingException : Bool) : Bool :=
  baise && qianxinan && qujing && periodic && !existingException

theorem lakeAssessmentPublicationRule (p : Bool) : lakeAssessmentPublication true true true p false = p := by
  simp_all [lakeAssessmentPublication]

example : lakeAssessmentPublication true true true true false = true := by decide
example : lakeAssessmentPublication true true true true true = false := by decide
```

</details>

> 第十八条　在万峰湖保护区内，除第十七条规定的禁止行为以外，还禁止下列行为:
> （一）填湖、围湖造地或者擅自挖筑鱼塘；
> （二）在禁渔区、禁渔期进行捕捞；
> （三）使用炸鱼、毒鱼、电鱼、灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等破坏渔业资源的捕捞方法或者渔具进行捕捞；
> （四）在消落区种植阻碍行洪的林木和高秆作物或者堆放、存贮固体废弃物和其他污染物；
> （五）擅自搭建钓鱼平台、钓鱼棚进行垂钓。

[第 18 条 · 擅搭钓鱼构筑物垂钓 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅搭钓鱼构筑物垂钓。在保护区内不得擅搭钓鱼平台或钓鱼棚垂钓 -/
def prohibitedLakeFishingShelter (protectedArea platform shelter fishing authorized : Bool) : Bool :=
  protectedArea && (platform || shelter) && fishing && !authorized

theorem prohibitedLakeFishingShelterRule : prohibitedLakeFishingShelter true false true true false = true := by
  simp_all [prohibitedLakeFishingShelter]

example : prohibitedLakeFishingShelter true false true true false = true := by decide
example : prohibitedLakeFishingShelter true false true true true = false := by decide
```

</details>

> 第十九条　隆林各族自治县、西林县人民政府应当根据万峰湖生态环境状况和自然承载能力，科学划定万峰湖保护范围内水产养殖布局，合理确定养殖规模、品种、密度和方式，发展绿色健康生态渔业。
> 隆林各族自治县、西林县人民政府农业农村主管部门应当加强水产养殖管理，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。

[第 19 条 · 水产养殖布局行政职责 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖布局行政职责。两县政府依据生态环境状况和自然承载能力划定保护范围内养殖布局 -/
def lakeAquaculturePlanning (competentCounty inScope considersEcology considersCapacity : Bool) : Bool :=
  competentCounty && inScope && considersEcology && considersCapacity

theorem lakeAquaculturePlanningRule (c s e : Bool) : lakeAquaculturePlanning c s e false = false := by
  simp_all [lakeAquaculturePlanning]

example : lakeAquaculturePlanning true true true true = true := by decide
example : lakeAquaculturePlanning true true true false = false := by decide
```

</details>

> 第三十一条　本条例所称消落区，是指万峰湖正常蓄水位（珠江基面高程：780米）逐步消退至最低水位线之间形成的滩涂区域，以及该区域范围内的孤岛、湖岸岸线和新增淤积陆地。
> 本条例所称农（自）用船舶，是指村民专门用于农业生产、日常生活交通的非营运性的机动、非机动船舶，不包括渔业船舶。

[第 31 条 · 农（自）用船舶的定义 · 查看 Lean 形式化](百色市万峰湖保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农（自）用船舶的定义。村民专用于农业生产或日常生活交通的非营运船舶，排除渔业船舶 -/
def lakePersonalFarmBoat (villager agriculture dailyTransport noncommercial fishingVessel : Bool) : Bool :=
  villager && (agriculture || dailyTransport) && noncommercial && !fishingVessel

theorem lakePersonalFarmBoatRule (v a d n : Bool) : lakePersonalFarmBoat v a d n true = false := by
  simp_all [lakePersonalFarmBoat]

example : lakePersonalFarmBoat true false true true false = true := by decide
example : lakePersonalFarmBoat true false true true true = false := by decide
```

</details>

### [百色市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9)

索引公布日 2025-12-09，施行日 2025-12-09。

> 第十三条　在农贸市场土地使用权招标、拍卖、挂牌文件中，应当载明土地使用权、房屋所有权不得擅自分割转让的内容。

[第 13 条 · 农贸市场用地交易文件 · 查看 Lean 形式化](百色市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场用地交易文件。招标、拍卖、挂牌文件均须载明土地使用权与房屋所有权不得擅自分割转让。 -/
def marketTransferNoticeRule (landUseRestriction buildingOwnershipRestriction : Bool) : Bool := landUseRestriction && buildingOwnershipRestriction

theorem marketTransferNotice (landUseRestriction buildingOwnershipRestriction : Bool) (h : marketTransferNoticeRule landUseRestriction buildingOwnershipRestriction = true) : buildingOwnershipRestriction = true := by
  cases buildingOwnershipRestriction <;> simp_all [marketTransferNoticeRule]

example : marketTransferNoticeRule true true = true := by decide
example : marketTransferNoticeRule true false = false := by decide
```

</details>

> 第二十二条　农贸市场经营管理者应当履行下列经营管理职责：
> （一）建立并落实市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、消费者纠纷投诉受理、突发事件报告和应急处置等管理制度，接受有关行政管理部门的监督；
> （二）查验经营者的营业执照、许可证件和其他有关证明文件，建立经营者档案。对自产自销农产品的农民进行登记管理；
> （三）在显著位置设置公示栏，公布农贸市场经营管理者基本信息、服务项目、收费标准、市场管理制度、食品安全信息、投诉举报电话等信息；
> （四）按照农贸市场建设规范设置商品分类经营区域和市场摊位；
> （五）设置经检定合格的复检计量器具，督促经营者使用与其经营事项相适应经检定合格的计量器具，并不得收取费用；
> （六）依法配备相应的检验设备和人员，或者委托具有资质的食品检验机构，对经营者销售的食用农产品进行抽样检验或者快速检测；
> （七）设置活禽经营区域的，应当按照动物防疫条件的相关要求分隔设置存放区、宰杀区、售卖区，配备通风、无害化处理等设施设备，设置排污通道，实行休市消毒或者市场区域轮休消毒制度；
> （八）指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
> （九）根据经营面积配备足量的专业保洁人员，及时清理市场内的垃圾、杂物、积水，保持市场内干净整洁，无乱挂乱吊、无乱堆乱放、无积水外溢、无垃圾散落；
> （十）制止经营者随意摆摊设点、超摊（店）范围经营；
> （十一）按照标准安装视频安防设施，并确保正常运行；
> （十二）设立消费维权联络站，为解决消费者权益争议提供便利，配合消费者权益保护委员会对消费者投诉进行调查调解；
> （十三）协助有关行政主管部门依法监督管理市场，制止经营者制售假冒伪劣商品和其他违法违规行为并报告有关部门；
> （十四）法律、法规规定的其他职责。

[第 22 条 · 农贸市场管理者证照查验与登记 · 查看 Lean 形式化](百色市农贸市场管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场管理者证照查验与登记。查验营业执照、许可证件和相关证明，建立经营者档案，并登记自产自销农户。 -/
def marketManagerRecordsRule (businessLicenceChecked permitsChecked supportingDocumentsChecked sellerFilesKept selfProducerRecordsKept : Bool) : Bool := businessLicenceChecked && permitsChecked && supportingDocumentsChecked && sellerFilesKept && selfProducerRecordsKept

theorem marketManagerRecords (businessLicenceChecked permitsChecked supportingDocumentsChecked sellerFilesKept selfProducerRecordsKept : Bool) (h : marketManagerRecordsRule businessLicenceChecked permitsChecked supportingDocumentsChecked sellerFilesKept selfProducerRecordsKept = true) : selfProducerRecordsKept = true := by
  cases selfProducerRecordsKept <;> simp_all [marketManagerRecordsRule]

example : marketManagerRecordsRule true true true true true = true := by decide
example : marketManagerRecordsRule true true true true false = false := by decide
```

</details>

> 第二十三条　农贸市场经营者应当遵守下列规定：
> （一）依法办理营业执照、许可证件等相关证照，并在其经营场所的显著位置悬挂。销售自产农产品的农民除外；
> （二）遵守合同约定和市场管理制度，服从管理；
> （三）按照划行归市要求在指定的地点、区域从事经营活动，不得随意摆摊设点、超摊（店）范围经营；
> （四）对销售的商品或者提供的服务实行明码标价；
> （五）经营活禽应当实行存放区、宰杀区、售卖区相分离制度。对活禽销售区实行定期清栏、休市消毒或者区域消毒；
> （六）消费者要求提供购货凭证的，应当予以提供；
> （七）使用与经营事项相适应经检定合格的计量器具，不得将非商品本身的物品计入商品净含量；
> （八）及时清理经营所产生的垃圾、杂物、积水，保持市场内通道畅通、摊（店）卫生整洁、物品堆放整齐；
> （九）不得销售国家法律、法规禁止销售的商品（产品）；
> （十）遵守法律、法规的其他规定。

[第 23 条 · 农贸市场经营者提供购货凭证 · 查看 Lean 形式化](百色市农贸市场管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场经营者提供购货凭证。消费者提出凭证要求时，经营者应当提供。 -/
def marketPurchaseReceiptRule (consumerRequested sellerProvided : Bool) : Bool := !consumerRequested || sellerProvided

theorem marketPurchaseReceipt (consumerRequested sellerProvided : Bool) (h : consumerRequested = true) : marketPurchaseReceiptRule consumerRequested sellerProvided = sellerProvided := by
  simp [marketPurchaseReceiptRule, h]

example : marketPurchaseReceiptRule true true = true := by decide
example : marketPurchaseReceiptRule true false = false := by decide
```

</details>

### [百色市右江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df)

索引公布日 2025-12-09，施行日 2025-12-09。

> 第三条　右江流域水环境保护坚持保护优先、预防为主、防治结合、属地管理、分级负责、公众参与、损害担责的原则。

[第 3 条 · 流域水环境保护原则 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域水环境保护原则。保护优先、预防为主、防治结合、属地管理、分级负责、公众参与、损害担责共同构成原则 -/
def youjiangPrinciples (priority prevention combined territorial tiered participation accountability : Bool) : Bool :=
  priority && prevention && combined && territorial && tiered && participation && accountability

theorem youjiangPrinciplesRule (a b c d e f : Bool) : youjiangPrinciples a b c d e f false = false := by
  simp_all [youjiangPrinciples]

example : youjiangPrinciples true true true true true true true = true := by decide
example : youjiangPrinciples true true true true true true false = false := by decide
```

</details>

> 第五条　市、流域内县（市、区）人民政府相关部门在水环境保护工作中履行下列职责：
> （一）生态环境主管部门负责水环境保护统一监督管理工作。
> （二）水行政主管部门负责水域岸线管理、河道综合治理等监督管理工作。
> （三）农业农村主管部门负责农业面源污染防治、畜禽养殖废弃物综合利用的技术指导和服务工作。
> 市、流域内县（市、区）人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、文化广电体育和旅游、卫生健康、审计、市场监管、林业、城市管理等部门以及海事管理机构在各自职责范围内，做好右江流域水环境保护监督管理工作。

[第 5 条 · 水行政主管部门监督职责 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水行政主管部门监督职责。市及流域内县级水行政主管部门监督水域岸线管理、河道综合治理 -/
def youjiangWaterAdministration (competentWaterAuthority shoreline riverManagement : Bool) : Bool :=
  competentWaterAuthority && (shoreline || riverManagement)

theorem youjiangWaterAdministrationRule (s : Bool) : youjiangWaterAdministration true s true = true := by
  simp_all [youjiangWaterAdministration]

example : youjiangWaterAdministration true false true = true := by decide
example : youjiangWaterAdministration false true true = false := by decide
```

</details>

> 第十六条　市、流域内县（市、区）人民政府应当结合地表水功能区划、环境容量、重点水污染物排放总量控制等因素，组织编制右江流域产业发展规划。
> 市、流域内县（市、区）人民政府应当根据右江流域产业发展规划和国家产业结构调整指导目录以及市场准入负面清单等产业政策，严格控制高污染物排放、产生有毒有害水污染物的建设项目。

[第 16 条 · 产业规划的编制依据 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业规划的编制依据。市及流域县级政府组织编制产业规划，结合地表水功能区划、环境容量、重点水污染物排放总量控制 -/
def youjiangIndustryPlan (competentGovernment surfaceZoning capacity totalDischargeControl : Bool) : Bool :=
  competentGovernment && surfaceZoning && capacity && totalDischargeControl

theorem youjiangIndustryPlanRule (g z d : Bool) : youjiangIndustryPlan g z false d = false := by
  simp_all [youjiangIndustryPlan]

example : youjiangIndustryPlan true true true true = true := by decide
example : youjiangIndustryPlan true true false true = false := by decide
```

</details>

> 第十八条　流域内工业集聚区未按要求完成污水集中处理设施和配套管网建设的，由市人民政府或者委托生态环境主管部门约谈该县（市、区）人民政府的主要负责人，并由生态环境主管部门依法暂停审批该工业集聚区新增重点水污染物排放总量的建设项目的环境影响评价文件。约谈情况向社会公开。
> 被暂停审批环境影响评价文件的工业集聚区整改后，经市人民政府生态环境主管部门查验合格的，解除暂停审批措施。

[第 18 条 · 工业集聚区环评暂停与整改解除 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业集聚区环评暂停与整改解除。流域内工业集聚区未按要求配建处理设施及管网时，对新增重点污染物排放量项目暂停审批，整改经市生态环境部门查验合格后解除 -/
def youjiangReviewSuspension (inBasin industrialZone deficient addsKeyDischarge corrected cityVerified : Bool) : Bool :=
  inBasin && industrialZone && deficient && addsKeyDischarge && !(corrected && cityVerified)

theorem youjiangReviewSuspensionRule (b i d a : Bool) : youjiangReviewSuspension b i d a true true = false := by
  simp_all [youjiangReviewSuspension]

example : youjiangReviewSuspension true true true true true false = true := by decide
example : youjiangReviewSuspension true true true true true true = false := by decide
```

</details>

> 第二十一条　市、流域内县（市、区）人民政府应当划定流域内水产养殖禁养区、限养区和养殖区，并向社会公布。
> 限养区内不得擅自新增水产养殖项目或者扩大养殖规模。
> 流域内县（市、区）人民政府农业农村主管部门应当指导水产养殖企业和个人科学确定养殖规模、品种、密度和方式，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。

[第 21 条 · 限养区新增或扩大项目 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限养区新增或扩大项目。限养区内未经许可，不得新增水产养殖项目或扩大养殖规模 -/
def youjiangRestrictedAquaculture (restricted newProject expansion authorized : Bool) : Bool :=
  restricted && (newProject || expansion) && !authorized

theorem youjiangRestrictedAquacultureRule : youjiangRestrictedAquaculture true false true false = true := by
  simp_all [youjiangRestrictedAquaculture]

example : youjiangRestrictedAquaculture true false true false = true := by decide
example : youjiangRestrictedAquaculture true false true true = false := by decide
```

</details>

> 第三十三条　市、流域内县（市、区）人民政府可以因地制宜营造水源涵养林，实施天然林保护、退耕还林、封山育林、珠江防护林、石漠化综合治理等工程，划定沿河植被缓冲带，增强水源涵养，防治水土流失，改善流域生态环境。
> 流域内饮用水水源保护区、自然保护区、风景名胜区、自治区级以上公益林区等重要生态功能区禁止新种植轮伐期不足十年的用材林，现有属于商品林的速生桉应当在主伐期后限期改造，恢复为有利于涵养水源、保持水土的其他树种。

[第 33 条 · 重要生态功能区用材林限制 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要生态功能区用材林限制。流域内重要生态功能区禁止新种轮伐期不足十年的用材林 -/
def youjiangNewTimberBan (inBasin ecologicalArea newlyPlanted timber : Bool) (rotationYears : Nat) : Bool :=
  inBasin && ecologicalArea && newlyPlanted && timber && decide (rotationYears < 10)

theorem youjiangNewTimberBanRule (b e n t : Bool) : youjiangNewTimberBan b e n t 10 = false := by
  simp_all [youjiangNewTimberBan]

example : youjiangNewTimberBan true true true true 9 = true := by decide
example : youjiangNewTimberBan true true true true 10 = false := by decide
```

</details>

> 第四十三条　本条例自2021年1月1日起施行。

[第 43 条 · 施行日期 · 查看 Lean 形式化](百色市右江流域水环境保护条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。以通过校验的公历日期编码为年月日整数，归档末条载明自2021年1月1日起施行 -/
def youjiangEffectiveDate (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem youjiangEffectiveDateRule : youjiangEffectiveDate 20210101 = true := by
  simp_all [youjiangEffectiveDate]

example : youjiangEffectiveDate 20210101 = true := by decide
example : youjiangEffectiveDate 20201231 = false := by decide
```

</details>

### [百色市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c)

索引公布日 2025-12-09，施行日 2025-12-09。

> 第三条　市容和环境卫生管理工作坚持以人为本、属地管理、科学高效、公众参与的原则。

[第 3 条 · 市容和环境卫生管理原则 · 查看 Lean 形式化](百色市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生管理原则。坚持以人为本、属地管理、科学高效、公众参与。 -/
def sanitationPrinciplesRule (peopleCentered territorialManagement scientificEfficient publicParticipation : Bool) : Bool := peopleCentered && territorialManagement && scientificEfficient && publicParticipation

theorem sanitationPrinciples (peopleCentered territorialManagement scientificEfficient publicParticipation : Bool) (h : sanitationPrinciplesRule peopleCentered territorialManagement scientificEfficient publicParticipation = true) : publicParticipation = true := by
  cases publicParticipation <;> simp_all [sanitationPrinciplesRule]

example : sanitationPrinciplesRule true true true true = true := by decide
example : sanitationPrinciplesRule true true true false = false := by decide
```

</details>

> 第六条　提倡和鼓励居民委员会、住宅小区业主大会依法制定维护市容和环境卫生的公约，协助、组织、动员、指导社区内单位和居民积极参加市容和环境卫生管理活动，对社区内违反市容和环境卫生管理规定的行为进行监督、劝阻、举报。

[第 6 条 · 社区公约的政策倡导 · 查看 Lean 形式化](百色市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公约的政策倡导。提倡和鼓励居民委员会或住宅小区业主大会依法制定维护市容和环境卫生公约。 -/
def communitySanitationCompactRule (residentsCommittee ownersAssembly lawfulCompact : Bool) : Bool := (residentsCommittee || ownersAssembly) && lawfulCompact

theorem communitySanitationCompact (residentsCommittee ownersAssembly lawfulCompact : Bool) (h : ownersAssembly = true) : communitySanitationCompactRule residentsCommittee ownersAssembly lawfulCompact = lawfulCompact := by
  simp [communitySanitationCompactRule, h]

example : communitySanitationCompactRule false true true = true := by decide
example : communitySanitationCompactRule true false false = false := by decide
```

</details>

> 第十一条　城市照明设施的所有权人或者管理者，应当保持照明设施完好，出现破损、污损或者其他影响市容情形的，应当及时修复、清洁或者更换。

[第 11 条 · 照明设施损污处置 · 查看 Lean 形式化](百色市市容和环境卫生管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 照明设施损污处置。照明设施破损、污损或出现其他影响市容情形时，所有权人或管理者须及时修复、清洁或者更换。 -/
def lightingResponseRule (affectsAppearance timelyRepair timelyCleaning timelyReplacement : Bool) : Bool := !affectsAppearance || timelyRepair || timelyCleaning || timelyReplacement

theorem lightingResponse (affectsAppearance timelyRepair timelyCleaning timelyReplacement : Bool) (h : timelyReplacement = true) : lightingResponseRule affectsAppearance timelyRepair timelyCleaning timelyReplacement = true := by
  simp [lightingResponseRule, h]

example : lightingResponseRule true false false true = true := by decide
example : lightingResponseRule true false false false = false := by decide
```

</details>

> 第二十四条　建设工程施工场地与市政道路连接的道路应当硬化，场内应当设置集水池、沉淀池、排水沟，出口处应当设置冲洗平台冲洗车辆。

[第 24 条 · 施工场地道路与排水、冲洗设施 · 查看 Lean 形式化](百色市市容和环境卫生管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工场地道路与排水、冲洗设施。连接市政道路的道路应硬化，场内设置集水池、沉淀池及排水沟，出口应设冲洗平台冲洗车辆。 -/
def constructionSiteDrainageRule (connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit : Bool) : Bool := connectorPaved && collectionPool && sedimentationPool && drainageDitch && exitWashPlatform && vehiclesWashedAtExit

theorem constructionSiteDrainage (connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit : Bool) (h : constructionSiteDrainageRule connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit = true) : vehiclesWashedAtExit = true := by
  cases vehiclesWashedAtExit <;> simp_all [constructionSiteDrainageRule]

example : constructionSiteDrainageRule true true true true true true = true := by decide
example : constructionSiteDrainageRule true true true true true false = false := by decide
```

</details>

### [百色市德保矮马遗传资源保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第一条　为了加强德保矮马遗传资源保护与利用，根据《中华人民共和国畜牧法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。立法目的涵盖保护和利用，并以畜牧法等法律法规为依据、结合本市实际。 -/
def ponyEnactmentBasisRule (protectResources useResources statutoryBasis localConditions : Bool) : Bool := protectResources && useResources && statutoryBasis && localConditions

theorem ponyEnactmentBasis (protectResources useResources statutoryBasis localConditions : Bool) (h : ponyEnactmentBasisRule protectResources useResources statutoryBasis localConditions = true) : localConditions = true := by
  cases localConditions <;> simp_all [ponyEnactmentBasisRule]

example : ponyEnactmentBasisRule true true true true = true := by decide
example : ponyEnactmentBasisRule true true true false = false := by decide
```

</details>

> 第三条　德保矮马遗传资源的保护与利用应当坚持政府主导、多元参与、保护优先、合理利用、可持续发展的原则。

[第 3 条 · 保护与利用的原则 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护与利用的原则。实行政府主导、多元参与、保护优先、合理利用、可持续发展。 -/
def ponyGovernancePrinciplesRule (governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment : Bool) : Bool := governmentLed && diverseParticipation && conservationFirst && reasonableUse && sustainableDevelopment

theorem ponyGovernancePrinciples (governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment : Bool) (h : ponyGovernancePrinciplesRule governmentLed diverseParticipation conservationFirst reasonableUse sustainableDevelopment = true) : sustainableDevelopment = true := by
  cases sustainableDevelopment <;> simp_all [ponyGovernancePrinciplesRule]

example : ponyGovernancePrinciplesRule true true true true true = true := by decide
example : ponyGovernancePrinciplesRule true true true true false = false := by decide
```

</details>

> 第六条　百色市、德保县人民政府应当严格实行畜禽遗传资源保护制度，采取活体保种与遗传材料保存相结合的方式，加强德保矮马遗传资源保护。

[第 6 条 · 市县政府施行制度义务 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府施行制度义务。百色市和德保县人民政府应严格实行畜禽遗传资源保护制度。 -/
def ponyProtectionSystemRule (isBaiseGovernment isDebaoGovernment implementsProtectionSystem : Bool) : Bool := !(isBaiseGovernment || isDebaoGovernment) || implementsProtectionSystem

theorem ponyProtectionSystem (isBaiseGovernment isDebaoGovernment implementsProtectionSystem : Bool) (h : isDebaoGovernment = true) : ponyProtectionSystemRule isBaiseGovernment isDebaoGovernment implementsProtectionSystem = implementsProtectionSystem := by
  simp [ponyProtectionSystemRule, h]

example : ponyProtectionSystemRule true false true = true := by decide
example : ponyProtectionSystemRule false true false = false := by decide
```

</details>

> 第七条　百色市、德保县人民政府农业农村主管部门应当加强德保矮马遗传资源登记管理，定期组织开展德保矮马遗传资源调查与统计工作，掌握德保矮马种群规模、质量、结构、分布等基础信息。

[第 7 条 · 农业农村主管部门登记调查职责 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门登记调查职责。加强登记管理，定期组织调查和统计。 -/
def ponyRegistrationSurveyRule (registrationManaged periodicSurvey periodicStatistics : Bool) : Bool := registrationManaged && periodicSurvey && periodicStatistics

theorem ponyRegistrationSurvey (registrationManaged periodicSurvey periodicStatistics : Bool) (h : ponyRegistrationSurveyRule registrationManaged periodicSurvey periodicStatistics = true) : periodicStatistics = true := by
  cases periodicStatistics <;> simp_all [ponyRegistrationSurveyRule]

example : ponyRegistrationSurveyRule true true true = true := by decide
example : ponyRegistrationSurveyRule true true false = false := by decide
```

</details>

> 第十三条　鼓励和支持高等学校、科研机构、企业加强德保矮马遗传资源保护与利用的研究，推动研究成果的转化应用。

[第 13 条 · 成果转化的政策支持 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成果转化的政策支持。鼓励和支持高校、科研机构、企业开展有关研究并推动成果转化应用。 -/
def ponyResearchSupportRule (encouraged supported promotesApplication : Bool) : Bool := encouraged && supported && promotesApplication

theorem ponyResearchSupport (encouraged supported promotesApplication : Bool) (h : ponyResearchSupportRule encouraged supported promotesApplication = true) : promotesApplication = true := by
  cases promotesApplication <;> simp_all [ponyResearchSupportRule]

example : ponyResearchSupportRule true true true = true := by decide
example : ponyResearchSupportRule true true false = false := by decide
```

</details>

> 第十六条　鼓励和支持涉马行业协会依法参与德保矮马遗传资源保护与利用，发挥其在行业服务、行业自律和行业协调等方面的作用。

[第 16 条 · 涉马行业协会参与的政策支持 · 查看 Lean 形式化](百色市德保矮马遗传资源保护与利用条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉马行业协会参与的政策支持。鼓励和支持涉马行业协会依法参与保护与利用。 -/
def ponyAssociationParticipationRule (isEquineAssociation encouraged supported lawfulParticipation : Bool) : Bool := isEquineAssociation && encouraged && supported && lawfulParticipation

theorem ponyAssociationParticipation (isEquineAssociation encouraged supported lawfulParticipation : Bool) (h : ponyAssociationParticipationRule isEquineAssociation encouraged supported lawfulParticipation = true) : lawfulParticipation = true := by
  cases lawfulParticipation <;> simp_all [ponyAssociationParticipationRule]

example : ponyAssociationParticipationRule true true true true = true := by decide
example : ponyAssociationParticipationRule true true true false = false := by decide
```

</details>

> 第二十条　本条例自2026年5月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [百色市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57)

索引公布日 2022-04-11，施行日 2022-10-01。

> 第十一条　房屋或者其他建（构）筑物拆除施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：
> （一）配备并使用防风抑尘设备；
> （二）采取持续加压喷淋措施；
> （三）人口密集区、临街区拆除作业设置防护排架，并外挂密目式防尘安全网；
> （四）采用爆破方式拆除的，在爆破作业区外围洒水喷淋，爆破后立即采取相应防尘措施；
> （五）拆除工程完成后不能及时开工建设的，采取覆盖、洒水等防尘措施。

[第 11 条 · 拆除工程完工后待建期防尘 · 查看 Lean 形式化](百色市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除工程完工后待建期防尘。完成拆除后不能及时开工建设时，采取覆盖、洒水等防尘措施。 -/
def demolitionWaitingDustRule (demolitionComplete constructionDelayed covered watered otherDustControl : Bool) : Bool := !(demolitionComplete && constructionDelayed) || covered || watered || otherDustControl

theorem demolitionWaitingDust (demolitionComplete constructionDelayed covered watered otherDustControl : Bool) (h : covered = true) : demolitionWaitingDustRule demolitionComplete constructionDelayed covered watered otherDustControl = true := by
  simp [demolitionWaitingDustRule, h]

example : demolitionWaitingDustRule true true true false false = true := by decide
example : demolitionWaitingDustRule true true false false false = false := by decide
```

</details>

> 第十八条　开矿采石及其加工作业，应当采取下列防尘措施：
> （一）开采作业采用自带收尘器的钻孔设备，在爆破环节采取水泡泥除尘、湿式喷淋除尘等措施；
> （二）产生粉尘的生产设备、生产环节采取封闭负压除尘措施或者其他有效除尘措施；
> （三）矿石输送应当采用封闭输送带，并对上、下料口进行密闭；矿石装卸应当采取密闭措施，并采取喷淋等降尘措施。

[第 18 条 · 矿石输送环节防尘 · 查看 Lean 形式化](百色市扬尘污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿石输送环节防尘。矿石输送采用封闭输送带，上料口和下料口密闭。 -/
def oreConveyanceDustRule (enclosedConveyor sealedLoadingInlet sealedDischargeOutlet : Bool) : Bool := enclosedConveyor && sealedLoadingInlet && sealedDischargeOutlet

theorem oreConveyanceDust (enclosedConveyor sealedLoadingInlet sealedDischargeOutlet : Bool) (h : oreConveyanceDustRule enclosedConveyor sealedLoadingInlet sealedDischargeOutlet = true) : sealedDischargeOutlet = true := by
  cases sealedDischargeOutlet <;> simp_all [oreConveyanceDustRule]

example : oreConveyanceDustRule true true true = true := by decide
example : oreConveyanceDustRule true true false = false := by decide
```

</details>

### [百色市旧石器时代遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419)

索引公布日 2021-06-07，施行日 2021-10-01。

> 第十五条　在核定公布为各级文物保护单位的旧石器时代遗址保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证遗址安全，并依法履行审批手续。

[第 15 条 · 保护范围内的其他工程和作业审批 · 查看 Lean 形式化](百色市旧石器时代遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的其他工程和作业审批。编码保护范围内原则禁止及特殊情形的例外条件。 -/
def fitsProtectedAreaRestriction
    (withinScope exceptional siteSafe approved : Bool) : Bool :=
  !withinScope || (exceptional && siteSafe && approved)

theorem approvalWithoutSiteSafeguardFails (exceptional : Bool) :
    fitsProtectedAreaRestriction true exceptional false true = false := by
  cases exceptional <;> decide

example : fitsProtectedAreaRestriction true true true true = true := by decide
example : fitsProtectedAreaRestriction true true true false = false := by decide
```

</details>

> 第十九条　经批准在核定公布为各级文物保护单位的旧石器时代遗址保护范围内进行建设工程或者爆破、钻探、挖掘等作业以及在建设控制地带内进行建设工程的，建设单位应当在项目动工前制定保护措施，并根据旧石器时代遗址的保护级别征求相应文物行政主管部门的意见，文物行政主管部门应当给予指导。
> 进行建设工程或者爆破、钻探、挖掘等作业涉及已登记公布但尚未核定为文物保护单位的旧石器时代遗址，建设单位应当参照前款规定制定保护措施。

[第 19 条 · 建设单位的保护措施、征求意见及文物行政主管部门指导 · 查看 Lean 形式化](百色市旧石器时代遗址保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位的保护措施、征求意见及文物行政主管部门指导。编码经批准项目的动工前措施、征求相应主管部门意见及该部门给予指导，以及已登记未核定遗址项目的参照制定措施要求。 -/
inductive ProjectScope where
  | approvedProtectedRange | approvedControlZone
  | registeredWithoutDesignation | other

def fitsDeveloperDuties (scope : ProjectScope)
    (protectionMeasures beforeWork matchingOfficeConsulted : Bool) : Bool :=
  match scope with
  | .approvedProtectedRange | .approvedControlZone =>
    protectionMeasures && beforeWork && matchingOfficeConsulted
  | .registeredWithoutDesignation => protectionMeasures
  | .other => true

theorem registeredProjectNeedsMeasures (beforeWork consulted : Bool) :
    fitsDeveloperDuties .registeredWithoutDesignation false beforeWork consulted = false := by
  rfl

example : fitsDeveloperDuties .approvedControlZone true true true = true := by decide
example : fitsDeveloperDuties .approvedProtectedRange true true false = false := by decide
example : fitsDeveloperDuties .registeredWithoutDesignation true true true = true := by decide

def fitsAuthorityGuidanceDuty (scope : ProjectScope)
    (matchingOfficeConsulted guidanceGiven : Bool) : Bool :=
  match scope with
  | .approvedProtectedRange | .approvedControlZone =>
    !matchingOfficeConsulted || guidanceGiven
  | .registeredWithoutDesignation | .other => true

example : fitsAuthorityGuidanceDuty .approvedProtectedRange true true = true := by decide
example : fitsAuthorityGuidanceDuty .approvedControlZone true false = false := by decide
```

</details>

### [百色市澄碧河水库水质保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0)

索引公布日 2025-12-09，施行日 2025-12-09。

> 第二条　澄碧河水库（以下简称水库）水质保护范围的划定，饮用水水源保护，防治污染和其他公害，监督管理，适用本条例。

[第 2 条 · 水质保护事项的适用范围 · 查看 Lean 形式化](百色市澄碧河水库水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水质保护事项的适用范围。条例适用于水库水质保护范围的划定、水源保护、公害防治和监督管理 -/
def reservoirCoverage (reservoir delineation sourceProtection pollutionPrevention oversight : Bool) : Bool :=
  reservoir && (delineation || sourceProtection || pollutionPrevention || oversight)

theorem reservoirCoverageRule (s p o : Bool) : reservoirCoverage true true s p o = true := by
  simp_all [reservoirCoverage]

example : reservoirCoverage true false false true false = true := by decide
example : reservoirCoverage false true false false false = false := by decide
```

</details>

> 第三条　水库水质保护遵循科学规划、保护优先、综合防治、合理利用、属地管理、分级负责、公众参与、确保安全的原则。

[第 3 条 · 水库水质保护原则 · 查看 Lean 形式化](百色市澄碧河水库水质保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库水质保护原则。规划、保护优先、综合防治、合理利用、属地管理、分级负责、公众参与及安全均纳入保护原则 -/
def reservoirPrinciples (planning protection prevention use territorial tiered participation safety : Bool) : Bool :=
  planning && protection && prevention && use && territorial && tiered && participation && safety

theorem reservoirPrinciplesRule (a b c d e f h : Bool) : reservoirPrinciples a b c d e f false h = false := by
  simp_all [reservoirPrinciples]

example : reservoirPrinciples true true true true true true true true = true := by decide
example : reservoirPrinciples true true true true true true false true = false := by decide
```

</details>

> 第七条　市人民政府和右江区、凌云县人民政府有关部门按照职责做好水库水质保护范围内的下列工作：
> （一）生态环境主管部门负责水功能区划编制以及划定、水质污染防治统一监督管理；
> （二）水行政主管部门负责水资源保护、河道综合治理等监督管理；
> （三）城市管理部门负责生活污水处理、生活垃圾处置的监督管理；
> （四）农业农村主管部门负责监督指导农药、化肥、农膜等农业投入品的使用，防治农业面源污染，并对畜禽养殖污染防治和渔业资源增殖进行指导；
> （五）林业主管部门负责水源林营造、湿地保护、原生灌木植被和防护林的保护以及森林安全等监督管理。
> 市人民政府和右江区、凌云县人民政府发展改革、财政、公安、自然资源、住房城乡建设、工业和信息化、文化广电体育和旅游、交通运输、卫生健康、市场监督管理、审计、商务等有关部门和海事管理机构在各自职责范围内共同做好水库水质保护工作。

[第 7 条 · 城市管理部门的两项监督职责 · 查看 Lean 形式化](百色市澄碧河水库水质保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理部门的两项监督职责。在水质保护范围内，城市管理部门监督生活污水处理和生活垃圾处置 -/
def reservoirMunicipalOversight (competentCityManagement inScope sewage waste : Bool) : Bool :=
  competentCityManagement && inScope && (sewage || waste)

theorem reservoirMunicipalOversightRule (c s w : Bool) : reservoirMunicipalOversight c false s w = false := by
  simp_all [reservoirMunicipalOversight]

example : reservoirMunicipalOversight true true false true = true := by decide
example : reservoirMunicipalOversight true false true false = false := by decide
```

</details>

> 第十七条　市人民政府和右江区、凌云县人民政府应当在水库水质保护范围内采取天然林保护、退耕还林、封山育林、营造水源涵养林等措施，增强森林植被水源涵养功能，防治水土流失，维护生物多样性，改善水库生态环境。
> 在水库水质保护范围内，鼓励群众将经济果木林改造为有益于生态保护的林分；禁止新种植轮伐期不足十年的用材林，现有属于商品林的速生桉应当在主伐期后限期改造，恢复为乡土阔叶等其他树种。

[第 17 条 · 新种用材林的轮伐期限制 · 查看 Lean 形式化](百色市澄碧河水库水质保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新种用材林的轮伐期限制。保护范围内禁止新种植轮伐期不足十年的用材林 -/
def reservoirNewTimberBan (inScope newlyPlanted timber : Bool) (rotationYears : Nat) : Bool :=
  inScope && newlyPlanted && timber && decide (rotationYears < 10)

theorem reservoirNewTimberBanRule (s n t : Bool) : reservoirNewTimberBan s n t 10 = false := by
  simp_all [reservoirNewTimberBan]

example : reservoirNewTimberBan true true true 9 = true := by decide
example : reservoirNewTimberBan true true true 10 = false := by decide
```

</details>

### [百色市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc)

按索引 2025-12-09 公布版本，2025-12-09 施行。

> 第三十七条　交付市人民代表大会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程。

[第 37 条 · 市人民代表大会全体会议表决未获通过的法规案 · 查看 Lean 形式化](百色市立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会全体会议表决未获通过的法规案。提案人认为必须制定时，可以依本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程。 -/
structure Reintroduction where
  failedPlenaryVote : Bool
  proposerDeemsEnactmentNecessary : Bool
  followsOrdinanceProcedure : Bool
  resubmitsToCityCongress : Bool
  presidiumDecidesToList : Bool

def mayReintroduce (bill : Reintroduction) : Bool :=
  bill.failedPlenaryVote && bill.proposerDeemsEnactmentNecessary &&
    bill.followsOrdinanceProcedure && bill.resubmitsToCityCongress

def listedUnderArticle37 (bill : Reintroduction) : Bool :=
  mayReintroduce bill && bill.presidiumDecidesToList

theorem reintroductionAndAgendaUnderArticle37 (bill : Reintroduction)
    (failed : bill.failedPlenaryVote = true)
    (necessary : bill.proposerDeemsEnactmentNecessary = true)
    (procedure : bill.followsOrdinanceProcedure = true)
    (recipient : bill.resubmitsToCityCongress = true) :
    mayReintroduce bill = true ∧
      (listedUnderArticle37 bill = true ↔ bill.presidiumDecidesToList = true) := by
  simp [listedUnderArticle37, mayReintroduce, failed, necessary, procedure, recipient]

example : listedUnderArticle37 ⟨true, true, true, true, true⟩ = true := by decide
example : mayReintroduce ⟨true, true, true, true, false⟩ = true ∧
    listedUnderArticle37 ⟨true, true, true, true, false⟩ = false := by decide
example : mayReintroduce ⟨true, true, false, true, true⟩ = false := by decide
```

</details>

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。
> 向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](百色市立法条例.lean#L13)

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

### [百色市芒果产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad)

索引公布日 2024-04-08，施行日 2024-05-01。

> 第十三条　市、县（市、区）人民政府农业农村主管部门应当加强芒果病虫害防控体系建设，开展病虫害预测预报和统防统治工作。
> 芒果生产者发现芒果新型病虫害或者疑似检疫性病虫害时，应当及时向所在地县（市、区）人民政府农业农村主管部门或者乡镇人民政府、街道办事处报告。

[第 13 条 · 发现后的行政报告 · 查看 Lean 形式化](百色市芒果产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现后的行政报告。仅编码发现后的及时报告和可选属地受理机关。 -/
inductive ReportOffice where
  | countyAgriculture | township | street | other
  deriving DecidableEq

def fitsReportDuty (discovery isLocal timely : Bool) (office : ReportOffice) : Bool :=
  !discovery || (isLocal && timely && decide (office ≠ .other))

theorem timelyStreetReportQualifies :
    fitsReportDuty true true true .street = true := by decide

example : fitsReportDuty true true false .countyAgriculture = false := by decide
example : fitsReportDuty true false true .township = false := by decide
example : fitsReportDuty true true true .township = true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [百色市万峰湖保护条例](原文/百色市万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](百色市万峰湖保护条例.lean#L11) · [3](百色市万峰湖保护条例.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L13) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 分项义务](条文补录301.lean#L34) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 两项义务分句核对](条文补录4901.lean#L12) · [12](百色市万峰湖保护条例.lean#L42) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 并列依据核对](条文补录2301.lean#L12) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 禁止行为](条文补录001.lean#L14) · [18](百色市万峰湖保护条例.lean#L57) · [19](百色市万峰湖保护条例.lean#L76) · [第 20 条 · 制定编制主体](条文补录2201.lean#L12) · [第 21 条 · 并列义务](条文补录401.lean#L15) · [第 22 条 · 并列义务](条文补录401.lean#L28) · [第 23 条 · 加强工作](条文补录1701.lean#L12) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 27 条 · 并列两项任务](条文补录1101.lean#L39) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 责任转致核对](条文补录3301.lean#L12) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [31](百色市万峰湖保护条例.lean#L91) · [第 32 条 · 何时开始施行](条文补录001.lean#L35) |
| [百色市农贸市场管理条例](原文/百色市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L93) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 9 条 · 分句条件禁止](条文补录601.lean#L40) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 条件禁止](条文补录401.lean#L54) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L12) · [13](百色市农贸市场管理条例.lean#L11) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 15 条 · 数量上限](条文补录101.lean#L41) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 分项义务](条文补录301.lean#L109) · [第 18 条 · 提前量](条文补录101.lean#L53) · [第 19 条 · 义务](行为规范001.lean#L50) · [第 20 条 · 义务与禁止](条文补录601.lean#L53) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [22](百色市农贸市场管理条例.lean#L24) · [23](百色市农贸市场管理条例.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L54) · [第 25 条 · 法律法规转致](条文补录1001.lean#L13) · [第 26 条 · 罚款区间](数值规则.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L91) · [第 28 条 · 罚款区间](条文补录001.lean#L104) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [百色市右江流域水环境保护条例](原文/百色市右江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L25) · [3](百色市右江流域水环境保护条例.lean#L11) · [第 4 条 · 单项政策用词核对](条文补录6401.lean#L10) · [5](百色市右江流域水环境保护条例.lean#L25) · [第 6 条 · 公示公开要求](条文补录2401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L65) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 并列义务](条文补录401.lean#L67) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L69) · [16](百色市右江流域水环境保护条例.lean#L43) · [第 17 条 · 义务与禁止](条文补录601.lean#L79) · [18](百色市右江流域水环境保护条例.lean#L58) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [21](百色市右江流域水环境保护条例.lean#L73) · [第 22 条 · 组织活动](条文补录1701.lean#L25) · [第 23 条 · 办理程度核对](条文补录2501.lean#L26) · [第 24 条 · 加强工作](条文补录1701.lean#L38) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 27 条 · 禁止行为](条文补录001.lean#L117) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 29 条 · 直接负责事项](条文补录801.lean#L56) · [第 30 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L12) · [33](百色市右江流域水环境保护条例.lean#L89) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 并列三项任务](条文补录1101.lean#L65) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 罚款区间](条文补录001.lean#L136) · [第 38 条 · 罚款区间](条文补录001.lean#L149) · [第 39 条 · 罚款区间](数值规则.lean#L53) · [第 40 条 · 罚款区间](条文补录001.lean#L164) · [第 41 条 · 任一情形](条文补录001.lean#L177) · [第 42 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [43](百色市右江流域水环境保护条例.lean#L104) |
| [百色市市容和环境卫生管理条例](原文/百色市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [3](百色市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [6](百色市市容和环境卫生管理条例.lean#L24) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 8 条 · 决定审批主体](条文补录2201.lean#L51) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [11](百色市市容和环境卫生管理条例.lean#L37) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 14 条 · 并列公开核对](条文补录2301.lean#L40) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 20 条 · 义务中的两项关联记录](条文补录14801.lean#L12) · [第 21 条 · 并列义务](条文补录401.lean#L132) · [第 22 条 · 禁止行为](条文补录001.lean#L279) · [第 23 条 · 禁止](行为规范001.lean#L103) · [24](百色市市容和环境卫生管理条例.lean#L50) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 27 条 · 公示公开要求](条文补录2401.lean#L24) · [第 28 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L107) · [第 31 条 · 法律法规转致](条文补录1001.lean#L65) · [第 32 条 · 罚款区间](条文补录001.lean#L303) · [第 33 条 · 罚款区间](条文补录001.lean#L316) · [第 34 条 · 罚款区间](条文补录001.lean#L331) · [第 35 条 · 罚款区间](条文补录001.lean#L345) · [第 36 条 · 罚款区间](条文补录001.lean#L358) · [第 37 条 · 罚款区间](数值规则.lean#L80) · [第 38 条 · 罚款区间](条文补录001.lean#L371) · [第 39 条 · 罚款区间](条文补录001.lean#L385) · [第 40 条 · 罚款区间](条文补录001.lean#L398) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 43 条 · 何时开始施行](条文补录14201.lean#L28) |
| [百色市德保矮马遗传资源保护与利用条例](原文/百色市德保矮马遗传资源保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81) | 20 | [1](百色市德保矮马遗传资源保护与利用条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L165) · [3](百色市德保矮马遗传资源保护与利用条例.lean#L24) · [第 4 条 · 主体许可行为](条文补录901.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](百色市德保矮马遗传资源保护与利用条例.lean#L37) · [7](百色市德保矮马遗传资源保护与利用条例.lean#L50) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 加强工作](条文补录1701.lean#L90) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 义务](行为规范001.lean#L114) · [13](百色市德保矮马遗传资源保护与利用条例.lean#L63) · [第 14 条 · 并列两项任务](条文补录1101.lean#L117) · [第 15 条 · 鼓励事项](条文补录1501.lean#L68) · [16](百色市德保矮马遗传资源保护与利用条例.lean#L76) · [第 17 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 18 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L64) · [20](施行日期.lean#L1) |
| [百色市扬尘污染防治条例](原文/百色市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 3 条 · 层级职责核对](条文补录4701.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L121) · [第 6 条 · 并列四项任务](条文补录1101.lean#L130) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 8 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [11](百色市扬尘污染防治条例.lean#L11) · [第 12 条 · 清单义务适用](条文补录2001.lean#L41) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L105) · [18](百色市扬尘污染防治条例.lean#L29) · [第 19 条 · 分句条件义务](条文补录601.lean#L118) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 制定文件](条文补录1601.lean#L77) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 义务](行为规范001.lean#L129) · [第 24 条 · 罚款区间](条文补录001.lean#L414) · [第 25 条 · 罚款区间](条文补录001.lean#L430) · [第 26 条 · 罚款区间](数值规则.lean#L93) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 28 条 · 何时开始施行](条文补录14201.lean#L42) |
| [百色市旧石器时代遗址保护条例](原文/百色市旧石器时代遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 8 条 · 加强工作](条文补录1701.lean#L129) · [第 9 条 · 公示公开要求](条文补录2401.lean#L37) · [第 10 条 · 并列两项任务](条文补录1101.lean#L143) · [第 11 条 · 组织活动](条文补录1701.lean#L142) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [15](百色市旧石器时代遗址保护条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L447) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 协调关系核对](条文补录2701.lean#L25) · [19](百色市旧石器时代遗址保护条例.lean#L27) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 立即办理](条文补录1201.lean#L39) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 23 条 · 阶段义务](条文补录501.lean#L67) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 罚款上限](条文补录101.lean#L64) · [第 27 条 · 罚款上限](条文补录101.lean#L75) · [第 28 条 · 罚款区间](条文补录001.lean#L471) · [第 29 条 · 罚款区间](数值规则.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L484) · [第 31 条 · 任一情形](条文补录001.lean#L497) · [第 32 条 · 何时开始施行](条文补录001.lean#L514) |
| [百色市澄碧河水库水质保护条例](原文/百色市澄碧河水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](百色市澄碧河水库水质保护条例.lean#L11) · [3](百色市澄碧河水库水质保护条例.lean#L25) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 5 条 · 普遍禁止](条文补录701.lean#L27) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [7](百色市澄碧河水库水质保护条例.lean#L39) · [第 8 条 · 分项义务](条文补录301.lean#L199) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 11 条 · 规划方案核对](条文补录1401.lean#L65) · [第 12 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 13 条 · 标准规范核对](条文补录1401.lean#L78) · [第 14 条 · 禁止行为](条文补录001.lean#L540) · [第 15 条 · 禁止行为](条文补录001.lean#L556) · [第 16 条 · 禁止行为](条文补录001.lean#L571) · [17](百色市澄碧河水库水质保护条例.lean#L59) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 规定要求核对](条文补录1401.lean#L91) · [第 22 条 · 并列义务](条文补录401.lean#L184) · [第 23 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L136) · [第 26 条 · 工作日数余量](条文补录001.lean#L587) · [第 27 条 · 任一情形](条文补录001.lean#L601) · [第 28 条 · 罚款区间](条文补录001.lean#L620) · [第 29 条 · 罚款区间](数值规则.lean#L119) · [第 30 条 · 责任转致核对](条文补录3301.lean#L82) · [第 31 条 · 何时开始施行](条文补录14201.lean#L56) |
| [百色市立法条例](原文/百色市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L143) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 15 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 义务](行为规范001.lean#L147) · [第 19 条 · 办理管理主体](条文补录2201.lean#L64) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 25 条 · 日数余量](条文补录001.lean#L634) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 36 条 · 过半数](条文补录101.lean#L86) · [37](百色市立法条例.lean#L45) · [第 38 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 39 条 · 条件义务](条文补录401.lean#L197) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 42 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 44 条 · 派员职责核对](条文补录2801.lean#L39) · [第 45 条 · 条件义务](条文补录401.lean#L210) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 报告报送要求](条文补录2401.lean#L50) · [48](百色市立法条例.lean#L13) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L96) · [第 50 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 51 条 · 过半数](条文补录101.lean#L99) · [第 52 条 · 可选决策程序](条文补录3101.lean#L54) · [第 53 条 · 可选办理方式](条文补录3101.lean#L68) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 55 条 · 决定审批主体](条文补录2201.lean#L77) · [第 56 条 · 可选决策程序](条文补录3101.lean#L82) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 58 条 · 日数余量](条文补录001.lean#L648) · [第 59 条 · 条件义务](条文补录401.lean#L223) · [第 60 条 · 日数余量](条文补录001.lean#L662) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 62 条 · 限定方式与选择办理](条文补录13801.lean#L28) · [第 63 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 65 条 · 过半数](条文补录101.lean#L112) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 67 条 · 条件义务](条文补录401.lean#L236) · [第 68 条 · 条件义务](条文补录401.lean#L249) · [第 69 条 · 直接负责事项](条文补录801.lean#L161) · [第 70 条 · 条件义务](条文补录401.lean#L262) · [第 71 条 · 日数余量](条文补录001.lean#L677) · [第 72 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 73 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 74 条 · 主体许可行为](条文补录901.lean#L51) · [第 75 条 · 义务](行为规范001.lean#L151) · [第 76 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 77 条 · 义务](行为规范001.lean#L155) · [第 78 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 79 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 80 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 81 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 82 条 · 何时开始施行](条文补录14201.lean#L70) |
| [百色市芒果产业发展条例](原文/百色市芒果产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L162) · [第 7 条 · 并列两项任务](条文补录1101.lean#L156) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 9 条 · 加强工作](条文补录1701.lean#L181) · [第 10 条 · 并列两项任务](条文补录1101.lean#L169) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [13](百色市芒果产业发展条例.lean#L11) · [第 14 条 · 加强工作](条文补录1701.lean#L194) · [第 15 条 · 会同办理](条文补录1201.lean#L52) · [第 16 条 · 并列三项任务](条文补录1101.lean#L182) · [第 17 条 · 鼓励事项](条文补录1501.lean#L96) · [第 18 条 · 规定要求核对](条文补录1401.lean#L117) · [第 19 条 · 加强工作](条文补录1701.lean#L207) · [第 20 条 · 义务](行为规范001.lean#L166) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 22 条 · 并列两项任务](条文补录1101.lean#L195) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L170) · [第 25 条 · 条件义务](条文补录401.lean#L275) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 27 条 · 并列两项任务](条文补录1101.lean#L208) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 30 条 · 并列三项任务](条文补录1101.lean#L221) · [第 31 条 · 并列三项任务](条文补录1101.lean#L234) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 34 条 · 并列两项任务](条文补录1101.lean#L247) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 36 条 · 义务](行为规范001.lean#L174) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 39 条 · 何时开始施行](条文补录001.lean#L691) |
| [百色市停车场管理条例](原文/百色市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 8 条 · 适用语境与履行义务](条文补录14403.lean#L28) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 条件禁止](条文补录401.lean#L41) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 禁止](行为规范001.lean#L31) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 义务](行为规范001.lean#L39) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 21 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L43) · [第 23 条 · 主体许可行为](条文补录901.lean#L12) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L53) · [第 26 条 · 数量下限](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L14) · [第 28 条 · 列举情形之一](条文补录301.lean#L73) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 30 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 31 条 · 清单义务适用](条文补录2001.lean#L13) · [第 32 条 · 数量上限](条文补录101.lean#L24) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 34 条 · 分句条件义务](条文补录601.lean#L27) · [第 35 条 · 责任转致核对](条文补录3301.lean#L40) · [第 36 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L48) · [第 38 条 · 罚款区间](数值规则.lean#L25) · [第 39 条 · 罚款区间](条文补录001.lean#L61) · [第 40 条 · 罚款区间](条文补录001.lean#L76) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [百色市城市绿化条例](原文/百色市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 主体权利行使](条文补录901.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L93) · [第 13 条 · 期限余量](数值规则.lean#L66) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 规定要求核对](条文补录1401.lean#L39) · [第 17 条 · 义务](行为规范001.lean#L84) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 制定编制主体](条文补录2201.lean#L38) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L129) · [第 22 条 · 禁止](行为规范001.lean#L88) · [第 23 条 · 禁止](行为规范001.lean#L92) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 26 条 · 禁止](行为规范001.lean#L96) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 29 条 · 禁止行为](条文补录001.lean#L194) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 罚款区间](条文补录001.lean#L212) · [第 32 条 · 罚款区间](条文补录001.lean#L225) · [第 33 条 · 罚款区间](条文补录001.lean#L238) · [第 34 条 · 罚款区间](条文补录001.lean#L251) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [第 36 条 · 何时开始施行](条文补录001.lean#L266) |
| [百色市海绵城市建设管理条例](原文/百色市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 并列义务](条文补录401.lean#L145) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 义务限定核对·依据或标准](条文补录14803.lean#L12) · [第 18 条 · 何时开始施行](条文补录001.lean#L527) |
| [百色市非物质文化遗产保护条例](原文/百色市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 8 条 · 机构身份与应办事项记录](条文补录14802.lean#L28) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 10 条 · 条件禁止](条文补录401.lean#L288) · [第 11 条 · 决定审批主体](条文补录2201.lean#L90) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 13 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 15 条 · 会同办理](条文补录1201.lean#L65) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 17 条 · 会同办理](条文补录1201.lean#L78) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 制定文件](条文补录1601.lean#L142) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 25 条 · 鼓励事项](条文补录1501.lean#L152) · [第 26 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 27 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 30 条 · 法律法规转致](条文补录1001.lean#L91) · [第 31 条 · 何时开始施行](条文补录001.lean#L704) |
| [百色市百色起义文物保护条例](原文/百色市百色起义文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9e6ea2951) | 待核 | [原文第 25 行](原文/百色市百色起义文物保护条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L8) |
