# 萍乡市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 399 / 399 个可计条号，其中 387 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [萍乡市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad)

索引公布日 2019-04-15，施行日 2019-07-01。

> 第二条　本条例适用于本市城市规划区和县级以上人民政府划定并公布实施城市管理的区域。

[第 2 条 · 条例地域范围 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例地域范围。本市城市规划区适用，其他区域须由县级以上政府划定并公布实施城市管理 -/
def ordinanceApplies (cityPlanningArea eligibleGovernment designated published : Bool) : Bool := cityPlanningArea || (eligibleGovernment && designated && published)
theorem ordinanceAppliesPositive : ordinanceApplies false true true true = true := by decide
example : ordinanceApplies false true true true = true := by decide
example : ordinanceApplies false true true false = false := by decide
```

</details>

> 第三条　城市市容和环境卫生管理遵循以人为本、政府主导、属地管理、公众参与的原则。

[第 3 条 · 政府与公众原则 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府与公众原则。城市市容和环境卫生管理遵循政府主导及公众参与原则 -/
def managementPrinciples (governmentLeads publicParticipates : Bool) : Bool := governmentLeads && publicParticipates
theorem managementPrinciplesPositive : managementPrinciples true true = true := by decide
example : managementPrinciples true true = true := by decide
example : managementPrinciples true false = false := by decide
```

</details>

> 第十六条　临街商铺经营者不得超出其经营场地建（构）筑物外墙进行店外经营、作业或者堆放、晾晒物品，不得在城市道路路缘处设置接坡，不得在人行道上设置地锁、水泥墩、栅栏等障碍物。

[第 16 条 · 临街店铺的店外经营 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街店铺的店外经营。临街商铺经营者不得超出经营场地建构筑物外墙开展经营 -/
def outsideTradeForbidden (streetfrontOperator beyondOuterWall conductsTrade : Bool) : Bool := streetfrontOperator && beyondOuterWall && conductsTrade
theorem outsideTradeForbiddenPositive : outsideTradeForbidden true true true = true := by decide
example : outsideTradeForbidden true true true = true := by decide
example : outsideTradeForbidden true false true = false := by decide
```

</details>

> 第四十八条　拒绝履行行政处罚决定或者一年以内受到同类行政处罚三次以上的，其违法信息应当纳入行业监管体系和社会信用体系，但是适用简易程序作出的行政处罚除外。

[第 48 条 · 违法信息纳入监管及信用体系 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法信息纳入监管及信用体系。拒绝履行行政处罚决定或一年内受到同类行政处罚至少三次时纳入，简易程序处罚除外 -/
def recordViolation (refused simplified : Bool) (sameTypeWithinYear : Nat) : Bool :=
  !simplified && (refused || decide (3 ≤ sameTypeWithinYear))
theorem threePenaltiesReachThreshold : recordViolation false false 3 = true := by decide
example : recordViolation false false 2 = false := by decide
example : recordViolation true false 0 = true := by decide
example : recordViolation true true 3 = false := by decide
```

</details>

> 第五十条　本条例中下列用语的含义:
> （一）城市公共场地，是指城市道路主次干道两侧、城市水域、人行天桥、地下通道、影剧院、体育场（馆）、公园、广场、车站、公共绿地、人防工程、城市空闲地等供公众从事社会活动的各类室外场所。
> （二）城市公共设施，是指设置在城市道路和城市公共场地的交通、电力、通讯、邮政、消防、公益、环卫、生活服务、文体休闲等设施。
> （三）海绵城市设施，是指为了落实海绵城市建设理念，在城市公共场地设置的具有对雨水的吸纳、渗蓄和缓释作用，能有效控制雨水径流，实现自然积存、自然渗透和自然净化的透水路面、下沉式绿地、蓄水池、植草沟、生物滞留设备、雨水罐、混凝土水池、绿化屋面、雨水湿地等设施。
> （四）市容和环境卫生专项规划，是指环境卫生设施专项规划、停车设施设置专项规划、户外广告设施专项规划、城市照明专项规划、城市绿地专项规划、排水专项规划、地下综合管廊专项规划等。

[第 50 条 · 第一项的公园实例 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的公园实例。供公众从事社会活动的室外公园归入城市公共场地 -/
def parkPublicSite (isPark outdoors publicSocialUse : Bool) : Bool := isPark && outdoors && publicSocialUse
theorem parkPublicSitePositive : parkPublicSite true true true = true := by decide
example : parkPublicSite true true true = true := by decide
example : parkPublicSite true true false = false := by decide
```

</details>

> 第五十一条　本条例自2019年7月1日起施行。
> — 2 —
> — 3 —

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](萍乡市城市市容和环境卫生管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以 YYYYMMDD 自然数表示有效公历日期，施行起点为2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def afterCommencement (date : Nat) : Bool := decide (20190701 ≤ date)
theorem commencementBoundary :
    afterCommencement 20190701 = true ∧ afterCommencement 20190630 = false := by decide
example : afterCommencement 20190701 = true := by decide
example : afterCommencement 20190630 = false := by decide
```

</details>

### [萍乡市山口岩水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0)

索引公布日 2024-10-09，施行日 2025-01-01。

> 第二条　山口岩水库饮用水水源（以下简称饮用水水源）的保护及其相关管理活动，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](萍乡市山口岩水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本条例适用于山口岩水库饮用水水源保护及其相关管理活动。 -/
def reservoirSourceScope (isReservoirSource protection relatedManagement : Bool) : Bool :=
  isReservoirSource && (protection || relatedManagement)

theorem reservoirManagementCovered : reservoirSourceScope true false true = true := by decide

example : reservoirSourceScope true true false = true := by decide
example : reservoirSourceScope false true true = false := by decide
```

</details>

> 第十二条　运输危险化学品的车辆未依法经公安机关批准，不得进入饮用水水源一级保护区、二级保护区，以及穿越水库的公路。

[第 12 条 · 危险化学品车辆进入所列区域的条件 · 查看 Lean 形式化](萍乡市山口岩水库饮用水水源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险化学品车辆进入所列区域的条件。未经公安机关依法批准，不得进入一二级水源保护区或穿越水库的公路 -/
def hazardousTransportEntryProhibited (carriesHazardousChemicals firstProtectionZone secondProtectionZone reservoirCrossingRoad policeApproval : Bool) : Bool :=
  carriesHazardousChemicals && (firstProtectionZone || secondProtectionZone || reservoirCrossingRoad) && !policeApproval

theorem hazardousTransportEntryProhibitedBoundary :
    hazardousTransportEntryProhibited true true true true false = true ∧ hazardousTransportEntryProhibited true true true true true = false := by decide

example : hazardousTransportEntryProhibited true true true true false = true := by decide
example : hazardousTransportEntryProhibited true true true true true = false := by decide
```

</details>

### [萍乡市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480)

索引公布日 2020-07-31，施行日 2020-09-01。

> 第二十条　市、县（区）人民政府有关部门和单位应当按照各自职责范围开展文明行为促进活动：
> （一）网信主管部门应当加强网络空间管理，净化网络环境，倡导文明上网，推动网络文明建设;
> （二）
> 公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，开展法治教育，宣传文明行为，维护社会和谐稳定；
> （三）公安交通管理部门应当加强道路交通法律、法规和安全知识宣传教育，引导文明出行;
> （四）城市管理部门应当加强对破坏市容、环境卫生不文明行为的监管，依法查处违法行为;
> （五）交通运输主管部门应当加强对公共汽车、出租车，共享汽车、共享单车等公共交通工具运营单位的监督管理，宣传文明行为和职业道德，提升文明服务水平;
> （六）农业农村主管部门应当积极组织推进农村环境治理，培育文明乡风，提升农民精神面貌，建设美丽宜居乡村;
> （七）商务、文化广电新闻旅游、市场监督管理等部门应当将文明服务纳入行业服务标准，督促指导有关单位开展具有行业特色的文明行为促进活动;
> （八）教育主管部门应当将文明行为教育纳入教育教学内容，制定校园文明行为规范，促进学生养成文明行为习惯。

[第 20 条 · 第八项的教育主管部门职责 · 查看 Lean 形式化](萍乡市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项的教育主管部门职责。教育主管部门应将文明行为教育纳入教育教学内容并制定校园文明行为规范 -/
def educationDutiesSatisfied (educationAuthority includedInTeaching campusRulesAdopted : Prop) :
    Prop :=
  educationAuthority → includedInTeaching ∧ campusRulesAdopted

theorem campusRulesAloneInsufficient {educationAuthority includedInTeaching
    campusRulesAdopted : Prop} (authority : educationAuthority)
    (omitted : ¬ includedInTeaching) :
    ¬ educationDutiesSatisfied educationAuthority includedInTeaching campusRulesAdopted :=
  fun satisfied => omitted (satisfied authority).1

example : educationDutiesSatisfied True True True := by
  unfold educationDutiesSatisfied
  decide

example : ¬ educationDutiesSatisfied True False True := by
  unfold educationDutiesSatisfied
  decide
```

</details>

> 第二十二条　旅游、银行、邮政、通信、医疗卫生、公共交通等窗口服务行业，应当制定并公示本行业文明行为规范，以及相应的文明行为规范引导措施，树立窗口文明形象，打造文明服务品牌。

[第 22 条 · 窗口服务行业的规范及引导措施 · 查看 Lean 形式化](萍乡市文明行为促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窗口服务行业的规范及引导措施。窗口服务行业应制定并公示文明行为规范及相应引导措施 -/
def windowServiceDutiesSatisfied (windowService rulesMade rulesPublished
    guidanceMade guidancePublished : Prop) : Prop :=
  windowService → rulesMade ∧ rulesPublished ∧ guidanceMade ∧ guidancePublished

theorem unpublishedGuidanceMeansDutyUnmet {windowService rulesMade rulesPublished
    guidanceMade guidancePublished : Prop} (covered : windowService)
    (omitted : ¬ guidancePublished) :
    ¬ windowServiceDutiesSatisfied windowService rulesMade rulesPublished
      guidanceMade guidancePublished :=
  fun satisfied => omitted (satisfied covered).2.2.2

example : windowServiceDutiesSatisfied True True True True True := by
  unfold windowServiceDutiesSatisfied
  decide

example : ¬ windowServiceDutiesSatisfied True True True True False := by
  unfold windowServiceDutiesSatisfied
  decide
```

</details>

### [萍乡市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150)

索引公布日 2021-06-09，施行日 2021-09-01。

> 第一条　为了加强烟花爆竹燃放管理，保护环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 环境保护立法目的 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境保护立法目的。以燃放管理和环境保护为本条目的的一个方面 -/
def environmentalAim (regulatesDischarge protectsEnvironment : Bool) : Bool := regulatesDischarge && protectsEnvironment
theorem environmentalAimPositive : environmentalAim true true = true := by decide
example : environmentalAim true true = true := by decide
example : environmentalAim true false = false := by decide
```

</details>

> 第六条　鼓励研发低污染、低噪音、无人身危害的新型烟花爆竹产品，倡导使用安全、环保的烟花爆竹替代产品。

[第 6 条 · 第二分句的倡导事项 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二分句的倡导事项。倡导兼具安全及环保属性的替代产品 -/
def recommendedAlternative (isAlternative safe ecoFriendly : Bool) : Bool := isAlternative && safe && ecoFriendly
theorem recommendedAlternativePositive : recommendedAlternative true true true = true := by decide
example : recommendedAlternative true true true = true := by decide
example : recommendedAlternative true true false = false := by decide
```

</details>

> 第七条　市人民政府应当依法确定禁止燃放烟花爆竹的区域并向社会公布。县（区）人民政府应当根据本辖区的实际情况依法确定禁止或者限制燃放烟花爆竹的时间、区域和种类，并向社会公布。

[第 7 条 · 市级决定及公告程序 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级决定及公告程序。市政府依法确定禁放区域后应向社会公布 -/
def cityPublicationRequired (cityGovernment lawfullyDesignated : Bool) : Bool := cityGovernment && lawfullyDesignated
theorem cityPublicationRequiredPositive : cityPublicationRequired true true = true := by decide
example : cityPublicationRequired true true = true := by decide
example : cityPublicationRequired false true = false := by decide
```

</details>

> 第八条　下列场所禁止燃放烟花爆竹：
> （一）火车站、汽车站等交通枢纽以及铁路线路安全保护区内；
> （二）超市、商场、集贸市场、公共文化体育场所、公共娱乐场所等人员密集场所；
> （三）国家机关、医疗机构、幼儿园、学校、儿童福利院、敬（养）老院；
> （四）山林、草甸等重点防火区，自然保护地，饮用水水源一级保护区；
> （五）加油（气）站、瓶装液化石油气供应站（点）、煤气站及粮、油、棉、麻等易燃易爆物品生产、销售、储存、使用场所以及输气管道安全保护区范围，工厂、矿山内严禁烟火的场所；
> （六）文物保护、保存单位，军事、输变电设施安全保护区内和架空电力、通讯设施及其线路附近；
> （七）市、县（区）人民政府规定禁止燃放烟花爆竹的其他场所。

[第 8 条 · 第二项的集贸市场 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的集贸市场。集贸市场属于禁止燃放场所 -/
def marketDischargeProhibited (isMarket isDischarge : Bool) : Bool := isMarket && isDischarge
theorem marketDischargeProhibitedPositive : marketDischargeProhibited true true = true := by decide
example : marketDischargeProhibited true true = true := by decide
example : marketDischargeProhibited false true = false := by decide
```

</details>

> 第九条　重污染天气期间，本市行政区全域禁止燃放烟花爆竹。重污染天气预警信息和禁止燃放烟花爆竹的公告由市人民政府依法向社会发布。

[第 9 条 · 第二句的公告主体及对象 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的公告主体及对象。市政府依法向社会发布重污染天气预警及禁放公告 -/
def pollutionPublicationComplete (cityGovernment warningPublished noticePublished : Bool) : Bool := cityGovernment && warningPublished && noticePublished
theorem pollutionPublicationCompletePositive : pollutionPublicationComplete true true true = true := by decide
example : pollutionPublicationComplete true true true = true := by decide
example : pollutionPublicationComplete true true false = false := by decide
```

</details>

> 第十三条　公安机关等部门及其工作人员在烟花爆竹燃放管理工作中有滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 13 条 · 处分对象 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分对象。有列举的履职过错且人员承担直接责任时依法处分 -/
def directDiscipline (abuse neglect favoritism directlyResponsible : Bool) : Bool := (abuse || neglect || favoritism) && directlyResponsible
theorem directDisciplinePositive : directDiscipline false true false true = true := by decide
example : directDiscipline false true false true = true := by decide
example : directDiscipline false true false false = false := by decide
```

</details>

> 第十六条　萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构，按照本条例规定履行县级人民政府烟花爆竹燃放管理工作的职责。

[第 16 条 · 办法规定的职责机关 · 查看 Lean 形式化](萍乡市烟花爆竹燃放管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办法规定的职责机关。两个指定管理机构均按条例履行县级政府的管理职责 -/
def countyDutiesApply (developmentZoneAuthority scenicAreaAuthority : Bool) : Bool := developmentZoneAuthority || scenicAreaAuthority
theorem countyDutiesApplyPositive : countyDutiesApply false true = true := by decide
example : countyDutiesApply false true = true := by decide
example : countyDutiesApply false false = false := by decide
```

</details>

### [萍乡市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413)

索引公布日 2020-05-26，施行日 2020-05-26。

> 第十七条　燃气经营者应当遵守下列规定：
> 1.  建立并实施安全管理制度；
> 2.  建立健全燃气用户服务档案，对燃气用户的燃气设施定期进行安全检查，按照国家有关燃气服务标准向用户提供服务，在服务营业场所公告业务流程、服务承诺、服务项目、收费标准和服务热线等信息;
> 3.  建立健全燃气质量检测制度，供气质量符合国家标准;
> 4.  不得倒卖、抵押、出租、出借、转让、涂改燃气经营许可证;
> 5.  不得向未取得燃气经营许可证的经营者提供用于经营的燃气;
> 6.  不得强制用户购买其指定的产品或者接受其提供的服务;
> 7.  法律、法规作出的其他规定。

[第 17 条 · 服务与许可管理 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务与许可管理。燃气经营者维护用户服务档案，公开服务信息，为用户按服务标准提供服务，并不得强制购买产品或接受服务。 -/
def operatorServiceCompliance
    (keepsRecords meetsStandards postsInformation forcesProduct forcesService : Bool) : Bool :=
  keepsRecords && meetsStandards && postsInformation && !forcesProduct && !forcesService

theorem forcedServiceViolatesOperatorDuty :
    operatorServiceCompliance true true true false true = false := by decide

example : operatorServiceCompliance true true true false false = true := by decide
example : operatorServiceCompliance true true false false false = false := by decide
```

</details>

> 第十九条　瓶装液化石油气经营者除遵守本条例第十七条规定外，还应当遵守下列规定：
> 1.  建立气瓶管理台账制度，对自有气瓶应当设置权属单位标记，对进出站气瓶实行登记管理;
> 2.  液化石油气充装重量符合国家标准，实行残液计量和退还制度；
> 3.  做好气瓶充装前的检查，按照安全操作规程进行充装，并做好充装记录；不得为未经检验或者检验不合格的气瓶充气；
> 4.  负责气瓶的维护、保养，并按照国家规定将气瓶送检验机构进行检验；
> 5.  不得在不具备安全条件的场所储存燃气；
> 6.  不得超过供应站等级规定的容积存放瓶装燃气;
> 7.  配有符合规定的送气车辆和经培训合格的送气人员；
> 8.  不得超出经营许可规定的范围经营；
> 9.  不得销售违反国家有关气瓶安全监察规定充装的瓶装燃气。

[第 19 条 · 瓶装液化石油气经营范围 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 瓶装液化石油气经营范围。瓶装液化石油气经营者还须在经营许可规定的范围内经营。 -/
def licenseScopeCompliance (meetsArticle17 exceedsPermission : Bool) : Bool :=
  meetsArticle17 && !exceedsPermission

theorem licenseScopeRequiredInAddition :
    licenseScopeCompliance true true = false := by decide

example : licenseScopeCompliance true false = true := by decide
example : licenseScopeCompliance false false = false := by decide
```

</details>

> 第二十一条　车用燃气经营者除遵守本条例第十七条规定外，还应当遵守下列规定：
> 1.  制定安全操作规程，指导用户遵守安全规定；
> 2.  气瓶车或者槽车应当在划定的固定车位内停放，不得超过固定车位核定的容量;
> 3.  定期检验燃气泄漏报警系统，不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等不安全情况下进行加气或者卸气作业;
> 4.  不得向无压力容器使用证或者与压力容器使用证登记信息不一致的汽车储气瓶(罐)加气;
> 5.  不得向机动车储气瓶以外的其他气瓶或者装置加气。

[第 21 条 · 车用燃气经营者的证件核对 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车用燃气经营者的证件核对。车用燃气经营者不得向没有压力容器使用证或与证件登记信息不符的汽车储气瓶加气。 -/
def vehicleCylinderRefuelingBarred (hasUseCertificate registrationMatches : Bool) : Bool :=
  !hasUseCertificate || !registrationMatches

theorem mismatchedRegistrationBarsRefueling :
    vehicleCylinderRefuelingBarred true false = true := by decide

example : vehicleCylinderRefuelingBarred false true = true := by decide
example : vehicleCylinderRefuelingBarred true true = false := by decide
```

</details>

> 第二十三条　管道燃气设施的维修费用按照下列规定承担：
> 1.  居民用户：以计量表的表前阀为界，表前阀前（含表前阀）的由燃气经营者承担，表前阀后的由用户承担；
> 2.  非居民用户：中压管道供气用户以城市燃气中压管道支线阀门为界，自燃气供应厂（站）至支线阀门以前的（含支线阀门）由燃气经营者承担，支线阀门以后的（含调压室、调压器）由用户承担；低压管道供气用户以围墙或者建筑物外缘为界，围墙或者建筑物以内的由用户承担。

[第 23 条 · 管道燃气设施维修费用 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管道燃气设施维修费用。居民及中压非居民用户的界阀及其上游由经营者承担、下游由用户承担；低压非居民用户承担围墙或建筑物以内部分。 -/
inductive RepairParty where
  | operator | user
  deriving DecidableEq

inductive RepairLocation where
  | upstream | valve | downstream | inside | outside

inductive SupplyType where
  | residential | nonResidentialMedium | nonResidentialLow

def repairPayer (supply : SupplyType) (location : RepairLocation) : Option RepairParty :=
  match supply, location with
  | .nonResidentialLow, .inside => some .user
  | .nonResidentialLow, _ => none
  | _, .upstream | _, .valve => some .operator
  | _, .downstream => some .user
  | _, _ => none

theorem mediumPressureBranchValveOperatorPays :
    repairPayer .nonResidentialMedium .valve = some .operator := by decide

example : repairPayer .residential .downstream = some .user := by decide
example : repairPayer .nonResidentialLow .inside = some .user := by decide
example : repairPayer .nonResidentialLow .outside = none := by decide
```

</details>

> 第二十五条　燃气用户应当遵守法律、法规的规定和安全用气规则，不得有下列行为：
> 1.  初装管道燃气用户未经燃气经营者验收合格自行开通点火；
> 2.  使用不合格或者使用年限已届满的燃气燃烧器具、连接管等；
> 3.  将安装有燃气设施的场所改为卧室、浴室等违反安全用气规定的场所；
> 4.  在同一室内同时使用其他燃料；
> 5.  将管道燃气设施砌入墙体或者采取可能影响管道燃气设施安全的其他方式遮盖、隐蔽管道燃气设施；
> 6.  加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、权属标志、钢印、漆色；
> 7.  排放气瓶内燃气、残液；
> 8.  改变燃气用途或者转供燃气；
> 9.  擅自安装、改装、拆除户内燃气设施和燃气计量装置；
> 10. 使用明火检查泄漏。
> 非居民用户应当遵守燃气安全管理制度，操作人员、管理人员应当接受安全生产教育和培训。

[第 25 条 · 燃气用途及转供限制 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气用途及转供限制。燃气用户不得改变燃气用途或者转供燃气。 -/
def prohibitedGasUseChange (changesPurpose resupplies : Bool) : Bool :=
  changesPurpose || resupplies

theorem resupplyProhibited : prohibitedGasUseChange false true = true := by decide

example : prohibitedGasUseChange true false = true := by decide
example : prohibitedGasUseChange false false = false := by decide
```

</details>

> 第三十二条　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
> （一）建设占压地下燃气管道的建筑物、构筑物或者其他设施；
> （二）进行爆破、取土等作业或者动用明火；
> （三）倾倒、排放腐蚀性物质；
> （四）放置易燃易爆危险物品或者种植深根植物；
> （五）其他危及燃气设施安全的活动。

[第 32 条 · 保护范围内的种植限制 · 查看 Lean 形式化](萍乡市燃气管理条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的种植限制。在燃气设施保护范围内禁止种植深根植物。 -/
def deepRootPlantingProhibited (insideProtectionArea plantingDeepRoots : Bool) : Bool :=
  insideProtectionArea && plantingDeepRoots

theorem deepRootPlantingInProtectionAreaProhibited :
    deepRootPlantingProhibited true true = true := by decide

example : deepRootPlantingProhibited true false = false := by decide
example : deepRootPlantingProhibited false true = false := by decide
```

</details>

### [萍乡市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1)

索引公布日 2024-04-08，施行日 2024-05-01。

> 第一条　为了加强爱国卫生工作，改善人居环境，形成文明健康、绿色环保的生活方式，预防和控制疾病，提高人民健康水平，推进健康萍乡建设，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 人居环境与生活方式目标 · 查看 Lean 形式化](萍乡市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人居环境与生活方式目标。改善人居环境及推动文明健康绿色环保生活方式属于条例目的 -/
def livingEnvironmentAim (improvesHabitat promotesGreenHealthyLiving : Bool) : Bool := improvesHabitat && promotesGreenHealthyLiving
theorem livingEnvironmentAimPositive : livingEnvironmentAim true true = true := by decide
example : livingEnvironmentAim true true = true := by decide
example : livingEnvironmentAim false true = false := by decide
```

</details>

> 第五条　市、县（区）人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责组织、协调本行政区域内的爱国卫生工作。其主要职责是：
> （一）宣传贯彻执行有关爱国卫生工作法律、法规、规章和政策；
> （二）制定本行政区域内爱国卫生工作规划、计划和措施；
> （三）组织、协调、指导爱国卫生工作，开展爱国卫生工作监督检查和考核评比；
> （四）组织动员全社会参加爱国卫生活动和开展全民健康教育活动；
> （五）组织实施卫生城镇等创建活动；
> （六）推进城乡环境卫生综合治理；
> （七）组织开展病媒生物预防控制工作；
> （八）完成本级人民政府交办的其他爱国卫生工作。
> 爱卫会由本级人民政府有关部门和其他有关单位组成，实行成员单位分工负责制，各成员单位及其职责由本级人民政府确定。
> 爱卫会办公室设在本级人民政府卫生健康主管部门，应当配备专职人员，负责爱卫会日常事务。

[第 5 条 · 末款办公室的日常事务安排 · 查看 Lean 形式化](萍乡市爱国卫生工作条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款办公室的日常事务安排。办公室设于本级卫生健康主管部门并配备专职人员 -/
def officeStaffing (withinHealthDepartment fullTimePersonnel : Bool) : Bool := withinHealthDepartment && fullTimePersonnel
theorem officeStaffingPositive : officeStaffing true true = true := by decide
example : officeStaffing true true = true := by decide
example : officeStaffing true false = false := by decide
```

</details>

> 第十六条　从事病媒生物预防控制服务的专业机构提供的服务应当符合操作规程，保障人身安全。

[第 16 条 · 专业机构的规范服务和人身保障义务 · 查看 Lean 形式化](萍乡市爱国卫生工作条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业机构的规范服务和人身保障义务。从事病媒生物预防控制服务的专业机构应依规提供服务并保障人身安全 -/
def vectorControlServiceCompliance (professionalProvider vectorControlService followsApplicableRules protectsPersonalSafety : Bool) : Bool :=
  professionalProvider && vectorControlService && followsApplicableRules && protectsPersonalSafety

theorem vectorControlServiceComplianceBoundary :
    vectorControlServiceCompliance true true true true = true ∧ vectorControlServiceCompliance true true true false = false := by decide

example : vectorControlServiceCompliance true true true true = true := by decide
example : vectorControlServiceCompliance true true true false = false := by decide
```

</details>

### [萍乡市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b)

索引公布日 2022-10-13，施行日 2023-01-01。

> 第七条　电动车经公安机关交通管理部门登记并取得号牌或者临时通行标志后，方可上道路行驶。
> 对已取得临时通行标志的电动车上道路行驶设置过渡期，过渡期截止2024年12月31日，期满后不得上道路行驶。

[第 7 条 · 第一、二款的登记凭证和过渡期 · 查看 Lean 形式化](萍乡市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款的登记凭证和过渡期。按有效日的年月日整数检验登记、号牌或临时标志及过渡期截止日 -/
def roadCredentialCondition (registered plate temporaryMark : Prop) (day : Nat) : Prop :=
  registered ∧ (plate ∨ (temporaryMark ∧ day ≤ 20241231))

theorem temporaryOnlyRequiresTransition {day : Nat}
    (h : roadCredentialCondition True False True day) : day ≤ 20241231 := by
  rcases h.2 with absent | temporary
  · exact False.elim absent
  · exact temporary.2

example : roadCredentialCondition True False True 20241231 := by
  unfold roadCredentialCondition
  decide

example : ¬ roadCredentialCondition True False True 20250101 := by
  unfold roadCredentialCondition
  decide
```

</details>

> 第十四条　取得临时通行标志的电动车上道路行驶，除遵守本条例第十三条规定外，还应当遵守相关法律、法规、规章的规定。

[第 14 条 · 持临时通行标志的电动车上道路行驶 · 查看 Lean 形式化](萍乡市电动车管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持临时通行标志的电动车上道路行驶。本条同时要求遵守本条例第十三条和相关法律、法规、规章；适用性与已确认的遵守情况分别输入。 -/
def satisfiesArticle14
    (hasTemporarySign onRoad compliesWithArticle13 compliesWithOtherRules : Bool) : Bool :=
  !(hasTemporarySign && onRoad) || (compliesWithArticle13 && compliesWithOtherRules)

theorem temporarySignRoadUseRequiresBoth (article13 otherRules : Bool) :
    satisfiesArticle14 true true article13 otherRules = (article13 && otherRules) := by
  rfl

example : satisfiesArticle14 true true true true = true := by decide
example : satisfiesArticle14 true true true false = false := by decide
example : satisfiesArticle14 true true false true = false := by decide
example : satisfiesArticle14 false true false false = true := by decide
example : satisfiesArticle14 true false false false = true := by decide
```

</details>

> 第十七条　公安机关交通管理部门根据道路和交通流量的具体情况，可以对电动车实行限制通行、禁止通行等措施。遇有大型群众性活动、大范围施工等情况，需要采取限制交通的措施，或者作出与公众的道路交通活动直接有关的决定，应当提前向社会公告。

[第 17 条 · 第二句的提前公告 · 查看 Lean 形式化](萍乡市电动车管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的提前公告。大型活动或大范围施工等情形下需要限制交通，或者作出直接涉及公众道路交通活动的决定时，要求提前向社会公告 -/
def advanceNoticeRequired (eventOrWorksContext restrictionNeeded directPublicDecision : Prop) :
    Prop :=
  (eventOrWorksContext ∧ restrictionNeeded) ∨ directPublicDecision

theorem directPublicDecisionRequiresNotice {eventOrWorksContext restrictionNeeded
    directPublicDecision : Prop} (h : directPublicDecision) :
    advanceNoticeRequired eventOrWorksContext restrictionNeeded directPublicDecision :=
  Or.inr h

example : advanceNoticeRequired True True False := by
  unfold advanceNoticeRequired
  decide

example : ¬ advanceNoticeRequired True False False := by
  unfold advanceNoticeRequired
  decide
```

</details>

> 第二十条　电动车应当按照规定有序停放，不得妨碍其他车辆和行人通行。禁止在下列区域停放电动车：
> （一）疏散通道、安全出口、消防通道等专用通道；
> （二）机动车道、非机动车道、盲道、人行道的禁止停放区域；
> （三）建筑物公共门厅、共用走道、楼梯间、楼道等共用部位；
> （四）其他公共场所划定的禁止停放区域。
> 禁止电动车进入载人电梯。
> 公安机关交通管理部门和城市管理部门根据各自职责，应当在道路上合理设置电动车临时停放点。

[第 20 条 · 第一款的停放条件 · 查看 Lean 形式化](萍乡市电动车管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的停放条件。电动车须按规定有序停放，且不得妨碍车辆、行人通行或停放于明列禁停区域 -/
def parkingCondition (orderly obstructsVehicle obstructsPedestrian prohibitedArea : Prop) :
    Prop :=
  orderly ∧ ¬ obstructsVehicle ∧ ¬ obstructsPedestrian ∧ ¬ prohibitedArea

theorem pedestrianObstructionInvalidatesParking {orderly obstructsVehicle
    obstructsPedestrian prohibitedArea : Prop} (h : obstructsPedestrian) :
    ¬ parkingCondition orderly obstructsVehicle obstructsPedestrian prohibitedArea :=
  fun compliant => compliant.2.2.1 h

example : parkingCondition True False False False := by
  unfold parkingCondition
  decide

example : ¬ parkingCondition True False False True := by
  unfold parkingCondition
  decide
```

</details>

### [萍乡市立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。

[第 2 条 · 地方立法活动适用范围 · 查看 Lean 形式化](萍乡市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法活动适用范围。市人大或其常委会开展制定、修改、废止、解释地方性法规或者其他相关立法活动，适用本条例。 -/
inductive LegislativeBody where
  | congress | standingCommittee | other

inductive LegislativeActivity where
  | enactment | amendment | repeal | interpretation | related | unrelated

def legislativeScope (body : LegislativeBody) (activity : LegislativeActivity) : Bool :=
  match body, activity with
  | .other, _ => false
  | _, .unrelated => false
  | _, _ => true

theorem standingCommitteeInterpretationCovered :
    legislativeScope .standingCommittee .interpretation = true := by decide

example : legislativeScope .congress .repeal = true := by decide
example : legislativeScope .other .enactment = false := by decide
```

</details>

> 第四十一条　各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后，分送法制委员会、有关专门委员会或者常务委员会有关工作机构，并根据需要，印发常务委员会会议。

[第 41 条 · 意见和资料的整理、分送及印发 · 查看 Lean 形式化](萍乡市立法条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 意见和资料的整理、分送及印发。法制工作机构收集整理意见及有关资料后，向条文指定机构分送，并按需要印发常委会会议。 -/
def materialsDistribution (organized selectedRecipient meetingNeedsCopies : Bool) : Bool × Bool :=
  (organized && selectedRecipient, organized && meetingNeedsCopies)

theorem organizedMaterialsCirculatedWhenNeeded :
    materialsDistribution true true true = (true, true) := by decide

example : materialsDistribution true true false = (true, false) := by decide
example : materialsDistribution false true true = (false, false) := by decide
```

</details>

> 第六十条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 60 条 · 地方性法规解释效力 · 查看 Lean 形式化](萍乡市立法条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释效力。市人大常委会的地方性法规解释，与地方性法规具有同等效力。 -/
def equalForceUnderArticle60 (byStandingCommittee localRegulationInterpretation : Bool) : Bool :=
  byStandingCommittee && localRegulationInterpretation

theorem standingCommitteeInterpretationEqualForce :
    equalForceUnderArticle60 true true = true := by decide

example : equalForceUnderArticle60 true true = true := by decide
example : equalForceUnderArticle60 false true = false := by decide
```

</details>

> 第六十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定、修改和废止该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 62 条 · 未获表决通过的法规案重新提出 · 查看 Lean 形式化](萍乡市立法条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获表决通过的法规案重新提出。交付全体会议表决未获通过且提案人认为必须制定、修改或废止的法规案，可依法定程序重新提出，由主席团或主任会议决定是否列入议程。 -/
def resubmittedBillOnAgenda
    (rejectedByPlenary proponentFindsNecessary followedProcedure agendaApproved : Bool) : Bool :=
  rejectedByPlenary && proponentFindsNecessary && followedProcedure && agendaApproved

theorem resubmissionRequiresAgendaDecision :
    resubmittedBillOnAgenda true true true false = false := by decide

example : resubmittedBillOnAgenda true true true true = true := by decide
example : resubmittedBillOnAgenda true true false true = false := by decide
```

</details>

### [萍乡市雷电灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c)

索引公布日 2023-08-03，施行日 2023-10-01。

> 第一条　为了加强雷电灾害防御，避免和减轻雷电灾害造成的损失，保障人民群众生命财产和社会公共安全，根据有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 损失控制立法目的 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损失控制立法目的。加强防御以及避免和减轻灾害损失属于条例目的 -/
def lossPreventionAim (strengthensDefense reducesLoss : Bool) : Bool := strengthensDefense && reducesLoss
theorem lossPreventionAimPositive : lossPreventionAim true true = true := by decide
example : lossPreventionAim true true = true := by decide
example : lossPreventionAim true false = false := by decide
```

</details>

> 第三条　雷电灾害防御工作遵循以人为本、科学防御、政府主导、部门联动、社会参与的原则。

[第 3 条 · 政府主导与社会参与原则 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导与社会参与原则。雷电灾害防御包含政府主导和社会参与两项原则 -/
def governancePrinciples (governmentLeads societyParticipates : Bool) : Bool := governmentLeads && societyParticipates
theorem governancePrinciplesPositive : governancePrinciples true true = true := by decide
example : governancePrinciples true true = true := by decide
example : governancePrinciples true false = false := by decide
```

</details>

> 第九条　大型建设工程、重点工程、爆炸和火灾危险场所、有毒有害危险化学品生产和贮存场所、人员密集场所等建设项目，审批部门应当组织开展雷电灾害风险评估。雷电灾害风险评估结论作为建设项目可行性论证和设计的依据。

[第 9 条 · 大型建设项目的审批程序 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型建设项目的审批程序。大型建设工程由审批部门组织风险评估 -/
def largeProjectEvaluation (largeConstruction approvalDepartmentOrganizes : Bool) : Bool := largeConstruction && approvalDepartmentOrganizes
theorem largeProjectEvaluationPositive : largeProjectEvaluation true true = true := by decide
example : largeProjectEvaluation true true = true := by decide
example : largeProjectEvaluation true false = false := by decide
```

</details>

> 第十条　下列建（构）筑物、场所或者设施，应当按照国家技术标准和技术规范安装雷电防护装置：
> （一）《建筑物防雷设计规范》规定的一、二、三类防雷建（构）筑物及其附属设施；
> （二）石油、化工、燃气、烟花爆竹等易燃易爆物品生产或者贮存等场所和设施；
> （三）煤炭、电力生产设施和输配电系统；
> （四）邮电通信、广播电视、金融证券、计算机信息系统等设施；
> （五）体育场馆、影剧院、商场、宾馆、医院、学校、车站、住宅小区等人员密集场所和露天的大型娱乐、游乐设施；
> （六）雷电易发区的矿区、旅游景区的建（构）筑物和生产设施；
> （七）不可移动易遭雷击的文物建筑，易遭雷击的古树名木；
> （八）法律、法规规定应当安装雷电防护装置的其他场所和设施。

[第 10 条 · 第五项的体育场馆 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项的体育场馆。体育场馆应按照国家技术标准和规范安装雷电防护装置 -/
def venueInstallation (sportsVenue installationMeetsNationalRequirements : Bool) : Bool := sportsVenue && installationMeetsNationalRequirements
theorem venueInstallationPositive : venueInstallation true true = true := by decide
example : venueInstallation true true = true := by decide
example : venueInstallation true false = false := by decide
```

</details>

> 第十一条　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
> 新建、改建、扩建建设工程雷电防护装置的设计、施工，可以由取得相应建设、公路、水路、铁路、民航、水利、电力、核电、通信等专业工程设计、施工资质的单位承担。

[第 11 条 · 第一款的同步安排 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的同步安排。新建改建扩建时装置与主体工程同时设计施工并投用 -/
def synchronizedWorks (coveredWorks sameDesignStage sameConstructionStage sameUseStage : Bool) : Bool := coveredWorks && sameDesignStage && sameConstructionStage && sameUseStage
theorem synchronizedWorksPositive : synchronizedWorks true true true true = true := by decide
example : synchronizedWorks true true true true = true := by decide
example : synchronizedWorks true true true false = false := by decide
```

</details>

> 第十二条　气象主管机构负责下列建设工程、场所的雷电防护装置设计审核、竣工验收：
> （一）油库、气库、弹药库、化学品仓库和烟花爆竹、石化等易燃易爆建设工程和场所；
> （二）雷电易发区内的矿区、旅游景点或者投入使用的建（构）筑物、设施等需要单独安装雷电防护装置的场所；
> （三）雷电风险高且没有雷电灾害防御标准规范、需要进行特殊论证的大型项目。
> 未经设计审核或者设计审核不合格的，不得施工；未经竣工验收或者竣工验收不合格的，不得交付使用。

[第 12 条 · 竣工验收后交付的程序 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收后交付的程序。在本条范围内未经合格验收不得交付使用 -/
def deliveryBarred (withinArticle accepted passed : Bool) : Bool := withinArticle && !(accepted && passed)
theorem deliveryBarredPositive : deliveryBarred true true false = true := by decide
example : deliveryBarred true true false = true := by decide
example : deliveryBarred true true true = false := by decide
```

</details>

> 第十六条　已投入使用的雷电防护装置的所有权人或者管理人应当做好雷电防护装置日常维护工作。雷电防护装置存在隐患和故障，应当及时修复，并向具有雷电防护检测资质的单位申请检测。
> 生产、贮存石油、化工、燃气、烟花爆竹等易燃易爆物品场所的雷电防护装置应当每半年检测一次，其他雷电防护装置应当每年检测一次。法律法规另有规定的，从其规定。

[第 16 条 · 第一款的日常维护义务 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的日常维护义务。已投用装置的所有权人或管理人负责日常维护 -/
def maintenanceDuty (inUse owner manager : Bool) : Bool := inUse && (owner || manager)
theorem maintenanceDutyPositive : maintenanceDuty true false true = true := by decide
example : maintenanceDuty true false true = true := by decide
example : maintenanceDuty false true false = false := by decide
```

</details>

> 第十七条　从事雷电防护装置检测的单位，应当依法取得省级气象主管机构颁发的资质证书，并按照资质等级承担相应的雷电防护装置检测工作。
> 从事电力、通信雷电防护装置检测的单位，应当依法取得国务院气象主管机构和国务院电力或者国务院通信主管部门共同颁发的资质证书。

[第 17 条 · 第一款普通检测单位的资格 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款普通检测单位的资格。一般检测单位须有省级气象主管机构资质证书并按等级承担工作 -/
def ordinaryInspectionQualified (provincialCertificate withinCertificateGrade : Bool) : Bool := provincialCertificate && withinCertificateGrade
theorem ordinaryInspectionQualifiedPositive : ordinaryInspectionQualified true true = true := by decide
example : ordinaryInspectionQualified true true = true := by decide
example : ordinaryInspectionQualified true false = false := by decide
```

</details>

> 第二十条　易燃易爆建设工程和场所，雷电易发区内的矿区、旅游景点、文物保护等雷电灾害防御重点单位，应当建立健全雷电灾害防御管理机制，在生产安全事故应急预案中明确雷电灾害防御相关内容，每年组织雷电灾害防御应急演练。

[第 20 条 · 已确认重点单位的年度演练义务 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已确认重点单位的年度演练义务。雷电灾害防御重点单位每年组织应急演练 -/
def annualDrillCompliant (designatedKeyUnit drillHeldThisYear : Bool) : Bool := designatedKeyUnit && drillHeldThisYear
theorem annualDrillCompliantPositive : annualDrillCompliant true true = true := by decide
example : annualDrillCompliant true true = true := by decide
example : annualDrillCompliant true false = false := by decide
```

</details>

> 第二十二条　雷电天气发生时，有关单位应当根据实际情况，按照相应的防御指引或者标准规范，采取以下应急措施：
> （一）发出警示信息；
> （二）组织人员撤离、对留滞人员提供安全的雷电灾害防御避险场所；
> （三）停止作业、切断危险源；
> （四）停止营业、关闭相关区域；
> （五）其他有效的应急措施。

[第 22 条 · 第一项警示信息 · 查看 Lean 形式化](萍乡市雷电灾害防御条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项警示信息。雷电天气时有关单位根据实际情况及适用指引采取措施，包含发出警示信息 -/
def warningRequired (lightningWeather responsibleUnit warningApplicable : Bool) : Bool := lightningWeather && responsibleUnit && warningApplicable
theorem warningRequiredPositive : warningRequired true true true = true := by decide
example : warningRequired true true true = true := by decide
example : warningRequired true true false = false := by decide
```

</details>

### [萍乡市企业科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6)

索引公布日 2025-12-02。

> 第二十四条　本条例自2026年1月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [萍乡市城市市容和环境卫生管理条例](原文/萍乡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](萍乡市城市市容和环境卫生管理条例.lean#L11) · [3](萍乡市城市市容和环境卫生管理条例.lean#L21) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 12 条 · 两项禁止](条文补录601.lean#L14) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [16](萍乡市城市市容和环境卫生管理条例.lean#L31) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 18 条 · 两项禁止](条文补录601.lean#L40) · [第 19 条 · 免费办理](条文补录1201.lean#L13) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 21 条 · 工作日数余量](条文补录001.lean#L14) · [第 22 条 · 禁止行为](条文补录001.lean#L36) · [第 23 条 · 标准规范核对](条文补录1401.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 义务](行为规范001.lean#L20) · [第 26 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 28 条 · 禁止行为](条文补录001.lean#L56) · [第 29 条 · 义务](行为规范001.lean#L24) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 32 条 · 分项义务](条文补录301.lean#L30) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L74) · [第 35 条 · 罚款区间](条文补录001.lean#L89) · [第 36 条 · 罚款区间](条文补录001.lean#L102) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L116) · [第 39 条 · 罚款区间](条文补录001.lean#L129) · [第 40 条 · 罚款区间](条文补录001.lean#L143) · [第 41 条 · 罚款区间](条文补录001.lean#L156) · [第 42 条 · 罚款区间](条文补录001.lean#L171) · [第 43 条 · 罚款区间](条文补录001.lean#L185) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 罚款区间](条文补录001.lean#L198) · [第 46 条 · 罚款区间](条文补录001.lean#L212) · [第 47 条 · 罚款区间](条文补录001.lean#L225) · [48](萍乡市城市市容和环境卫生管理条例.lean#L41) · [第 49 条 · 法律法规转致](条文补录1001.lean#L13) · [50](萍乡市城市市容和环境卫生管理条例.lean#L53) · [51](萍乡市城市市容和环境卫生管理条例.lean#L67) |
| [萍乡市山口岩水库饮用水水源保护条例](原文/萍乡市山口岩水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](萍乡市山口岩水库饮用水水源保护条例.lean#L11) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L70) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L74) · [第 10 条 · 及时办理](条文补录1201.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L78) · [12](萍乡市山口岩水库饮用水水源保护条例.lean#L34) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 分项禁止](条文补录301.lean#L54) · [第 17 条 · 分项禁止](条文补录301.lean#L79) · [第 18 条 · 禁止行为](条文补录001.lean#L251) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 明示途径核对](条文补录2701.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L82) · [第 24 条 · 并列三项任务](条文补录1101.lean#L78) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L24) · [第 27 条 · 罚款区间](条文补录001.lean#L267) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 29 条 · 何时开始施行](条文补录001.lean#L283) |
| [萍乡市文明行为促进条例](原文/萍乡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L99) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L89) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L116) · [第 12 条 · 分项义务](条文补录301.lean#L137) · [第 13 条 · 分项义务](条文补录301.lean#L158) · [第 14 条 · 分项义务](条文补录301.lean#L177) · [第 15 条 · 分项义务](条文补录301.lean#L198) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 17 条 · 办理依据核对](条文补录3801.lean#L26) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [20](萍乡市文明行为促进条例.lean#L11) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L12) · [22](萍乡市文明行为促进条例.lean#L43) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 24 条 · 鼓励事项](条文补录1501.lean#L40) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 27 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 32 条 · 何时开始施行](条文补录001.lean#L296) |
| [萍乡市烟花爆竹燃放管理条例](原文/萍乡市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150) | 17 | [1](萍乡市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L217) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L96) · [第 5 条 · 义务](行为规范001.lean#L100) · [6](萍乡市烟花爆竹燃放管理条例.lean#L21) · [7](萍乡市烟花爆竹燃放管理条例.lean#L31) · [8](萍乡市烟花爆竹燃放管理条例.lean#L41) · [9](萍乡市烟花爆竹燃放管理条例.lean#L58) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 禁止行为](条文补录001.lean#L309) · [第 12 条 · 主体权利行使](条文补录901.lean#L12) · [13](萍乡市烟花爆竹燃放管理条例.lean#L68) · [第 14 条 · 罚款区间](数值规则.lean#L54) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L71) · [16](萍乡市烟花爆竹燃放管理条例.lean#L78) · [第 17 条 · 何时开始施行](条文补录001.lean#L326) |
| [萍乡市燃气管理条例](原文/萍乡市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 周期办理](条文补录1201.lean#L65) · [第 8 条 · 分句条件义务](条文补录601.lean#L53) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 期限余量](数值规则.lean#L67) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 15 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [17](萍乡市燃气管理条例.lean#L11) · [第 18 条 · 提前量](条文补录101.lean#L13) · [19](萍乡市燃气管理条例.lean#L33) · [第 20 条 · 禁止](行为规范001.lean#L107) · [21](萍乡市燃气管理条例.lean#L56) · [第 22 条 · 规定要求核对](条文补录1401.lean#L39) · [23](萍乡市燃气管理条例.lean#L75) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [25](萍乡市燃气管理条例.lean#L107) · [第 26 条 · 分项义务](条文补录301.lean#L233) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 规定要求核对](条文补录1401.lean#L52) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 会同分工核对](条文补录4401.lean#L12) · [32](萍乡市燃气管理条例.lean#L131) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 34 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 35 条 · 阶段义务](条文补录501.lean#L41) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 37 条 · 义务](行为规范001.lean#L111) · [第 38 条 · 义务](行为规范001.lean#L115) · [第 39 条 · 义务](行为规范001.lean#L119) · [第 40 条 · 义务](行为规范001.lean#L123) · [第 41 条 · 阶段义务](条文补录501.lean#L54) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 43 条 · 及时办理](条文补录1201.lean#L78) · [第 44 条 · 罚款区间](条文补录001.lean#L339) · [第 45 条 · 罚款区间](条文补录001.lean#L352) · [第 46 条 · 罚款区间](条文补录001.lean#L369) · [第 47 条 · 罚款区间](条文补录001.lean#L383) · [第 48 条 · 限期指令核对](条文补录2601.lean#L26) · [第 49 条 · 同版引条前件](条文补录10201.lean#L12) · [第 50 条 · 罚款上限](条文补录101.lean#L33) · [第 51 条 · 罚款区间](条文补录001.lean#L404) · [第 52 条 · 罚款区间](条文补录001.lean#L418) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 55 条 · 何时开始施行](条文补录14201.lean#L14) |
| [萍乡市爱国卫生工作条例](原文/萍乡市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1) | 22 | [1](萍乡市爱国卫生工作条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L252) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L130) · [5](萍乡市爱国卫生工作条例.lean#L21) · [第 6 条 · 并列四项任务](条文补录1101.lean#L104) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L134) · [第 11 条 · 办理程度核对](条文补录2501.lean#L13) · [第 12 条 · 并列三项任务](条文补录1101.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L138) · [第 14 条 · 义务](行为规范001.lean#L142) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L51) · [16](萍乡市爱国卫生工作条例.lean#L51) · [第 17 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 18 条 · 罚款区间](数值规则.lean#L81) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 21 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 22 条 · 何时开始施行](条文补录001.lean#L431) |
| [萍乡市电动车管理条例](原文/萍乡市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L149) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 并列行为核对](条文补录2301.lean#L40) · [第 6 条 · 禁止行为](条文补录001.lean#L444) · [7](萍乡市电动车管理条例.lean#L11) · [第 8 条 · 日数余量](条文补录001.lean#L461) · [第 9 条 · 义务](行为规范001.lean#L153) · [第 10 条 · 期限余量](数值规则.lean#L94) · [第 11 条 · 义务](行为规范001.lean#L157) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [14](萍乡市电动车管理条例.lean#L94) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [17](萍乡市电动车管理条例.lean#L34) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 19 条 · 禁止行为](条文补录001.lean#L479) · [20](萍乡市电动车管理条例.lean#L56) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 22 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 23 条 · 阶段义务](条文补录501.lean#L80) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 27 条 · 任一情形](条文补录001.lean#L499) · [第 28 条 · 责令事项核对](条文补录2601.lean#L40) · [第 29 条 · 并列义务](条文补录401.lean#L93) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 32 条 · 何时开始施行](条文补录001.lean#L520) |
| [萍乡市立法条例](原文/萍乡市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36) | 71 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](萍乡市立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 会同职责核对](条文补录2801.lean#L52) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 14 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L65) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 27 条 · 过半数](条文补录101.lean#L48) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L145) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 34 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 阶段义务](条文补录501.lean#L93) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 38 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [第 40 条 · 数量下限](条文补录101.lean#L61) · [41](萍乡市立法条例.lean#L34) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L72) · [第 45 条 · 可选决策程序](条文补录3101.lean#L82) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 可选办理方式](条文补录3101.lean#L96) · [第 48 条 · 阶段义务](条文补录501.lean#L106) · [第 49 条 · 期限余量](数值规则.lean#L108) · [第 50 条 · 并列行为核对](条文补录2301.lean#L54) · [第 51 条 · 日数余量](条文补录001.lean#L533) · [第 52 条 · 阶段义务](条文补录501.lean#L119) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 54 条 · 义务](行为规范001.lean#L164) · [第 55 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 56 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 57 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 58 条 · 过半数](条文补录101.lean#L87) · [第 59 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [60](萍乡市立法条例.lean#L48) · [第 61 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [62](萍乡市立法条例.lean#L62) · [第 63 条 · 条件义务](条文补录401.lean#L171) · [第 64 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 65 条 · 义务](行为规范001.lean#L168) · [第 66 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 68 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 69 条 · 主体许可行为](条文补录901.lean#L38) · [第 70 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 71 条 · 何时开始施行](条文补录14401.lean#L14) |
| [萍乡市雷电灾害防御条例](原文/萍乡市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c) | 30 | [1](萍乡市雷电灾害防御条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [3](萍乡市雷电灾害防御条例.lean#L21) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 各级职责](条文补录701.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 两项禁止](条文补录601.lean#L105) · [9](萍乡市雷电灾害防御条例.lean#L31) · [10](萍乡市雷电灾害防御条例.lean#L41) · [11](萍乡市雷电灾害防御条例.lean#L59) · [12](萍乡市雷电灾害防御条例.lean#L70) · [第 13 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L194) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [16](萍乡市雷电灾害防御条例.lean#L84) · [17](萍乡市雷电灾害防御条例.lean#L95) · [第 18 条 · 禁止行为](条文补录001.lean#L560) · [第 19 条 · 义务](行为规范001.lean#L198) · [20](萍乡市雷电灾害防御条例.lean#L106) · [第 21 条 · 义务](行为规范001.lean#L202) · [22](萍乡市雷电灾害防御条例.lean#L116) · [第 23 条 · 并列义务](条文补录401.lean#L184) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 26 条 · 罚款区间](条文补录001.lean#L579) · [第 27 条 · 罚款区间](数值规则.lean#L121) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 30 条 · 何时开始施行](条文补录001.lean#L592) |
| [萍乡市企业科技创新促进条例](原文/萍乡市企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 制定编制主体](条文补录2201.lean#L12) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 并列三项任务](条文补录1101.lean#L13) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 并列五项任务](条文补录1101.lean#L26) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 支持事项](条文补录1501.lean#L12) · [第 18 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 22 条 · 并列五项任务](条文补录1101.lean#L65) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L25) · [24](施行日期.lean#L1) |
| [萍乡市大气污染协同防治条例](原文/萍乡市大气污染协同防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L35) · [第 5 条 · 征求职责核对](条文补录2801.lean#L13) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L43) · [第 11 条 · 加强工作](条文补录1701.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L47) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L51) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L55) · [第 17 条 · 义务](行为规范001.lean#L59) · [第 18 条 · 限期指令核对](条文补录2601.lean#L12) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 20 条 · 何时开始施行](条文补录001.lean#L238) |
| [萍乡市萍水河—渌水流域协同保护条例](原文/萍乡市萍水河—渌水流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L268) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 书面方式](条文补录1201.lean#L91) · [第 6 条 · 征求职责核对](条文补录2801.lean#L91) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 9 条 · 数量下限](条文补录101.lean#L101) · [第 10 条 · 及时办理](条文补录1201.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L175) · [第 12 条 · 义务](行为规范001.lean#L179) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [第 14 条 · 义务](行为规范001.lean#L183) · [第 15 条 · 数量下限](条文补录101.lean#L112) · [第 16 条 · 何时开始施行](条文补录001.lean#L547) |
| [江西武功山风景名胜区——萍乡武功山景区条例](原文/江西武功山风景名胜区——萍乡武功山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fc5c2310651) | 待核 | [原文第 248 行](原文/江西武功山风景名胜区——萍乡武功山景区条例.md?plain=1#L248) · [节选 · 原文所列起始日期](条文节选.lean#L8) |
| [萍乡市城市公园和广场管理条例](原文/萍乡市城市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653f9423644b4) | 待核 | [原文第 28 行](原文/萍乡市城市公园和广场管理条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L27) |
