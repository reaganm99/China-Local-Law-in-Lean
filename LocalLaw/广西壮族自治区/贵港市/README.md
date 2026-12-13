# 贵港市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 463 / 463 个可计条号，其中 450 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [贵港市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f)

索引公布日 2025-04-15，施行日 2025-05-01。

> 第十条　下列已建建设项目未达到停车设施配建标准的，应当在改建、扩建时补建，但确因客观条件限制无法补建的除外：
> （一）火车站、客运站、港口码头等城市公共交通枢纽；
> （二）体育场馆、影剧院、图书馆、展览馆、博物馆等公共场所；
> （三）商场、集贸市场、旅馆、餐饮、娱乐等大中型经营性场所；
> （四）对外承担行政事务的办公场所。

[第 10 条 · 既有项目补建停车设施 · 查看 Lean 形式化](贵港市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有项目补建停车设施。列举范围内既有项目配建未达标时，改建或扩建应补建，客观条件导致无法补建时除外 -/
def retrofitRequired (covered belowStandard rebuild expand impossible : Bool) : Bool :=
  covered && belowStandard && (rebuild || expand) && !impossible

theorem objectiveImpossibilityExceptsProject (covered belowStandard rebuild expand : Bool) :
    retrofitRequired covered belowStandard rebuild expand true = false := by
  cases covered <;> cases belowStandard <;> cases rebuild <;> cases expand <;> decide

example : retrofitRequired true true false true false = true := by decide
example : retrofitRequired true true true false true = false := by decide
```

</details>

> 第十一条　停车供需矛盾突出的区域，其周边道路具备夜间、法定节假日等时段性停车条件的，由市、县（市）人民政府公安机关交通管理部门会同城市管理部门依据职责设置限时停车泊位，在显著位置公布停放时段、停放范围、违规停放处理等内容。

[第 11 条 · 限时停车泊位的设置条件 · 查看 Lean 形式化](贵港市停车管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限时停车泊位的设置条件。停车供需矛盾突出且周边道路具备时段性停车条件时，由规定部门共同设置限时泊位 -/
def timeLimitedSpaceSetup (parkingImbalance suitableRoad : Bool) : Bool :=
  parkingImbalance && suitableRoad

theorem timeLimitedSpacesNeedRoadConditions (parkingImbalance : Bool) :
    timeLimitedSpaceSetup parkingImbalance false = false := by
  cases parkingImbalance <;> decide

example : timeLimitedSpaceSetup true true = true := by decide
example : timeLimitedSpaceSetup false true = false := by decide
```

</details>

> 第十三条　住宅小区建设的停车设施不能满足业主停车需求的，在不影响道路安全和畅通、不占用消防通道的情况下，可以按照有关法律、法规，统筹利用小区内共有场地、道路等设置停车设施。

[第 13 条 · 住宅小区共有场地和道路设置停车设施 · 查看 Lean 形式化](贵港市停车管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区共有场地和道路设置停车设施。停车设施不能满足业主需求时，在道路安全畅通且不占用消防通道并符合法律法规的条件下，可统筹利用共有场地道路设置停车设施 -/
def sharedParkingAllowed (unmetDemand safeRoad clearRoad blocksFireAccess lawful : Bool) : Bool :=
  unmetDemand && safeRoad && clearRoad && !blocksFireAccess && lawful

theorem fireAccessBlocksSharedParking (unmetDemand safeRoad clearRoad lawful : Bool) :
    sharedParkingAllowed unmetDemand safeRoad clearRoad true lawful = false := by
  cases unmetDemand <;> cases safeRoad <;> cases clearRoad <;> cases lawful <;> decide

example : sharedParkingAllowed true true true false true = true := by decide
example : sharedParkingAllowed true true true false false = false := by decide
```

</details>

> 第十六条　政府投资建设或者依托公共资源设置的公共停车设施，根据需要采取市场化运营模式的，依法采取招标等方式确定停车设施经营者进行经营和管护。
> 非政府投资建设的公共停车设施，按照谁投资、谁受益的原则进行经营和管护。

[第 16 条 · 市场化运营的公共停车设施经营者确定 · 查看 Lean 形式化](贵港市停车管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场化运营的公共停车设施经营者确定。政府投资建设或者依托公共资源设置的公共停车设施采用市场化运营时，依法采取招标等方式确定经营者 -/
def lawfulOperatorSelectionRequired (governmentInvestment publicResources marketOperation : Bool) : Bool :=
  (governmentInvestment || publicResources) && marketOperation

theorem publicResourceTriggersLawfulSelection (governmentInvestment : Bool) :
    lawfulOperatorSelectionRequired governmentInvestment true true = true := by
  cases governmentInvestment <;> decide

example : lawfulOperatorSelectionRequired true false true = true := by decide
example : lawfulOperatorSelectionRequired true true false = false := by decide
```

</details>

> 第二十四条　违反第二十二条规定，在路内停车泊位停放机动车，持续占用同一免费停车泊位超过四十八小时的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，处一百五十元罚款，并可以将该机动车拖移至指定地点停放。

[第 24 条 · 免费路内泊位超时占用的罚款条件 · 查看 Lean 形式化](贵港市停车管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费路内泊位超时占用的罚款条件。机动车在同一免费路内泊位持续占用超过四十八小时，驾驶人不在现场或拒绝立即驶离的处一百五十元罚款 -/
def overstayFineApplies (sameFreeOnStreetSpace driverPresent refusesDeparture : Bool)
    (minutes : Nat) : Bool :=
  sameFreeOnStreetSpace && decide (48 * 60 < minutes) && (!driverPresent || refusesDeparture)

theorem exactlyFortyEightHoursInsufficient (present refuses : Bool) :
    overstayFineApplies true present refuses (48 * 60) = false := by
  cases present <;> cases refuses <;> decide

example : overstayFineApplies true false false (48 * 60 + 1) = true := by decide
example : overstayFineApplies true true false (48 * 60 + 1) = false := by decide
```

</details>

### [贵港市古码头保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983)

索引公布日 2023-04-11，施行日 2023-05-01。

> 第三条　本条例所称的古码头，是指本市行政区域内具有保护价值，能够反映历史风貌和地方特色的码头，包括：
> （一）桂平市的北江码头、清风楼码头、大关码头、四清码头、太平街口码头、南木圩码头、大湟江码头、石咀码头、社步码头、白沙旧圩码头、白沙人渡码头、大湾塘码头、下湾猪花码头;
> （二）平南县的大安古码头、武林码头、丹竹码头、白马墟西堂码头、上渡旧街将军码头、思界三圣宫码头、思旺旧圩码头、同和大旺圩码头;
> （三）港北区的武乐江头码头、大东码头遗址;
> （四）港南区的南江古码头、南江村鸡仓码头、瓦塘香江码头、东津渡口码头;
> （五）覃塘区的大岭刘公圩旧码头。
> 古码头伴生历史文化遗存主要包括纳入古码头保护范围内的会馆、庙宇、碑刻、牌坊、古桥、古道、古城墙、古塔等建（构）筑物。

[第 3 条 · 古码头定义 · 查看 Lean 形式化](贵港市古码头保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古码头定义。本市码头具有保护价值且能反映历史风貌和地方特色，方满足本条概括定义。 -/
def historicWharfDefinition (withinCity preservationValue historicCharacter localCharacter : Bool) : Bool :=
  withinCity && preservationValue && historicCharacter && localCharacter

theorem historicWharfDefinitionPositive : historicWharfDefinition true true true true = true := by decide

example : historicWharfDefinition true true true true = true := by decide
example : historicWharfDefinition true true false true = false := by decide
```

</details>

> 第四条　本条例第三条规定以外的码头，符合下列条件之一的，可以确定为古码头，纳入本条例保护和管理。
> （一）能够体现本市码头历史文化、某一特定时期经济社会建设成就；
> （二）与重要历史事件、历史名人相关联，具有纪念、教育等历史文化意义；
> （三）代表一定时期建筑设计风格和艺术特征；
> （四）建筑材料、结构、施工工艺代表一定时期的建造科学与技术或者代表了传统建造技艺的传承；
> （五）在一定地域内具有标志性或者象征性，具有群体心理认同感。

[第 4 条 · 增列资格 · 查看 Lean 形式化](贵港市古码头保护利用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增列资格。第三条所列以外的码头具备本条五类条件之一，即可确定为古码头。 -/
def wharfDesignationEligible (unlisted historicAchievements commemorative artistic construction symbolic : Bool) : Bool :=
  unlisted && (historicAchievements || commemorative || artistic || construction || symbolic)

theorem wharfDesignationEligiblePositive : wharfDesignationEligible true false false false true false = true := by decide

example : wharfDesignationEligible true false false false true false = true := by decide
example : wharfDesignationEligible true false false false false false = false := by decide
```

</details>

> 第十四条　对保护名录中尚未核定公布为不可移动文物的古码头，市、县（市、区）文化旅游行政主管部门应当适时组织评估，并视其历史、艺术、科学价值，依法登记为文物保护点并予以公布；符合文物保护单位条件的，依法报相应级别的人民政府予以公布。

[第 14 条 · 评估触发 · 查看 Lean 形式化](贵港市古码头保护利用条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估触发。保护名录中尚未核定公布为不可移动文物的古码头，应适时组织评估。 -/
def wharfAssessmentRequired (listed publishedAsImmovable : Bool) : Bool :=
  listed && !publishedAsImmovable

theorem wharfAssessmentRequiredPositive : wharfAssessmentRequired true false = true := by decide

example : wharfAssessmentRequired true false = true := by decide
example : wharfAssessmentRequired true true = false := by decide
```

</details>

> 第二十条　古码头保护范围内不得进行与古码头保护利用无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行上述作业的，应当符合古码头保护规划，建设单位除按照法定程序报批外，还应当同时制定古码头保护方案。有关部门在审批时，应当事先征求同级文化旅游行政主管部门的意见。

[第 20 条 · 无关建设工程例外程序 · 查看 Lean 形式化](贵港市古码头保护利用条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无关建设工程例外程序。保护范围内确因特殊情况需要进行无关建设工程时，须符合规划、依法报批、制定保护方案，审批前征求文旅部门意见。 -/
def wharfConstructionException (special conforms approved protectionPlan consulted : Bool) : Bool :=
  special && conforms && approved && protectionPlan && consulted

theorem wharfConstructionExceptionPositive : wharfConstructionException true true true true true = true := by decide

example : wharfConstructionException true true true true true = true := by decide
example : wharfConstructionException true true true false true = false := by decide
```

</details>

### [贵港市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4)

索引公布日 2020-12-07，施行日 2021-04-01。

> 第三条　城市市容和环境卫生管理工作实行统一领导、分区负责、专业管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。适用统一领导、分区负责、专业管理、公众参与和社会监督原则。 -/
def sanitationPrinciples (unified district professional participatory supervised : Bool) : Bool :=
  unified && district && professional && participatory && supervised

theorem sanitationPrinciplesPositive : sanitationPrinciples true true true true true = true := by decide

example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true false true = false := by decide
```

</details>

> 第十一条　任何单位和个人有权对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报，对城市市容和环境卫生行政执法行为进行监督。
> 市城市市容和环境卫生行政主管部门应当建立城市市容和环境卫生管理领域信用评价制度，将违反本条例受到行政处罚的单位和个人的信息纳入行业监督体系进行管理。
> 市、县（市、区）城市市容和环境卫生行政主管部门应当依托12345政府服务热线，建立处理和反馈机制，及时受理投诉和举报，及时向投诉人、举报人反馈处理结果，并为其保密。

[第 11 条 · 投诉举报处理 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理。主管部门须依托12345建立处理反馈机制，及时受理、及时反馈并保密。 -/
def sanitationComplaintHandling (viaHotline mechanism promptAcceptance promptReply confidential : Bool) : Bool :=
  viaHotline && mechanism && promptAcceptance && promptReply && confidential

theorem sanitationComplaintHandlingPositive : sanitationComplaintHandling true true true true true = true := by decide

example : sanitationComplaintHandling true true true true true = true := by decide
example : sanitationComplaintHandling true true true true false = false := by decide
```

</details>

> 第十八条　车辆应当有序停放，不得影响城市市容。
> 公安机关交通管理部门、城市市容和环境卫生行政主管部门应当利用城市网格化平台，加强对共享自行车、电动自行车、汽车等共享交通工具停放点设置和停放监督管理。
> 共享交通工具经营者应当按照城市市容和环境卫生行政主管部门的要求维护运营，合理配置运营和维护人员，加强信息平台建设，引导使用人规范停车，及时整理违规停放的车辆，不得影响市容市貌。
> 共享交通工具使用人应当遵守城市市容市貌管理的法律法规和服务约定，在使用后将共享交通工具整齐停放在规定地点，不得影响市容市貌。

[第 18 条 · 共享交通工具停车 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享交通工具停车。使用人使用后按规定地点整齐停放且不得影响城市市容。 -/
def sharedVehicleParking (atDesignatedPlace orderly harmsAppearance : Bool) : Bool :=
  atDesignatedPlace && orderly && !harmsAppearance

theorem sharedVehicleParkingPositive : sharedVehicleParking true true false = true := by decide

example : sharedVehicleParking true true false = true := by decide
example : sharedVehicleParking true false false = false := by decide
```

</details>

> 第三十三条　农贸市场的开办者或者管理者应当根据垃圾量设置垃圾分类收集容器，每日清理垃圾，定期消毒，保持经营场所环境卫生整洁。
> 农贸市场内的摊位经营者应当配备垃圾收集容器，不乱扔垃圾、乱排污水，保持摊位和经营场所环境卫生整洁。

[第 33 条 · 农贸市场开办者或管理者 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场开办者或管理者。应按垃圾量配置分类容器、每日清理、定期消毒并保持整洁。 -/
def marketSanitation (containersSized dailyCollection periodicDisinfection clean : Bool) : Bool :=
  containersSized && dailyCollection && periodicDisinfection && clean

theorem marketSanitationPositive : marketSanitation true true true true = true := by decide

example : marketSanitation true true true true = true := by decide
example : marketSanitation true false true true = false := by decide
```

</details>

> 第三十八条　在城市道路行驶的货运车辆，运载渣土、砂土、泥土、混凝土、煤炭（灰）、木皮（屑）、矿石、石灰、石灰膏等散体、流体物质的，应当采取严实密封或者其他有效防护措施，保持车身整洁干净，不得泄漏、遗撒、飞扬或者带泥运行，影响城市市容和环境卫生。

[第 38 条 · 散体流体运输 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散体流体运输。城市道路上运载该类物质的货车须有效防护、车身整洁，并防止泄漏等现象。 -/
def bulkCargoCompliant (sealed otherwiseProtected clean leaks spills disperses mud : Bool) : Bool :=
  (sealed || otherwiseProtected) && clean && !(leaks || spills || disperses || mud)

theorem bulkCargoCompliantPositive : bulkCargoCompliant true false true false false false false = true := by decide

example : bulkCargoCompliant true false true false false false false = true := by decide
example : bulkCargoCompliant true false false false false false false = false := by decide
```

</details>

> 第五十三条　因违反第十七条，第二十四条第一款，第二十七条第一款第一项、第二项，第三十九条第二款规定受到罚款处罚的，行为人可以向城市市容和环境卫生行政主管部门申请参加社会服务，经城市市容和环境卫生行政主管部门同意并完成相应社会服务的，可以减免罚款。

[第 53 条 · 社会服务与罚款减免 · 查看 Lean 形式化](贵港市城市市容和环境卫生管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务与罚款减免。法定条项罚款案件经主管部门同意且完成相应社会服务后可以减免。 -/
def fineReliefEligible (qualifyingFine approved completed : Bool) : Bool :=
  qualifyingFine && approved && completed

theorem fineReliefEligiblePositive : fineReliefEligible true true true = true := by decide

example : fineReliefEligible true true true = true := by decide
example : fineReliefEligible true true false = false := by decide
```

</details>

### [贵港市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154)

索引公布日 2019-12-05，施行日 2020-05-01。

> 第三条　本条例所称城市道路，包括城市规划区内的车行道、人行道、公共广场、公共停车场、跨河桥、立体交叉桥、人行天桥、高架路、隧道、涵洞、地下通道等及其附属设施。
> 城市道路的附属设施包括道路照明、路名牌、人行道护栏、车行道隔离栏、安全岛等。
> 道路规划红线或者现状道路边线与建（构）筑物之间允许社会机动车辆和行人通行的地方，以及移交城市道路行政主管部门管理的产业园区道路、非政府投资并承担公共交通功能的道路，纳入城市道路范围进行管理。

[第 3 条 · 补充纳入管理的范围 · 查看 Lean 形式化](贵港市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充纳入管理的范围。公共通行的道路边缘间隙、移交管理的园区道路、承担公共交通功能的非政府投资道路，分别纳入管理。 -/
def additionalUrbanRoad (edgeGap publicPassage parkRoad transferred privatelyFunded publicTransit : Bool) : Bool :=
  (edgeGap && publicPassage) || (parkRoad && transferred) || (privatelyFunded && publicTransit)

theorem additionalUrbanRoadPositive : additionalUrbanRoad false false false false true true = true := by decide

example : additionalUrbanRoad false false false false true true = true := by decide
example : additionalUrbanRoad false false false false true false = false := by decide
```

</details>

> 第二十七条　不得占用城市道路的下列范围：
> （一）公交站台及两侧三十米以内；
> （二）医院、中小学校、幼儿园、敬老院门前两侧各五十米以内；
> （三）盲道、消防通道；
> （四）人行天桥、人行地下通道及其出入口；
> （五）地下管线闸阀、检查井、雨水井、收水井的使用和操作范围；
> （六）其他严重影响交通安全的地段。
> 因市政工程、园林绿化、供水、排水、燃气、供电、通信、交通等城市基础设施的建设、养护、维修，确实需要临时占用前款规定的城市道路范围的，应当经有关部门许可，并严格控制占用面积和时间。

[第 27 条 · 占用禁限及基础设施例外 · 查看 Lean 形式化](贵港市城市道路管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用禁限及基础设施例外。站台及两侧三十米以内、有关机构门前两侧各五十米以内与其他列举范围不得占用；确需临时占用的基础设施作业须经许可并严控面积、时间。 -/
def roadOccupationRestricted (atOrNearStop atListedEntrance : Bool)
    (stopDistance entranceDistance : Nat) (otherListedArea : Bool) : Bool :=
  (atOrNearStop && decide (stopDistance ≤ 30)) ||
    (atListedEntrance && decide (entranceDistance ≤ 50)) || otherListedArea

def roadOccupationException
    (infrastructure necessary temporary permitted areaLimited timeLimited : Bool) : Bool :=
  infrastructure && necessary && temporary && permitted && areaLimited && timeLimited

theorem busStopThirtyMetresRestricted :
    roadOccupationRestricted true false 30 0 false = true := by decide

example : roadOccupationRestricted true false 31 0 false = false := by decide
example : roadOccupationRestricted false true 0 50 false = true := by decide
example : roadOccupationException true true true true true true = true := by decide
example : roadOccupationException true true true true true false = false := by decide
```

</details>

### [贵港市太平天国金田起义遗址保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4)

索引公布日 2017-10-20，施行日 2017-11-01。

> 第三条　本条例所称的金田起义遗址包括：
> （一）全国重点文物保护单位：太平天国金田起义地址营盘。
> （二）自治区级文物保护单位：三界庙太平军前军指挥所。
> （三）市、县级文物保护单位：庆丰镇赐谷村洪秀全活动遗址、奇石乡石达开故居遗址、金田镇韦昌辉故居遗址、金田镇莫村太平军总部遗址、金田镇古林社冯云山住地遗址、金田镇风门坳金田起义古战场遗址、紫荆镇紫荆茶地太平军总部遗址、江口镇石头脚太平军行营指挥部遗址、马练乡山人村洪秀全住地遗址、官成镇罗文村胡以晄旧居、同和镇大旺圩洪秀全舟中诏发布遗址、国安乡太平军上帝坪团营和打武器遗址、平南镇平田村林绍璋故居遗址、大鹏镇大山村蒙得恩故居遗址。
> （四）尚未核定公布为文物保护单位的不可移动文物：紫荆镇杨秀清故居遗址、金田镇屈甲洲战场遗址、思旺镇迎主之战古战场遗址、思旺镇六桂战场遗址、官成镇官村大捷古战场遗址、大鹏镇紫微团营集中遗址、大鹏镇河头拜旗坪遗址、国安乡花洲团营总部遗址、马练乡北胜打铁坪遗址、马练乡中胜坪拜旗遗址。
> （五）其他经县级以上文物行政部门认定并报本级人民政府公布的金田起义遗址。

[第 3 条 · 其他金田起义遗址的认定与公布 · 查看 Lean 形式化](贵港市太平天国金田起义遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他金田起义遗址的认定与公布。由县级以上文物行政部门认定并报本级人民政府公布 -/
def additionalSite (countyOrAbove recognized published : Bool) : Bool :=
  countyOrAbove && recognized && published

theorem additionalSiteNeedsPublication (level recognized : Bool) :
    additionalSite level recognized false = false := by
  cases level <;> cases recognized <;> decide

example : additionalSite true true true = true := by decide
example : additionalSite false true true = false := by decide
```

</details>

### [贵港市平南龚州生态园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a)

索引公布日 2021-12-07，施行日 2022-01-01。

> 第十二条　生态园内禁止新建、改建、扩建居民住宅，现有的居民住宅应当按照规划要求进行整治或者逐步搬迁。

[第 12 条 · 园内居民住宅建设及已有住宅处置 · 查看 Lean 形式化](贵港市平南龚州生态园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园内居民住宅建设及已有住宅处置。生态园内不得新建、改建或扩建居民住宅，原有住宅依规划整治或者逐步搬迁。 -/
inductive Article12Activity where
  | build | rebuild | expand | rectifyExisting | relocateExisting

def article12Complies (insidePark conformsToPlan : Bool) (activity : Article12Activity) : Bool :=
  if insidePark then
    match activity with
    | .build | .rebuild | .expand => false
    | .rectifyExisting | .relocateExisting => conformsToPlan
  else true

theorem article12_inside_park (plan : Bool) :
    article12Complies true plan .build = false ∧
    article12Complies true plan .rebuild = false ∧
    article12Complies true plan .expand = false ∧
    article12Complies true plan .rectifyExisting = plan ∧
    article12Complies true plan .relocateExisting = plan :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

example : article12Complies true true .relocateExisting = true := rfl
example : article12Complies true true .expand = false := rfl
```

</details>

> 第二十五条　除导盲犬、扶助犬外，禁止携带犬只等动物入园。园林行政主管部门应当在入口处等显著位置设置禁止标识。

[第 25 条 · 动物入园例外及管理部门标识义务 · 查看 Lean 形式化](贵港市平南龚州生态园保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物入园例外及管理部门标识义务。携带动物入园的例外为导盲犬及扶助犬，园林行政主管部门须在入口处等显著位置设置禁止标识。 -/
inductive Article25Animal where
  | guideDog | assistanceDog | other

def article25EntryAllowed : Article25Animal → Bool
  | .guideDog | .assistanceDog => true
  | .other => false

def article25SignDutyMet (prohibitionSign conspicuousLocation : Bool) : Bool :=
  prohibitionSign && conspicuousLocation

theorem article25_entry_exceptions :
    article25EntryAllowed .guideDog = true ∧
    article25EntryAllowed .assistanceDog = true ∧
    article25EntryAllowed .other = false := ⟨rfl, rfl, rfl⟩

example : article25SignDutyMet true true = true := rfl
example : article25SignDutyMet true false = false := rfl
```

</details>

### [贵港市扬尘污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d)

索引公布日 2025-12-05，施行日 2026-03-01。

> 第九条　扬尘污染防治监督管理有关部门可以通过现场检查监测、自动监测、遥感监测、无人机巡查、远红外摄像等监控措施开展扬尘污染动态监管，依法及时处理扬尘污染违法行为。

[第 9 条 · 扬尘污染违法行为的处理 · 查看 Lean 形式化](贵港市扬尘污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染违法行为的处理。监督管理有关部门负责依法及时处理扬尘污染违法行为 -/
def timelyHandlingRequired (responsibleDepartment dustViolation : Bool) : Bool :=
  responsibleDepartment && dustViolation

theorem violationTriggersTimelyHandling :
    timelyHandlingRequired true true = true := by decide

example : timelyHandlingRequired true false = false := by decide
example : timelyHandlingRequired false true = false := by decide
```

</details>

> 第十八条　开矿采石及其加工作业，应当采取下列扬尘污染防治措施：
> （一）开采作业采用自带收尘器的钻孔设备，在爆破环节采取水泡泥除尘、湿式喷淋除尘等措施；
> （二）产生粉尘的生产设备、生产环节采取负压除尘措施或者其他有效除尘措施；
> （三）矿石输送采用封闭输送带，并对上、下料口进行密闭，矿石装卸采取密闭措施，并采取喷淋等降尘措施；
> （四）法律、法规规定的其他措施。

[第 18 条 · 产生粉尘的生产设备及生产环节 · 查看 Lean 形式化](贵港市扬尘污染防治规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生粉尘的生产设备及生产环节。须采取负压除尘或其他有效除尘措施 -/
def productionDustControl (negativePressure otherEffective : Bool) : Bool :=
  negativePressure || otherEffective

theorem effectiveAlternativeSuffices (negativePressure : Bool) :
    productionDustControl negativePressure true = true := by
  cases negativePressure <;> decide

example : productionDustControl true false = true := by decide
example : productionDustControl false false = false := by decide
```

</details>

> 第二十三条　本规定自2026年3月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [贵港市文明行为促进规定](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7)

索引公布日 2024-04-16，施行日 2024-05-01。

> 第九条　推动爱国主义教育融入国民教育和精神文明建设全过程，以中共广西省第一次代表大会旧址、广西贵港市黄大年科学家精神教育基地等为阵地，传承红色基因，弘扬爱国主义精神。
> 利用图书馆、博物馆、文化馆等公共文化设施，开展文明行为宣传引导活动，培养公民的文明意识和文明行为习惯。

[第 9 条 · 文明行为宣传引导的公共文化设施 · 查看 Lean 形式化](贵港市文明行为促进规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为宣传引导的公共文化设施。图书馆、博物馆、文化馆均可作为开展相关活动的公共文化设施 -/
inductive EducationVenue where
  | library | museum | culturalCenter | otherPublicCulturalFacility | other

def civicVenue : EducationVenue → Bool
  | .library | .museum | .culturalCenter | .otherPublicCulturalFacility => true
  | .other => false

theorem listedFacilitiesQualify :
    civicVenue .library = true ∧ civicVenue .museum = true ∧
      civicVenue .culturalCenter = true := by decide

example : civicVenue .otherPublicCulturalFacility = true := by decide
example : civicVenue .other = false := by decide
```

</details>

> 第十三条　任何单位和个人有权对不文明行为进行劝阻、制止，并可以向政务服务热线或者有关部门投诉、举报，接到投诉、举报的部门应当及时处理。

[第 13 条 · 接到投诉或举报的部门处理义务 · 查看 Lean 形式化](贵港市文明行为促进规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接到投诉或举报的部门处理义务。部门接到不文明行为投诉或者举报即应及时处理 -/
def complaintHandlingRequired (receivedComplaint receivedReport : Bool) : Bool :=
  receivedComplaint || receivedReport

theorem reportAloneRequiresHandling :
    complaintHandlingRequired false true = true := by decide

example : complaintHandlingRequired true false = true := by decide
example : complaintHandlingRequired false false = false := by decide
```

</details>

### [贵港市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d)

索引公布日 2019-04-15，施行日 2019-11-01。

> 第一条　为了减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》和《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。目的包括减少污染并保障公共、人身和财产安全。 -/
def fireworksPurposes (pollution publicSafety personalSafety propertySafety : Bool) : Bool :=
  pollution && publicSafety && personalSafety && propertySafety

theorem fireworksPurposesPositive : fireworksPurposes true true true true = true := by decide

example : fireworksPurposes true true true true = true := by decide
example : fireworksPurposes true true true false = false := by decide
```

</details>

> 第二条　本市行政区域内烟花爆竹的燃放及相关监督管理工作适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。辖区内的燃放及相关监督管理适用本条例。 -/
def fireworksScope (withinCity discharge supervision : Bool) : Bool :=
  withinCity && (discharge || supervision)

theorem fireworksScopePositive : fireworksScope true false true = true := by decide

example : fireworksScope true false true = true := by decide
example : fireworksScope false false true = false := by decide
```

</details>

> 第三条　对燃放烟花爆竹的监督管理，遵循教育引导、严格管控、安全环保的原则。

[第 3 条 · 监督管理原则 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理原则。监督管理遵循教育引导、严格管控和安全环保原则。 -/
def supervisionPrinciples (education strictControl safeAndGreen : Bool) : Bool :=
  education && strictControl && safeAndGreen

theorem supervisionPrinciplesPositive : supervisionPrinciples true true true = true := by decide

example : supervisionPrinciples true true true = true := by decide
example : supervisionPrinciples true false true = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导，建立烟花爆竹燃放管理工作协调机制，解决烟花爆竹燃放管理工作中的重大问题。
> 乡镇人民政府、街道办事处结合本辖区的实际组织开展烟花爆竹燃放管理的相关工作。
> 居民委员会、村民委员会、产业园区管理机构、物业服务企业等应当协助做好本管理服务区域内烟花爆竹燃放管理的相关工作。

[第 4 条 · 市县政府职责 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府职责。市县政府加强组织领导、建立协调机制、解决重大问题。 -/
def governmentCoordination (organizes coordinates resolvesMajorIssues : Bool) : Bool :=
  organizes && coordinates && resolvesMajorIssues

theorem governmentCoordinationPositive : governmentCoordination true true true = true := by decide

example : governmentCoordination true true true = true := by decide
example : governmentCoordination true false true = false := by decide
```

</details>

> 第六条　各级人民政府及有关部门应当加强依法燃放烟花爆竹的宣传教育，引导公众在禁止燃放烟花爆竹区域、地点之外的其他区域、地点不放、少放烟花爆竹。
> 国家机关、社会团体、企业事业单位和其他组织应当对本单位工作人员进行依法燃放烟花爆竹的宣传教育。
> 广播、电视、报刊、网络等媒体应当开展依法燃放烟花爆竹的公益宣传。
> 学校和未成年人的监护人应当对未成年人开展依法燃放烟花爆竹的宣传教育。
> 鼓励环境保护等社会组织和志愿者参与烟花爆竹燃放管理志愿服务活动。

[第 6 条 · 学校和监护人职责 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和监护人职责。学校和监护人应当对未成年人开展依法燃放的宣传教育。 -/
def minorEducationRequired (school guardian minorAudience : Bool) : Bool :=
  (school || guardian) && minorAudience

theorem minorEducationRequiredPositive : minorEducationRequired false true true = true := by decide

example : minorEducationRequired false true true = true := by decide
example : minorEducationRequired false true false = false := by decide
```

</details>

> 第七条　任何单位和个人有权对违法燃放、经营烟花爆竹的行为向公安机关、应急管理主管部门举报，接受举报的部门应当及时处理；对不属于职责范围内的，应当及时移交有权处理的部门。

[第 7 条 · 举报移交 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报移交。接报部门对超出职责范围的事项应当及时移交有权部门。 -/
def reportReferralRequired (received withinAuthority : Bool) : Bool :=
  received && !withinAuthority

theorem reportReferralRequiredPositive : reportReferralRequired true false = true := by decide

example : reportReferralRequired true false = true := by decide
example : reportReferralRequired true true = false := by decide
```

</details>

> 第八条　禁止在本市城区东环路、南环路、西环路、北环路以内的区域燃放烟花爆竹。
> 桂平市、平南县禁止燃放烟花爆竹的区域由当地县级人民政府确定并公告。
> 市、县（市）人民政府可以根据烟花爆竹燃放管理的需要，调整禁止燃放烟花爆竹的区域，并向社会公告。

[第 8 条 · 禁放区调整的公告义务 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区调整的公告义务。市、县（市）人民政府根据需要调整禁放区域时，应向社会公告。 -/
def adjustmentNoticeSatisfied (adjusted announced : Bool) : Bool :=
  !adjusted || announced

theorem adjustmentRequiresPublicNotice (announced : Bool) :
    adjustmentNoticeSatisfied true announced = announced := by rfl

example : adjustmentNoticeSatisfied true true = true := by decide
example : adjustmentNoticeSatisfied true false = false := by decide
```

</details>

> 第九条　在本条例第八条规定区域以外的下列地点，禁止燃放烟花爆竹:
> （一）文物保护单位；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位和石油、天然气输送管道的安全保护区内；
> （四）输变电设施安全保护区内；
> （五）医疗机构、幼儿园、学校、敬老院；
> （六）山林、草原等重点防火区；
> （七）国家机关和事业单位办公区、产业园区、粮食储备仓库；
> （八）公共文化场所、宗教活动场所等人员密集场所；
> （九）市、县(市、区)人民政府规定的禁止燃放烟花爆竹的其他地点。
> 前款规定禁止燃放烟花爆竹的地点，公安机关应当设置明显的禁止燃放烟花爆竹警示标志。

[第 9 条 · 警示标志职责 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志职责。公安机关应对本条已认定的禁放地点设置明显警示标志。 -/
def warningSignSatisfied (designated visible : Bool) : Bool :=
  !designated || visible

theorem warningSignSatisfiedPositive : warningSignSatisfied true true = true := by decide

example : warningSignSatisfied true true = true := by decide
example : warningSignSatisfied true false = false := by decide
```

</details>

> 第十条　重污染天气期间，本市行政区域内一律禁止燃放烟花爆竹。
> 市人民政府应当及时发布重污染天气预警信息，并提示公众在此期间禁止燃放烟花爆竹。
> 本条例未规定禁止燃放烟花爆竹的区域、地点，在中度污染天气期间需要禁止燃放烟花爆竹的，由市人民政府决定并公告。

[第 10 条 · 重污染天气预警 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预警。市政府应及时发布重污染预警，同时提示期间禁放。 -/
def pollutionNoticeSatisfied (severe timely warning : Bool) : Bool :=
  !severe || (timely && warning)

theorem pollutionNoticeSatisfiedPositive : pollutionNoticeSatisfied true true true = true := by decide

example : pollutionNoticeSatisfied true true true = true := by decide
example : pollutionNoticeSatisfied true true false = false := by decide
```

</details>

> 第十二条　在禁止燃放烟花爆竹的区域内不得从事烟花爆竹经营活动。

[第 12 条 · 禁止经营 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止经营。已划定的禁止燃放区域内不得从事烟花爆竹经营。 -/
def prohibitedFireworksBusiness (restrictedZone fireworksBusiness : Bool) : Bool :=
  restrictedZone && fireworksBusiness

theorem prohibitedFireworksBusinessPositive : prohibitedFireworksBusiness true true = true := by decide

example : prohibitedFireworksBusiness true true = true := by decide
example : prohibitedFireworksBusiness true false = false := by decide
```

</details>

> 第十三条　从事烟花爆竹销售的经营者在销售过程中应当告知购买者不得在禁止燃放区域、地点、时段燃放烟花爆竹。

[第 13 条 · 零售告知 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售告知。销售经营者应告知购买者关于区域、地点、时段的禁放要求。 -/
def salesNoticeSatisfied (selling area place time : Bool) : Bool :=
  !selling || (area && place && time)

theorem salesNoticeSatisfiedPositive : salesNoticeSatisfied true true true true = true := by decide

example : salesNoticeSatisfied true true true true = true := by decide
example : salesNoticeSatisfied true true false true = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹区域内，从事婚丧喜庆礼仪服务的经营者应当告知服务对象禁止燃放烟花爆竹的有关规定，并不得为其提供燃放烟花爆竹服务。

[第 14 条 · 礼仪服务职责 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 礼仪服务职责。禁放区域内礼仪服务经营者应告知禁放规定且不得提供燃放服务。 -/
def ceremonyServiceSatisfied (restricted ceremony informed providesDischarge : Bool) : Bool :=
  !(restricted && ceremony) || (informed && !providesDischarge)

theorem ceremonyServiceSatisfiedPositive : ceremonyServiceSatisfied true true true false = true := by decide

example : ceremonyServiceSatisfied true true true false = true := by decide
example : ceremonyServiceSatisfied true true true true = false := by decide
```

</details>

> 第二十二条　本条例自2019年11月1日起施行。
> - 6 -
> - 5 -

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](贵港市烟花爆竹燃放管理条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按年月日编码比较，条例自2019年11月1日起施行。 -/
def fireworksInForce (date : Nat) : Bool :=
  decide (20191101 ≤ date)

theorem fireworksInForcePositive : fireworksInForce 20191101 = true := by decide

example : fireworksInForce 20191101 = true := by decide
example : fireworksInForce 20191031 = false := by decide
```

</details>

### [贵港市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f)

索引公布日 2023-12-06，施行日 2024-05-01。

> 第十一条　因畜禽养殖发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需搬迁或者关闭现有畜禽养殖场所的，由所在县（市、区）人民政府依法关闭或者搬迁，致使畜禽养殖专业户、散养户遭受经济损失的，应当依法予以补偿。

[第 11 条 · 县级人民政府处置及损失补偿 · 查看 Lean 形式化](贵港市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级人民政府处置及损失补偿。法定原因下确需关闭或搬迁的，由所在地县级人民政府依法办理。致专业户或散养户经济损失的，依法补偿。 -/
def article11CountyAction (listedCause necessary : Bool) : Bool :=
  listedCause && necessary

def article11Compensates (listedCause necessary eligibleHousehold economicLoss : Bool) : Bool :=
  article11CountyAction listedCause necessary && eligibleHousehold && economicLoss

theorem article11_compensation_requires_loss (cause necessary household : Bool) :
    article11Compensates cause necessary household false = false := by
  simp [article11Compensates]

example : article11Compensates true true true true = true := rfl
example : article11Compensates false true true true = false := rfl
```

</details>

> 第十七条　畜禽养殖专业户、散养户对染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照动物防疫有关的法律、法规规定进行深埋、化制、焚烧等无害化处理，不得随意处置。

[第 17 条 · 本条末句节选，仅建模禁止随意处置的主体和对象 · 查看 Lean 形式化](贵港市畜禽养殖污染防治条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条末句节选，仅建模禁止随意处置的主体和对象。畜禽养殖专业户、散养户不得随意处置病害畜禽养殖废弃物。 -/
inductive FarmOperator where
  | specializedHousehold
  | household
  | other
  deriving DecidableEq

def article17Prohibited (operator : FarmOperator)
    (isCoveredWaste arbitraryDisposal : Bool) : Bool :=
  (decide (operator = .specializedHousehold) ||
   decide (operator = .household)) && isCoveredWaste && arbitraryDisposal

theorem householdArbitraryDisposalProhibited :
    article17Prohibited .household true true = true := by decide

example : article17Prohibited .specializedHousehold true true = true := by decide
example : article17Prohibited .other true true = false := by decide
example : article17Prohibited .household false true = false := by decide
example : article17Prohibited .household true false = false := by decide
```

</details>

### [贵港市立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7)

按索引 2025-10-09 公布版本，2025-10-09 施行。

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](贵港市立法条例.lean#L13)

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

### [贵港市鹏山保护条例](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第二十三条　严格保护鹏山保护范围内与重大历史事件、重要历史人物有关，并具有纪念和教育意义或者具有史料价值的史迹、实物、代表性建筑。

[第 23 条 · 保护范围内历史遗存的保护条件 · 查看 Lean 形式化](贵港市鹏山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内历史遗存的保护条件。严格保护有关重大历史事件或重要历史人物，且具有纪念和教育意义或史料价值的史迹、实物及代表性建筑。 -/
def article23StrictProtection
    (inside coveredObject majorEvent importantPerson commemorative educational historicalRecord : Bool) : Bool :=
  inside && coveredObject && (majorEvent || importantPerson) &&
    ((commemorative && educational) || historicalRecord)

theorem article23_historical_records_suffice (commemorative educational : Bool) :
    article23StrictProtection true true false true commemorative educational true = true := by
  simp [article23StrictProtection]

example : article23StrictProtection true true true false true true false = true := rfl
example : article23StrictProtection true true true false true false false = false := rfl
```

</details>

> 第二十八条　在鹏山保护范围内从事旅游经营活动的，应当具备相应的安全生产条件，建立健全安全生产保护制度和应急预案，完善安全防护设施，危险区域应当设置警示标志。

[第 28 条 · 旅游经营者行政义务 · 查看 Lean 形式化](贵港市鹏山保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游经营者行政义务。将安全生产条件、制度、应急预案、防护设施及危险区域标志作为独立合规条件。 -/
def article28RequirementsMet
    (inScopeTourism conditions system emergencyPlan facilities dangerous warning : Bool) : Bool :=
  !inScopeTourism || (conditions && system && emergencyPlan && facilities && (!dangerous || warning))

theorem article28_danger_requires_warning (conditions system emergencyPlan facilities : Bool) :
    article28RequirementsMet true conditions system emergencyPlan facilities true false = false := by
  simp [article28RequirementsMet]

example : article28RequirementsMet true true true true true true true = true := rfl
example : article28RequirementsMet true true true true true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [贵港市停车管理条例](原文/贵港市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14402.lean#L28) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [10](贵港市停车管理条例.lean#L11) · [11](贵港市停车管理条例.lean#L30) · [第 12 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [13](贵港市停车管理条例.lean#L45) · [第 14 条 · 条件禁止](条文补录401.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L12) · [16](贵港市停车管理条例.lean#L60) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 制定编制主体](条文补录2201.lean#L12) · [第 19 条 · 制定文件](条文补录1601.lean#L12) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [第 22 条 · 数量上限](条文补录101.lean#L13) · [第 23 条 · 法律法规转致](条文补录1001.lean#L13) · [24](贵港市停车管理条例.lean#L76) · [第 25 条 · 何时开始施行](条文补录001.lean#L14) |
| [贵港市古码头保护利用条例](原文/贵港市古码头保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [3](贵港市古码头保护利用条例.lean#L11) · [4](贵港市古码头保护利用条例.lean#L30) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L13) · [第 12 条 · 会同职责核对](条文补录2801.lean#L13) · [第 13 条 · 周期办理](条文补录1201.lean#L26) · [14](贵港市古码头保护利用条例.lean#L48) · [第 15 条 · 义务](行为规范001.lean#L19) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 周期办理](条文补录1201.lean#L39) · [第 19 条 · 清单义务适用](条文补录2001.lean#L13) · [20](贵港市古码头保护利用条例.lean#L61) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 加强工作](条文补录1701.lean#L12) · [第 23 条 · 禁止行为](条文补录001.lean#L27) · [第 24 条 · 规划方案核对](条文补录1401.lean#L13) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 28 条 · 法律法规转致](条文补录1001.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L49) · [第 30 条 · 罚款上限](条文补录101.lean#L24) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [贵港市城市市容和环境卫生管理条例](原文/贵港市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](贵港市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L30) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 并列四项任务](条文补录1101.lean#L13) · [第 10 条 · 义务与禁止](条文补录601.lean#L14) · [11](贵港市城市市容和环境卫生管理条例.lean#L24) · [第 12 条 · 并列公开核对](条文补录2301.lean#L12) · [第 13 条 · 办理管理主体](条文补录2201.lean#L25) · [第 14 条 · 分项义务](条文补录301.lean#L36) · [第 15 条 · 分项义务](条文补录301.lean#L55) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 禁止](行为规范001.lean#L34) · [18](贵港市城市市容和环境卫生管理条例.lean#L39) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 20 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 21 条 · 普遍禁止](条文补录701.lean#L40) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 及时办理](条文补录1201.lean#L52) · [第 24 条 · 普遍禁止](条文补录701.lean#L53) · [第 25 条 · 义务](行为规范001.lean#L38) · [第 26 条 · 禁止](行为规范001.lean#L42) · [第 27 条 · 普遍禁止](条文补录701.lean#L66) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 32 条 · 及时办理](条文补录1201.lean#L65) · [33](贵港市城市市容和环境卫生管理条例.lean#L55) · [第 34 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L46) · [第 36 条 · 义务](行为规范001.lean#L50) · [第 37 条 · 分项义务](条文补录301.lean#L75) · [38](贵港市城市市容和环境卫生管理条例.lean#L69) · [第 39 条 · 禁止](行为规范001.lean#L54) · [第 40 条 · 责任转致核对](条文补录3301.lean#L40) · [第 41 条 · 罚款区间](条文补录001.lean#L62) · [第 42 条 · 罚款区间](条文补录001.lean#L77) · [第 43 条 · 罚款区间](条文补录001.lean#L93) · [第 44 条 · 责令事项核对](条文补录2601.lean#L12) · [第 45 条 · 罚款区间](数值规则.lean#L24) · [第 46 条 · 罚款区间](条文补录001.lean#L111) · [第 47 条 · 罚款区间](条文补录001.lean#L124) · [第 48 条 · 罚款区间](条文补录001.lean#L141) · [第 49 条 · 罚款区间](条文补录001.lean#L154) · [第 50 条 · 罚款区间](条文补录001.lean#L168) · [第 51 条 · 罚款区间](条文补录001.lean#L182) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [53](贵港市城市市容和环境卫生管理条例.lean#L82) · [第 54 条 · 任一情形](条文补录001.lean#L195) · [第 55 条 · 何时开始施行](条文补录001.lean#L213) |
| [贵港市城市道路管理条例](原文/贵港市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L95) · [3](贵港市城市道路管理条例.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 组织活动](条文补录1701.lean#L51) · [第 8 条 · 并列原则核对](条文补录1401.lean#L39) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L41) · [第 13 条 · 期限余量](数值规则.lean#L37) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L67) · [第 19 条 · 并列两项任务](条文补录1101.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L61) · [第 21 条 · 义务](行为规范001.lean#L65) · [第 22 条 · 立即办理](条文补录1201.lean#L78) · [第 23 条 · 禁止行为](条文补录001.lean#L226) · [第 24 条 · 禁止](行为规范001.lean#L69) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [27](贵港市城市道路管理条例.lean#L26) · [第 28 条 · 数量上限](条文补录101.lean#L35) · [第 29 条 · 分项义务](条文补录301.lean#L111) · [第 30 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 32 条 · 任一情形](条文补录001.lean#L244) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 分项义务](条文补录301.lean#L134) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 条件禁止](条文补录401.lean#L106) · [第 37 条 · 罚款区间](条文补录001.lean#L261) · [第 38 条 · 罚款区间](条文补录001.lean#L274) · [第 39 条 · 罚款区间](条文补录001.lean#L291) · [第 40 条 · 罚款区间](条文补录001.lean#L307) · [第 41 条 · 罚款区间](条文补录001.lean#L320) · [第 42 条 · 罚款区间](条文补录001.lean#L336) · [第 43 条 · 法律法规转致](条文补录1001.lean#L52) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 45 条 · 何时开始施行](条文补录001.lean#L349) |
| [贵港市太平天国金田起义遗址保护条例](原文/贵港市太平天国金田起义遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L157) · [3](贵港市太平天国金田起义遗址保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L76) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L80) · [第 13 条 · 禁止行为](条文补录001.lean#L362) · [第 14 条 · 规划方案核对](条文补录1401.lean#L52) · [第 15 条 · 规划方案核对](条文补录1401.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L84) · [第 17 条 · 义务](行为规范001.lean#L88) · [第 18 条 · 规划方案核对](条文补录1401.lean#L78) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L92) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 22 条 · 普遍禁止](条文补录701.lean#L79) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 罚款区间](数值规则.lean#L55) · [第 27 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 28 条 · 何时开始施行](条文补录001.lean#L382) |
| [贵港市平南龚州生态园保护条例](原文/贵港市平南龚州生态园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 义务](行为规范001.lean#L99) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 办理管理主体](条文补录2201.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 及时办理](条文补录1201.lean#L91) · [12](贵港市平南龚州生态园保护条例.lean#L11) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 16 条 · 分项禁止](条文补录301.lean#L173) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L107) · [第 20 条 · 禁止行为](条文补录001.lean#L395) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L115) · [第 23 条 · 条件义务](条文补录401.lean#L132) · [第 24 条 · 义务](行为规范001.lean#L119) · [25](贵港市平南龚州生态园保护条例.lean#L37) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L123) · [第 30 条 · 责任转致核对](条文补录3301.lean#L54) · [第 31 条 · 同版引款前件](条文补录10201.lean#L12) · [第 32 条 · 罚款区间](条文补录001.lean#L413) · [第 33 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L69) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 何时开始施行](条文补录14401.lean#L14) |
| [贵港市扬尘污染防治规定](原文/贵港市扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L234) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 授权范围和办理记录](条文补录14801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L137) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L141) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [9](贵港市扬尘污染防治规定.lean#L11) · [第 10 条 · 制定文件](条文补录1601.lean#L90) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 办理程度核对](条文补录2501.lean#L13) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [18](贵港市扬尘污染防治规定.lean#L25) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 法律法规转致](条文补录1001.lean#L104) · [第 22 条 · 罚款区间](条文补录001.lean#L596) · [23](施行日期.lean#L1) |
| [贵港市文明行为促进规定](原文/贵港市文明行为促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L251) · [第 3 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 4 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 5 条 · 逐项履行和适用性核对](条文补录7901.lean#L50) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 7 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L38) · [9](贵港市文明行为促进规定.lean#L11) · [第 10 条 · 可选行为记录](条文补录9901.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L148) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [13](贵港市文明行为促进规定.lean#L31) · [第 14 条 · 何时开始施行](条文补录001.lean#L611) |
| [贵港市烟花爆竹燃放管理条例](原文/贵港市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d) | 22 | [1](贵港市烟花爆竹燃放管理条例.lean#L11) · [2](贵港市烟花爆竹燃放管理条例.lean#L24) · [3](贵港市烟花爆竹燃放管理条例.lean#L37) · [4](贵港市烟花爆竹燃放管理条例.lean#L50) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [6](贵港市烟花爆竹燃放管理条例.lean#L65) · [7](贵港市烟花爆竹燃放管理条例.lean#L82) · [8](贵港市烟花爆竹燃放管理条例.lean#L95) · [9](贵港市烟花爆竹燃放管理条例.lean#L111) · [10](贵港市烟花爆竹燃放管理条例.lean#L134) · [第 11 条 · 分项义务](条文补录301.lean#L267) · [12](贵港市烟花爆竹燃放管理条例.lean#L149) · [13](贵港市烟花爆竹燃放管理条例.lean#L162) · [14](贵港市烟花爆竹燃放管理条例.lean#L175) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 罚款区间](条文补录001.lean#L624) · [第 18 条 · 罚款区间](数值规则.lean#L95) · [第 19 条 · 罚款区间](条文补录001.lean#L637) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 21 条 · 责任转致核对](条文补录3301.lean#L82) · [22](贵港市烟花爆竹燃放管理条例.lean#L188) |
| [贵港市畜禽养殖污染防治条例](原文/贵港市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 公示公开要求](条文补录2401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L155) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [11](贵港市畜禽养殖污染防治条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 禁止行为](条文补录001.lean#L650) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [17](贵港市畜禽养殖污染防治条例.lean#L39) · [第 18 条 · 条件义务](条文补录401.lean#L171) · [第 19 条 · 法律法规转致](条文补录1001.lean#L130) · [第 20 条 · 罚款区间](数值规则.lean#L108) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 24 条 · 何时开始施行](条文补录001.lean#L668) |
| [贵港市立法条例](原文/贵港市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L286) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 9 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L162) · [第 14 条 · 义务](行为规范001.lean#L166) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 条件义务](条文补录401.lean#L184) · [第 17 条 · 制定文件](条文补录1601.lean#L116) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 组织职责核对](条文补录2801.lean#L26) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L39) · [第 28 条 · 决定审批主体](条文补录2201.lean#L51) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 33 条 · 过半数](条文补录101.lean#L74) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L197) · [第 36 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 决定审批主体](条文补录2201.lean#L64) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 41 条 · 派员职责核对](条文补录2801.lean#L65) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 43 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 46 条 · 条件义务](条文补录401.lean#L210) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [48](贵港市立法条例.lean#L13) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 50 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 51 条 · 过半数](条文补录101.lean#L87) · [第 52 条 · 可选决策程序](条文补录3101.lean#L40) · [第 53 条 · 可选办理方式](条文补录3101.lean#L54) · [第 54 条 · 可选决策程序](条文补录3101.lean#L68) · [第 55 条 · 日数余量](条文补录001.lean#L681) · [第 56 条 · 条件义务](条文补录401.lean#L223) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 59 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 60 条 · 会同机构与办理环节](条文补录14802.lean#L11) · [第 61 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 62 条 · 日数余量](条文补录001.lean#L695) · [第 63 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 64 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 65 条 · 日数余量](条文补录001.lean#L708) · [第 66 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 67 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 68 条 · 条件许可行为](条文补录901.lean#L25) · [第 69 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 70 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 71 条 · 直接负责事项](条文补录801.lean#L131) · [第 72 条 · 日数余量](条文补录001.lean#L721) · [第 73 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 74 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 75 条 · 义务](行为规范001.lean#L170) · [第 76 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 77 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 78 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 79 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 80 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 81 条 · 何时开始施行](条文补录14201.lean#L42) |
| [贵港市鹏山保护条例](原文/贵港市鹏山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范001.lean#L177) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 并列义务](条文补录401.lean#L236) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 条件义务](条文补录401.lean#L249) · [第 11 条 · 条件义务](条文补录401.lean#L262) · [第 12 条 · 办理程度核对](条文补录2501.lean#L52) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L181) · [第 15 条 · 义务](行为规范001.lean#L185) · [第 16 条 · 义务](行为规范001.lean#L189) · [第 17 条 · 义务](行为规范001.lean#L193) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [23](贵港市鹏山保护条例.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 规划方案核对](条文补录1401.lean#L130) · [第 26 条 · 并列依据核对](条文补录2301.lean#L40) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [28](贵港市鹏山保护条例.lean#L28) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L275) · [第 33 条 · 责任转致核对](条文补录3301.lean#L110) · [第 34 条 · 罚款区间](数值规则.lean#L121) · [第 35 条 · 倍数罚款](条文补录101.lean#L101) · [第 36 条 · 罚款区间](条文补录001.lean#L735) · [第 37 条 · 罚款区间](条文补录001.lean#L748) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 39 条 · 何时开始施行](条文补录001.lean#L761) |
| [贵港市户外广告和招牌设置管理条例](原文/贵港市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 工作日数余量](条文补录001.lean#L426) · [第 6 条 · 规定要求核对](条文补录1401.lean#L104) · [第 7 条 · 会同办理](条文补录1201.lean#L104) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [第 9 条 · 分项义务](条文补录301.lean#L193) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 13 条 · 分项义务](条文补录301.lean#L213) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 明确事项核对](条文补录3001.lean#L12) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 17 条 · 日数余量](条文补录001.lean#L441) · [第 18 条 · 工作日数余量](条文补录001.lean#L456) · [第 19 条 · 数量上限](条文补录101.lean#L46) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 日数余量](条文补录001.lean#L470) · [第 22 条 · 及时办理](条文补录1201.lean#L117) · [第 23 条 · 数量下限](条文补录101.lean#L62) · [第 24 条 · 任一情形](条文补录001.lean#L483) · [第 25 条 · 及时办理](条文补录1201.lean#L130) · [第 26 条 · 期限余量](数值规则.lean#L82) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 29 条 · 义务](行为规范001.lean#L130) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 罚款区间](条文补录001.lean#L499) · [第 32 条 · 罚款区间](条文补录001.lean#L512) · [第 33 条 · 罚款区间](条文补录001.lean#L525) · [第 34 条 · 罚款区间](条文补录001.lean#L539) · [第 35 条 · 罚款区间](条文补录001.lean#L552) · [第 36 条 · 罚款区间](条文补录001.lean#L566) · [第 37 条 · 任一情形](条文补录001.lean#L579) · [第 38 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
