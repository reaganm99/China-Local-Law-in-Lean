# 肇庆市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 638 / 638 个可计条号，其中 623 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [肇庆市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e)

索引公布日 2025-03-31，施行日 2025-03-31。

> 第七条　本市应该加强与粤港澳大湾区城市优化营商环境的交流合作，推进在制度建设、工作机制和改革举措等方面对接，推动市场规则衔接和政务服务协作，实现政务服务标准统一、资质互认、区域通办。

[第 7 条 · 区域政务服务协作 · 查看 Lean 形式化](肇庆市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域政务服务协作。区域协作目标涵盖标准统一、资质互认和区域通办。 -/
def regionalServiceGoals (standardized recognized regionWide : Bool) : Bool :=
  standardized && recognized && regionWide

theorem noRecognitionMeansGoalsIncomplete (standardized regionWide : Bool) :
    regionalServiceGoals standardized false regionWide = false := by
  cases standardized <;> rfl

example : regionalServiceGoals true true true = true := rfl
example : regionalServiceGoals true false true = false := rfl
```

</details>

> 第十三条　市场主体可以通过广东省企业注销网上服务专区平台申请注销，由市场监督管理、税务、人力资源和社会保障等部门分类处置、并联办理相关事项。
> 市场主体（上市股份有限公司除外）未发生债权债务或者已将债权债务清偿完结，未发生或者已结清清偿费用、职工工资、社会保险费用、法定补偿金、应缴纳税款（滞纳金、罚款），并由全体投资人书面承诺对上述情况的真实性承担法律责任的，可以按照简易程序办理注销登记。
> 市场主体注销依法须经批准的，或者市场主体被吊销营业执照、责令关闭、撤销，或者被列入经营异常名录的，不适用简易注销程序。

[第 13 条 · 简易注销登记 · 查看 Lean 形式化](肇庆市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 简易注销登记。简易注销要求主体符合类型限制，结清相关债权债务和各项费用，全体投资人书面承诺，且不存在列明排除情形。 -/
def simplifiedDeregistration
    (listed debtsSettled expensesSettled wageSettled insuranceSettled compensationSettled
      taxesSettled allInvestorsPledged approvalRequired licenseRevoked orderedClosed
      rescinded abnormalListing : Bool) : Bool :=
  !approvalRequired && !listed && debtsSettled && expensesSettled && wageSettled &&
    insuranceSettled && compensationSettled && taxesSettled && allInvestorsPledged &&
    !licenseRevoked && !orderedClosed && !rescinded && !abnormalListing

theorem approvalRequirementBarsSimplifiedDeregistration
    (listed debts expenses wages insurance compensation taxes pledge revoked closed rescinded
      abnormal : Bool) :
    simplifiedDeregistration listed debts expenses wages insurance compensation taxes pledge
      true revoked closed rescinded abnormal = false := rfl

example :
    simplifiedDeregistration false true true true true true true true false false false false
      false = true := rfl
example :
    simplifiedDeregistration false true true true true true true true false false false false
      true = false := rfl
```

</details>

> 第十四条　本市依托粤商通设立“全肇办”涉企移动网上政务服务专区，实行产业项目审批代办服务、涉企法律法规政策查询、产业用地查询、金融服务、中介服务、信用查询、电子证照和投诉建议等一站式服务。

[第 14 条 · 全肇办一站式服务 · 查看 Lean 形式化](肇庆市优化营商环境条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全肇办一站式服务。依托粤商通设立全肇办，覆盖条例列举的一站式服务项目。 -/
def listedMobileServicesCovered
    (agency policySearch landSearch finance intermediaries credit certificates feedback : Bool) :
    Bool :=
  certificates && agency && policySearch && landSearch && finance && intermediaries && credit &&
    feedback

theorem missingElectronicCertificatesMeansCoverageIncomplete
    (agency policySearch landSearch finance intermediaries credit feedback : Bool) :
    listedMobileServicesCovered agency policySearch landSearch finance intermediaries credit
      false feedback = false := rfl

example : listedMobileServicesCovered true true true true true true true true = true := rfl
example : listedMobileServicesCovered true true true true true true false true = false := rfl
```

</details>

> 第十九条　本市鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索工程建设项目审批制度改革，落实“放管服”改革要求，实现便利、高效审批。
> 相关行政主管部门应加强对工程建设项目的事前服务、事中监督、事后执法。

[第 19 条 · 工程建设项目监管 · 查看 Lean 形式化](肇庆市优化营商环境条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程建设项目监管。相关行政主管部门应加强工程建设项目的事前服务、事中监督和事后执法。 -/
def projectOversightCovered (priorService ongoingSupervision laterEnforcement : Bool) : Bool :=
  ongoingSupervision && priorService && laterEnforcement

theorem noOngoingSupervisionMeansOversightIncomplete (priorService laterEnforcement : Bool) :
    projectOversightCovered priorService false laterEnforcement = false := rfl

example : projectOversightCovered true true true = true := rfl
example : projectOversightCovered true false true = false := rfl
```

</details>

### [肇庆市养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380)

索引公布日 2024-08-12，施行日 2024-09-01。

> 第四条　市、县（市、区）人民政府民政部门是养老服务工作的主管部门，负责统筹推进、指导协调和监督管理辖区内养老服务工作。
> 市、县（市、区）人民政府发展和改革、工业和信息化、教育、公安、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、应急管理、商务、邮政管理、税务、消防救援、市场监督管理、金融监管、医疗保障等部门应当按照各自职责，共同做好养老服务工作。

[第 4 条 · 民政部门的统筹推进与监督管理职责 · 查看 Lean 形式化](肇庆市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民政部门的统筹推进与监督管理职责。民政部门负责统筹推进、指导协调和监督管理。此处只检验统筹推进和监督管理。 -/
def performsCoordinationAndSupervision (coordinatesProgress supervisesAndManages : Bool) : Bool :=
  coordinatesProgress && supervisesAndManages
theorem civilAffairsResponsibilitiesIncludeSupervision (coordinatesProgress supervisesAndManages : Bool) (h : performsCoordinationAndSupervision coordinatesProgress supervisesAndManages = true) : supervisesAndManages = true := by
  cases coordinatesProgress <;> cases supervisesAndManages <;> simp_all [performsCoordinationAndSupervision]
example : performsCoordinationAndSupervision true true = true := by decide
example : performsCoordinationAndSupervision true false = false := by decide
```

</details>

> 第十六条　居家养老服务，主要是通过上门、远程支持等方式，为老年人在其住所内提供生活照料、助餐配餐、精神慰藉、紧急救援、医疗护理等服务及其他支持性服务。

[第 16 条 · 居家养老服务的非医疗上门生活照料 · 查看 Lean 形式化](肇庆市养老服务条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家养老服务的非医疗上门生活照料。以上门提供老年人住所内的生活照料为该条列明的一种服务。 -/
def isInHomeDailyCareVisit (providesDailyCareByVisit atOlderPersonResidence : Bool) : Bool :=
  providesDailyCareByVisit && atOlderPersonResidence
theorem homeCareOccursAtResidence (providesDailyCareByVisit atOlderPersonResidence : Bool) (h : isInHomeDailyCareVisit providesDailyCareByVisit atOlderPersonResidence = true) : atOlderPersonResidence = true := by
  cases providesDailyCareByVisit <;> cases atOlderPersonResidence <;> simp_all [isInHomeDailyCareVisit]
example : isInHomeDailyCareVisit true true = true := by decide
example : isInHomeDailyCareVisit true false = false := by decide
```

</details>

> 第四十二条　本市加强与粤港澳大湾区其他城市在养老服务人才、资金、项目、标准化等方面的合作，支持港澳投资者在本市以独资、合资或者合作等方式兴办养老机构，其在本市开办的养老机构与内地民办养老机构享受同等待遇。

[第 42 条 · 港澳投资者在肇庆兴办机构的同等待遇 · 查看 Lean 形式化](肇庆市养老服务条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港澳投资者在肇庆兴办机构的同等待遇。港澳投资者在本市开办的养老机构适用与内地民办养老机构同等待遇的规则。 -/
def fallsUnderEqualTreatmentRule (establishedByHongKongOrMacaoInvestor establishedInCity : Bool) : Bool :=
  establishedByHongKongOrMacaoInvestor && establishedInCity
theorem equalTreatmentBranchRequiresLocalEstablishment (establishedByHongKongOrMacaoInvestor establishedInCity : Bool) (h : fallsUnderEqualTreatmentRule establishedByHongKongOrMacaoInvestor establishedInCity = true) : establishedInCity = true := by
  cases establishedByHongKongOrMacaoInvestor <;> cases establishedInCity <;> simp_all [fallsUnderEqualTreatmentRule]
example : fallsUnderEqualTreatmentRule true true = true := by decide
example : fallsUnderEqualTreatmentRule true false = false := by decide
```

</details>

### [肇庆市农业水污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二条　本条例所称农业水污染，是指本市行政区域内畜禽养殖、水产养殖、农业种植、林业、农产品初加工等生产作业对水环境造成的污染。

[第 2 条 · 农业水污染范围 · 查看 Lean 形式化](肇庆市农业水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业水污染范围。本市行政区域内相关农业生产作业造成的水环境污染纳入定义。 -/
def agriculturalWaterPollution (localArea production causedWaterPollution : Bool) : Bool :=
  localArea && production && causedWaterPollution

theorem outsideCityExcluded (p w : Bool) : agriculturalWaterPollution false p w = false :=
  rfl

example : agriculturalWaterPollution true true true = true := rfl
example : agriculturalWaterPollution true true false = false := rfl
```

</details>

> 第九条　畜禽养殖场应当依法对畜禽养殖废弃物实施综合利用和无害化处理。
> 畜禽养殖户应当根据养殖规模和污染防治要求，及时对畜禽粪便、畜禽尸体、污水等进行收集、贮存、清运，防止畜禽养殖废弃物渗出、泄漏。
> 畜禽养殖场应当依法建立养殖档案。鼓励养殖场建立电子养殖档案，实时更新养殖信息，实现数据共享。
> 畜禽养殖户应当建立畜禽养殖记录。养殖记录应当记载畜禽的品种、数量、来源及投入品使用、疫病防治、病死畜禽处理等情况。
> 鼓励和支持在村域范围内采用人工湿地、生态沟渠、生物滤池等污水净化和生态治理措施，对粪污进行收集和处理。

[第 9 条 · 畜禽养殖记录 · 查看 Lean 形式化](肇庆市农业水污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖记录。养殖户记录须覆盖品种、数量、来源、投入品使用、疫病防治及病死畜禽处理。 -/
def householdRecord (breed count origin inputs disease disposal : Prop) : Prop :=
  breed ∧ count ∧ origin ∧ inputs ∧ disease ∧ disposal

theorem recordIncludesOrigin {b c o i d e : Prop} (h : householdRecord b c o i d e) : o :=
  h.2.2.1

example : householdRecord True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
example : ¬ householdRecord True True False True True True :=
  fun h => recordIncludesOrigin h
```

</details>

> 第十五条　市、县（市、区）人民政府应当制定激励措施，扶持规模化、标准化畜禽、水产养殖，支持畜禽、水产养殖者进行标准化改造和污染防治设施建设与改造，鼓励分散养殖向集约养殖方式转变。
> 县（市、区）人民政府应当结合区域水环境实际，推广使用生态养殖和标准化养殖技术，推行数字化改造，支持建设立体生态养殖系统，促进对粪污、尾水等废弃物综合利用。

[第 15 条 · 养殖扶持措施 · 查看 Lean 形式化](肇庆市农业水污染防治条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖扶持措施。市和县级政府须制定激励措施，扶持规模化、标准化养殖并支持标准化改造和污染防治设施建设与改造。 -/
def aquacultureSupport (incentives scale standards renovation facilities transition : Prop) :
    Prop :=
  incentives ∧ scale ∧ standards ∧ renovation ∧ facilities ∧ transition

theorem supportFacilityRenovation {i s t r f c : Prop}
    (h : aquacultureSupport i s t r f c) : f :=
  h.2.2.2.2.1

example : aquacultureSupport True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
example : ¬ aquacultureSupport True True True True False True :=
  fun h => supportFacilityRenovation h
```

</details>

> 第十八条　市、县（市、区）人民政府林业主管部门应当指导西江肇庆段、北江肇庆段及其主要支流、水库集水区、饮用水水源保护区、自然保护地等生态环境敏感区域的林业生产经营活动，帮助经营者科学确定栽培的树种、密度及抚育方式，优化林分结构，种植有利于涵养水源和保持生物多样性的树木。
> 开展植树造林、育林、采伐林木及加工、从事林下经济等经营活动，应当按照相关环境保护要求，科学合理地使用农业投入品和回收、利用、处置相应的废弃物。

[第 18 条 · 林业经营环保义务 · 查看 Lean 形式化](肇庆市农业水污染防治条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业经营环保义务。林业经营须依环保要求合理使用农业投入品并妥善处理相应废弃物。 -/
def forestryCompliance (inputUse wasteManagement : Prop) : Prop :=
  inputUse ∧ wasteManagement

theorem forestryIncludesWasteManagement {i w : Prop} (h : forestryCompliance i w) : w :=
  h.2

example : forestryCompliance True True := ⟨trivial, trivial⟩
example : ¬ forestryCompliance True False := fun h => forestryIncludesWasteManagement h
```

</details>

### [肇庆市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027)

索引公布日 2025-10-14，施行日 2025-10-14。

> 第十四条　村民住房建设应当坚持“规划先行、一户一宅、建新拆旧、相对集中、依法审批”的原则，按照乡镇国土空间总体规划、村庄规划管控要求选址，尽量使用原有宅基地和村内空闲地，符合村庄集聚的总体要求，严禁擅自在耕地建房。禁止在下列区域建设农房：
> （一）永久基本农田；
> （二）在地质灾害隐患点、存在地质灾害风险隐患的坡地和河道管理范围等危险区域；
> （三）在公路建筑控制区、电力线路保护区、饮用水水源一级保护区、重要旅游景区景点、不可移动文物等重点区域范围；
> （四）法律、法规规定的其他情形。

[第 14 条 · 农房建设选址 · 查看 Lean 形式化](肇庆市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农房建设选址。永久基本农田、危险区域、重点区域和法定其他情形分别触发禁建。 -/
def siteProhibited (farmland danger keyArea other : Bool) : Bool :=
  farmland || danger || keyArea || other

theorem permanentFarmlandBanned (d k o : Bool) :
    siteProhibited true d k o = true := rfl

example : siteProhibited false true false false = true := rfl
example : siteProhibited false false false false = false := rfl
```

</details>

> 第二十三条　农村生活垃圾分类应当遵循因地制宜、简单方便、经济适用的原则，实施源头分类减量，减少外运出村的垃圾种类、数量和频次。
> 农村生活垃圾管理推行户分类、村收集、镇转运、县处理的模式。
> 农村生活垃圾分为下列四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
> （三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括电池、灯管、家用化学品等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
> 市人民政府应当根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于前端处置减量化、资源化和便于识别、便于分类投放的原则，组织制定农村生活垃圾分类指导目录，并向社会公布。

[第 23 条 · 农村生活垃圾分类 · 查看 Lean 形式化](肇庆市农村人居环境治理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾分类。其他垃圾是三种具体类别之外的生活垃圾。 -/
def otherRuralWaste (domestic recyclable kitchen hazardous : Bool) : Bool :=
  domestic && !(recyclable || kitchen || hazardous)

theorem recyclableNotOther (d k h : Bool) : otherRuralWaste d true k h = false := by
  cases d <;> rfl

example : otherRuralWaste true false false false = true := rfl
example : otherRuralWaste false false false false = false := rfl
```

</details>

> 第二十四条　农村生活垃圾按照下列要求分类投放、分类收集：
> （一）可回收物应当投放至可回收物收集容器或者交售至回收服务点或者回收经营者；
> （二）厨余垃圾可以就近堆肥处理，或者投放至厨余垃圾收集容器，由保洁员收集、清运至集中堆肥点进行资源化利用；
> （三）有害垃圾应当保持其完整性或者封装包裹投放至有害垃圾收集容器，由所在地乡镇人民政府（街道办事处）委托专业单位单独收运至相关危险废物处理场所；
> （四）其他垃圾应当投放至其他垃圾收集容器；灰渣土、砂石、碎砖旧瓦等惰性垃圾应当就近掩埋或者由村民委员会统一收集用于铺路填坑。
> 对家具、电器等体积较大、整体性强或者需要拆分再处理的大件垃圾，应当投放至村民委员会指定的堆放收集点，或者通过预约收运服务单位收集。
> 鼓励通过积分兑奖、星级评定等形式，促进村民、驻村单位和个人开展生活垃圾分类减量。

[第 24 条 · 农村可回收物投放 · 查看 Lean 形式化](肇庆市农村人居环境治理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村可回收物投放。可将可回收物投至收集容器，或交售至回收服务点或回收经营者。 -/
def recyclableRoute (container servicePoint operator : Bool) : Bool :=
  container || servicePoint || operator

theorem servicePointQualifies (c o : Bool) : recyclableRoute c true o = true := by
  cases c <;> rfl

example : recyclableRoute false false true = true := rfl
example : recyclableRoute false false false = false := rfl
```

</details>

> 第二十八条　单位和个人不得从事下列影响农村生活垃圾分类管理的行为：
> （一）露天堆放或者露天焚烧垃圾；
> （二）不遵守垃圾分类投放规定，将不属于生活垃圾的医疗废物、工业固体废物、建筑垃圾、农业固体废物等其他废弃物混入农村生活垃圾收集、运输、处置；
> （三）在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏污水；
> （四）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途；
> （五）将城镇生活垃圾或者其他垃圾向指定场所以外的农村区域转移、倾倒、填埋或者擅自跨行政区域转移、倾倒、填埋；
> （六）其他影响生活垃圾分类管理规定的行为。
> 染疫畜禽、病死或者死因不明畜禽尸体应当按照有关规定进行无害化处理，不得混入生活垃圾或者丢弃到田地、山林、水体等公共区域。

[第 28 条 · 农村生活垃圾收运 · 查看 Lean 形式化](肇庆市农村人居环境治理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾收运。沿途丢弃、遗撒生活垃圾或滴漏污水构成该项禁止行为。 -/
def bannedTransportConduct (transport discarding spilling leaking : Bool) : Bool :=
  transport && (discarding || spilling || leaking)

theorem leakDuringTransport (d s : Bool) : bannedTransportConduct true d s true = true := by
  cases d <;> cases s <;> rfl

example : bannedTransportConduct true false true false = true := rfl
example : bannedTransportConduct false true true true = false := rfl
```

</details>

### [肇庆市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f)

按索引 2024-06-03 公布版本，2024-06-03 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
> 常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发，作为常务委员会会议审议参阅资料。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](肇庆市制定地方性法规条例.lean#L13)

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

> 第六十七条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。

[第 67 条 · 列入常委会会议议程的法规解释案的说明与审议 · 查看 Lean 形式化](肇庆市制定地方性法规条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入常委会会议议程的法规解释案的说明与审议。列入会议议程后，常委会法制工作机构在会上作法规解释说明，分组会议对解释草案进行审议。 -/
inductive ProceduralStep where
  | explanationAtMeeting | reviewOfDraft

inductive ProceduralActor where
  | legalAffairsBody | groupMeeting
  deriving DecidableEq

def stepRequiredOf (onAgenda : Bool) (step : ProceduralStep)
    (actor : ProceduralActor) : Bool :=
  onAgenda && decide (actor = match step with
    | .explanationAtMeeting => .legalAffairsBody
    | .reviewOfDraft => .groupMeeting)

theorem agenda_case_requires_both_steps :
    stepRequiredOf true .explanationAtMeeting .legalAffairsBody = true ∧
    stepRequiredOf true .reviewOfDraft .groupMeeting = true :=
  ⟨rfl, rfl⟩

example : stepRequiredOf true .reviewOfDraft .groupMeeting = true := rfl
example : stepRequiredOf true .reviewOfDraft .legalAffairsBody = false := rfl
example : stepRequiredOf false .explanationAtMeeting .legalAffairsBody = false := rfl
```

</details>

### [肇庆市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66)

索引公布日 2022-10-08，施行日 2022-11-01。

> 第三条　市容和环境卫生工作，实行统一领导、分级负责、专业服务、公众参与、社会监督的原则。

[第 3 条 · 组织管理原则中的公众参与和社会监督 · 查看 Lean 形式化](肇庆市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织管理原则中的公众参与和社会监督。市容和环境卫生工作实行公众参与、社会监督。 -/
def meetsPublicParticipationPrinciples (allowsPublicParticipation allowsSocialOversight : Bool) : Bool :=
  allowsPublicParticipation && allowsSocialOversight
theorem participationPrinciplesIncludeOversight (allowsPublicParticipation allowsSocialOversight : Bool) (h : meetsPublicParticipationPrinciples allowsPublicParticipation allowsSocialOversight = true) : allowsSocialOversight = true := by
  cases allowsPublicParticipation <;> cases allowsSocialOversight <;> simp_all [meetsPublicParticipationPrinciples]
example : meetsPublicParticipationPrinciples true true = true := by decide
example : meetsPublicParticipationPrinciples true false = false := by decide
```

</details>

> 第五条　市人民政府市容环境卫生行政主管部门负责全市市容和环境卫生管理工作。其主要职责是：
> （一）组织实施有关市容和环境卫生方面的法律、法规和政策；
> （二）对市容和环境卫生工作进行指导、监督、考核；
> （三）组织编制市容和环境卫生专项规划；
> （四）运用现代信息技术，推进城市运行服务管理平台建设，提高科学化、精细化、智能化管理水平。
> 县（市、区）人民政府市容环境卫生行政主管部门负责本辖区内的市容和环境卫生管理工作。
> 发展和改革、公安、财政、自然资源、交通运输、住房和城乡建设、卫生健康、生态环境、商务、市场监督管理等部门按照各自职责，共同做好有关市容和环境卫生管理工作。

[第 5 条 · 市级主管部门的指导、监督和考核职责 · 查看 Lean 形式化](肇庆市城市市容和环境卫生管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管部门的指导、监督和考核职责。将监督和考核合为一个输入，检验市级主管部门是否完成该项指导、监督和考核职责。 -/
def performsGuidanceDuty (givesGuidance supervisesAndEvaluates : Bool) : Bool :=
  givesGuidance && supervisesAndEvaluates
theorem guidanceDutyIncludesSupervision (givesGuidance supervisesAndEvaluates : Bool) (h : performsGuidanceDuty givesGuidance supervisesAndEvaluates = true) : supervisesAndEvaluates = true := by
  cases givesGuidance <;> cases supervisesAndEvaluates <;> simp_all [performsGuidanceDuty]
example : performsGuidanceDuty true true = true := by decide
example : performsGuidanceDuty true false = false := by decide
```

</details>

> 第十二条　实行物业管理的区域，物业服务人为市容和环境卫生责任人；物业服务合同对市容和环境卫生责任人另有约定的，从其约定。
> 未实行物业管理的区域，市容和环境卫生责任人按照下列规定确定并公布：
> （一）城市道路、公路、铁路沿线、桥梁、隧道、人行过街通道（桥）、轨道交通车站、机场、港口、码头、火车站、长途客运站、公交场站等场所，责任人为经营管理单位；
> （二）公园、广场、旅游景点，责任人为经营管理单位；
> （三）国家机关、部队、企事业单位、社会团体及其他组织的办公场所，责任人为本单位；
> （四）临街店铺、临街办公场所，责任人为店铺经营者、办公场所使用者；
> （五）建设项目的施工现场，责任人为施工单位；待建地块，责任人为产权人或者管理单位；
> （六）集贸市场、临时疏导区（点）、商场、展览展销、宾馆、餐饮服务、文体、娱乐场馆等经营场所，责任人为经营管理单位；
> （七）公共厕所、垃圾中转站及其他环境卫生设施，责任人为管理单位；
> （八）公共候车亭、广告等户外设施，责任人为所有权人或者经营管理单位；
> （九）电力、照明、供气、供水、排水、通信等公共设施，责任人为经营管理单位；
> （十）城市范围内的河道、湖泊等水域及沿岸管理范围，责任人为管理单位；
> 按照前款规定不能确定市容和环境卫生责任区的责任人的，由所在地县（市、区）人民政府市容环境卫生行政主管部门确定；跨县（市、区）行政区域的，由市人民政府市容环境卫生行政主管部门确定。

[第 12 条 · 物业管理区域的合同约定优先 · 查看 Lean 形式化](肇庆市城市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域的合同约定优先。在实行物业管理的区域，有另行约定时选取合同约定责任人，否则选取物业服务人。 -/
def isDesignatedPropertyParty (manager candidate : Nat) (contractParty : Option Nat) : Bool :=
  candidate == contractParty.getD manager
theorem contractDesignationTakesPrecedence (manager candidate : Nat) (contractParty : Option Nat) (agreed : Nat) (h : contractParty = some agreed) (selected : isDesignatedPropertyParty manager candidate contractParty = true) : candidate = agreed := by
  simpa [isDesignatedPropertyParty, h] using selected
example : isDesignatedPropertyParty 1 2 (some 2) = true := by decide
example : isDesignatedPropertyParty 1 1 (some 2) = false := by decide
```

</details>

> 第十九条　城市道路应当保持完好，出现损坏的，城市道路维护管理单位应当及时组织修复。
> 因工程建设需要挖掘城市道路的，应当事先征得县（市、区）人民政府市政工程行政主管部门的同意；影响交通安全的，还应当征得县（市、区）公安机关交通管理部门的同意。
> 城市道路挖掘实行季度统筹管理和全过程信息公示。县（市、区）人民政府市政工程行政主管部门、公安机关交通管理部门在办理因工程建设需要挖掘城市道路的事项时，应当加强统筹协调，按季度安排需要在同一路段进行施工的多个施工主体集中施工，并提前将施工路段、时长、交通疏导方案等信息提前向社会公布。施工单位应当按照计划规定的时间段进行施工。除需要紧急抢修外，不得在计划外擅自挖掘城市道路。
> 经依法同意挖掘城市道路的，应当在施工现场设置明显标志和安全防围设施。施工作业完毕，应当迅速清除道路上的障碍物，消除安全隐患，经市政工程行政主管部门和公安机关交通管理部门验收合格，符合通行要求后，方可恢复通行。

[第 19 条 · 影响交通安全的工程建设挖掘审批 · 查看 Lean 形式化](肇庆市城市市容和环境卫生管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 影响交通安全的工程建设挖掘审批。工程建设挖掘城市道路且影响交通安全时，须取得市政工程主管部门和公安机关交通管理部门同意。 -/
def hasRequiredExcavationConsent (municipalConsent trafficConsent : Bool) : Bool :=
  municipalConsent && trafficConsent
theorem trafficAffectingExcavationNeedsTrafficConsent (municipalConsent trafficConsent : Bool) (h : hasRequiredExcavationConsent municipalConsent trafficConsent = true) : trafficConsent = true := by
  cases municipalConsent <;> cases trafficConsent <;> simp_all [hasRequiredExcavationConsent]
example : hasRequiredExcavationConsent true true = true := by decide
example : hasRequiredExcavationConsent true false = false := by decide
```

</details>

> 第四十一条　违反市容管理的行为，按下列规定予以处罚：
> （一）违反本条例第十七条第三款规定，临街建（构）筑物设置或者安装设施不符合城市容貌标准，影响市容市貌的，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，并可处五百元以上五千元以下罚款；违反第四款规定，临街建（构）筑物的阳台、窗外吊挂或者堆放有碍市容物品的，责令限期改正、采取补救措施，可以并处警告或者二百元以上二千元以下罚款。
> （二）违反本条例第十八条规定，在城市道路两侧和广场周围的店铺超门窗、外墙占用户外场地进行室外生产、施工、作业、经营、展示、宣传等活动，责令改正；拒不改正的，处二百元以上二千元以下罚款。
> （三）违反本条例第二十条第二款规定，对城市道路上的井盖、沟盖未及时更换、修复、补缺、正位的，责令限期改正，可以处二万元以下罚款，造成损失的，应当依法承担赔偿责任。
> （四）违反本条例第二十二条第（二）项规定，攀、折、钉、拴树木，采摘花草，践踏地被，丢弃废弃物的，处一百元以上五百元以下罚款；违反第（一）项、第（四）项、第（五）项规定，倾倒、排放有毒有害物质，堆放、焚烧物料，以树承重、就树搭建，采石取土、建坟的，处五百元以上一千元以下罚款；违反第（三）项规定，损坏绿化进行商业、娱乐活动的，对组织者处二千元以上五千元以下罚款；以上违法行为造成损失的，由责任单位和责任人承担赔偿责任；应当给予治安管理处罚的，由公安机关给予处罚；构成犯罪的，依法追究刑事责任。
> （五）违反本条例第二十三条第一款规定，未按规定设置户外广告设施和招牌，不符合城市容貌标准的，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，可以处五百元以上五千元以下罚款；违反第二款规定，未按规定进行日常维护保养，影响市容市貌的，责令限期改正；逾期未改正的，处二百元以上二千元以下罚款。
> （六）违反本条例第二十五条第一款、第二款规定，在建（构）筑物、设施及树木涂写、刻画的，擅自在建（构）筑物、设施上张挂、张贴宣传品的，责令限期改正、采取补救措施，可以并处警告，一百元以上一千元以下罚款。
> （七）违反本条例第二十六条第三款规定，在城市道路和其他公共区域设置障碍物，妨碍他人停车的，责令限期改正，逾期不改正的，处警告或者二百元以上一千元以下罚款。
> （八）违反本条例第二十八条规定，未将相关信息准确、完整、实时接入共享交通工具监管平台的，责令限期改正，逾期不改正的，处五千元以上五万元以下罚款；未按规定时限整理违规停放车辆，未及时回收故障、破损车辆的，责令改正，按每一车辆五十元予以处罚。共享交通工具违规停放已经或者即将危害交通安全，符合《中华人民共和国行政强制法》规定的代履行情形的，市容环境卫生行政主管部门或者公安机关交通管理部门可以依法实施代履行，或者委托无利害关系的第三人实施代履行。委托第三人代履行的，所需费用按照成本合理确定并由运营企业承担。
> （九）违反本条例第二十九条第一款规定，擅自在城市街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施，影响市容的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，逾期未清理、拆除的，经县级以上人民政府批准，由市、县（市、区）人民政府市容环境卫生行政主管部门组织强制拆除，并可以处五千元以上二万元以下罚款。违反第二款规定，经批准临时占用街道两侧和公共场地，在建设或者活动结束后没有在规定期限拆除、清理临时设置的设施和产生的废弃物的，可以处五百元以上二千元以下罚款。违反第三款规定，擅自占用城市道路、桥梁、人行天桥、地下通道等公共场所摆摊设点、兜售物品，影响市容的，责令改正；拒不改正的，处五十元以上二百元以下罚款。

[第 41 条 · 超门窗、外墙占用户外场地且拒不改正的罚款幅度 · 查看 Lean 形式化](肇庆市城市市容和环境卫生管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超门窗、外墙占用户外场地且拒不改正的罚款幅度。该分支的罚款为二百元以上二千元以下，包含两个端点。 -/
def inOutdoorOccupationFineRange (yuan : Nat) : Bool :=
  decide (200 ≤ yuan ∧ yuan ≤ 2000)
theorem outdoorOccupationFineHasUpperBound (yuan : Nat) (h : inOutdoorOccupationFineRange yuan = true) : yuan ≤ 2000 := by
  exact (of_decide_eq_true h).2
example : inOutdoorOccupationFineRange 2000 = true := by decide
example : inOutdoorOccupationFineRange 2001 = false := by decide
```

</details>

### [肇庆市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
> 建筑垃圾、医疗垃圾等不属于本条例所称的生活垃圾，按照相关法律、法规和规章等有关规定管理。

[第 3 条 · 生活垃圾适用范围 · 查看 Lean 形式化](肇庆市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾适用范围。来自日常生活或其服务活动的固体废物及法定视为生活垃圾者纳入，建筑和医疗垃圾除外。 -/
def urbanDomesticWaste (solid daily service deemed construction medical : Bool) : Bool :=
  solid && (daily || service || deemed) && !construction && !medical

theorem constructionExcluded (s d v l m : Bool) :
    urbanDomesticWaste s d v l true m = false := by
  cases s <;> cases d <;> cases v <;> cases l <;> rfl

example : urbanDomesticWaste true false true false false false = true := rfl
example : urbanDomesticWaste true true false false false true = false := rfl
```

</details>

> 第十一条　城市生活垃圾分为以下四大类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括电池、灯管、家用化学品等；
> （三）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括家庭产生的家庭厨余垃圾和餐饮服务、机关单位食堂、集贸市场等产生的餐厨垃圾和其他厨余垃圾，也包括家庭产生的小型树枝、花草、落叶等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾以外的其他生活垃圾。
> 市人民政府应当根据分类标准制定公布本市城市生活垃圾的分类指导目录，并根据经济社会发展水平、生活垃圾的特性和处理需要及时调整。

[第 11 条 · 城市生活垃圾分类 · 查看 Lean 形式化](肇庆市城市生活垃圾分类管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市生活垃圾分类。其他垃圾排除可回收物、厨余垃圾和有害垃圾。 -/
def otherUrbanWaste (domestic recyclable kitchen hazardous : Bool) : Bool :=
  domestic && !(recyclable || kitchen || hazardous)

theorem kitchenNotOther (d r h : Bool) : otherUrbanWaste d r true h = false := by
  cases d <;> cases r <;> rfl

example : otherUrbanWaste true false false false = true := rfl
example : otherUrbanWaste true false false true = false := rfl
```

</details>

> 第十二条　城市生活垃圾分类管理实行责任人制度。
> 实行物业管理的区域，物业服务人为生活垃圾分类投放管理责任人；物业服务合同对生活垃圾分类投放管理责任人另有约定的，从其约定。
> 未实行物业管理的区域，生活垃圾分类投放管理责任人按照下列规定确定并公布：
> （一）自行管理的住宅小区、楼栋等，由自行管理人负责；没有委托物业管理且没有自行管理的，由居（村）民委员会负责；
> （二）国家机关、部队、企事业单位、社会团体及其他组织的办公场所，由本单位负责；
> （三）集贸市场、商场、展览展销、餐饮服务、商铺等经营场所，由经营管理单位负责；没有经营管理单位的，由经营单位或者个人负责；
> （四）道路、公路、铁路沿线、桥梁、隧道、人行过街通道（桥）、轨道交通车站、机场、港口、码头、火车站、长途客运站、公交场站、公园、旅游景区、河流与湖泊水面等公共场所和公共建筑，由实际管理人负责；
> （五）建设项目的施工现场，由施工单位负责。
> 按照前款规定不能确定生活垃圾分类投放管理责任人的，由所在地乡镇人民政府、街道办事处确定责任人。

[第 12 条 · 物业管理区域责任人 · 查看 Lean 形式化](肇庆市城市生活垃圾分类管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域责任人。物业服务合同另有约定时从其约定，否则由物业服务人负责。 -/
def propertyManagerResponsible (managed specialAgreement : Bool) : Bool :=
  managed && !specialAgreement

theorem contractTakesPriority (managed : Bool) :
    propertyManagerResponsible managed true = false := by
  cases managed <;> rfl

example : propertyManagerResponsible true false = true := rfl
example : propertyManagerResponsible false false = false := rfl
```

</details>

### [肇庆市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十六条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当密闭运输，配备卫星定位装置，经除泥、冲洗干净后方可驶出作业场所，并按照规定时间、路线行驶。

[第 26 条 · 散装、流体物料车辆的运输条件 · 查看 Lean 形式化](肇庆市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装、流体物料车辆的运输条件。运输所列物料的车辆应密闭并配备卫星定位装置，除泥冲洗干净后方可驶出，行驶还应遵守规定时间和路线。 -/
def materialTransportComplies
    (sealed satellitePositioning mudRemoved washed prescribedTime prescribedRoute : Bool) :
    Bool :=
  washed && mudRemoved && sealed && satellitePositioning && prescribedTime && prescribedRoute

theorem unwashedVehicleFailsTransportRequirements
    (sealed positioning mudRemoved prescribedTime prescribedRoute : Bool) :
    materialTransportComplies sealed positioning mudRemoved false prescribedTime
      prescribedRoute = false := rfl

example : materialTransportComplies true true true true true true = true := rfl
example : materialTransportComplies true true true true true false = false := rfl
```

</details>

### [肇庆市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1)

索引公布日 2019-11-30，施行日 2020-01-01。

> 第八条　村（居）民委员会在乡镇人民政府（街道办事处）的指导下，组织开展文明乡村、文明社区创建活动，加强文明行为宣传和引导，协助做好文明行为促进工作。

[第 8 条 · 村居文明创建 · 查看 Lean 形式化](肇庆市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居文明创建。村居委在乡镇或街道指导下组织创建、宣传引导及协助。 -/
def committeeDuties (creation outreach assistance : Prop) : Prop :=
  creation ∧ outreach ∧ assistance

theorem committeeAssists {a b c : Prop} (h : committeeDuties a b c) : c :=
  h.2.2

example : committeeDuties True True True := ⟨trivial, trivial, trivial⟩
example : ¬ committeeDuties True True False := fun h => committeeAssists h
```

</details>

> 第九条　文明行为促进工作是全社会的共同责任。
> 法人和非法人组织制定行业规范、团体章程、村规民约、学生守则等，应当对文明行为予以具体约定。

[第 9 条 · 组织行为规范 · 查看 Lean 形式化](肇庆市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织行为规范。法人和非法人组织制定规范时须具体约定文明行为。 -/
def mustSpecify (legalPerson unincorporated drafting : Bool) : Bool :=
  (legalPerson || unincorporated) && drafting

theorem legalPersonMustSpecify (other : Bool) : mustSpecify true other true = true :=
  rfl

example : mustSpecify false true true = true := rfl
example : mustSpecify true false false = false := rfl
```

</details>

> 第十四条　公民应当遵守下列生态环境保护文明行为规范：
> （一）倡导简约适度、绿色低碳的生活与工作方式。
> （二）按照规定将生活垃圾分类投放到指定位置。
> （三）节约水、电、燃油、燃气等资源，鼓励使用节能、节水、废弃物再生利用等有利于保护环境与节约资源的产品。
> （四）自觉减少一次性产品的使用，减少日常生活废弃物**。
> （五）文明用餐，反对铺张浪费。
> （六）自觉参加植树造林、护林防火、养绿护绿等活动，在公共园林不随意采摘花果、攀折树木、踩踏绿地。
> （七）减少污染产生，不在禁止区域内露天焚烧秸秆、树叶、垃圾等杂物和露天烧烤食品。
> （八）爱护自然生态，不在禁止游泳、垂钓等活动的水域内从事相关活动。保护野生动植物，拒食依法受保护的珍稀野生动植物。
> （九）公民应遵守的其他生态环境保护文明行为规范。

[第 14 条 · 生活垃圾分类投放 · 查看 Lean 形式化](肇庆市文明行为促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类投放。生活垃圾按规定分类并投放到指定位置。 -/
def compliantDisposal (classified designated : Bool) : Bool :=
  classified && designated

theorem wrongLocationFails (c : Bool) : compliantDisposal c false = false := by
  cases c <;> rfl

example : compliantDisposal true true = true := rfl
example : compliantDisposal true false = false := rfl
```

</details>

> 第二十条　公民应当遵守下列养犬文明行为规范：
> （一）携犬只出户时应当由成年人以牵引带牵领或者装入笼内等方式对其进行约束，并注意避让他人。
> （二）遵守市容环境卫生管理相关规定，即时清理犬只排泄物。
> （三）除携带导盲犬、扶助犬等工作犬外，禁止携带犬只乘坐公共交通工具、进入室内公共场所及设有禁止动物进入标志的室外公共场所。
> （四）公民应遵守的其他养犬文明行为规范。
> 为动物开设的专门服务场所和区域不受前款第三项规定限制。

[第 20 条 · 携犬进入场所 · 查看 Lean 形式化](肇庆市文明行为促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬进入场所。工作犬以及为动物开设的专门服务场所或区域适用例外。 -/
def dogEntryProhibited (listedPlace workingDog animalServiceArea : Bool) : Bool :=
  listedPlace && !workingDog && !animalServiceArea

theorem workingDogExempt (place service : Bool) :
    dogEntryProhibited place true service = false := by
  cases place <;> rfl

example : dogEntryProhibited true false false = true := rfl
example : dogEntryProhibited true false true = false := rfl
```

</details>

> 第二十五条　鼓励公民无偿献血及捐献造血干细胞、人体组织和器官的行为。
> 无偿献血者及其配偶和直系亲属可以依法享有临床用血的权利。

[第 25 条 · 第二款临床用血权利的主体范围 · 查看 Lean 形式化](肇庆市文明行为促进条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款临床用血权利的主体范围。无偿献血者本人、其配偶及其直系亲属属于本款规定的权利主体，具体权利依法享有。 -/
inductive DonorRelation where
  | donor | spouse | linealRelative | other

def withinArticle25 (relation : DonorRelation) : Bool :=
  match relation with
  | .donor | .spouse | .linealRelative => true
  | .other => false

theorem spouse_is_covered : withinArticle25 .spouse = true := rfl

example : withinArticle25 .linealRelative = true := rfl
example : withinArticle25 .other = false := rfl
```

</details>

### [肇庆市星湖风景名胜区七星岩景区保护管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6)

索引公布日 2020-12-07，施行日 2021-01-01。

> 第六条　市林业主管部门是本市风景名胜区主管部门，负责七星岩景区的监督管理工作。
> 市发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、水利、农业农村、文化广电旅游体育、应急管理、国有资产管理、市场监督、城市管理和综合执法、海事、民族宗教等部门按照法定职责，负责七星岩景区的有关监督管理工作。

[第 6 条 · 七星岩景区监督管理的市级主管部门 · 查看 Lean 形式化](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 七星岩景区监督管理的市级主管部门。以市林业主管部门和其他部门两个类别，识别本市风景名胜区主管部门。 -/
def isDesignatedScenicAreaLead (department : Option Unit) : Bool :=
  department.isSome
theorem otherDepartmentIsNotDesignatedLead : isDesignatedScenicAreaLead none = false := by
  rfl
example : isDesignatedScenicAreaLead (some ()) = true := by decide
example : isDesignatedScenicAreaLead none = false := by decide
```

</details>

> 第八条　鼓励支持单位和个人依法通过捐赠、资助、志愿服务等方式参与七星岩景区的保护和管理，开展公益宣传教育活动。
> 单位和个人有保护七星岩景区的义务，有权依法举报破坏、影响风景名胜资源、生态环境、公共设施和游览秩序的行为。
> 市人民政府设立的投诉举报平台，受理对破坏、影响景区风景名胜资源、生态环境等方面的投诉举报，及时转交相关行政管理部门处理、依法反馈结果，并为投诉人、举报人保密。

[第 8 条 · 投诉举报平台的结果反馈和保密 · 查看 Lean 形式化](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报平台的结果反馈和保密。平台应依法反馈处理结果，并为投诉人、举报人保密。 -/
def meetsFeedbackAndConfidentialityDuties (lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality : Bool) : Bool :=
  lawfullyProvidesFeedback && protectsComplainantAndReporterConfidentiality
theorem complaintHandlingRequiresConfidentiality (lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality : Bool) (h : meetsFeedbackAndConfidentialityDuties lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality = true) : protectsComplainantAndReporterConfidentiality = true := by
  cases lawfullyProvidesFeedback <;> cases protectsComplainantAndReporterConfidentiality <;> simp_all [meetsFeedbackAndConfidentialityDuties]
example : meetsFeedbackAndConfidentialityDuties true true = true := by decide
example : meetsFeedbackAndConfidentialityDuties true false = false := by decide
```

</details>

> 第十四条　在景区施工，应当在施工工地边界按照规范要求设置硬质、连续的封闭围挡和安全警戒线、标识，尽量选用低噪声低排放的施工机械，合理安排作业时间，采取有效措施保护动植物、水体和游览安全，并在工程结束后及时清理场地，恢复植被。

[第 14 条 · 景区施工工程结束后的场地清理和植被恢复 · 查看 Lean 形式化](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区施工工程结束后的场地清理和植被恢复。工程结束后，施工方应及时清理场地并恢复植被。 -/
def meetsSiteCloseoutDuties (promptlyClearsSite restoresVegetation : Bool) : Bool :=
  promptlyClearsSite && restoresVegetation
theorem scenicWorkCloseoutRequiresRestoration (promptlyClearsSite restoresVegetation : Bool) (h : meetsSiteCloseoutDuties promptlyClearsSite restoresVegetation = true) : restoresVegetation = true := by
  cases promptlyClearsSite <;> cases restoresVegetation <;> simp_all [meetsSiteCloseoutDuties]
example : meetsSiteCloseoutDuties true true = true := by decide
example : meetsSiteCloseoutDuties true false = false := by decide
```

</details>

> 第二十九条　七星岩景区范围内，禁止进行下列活动：
> （一）开山、开荒、取土、挖砂、采石、开矿、围垦、填塘和修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）随意放生野生动物，造成他人人身、财产损害或者危害生态系统的；
> （四）不当投喂景区内依法受保护的珍稀野生鸟类，猎捕、伤害依法受保护的野生动物；
> （五）砍伐古树名木；攀折树、竹、花、果；随意踩踏草地；
> （六）在景物和公共设施上涂污、刻划；乱扔垃圾，倾倒废弃物；
> （七）损坏游览、服务等公共设施和破坏界碑、标牌、涵洞、闸口和其他设施；
> （八）在禁火区吸烟、生火；燃放孔明灯；
> （九）违反规定使用无人机、施放气球，在禁止区域内使用遥控飞机、电子遥控船和升放风筝等；
> （十）游泳；在水体及其沿岸清洗衣物或者其他物品；
> （十一）擅自捕捞水生动物；
> （十二）在景区绿道上通行与绿道工程建设和管理无关的机动车；
> （十三）在景区内组织娱乐、集会等活动时，产生超过标准的音量，影响他人游览；
> （十四）其他破坏或者影响风景名胜资源、生态环境和游览秩序的活动。

[第 29 条 · 景区内组织活动的噪声禁止情形 · 查看 Lean 形式化](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内组织活动的噪声禁止情形。以在景区内组织娱乐、集会等活动为前提，产生超标音量并影响他人游览的情形属于禁止对象。 -/
def fallsUnderEventNoiseProhibition (exceedsVolumeStandard affectsOtherVisitors : Bool) : Bool :=
  exceedsVolumeStandard && affectsOtherVisitors
theorem eventNoiseBranchRequiresVisitorImpact (exceedsVolumeStandard affectsOtherVisitors : Bool) (h : fallsUnderEventNoiseProhibition exceedsVolumeStandard affectsOtherVisitors = true) : affectsOtherVisitors = true := by
  cases exceedsVolumeStandard <;> cases affectsOtherVisitors <;> simp_all [fallsUnderEventNoiseProhibition]
example : fallsUnderEventNoiseProhibition true true = true := by decide
example : fallsUnderEventNoiseProhibition true false = false := by decide
```

</details>

### [肇庆市暴雨灾害防御条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6)

索引公布日 2025-10-14，施行日 2025-12-01。

> 第一条　为了加强暴雨灾害防御工作，避免、减轻暴雨灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的人员和财产保护 · 查看 Lean 形式化](肇庆市暴雨灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的人员和财产保护。同时体现人民生命安全和财产安全两项保护目的。 -/
def servesSafetyPurposes (protectsLife protectsProperty : Bool) : Bool :=
  protectsLife && protectsProperty
theorem protectionIncludesProperty (protectsLife protectsProperty : Bool) (h : servesSafetyPurposes protectsLife protectsProperty = true) : protectsProperty = true := by
  cases protectsLife <;> cases protectsProperty <;> simp_all [servesSafetyPurposes]
example : servesSafetyPurposes true true = true := by decide
example : servesSafetyPurposes true false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当依法设立防汛防旱防风指挥机构（以下简称“三防指挥机构”），在上级三防指挥机构和本级人民政府的领导下，统一指挥本行政区域内暴雨灾害防御工作。

[第 5 条 · 三防指挥机构的领导关系 · 查看 Lean 形式化](肇庆市暴雨灾害防御条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三防指挥机构的领导关系。统一指挥本区域暴雨灾害防御工作的三防指挥机构同时接受上级三防指挥机构和本级人民政府领导。 -/
def hasDualLeadership (underSuperiorCommand underLocalGovernment : Bool) : Bool :=
  underSuperiorCommand && underLocalGovernment
theorem commandRequiresLocalGovernment (underSuperiorCommand underLocalGovernment : Bool) (h : hasDualLeadership underSuperiorCommand underLocalGovernment = true) : underLocalGovernment = true := by
  cases underSuperiorCommand <;> cases underLocalGovernment <;> simp_all [hasDualLeadership]
example : hasDualLeadership true true = true := by decide
example : hasDualLeadership true false = false := by decide
```

</details>

> 第六条　气象主管机构负责暴雨天气的监测、预报、预警，参与暴雨灾害应急处置，协助有关部门做好暴雨引发的次生灾害的监测、预报、预警。
> 应急管理部门负责组织指导暴雨灾害应急处置工作，组织核查灾情、发布灾情及救灾工作情况，组织、协调灾区救灾和救助受灾群众，依法监督、指导和协调抢险救灾时期安全生产工作。
> 发展改革、教育、工业和信息化、公安、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文广旅体、卫生健康、城管、林业、海事、水文、消防救援、电力、通信等部门和单位，在各自职责范围内做好暴雨灾害防御相关工作。

[第 6 条 · 应急管理部门的灾情核查与发布职责 · 查看 Lean 形式化](肇庆市暴雨灾害防御条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急管理部门的灾情核查与发布职责。应急管理部门组织核查灾情，并发布灾情及救灾工作情况。 -/
def performsVerificationAndPublication (organizesVerification publishesDisasterAndReliefInformation : Bool) : Bool :=
  organizesVerification && publishesDisasterAndReliefInformation
theorem emergencyDutiesIncludePublication (organizesVerification publishesDisasterAndReliefInformation : Bool) (h : performsVerificationAndPublication organizesVerification publishesDisasterAndReliefInformation = true) : publishesDisasterAndReliefInformation = true := by
  cases organizesVerification <;> cases publishesDisasterAndReliefInformation <;> simp_all [performsVerificationAndPublication]
example : performsVerificationAndPublication true true = true := by decide
example : performsVerificationAndPublication true false = false := by decide
```

</details>

> 第四十六条　市、县（市、区）人民政府、乡镇人民政府、街道办事处和有关部门的工作人员，在暴雨灾害防御工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，可以依法从轻、减轻处分。

[第 46 条 · 不可抗力造成损失的免责情形 · 查看 Lean 形式化](肇庆市暴雨灾害防御条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可抗力造成损失的免责情形。工作人员已依法履行法定职责且因不可抗力造成损失时，适用依法免予或者不予追责问责的分支。 -/
def qualifiesForForceMajeureExemption (lawfullyPerformedDuties forceMajeureCausedLoss : Bool) : Bool :=
  lawfullyPerformedDuties && forceMajeureCausedLoss
theorem forceMajeureExemptionRequiresCausation (lawfullyPerformedDuties forceMajeureCausedLoss : Bool) (h : qualifiesForForceMajeureExemption lawfullyPerformedDuties forceMajeureCausedLoss = true) : forceMajeureCausedLoss = true := by
  cases lawfullyPerformedDuties <;> cases forceMajeureCausedLoss <;> simp_all [qualifiesForForceMajeureExemption]
example : qualifiesForForceMajeureExemption true true = true := by decide
example : qualifiesForForceMajeureExemption true false = false := by decide
```

</details>

### [肇庆市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323)

索引公布日 2026-06-01。

> 第五十四条　本条例自2026年8月1日起施行。

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [肇庆市优化营商环境条例](原文/肇庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L13) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [7](肇庆市优化营商环境条例.lean#L11) · [第 8 条 · 法律法规转致](条文补录1001.lean#L13) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 并列义务](条文补录401.lean#L15) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [13](肇庆市优化营商环境条例.lean#L26) · [14](肇庆市优化营商环境条例.lean#L54) · [第 15 条 · 推进职责核对](条文补录2801.lean#L13) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [19](肇庆市优化营商环境条例.lean#L73) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列四项任务](条文补录1101.lean#L65) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 并列四项任务](条文补录1101.lean#L78) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 两项禁止](条文补录601.lean#L14) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 29 条 · 并列三项任务](条文补录1101.lean#L91) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 31 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L46) · [第 33 条 · 义务](行为规范001.lean#L50) · [第 34 条 · 及时办理](条文补录1201.lean#L13) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 38 条 · 通知告知要求](条文补录2401.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [肇庆市养老服务条例](原文/肇庆市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 3 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [4](肇庆市养老服务条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L68) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L72) · [第 11 条 · 期限余量](数值规则.lean#L39) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 13 条 · 可选办理方式](条文补录3101.lean#L12) · [第 14 条 · 会同办理](条文补录1201.lean#L52) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L12) · [16](肇庆市养老服务条例.lean#L24) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 20 条 · 组织开展活动](条文补录1701.lean#L51) · [第 21 条 · 并列两项任务](条文补录1101.lean#L104) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 23 条 · 会同办理](条文补录1201.lean#L65) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 义务](行为规范001.lean#L76) · [第 28 条 · 工作日数余量](条文补录001.lean#L43) · [第 29 条 · 义务](行为规范001.lean#L80) · [第 30 条 · 义务](行为规范001.lean#L84) · [第 31 条 · 义务](行为规范001.lean#L88) · [第 32 条 · 义务](行为规范001.lean#L92) · [第 33 条 · 支持事项](条文补录1501.lean#L68) · [第 34 条 · 鼓励事项](条文补录1501.lean#L82) · [第 35 条 · 比例下限](条文补录101.lean#L13) · [第 36 条 · 并列两项任务](条文补录1101.lean#L117) · [第 37 条 · 并列三项任务](条文补录1101.lean#L130) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 41 条 · 分句条件义务](条文补录601.lean#L27) · [42](肇庆市养老服务条例.lean#L36) · [第 43 条 · 并列行为核对](条文补录2301.lean#L26) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 45 条 · 并列两项任务](条文补录1101.lean#L143) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 47 条 · 并列行为核对](条文补录2301.lean#L40) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 49 条 · 何时开始施行](条文补录001.lean#L60) |
| [肇庆市农业水污染防治条例](原文/肇庆市农业水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](肇庆市农业水污染防治条例.lean#L11) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 条件义务](条文补录401.lean#L67) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [9](肇庆市农业水污染防治条例.lean#L25) · [第 10 条 · 鼓励事项](条文补录1501.lean#L110) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 组织职责核对](条文补录2801.lean#L39) · [15](肇庆市农业水污染防治条例.lean#L45) · [第 16 条 · 义务](行为规范001.lean#L16) · [第 17 条 · 加强工作](条文补录1701.lean#L64) · [18](肇庆市农业水污染防治条例.lean#L64) · [第 19 条 · 指导监督职责核对](条文补录2801.lean#L52) · [第 20 条 · 并列两项任务](条文补录1101.lean#L156) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 何时开始施行](条文补录14401.lean#L14) |
| [肇庆市农村人居环境治理条例](原文/肇庆市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L99) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 并列原则核对](条文补录1401.lean#L13) · [第 9 条 · 并列义务](条文补录401.lean#L93) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 列举情形之一](条文补录301.lean#L48) · [第 12 条 · 义务与禁止](条文补录601.lean#L40) · [第 13 条 · 并列义务](条文补录401.lean#L106) · [14](肇庆市农村人居环境治理条例.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 工作日数余量](条文补录001.lean#L73) · [第 17 条 · 加强工作](条文补录1701.lean#L77) · [第 18 条 · 会同办理](条文补录1201.lean#L78) · [第 19 条 · 会同办理](条文补录1201.lean#L91) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L12) · [23](肇庆市农村人居环境治理条例.lean#L29) · [24](肇庆市农村人居环境治理条例.lean#L50) · [第 25 条 · 直接负责事项](条文补录801.lean#L56) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 27 条 · 鼓励事项](条文补录1501.lean#L124) · [28](肇庆市农村人居环境治理条例.lean#L70) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L103) · [第 31 条 · 会同办理](条文补录1201.lean#L104) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 并列义务](条文补录401.lean#L132) · [第 34 条 · 分项义务](条文补录301.lean#L68) · [第 35 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 36 条 · 分项禁止](条文补录301.lean#L88) · [第 37 条 · 并列原则核对](条文补录1401.lean#L26) · [第 38 条 · 会同办理](条文补录1201.lean#L117) · [第 39 条 · 普遍禁止](条文补录701.lean#L40) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L107) · [第 42 条 · 普遍禁止](条文补录701.lean#L53) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 45 条 · 组织职责核对](条文补录2801.lean#L78) · [第 46 条 · 政策表述与方式](条文补录1901.lean#L125) · [第 47 条 · 层级履行核对](条文补录4701.lean#L58) · [第 48 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 49 条 · 并列三项任务](条文补录1101.lean#L169) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 52 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 54 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 55 条 · 并列两项任务](条文补录1101.lean#L182) · [第 56 条 · 并列两项任务](条文补录1101.lean#L195) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 58 条 · 责任转致核对](条文补录3301.lean#L26) · [第 59 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 60 条 · 何时开始施行](条文补录14401.lean#L28) |
| [肇庆市制定地方性法规条例](原文/肇庆市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L208) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L24) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 日数余量](条文补录001.lean#L86) · [第 17 条 · 日数余量](条文补录001.lean#L100) · [第 18 条 · 职责分工事项](条文补录801.lean#L71) · [第 19 条 · 义务](行为规范001.lean#L118) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 22 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L91) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 35 条 · 过半数](条文补录101.lean#L27) · [第 36 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 37 条 · 条件义务](条文补录401.lean#L145) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 39 条 · 并列行为核对](条文补录2301.lean#L68) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 41 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 条件义务](条文补录401.lean#L158) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 47 条 · 派员职责核对](条文补录2801.lean#L104) · [第 48 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 49 条 · 阶段义务](条文补录501.lean#L41) · [50](肇庆市制定地方性法规条例.lean#L13) · [第 51 条 · 报告报送要求](条文补录2401.lean#L37) · [第 52 条 · 报告报送要求](条文补录2401.lean#L50) · [第 53 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 54 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 55 条 · 过半数](条文补录101.lean#L40) · [第 56 条 · 可选决策程序](条文补录3101.lean#L110) · [第 57 条 · 可选办理方式](条文补录3101.lean#L124) · [第 58 条 · 可选决策程序](条文补录3101.lean#L138) · [第 59 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 60 条 · 义务](行为规范001.lean#L122) · [第 61 条 · 日数余量](条文补录001.lean#L114) · [第 62 条 · 条件义务](条文补录401.lean#L171) · [第 63 条 · 日数余量](条文补录001.lean#L129) · [第 64 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 66 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [67](肇庆市制定地方性法规条例.lean#L46) · [第 68 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 69 条 · 过半数](条文补录101.lean#L53) · [第 70 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 71 条 · 日数余量](条文补录001.lean#L142) · [第 72 条 · 条件义务](条文补录401.lean#L184) · [第 73 条 · 报告报送要求](条文补录2401.lean#L63) · [第 74 条 · 报告报送要求](条文补录2401.lean#L76) · [第 75 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 76 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 77 条 · 何时开始施行](条文补录14201.lean#L28) |
| [肇庆市城市市容和环境卫生管理条例](原文/肇庆市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [3](肇庆市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [5](肇庆市城市市容和环境卫生管理条例.lean#L23) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 义务与禁止](条文补录601.lean#L92) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 鼓励事项](条文补录1501.lean#L138) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [12](肇庆市城市市容和环境卫生管理条例.lean#L41) · [第 13 条 · 并列行为核对](条文补录2301.lean#L82) · [第 14 条 · 分项义务](条文补录301.lean#L124) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 标准规范核对](条文补录1401.lean#L52) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [19](肇庆市城市市容和环境卫生管理条例.lean#L65) · [第 20 条 · 禁止](行为规范001.lean#L144) · [第 21 条 · 周期办理](条文补录1201.lean#L130) · [第 22 条 · 禁止行为](条文补录001.lean#L168) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 24 条 · 协调关系核对](条文补录2701.lean#L38) · [第 25 条 · 禁止](行为规范001.lean#L148) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 29 条 · 日数余量](条文补录001.lean#L187) · [第 30 条 · 并列行为核对](条文补录2301.lean#L96) · [第 31 条 · 标准规范核对](条文补录1401.lean#L65) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 33 条 · 义务与禁止](条文补录601.lean#L105) · [第 34 条 · 禁止行为](条文补录001.lean#L202) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 36 条 · 并列行为核对](条文补录2301.lean#L110) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 38 条 · 鼓励事项](条文补录1501.lean#L166) · [第 39 条 · 周期办理](条文补录1201.lean#L143) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L54) · [41](肇庆市城市市容和环境卫生管理条例.lean#L80) · [第 42 条 · 罚款区间](数值规则.lean#L67) · [第 43 条 · 何时开始施行](条文补录14201.lean#L42) |
| [肇庆市城市生活垃圾分类管理条例](原文/肇庆市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](肇庆市城市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L155) · [第 8 条 · 并列四项任务](条文补录1101.lean#L221) · [第 9 条 · 义务](行为规范001.lean#L159) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [11](肇庆市城市生活垃圾分类管理条例.lean#L27) · [12](肇庆市城市生活垃圾分类管理条例.lean#L46) · [第 13 条 · 分项义务](条文补录301.lean#L143) · [第 14 条 · 义务](行为规范001.lean#L163) · [第 15 条 · 公示公开要求](条文补录2401.lean#L89) · [第 16 条 · 分项义务](条文补录301.lean#L166) · [第 17 条 · 义务](行为规范001.lean#L167) · [第 18 条 · 分项义务](条文补录301.lean#L184) · [第 19 条 · 分项义务](条文补录301.lean#L204) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 21 条 · 并列义务](条文补录401.lean#L236) · [第 22 条 · 主体许可行为](条文补录901.lean#L77) · [第 23 条 · 禁止](行为规范001.lean#L171) · [第 24 条 · 制定编制主体](条文补录2201.lean#L25) · [第 25 条 · 并列义务](条文补录401.lean#L249) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 27 条 · 鼓励事项](条文补录1501.lean#L180) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 29 条 · 并列两项任务](条文补录1101.lean#L234) · [第 30 条 · 鼓励事项](条文补录1501.lean#L194) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 33 条 · 层级履行核对](条文补录4701.lean#L88) · [第 34 条 · 并列义务](条文补录401.lean#L262) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 37 条 · 会同办理](条文补录1201.lean#L156) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 社会公开](条文补录1201.lean#L169) · [第 40 条 · 责任转致核对](条文补录3301.lean#L68) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 罚款区间](数值规则.lean#L85) · [第 43 条 · 罚款区间](条文补录001.lean#L219) · [第 44 条 · 罚款区间](条文补录001.lean#L232) · [第 45 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 46 条 · 何时开始施行](条文补录14401.lean#L42) |
| [肇庆市扬尘污染防治条例](原文/肇庆市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L178) · [第 7 条 · 义务](行为规范001.lean#L182) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 10 条 · 义务](行为规范001.lean#L186) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 12 条 · 层级履行核对](条文补录4701.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L190) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 15 条 · 义务](行为规范001.lean#L194) · [第 16 条 · 义务](行为规范001.lean#L198) · [第 17 条 · 义务](行为规范001.lean#L202) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 19 条 · 分项义务](条文补录301.lean#L241) · [第 20 条 · 义务](行为规范001.lean#L206) · [第 21 条 · 义务](行为规范001.lean#L210) · [第 22 条 · 条件义务](条文补录401.lean#L275) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L144) · [26](肇庆市扬尘污染防治条例.lean#L11) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 29 条 · 分句条件义务](条文补录601.lean#L157) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 31 条 · 组织实施主体](条文补录2201.lean#L38) · [第 32 条 · 罚款区间](数值规则.lean#L98) · [第 33 条 · 罚款区间](条文补录001.lean#L245) · [第 34 条 · 罚款区间](条文补录001.lean#L258) · [第 35 条 · 罚款区间](条文补录001.lean#L272) · [第 36 条 · 罚款区间](条文补录001.lean#L285) · [第 37 条 · 罚款区间](条文补录001.lean#L298) · [第 38 条 · 罚款区间](条文补录001.lean#L311) · [第 39 条 · 罚款区间](条文补录001.lean#L324) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 41 条 · 何时开始施行](条文补录14201.lean#L56) |
| [肇庆市文明行为促进条例](原文/肇庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L260) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L247) · [8](肇庆市文明行为促进条例.lean#L11) · [9](肇庆市文明行为促进条例.lean#L25) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [14](肇庆市文明行为促进条例.lean#L40) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 16 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L221) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L131) · [20](肇庆市文明行为促进条例.lean#L63) · [第 21 条 · 适用语境与禁止行为](条文补录14402.lean#L28) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L209) · [25](肇庆市文明行为促进条例.lean#L93) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 28 条 · 鼓励事项](条文补录1501.lean#L236) · [第 29 条 · 鼓励事项](条文补录1501.lean#L250) · [第 30 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 32 条 · 义务](行为规范001.lean#L225) · [第 33 条 · 并列三项任务](条文补录1101.lean#L260) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 36 条 · 加强工作](条文补录1701.lean#L90) · [第 37 条 · 义务](行为规范001.lean#L229) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 44 条 · 何时开始施行](条文补录001.lean#L337) |
| [肇庆市星湖风景名胜区七星岩景区保护管理条例](原文/肇庆市星湖风景名胜区七星岩景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 公告发布主体](条文补录2201.lean#L51) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L236) · [第 5 条 · 分项义务](条文补录301.lean#L276) · [6](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L240) · [8](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L24) · [第 9 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 10 条 · 规划方案核对](条文补录1401.lean#L91) · [第 11 条 · 并列原则核对](条文补录1401.lean#L104) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 规划方案核对](条文补录1401.lean#L117) · [14](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L244) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 17 条 · 义务](行为规范001.lean#L248) · [第 18 条 · 加强工作](条文补录1701.lean#L103) · [第 19 条 · 义务](行为规范001.lean#L252) · [第 20 条 · 加强工作](条文补录1701.lean#L116) · [第 21 条 · 会同分工核对](条文补录4401.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L256) · [第 23 条 · 义务](行为规范001.lean#L260) · [第 24 条 · 加强工作](条文补录1701.lean#L129) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 直接负责事项](条文补录801.lean#L146) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 28 条 · 义务](行为规范001.lean#L264) · [29](肇庆市星湖风景名胜区七星岩景区保护管理条例.lean#L50) · [第 30 条 · 义务](行为规范001.lean#L268) · [第 31 条 · 责任转致核对](条文补录3301.lean#L82) · [第 32 条 · 罚款区间](条文补录001.lean#L350) · [第 33 条 · 罚款区间](条文补录001.lean#L363) · [第 34 条 · 罚款区间](数值规则.lean#L111) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 36 条 · 何时开始施行](条文补录001.lean#L376) |
| [肇庆市暴雨灾害防御条例](原文/肇庆市暴雨灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6) | 49 | [1](肇庆市暴雨灾害防御条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L156) · [5](肇庆市暴雨灾害防御条例.lean#L23) · [6](肇庆市暴雨灾害防御条例.lean#L35) · [第 7 条 · 义务](行为规范001.lean#L275) · [第 8 条 · 义务](行为规范001.lean#L279) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 10 条 · 办理程度核对](条文补录2501.lean#L52) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 组织活动](条文补录1701.lean#L142) · [第 13 条 · 义务](行为规范001.lean#L283) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 15 条 · 及时办理](条文补录1201.lean#L182) · [第 16 条 · 会同办理](条文补录1201.lean#L195) · [第 17 条 · 加强工作](条文补录1701.lean#L155) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 20 条 · 层级履行核对](条文补录4701.lean#L133) · [第 21 条 · 并列两项任务](条文补录1101.lean#L273) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 24 条 · 并列两项任务](条文补录1101.lean#L286) · [第 25 条 · 并列两项任务](条文补录1101.lean#L299) · [第 26 条 · 层级履行核对](条文补录4701.lean#L148) · [第 27 条 · 普遍禁止](条文补录701.lean#L131) · [第 28 条 · 并列三项任务](条文补录1101.lean#L312) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 30 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 33 条 · 阶段义务](条文补录501.lean#L67) · [第 34 条 · 条件义务](条文补录401.lean#L288) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 36 条 · 立即办理](条文补录1201.lean#L208) · [第 37 条 · 及时办理](条文补录1201.lean#L221) · [第 38 条 · 义务](行为规范001.lean#L287) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 阶段义务](条文补录501.lean#L93) · [第 41 条 · 推动职责核对](条文补录2801.lean#L169) · [第 42 条 · 为字限定与同案行为核对](条文补录8101.lean#L41) · [第 43 条 · 层级履行核对](条文补录4701.lean#L163) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 45 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [46](肇庆市暴雨灾害防御条例.lean#L49) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 48 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 49 条 · 何时开始施行](条文补录001.lean#L389) |
| [肇庆市供电设施建设与保护条例](原文/肇庆市供电设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L57) · [第 7 条 · 条件义务](条文补录401.lean#L41) · [第 8 条 · 组织实施主体](条文补录2201.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 并列义务](条文补录401.lean#L54) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 15 条 · 工作日数余量](条文补录001.lean#L14) · [第 16 条 · 期限余量](数值规则.lean#L26) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 18 条 · 条件权利行使](条文补录901.lean#L12) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 周期办理](条文补录1201.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L61) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 同版引条前件](条文补录10201.lean#L12) · [第 26 条 · 责任转致核对](条文补录3301.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L30) |
| [肇庆市历史文化名城保护条例](原文/肇庆市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L66) · [第 5 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L129) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 8 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 并列义务](条文补录401.lean#L223) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 条件许可行为](条文补录901.lean#L38) · [第 18 条 · 并列原则核对](条文补录1401.lean#L39) · [第 19 条 · 主体许可行为](条文补录901.lean#L51) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 21 条 · 义务](行为规范001.lean#L133) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 25 条 · 义务](行为规范001.lean#L137) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 何时开始施行](条文补录001.lean#L155) |
| [肇庆市燃气管理条例](原文/肇庆市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 原则适用核对](条文补录3801.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 条件义务](条文补录401.lean#L301) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 义务](行为规范001.lean#L298) · [第 10 条 · 并列三项任务](条文补录1101.lean#L325) · [第 11 条 · 日数余量](条文补录001.lean#L402) · [第 12 条 · 并列义务](条文补录401.lean#L314) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 逐年办理](条文补录1201.lean#L234) · [第 16 条 · 规划方案核对](条文补录1401.lean#L130) · [第 17 条 · 日数余量](条文补录001.lean#L416) · [第 18 条 · 工作日数余量](条文补录001.lean#L432) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L302) · [第 21 条 · 分项义务](条文补录301.lean#L318) · [第 22 条 · 提前量](条文补录101.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L306) · [第 24 条 · 义务](行为规范001.lean#L310) · [第 25 条 · 阶段义务](条文补录501.lean#L106) · [第 26 条 · 义务](行为规范001.lean#L314) · [第 27 条 · 任一情形](条文补录001.lean#L446) · [第 28 条 · 义务](行为规范001.lean#L318) · [第 29 条 · 条件义务](条文补录401.lean#L327) · [第 30 条 · 分项义务](条文补录301.lean#L338) · [第 31 条 · 办理程度核对](条文补录2501.lean#L65) · [第 32 条 · 分项禁止](条文补录301.lean#L358) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 34 条 · 分项禁止](条文补录301.lean#L385) · [第 35 条 · 分项义务](条文补录301.lean#L408) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 37 条 · 标准规范核对](条文补录1401.lean#L143) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 39 条 · 并列三项任务](条文补录1101.lean#L338) · [第 40 条 · 组织开展活动](条文补录1701.lean#L168) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 44 条 · 政策表述与资格](条文补录1901.lean#L237) · [第 45 条 · 清单义务适用](条文补录2001.lean#L41) · [第 46 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 47 条 · 并列义务](条文补录401.lean#L340) · [第 48 条 · 阶段义务](条文补录501.lean#L119) · [第 49 条 · 罚款区间](条文补录001.lean#L462) · [第 50 条 · 罚款区间](条文补录001.lean#L475) · [第 51 条 · 罚款区间](条文补录001.lean#L488) · [第 52 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [54](施行日期.lean#L1) |
| [肇庆市端砚石资源保护条例](原文/肇庆市端砚石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L216) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 14 条 · 义务](行为规范001.lean#L39) · [第 15 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 按项核对明列禁止](条文补录9301.lean#L233) · [第 18 条 · 列举前两项禁止核对](条文补录6101.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 23 条 · 何时开始施行](条文补录14201.lean#L70) |
| [肇庆古城墙保护条例](原文/肇庆古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830c6547454) | 待核 | [原文第 40 行](原文/肇庆古城墙保护条例.md?plain=1#L40) · [节选 · 行为要求](条文节选.lean#L8) |
