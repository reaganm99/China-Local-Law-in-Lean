# 防城港市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 512 / 512 个可计条号，其中 498 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [防城港市京族文化保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f)

索引公布日 2026-06-11，施行日 2026-08-01。

> 第三条　本条例所保护的京族文化，是指由京族人民世代相传的以物质文化遗产和非物质文化遗产表现的优秀传统文化，是中华文化的组成部分。

[第 3 条 · 京族文化的范围 · 查看 Lean 形式化](防城港市京族文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京族文化的范围。保护对象具有京族人民世代相传、优秀传统文化属性，以物质或非物质文化遗产表现 -/
def protectedJingCulture (transmitted traditionalExcellence tangible intangible : Bool) : Bool :=
  transmitted && traditionalExcellence && (tangible || intangible)

theorem intangibleHeritageSuffices (tangible : Bool) :
    protectedJingCulture true true tangible true = true := by
  simp [protectedJingCulture]

example : protectedJingCulture true true true false = true := by decide
example : protectedJingCulture false true false true = false := by decide
```

</details>

> 第十条　市、东兴市人民政府文化主管部门应当建立健全京族文化信息共享机制，除依法应当保密的信息外，京族文化档案以及相关信息应当予以公开。

[第 10 条 · 京族文化档案及相关信息公开 · 查看 Lean 形式化](防城港市京族文化保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 京族文化档案及相关信息公开。京族文化档案或者相关信息应予公开，依法应当保密的除外 -/
def mustPublishJingInformation (archive related legallyConfidential : Bool) : Bool :=
  (archive || related) && !legallyConfidential

theorem confidentialInformationExempt (archive related : Bool) :
    mustPublishJingInformation archive related true = false := by
  simp [mustPublishJingInformation]

example : mustPublishJingInformation false true false = true := by decide
example : mustPublishJingInformation true false true = false := by decide
```

</details>

> 第十四条　对具有生产性质和社会需求的京族传统技艺、传统医药药物炮制技艺等非物质文化遗产代表性项目，实行生产性保护。
> 文化主管部门应当会同有关部门采取协助宣传、展示、推介产品等措施，将京族传统文化资源转化为文化产品。

[第 14 条 · 传统技艺类代表性项目的生产性保护 · 查看 Lean 形式化](防城港市京族文化保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统技艺类代表性项目的生产性保护。普通传统技艺类非遗代表性项目具有生产性质且有社会需求时实行生产性保护 -/
def productiveSafeguardingForCraft (representative productive socialDemand : Bool) : Bool :=
  representative && productive && socialDemand

theorem productiveSafeguardingRequiresDemand (representative productive : Bool) :
    productiveSafeguardingForCraft representative productive false = false := by
  simp [productiveSafeguardingForCraft]

example : productiveSafeguardingForCraft true true true = true := by decide
example : productiveSafeguardingForCraft false true true = false := by decide
```

</details>

### [防城港市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064)

索引公布日 2018-12-12，施行日 2019-03-01。

> 第九条　公共汽车客运发展规划，按照属地管理原则，由市、县（市）交通运输主管部门会同发展和改革、规划、公安、国土资源、工信、城市管理等主管部门根据城市发展和社会公众基本出行需求统一编制，报本级人民政府批准后实施。

[第 9 条 · 公交客运发展规划编制及实施 · 查看 Lean 形式化](防城港市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交客运发展规划编制及实施。交通运输主管部门按属地会同相关部门，依据城市发展和公众基本出行需求统一编制，经本级政府批准后实施。 -/
def planningImplementationProcessCheck (territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation : Bool) : Bool :=
  territorialJointPreparation && basedOnCityDevelopment && basedOnBasicTravelNeeds && approvedBySameLevelGovernmentBeforeImplementation

theorem planningImplementationProcess (territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation : Bool) :
    planningImplementationProcessCheck territorialJointPreparation basedOnCityDevelopment basedOnBasicTravelNeeds approvedBySameLevelGovernmentBeforeImplementation = true ↔ territorialJointPreparation = true ∧ basedOnCityDevelopment = true ∧ basedOnBasicTravelNeeds = true ∧ approvedBySameLevelGovernmentBeforeImplementation = true := by
  simp [planningImplementationProcessCheck, Bool.and_eq_true, and_assoc]

example : planningImplementationProcessCheck true true true true = true := by decide
example : planningImplementationProcessCheck true true true false = false := by decide
```

</details>

> 第三十八条　交通运输主管部门开展监督检查，不得妨碍运营企业正常的运营活动，不得滥用职权、徇私舞弊、乱收费和乱罚款。

[第 38 条 · 交通运输监督检查行为约束 · 查看 Lean 形式化](防城港市公共汽车客运管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通运输监督检查行为约束。检查不得妨碍正常运营、滥用职权、徇私舞弊、乱收费或者乱罚款。 -/
def inspectionConductMeetsLimitsCheck (normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines : Bool) : Bool :=
  normalOperationsUnobstructed && noAbuseOfPower && noFavoritismOrFraud && noImproperFees && noImproperFines

theorem inspectionConductMeetsLimits (normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines : Bool) :
    inspectionConductMeetsLimitsCheck normalOperationsUnobstructed noAbuseOfPower noFavoritismOrFraud noImproperFees noImproperFines = true ↔ normalOperationsUnobstructed = true ∧ noAbuseOfPower = true ∧ noFavoritismOrFraud = true ∧ noImproperFees = true ∧ noImproperFines = true := by
  simp [inspectionConductMeetsLimitsCheck, Bool.and_eq_true, and_assoc]

example : inspectionConductMeetsLimitsCheck true true true true true = true := by decide
example : inspectionConductMeetsLimitsCheck true true true true false = false := by decide
```

</details>

### [防城港市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286)

索引公布日 2024-12-09，施行日 2025-05-01。

> 第五条　公安机关负责养犬管理工作，建立全市统一的养犬管理信息系统，负责重点管理区的犬只准养登记和狂犬控制、处置，依法查处违法违规养犬行为。
> 农业农村主管部门负责犬只免疫和一般管理区的养犬信息采集，指导和监督犬只尸体无害化处理以及犬只经营、收容救助等场所的防疫工作。
> 城市管理综合执法部门负责犬只收容场所的监督管理工作，查处养犬影响市容环境卫生的行为，控制、处置重点管理区的流浪犬。
> 卫生健康主管部门负责预防狂犬病健康教育、人患狂犬病疫情监测，做好人用狂犬病疫苗接种以及狂犬病人救治的监督管理工作。
> 发展改革、教育、财政、自然资源、住房城乡建设、市场监督管理、文化旅游等部门在各自职责范围内做好养犬监督管理工作。

[第 5 条 · 公安机关养犬行政职责 · 查看 Lean 形式化](防城港市养犬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关养犬行政职责。公安机关建立全市统一的养犬管理信息系统，并负责重点管理区的犬只准养登记。 -/
def policeAdministrativeDutiesMetCheck (establishedCitywideSystem handledKeyZoneRegistration : Bool) : Bool :=
  establishedCitywideSystem && handledKeyZoneRegistration

theorem policeAdministrativeDutiesMet (establishedCitywideSystem handledKeyZoneRegistration : Bool) :
    policeAdministrativeDutiesMetCheck establishedCitywideSystem handledKeyZoneRegistration = true ↔ establishedCitywideSystem = true ∧ handledKeyZoneRegistration = true := by
  simp [policeAdministrativeDutiesMetCheck, Bool.and_eq_true]

example : policeAdministrativeDutiesMetCheck true true = true := by decide
example : policeAdministrativeDutiesMetCheck true false = false := by decide
```

</details>

> 第八条　本市对犬只实施狂犬病全面免疫。
> 饲养犬只的，应当自犬只出生满九十日起十五日内或者犬只狂犬病免疫有效期届满前，到农业农村主管部门确定的接种狂犬病疫苗的动物诊疗机构或者站点为犬只接种疫苗，并领取犬只狂犬病免疫证明。狂犬病疫苗接种费用由养犬人承担。
> 农业农村主管部门应当定期向社会公布接种狂犬病疫苗的机构或者站点，根据实际情况组织动物防疫员等进村入户为犬只接种狂犬病疫苗。

[第 8 条 · 接种机构或者站点的公告职责 · 查看 Lean 形式化](防城港市养犬管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接种机构或者站点的公告职责。农业农村主管部门应当定期向社会公布相应机构或者站点。 -/
inductive SiteNotice where
  | absent
  | internal
  | oneTimePublic
  | periodicPublic
  deriving DecidableEq

def satisfiesSiteNotice (notice : SiteNotice) : Bool :=
  match notice with
  | .periodicPublic => true
  | _ => false

theorem periodicPublicationRequired (notice : SiteNotice) :
    satisfiesSiteNotice notice = true ↔ notice = .periodicPublic := by
  cases notice <;> simp [satisfiesSiteNotice]

example : satisfiesSiteNotice .periodicPublic = true := by decide
example : satisfiesSiteNotice .oneTimePublic = false := by decide
```

</details>

> 第十条　一般管理区实行养犬信息管理制度。农业农村主管部门可以委托疫苗接种机构、接种点或者动物防疫员承担一般管理区养犬信息采集工作。
> 承担养犬信息采集的机构或者人员应当在向养犬人发放犬只狂犬病免疫证明时，将犬只相关信息纳入养犬管理信息系统，发放犬只标识牌，养犬人应当予以配合，并为犬只佩戴犬只标识牌。

[第 10 条 · 一般管理区信息采集程序 · 查看 Lean 形式化](防城港市养犬管理规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区信息采集程序。发放证明时，采集方应同步录入信息并发放标识牌。 -/
def collectionAtCertificateIssuanceCheck (informationEnteredAtIssuance tagIssuedAtIssuance : Bool) : Bool :=
  informationEnteredAtIssuance && tagIssuedAtIssuance

theorem collectionAtCertificateIssuance (informationEnteredAtIssuance tagIssuedAtIssuance : Bool) :
    collectionAtCertificateIssuanceCheck informationEnteredAtIssuance tagIssuedAtIssuance = true ↔ informationEnteredAtIssuance = true ∧ tagIssuedAtIssuance = true := by
  simp [collectionAtCertificateIssuanceCheck, Bool.and_eq_true]

example : collectionAtCertificateIssuanceCheck true true = true := by decide
example : collectionAtCertificateIssuanceCheck true false = false := by decide
```

</details>

### [防城港市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086)

索引公布日 2022-08-13，施行日 2022-11-01。

> 第二十五条　农贸市场发生疑似传染病疫情的，农贸市场开办者应当立即报告卫生健康等部门，并按照传染病防治的有关要求及时采取限制人员流动、关闭市场、封存被污染的物品以及相关设施等措施，配合相关部门做好流行病学调查等工作。

[第 25 条 · 农贸市场开办者的即时报告义务 · 查看 Lean 形式化](防城港市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场开办者的即时报告义务。农贸市场发生疑似传染病疫情时，开办者应当立即报告卫生健康等部门。本模型只处理即时报告。 -/
def breachesImmediateMarketReportingDuty
    (suspectedOutbreakAtMarket reportedImmediatelyToRequiredDepartments : Bool) : Bool :=
  suspectedOutbreakAtMarket && !reportedImmediatelyToRequiredDepartments

theorem suspectedOutbreakWithoutImmediateReportBreachesDuty
    (suspectedOutbreak reported : Bool)
    (hOutbreak : suspectedOutbreak = true) (hReport : reported = false) :
    breachesImmediateMarketReportingDuty suspectedOutbreak reported = true := by
  simp [breachesImmediateMarketReportingDuty, hOutbreak, hReport]

example : breachesImmediateMarketReportingDuty true false = true := by decide
example : breachesImmediateMarketReportingDuty true true = false := by decide
example : breachesImmediateMarketReportingDuty false false = false := by decide
```

</details>

### [防城港市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76)

索引公布日 2017-12-12，施行日 2018-01-01。

> 第三条　市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。

[第 3 条 · 市容和环境卫生工作的原则 · 查看 Lean 形式化](防城港市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生工作的原则。统一领导、属地负责、专业管理和公众参与共同适用 -/
def followsSanitationPrinciples (unified localResponsibility professional publicParticipation : Bool) : Bool :=
  unified && localResponsibility && professional && publicParticipation

theorem sanitationPrinciplesIncludeParticipation (unified localResponsibility professional : Bool) :
    followsSanitationPrinciples unified localResponsibility professional false = false := by
  simp [followsSanitationPrinciples]

example : followsSanitationPrinciples true true true true = true := by decide
example : followsSanitationPrinciples true false true true = false := by decide
```

</details>

> 第三十二条　商品交易市场的所有权人或者管理者应当保持交易场所环境整洁，按照垃圾产生量设置垃圾收集容器，做到每日清理。

[第 32 条 · 商品交易市场环境保洁 · 查看 Lean 形式化](防城港市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品交易市场环境保洁。市场所有权人或者管理者应保持环境整洁，按垃圾量配置容器并每日清理 -/
def marketSanitationFulfilled (cleanSite containersMatchVolume dailyCleaning : Bool) : Bool :=
  cleanSite && containersMatchVolume && dailyCleaning

theorem marketSanitationRequiresDailyCleaning (cleanSite containersMatchVolume : Bool) :
    marketSanitationFulfilled cleanSite containersMatchVolume false = false := by
  simp [marketSanitationFulfilled]

example : marketSanitationFulfilled true true true = true := by decide
example : marketSanitationFulfilled true false true = false := by decide
```

</details>

### [防城港市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72)

索引公布日 2021-04-18，施行日 2021-06-01。

> 第三条　本条例所称建筑垃圾，是指新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及土石方作业、装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
> 前款规定的建筑垃圾中属于危险废物的，依照相关法律、法规的规定处理。

[第 3 条 · 建筑垃圾定义和危险废物处理分流 · 查看 Lean 形式化](防城港市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾定义和危险废物处理分流。规定活动产生的弃土弃料或其他固体废物属于建筑垃圾，其中危险废物另依相关法律法规处理 -/
def isConstructionWaste (listedActivity discardedSoil discardedMaterials otherSolidWaste : Bool) : Bool :=
  listedActivity && (discardedSoil || discardedMaterials || otherSolidWaste)

def needsHazardousWasteRules (constructionWaste hazardous : Bool) : Bool :=
  constructionWaste && hazardous

theorem hazardousConstructionWasteRemainsClassified (soil materials otherSolid : Bool)
    (classified : isConstructionWaste true soil materials otherSolid = true) :
    needsHazardousWasteRules (isConstructionWaste true soil materials otherSolid) true = true := by
  simp [needsHazardousWasteRules, classified]

example : needsHazardousWasteRules (isConstructionWaste true false true false) true = true := by decide
example : isConstructionWaste false true true true = false := by decide
```

</details>

> 第二十条　禁止将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输。

[第 20 条 · 建筑垃圾委托运输 · 查看 Lean 形式化](防城港市城市建筑垃圾管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾委托运输。不得将建筑垃圾交给缺少建筑垃圾运输许可的企业或个人运输 -/
def forbiddenWasteEntrustment (entrustedForTransport constructionWaste holdsPermit : Bool) : Bool :=
  entrustedForTransport && constructionWaste && !holdsPermit

theorem unlicensedConstructionWasteEntrustmentForbidden
    (entrusted constructionWaste : Bool) :
    forbiddenWasteEntrustment entrusted constructionWaste false = (entrusted && constructionWaste) := by
  simp [forbiddenWasteEntrustment]

example : forbiddenWasteEntrustment true true false = true := by decide
example : forbiddenWasteEntrustment true true true = false := by decide
```

</details>

> 第二十三条　禁止在下列区域设置建筑垃圾消纳场：
> （一）饮用水水源保护区、重要水源涵养地；
> （二）永久基本农田和生态公益林地；
> （三）河流、湖泊、水库、渠道、海岸带等保护范围；
> （四）自然保护区、风景名胜区、湿地公园、森林公园；
> （五）溶洞区、活动断层等地质灾害危险区；
> （六）泄洪道及其周边区域；
> （七）公路、铁路沿线保护范围；
> （八）法律、法规规定的其他区域。

[第 23 条 · 建筑垃圾消纳场选址禁区 · 查看 Lean 形式化](防城港市城市建筑垃圾管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾消纳场选址禁区。选址落入任何列举保护范围、危险区或其他法定禁设区即触发禁止 -/
def disposalSiteForbidden (waterSupply farmlandOrForest protectedWaters
    protectedPark geologicalHazard floodway roadRailProtection otherStatutory : Bool) : Bool :=
  waterSupply || farmlandOrForest || protectedWaters || protectedPark ||
    geologicalHazard || floodway || roadRailProtection || otherStatutory

theorem floodwayAloneBarsDisposalSite (roadRail other : Bool) :
    disposalSiteForbidden false false false false false true roadRail other = true := by
  simp [disposalSiteForbidden]

example : disposalSiteForbidden false false false false false false false true = true := by decide
example : disposalSiteForbidden false false false false false false false false = false := by decide
```

</details>

### [防城港市小广告发布管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399)

索引公布日 2021-06-10，施行日 2021-08-01。

> 第三条　本条例所称的小广告发布，是指通过张贴、喷涂、刻画、悬挂、摆放、散发等方式，在公共场所、公共设施、城市道路、建（构）筑物、树木等载体上发布图文、卡片等小幅广告的行为,不包括设置大型户外广告、门面招牌、楼宇标识、公益广告等行为。

[第 3 条 · 小广告发布定义及排除项 · 查看 Lean 形式化](防城港市小广告发布管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小广告发布定义及排除项。在所列载体上以所列方式发布小幅广告的行为，排除明确列举的其他广告设置行为。 -/
def smallAdPublication (coveredMethod coveredCarrier smallFormat excludedDisplay : Bool) : Bool :=
  coveredMethod && coveredCarrier && smallFormat && !excludedDisplay

theorem excludedDisplayOutsideScope (method carrier format : Bool) :
    smallAdPublication method carrier format true = false := by
  simp [smallAdPublication]

example : smallAdPublication true true true false = true := by decide
example : smallAdPublication true true true true = false := by decide
```

</details>

> 第四条　小广告发布管理工作实行统筹协调、属地负责、突出重点、疏堵结合、公众参与的原则。

[第 4 条 · 小广告发布管理原则 · 查看 Lean 形式化](防城港市小广告发布管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小广告发布管理原则。管理工作实行统筹协调、属地负责、突出重点、疏堵结合、公众参与。 -/
def managementPrinciplesCompleteCheck (coordinated territorial focused guidanceAndControl publicParticipation : Bool) : Bool :=
  coordinated && territorial && focused && guidanceAndControl && publicParticipation

theorem managementPrinciplesComplete (coordinated territorial focused guidanceAndControl publicParticipation : Bool) :
    managementPrinciplesCompleteCheck coordinated territorial focused guidanceAndControl publicParticipation = true ↔ coordinated = true ∧ territorial = true ∧ focused = true ∧ guidanceAndControl = true ∧ publicParticipation = true := by
  simp [managementPrinciplesCompleteCheck, Bool.and_eq_true, and_assoc]

example : managementPrinciplesCompleteCheck true true true true true = true := by decide
example : managementPrinciplesCompleteCheck true true true true false = false := by decide
```

</details>

> 第十五条　小广告发布的内容应当真实、合法，表现形式健康，符合社会主义核心价值观。
> 禁止任何单位和个人发布涉赌、涉黄、涉毒、涉枪、金融诈骗、非法行医等涉嫌违法犯罪的小广告。
> 违反前款规定，由公安机关、市场监督管理、卫生健康等主管部门依照有关法律、法规规定进行查处。

[第 15 条 · 小广告内容及表现形式 · 查看 Lean 形式化](防城港市小广告发布管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小广告内容及表现形式。内容真实、合法，形式健康，并符合社会主义核心价值观。 -/
def contentStandardsMetCheck (truthful lawful wholesome consistentWithCoreValues : Bool) : Bool :=
  truthful && lawful && wholesome && consistentWithCoreValues

theorem contentStandardsMet (truthful lawful wholesome consistentWithCoreValues : Bool) :
    contentStandardsMetCheck truthful lawful wholesome consistentWithCoreValues = true ↔ truthful = true ∧ lawful = true ∧ wholesome = true ∧ consistentWithCoreValues = true := by
  simp [contentStandardsMetCheck, Bool.and_eq_true, and_assoc]

example : contentStandardsMetCheck true true true true = true := by decide
example : contentStandardsMetCheck true true true false = false := by decide
```

</details>

> 第十八条　违反本条例规定，应当受到城市管理主管部门罚款处罚的，违法行为人可以向城市管理主管部门申请参加清理违法小广告等社会服务，经城市管理主管部门同意并完成相应社会服务的，可以减免罚款。

[第 18 条 · 社会服务与罚款减免 · 查看 Lean 形式化](防城港市小广告发布管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务与罚款减免。对于应受城市管理主管部门罚款处罚的行为人，申请社会服务、经同意并完成后，可以减免罚款。 -/
def fineReliefEligibleCheck (cityFineApplicable requestedService approvedService completedService : Bool) : Bool :=
  cityFineApplicable && requestedService && approvedService && completedService

theorem fineReliefEligible (cityFineApplicable requestedService approvedService completedService : Bool) :
    fineReliefEligibleCheck cityFineApplicable requestedService approvedService completedService = true ↔ cityFineApplicable = true ∧ requestedService = true ∧ approvedService = true ∧ completedService = true := by
  simp [fineReliefEligibleCheck, Bool.and_eq_true, and_assoc]

example : fineReliefEligibleCheck true true true true = true := by decide
example : fineReliefEligibleCheck true true true false = false := by decide
```

</details>

### [防城港市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803)

索引公布日 2023-10-13，施行日 2023-11-15。

> 第二条　本市城市规划区以及县（市）人民政府划定和公布的其他实行城市化管理区域内机动车停车设施的规划、建设以及停车管理和服务等活动，适用本条例。
> 公共交通、道路客运、道路货运、危险物品运输等车辆的停车设施建设和管理，按照国家、自治区有关规定执行。

[第 2 条 · 地域及活动适用范围 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动适用范围。城市规划区和已划定公布的其他城市化管理区域都在地域范围内，特别车辆建设和管理走专项规则 -/
def localParkingApplies (urbanPlan otherUrban designated published coveredActivity specialVehicleConstructionOrManagement : Bool) : Bool :=
  (urbanPlan || (otherUrban && designated && published)) && coveredActivity &&
    !specialVehicleConstructionOrManagement

theorem unpublishedZoneInsufficient (otherUrban designated activity special : Bool) :
    localParkingApplies false otherUrban designated false activity special = false := by
  cases otherUrban <;> cases designated <;> rfl

example : localParkingApplies false true true true true false = true := by decide
example : localParkingApplies true false false false true true = false := by decide
```

</details>

> 第六条　城市管理主管部门统筹、协调和指导机动车停车管理工作，负责机动车停车设施专项规划的编制，以及除专用停车场、城市道路以外的机动车停车监督管理工作。
> 公安机关交通管理部门负责城市道路停车监督管理工作，以及道路停车泊位的施划、调整和撤除。
> 自然资源主管部门负责审核、指导机动车停车设施专项规划的编制，确定建筑物停车设施配建标准，并对规划的实施进行监督管理。
> 住房城乡建设主管部门负责机动车停车设施建设的质量安全和专用停车场的监督管理工作。
> 发展改革、财政、交通运输、应急、市场监管、大数据发展和行政审批、消防救援、人民防空等主管部门按照各自职责，负责机动车停车管理相关工作。
> 乡镇人民政府、街道办事处应当协助做好本辖区机动车停车管理工作。

[第 6 条 · 监督管理的部门分工 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理的部门分工。城市道路停车、专用停车场及其余机动车停车分别归公安交管、住建、城市管理主管部门监督 -/
inductive ParkingSite where
  | urbanRoad | dedicatedLot | other
  deriving DecidableEq

inductive ParkingSupervisor where
  | trafficPolice | housingConstruction | urbanManagement
  deriving DecidableEq

def parkingSupervisor : ParkingSite → ParkingSupervisor
  | .urbanRoad => .trafficPolice
  | .dedicatedLot => .housingConstruction
  | .other => .urbanManagement

theorem ordinaryParkingUrbanManagement (site : ParkingSite)
    (notRoad : site ≠ .urbanRoad) (notDedicated : site ≠ .dedicatedLot) :
    parkingSupervisor site = .urbanManagement := by
  cases site with
  | urbanRoad => exact False.elim (notRoad rfl)
  | dedicatedLot => exact False.elim (notDedicated rfl)
  | other => rfl

example : parkingSupervisor .dedicatedLot = .housingConstruction := by decide
example : parkingSupervisor .urbanRoad ≠ .urbanManagement := by decide
```

</details>

> 第十条　鼓励单位和个人投资建设停车楼、机械式立体停车场，市、县（市、区）人民政府可以在资金和政策上给予适当支持。

[第 10 条 · 立体停车设施投资及政府支持 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立体停车设施投资及政府支持。鼓励单位和个人投资建设停车楼和机械式立体停车场，市县区政府可给予资金或政策支持 -/
inductive ParkingInvestment where
  | parkingBuilding | mechanicalMultilevel | other

def encouragedParkingInvestment : ParkingInvestment → Bool
  | .parkingBuilding | .mechanicalMultilevel => true
  | .other => false

def maySupportParkingInvestment (isCityOrCountyLevelGovernment : Bool)
    (project : ParkingInvestment) : Bool :=
  isCityOrCountyLevelGovernment && encouragedParkingInvestment project

theorem encouragementDoesNotBroadenAuthority (project : ParkingInvestment) :
    maySupportParkingInvestment false project = false := rfl

example : maySupportParkingInvestment true .mechanicalMultilevel = true := by decide
example : maySupportParkingInvestment true .other = false := by decide
```

</details>

> 第十二条　下列建筑、场所未配建停车设施或者配建停车设施未达到现行标准的，在具备规划空间、满足建设条件的前提下，应当补建：
> （一）火车站、客运站、港口码头等交通枢纽；
> （二）医院、公园、旅游景区、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆等场所；
> （三）集贸市场、商业街区、大中型商场和商务办公场所；
> （四）应当配建停车设施的其他公共场所。

[第 12 条 · 有关建筑和场所的配建不足补建 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关建筑和场所的配建不足补建。属于列举场所，配建缺失或低于现行标准，且具备规划空间和建设条件时应补建 -/
def mustRetrofitParking (listed missing belowStandard planningSpace constructionConditions : Bool) : Bool :=
  listed && (missing || belowStandard) && planningSpace && constructionConditions

theorem retrofitNeedsPlanningSpace (listed missing belowStandard constructionConditions : Bool) :
    mustRetrofitParking listed missing belowStandard false constructionConditions = false := by
  simp [mustRetrofitParking]

example : mustRetrofitParking true false true true true = true := by decide
example : mustRetrofitParking true true false true false = false := by decide
```

</details>

> 第十八条　新建交通客运换乘场站、学校、医院以及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用。
> 前款规定的场所在改建、扩建时，具备条件的应当在项目用地内设置落客区。
> 公安机关交通管理部门可以在交通客运换乘场站、商业聚集区、学校、幼儿园、医院等人员聚集区域的周边道路，设置临停快走区域，用于机动车临时停靠上下乘客。

[第 18 条 · 客流集中的公共场所落客区 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客流集中的公共场所落客区。新建列举场所须在项目用地内设落客区并同步交付，改扩建时具备条件才须设置 -/
inductive DropoffProject where
  | newBuild | reconstructionOrExpansion

def mustProvideDropoff (listed : Bool) (project : DropoffProject) (conditions : Bool) : Bool :=
  listed && (match project with
  | .newBuild => true
  | .reconstructionOrExpansion => conditions)

def mustDeliverDropoffWithMainProject (listed : Bool) (project : DropoffProject) : Bool :=
  match project with
  | .newBuild => listed
  | .reconstructionOrExpansion => false

theorem newSiteDropoffIndependentOfRetrofitConditions (conditions : Bool) :
    mustProvideDropoff true .newBuild conditions = true ∧
    mustDeliverDropoffWithMainProject true .newBuild = true := ⟨rfl, rfl⟩

example : mustProvideDropoff true .reconstructionOrExpansion true = true := by decide
example : mustProvideDropoff true .reconstructionOrExpansion false = false := by decide
```

</details>

> 第十九条　鼓励国有土地使用权人和集体土地所有权人依法利用已有建设用地设置临时停车设施。
> 城市管理主管部门会同自然资源、住房城乡建设、公安机关交通管理等部门，在停车资源紧张的区域，应当利用城市边角空地、桥梁下空地、道路规划红线与建筑物之间的非业主所有的开放式场地等公共地块设置临时公共停车场或者停车泊位。涉及政府储备待建土地的，由城市管理主管部门提出申请，报市、县（市、区）人民政府批准实施。

[第 19 条 · 公共地块的临时公共停车设施 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共地块的临时公共停车设施。停车资源紧张区域应利用合格公共地块，涉及政府储备待建土地须先申请并获政府批准 -/
def mustUsePublicLandForTemporaryParking (parkingScarce eligiblePublicLand : Bool) : Bool :=
  parkingScarce && eligiblePublicLand

def temporaryPublicParkingReady (parkingScarce eligiblePublicLand reserveLand
    application governmentApproval : Bool) : Bool :=
  mustUsePublicLandForTemporaryParking parkingScarce eligiblePublicLand &&
    (!reserveLand || (application && governmentApproval))

theorem reserveLandRequiresApproval (scarce eligible application : Bool) :
    temporaryPublicParkingReady scarce eligible true application false = false := by
  simp [temporaryPublicParkingReady]

example : temporaryPublicParkingReady true true true true true = true := by decide
example : temporaryPublicParkingReady true true true true false = false := by decide
```

</details>

> 第二十二条　市、县（市）人民政府应当建设城市智慧停车信息平台。城市管理主管部门负责城市智慧停车信息平台的运行，并会同公安机关交通管理部门制定停车泊位编码规则，向社会提供停车设施分布位置、准停车型、泊位数量和收费标准等停车引导服务。
> 公共停车场和道路停车泊位的经营者、管理者应当将停车设施使用情况及时上传到城市智慧停车信息平台。

[第 22 条 · 停车设施使用信息上传 · 查看 Lean 形式化](防城港市机动车停车管理条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施使用信息上传。公共停车场或道路停车泊位的经营者或管理者，应及时上传设施使用情况 -/
def mustUploadParkingUse (publicLot roadSpace operator manager : Bool) : Bool :=
  (publicLot || roadSpace) && (operator || manager)

theorem roadSpaceManagerMustUpload (publicLot operator : Bool) :
    mustUploadParkingUse publicLot true operator true = true := by
  simp [mustUploadParkingUse]

example : mustUploadParkingUse true false true false = true := by decide
example : mustUploadParkingUse false false true true = false := by decide
```

</details>

### [防城港市海岸带保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107)

索引公布日 2019-12-05，施行日 2020-03-01。

> 第十二条　海岸带范围内未列入严格保护区域和限制开发区域的其他区域划定为优化利用区域。

[第 12 条 · 海岸带的优化利用区域划定 · 查看 Lean 形式化](防城港市海岸带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带的优化利用区域划定。位于海岸带且未列入严格保护区域或限制开发区域的，划为优化利用区域。 -/
def shouldDesignateOptimizedUse (inCoastalZone strictlyProtected developmentRestricted : Bool) : Bool :=
  inCoastalZone && !strictlyProtected && !developmentRestricted

theorem excludedAreaIsNotOptimized (coastal strictlyProtected restricted : Bool)
    (excluded : strictlyProtected = true ∨ restricted = true) :
    shouldDesignateOptimizedUse coastal strictlyProtected restricted = false := by
  rcases excluded with h | h <;>
    cases coastal <;> simp [shouldDesignateOptimizedUse, h]

example : shouldDesignateOptimizedUse true false false = true := by decide
example : shouldDesignateOptimizedUse true false true = false := by decide
example : shouldDesignateOptimizedUse false false false = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得损毁海岸带范围内的沿海防护林，不得非法改变林地用途。

[第 23 条 · 海岸带沿海防护林及林地用途 · 查看 Lean 形式化](防城港市海岸带保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带沿海防护林及林地用途。单位和个人在海岸带范围内损毁沿海防护林或非法改变林地用途，触犯本条禁止规定。 -/
def breachesCoastalForestProhibitions
    (inCoastalZone damagesCoastalShelterForest illegallyChangesForestLandUse : Bool) : Bool :=
  inCoastalZone && (damagesCoastalShelterForest || illegallyChangesForestLandUse)

theorem eitherProhibitedActSuffices (damage illegalChange : Bool)
    (act : damage = true ∨ illegalChange = true) :
    breachesCoastalForestProhibitions true damage illegalChange = true := by
  rcases act with h | h <;> simp [breachesCoastalForestProhibitions, h]

example : breachesCoastalForestProhibitions true true false = true := by decide
example : breachesCoastalForestProhibitions true false true = true := by decide
example : breachesCoastalForestProhibitions true false false = false := by decide
example : breachesCoastalForestProhibitions false true false = false := by decide
```

</details>

### [防城港市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7)

按索引 2026-06-11 公布版本，2026-08-01 施行。

> 第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。
> 向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](防城港市立法条例.lean#L13)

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

> 第六十条　在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。

[第 60 条 · 市级地方性法规文本的标准文本认定 · 查看 Lean 形式化](防城港市立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级地方性法规文本的标准文本认定。在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。 -/
inductive TextKind where
  | localRegulation
  | other
  deriving DecidableEq

inductive PublicationVenue where
  | cityStandingCommitteeGazette
  | other
  deriving DecidableEq

def isStandardUnderArticle60 (kind : TextKind) (venue : PublicationVenue) : Prop :=
  kind = .localRegulation ∧ venue = .cityStandingCommitteeGazette

theorem localRegulationPublishedInStandingCommitteeGazetteIsStandard (kind : TextKind) (venue : PublicationVenue)
    (localRegulation : kind = .localRegulation)
    (gazettePublication : venue = .cityStandingCommitteeGazette) :
    isStandardUnderArticle60 kind venue :=
  ⟨localRegulation, gazettePublication⟩

example : isStandardUnderArticle60 .localRegulation .cityStandingCommitteeGazette := by
  unfold isStandardUnderArticle60
  decide

example : ¬ isStandardUnderArticle60 .localRegulation .other := by
  unfold isStandardUnderArticle60
  decide

example : ¬ isStandardUnderArticle60 .other .cityStandingCommitteeGazette := by
  unfold isStandardUnderArticle60
  decide
```

</details>

### [防城港市防城江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4)

索引公布日 2021-10-11，施行日 2021-12-01。

> 第十条　生态环境、水行政、农业农村等主管部门在职责范围内履行监督管理职责，逐步建立防城江流域视频监控体系，加强对防城江流域水环境情况监测，定期在政府网站公布有关信息。

[第 10 条 · 防城江流域水环境监测信息公开 · 查看 Lean 形式化](防城港市防城江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防城江流域水环境监测信息公开。有关主管部门在职责范围内加强监测，并定期在政府网站公布有关信息。 -/
def waterMonitoringDisclosureCheck (withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure : Bool) : Bool :=
  withinAssignedDuties && monitoringStrengthened && periodicGovernmentWebsiteDisclosure

theorem waterMonitoringDisclosure (withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure : Bool) :
    waterMonitoringDisclosureCheck withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure = true ↔ withinAssignedDuties = true ∧ monitoringStrengthened = true ∧ periodicGovernmentWebsiteDisclosure = true := by
  simp [waterMonitoringDisclosureCheck, Bool.and_eq_true, and_assoc]

example : waterMonitoringDisclosureCheck true true true = true := by decide
example : waterMonitoringDisclosureCheck true true false = false := by decide
```

</details>

> 第十六条　沿江集镇、木头滩拦河坝下游至入海口部分区域划定为合理利用区。

[第 16 条 · 防城江合理利用区划定 · 查看 Lean 形式化](防城港市防城江流域水环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防城江合理利用区划定。沿江集镇和木头滩拦河坝下游至入海口的部分区域划入合理利用区。 -/
inductive RiverArea where
  | riversideTown
  | downstream (withinDesignatedPart : Bool)
  | other

def article16ReasonableUseArea (area : RiverArea) : Bool :=
  match area with
  | .riversideTown => true
  | .downstream withinDesignatedPart => withinDesignatedPart
  | .other => false

theorem designatedDownstreamAreaIncluded (selected : Bool) :
    (article16ReasonableUseArea .riversideTown &&
      article16ReasonableUseArea (.downstream selected)) = true ↔ selected = true := by
  cases selected <;> decide

example : article16ReasonableUseArea .riversideTown = true := by decide
example : article16ReasonableUseArea (.downstream false) = false := by decide
```

</details>

### [防城港市海域污染防治规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf)

索引公布日 2025-10-13。

> 第十七条　本规定自2025年12月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [防城港市京族文化保护条例](原文/防城港市京族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](防城港市京族文化保护条例.lean#L11) · [第 4 条 · 规定要求核对](条文补录1401.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L13) · [第 6 条 · 分项义务](条文补录301.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [10](防城港市京族文化保护条例.lean#L26) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 编制文件](条文补录1601.lean#L12) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [14](防城港市京族文化保护条例.lean#L41) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 20 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 21 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 法律法规转致](条文补录1001.lean#L13) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [防城港市公共汽车客运管理条例](原文/防城港市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 鼓励事项](条文补录1501.lean#L54) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 推进职责核对](条文补录2801.lean#L13) · [9](防城港市公共汽车客运管理条例.lean#L11) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 16 条 · 数量上限](条文补录101.lean#L24) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 20 条 · 全部条件](条文补录001.lean#L56) · [第 21 条 · 期限余量](数值规则.lean#L37) · [第 22 条 · 数量上限](条文补录101.lean#L37) · [第 23 条 · 列举情形之一](条文补录301.lean#L55) · [第 24 条 · 日数余量](条文补录001.lean#L77) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 26 条 · 分项义务](条文补录301.lean#L75) · [第 27 条 · 分项义务](条文补录301.lean#L100) · [第 28 条 · 阶段义务](条文补录501.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L121) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 31 条 · 规定要求核对](条文补录1401.lean#L26) · [第 32 条 · 办理程度核对](条文补录2501.lean#L13) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 34 条 · 义务](行为规范001.lean#L27) · [第 35 条 · 义务](行为规范001.lean#L31) · [第 36 条 · 主体许可行为](条文补录901.lean#L25) · [第 37 条 · 工作日数余量](条文补录001.lean#L92) · [38](防城港市公共汽车客运管理条例.lean#L26) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L106) · [第 41 条 · 任一情形](条文补录001.lean#L119) · [第 42 条 · 罚款区间](条文补录001.lean#L137) · [第 43 条 · 罚款区间](条文补录001.lean#L151) · [第 44 条 · 任一情形](条文补录001.lean#L164) · [第 45 条 · 罚款上限](条文补录101.lean#L49) · [第 46 条 · 罚款区间](条文补录001.lean#L180) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 49 条 · 何时开始施行](条文补录14201.lean#L45) |
| [防城港市养犬管理规定](原文/防城港市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [5](防城港市养犬管理规定.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 社会公开](条文补录1201.lean#L13) · [8](防城港市养犬管理规定.lean#L30) · [第 9 条 · 日数余量](条文补录001.lean#L193) · [10](防城港市养犬管理规定.lean#L56) · [第 11 条 · 期限余量](数值规则.lean#L52) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 13 条 · 日数余量](条文补录001.lean#L208) · [第 14 条 · 分项义务](条文补录301.lean#L144) · [第 15 条 · 分项义务](条文补录301.lean#L163) · [第 16 条 · 分句条件义务](条文补录601.lean#L53) · [第 17 条 · 禁止行为](条文补录001.lean#L223) · [第 18 条 · 分项义务](条文补录301.lean#L182) · [第 19 条 · 数量上限](条文补录101.lean#L65) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 23 条 · 法律法规转致](条文补录1001.lean#L65) · [第 24 条 · 罚款区间](条文补录001.lean#L243) · [第 25 条 · 罚款区间](条文补录001.lean#L262) · [第 26 条 · 罚款区间](条文补录001.lean#L279) · [第 27 条 · 何时开始施行](条文补录001.lean#L293) |
| [防城港市农贸市场管理条例](原文/防城港市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L201) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 9 条 · 分句条件禁止](条文补录601.lean#L66) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 条件禁止](条文补录401.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 全部条件](条文补录001.lean#L306) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 提前量](条文补录101.lean#L82) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L323) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L10) · [25](防城港市农贸市场管理条例.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L105) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 罚款区间](条文补录001.lean#L343) · [第 29 条 · 罚款区间](数值规则.lean#L66) · [第 30 条 · 罚款区间](条文补录001.lean#L356) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 33 条 · 何时开始施行](条文补录001.lean#L374) |
| [防城港市城市市容和环境卫生管理条例](原文/防城港市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L217) · [3](防城港市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L45) · [第 7 条 · 义务](行为规范001.lean#L49) · [第 8 条 · 义务](行为规范001.lean#L53) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 10 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 决定审批主体](条文补录2201.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 标准规范核对](条文补录1401.lean#L52) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 17 条 · 标准规范核对](条文补录1401.lean#L65) · [第 18 条 · 标准规范核对](条文补录1401.lean#L78) · [第 19 条 · 义务](行为规范001.lean#L57) · [第 20 条 · 条件义务](条文补录401.lean#L67) · [第 21 条 · 禁止](行为规范001.lean#L61) · [第 22 条 · 普遍禁止](条文补录701.lean#L66) · [第 23 条 · 普遍禁止](条文补录701.lean#L79) · [第 24 条 · 须事先取得批准](条文补录1301.lean#L52) · [第 25 条 · 禁止行为](条文补录001.lean#L387) · [第 26 条 · 两项禁止](条文补录601.lean#L144) · [第 27 条 · 分项义务](条文补录301.lean#L233) · [第 28 条 · 禁止行为](条文补录001.lean#L404) · [第 29 条 · 普遍义务](条文补录701.lean#L92) · [第 30 条 · 义务](行为规范001.lean#L65) · [第 31 条 · 禁止行为](条文补录001.lean#L421) · [32](防城港市城市市容和环境卫生管理条例.lean#L26) · [第 33 条 · 并列行为核对](条文补录2301.lean#L40) · [第 34 条 · 数量下限](条文补录101.lean#L93) · [第 35 条 · 阶段义务](条文补录501.lean#L41) · [第 36 条 · 条件义务](条文补录401.lean#L80) · [第 37 条 · 条件义务](条文补录401.lean#L93) · [第 38 条 · 普遍禁止](条文补录701.lean#L105) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 40 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 41 条 · 法律法规转致](条文补录1001.lean#L104) · [第 42 条 · 罚款区间](条文补录001.lean#L441) · [第 43 条 · 罚款区间](条文补录001.lean#L454) · [第 44 条 · 罚款区间](条文补录001.lean#L468) · [第 45 条 · 罚款区间](条文补录001.lean#L482) · [第 46 条 · 罚款区间](条文补录001.lean#L495) · [第 47 条 · 罚款区间](条文补录001.lean#L508) · [第 48 条 · 罚款区间](条文补录001.lean#L521) · [第 49 条 · 罚款区间](数值规则.lean#L79) · [第 50 条 · 罚款区间](条文补录001.lean#L535) · [第 51 条 · 罚款区间](条文补录001.lean#L549) · [第 52 条 · 罚款区间](条文补录001.lean#L563) · [第 53 条 · 罚款区间](条文补录001.lean#L577) · [第 54 条 · 罚款区间](条文补录001.lean#L590) · [第 55 条 · 罚款区间](条文补录001.lean#L604) · [第 56 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 57 条 · 罚款区间](条文补录001.lean#L617) · [第 58 条 · 罚款区间](条文补录001.lean#L631) · [第 59 条 · 罚款区间](条文补录001.lean#L644) · [第 60 条 · 罚款区间](条文补录001.lean#L658) · [第 61 条 · 罚款区间](条文补录001.lean#L672) · [第 62 条 · 罚款区间](条文补录001.lean#L685) · [第 63 条 · 罚款区间](条文补录001.lean#L698) · [第 64 条 · 罚款区间](条文补录001.lean#L711) · [第 65 条 · 罚款区间](条文补录001.lean#L724) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 67 条 · 何时开始施行](条文补录001.lean#L737) |
| [防城港市城市建筑垃圾管理条例](原文/防城港市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L251) · [3](防城港市城市建筑垃圾管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 10 条 · 规定要求核对](条文补录1401.lean#L91) · [第 11 条 · 分项义务](条文补录301.lean#L267) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L72) · [第 15 条 · 分项义务](条文补录301.lean#L288) · [第 16 条 · 日数余量](条文补录001.lean#L750) · [第 17 条 · 禁止](行为规范001.lean#L76) · [第 18 条 · 分项义务](条文补录301.lean#L309) · [第 19 条 · 分项义务](条文补录301.lean#L331) · [20](防城港市城市建筑垃圾管理条例.lean#L31) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [23](防城港市城市建筑垃圾管理条例.lean#L47) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L352) · [第 26 条 · 提前量](条文补录101.lean#L105) · [第 27 条 · 前件与履行记录](条文补录10701.lean#L48) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 法律法规转致](条文补录1001.lean#L117) · [第 33 条 · 罚款区间](数值规则.lean#L92) · [第 34 条 · 罚款区间](条文补录001.lean#L765) · [第 35 条 · 罚款区间](条文补录001.lean#L778) · [第 36 条 · 罚款区间](条文补录001.lean#L791) · [第 37 条 · 罚款区间](条文补录001.lean#L804) · [第 38 条 · 罚款区间](条文补录001.lean#L820) · [第 39 条 · 罚款区间](条文补录001.lean#L833) · [第 40 条 · 任一情形](条文补录001.lean#L846) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 42 条 · 何时开始施行](条文补录001.lean#L863) |
| [防城港市小广告发布管理条例](原文/防城港市小广告发布管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [3](防城港市小广告发布管理条例.lean#L11) · [4](防城港市小广告发布管理条例.lean#L26) · [第 5 条 · 并列两项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 义务](行为规范001.lean#L87) · [第 9 条 · 并列义务](条文补录401.lean#L132) · [第 10 条 · 义务](行为规范001.lean#L91) · [第 11 条 · 直接负责事项](条文补录801.lean#L101) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 13 条 · 办理管理主体](条文补录2201.lean#L25) · [第 14 条 · 罚款区间](数值规则.lean#L105) · [15](防城港市小广告发布管理条例.lean#L41) · [第 16 条 · 须事先办理手续](条文补录1301.lean#L65) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [18](防城港市小广告发布管理条例.lean#L58) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 20 条 · 何时开始施行](条文补录001.lean#L876) |
| [防城港市机动车停车管理条例](原文/防城港市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](防城港市机动车停车管理条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [6](防城港市机动车停车管理条例.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L98) · [第 8 条 · 条件义务](条文补录401.lean#L145) · [第 9 条 · 并列两项任务](条文补录1101.lean#L104) · [10](防城港市机动车停车管理条例.lean#L62) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L12) · [12](防城港市机动车停车管理条例.lean#L84) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 数量下限](条文补录101.lean#L117) · [第 16 条 · 并列原则核对](条文补录1401.lean#L104) · [第 17 条 · 条件许可行为](条文补录901.lean#L51) · [18](防城港市机动车停车管理条例.lean#L103) · [19](防城港市机动车停车管理条例.lean#L130) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [22](防城港市机动车停车管理条例.lean#L151) · [第 23 条 · 条件义务](条文补录401.lean#L197) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 26 条 · 列举情形之一](条文补录301.lean#L387) · [第 27 条 · 分项义务](条文补录301.lean#L409) · [第 28 条 · 数量上限](条文补录101.lean#L129) · [第 29 条 · 禁止行为](条文补录001.lean#L889) · [第 30 条 · 指导职责核对](条文补录2801.lean#L26) · [第 31 条 · 政策表述与资格](条文补录1901.lean#L83) · [第 32 条 · 条件禁止](条文补录401.lean#L210) · [第 33 条 · 法律法规转致](条文补录1001.lean#L130) · [第 34 条 · 罚款区间](数值规则.lean#L119) · [第 35 条 · 罚款区间](条文补录001.lean#L909) · [第 36 条 · 罚款区间](条文补录001.lean#L924) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 何时开始施行](条文补录001.lean#L941) |
| [防城港市海岸带保护条例](原文/防城港市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L456) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 并列三项任务](条文补录1101.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 规划方案核对](条文补录1401.lean#L143) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L63) · [12](防城港市海岸带保护条例.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 义务](行为规范001.lean#L124) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 18 条 · 直接禁止行为](条文补录14801.lean#L13) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 21 条 · 禁止行为](条文补录001.lean#L980) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [23](防城港市海岸带保护条例.lean#L29) · [第 24 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 25 条 · 督促职责核对](条文补录2801.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L128) · [第 27 条 · 及时办理](条文补录1201.lean#L39) · [第 28 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 30 条 · 责任转致核对](条文补录3301.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L64) · [第 32 条 · 罚款区间](条文补录001.lean#L999) · [第 33 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L1012) · [第 35 条 · 罚款区间](条文补录001.lean#L1025) · [第 36 条 · 期限余量](数值规则.lean#L132) · [第 37 条 · 罚款上限](条文补录101.lean#L147) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L1042) |
| [防城港市立法条例](原文/防城港市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L135) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 义务](行为规范001.lean#L139) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 14 条 · 条件义务](条文补录401.lean#L236) · [第 15 条 · 办理管理主体](条文补录2201.lean#L38) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 18 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 组织职责核对](条文补录2801.lean#L65) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L78) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 31 条 · 过半数](条文补录101.lean#L158) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 日数余量](条文补录001.lean#L1055) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 37 条 · 过半数](条文补录101.lean#L171) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 39 条 · 可选决策程序](条文补录3101.lean#L54) · [第 40 条 · 可选办理方式](条文补录3101.lean#L68) · [第 41 条 · 决定审批主体](条文补录2201.lean#L51) · [第 42 条 · 派员职责核对](条文补录2801.lean#L91) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 44 条 · 条件义务](条文补录401.lean#L275) · [第 45 条 · 阶段义务](条文补录501.lean#L54) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [47](防城港市立法条例.lean#L13) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 49 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 50 条 · 可选决策程序](条文补录3101.lean#L82) · [第 51 条 · 日数余量](条文补录001.lean#L1069) · [第 52 条 · 条件义务](条文补录401.lean#L288) · [第 53 条 · 办理管理主体](条文补录2201.lean#L64) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 56 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 58 条 · 过半数](条文补录101.lean#L185) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [60](防城港市立法条例.lean#L45) · [第 61 条 · 及时办理](条文补录1201.lean#L52) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 64 条 · 直接负责事项](条文补录801.lean#L131) · [第 65 条 · 条件义务](条文补录401.lean#L301) · [第 66 条 · 主体许可行为](条文补录901.lean#L77) · [第 67 条 · 义务](行为规范001.lean#L151) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 70 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 71 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 72 条 · 何时开始施行](条文补录14201.lean#L59) |
| [防城港市防城江流域水环境保护条例](原文/防城港市防城江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 决定审批主体](条文补录2201.lean#L77) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 分项义务](条文补录301.lean#L474) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 9 条 · 义务](行为规范001.lean#L158) · [10](防城港市防城江流域水环境保护条例.lean#L11) · [第 11 条 · 并列义务](条文补录401.lean#L314) · [第 12 条 · 义务](行为规范001.lean#L162) · [第 13 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 14 条 · 数量下限](条文补录101.lean#L198) · [第 15 条 · 数量下限](条文补录101.lean#L211) · [16](防城港市防城江流域水环境保护条例.lean#L26) · [第 17 条 · 组织活动](条文补录1701.lean#L64) · [第 18 条 · 加强工作](条文补录1701.lean#L77) · [第 19 条 · 并列两项任务](条文补录1101.lean#L130) · [第 20 条 · 禁止行为](条文补录001.lean#L1083) · [第 21 条 · 禁止行为](条文补录001.lean#L1103) · [第 22 条 · 分项禁止](条文补录301.lean#L496) · [第 23 条 · 制定编制主体](条文补录2201.lean#L90) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 25 条 · 组织活动](条文补录1701.lean#L90) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L166) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 32 条 · 义务](行为规范001.lean#L170) · [第 33 条 · 条件义务](条文补录401.lean#L327) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 35 条 · 责任转致核对](条文补录3301.lean#L54) · [第 36 条 · 罚款区间](条文补录001.lean#L1128) · [第 37 条 · 罚款区间](条文补录001.lean#L1141) · [第 38 条 · 罚款区间](条文补录001.lean#L1154) · [第 39 条 · 任一情形](条文补录001.lean#L1167) · [第 40 条 · 罚款区间](条文补录001.lean#L1182) · [第 41 条 · 罚款区间](条文补录001.lean#L1195) · [第 42 条 · 罚款区间](数值规则.lean#L145) · [第 43 条 · 罚款区间](条文补录001.lean#L1209) · [第 44 条 · 任一情形](条文补录001.lean#L1224) · [第 45 条 · 何时开始施行](条文补录14402.lean#L14) |
| [防城港市人民代表大会常务委员会关于查处非法开采海砂的规定](原文/防城港市人民代表大会常务委员会关于查处非法开采海砂的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967) | 15 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 普遍禁止](条文补录701.lean#L14) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 5 条 · 普遍禁止](条文补录701.lean#L40) · [第 6 条 · 登记备案要求](条文补录2401.lean#L11) · [第 7 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L44) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 9 条 · 罚款区间](条文补录001.lean#L14) · [第 10 条 · 罚款区间](条文补录001.lean#L28) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 罚款区间](数值规则.lean#L24) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 14 条 · 法律法规转致](条文补录1001.lean#L39) · [第 15 条 · 何时开始施行](条文补录14201.lean#L28) |
| [防城港市优化营商环境规定](原文/防城港市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 3 条 · 并列两项任务](条文补录1101.lean#L26) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 11 条 · 并列两项任务](条文补录1101.lean#L65) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 何时开始施行](条文补录001.lean#L43) |
| [防城港市海域污染防治规定](原文/防城港市海域污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 5 条 · 条件义务](条文补录401.lean#L223) · [第 6 条 · 分项义务](条文补录301.lean#L433) · [第 7 条 · 标准规范核对](条文补录1401.lean#L117) · [第 8 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L105) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 义务](行为规范001.lean#L113) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 法律法规转致](条文补录1001.lean#L156) · [第 15 条 · 罚款区间](条文补录001.lean#L954) · [第 16 条 · 罚款区间](条文补录001.lean#L967) · [17](施行日期.lean#L1) |
