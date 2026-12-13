# 河源市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 442 / 442 个可计条号，其中 431 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [河源市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163)

索引公布日 2024-10-21，施行日 2024-12-01。

> 第十条　鼓励支持高等学校、职业学校（含技工院校）、重点实验室、质量检测机构、工程技术（研究）中心、人力资源服务机构、行业协会、企业等建立产业创新人才联盟（集聚中心），开展重点产业领域人才培育、技术联合攻关和创新成果转化等工作。

[第 10 条 · 产业创新人才联盟工作 · 查看 Lean 形式化](河源市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业创新人才联盟工作。鼓励支持联盟开展人才培育、技术联合攻关和创新成果转化 -/
def coversListedTalentAllianceWork (training jointResearch resultsTransfer : Bool) : Bool :=
  training && jointResearch && resultsTransfer

theorem allListedAllianceWorkRequiresTransfer :
    coversListedTalentAllianceWork true true false = false := by decide

example : coversListedTalentAllianceWork true true true = true := by decide
example : coversListedTalentAllianceWork false true true = false := by decide
```

</details>

> 第十二条　市、县（区）人民政府应当支持企业建立工程师协同创新中心、卓越工程师工作室（实验室），组建以卓越工程师为核心的技术创新团队，承接国家、省、市科技创新和技术攻关项目。
> 鼓励支持职业学校（含技工院校）和企业共同开展卓越工程师培养，共同设定培养目标、制定培养方案、实施培养项目、评价培养质量。
> 工业和信息化主管部门应当建立产业集群工程师库，将集聚培育卓越工程师的成效纳入制造业创新中心和企业技术中心建设的重要评价指标。

[第 12 条 · 工业和信息化主管部门职责 · 查看 Lean 形式化](河源市人才发展促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业和信息化主管部门职责。建立产业集群工程师库，并将卓越工程师集聚培育成效纳入两类中心建设评价 -/
def fulfillsIndustryDepartmentEngineerDuties
    (engineerRegistry manufacturingCenterEvaluation enterpriseCenterEvaluation : Bool) : Bool :=
  engineerRegistry && manufacturingCenterEvaluation && enterpriseCenterEvaluation

theorem evaluationCoversBothCenterTypes :
    fulfillsIndustryDepartmentEngineerDuties true true false = false := by decide

example : fulfillsIndustryDepartmentEngineerDuties true true true = true := by decide
example : fulfillsIndustryDepartmentEngineerDuties false true true = false := by decide
```

</details>

> 第二十九条　市、县（区）人民政府应当融入粤港澳大湾区建设，利用粤港澳大湾区对口帮扶机制，定期选派教育、医疗卫生、科技等行业领域的优秀人才到粤港澳大湾区城市参加学术交流、访问进修、实践锻炼等活动，充分借助“反向飞地”人才优势，更好承接产业和科技成果转移。
> 市、县（区）人民政府应当完善海外人才支持保障机制，鼓励支持高等学校、科研机构、职业学校（含技工院校）以及其他企业事业单位和社会组织通过设立离岸创新创业基地、研发中心和开放实验室等方式吸引海外人才到本市创新创业。

[第 29 条 · 粤港澳大湾区人才交流选派 · 查看 Lean 形式化](河源市人才发展促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粤港澳大湾区人才交流选派。市和县（区）人民政府利用对口帮扶机制定期选派优秀人才到粤港澳大湾区城市开展交流等活动 -/
inductive TalentDispatchActor where
  | municipalGovernment
  | countyOrDistrictGovernment
  | enterprise

def hasBayAreaDispatchDuty : TalentDispatchActor → Bool
  | .municipalGovernment | .countyOrDistrictGovernment => true
  | .enterprise => false

theorem bothGovernmentLevelsHaveDispatchDuty :
    hasBayAreaDispatchDuty .municipalGovernment = true ∧
    hasBayAreaDispatchDuty .countyOrDistrictGovernment = true := by decide

example : hasBayAreaDispatchDuty .countyOrDistrictGovernment = true := by decide
example : hasBayAreaDispatchDuty .enterprise = false := by decide
```

</details>

### [河源市农村生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三条　农村生活垃圾治理遵循政府主导、属地管理、城乡统筹、社会参与、分类处理的原则，促进农村生活垃圾减量化、资源化、无害化。

[第 3 条 · 治理原则 · 查看 Lean 形式化](河源市农村生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。治理遵循政府主导、属地管理、城乡统筹、社会参与、分类处理 -/
def meetsRuralWasteGovernancePrinciples
    (governmentLed territorialManagement urbanRuralCoordination publicParticipation sortedTreatment : Bool) : Bool :=
  governmentLed && territorialManagement && urbanRuralCoordination && publicParticipation && sortedTreatment

theorem governanceRequiresSorting :
    meetsRuralWasteGovernancePrinciples true true true true false = false := by decide

example : meetsRuralWasteGovernancePrinciples true true true true true = true := by decide
example : meetsRuralWasteGovernancePrinciples true false true true true = false := by decide
```

</details>

### [河源市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34)

按索引 2025-08-20 公布版本，2025-08-20 施行。

> 第四十三条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见。由常务委员会会议对法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议。

[第 43 条 · 第一次审议地方性法规案的常务委员会会议 · 查看 Lean 形式化](河源市制定地方性法规条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一次审议地方性法规案的常务委员会会议。全体会议听取提案说明及专门委员会审议意见或工作机构初步审查意见，常务委员会会议初步审议草案必要性、可行性、合法性和主要问题等。 -/
structure FirstReview where
  proposerExplanation : Bool
  specialCommitteeOpinion : Bool
  workingBodyPreliminaryOpinion : Bool
  necessity : Bool
  feasibility : Bool
  legality : Bool
  mainIssues : Bool

def FirstReview.coversListedRequirements (review : FirstReview) : Bool :=
  review.proposerExplanation &&
    (review.specialCommitteeOpinion || review.workingBodyPreliminaryOpinion) &&
    review.necessity && review.feasibility && review.legality && review.mainIssues

theorem firstReviewWithEitherOpinion (committee workingBody : Bool) :
    (FirstReview.mk true committee workingBody true true true true).coversListedRequirements =
      (committee || workingBody) := by
  cases committee <;> cases workingBody <;> rfl

example :
    (FirstReview.mk true false true true true true true).coversListedRequirements = true := rfl

example :
    (FirstReview.mk true false false true true true true).coversListedRequirements = false := rfl

example :
    (FirstReview.mk true true false true true false true).coversListedRequirements = false := rfl
```

</details>

> 第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](河源市制定地方性法规条例.lean#L13)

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

### [河源市恐龙地质遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d)

索引公布日 2024-06-27，施行日 2024-08-01。

> 第一条　为了加强对恐龙地质遗迹的保护，促进恐龙地质遗迹的科学研究和合理利用，根据《中华人民共和国文物保护法》《古生物化石保护条例》《中华人民共和国自然保护区条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](河源市恐龙地质遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护恐龙地质遗迹并促进科学研究和合理利用 -/
def dinosaurResearchAndUseObjective (scientificResearch reasonableUse : Bool) : Bool :=
  scientificResearch && reasonableUse

theorem researchAndUseRequiresReasonableUse (scientificResearch : Bool) :
    dinosaurResearchAndUseObjective scientificResearch false = false := by
  cases scientificResearch <;> decide

example : dinosaurResearchAndUseObjective true true = true := by decide
example : dinosaurResearchAndUseObjective false true = false := by decide
```

</details>

> 第三十五条　人民检察院在履行职责中发现盗挖、哄抢、私分、藏匿、走私、非法买卖恐龙化石，或者破坏恐龙地质遗迹等行为，致使国家利益或者社会公共利益受到损害的，依法提起公益诉讼。

[第 35 条 · 公益诉讼启动 · 查看 Lean 形式化](河源市恐龙地质遗迹保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益诉讼启动。检察院履职发现所列行为且损害国家或社会公共利益时，依法提起公益诉讼 -/
def triggersDinosaurPublicInterestLawsuit
    (discoveredDuringDuties listedConduct harmsStateInterest harmsPublicInterest : Bool) : Bool :=
  discoveredDuringDuties && listedConduct && (harmsStateInterest || harmsPublicInterest)

theorem lawsuitRequiresInterestHarm :
    triggersDinosaurPublicInterestLawsuit true true false false = false := by decide

example : triggersDinosaurPublicInterestLawsuit true true true false = true := by decide
example : triggersDinosaurPublicInterestLawsuit false true false true = false := by decide
```

</details>

### [河源市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第五条　生态环境主管部门对本辖区内扬尘污染防治实施统一监督管理，协调和督促有关部门履行扬尘污染防治管理职责，具体负责工业企业物料堆场扬尘污染防治的监督管理工作。
> 住房和城乡建设主管部门负责预拌混凝土和预拌砂浆生产单位、已办理施工许可的房屋建筑、市政工程、建（构）筑物拆除、装饰装修工程等扬尘污染防治的监督管理工作。
> 城市管理和综合执法主管部门负责城市管理、城市建成区违反城乡规划建（构）筑物拆除、市政环卫和市政公用设施、城市道路清扫保洁以及除工业企业、建设工程、港口码头和河道范围之外的物料堆场等扬尘污染防治的监督管理工作。
> 交通运输主管部门负责铁路、公路、水运等交通基础设施的建设、维修、拆除等施工活动和裸地停车场使用以及公路的清扫保洁和绿化工程、绿化作业、港口码头工程物料贮存、交通运输工程建设用地等扬尘污染防治的监督管理工作。
> 公安机关交通管理部门负责依法查处余泥渣土、垃圾等易产生扬尘物料运输车辆违反禁行、限行区域和时间通行的道路交通违法行为。
> 水行政主管部门负责水利工程施工、河道管理范围内砂场以及水利工程范围内的建（构）筑物拆除等扬尘污染防治的监督管理工作。
> 自然资源主管部门负责矿山开采作业、矿山地质环境治理项目、在册地质灾害治理项目、未确定建设单位的城市建设用地裸露地面、违法用地建（构）筑物拆除工程等扬尘污染防治的监督管理工作。
> 农业农村主管部门负责农业生产活动排放扬尘污染物和秸秆等农业废弃物综合利用的监督管理工作。
> 林业、发展改革、财政、应急管理等其他有关主管部门根据各自职责，做好扬尘污染防治的监督管理工作。

[第 5 条 · 城市管理和综合执法主管部门的物料堆场职责 · 查看 Lean 形式化](河源市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理和综合执法主管部门的物料堆场职责。该部门监督除工业企业、建设工程、港口码头和河道范围之外的物料堆场。 -/
def municipalStockyardOversight (stockyard industrial construction port river : Bool) : Bool :=
  stockyard && !(industrial || construction || port || river)

theorem municipalStockyardOversight_accepts : municipalStockyardOversight true false false false false = true := by decide

example : municipalStockyardOversight true false false false false = true := by decide
example : municipalStockyardOversight true false false true false = false := by decide
```

</details>

> 第十三条　建设工程施工应当采取下列扬尘污染防治措施：
> （一）施工围挡外围应当设置公示栏，公示扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报电话等信息。
> （二）施工工地边界应当设置硬质、连续密闭的围挡或者围墙，围挡或者围墙底部应当设置不低于二十厘米的硬质防溢座，顶部设置喷雾、喷淋降尘设施。土建工地、市政高架和道路施工等在城市主要干道、景观地区、繁华区域的，其围挡高度不能低于二百五十厘米，其余区域的围挡高度不能低于一百八十厘米。管线铺设工程施工段，其边界应当设置一百五十厘米以上的封闭式或者半封闭式路栏。对于特殊地点及铁路、公路等线状工程无法设置围挡、围墙以及防溢座的，应当设置警示牌，并采取有效措施防止扬尘污染。
> （三）城市建成区施工工地出入口内侧应当配备车辆冲洗设备和沉淀设施，车辆出场时应当将车轮、车身清洗干净，不得带泥上路；施工工地出入口通道应当保持清洁，不得有泥浆、泥土和建筑垃圾。
> （四）城市建成区施工工地的出入口应当安装扬尘视频监控设备，实时监控车辆出场冲洗情况及车辆车牌号码。建筑面积在五万平方米以上的，应当安装颗粒物在线监测系统，并与相关主管部门的监管系统联网，保证其正常运行和数据真实有效、实时传输。
> （五）施工工地的出入口、材料堆放和加工区、生活区、主干道等区域地面应当进行硬底化或者覆盖，并采取洒水等措施。
> （六）施工工地内裸露地面四十八小时内不作业的，应当采取定时洒水等措施；超过四十八小时不作业的，应当采取覆盖等措施；超过三个月不作业的，应当采取绿化或者铺装等措施。
> （七）施工工地内的建筑土方、建筑垃圾、渣土和散装物料应当及时清运；需要临时堆存在施工工地的，应当集中堆放在围挡内，并采取遮盖密闭式防尘网措施。在施工工地依法使用袋装水泥或者现场搅拌混凝土的，应当采取封闭、降尘等措施。
> （八）建筑施工脚手架外侧应当设置符合标准的防尘设施，拆除时应当采取洒水、喷雾等措施。
> （九）在实施土石方、地下工程、拆除、爆破等易产生扬尘的工程作业时，应当采取洒水抑尘、湿法施工等措施。
> 自建房等按规定无需申领施工许可证的小型工程施工时应当采取洒水、覆盖等必要的扬尘污染防治措施，由所在地乡镇人民政府、街道办事处负责该类工程施工的扬尘污染防治的监督管理工作。

[第 13 条 · 施工围挡防溢座和高度 · 查看 Lean 形式化](河源市扬尘污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工围挡防溢座和高度。普通围挡的硬质防溢座至少二十厘米。城市主要干道、景观地区、繁华区域内所列工程至少二百五十厘米，其余区域至少一百八十厘米。 -/
def standardBarrierComplies (mainArea : Bool) (height base : Nat) : Bool :=
  decide ((if mainArea then 250 else 180) ≤ height ∧ 20 ≤ base)

theorem mainAreaBarrierBoundary : standardBarrierComplies true 250 20 = true := by decide

example : standardBarrierComplies false 180 20 = true := by decide
example : standardBarrierComplies true 249 20 = false := by decide
example : standardBarrierComplies false 180 19 = false := by decide
```

</details>

> 第十四条　道路和管线铺设以及水利工程施工除符合本条例第十三条的规定外，还应当根据施工作业方式采取以下防尘措施：
> （一）实施路面切割、破碎等作业时，应当在作业表面采取洒水、喷雾等措施；
> （二）采取分段开挖、分段回填方式施工的，对已回填后的沟槽，应当采取覆盖或者洒水等措施；
> （三）使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘；
> （四）路面开挖施工后，应当及时回填和硬化；需要暂停施工的，对未回填和硬化的路面应当及时遮盖裸露的砂石、泥土等，采取防止跌落措施并设置警示牌。

[第 14 条 · 分段开挖、分段回填工程的沟槽防尘 · 查看 Lean 形式化](河源市扬尘污染防治条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分段开挖、分段回填工程的沟槽防尘。采用分段开挖回填时，对已回填沟槽应采取覆盖、洒水等措施。 -/
def filledTrenchDustControl (sectional backfilled covered watered otherMeasure : Bool) : Bool :=
  !(sectional && backfilled) || covered || watered || otherMeasure

theorem filledTrenchDustControl_accepts : filledTrenchDustControl true true true false false = true := by decide

example : filledTrenchDustControl true true true false false = true := by decide
example : filledTrenchDustControl true true false false false = false := by decide
```

</details>

> 第二十二条　市、县（区）人民政府应当加大扬尘污染执法力度，组织建立公安、生态环境、住房和城乡建设、城市管理和综合执法、交通运输、水行政、自然资源、农业农村等相关主管部门之间的联动执法机制，实现信息共享。
> 生态环境主管部门负责指导、协调污染天气的应对，及时发布环境空气质量预报预警信息，调查、协调解决扬尘污染防治纠纷。

[第 22 条 · 市县区政府联动执法 · 查看 Lean 形式化](河源市扬尘污染防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县区政府联动执法。加大扬尘执法力度，组织建立相关部门联动机制并实现信息共享。 -/
def jointDustEnforcement (strongerEnforcement coordinationOrganized informationShared : Bool) : Bool :=
  strongerEnforcement && coordinationOrganized && informationShared

theorem jointDustEnforcement_accepts : jointDustEnforcement true true true = true := by decide

example : jointDustEnforcement true true true = true := by decide
example : jointDustEnforcement true true false = false := by decide
```

</details>

> 第三十一条　企业事业单位和其他生产经营者违反本条例规定，未对建筑施工或者贮存易产生扬尘的物料采取有效措施防治扬尘污染，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。

[第 31 条 · 扬尘违法按日连续处罚 · 查看 Lean 形式化](河源市扬尘污染防治条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘违法按日连续处罚。经营主体未有效防尘且受到罚款、被责令改正仍拒不改正，作出处罚的机关可以从责令改正次日起按原额按日处罚。 -/
def dailyDustFinePermitted (operator ineffectiveControl fined ordered refused : Bool)
    (orderDay assessmentDay : Nat) : Bool :=
  operator && ineffectiveControl && fined && ordered && refused && decide (orderDay < assessmentDay)

theorem dailyDustFineNotOnOrderDay (day : Nat) :
    dailyDustFinePermitted true true true true true day day = false := by
  simp [dailyDustFinePermitted]

example : dailyDustFinePermitted true true true true true 12 13 = true := by decide
example : dailyDustFinePermitted true true true true false 12 13 = false := by decide
```

</details>

### [河源市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第七条　在公共卫生方面，自觉遵守下列文明行为规范：
> （一）维护公共场所干净整洁，自行清理产生的垃圾并做好垃圾分类；文明如厕，不随地吐痰、便溺。
> （二）不得违规在城市建筑物、工地围墙（挡）上或者公交候车亭、灯杆等公共设施张挂、张贴宣传品。
> （三）控制吸烟行为，不得在禁止吸烟场所或者区域内吸烟，在非禁止吸烟场所或者区域内吸烟时注意避开他人，不乱扔烟头。
> （四）遵守传染病防疫有关规定，落实防疫措施；在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩。
> （五）从事加工制作、传菜等直接接触入口食品工作和配送、外卖的餐饮服务业人员，在工作时佩戴口罩。
> （六）其他公共卫生文明行为规范。

[第 7 条 · 公共卫生第一项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共卫生第一项。公共场所自行清理产生的垃圾并分类，且不随地吐痰、便溺。 -/
def publicCleanliness (ownWasteRemoved wasteSorted noSpitting noPublicExcretion : Bool) : Bool :=
  ownWasteRemoved && wasteSorted && noSpitting && noPublicExcretion

theorem publicCleanliness_accepts : publicCleanliness true true true true = true := by decide

example : publicCleanliness true true true true = true := by decide
example : publicCleanliness true true true false = false := by decide
```

</details>

> 第八条　在生态文明方面，自觉遵守下列文明行为规范：
> （一）保护大气环境，不得在禁止区域和规定的时段露天焚烧秸秆、树叶、垃圾等产生烟尘污染和有毒有害气体的物质；不得在禁止的区域和时段燃放烟花爆竹。
> （二）保护水资源，不得向江河、湖泊、水库等水域排放排泄物、废弃物以及未达排放标准的污染物；不在禁止区域内从事游泳、洗涤、垂钓和其他可能污染水体的活动。
> （三）保护桂山、霍山、越王山等自然山体和林木资源，积极参加植树造林、护林防火、养绿护绿等活动。
> （四）保护城市树木资源，严格保护古树名木、古树后续资源等，不得违法砍伐、迁移城市树木。
> （五）保护野生动植物及其栖息、生长环境，禁止违法猎捕、运输、交易、食用野生动物，禁止非法采集野生植物。
> （六）保护河源恐龙地质遗迹资源，促进恐龙地质遗迹的科学研究和合理利用。
> （七）其他保护生态文明行为规范。

[第 8 条 · 生态文明第二项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态文明第二项。禁止向水域排放排泄物、废弃物或未达标污染物。 -/
def waterDischargeAllowed (intoWater excreta waste substandard : Bool) : Bool :=
  !(intoWater && (excreta || waste || substandard))

theorem waterDischargeAllowed_accepts : waterDischargeAllowed true false false false = true := by decide

example : waterDischargeAllowed true false false false = true := by decide
example : waterDischargeAllowed true false true false = false := by decide
```

</details>

> 第九条　在交通秩序方面，自觉遵守下列文明行为规范：
> （一）驾驶机动车时遵守让行有关规定，在出入口和拥堵缓行路段互相礼让、有序通行，通过积水路段时减速慢行；不随意变道、穿插、加塞、超车、占用应急车道；不以手持方式使用手机等通讯设备或者操作其他电子产品；不向窗外抛物、吐痰。
> （二）驾驶非机动车时在非机动车道行驶，未设置非机动车道的靠右行驶；不逆向行驶、乱穿马路，不违规载人载物。
> （三）行人应当按照交通信号通行，不在机动车道内散发广告、兜售物品和随意游走等。
> （四）在规定地点规范有序停放车辆，不得妨碍其他车辆和行人通行，不得占用人行道、盲道、消防通道和公交站点等。
> （五）乘坐公共交通工具文明等候，先下后上，主动为有需要的乘客让座；不在公共交通工具内携带散发异味的物品；不妨碍驾驶员安全驾驶。
> （六）公共汽车、巡游出租汽车、网络预约出租汽车驾驶人文明待客，保持车辆整洁；不得违规停靠、无故拒载、故意绕道行驶。
> （七）互联网租赁交通工具经营企业应当落实对车辆停放的管理责任，合理有序投放车辆，加强日常维护管理，及时清理存在安全隐患、违规停放和无法使用的车辆；使用互联网租赁交通工具时，爱护车辆并有序停放在划定的停放区内。
> （八）快递、外卖、环卫、运输等企业应当建立文明交通出行制度，加强从业人员交通安全教育，消除使用车辆的安全隐患；快递、外卖、环卫、运输等从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为。
> （九）上下学高峰时段，接送学生的车辆应当有序停放通行，避免造成拥堵。
> （十）其他交通文明行为规范。

[第 9 条 · 交通秩序第二项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通秩序第二项。驾驶非机动车时，有非机动车道应在其内行驶，无该车道应靠右行驶；禁止逆行。 -/
def cycleLaneConduct (laneExists inLane onRight againstTraffic : Bool) : Bool :=
  (if laneExists then inLane else onRight) && !againstTraffic

theorem cycleLaneConduct_accepts : cycleLaneConduct false false true false = true := by decide

example : cycleLaneConduct false false true false = true := by decide
example : cycleLaneConduct true false true false = false := by decide
```

</details>

> 第十一条　在乡村文明方面，自觉遵守下列文明行为规范：
> （一）遵守村规民约，树立文明乡风、良好家风、淳朴民风；积极参与乡村建设，共建文明乡村。
> （二）遵守村庄规划、农房管控和村庄风貌提升等村庄建设管理规定，不得违法新建、改建、扩建建筑物或者构筑物，不得故意损毁具有历史人文价值的乡村景物、树木。
> （三）保持房前屋后整洁卫生，按照规定处理农村生活垃圾、污水和粪污，科学合理处置废旧农膜、农药肥料包装等废弃物。
> （四）在村道驾驶车辆时控制车速，文明会车、谨慎超车，避让行人和畜禽；不在公路上打场晒粮。
> （五）其他乡村文明行为规范。

[第 11 条 · 乡村文明第四项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村文明第四项。村道驾驶应控制车速、文明会车、谨慎超车并避让行人畜禽。 -/
def villageDriving (speedControlled courteousPassing carefulOvertaking pedestriansYieldedTo livestockYieldedTo : Bool) : Bool :=
  speedControlled && courteousPassing && carefulOvertaking && pedestriansYieldedTo && livestockYieldedTo

theorem villageDriving_accepts : villageDriving true true true true true = true := by decide

example : villageDriving true true true true true = true := by decide
example : villageDriving true true true true false = false := by decide
```

</details>

> 第十二条　在家庭文明方面，自觉遵守下列文明行为规范：
> （一）夫妻和睦，平等相待，勤俭持家。
> （二）孝敬长辈，履行赡养义务，经常关心、看望、照料老人。
> （三）关爱未成年人身心健康，加强亲子陪伴，教育和引导未成年人遵守文明行为规范。
> （四）家庭成员之间互相尊重、互相关爱，不得实施家庭暴力，不得虐待、遗弃家庭成员。
> （五）其他家庭文明行为规范。

[第 12 条 · 家庭文明第二项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭文明第二项。履行赡养义务并经常关心、看望和照料老人。 -/
def elderFamilySupport (supportDutyMet regularConcern regularVisits regularCare : Bool) : Bool :=
  supportDutyMet && regularConcern && regularVisits && regularCare

theorem elderFamilySupport_accepts : elderFamilySupport true true true true = true := by decide

example : elderFamilySupport true true true true = true := by decide
example : elderFamilySupport true true true false = false := by decide
```

</details>

> 第十七条　在医疗秩序方面，自觉遵守下列文明行为规范：
> （一）医疗卫生机构应当加强医务人员职业道德建设，优化就诊环境，加强医患沟通和医疗卫生安全风险防范，提升医疗和服务质量。
> （二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范，平等对待、关心爱护患者，尊重患者的知情权、同意权、隐私权，维护患者合法权益，不得对患者实施不必要的检查和治疗。
> （三）患者及其家属应当遵守医疗秩序，保持诊疗场所的整洁和安静，不得随意丢弃医疗垃圾；尊重和理解医务人员，通过合法途径处理医疗纠纷，不得侮辱、谩骂、威胁、殴打、挟持医务人员，不得聚众闹事。
> （四）其他医疗文明行为规范。

[第 17 条 · 医疗秩序第三项的场所秩序 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗秩序第三项的场所秩序。患者及家属保持诊疗场所整洁、安静，不随意丢弃医疗垃圾。 -/
def patientVenueConduct (clean quiet noCasualMedicalWasteDisposal : Bool) : Bool :=
  clean && quiet && noCasualMedicalWasteDisposal

theorem patientVenueConduct_accepts : patientVenueConduct true true true = true := by decide

example : patientVenueConduct true true true = true := by decide
example : patientVenueConduct true true false = false := by decide
```

</details>

> 第十八条　在饲养犬只方面，自觉遵守下列文明行为规范：
> （一）做好安全防护及防噪措施，依法为所养犬只接种疫苗，不得驱使或者放任犬只威胁、伤害他人；采取有效措施预防和制止犬只产生的噪声，不得干扰他人正常生活。
> （二）在城市市区范围内携带犬只外出，应当由成年人用牵引带牵领或者装入笼内；主动避让行人；即时清理犬只粪便等排泄物。
> （三）除为犬只开设的专门服务场所和区域外，不得携带除导盲犬、扶助犬、警犬等工作犬外的犬只乘坐公共交通工具、进入室内公共场所以及设有禁止犬只进入标志的室外公共场所。
> （四）不得虐待、遗弃犬只。
> （五）其他饲养犬只文明行为规范。

[第 18 条 · 饲养犬只第三项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲养犬只第三项。专门服务场所和区域以及工作犬适用例外；其他犬只不得进入所列场所。 -/
def dogVenueAccess (dedicated working transit indoor signedOutdoor : Bool) : Bool :=
  dedicated || working || !(transit || indoor || signedOutdoor)

theorem dogVenueAccess_accepts : dogVenueAccess false true true false false = true := by decide

example : dogVenueAccess false true true false false = true := by decide
example : dogVenueAccess false false true false false = false := by decide
```

</details>

> 第十九条　在行政执法和公共服务方面，自觉遵守下列文明行为规范：
> （一）行政执法部门应当制定文明执法规范，加强执法人员培训和管理，提升执法人员文明执法能力和水平；行政执法人员工作时间应当着装规范、仪容整洁、言行文明，执法时主动出示证件，杜绝暴力执法。
> （二）政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业事业单位等应当制定文明服务规范，合理设置服务网点和窗口，明示办事流程和指南，提供文明优质服务，推广网上预约、网上办理，为老年人、残障人士等特殊群体提供便利服务，建立便捷高效的服务和投诉处理机制。
> （三）其他行政执法和公共服务文明行为规范。

[第 19 条 · 公共服务单位第二项的办理便利 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务单位第二项的办理便利。公共服务单位明示流程和指南，推广网上预约办理并便利特殊群体。 -/
def publicServiceAccess (processPublished guidePublished onlineBookingPromoted onlineHandlingPromoted specialGroupsAccommodated : Bool) : Bool :=
  processPublished && guidePublished && onlineBookingPromoted && onlineHandlingPromoted && specialGroupsAccommodated

theorem publicServiceAccess_accepts : publicServiceAccess true true true true true = true := by decide

example : publicServiceAccess true true true true true = true := by decide
example : publicServiceAccess true true true true false = false := by decide
```

</details>

> 第二十条　在弘扬社会正气方面，倡导下列文明行为：
> （一）采取安全、适当的方式依法制止违法犯罪行为，有序参加抢险救灾救人等活动；鼓励具备急救技能的公民对需要急救的人员实施紧急现场救护。
> （二）参与无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体。
> （三）为空巢老人、留守儿童等特殊群体提供力所能及的帮助。
> （四）参与扶贫济困、扶老救孤、恤病助残、优抚赈灾、助学助医等慈善公益活动。
> （五）参与文化教育、生态环保、赛会服务、社会治理、法治宣传、文明交通等志愿服务活动。
> （六）抵制封建迷信、非法宗教、邪教、传销和色情、赌博、涉毒、暴力等违法活动。
> （七）破除大操大办、薄养厚葬、高价彩礼、人情攀比、重男轻女等陈规陋习。
> （八）其他弘扬社会正气的文明行为。

[第 20 条 · 弘扬社会正气第三项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 弘扬社会正气第三项。倡导在能力范围内为空巢老人、留守儿童等特殊群体提供帮助。 -/
def communityAssistanceEncouraged (emptyNestElder leftBehindChild otherSpecialGroup withinMeans : Bool) : Bool :=
  (emptyNestElder || leftBehindChild || otherSpecialGroup) && withinMeans

theorem communityAssistanceEncouraged_accepts : communityAssistanceEncouraged false true false true = true := by decide

example : communityAssistanceEncouraged false true false true = true := by decide
example : communityAssistanceEncouraged false true false false = false := by decide
```

</details>

> 第二十四条　各级人民政府及其有关部门和相关单位，应当逐步建设、完善、维护和管理下列公共设施：
> （一）完善公共停车场、公共停车设施、充电设施建设，提高已有车位利用率。
> （二）完善老旧小区消防设施，确保消防设施正常使用。
> （三）合理安排修补老旧道路工程，减少集中开挖、开建道路对公众出行造成的影响，保证交通安全。
> （四）健全图书馆、博物馆、文化馆（站）、青少年宫、艺术馆、科技馆、展览馆、纪念馆、体育场（馆）、爱国主义教育基地、基层综合性文化服务中心等公共设施。
> （五）完善无障碍通道、无障碍卫生间等无障碍设施，合理配置公共场所的急救设施、母婴室、第三卫生间等。
> （六）设立志愿者驿站、图书馆（室）等便民场所，提供饮用水、遮风避雨以及看书读报等便利服务。
> （七）完善农村道路交通、供水排水、污水处理、电力通信、能源利用、环境卫生、物流集散、防灾减灾、应急救援等农村基础设施。
> （八）其他公共服务设施。

[第 24 条 · 公共设施第六项 · 查看 Lean 形式化](河源市文明行为促进条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施第六项。设立便民场所，提供饮水、遮风避雨和阅读等便利。 -/
def communityFacilities (publicConvenienceVenue drinkingWater weatherShelter readingAccess : Bool) : Bool :=
  publicConvenienceVenue && drinkingWater && weatherShelter && readingAccess

theorem communityFacilities_accepts : communityFacilities true true true true = true := by decide

example : communityFacilities true true true true = true := by decide
example : communityFacilities true true true false = false := by decide
```

</details>

### [河源市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3)

索引公布日 2022-11-01，施行日 2023-01-01。

> 第三条　暴雨灾害预警与响应活动应当坚持人民至上、生命至上，遵循科学防御、统筹规划、社会参与的原则，实行政府主导、统一指挥、部门联动、分级负责的工作机制。

[第 3 条 · 暴雨预警响应的工作机制 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暴雨预警响应的工作机制。实行政府主导、统一指挥、部门联动、分级负责的工作机制。 -/
def responseGovernance (governmentLed unifiedCommand departmentsCoordinated gradedResponsibility : Bool) : Bool :=
  governmentLed && unifiedCommand && departmentsCoordinated && gradedResponsibility

theorem responseGovernance_accepts : responseGovernance true true true true = true := by decide

example : responseGovernance true true true true = true := by decide
example : responseGovernance true true true false = false := by decide
```

</details>

> 第五条　气象主管机构负责暴雨天气的监测、预报、预警以及暴雨灾害风险评估；参与暴雨灾害应急处置，协助有关部门做好暴雨天气衍生灾害的监测、预报、预警和减灾等工作。
> 应急管理部门统筹组织、指挥、协调、监督防汛工作；组织指导暴雨灾害应急救援工作；组织核查灾情，发布灾情及救灾工作情况；组织、协调灾区救灾和救助受灾群众；依法监督、指导和协调抢险救灾时期安全生产工作。
> 水行政主管部门组织编制洪水灾害防治规划；组织水利工程隐患排查、整改及水毁水利工程修复；组织实施重要水工程防洪调度，提供水利工程抢险技术支撑，监测水利工程的运行情况；协助转移受山洪灾害威胁人员。
> 自然资源主管部门组织编制地质灾害防治规划及实施，编制削坡建房地质灾害风险防御指引；负责地质灾害监测、预报和预警工作，组织开展隐患点排查工作；提供地质灾害灾情、险情数据及应急救援技术支持；负责削坡建房的用地管理和对违法用地的查处；协助转移受地质灾害威胁人员。
> 住房城乡建设主管部门负责综合整治存量农村削坡建房风险点，编制农村削坡建房技术指引；督促、指导房屋市政工程安全隐患排查、整改及施工现场人员安全撤离、转移；指导建筑企业做好应急抢险工作。
> 交通运输主管部门督促、指导本辖区公路建设和管养单位开展公路巡查排查、应急抢险；协助公安交警部门实施交通管制，管控存在通行安全隐患的公路、隧道及桥梁；组织、协调运输力量，做好救援人员、物资及设备的紧急运输工作。
> 公安机关负责保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行；负责路面巡查和交通引导，实施交通管制并及时向社会公布管制信息；参与抢险救灾工作，协助组织危险地区人员安全转移。
> 城市管理和综合执法主管部门组织排水防涝设施维护；负责所管辖道路、桥梁、路灯等市政公共设施（不含房屋建筑）安全运行和抢修；落实城市排水防涝应急处置措施和易涝点整改工作。
> 农业农村主管部门负责农业防汛减灾工作，督促、指导农作物保护和抢收工作；协助转移渔民及有关从业人员，提供农业救灾复产的技术指导；负责农业救灾物资的储备和管理；负责调查核实农业灾害损失信息。
> 教育主管部门负责指导、协调、组织和监督受影响地区学校和幼儿园落实暴雨灾害防御措施，根据情况做好师生安全转移工作；指导、监督学校和幼儿园开展暴雨灾害防御教育。
> 消防救援机构负责组织、指挥所属消防救援队伍参与抢险救援工作；协助地方政府疏散和营救危险地区的遇险群众。
> 发展改革、工业和信息化、民政、财政、人力资源社会保障、文化广电旅游体育、卫生健康、林业、海事、电力、水文等主管部门，应当在各自职责范围内做好暴雨灾害预警与响应相关工作。

[第 5 条 · 气象主管机构的主要职责 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象主管机构的主要职责。对暴雨天气监测、预报、预警并开展暴雨灾害风险评估。 -/
def weatherAuthorityDuties (monitoring forecasting warning riskAssessment : Bool) : Bool :=
  monitoring && forecasting && warning && riskAssessment

theorem weatherAuthorityDuties_accepts : weatherAuthorityDuties true true true true = true := by decide

example : weatherAuthorityDuties true true true true = true := by decide
example : weatherAuthorityDuties true true true false = false := by decide
```

</details>

> 第十三条　气象主管机构所属的气象台站、有关行业主管部门等应当按照职责及时向本级三防指挥部、有关驻地部队、暴雨灾害防御救助部门通报暴雨天气相关警报和预警信息。

[第 13 条 · 按职责及时通报 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按职责及时通报。向本级三防指挥部、有关驻地部队和暴雨灾害防御救助部门及时通报。 -/
def weatherNotice (timely localCommandNotified relevantGarrisonNotified reliefDepartmentsNotified : Bool) : Bool :=
  timely && localCommandNotified && relevantGarrisonNotified && reliefDepartmentsNotified

theorem weatherNotice_accepts : weatherNotice true true true true = true := by decide

example : weatherNotice true true true true = true := by decide
example : weatherNotice true true true false = false := by decide
```

</details>

> 第十九条　受暴雨灾害严重威胁的单位，根据应急预案，可以主动采取停课、停工、停产、停运、停业等必要的紧急避险措施，确保人员安全。

[第 19 条 · 受严重威胁单位采取紧急避险 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受严重威胁单位采取紧急避险。单位受暴雨灾害严重威胁时，可以根据预案主动采取必要的紧急避险措施。 -/
def emergencySuspensionPermitted (severelyThreatened consistentWithPlan necessaryForSafety : Bool) : Bool :=
  severelyThreatened && consistentWithPlan && necessaryForSafety

theorem emergencySuspensionPermitted_accepts : emergencySuspensionPermitted true true true = true := by decide

example : emergencySuspensionPermitted true true true = true := by decide
example : emergencySuspensionPermitted true true false = false := by decide
```

</details>

> 第二十二条　商场、市场、车站、医院、学校等人员密集场所应当配备排水、通信、照明等必要的应急设施，标明安全撤离的通道、线路，保障安全通道、出口的畅通，并根据险情组织人员有序撤离危险区域。

[第 22 条 · 人员密集场所的撤离义务 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员密集场所的撤离义务。配备必要设施、标明撤离路径并保持安全通道和出口畅通；随险情组织撤离。 -/
def crowdedVenueReadiness (facilities routeMarked passagesClear exitsClear dangerRequiresEvacuation orderedEvacuation : Bool) : Bool :=
  facilities && routeMarked && passagesClear && exitsClear && (!dangerRequiresEvacuation || orderedEvacuation)

theorem crowdedVenueReadiness_accepts : crowdedVenueReadiness true true true true false false = true := by decide

example : crowdedVenueReadiness true true true true false false = true := by decide
example : crowdedVenueReadiness true true true true true false = false := by decide
```

</details>

> 第二十九条　水行政、自然资源、住房城乡建设、交通运输、教育、农业农村、文化广电旅游体育、城市管理和综合执法等主管部门应当制定相关行业暴雨灾害防御指引并督促落实。
> 暴雨灾害防御指引应当明确部门职责，根据不同的预警信号，明确相关单位、个人应采取的安全防范措施、人员撤离和避险方案、应急抢险救灾预备工作等内容。

[第 29 条 · 主管部门暴雨防御指引 · 查看 Lean 形式化](河源市暴雨灾害预警与响应条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门暴雨防御指引。制定并督促落实指引，明确部门职责及不同预警信号下的防范、撤离避险和抢险救灾准备。 -/
def rainGuidanceContent (implementationSupervised responsibilitiesDefined precautionsBySignal evacuationAndShelterBySignal rescuePreparationBySignal : Bool) : Bool :=
  implementationSupervised && responsibilitiesDefined && precautionsBySignal && evacuationAndShelterBySignal && rescuePreparationBySignal

theorem rainGuidanceContent_accepts : rainGuidanceContent true true true true true = true := by decide

example : rainGuidanceContent true true true true true = true := by decide
example : rainGuidanceContent true true true true false = false := by decide
```

</details>

### [河源市电网建设和供电服务条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7)

索引公布日 2026-08-12，施行日 2026-09-01。

> 第七条　本市加快构建适应国民经济和社会发展需要的新型电力系统，推动新能源多元化开发利用，加强电源、电网、负荷、储能协同建设，推进电网基础设施智能化改造和智能微电网建设，提升城乡配电网供电保障能力和综合承载能力，支持和配合重点产业聚集区、智慧产业园区、民生保障等重点项目发展。

[第 7 条 · 电力系统协同建设 · 查看 Lean 形式化](河源市电网建设和供电服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力系统协同建设。加强电源、电网、负荷、储能协同建设 -/
def coversPowerSystemCoordination (generation grid load storage : Bool) : Bool :=
  generation && grid && load && storage

theorem coordinationRequiresStorage :
    coversPowerSystemCoordination true true true false = false := by decide

example : coversPowerSystemCoordination true true true true = true := by decide
example : coversPowerSystemCoordination true false true true = false := by decide
```

</details>

> 第十七条　在电力设施周围或者电力设施保护区内进行可能危害电力设施安全的打桩、钻探、开挖、爆破、施工作业、无人机飞行等活动的，作业单位或者个人应当与电力设施产权人协商并就有关安全保护措施达成协议，确保施工作业和电力设施安全。
> 对危害电力设施安全的行为，电力设施产权人有权制止并劝其改正、恢复原状、排除妨害、赔偿损失，请求有关行政主管部门和司法机关处理，以及采取法律、法规或者政府授权的其他必要手段。

[第 17 条 · 安全保护协商程序 · 查看 Lean 形式化](河源市电网建设和供电服务条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全保护协商程序。在设施周围或保护区内开展可能危害设施安全的活动，作业方须与产权人协商并达成保护措施协议 -/
def requiresPowerFacilityProtectionAgreement
    (nearFacility inProtectionZone mayEndangerFacility : Bool) : Bool :=
  (nearFacility || inProtectionZone) && mayEndangerFacility

theorem protectedZoneHazardRequiresAgreement :
    requiresPowerFacilityProtectionAgreement false true true = true := by decide

example : requiresPowerFacilityProtectionAgreement true false true = true := by decide
example : requiresPowerFacilityProtectionAgreement true true false = false := by decide
```

</details>

> 第三十二条　本条例自2026年9月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [河源市革命旧址保护条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325)

索引公布日 2020-12-21，施行日 2021-03-01。

> 第三条　本条例所称的革命旧址，是指见证近代以来中国人民长期革命斗争、特别是中国共产党领导的新民主主义革命与社会主义革命历程，反映革命文化的遗址、遗迹及纪念设施。主要包括：
> （一）重要机构、重要会议旧址；
> （二）重要人物故居、旧居、活动地或者墓地；
> （三）重要事件和重大战斗遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地或者烈士墓地；
> （五）近代以来兴建的涉及旧民主主义革命、新民主主义革命和社会主义革命的纪念碑（塔、堂）等纪念建（构）筑物。

[第 3 条 · 革命旧址定义的共同条件 · 查看 Lean 形式化](河源市革命旧址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 革命旧址定义的共同条件。属于遗址、遗迹或纪念设施的对象须见证近代以来的革命斗争并反映革命文化。 -/
def revolutionarySiteDefinition (siteRemainsOrMemorial witnessesModernRevolution reflectsRevolutionaryCulture : Bool) : Bool :=
  siteRemainsOrMemorial && witnessesModernRevolution && reflectsRevolutionaryCulture

theorem revolutionarySiteDefinition_accepts : revolutionarySiteDefinition true true true = true := by decide

example : revolutionarySiteDefinition true true true = true := by decide
example : revolutionarySiteDefinition true true false = false := by decide
```

</details>

> 第三十一条　革命旧址及其保护范围内的消防设施、消防通道，应当按照消防技术标准设置。确因革命旧址的保护需要，无法按照标准和规范设置的，由市、县（区）人民政府消防救援机构会同同级有关部门制定相应的防火安全保障方案。

[第 31 条 · 消防标准的旧址保护例外 · 查看 Lean 形式化](河源市革命旧址保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防标准的旧址保护例外。确因旧址保护需要无法按标准规范设置时，由消防救援机构会同同级有关部门制定防火保障方案。 -/
def heritageFirePlanRequired (inSiteOrProtectedArea cannotMeetStandard preservationReason : Bool) : Bool :=
  inSiteOrProtectedArea && cannotMeetStandard && preservationReason

theorem heritageFirePlanRequired_accepts : heritageFirePlanRequired true true true = true := by decide

example : heritageFirePlanRequired true true true = true := by decide
example : heritageFirePlanRequired true true false = false := by decide
```

</details>

> 第三十二条　在革命旧址保护范围和建设控制地带应当严格控制新建、改建、扩建建筑物和构筑物以及进行爆破、钻探、挖掘等破坏景观、植被和改变地形地貌的作业。
> 因特殊情况需要进行相关工程建设的，第一类、第二类和第三类革命旧址依照有关法律法规的规定办理相关手续。属于第四类革命旧址的，应当事先征求县（区）文化行政主管部门的意见，确保革命旧址的安全。

[第 32 条 · 第四类旧址的特殊工程建设程序 · 查看 Lean 形式化](河源市革命旧址保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四类旧址的特殊工程建设程序。在保护范围或建设控制地带因特殊情况确需进行相关工程建设的，第四类应事先征求县区文化行政部门意见并确保安全。 -/
def fourthClassConstructionProcedure (controlledArea exceptionalProject fourthClass opinionFirst siteSafe : Bool) : Bool :=
  !(controlledArea && exceptionalProject && fourthClass) || (opinionFirst && siteSafe)

theorem fourthClassConstructionProcedure_accepts : fourthClassConstructionProcedure true true true true true = true := by decide

example : fourthClassConstructionProcedure true true true true true = true := by decide
example : fourthClassConstructionProcedure true true true false true = false := by decide
```

</details>

> 第四十四条　违反本条例第三十三条第一项规定，在革命旧址及其保护范围内建设污染革命旧址及其环境的设施的，或者对已有的污染革命旧址及其环境的设施未在规定的期限内完成治理的，由有关职能部门依照有关法律法规的规定给予处罚。

[第 44 条 · 污染设施的处罚条件 · 查看 Lean 形式化](河源市革命旧址保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染设施的处罚条件。在旧址及其保护范围内建设污染设施，或既有污染设施逾期未治理的，由有关职能部门依法处罚。 -/
def pollutingFacilityPenalty (inSiteOrProtectedArea newPollutingFacility existingPollutingFacility overdueNotRemediated : Bool) : Bool :=
  inSiteOrProtectedArea && (newPollutingFacility || (existingPollutingFacility && overdueNotRemediated))

theorem pollutingFacilityPenalty_accepts : pollutingFacilityPenalty true false true true = true := by decide

example : pollutingFacilityPenalty true false true true = true := by decide
example : pollutingFacilityPenalty true false true false = false := by decide
```

</details>

> 第四十五条　违反本条例第三十三条第二项规定，在革命旧址及其保护范围内存放易燃、易爆、易腐蚀等危及革命旧址安全的物品的，由公安机关依照有关法律法规的规定给予处罚。

[第 45 条 · 危及旧址安全物品的处罚条件 · 查看 Lean 形式化](河源市革命旧址保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危及旧址安全物品的处罚条件。在旧址及其保护范围内存放危及旧址安全的物品时，由公安机关依法处罚。 -/
def hazardousStoragePenalty (inSiteOrProtectedArea itemStored endangersSite : Bool) : Bool :=
  inSiteOrProtectedArea && itemStored && endangersSite

theorem hazardousStoragePenalty_accepts : hazardousStoragePenalty true true true = true := by decide

example : hazardousStoragePenalty true true true = true := by decide
example : hazardousStoragePenalty true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [河源市人才发展促进条例](原文/河源市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L30) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [10](河源市人才发展促进条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [12](河源市人才发展促进条例.lean#L25) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 14 条 · 鼓励事项](条文补录1501.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L55) · [第 17 条 · 义务](行为规范001.lean#L59) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 20 条 · 加强工作](条文补录1701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L63) · [第 22 条 · 会同办理](条文补录1201.lean#L13) · [第 23 条 · 会同办理](条文补录1201.lean#L26) · [第 24 条 · 支持职责核对](条文补录2801.lean#L13) · [第 25 条 · 义务](行为规范001.lean#L67) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L64) · [29](河源市人才发展促进条例.lean#L42) · [第 30 条 · 并列三项任务](条文补录1101.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L71) · [第 32 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 33 条 · 主体许可行为](条文补录901.lean#L25) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 35 条 · 并列三项任务](条文补录1101.lean#L65) · [第 36 条 · 并列三项任务](条文补录1101.lean#L78) · [第 37 条 · 制定编制主体](条文补录2201.lean#L12) · [第 38 条 · 职责分工事项](条文补录801.lean#L11) · [第 39 条 · 并列三项任务](条文补录1101.lean#L91) · [第 40 条 · 并列四项任务](条文补录1101.lean#L104) · [第 41 条 · 并列三项任务](条文补录1101.lean#L117) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 47 条 · 何时开始施行](条文补录001.lean#L14) |
| [河源市农村生活垃圾治理条例](原文/河源市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](河源市农村生活垃圾治理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L24) · [第 10 条 · 义务](行为规范001.lean#L28) · [第 11 条 · 直接负责事项](条文补录801.lean#L41) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 办理程度核对](条文补录2501.lean#L26) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 办理管理主体](条文补录2201.lean#L25) · [第 18 条 · 分项义务](条文补录301.lean#L68) · [第 19 条 · 禁止](行为规范001.lean#L36) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 禁止](行为规范001.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L44) · [第 23 条 · 义务](行为规范001.lean#L48) · [第 24 条 · 规划方案核对](条文补录1401.lean#L26) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 普遍禁止](条文补录701.lean#L27) · [第 28 条 · 并列义务](条文补录401.lean#L28) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 责令事项核对](条文补录2601.lean#L12) · [第 33 条 · 罚款上限](条文补录101.lean#L13) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [河源市制定地方性法规条例](原文/河源市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L109) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 义务](行为规范001.lean#L113) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 17 条 · 职责分工事项](条文补录801.lean#L56) · [第 18 条 · 制定编制主体](条文补录2201.lean#L51) · [第 19 条 · 义务](行为规范001.lean#L117) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 21 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 22 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 并列行为核对](条文补录2301.lean#L12) · [第 27 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L39) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 35 条 · 过半数](条文补录101.lean#L24) · [第 36 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 37 条 · 条件义务](条文补录401.lean#L41) · [第 38 条 · 并列行为核对](条文补录2301.lean#L26) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 40 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L26) · [43](河源市制定地方性法规条例.lean#L46) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 45 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 46 条 · 条件义务](条文补录401.lean#L54) · [第 47 条 · 过半数](条文补录101.lean#L37) · [第 48 条 · 可选决策程序](条文补录3101.lean#L68) · [第 49 条 · 可选办理方式](条文补录3101.lean#L82) · [第 50 条 · 过半数](条文补录101.lean#L50) · [第 51 条 · 条件许可行为](条文补录901.lean#L38) · [第 52 条 · 阶段义务](条文补录501.lean#L41) · [53](河源市制定地方性法规条例.lean#L13) · [第 54 条 · 报告报送要求](条文补录2401.lean#L24) · [第 55 条 · 报告报送要求](条文补录2401.lean#L37) · [第 56 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 57 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 58 条 · 可选决策程序](条文补录3101.lean#L96) · [第 59 条 · 报告报送要求](条文补录2401.lean#L50) · [第 60 条 · 分句条件义务](条文补录601.lean#L27) · [第 61 条 · 日数余量](条文补录001.lean#L40) · [第 62 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 64 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 65 条 · 过半数](条文补录101.lean#L63) · [第 66 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 67 条 · 日数余量](条文补录001.lean#L53) · [第 68 条 · 条件义务](条文补录401.lean#L67) · [第 69 条 · 报告报送要求](条文补录2401.lean#L63) · [第 70 条 · 条件许可行为](条文补录901.lean#L51) · [第 71 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 72 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 73 条 · 主体许可行为](条文补录901.lean#L64) · [第 74 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 75 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 76 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 77 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 78 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 79 条 · 何时开始施行](条文补录14201.lean#L28) |
| [河源市恐龙地质遗迹保护条例](原文/河源市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d) | 37 | [1](河源市恐龙地质遗迹保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 9 条 · 直接负责事项](条文补录801.lean#L86) · [第 10 条 · 组织职责核对](条文补录2801.lean#L65) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 义务](行为规范001.lean#L124) · [第 14 条 · 义务](行为规范001.lean#L128) · [第 15 条 · 日数余量](条文补录001.lean#L66) · [第 16 条 · 日数余量](条文补录001.lean#L80) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L132) · [第 20 条 · 义务](行为规范001.lean#L136) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 分句条件义务](条文补录601.lean#L53) · [第 23 条 · 普遍禁止](条文补录701.lean#L40) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 鼓励事项](条文补录1501.lean#L82) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 并列两项任务](条文补录1101.lean#L195) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L93) · [第 34 条 · 罚款区间](条文补录001.lean#L106) · [35](河源市恐龙地质遗迹保护条例.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 37 条 · 何时开始施行](条文补录001.lean#L119) |
| [河源市扬尘污染防治条例](原文/河源市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [5](河源市扬尘污染防治条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 义务](行为规范001.lean#L147) · [第 10 条 · 分项义务](条文补录301.lean#L122) · [第 11 条 · 义务](行为规范001.lean#L151) · [第 12 条 · 义务](行为规范001.lean#L155) · [13](河源市扬尘污染防治条例.lean#L32) · [14](河源市扬尘污染防治条例.lean#L56) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L159) · [22](河源市扬尘污染防治条例.lean#L73) · [第 23 条 · 义务](行为规范001.lean#L163) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 26 条 · 义务](行为规范001.lean#L167) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 罚款区间](条文补录001.lean#L132) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 罚款区间](条文补录001.lean#L155) · [31](河源市扬尘污染防治条例.lean#L87) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 33 条 · 何时开始施行](条文补录14401.lean#L14) |
| [河源市文明行为促进条例](原文/河源市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 适应关系核对](条文补录2701.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L66) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 6 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [7](河源市文明行为促进条例.lean#L11) · [8](河源市文明行为促进条例.lean#L30) · [9](河源市文明行为促进条例.lean#L50) · [第 10 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [11](河源市文明行为促进条例.lean#L73) · [12](河源市文明行为促进条例.lean#L91) · [第 13 条 · 引导职责核对](条文补录2801.lean#L78) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 16 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [17](河源市文明行为促进条例.lean#L109) · [18](河源市文明行为促进条例.lean#L126) · [19](河源市文明行为促进条例.lean#L144) · [20](河源市文明行为促进条例.lean#L160) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 23 条 · 按项核对政策支持](条文补录9301.lean#L63) · [24](河源市文明行为促进条例.lean#L181) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 26 条 · 并列公开核对](条文补录2301.lean#L54) · [第 27 条 · 并列义务](条文补录401.lean#L93) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录14401.lean#L28) |
| [河源市暴雨灾害预警与响应条例](原文/河源市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L158) · [3](河源市暴雨灾害预警与响应条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [5](河源市暴雨灾害预警与响应条例.lean#L24) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 逐年办理](条文补录1201.lean#L91) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 9 条 · 义务](行为规范001.lean#L197) · [第 10 条 · 普遍禁止](条文补录701.lean#L92) · [第 11 条 · 条件许可行为](条文补录901.lean#L90) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [13](河源市暴雨灾害预警与响应条例.lean#L48) · [第 14 条 · 村居委员会职责](条文补录701.lean#L105) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 17 条 · 及时办理](条文补录1201.lean#L104) · [第 18 条 · 村居委员会职责](条文补录701.lean#L118) · [19](河源市暴雨灾害预警与响应条例.lean#L61) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L205) · [22](河源市暴雨灾害预警与响应条例.lean#L74) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L209) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 26 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 28 条 · 并列两项任务](条文补录1101.lean#L273) · [29](河源市暴雨灾害预警与响应条例.lean#L87) · [第 30 条 · 结合情形核对](条文补录2701.lean#L25) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 加强工作](条文补录1701.lean#L90) · [第 33 条 · 组织活动](条文补录1701.lean#L103) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 37 条 · 何时开始施行](条文补录001.lean#L183) |
| [河源市电网建设和供电服务条例](原文/河源市电网建设和供电服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L174) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 办理程度核对](条文补录2501.lean#L65) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [7](河源市电网建设和供电服务条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L216) · [第 9 条 · 义务](行为规范001.lean#L220) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L224) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 15 条 · 规定要求核对](条文补录1401.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L228) · [17](河源市电网建设和供电服务条例.lean#L25) · [第 18 条 · 日数余量](条文补录001.lean#L196) · [第 19 条 · 组织职责核对](条文补录2801.lean#L117) · [第 20 条 · 日数余量](条文补录001.lean#L215) · [第 21 条 · 并列义务](条文补录401.lean#L119) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 条件义务](条文补录401.lean#L132) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 免费办理](条文补录1201.lean#L117) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 27 条 · 禁止](行为规范001.lean#L232) · [第 28 条 · 义务](行为规范001.lean#L236) · [第 29 条 · 条件义务](条文补录401.lean#L145) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 31 条 · 同版引款前件](条文补录10201.lean#L12) · [32](施行日期.lean#L1) |
| [河源市革命旧址保护条例](原文/河源市革命旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [3](河源市革命旧址保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 义务](行为规范001.lean#L243) · [第 9 条 · 并列两项任务](条文补录1101.lean#L286) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 数量下限](条文补录101.lean#L78) · [第 14 条 · 鼓励事项](条文补录1501.lean#L180) · [第 15 条 · 主体许可行为](条文补录901.lean#L103) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 会同职责核对](条文补录2801.lean#L130) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L247) · [第 20 条 · 日数余量](条文补录001.lean#L230) · [第 21 条 · 期限余量](数值规则.lean#L63) · [第 22 条 · 会同办理](条文补录1201.lean#L143) · [第 23 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 24 条 · 职责分工事项](条文补录801.lean#L161) · [第 25 条 · 分项义务](条文补录301.lean#L190) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 条件义务](条文补录401.lean#L171) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [31](河源市革命旧址保护条例.lean#L29) · [32](河源市革命旧址保护条例.lean#L42) · [第 33 条 · 禁止行为](条文补录001.lean#L244) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 37 条 · 鼓励事项](条文补录1501.lean#L208) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L130) · [44](河源市革命旧址保护条例.lean#L56) · [45](河源市革命旧址保护条例.lean#L69) · [第 46 条 · 罚款上限](条文补录101.lean#L93) · [第 47 条 · 何时开始施行](条文补录001.lean#L265) |
| [河源市农业气候资源保护和开发利用条例](原文/河源市农业气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L82) · [第 9 条 · 义务](行为规范001.lean#L86) · [第 10 条 · 并列四项任务](条文补录1101.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L90) · [第 12 条 · 义务](行为规范001.lean#L94) · [第 13 条 · 并列四项任务](条文补录1101.lean#L143) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L98) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 17 条 · 加强工作](条文补录1701.lean#L25) · [第 18 条 · 并列三项任务](条文补录1101.lean#L156) · [第 19 条 · 并列四项任务](条文补录1101.lean#L169) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L102) · [第 23 条 · 并列两项任务](条文补录1101.lean#L182) · [第 24 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L27) |
| [河源市新丰江水库水质保护条例](原文/河源市新丰江水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 公告发布主体](条文补录2201.lean#L64) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 可选行为记录](条文补录9901.lean#L12) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 9 条 · 鼓励事项](条文补录1501.lean#L110) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 12 条 · 并列四项任务](条文补录1101.lean#L208) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 17 条 · 义务](行为规范001.lean#L174) · [第 18 条 · 并列三项任务](条文补录1101.lean#L221) · [第 19 条 · 并列两项任务](条文补录1101.lean#L234) · [第 20 条 · 直接负责事项](条文补录801.lean#L116) · [第 21 条 · 义务](行为规范001.lean#L178) · [第 22 条 · 加强工作](条文补录1701.lean#L77) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 25 条 · 并列三项任务](条文补录1101.lean#L247) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 28 条 · 并列四项任务](条文补录1101.lean#L260) · [第 29 条 · 协同职责核对](条文补录2801.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L186) · [第 32 条 · 会同办理](条文补录1201.lean#L65) · [第 33 条 · 义务](行为规范001.lean#L190) · [第 34 条 · 会同办理](条文补录1201.lean#L78) · [第 35 条 · 罚款区间](数值规则.lean#L50) · [第 36 条 · 罚款区间](条文补录001.lean#L168) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
