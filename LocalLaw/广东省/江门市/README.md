# 江门市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 716 / 716 个可计条号，其中 697 条涉及具体规则，另有 19 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [江门市侨乡广府菜传承发展条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb)

索引公布日 2023-04-11，施行日 2023-05-01。

> 第三条　侨乡广府菜传承发展坚持政府引导、市场主导、公众参与、融合发展的原则。

[第 3 条 · 传承发展原则 · 查看 Lean 形式化](江门市侨乡广府菜传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传承发展原则。坚持政府引导、市场主导、公众参与、融合发展。 -/
def cuisineDevelopmentPrinciplesRule (governmentGuidance marketLeadership publicParticipation integratedDevelopment : Bool) : Bool :=
  governmentGuidance && marketLeadership && publicParticipation && integratedDevelopment

theorem cuisineDevelopmentPrinciples : cuisineDevelopmentPrinciplesRule true true true true = true := by decide

example : cuisineDevelopmentPrinciplesRule true true true true = true := by decide
example : cuisineDevelopmentPrinciplesRule true true true false = false := by decide
```

</details>

### [江门市出租屋治安和消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5)

索引公布日 2026-04-02，施行日 2026-05-01。

> 第二条　本条例适用于本市行政区域内的出租屋治安和消防安全管理活动。
> 本条例所称的出租屋，是指出租用于居住或者兼用于居住的房屋，不包括旅馆业客房、民宿、公共租赁住房、保障性租赁住房。
> 本条例所称出租人，包括房屋所有权人、有权的转租人、实际管理人。

[第 2 条 · 第二款 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。居住或兼用且不落入四类排除 -/
def art2Rule (residential mixed hotel homestay publicRental subsidized : Bool) : Bool := (residential || mixed) && !(hotel || homestay || publicRental || subsidized)

theorem excluded_lodging_is_outside (residential mixed hotel homestay publicRental subsidized : Bool) : art2Rule residential mixed hotel homestay publicRental subsidized = ((residential || mixed) && !(hotel || homestay || publicRental || subsidized)) := by rfl

example : art2Rule false true false false false false = true := by decide
example : art2Rule true false false true false false = false := by decide
```

</details>

> 第十一条　在出租屋治安和消防安全管理过程中获悉相关信息的单位和个人，应当依法做好保密工作，不得非法使用、加工、传输，不得非法买卖、公开或者提供给他人。

[第 11 条 · 保密义务 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保密义务。管理中获悉相关信息且违法处理或披露时触及禁止 -/
def art11Rule (learned unlawfulProcessing unlawfulDisclosure : Bool) : Bool := learned && (unlawfulProcessing || unlawfulDisclosure)

theorem unlawful_information_handling (learned unlawfulProcessing unlawfulDisclosure : Bool) : art11Rule learned unlawfulProcessing unlawfulDisclosure = (learned && (unlawfulProcessing || unlawfulDisclosure)) := by rfl

example : art11Rule true false true = true := by decide
example : art11Rule true false false = false := by decide
```

</details>

> 第十四条　出租屋治安信息可以通过以下途径报送：
> （一）省租赁房屋治安管理信息系统；
> （二）出租屋所在地派出所、社区警务室或者受公安机关委托的镇人民政府、街道办事处。
> 公安机关应当在其办事窗口、网站公布有关出租屋治安信息报送指南，简化办事程序，免费办理出租屋治安信息登记。

[第 14 条 · 第一款报送途径 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款报送途径。省系统、所在地派出所或警务室、受委托镇街为列明途径 -/
def art14Rule (system police policeOffice townOrStreet delegated : Bool) : Bool := system || police || policeOffice || (townOrStreet && delegated)

theorem reporting_channel_conditions (system police policeOffice townOrStreet delegated : Bool) : art14Rule system police policeOffice townOrStreet delegated = (system || police || policeOffice || (townOrStreet && delegated)) := by rfl

example : art14Rule false false false true true = true := by decide
example : art14Rule false false false true false = false := by decide
```

</details>

> 第十七条　承租人应当遵守以下规定：
> （一）提供姓名、身份证件的种类和号码、联系方式，不得提供虚假个人信息；承租人为单位的，还应当提供单位名称、统一社会信用代码、联系人以及联系方式；
> （二）配合公安机关、消防救援部门、镇人民政府、街道办事处等有关单位的监督、检查；
> （三）不得留宿无合法有效身份证件的人员；
> （四）不得利用出租屋从事违法犯罪和违背公序良俗的活动；
> （五）发现共同居住人有违法犯罪嫌疑的，及时向所在地公安机关报告；
> （六）不得擅自改变出租屋的使用性质、房屋结构；
> （七）规范使用电器、燃气，配合燃气入户安全检查；
> （八）发现出租屋存在火灾隐患的，应当及时消除或者通知出租人及时消除；
> （九）法律、法规规定的其他义务。
> 实际居住人应当参照前款规定履行相关义务。

[第 17 条 · 第一款第一项 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项。身份信息真实齐全且单位另提供单位资料 -/
def art17Rule (basic truthful organization organizationDetails : Bool) : Bool := basic && truthful && (!organization || organizationDetails)

theorem tenant_information_requirements (basic truthful organization organizationDetails : Bool) : art17Rule basic truthful organization organizationDetails = (basic && truthful && (!organization || organizationDetails)) := by rfl

example : art17Rule true true false false = true := by decide
example : art17Rule true true true false = false := by decide
```

</details>

> 第二十一条　镇人民政府、街道办事处应当落实网格化管理措施，加强日常监督；协助公安机关做好出租屋以及租赁当事人信息采集、登记和动态更新工作；建立消防安全检查制度，定期开展出租屋消防安全检查；组织开展治安和消防安全宣传教育。

[第 21 条 · 镇街职责 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇街职责。网格管理和日常监督、信息工作协助、检查制度与定期检查以及宣传教育均为镇街职责 -/
def townshipAdministrationComplete
    (grid supervision records system periodic education : Bool) : Bool :=
  grid && supervision && records && system && periodic && education

theorem periodic_checks_do_not_replace_system :
    townshipAdministrationComplete true true true false true true = false := by decide

example : townshipAdministrationComplete true true true true true true = true := by decide
example : townshipAdministrationComplete true true true true false true = false := by decide
```

</details>

> 第二十二条　公安机关、消防救援部门应当指导镇人民政府、街道办事处制定出租屋应急处置预案，出租屋发生涉及治安或者消防安全突发事件时，应当及时出警，联合镇人民政府、街道办事处依法处置。

[第 22 条 · 突发事件处置义务 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件处置义务。出租屋发生治安或消防安全突发事件时触发及时出警和联合处置 -/
def art22Rule (rental publicOrder fireSafety : Bool) : Bool := rental && (publicOrder || fireSafety)

theorem incident_response_trigger (rental publicOrder fireSafety : Bool) : art22Rule rental publicOrder fireSafety = (rental && (publicOrder || fireSafety)) := by rfl

example : art22Rule true false true = true := by decide
example : art22Rule false true true = false := by decide
```

</details>

> 第二十三条　出租屋实行分类分级管理。公安机关应当根据租期长短进行分类，按照居住人员、经营规模和方式、案件警情发生量、治安环境等要素标准实行动态分级管理。

[第 23 条 · 分类分级 · 查看 Lean 形式化](江门市出租屋治安和消防安全管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类分级。以租期分类，并依据居住人员、经营、案件警情和治安环境等动态分级 -/
def rentalClassificationAndGrading
    (durationClassification dynamicGrading residents operations incidents environment : Bool) : Bool :=
  durationClassification && dynamicGrading && residents && operations && incidents && environment

theorem duration_classification_requires_dynamic_grading :
    rentalClassificationAndGrading true false true true true true = false := by decide

example : rentalClassificationAndGrading true true true true true true = true := by decide
example : rentalClassificationAndGrading false true true true true true = false := by decide
```

</details>

### [江门市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d)

按索引 2024-10-15 公布版本，2024-10-15 施行。

> 第五十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 54 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](江门市制定地方性法规条例.lean#L13)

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

### [江门市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358)

索引公布日 2023-10-10，施行日 2023-10-10。

> 第三条　本市市容和环境卫生工作坚持统一领导、分区负责、公众参与、社会监督的原则，实行科学化、规范化、精细化的管理。

[第 3 条 · 市容环卫工作原则 · 查看 Lean 形式化](江门市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫工作原则。坚持统一领导、分区负责、公众参与和社会监督。 -/
def sanitationWorkPrinciplesRule (unifiedLeadership districtResponsibility publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && districtResponsibility && publicParticipation && socialOversight

theorem sanitationWorkPrinciples : sanitationWorkPrinciplesRule true true true true = true := by decide

example : sanitationWorkPrinciplesRule true true true true = true := by decide
example : sanitationWorkPrinciplesRule true true true false = false := by decide
```

</details>

> 第十三条　责任人应当在市容和环境卫生责任区内履行下列责任：
> （一）保持市容整洁，无乱摆设、乱搭建、乱张贴、乱涂写、乱刻画、乱拉挂、乱堆放等行为；
> （二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无鼠蝇蚊蟑等病媒生物和白蚁孳生地；
> （三）保持水域卫生整洁，不得将废弃物排入水体，采取设置水面漂浮物拦截装置等措施防止漂浮物流出责任区；
> （四）按照规定设置环境卫生设施，并保持其整洁、完好；
> （五）按照规定分类投放生活垃圾。
> 责任人可以自行履行市容和环境卫生责任区责任，也可以委托他人履行。

[第 13 条 · 责任履行方式 · 查看 Lean 形式化](江门市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任履行方式。责任人可以自行履行责任区责任，也可以委托他人履行。 -/
def permittedServiceMode (personal delegated : Bool) : Bool :=
  personal || delegated

theorem delegationIsPermitted (personal : Bool) :
    permittedServiceMode personal true = true := by
  cases personal <;> decide

example : permittedServiceMode true false = true := by decide
example : permittedServiceMode false false = false := by decide
```

</details>

### [江门市城市建筑外立面管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd)

索引公布日 2024-08-02，施行日 2024-09-01。

> 第十四条　既有居住建筑的窗户、阳台设置防盗防护安全设施的，倡导、鼓励采用内侧安装或者隐形防护网等方式设置。
> 城市快速路、穿城公路、城市主次干道等城市主要道路，轨道交通线路两侧和重点区域居住建筑外立面的窗户、阳台、观景台等设置防盗防护安全设施的，应当采用内侧安装或者隐形防护网等方式，不得超出建筑外墙（外沿）或者栏板（杆）。
> 居住建筑设置防盗网等设施时，应当根据逃生和灭火救援需要预留或者另行设置逃生窗口，鼓励配置辅助疏散逃生设施。
> 除有特殊安防要求外，非居住建筑不得设置防盗网等影响逃生和灭火救援的障碍物。

[第 14 条 · 第二款规定的居住建筑外立面边界 · 查看 Lean 形式化](江门市城市建筑外立面管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的居住建筑外立面边界。对位于城市主要道路或轨道交通线路两侧，或者位于重点区域的居住建筑，适用设施不得超出建筑外墙（外沿）或者栏板（杆）。以相应界限的核定结果作为输入。 -/
def facadeBoundaryRequired (residential nearMajorRoad nearRail inKeyArea : Bool) : Bool :=
  residential && (nearMajorRoad || nearRail || inKeyArea)

def facadeBoundarySatisfied (residential nearMajorRoad nearRail inKeyArea withinBoundary : Bool) : Bool :=
  !facadeBoundaryRequired residential nearMajorRoad nearRail inKeyArea || withinBoundary

theorem exceedingBoundaryInKeyAreaFails (nearMajorRoad nearRail : Bool) :
    facadeBoundarySatisfied true nearMajorRoad nearRail true false = false := by
  cases nearMajorRoad <;> cases nearRail <;> decide

example : facadeBoundarySatisfied true true false false true = true := by decide
example : facadeBoundarySatisfied true false true false false = false := by decide
example : facadeBoundarySatisfied false true true true false = true := by decide
```

</details>

### [江门市市区山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8)

索引公布日 2026-04-02，施行日 2026-04-02。

> 第五条　自然资源主管部门负责市区山体保护的规划管理，并对山体保护规划范围内采石、挖砂、取土及林地上的林木采伐、改变林地用途和破坏植被等行为进行监督管理。
> 城市管理综合执法部门负责对市区城镇开发边界内在山体保护规划范围非林地上破坏植被的行为进行监督管理，并根据城市综合执法职责，对违反山体保护的行为进行查处。
> 发展改革、公安、民政、财政、生态环境、住房城乡建设、交通运输、水利、农业农村、文化广电旅游体育、宗教、人防等主管部门，在各自职责范围内对山体保护实施监督管理。

[第 5 条 · 前两款的破坏植被监督分工 · 查看 Lean 形式化](江门市市区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款的破坏植被监督分工。保护规划内林地由自然资源主管部门监管；城镇开发边界内规划范围的非林地由城管综合执法部门监管 -/
inductive VegetationSupervisor where
  | naturalResources | urbanEnforcement | unspecified
  deriving DecidableEq

def responsibleForVegetationDamage
    (inPlan forest urbanBoundary : Bool) : VegetationSupervisor :=
  if inPlan && forest then .naturalResources
  else if inPlan && urbanBoundary then .urbanEnforcement
  else .unspecified

theorem non_forest_supervision_requires_urban_boundary :
    responsibleForVegetationDamage true false false = .unspecified := by decide

example : responsibleForVegetationDamage true true false = .naturalResources := by decide
example : responsibleForVegetationDamage true false true = .urbanEnforcement := by decide
```

</details>

> 第十六条　重点保护山体禁止建设区内不得开发建设。
> 重点保护山体限制建设区内不得建设与山体规划功能配套设施无关的项目，但以下情形除外：
> （一）国家重大项目建设；
> （二）军事国防、防灾减灾救灾、疫情防控等活动及其相关的必要设施修筑；
> （三）必须且无法避让、符合县级以上国土空间规划的线性基础设施、通讯和防洪、供水设施建设；已有的合法水利、交通运输等设施运行维护改造。
> 涉及生态保护红线范围内的项目，按照生态保护红线有关规定管理。

[第 16 条 · 第一二款非敏感例外 · 查看 Lean 形式化](江门市市区山体保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一二款非敏感例外。禁止区不得开发，限制区可建设配套项目、重大项目和满足条件的线性基础设施等 -/
def allowedUnderSelectedMountainRules
    (prohibited restricted compatible major linear necessary unavoidable conforms : Bool) : Bool :=
  !prohibited && (!restricted || compatible || major ||
    (linear && necessary && unavoidable && conforms))

theorem prohibited_zone_blocks_projects
    (restricted compatible major linear necessary unavoidable conforms : Bool) :
    allowedUnderSelectedMountainRules true restricted compatible major linear necessary
      unavoidable conforms = false := by rfl

example : allowedUnderSelectedMountainRules false true false false true true true true = true := by decide
example : allowedUnderSelectedMountainRules false true false false true true false true = false := by decide
```

</details>

> 第十七条　市区山体保护实行责任单位制度。山体权属单位或者管理单位是山体保护的责任单位。既有权属单位又有管理单位的，管理单位是责任单位。权属单位、管理单位之间另有约定的，从其约定。同一山体有多个权属单位的，各自负责权属范围内的山体保护工作。

[第 17 条 · 责任主体优先顺序 · 查看 Lean 形式化](江门市市区山体保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任主体优先顺序。有约定从约定；无约定时管理单位优先，其次权属单位 -/
def responsibleUnit (agreement manager owner : Option Nat) : Option Nat :=
  agreement.orElse (fun _ => manager.orElse (fun _ => owner))

theorem manager_prevails_without_agreement (manager owner : Nat) :
    responsibleUnit none (some manager) (some owner) = some manager := by rfl

example : (responsibleUnit (some 1) (some 2) (some 3) == some 1) = true := by decide
example : (responsibleUnit none (some 2) (some 3) == some 3) = false := by decide
```

</details>

> 第二十四条　违反本条例第十五条规定，在市区山体保护规划范围内有下列情形之一的，由有关部门按照以下情形处理；构成犯罪的，依法追究刑事责任：
> （一）擅自采石、挖砂、取土的，由自然资源主管部门依照《中华人民共和国矿产资源法》等有关法律法规予以处理。致使森林、林木、林地受到毁坏的，由自然资源主管部门依照《中华人民共和国森林法》等有关法律法规予以处理。
> （二）未取得建设工程规划许可证或者违反建设工程规划许可证规定进行建设的，由市人民政府指定的部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下的罚款。
> （三）随意倾倒、抛撒、堆放、填埋垃圾的，由市人民政府指定的部门按照职责依照相关法律法规予以处理。
> （四）擅自采伐林木，在非指定区域内建造坟墓以及实施其他损害山体行为的，由自然资源、民政等主管部门依照相关法律法规予以处理。
> （五）损毁、擅自移动界桩或者其他保护标识的，由有关主管部门责令恢复原状；构成违反治安管理行为的，依法给予治安管理处罚。

[第 24 条 · 第二项所列罚款区间 · 查看 Lean 形式化](江门市市区山体保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项所列罚款区间。罚款占建设工程造价百分之五至百分之十，含端点 -/
def withinConstructionFineRate (cost fine : Nat) : Bool :=
  decide (5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost)

theorem construction_fine_at_lower_boundary :
    withinConstructionFineRate 100 5 = true := by decide

example : withinConstructionFineRate 100 10 = true := by decide
example : withinConstructionFineRate 100 11 = false := by decide
```

</details>

### [江门市户外广告设施和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308)

索引公布日 2018-10-10，施行日 2018-12-01。

> 第六条　本条例规定的行政处罚以及相关的行政强制措施，在实行城市管理综合执法的区域，依法由城市管理综合执法部门实施。

[第 6 条 · 实行城市管理综合执法的区域 · 查看 Lean 形式化](江门市户外广告设施和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行城市管理综合执法的区域。本条例规定的行政处罚及相关行政强制措施依法由城市管理综合执法部门实施。 -/
inductive EnforcementMeasure where
  | penaltyUnderOrdinance
  | relatedCompulsoryMeasure
  | other

def integratedDepartmentAssigned
    (integratedArea : Bool) (measure : EnforcementMeasure) : Bool :=
  match measure with
  | .penaltyUnderOrdinance | .relatedCompulsoryMeasure => integratedArea
  | .other => false

theorem coveredMeasuresInIntegratedArea :
    integratedDepartmentAssigned true .penaltyUnderOrdinance = true ∧
    integratedDepartmentAssigned true .relatedCompulsoryMeasure = true := by
  decide

example : integratedDepartmentAssigned true .relatedCompulsoryMeasure = true := by decide
example : integratedDepartmentAssigned false .penaltyUnderOrdinance = false := by decide
example : integratedDepartmentAssigned true .other = false := by decide
```

</details>

### [江门市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第四条　扬尘污染防治坚持政府主导、属地管理、防治结合、公众参与、损害担责的原则。

[第 4 条 · 防治原则 · 查看 Lean 形式化](江门市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治原则。坚持政府主导、属地管理、防治结合、公众参与、损害担责。 -/
def dustControlPrinciplesRule (governmentLead territorialManagement preventionAndControl publicParticipation liabilityForHarm : Bool) : Bool :=
  governmentLead && territorialManagement && preventionAndControl && publicParticipation && liabilityForHarm

theorem dustControlPrinciples : dustControlPrinciplesRule true true true true true = true := by decide

example : dustControlPrinciplesRule true true true true true = true := by decide
example : dustControlPrinciplesRule true true true true false = false := by decide
```

</details>

> 第六条　生态环境主管部门对本行政区域内扬尘污染防治实施统一监督管理，协调其他相关主管部门履行管理职责，负责工业企业物料堆场（仓库）扬尘污染防治的监督管理工作。
> 住房城乡建设主管部门负责房屋建筑和市政基础设施工程施工活动、商品预拌混凝土和预拌砂浆生产活动、已确定建设单位的房屋建筑和市政基础设施工程建设用地等扬尘污染防治的监督管理工作。
> 交通运输主管部门负责公路、港口码头等交通基础设施的建设、维修、拆除等施工活动和使用裸地停车场扬尘污染防治，以及所辖公路养护清扫保洁和绿化工程、绿化作业，交通运输工程建设用地，港口码头物料堆场等扬尘污染防治的监督管理工作。
> 水行政主管部门负责水利工程建设和拆除等施工活动、河道管理范围内砂石堆放场、水利工程建设用地等扬尘污染防治的监督管理工作。
> 自然资源主管部门负责除农村村民非法占用土地所建住宅外的违法用地建（构）筑物拆除工程，矿山开采、矿山地质环境治理项目和未确定建设单位的建设用地等扬尘污染防治的监督管理工作。
> 城市管理综合执法主管部门负责市政公用设施维修、城市内违反城乡规划的建（构）筑物拆除、城市公共绿化作业、城市道路清扫保洁、城市生活垃圾运输以及建筑垃圾消纳场（含临时）等扬尘污染防治的监督管理工作。
> 农业农村主管部门负责农业生产活动排放大气污染物和秸秆等农业废弃物综合利用的监督管理工作。
> 公安交通管理部门负责依法查处余泥渣土、建筑垃圾等易产生扬尘物料运输车辆违反禁行、限行区域和时间通行的道路交通违法行为。
> 发展改革、工业和信息化、财政等其他相关主管部门根据各自职责做好扬尘污染防治的监督管理工作。

[第 6 条 · 部分主管部门分工 · 查看 Lean 形式化](江门市扬尘污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分主管部门分工。工业企业物料堆场由生态环境部门监管，房屋建筑施工由住建部门监管，水利工程施工由水行政部门监管。 -/
inductive DustActivity where
  | industrialStockpile | buildingConstruction | waterWorks

inductive DustAuthority where
  | ecology | housing | water
  deriving DecidableEq

def dustAuthority : DustActivity → DustAuthority
  | .industrialStockpile => .ecology
  | .buildingConstruction => .housing
  | .waterWorks => .water

theorem dustJurisdictionAssignments :
    dustAuthority .industrialStockpile = .ecology ∧
    dustAuthority .buildingConstruction = .housing ∧
    dustAuthority .waterWorks = .water := ⟨rfl, rfl, rfl⟩

example : dustAuthority .waterWorks = .water := rfl
example : dustAuthority .industrialStockpile ≠ .housing := by decide
```

</details>

> 第十四条　房屋建筑和市政基础设施工程施工单位施工时，除符合本条例第十三条规定以外，还应当落实下列扬尘污染防治要求：
> （一）施工工地建筑结构脚手架外侧应当设置符合标准的密目防尘网或者防尘布。
> （二）对建（构）筑物、脚手架、高处平台等进行建筑垃圾清理时，应当采取洒水等扬尘污染防治措施；楼层内清扫出的建筑垃圾，应当密封清运，禁止高空抛掷、扬撒。

[第 14 条 · 楼层内建筑垃圾清运 · 查看 Lean 形式化](江门市扬尘污染防治条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 楼层内建筑垃圾清运。楼层内清扫出的建筑垃圾应当密封清运，禁止高空抛掷和扬撒。 -/
def floorWasteRemovalComplies (sealed dumpedFromHeight scattered : Bool) : Bool :=
  sealed && !dumpedFromHeight && !scattered

theorem unsealedRemovalFails (dumpedFromHeight scattered : Bool) :
    floorWasteRemovalComplies false dumpedFromHeight scattered = false := rfl

example : floorWasteRemovalComplies true false false = true := by decide
example : floorWasteRemovalComplies true true false = false := by decide
```

</details>

> 第十六条　道路建设项目施工单位施工时，除符合本条例第十三条规定以外，还应当落实下列扬尘污染防治要求：
> （一）道路路肩、边坡等裸露地面应当根据场地使用情况，分别采取硬化、绿化或者防尘材料覆盖等扬尘污染防治措施。
> （二）施工期间应当按照公安交通管理部门审批的工地现场临时交通封闭方案的要求，做好现场围蔽工作。
> （三）道路、管线敷设和管网工程施工应当采取分段开挖、分段回填的方式施工。已回填的沟槽，应当采取洒水、覆盖等有效扬尘污染防治措施。
> （四）实施挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水、喷雾等有效扬尘污染防治措施。
> （五）使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘。

[第 16 条 · 道路等施工的分段作业与回填后防尘 · 查看 Lean 形式化](江门市扬尘污染防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路等施工的分段作业与回填后防尘。道路、管线敷设和管网工程须分段开挖、分段回填，已回填的沟槽须采取有效扬尘防治措施。 -/
def trenchWorkComplies
    (stagedExcavation stagedBackfill alreadyBackfilled dustControl : Bool) : Bool :=
  stagedExcavation && stagedBackfill && (!alreadyBackfilled || dustControl)

theorem backfilledTrenchNeedsDustControl :
    trenchWorkComplies true true true false = false := by decide

example : trenchWorkComplies true true true true = true := by decide
example : trenchWorkComplies true false false true = false := by decide
```

</details>

### [江门市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7)

索引公布日 2026-01-29，施行日 2026-02-01。

> 第十四条　在维护公共卫生方面，应当遵守下列规定：
> （一）维护公共场所干净、整洁，不得乱扔果皮、纸屑、烟蒂、包装袋等废弃物。
> （二）保持公共厕所卫生，文明如厕，便后及时冲洗。
> （三）减少垃圾产生，按规定分类投放生活垃圾。
> （四）养成良好的个人卫生习惯，不得随地吐痰、便溺；咳嗽、打喷嚏时遮掩口鼻；患有传染性呼吸道疾病时佩戴口罩。
> （五）突发公共卫生事件防疫期间，遵守佩戴口罩、保持社交距离等防疫规定，配合相关检验、隔离、治疗等防疫措施，如实提供有关情况。
> （六）不得在禁止吸烟场所吸烟，在非禁止吸烟场所吸烟时合理避开他人，并将烟头完全熄灭后投入指定的收集容器。
> （七）不得在城市市区内违规饲养家禽家畜。
> （八）其他维护公共卫生的文明行为规范。

[第 14 条 · 第六项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项。吸烟须在非禁烟场所且合理避开他人、彻底熄灭并投进指定容器 -/
def art14Rule (prohibited avoidOthers extinguished designatedContainer : Bool) : Bool := !prohibited && avoidOthers && extinguished && designatedContainer

theorem smoking_conduct_conditions (prohibited avoidOthers extinguished designatedContainer : Bool) : art14Rule prohibited avoidOthers extinguished designatedContainer = (!prohibited && avoidOthers && extinguished && designatedContainer) := by rfl

example : art14Rule false true true true = true := by decide
example : art14Rule false true false true = false := by decide
```

</details>

> 第十七条　在维护生态环境方面，应当遵守下列规定：
> （一）爱护公共花草树木，不得采摘花果、攀折树枝；不得损坏绿地。
> （二）保护水体环境，不得向海洋、江河、湖泊、运河、渠道、水库等水体和沿岸丢弃废弃物及违法排放水污染物。
> （三）保护大气环境，不得在禁止区域内露天烧烤；不得在露天场所和垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；采取洒水、覆盖等措施防治土方作业扬尘，密闭运输易产生扬尘的物料。
> （四）爱护野生动物，不得非法猎捕、交易、运输和食用野生动物。
> （五）适龄公民，除丧失劳动能力者外，应当参加义务植树活动。
> （六）其他维护生态环境的文明行为规范。

[第 17 条 · 第五项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。适龄公民须参加义务植树，丧失劳动能力者除外 -/
def art17Rule (citizen eligibleAge lostWorkCapacity : Bool) : Bool := citizen && eligibleAge && !lostWorkCapacity

theorem tree_planting_exception (citizen eligibleAge lostWorkCapacity : Bool) : art17Rule citizen eligibleAge lostWorkCapacity = (citizen && eligibleAge && !lostWorkCapacity) := by rfl

example : art17Rule true true false = true := by decide
example : art17Rule true true true = false := by decide
```

</details>

> 第十八条　在维护社区和谐方面，应当遵守下列规定：
> （一）遵守社区居民公约、管理规约，配合社区工作者、物业服务企业依照有关规定开展的服务和管理工作。
> （二）爱护公用设施设备。
> （三）不得从建筑物中向外抛掷物品。
> （四）在室内进行装修、装饰作业应当控制作业时间，开展娱乐、健身等活动，应当控制音量，避免干扰周边居民正常生活。
> （五）爱护无障碍设施，保持无障碍通道和其他公共通道畅通；不得在公共通道、楼梯间、屋顶、架空层等公共空间堆放物品。
> （六）不得损坏、挪用或者擅自拆除、停用消防设施、器材，不得埋压、圈占、遮挡消火栓或者占用防火间距，不得占用、堵塞、封闭疏散通道、安全出口、消防车通道。
> （七）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全；不得在建筑物内及其公共通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电。
> （八）不得在阳台外、窗外悬挂物品影响城市容貌。
> （九）浇花、晾晒衣物、清洗窗户、清洗阳台以及空调向室外排水等避免干扰他人。
> （十）不得在公共场所上空、楼宇之间新建架空管线设施影响城市容貌。
> （十一）不得圈占公共绿地种植蔬菜等农作物。
> （十二）其他维护社区和谐的文明行为规范。

[第 18 条 · 第八项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项。阳台外或窗外悬挂物品影响城市容貌时禁止 -/
def art18Rule (balcony window affectsAppearance : Bool) : Bool := (balcony || window) && affectsAppearance

theorem exterior_hanging_conditions (balcony window affectsAppearance : Bool) : art18Rule balcony window affectsAppearance = ((balcony || window) && affectsAppearance) := by rfl

example : art18Rule false true true = true := by decide
example : art18Rule true false false = false := by decide
```

</details>

> 第十九条　在文明观赏方面，自觉遵守下列规定：
> （一）遵守相关制度和礼仪规范，爱护场馆设施，保持场馆清洁。
> （二）参观展览会、博览会和观看文艺演出、体育比赛等，遵守活动现场秩序，不得乱丢垃圾；成年人教育、引导随行未成年人遵循参观、观看礼仪。
> （三）遵守场馆关于拍照、录音、录像以及闪光灯使用的规定。
> （四）观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明观演、助威。
> （五）其他应当遵守的文明观赏行为规范。

[第 19 条 · 第二项成年人引导义务 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项成年人引导义务。参加列明类型活动的成年人应引导随行未成年人遵守礼仪 -/
def art19Rule (coveredEvent adult accompanyingMinor : Bool) : Bool := coveredEvent && adult && accompanyingMinor

theorem minor_etiquette_guidance (coveredEvent adult accompanyingMinor : Bool) : art19Rule coveredEvent adult accompanyingMinor = (coveredEvent && adult && accompanyingMinor) := by rfl

example : art19Rule true true true = true := by decide
example : art19Rule true true false = false := by decide
```

</details>

> 第二十条　在维护医疗秩序方面，应当遵守下列规定：
> （一）文明就医，尊重医务人员，遵守各项诊疗服务制度，配合开展诊疗活动，保持诊疗场所的整洁和安静。
> （二）医务人员应当遵守临床诊疗技术规范以及医学伦理规范。
> （三）维护正常医疗秩序，通过合法途径处理医疗纠纷。
> （四）患有传染病或者与传染病患者密切接触的，依法配合相关检验检疫、隔离治疗、健康管理等措施，如实提供有关情况。
> （五）医务人员应当关心爱护、平等对待患者，尊重患者的知情权、同意权，保护患者隐私和个人信息，维护患者合法权益。
> （六）其他维护医疗秩序的文明行为规范。

[第 20 条 · 第三项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。处理医疗纠纷须通过合法途径 -/
def art20Rule (medicalDispute lawfulChannel : Bool) : Bool := !medicalDispute || lawfulChannel

theorem medical_dispute_legal_channels (medicalDispute lawfulChannel : Bool) : art20Rule medicalDispute lawfulChannel = (!medicalDispute || lawfulChannel) := by rfl

example : art20Rule true true = true := by decide
example : art20Rule true false = false := by decide
```

</details>

> 第二十二条　在文明旅游方面，自觉遵守下列规定：
> （一）尊重当地文化传统、宗教信仰、风俗习惯。
> （二）爱护文物古迹以及其他历史文化遗产，不得乱刻画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像。
> （三）爱护景区景点公共设施、花草树木，维护景区景点环境。
> （四）遵守景区景点秩序，服从管理。
> （五）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游。
> （六）文明露营，爱护营地环境，不得随意丢弃垃圾；严格遵守防火规定，防止火灾发生。
> （七）其他应当遵守的文明旅游行为规范。

[第 22 条 · 第五项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。旅行社和导游须告知规范、讲解注意事项和引导文明旅游 -/
def art22Rule (agency guide norms precautions guidance : Bool) : Bool := !(agency || guide) || (norms && precautions && guidance)

theorem tourism_briefing_duties (agency guide norms precautions guidance : Bool) : art22Rule agency guide norms precautions guidance = (!(agency || guide) || (norms && precautions && guidance)) := by rfl

example : art22Rule false true true true true = true := by decide
example : art22Rule true false true false true = false := by decide
```

</details>

> 第二十三条　在文明经营方面，应当遵守下列规定：
> （一）诚信经营。
> （二）明码标价。
> （三）礼貌待客。
> （四）依法依规开展广告宣传。
> （五）不得强制交易。
> （六）不得制作、销售假冒伪劣商品。
> （七）不得违反消防技术标准要求生产、储存、运输、销售、使用、销毁易燃易爆危险品，不得在不符合消防技术标准要求的生产、储存、经营场所内居住。
> （八）其他应当遵守的文明经营行为规范。

[第 23 条 · 第一至六项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至六项。经营须诚信标价礼貌、广告合规并禁止强制交易及产销假劣品 -/
def art23Rule (honest priced courteous adsLawful forced counterfeit : Bool) : Bool := honest && priced && courteous && adsLawful && !forced && !counterfeit

theorem civil_business_conditions (honest priced courteous adsLawful forced counterfeit : Bool) : art23Rule honest priced courteous adsLawful forced counterfeit = (honest && priced && courteous && adsLawful && !forced && !counterfeit) := by rfl

example : art23Rule true true true true false false = true := by decide
example : art23Rule true true true true true false = false := by decide
```

</details>

> 第二十五条　在文明养犬方面，应当遵守下列规定：
> （一）不得在城市市区范围内饲养危险犬。
> （二）做好狂犬病免疫等防疫工作。
> （三）饲养犬只不得干扰他人正常生活，不得放任犬只恐吓他人。
> （四）在城市市区范围内携带犬只外出，应当用牵引带牵领或者装入笼内；为犬只佩戴口嚼或者嘴套；主动避让行人；即时清理犬只排泄的粪便；不得携带犬只进入人口密集区域。
> （五）不得携带除导盲犬、扶助犬等工作犬之外的犬只乘坐公共交通工具、进入室内公共场所及设有禁止动物进入标志的室外公共场所。
> （六）其他应当遵守的文明养犬行为规范。
> 前款规定的城市市区范围，市辖区由市人民政府划定并公布；不设区的市，由本级人民政府划定并公布。
> 危险犬种类认定标准，参照前款由县级以上人民政府确定并公布。
> 导盲犬和军犬、警犬的管理，按照国家有关规定执行。

[第 25 条 · 第一款第五项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第五项。普通犬不得乘公交或进入列明公共场所，工作犬除外 -/
def art25Rule (working transit indoor postedOutdoor : Bool) : Bool := !working && (transit || indoor || postedOutdoor)

theorem working_dog_exception (working transit indoor postedOutdoor : Bool) : art25Rule working transit indoor postedOutdoor = (!working && (transit || indoor || postedOutdoor)) := by rfl

example : art25Rule false false true false = true := by decide
example : art25Rule true false true false = false := by decide
```

</details>

> 第三十五条　县级以上人民政府及有关部门应当加强对下列公共设施的规划、建设、维护和管理：
> （一）交通标志、交通标线、交通信号灯、交通监控系统等交通设施。
> （二）人行横道、过街天桥、地下通道、绿化照明、停车泊位、市政消火栓、消防车通道等市政设施及指引标识。
> （三）盲道、坡道、电梯、停车位等无障碍设施。
> （四）公共厕所、垃圾和污水处理等环卫设施及指引标识。
> （五）体育场（馆）、图书馆、文化馆、美术馆、博物馆、影剧院等公共文化设施。
> （六）公园、广场等休闲娱乐设施。
> （七）居住小区、街道、楼宇、门牌等地名标识。
> （八）广告栏、宣传栏、文明行为提示牌等公益广告宣传设施。
> （九）其他与文明行为促进有关的设施。

[第 35 条 · 第三至六项 · 查看 Lean 形式化](江门市文明行为促进条例.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三至六项。县级以上人民政府及有关部门应加强无障碍、环卫、公共文化及休闲设施的规划建设维护管理 -/
def selectedFacilityLifecycle
    (accessible sanitation culture leisure planning construction maintenance management : Bool) : Bool :=
  !(accessible || sanitation || culture || leisure) ||
    (planning && construction && maintenance && management)

theorem selected_facilities_require_maintenance :
    selectedFacilityLifecycle false false true false true true false true = false := by decide

example : selectedFacilityLifecycle true false false false true true true true = true := by decide
example : selectedFacilityLifecycle false true false false false true true true = false := by decide
```

</details>

### [江门市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c)

索引公布日 2026-08-12，施行日 2026-09-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《气象灾害防御条例》、《广东省气象灾害防御条例》等有关法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](江门市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以防御气象灾害、避免或减轻损失、保障生命财产安全为列明的目的。 -/
def weatherProtectionPurposesRule (prevention lossReduction lifeAndProperty : Bool) : Bool :=
  prevention && lossReduction && lifeAndProperty

theorem weatherProtectionPurposes : weatherProtectionPurposesRule true true true = true := by decide

example : weatherProtectionPurposesRule true true true = true := by decide
example : weatherProtectionPurposesRule true true false = false := by decide
```

</details>

> 第三条　气象灾害防御应当坚持人民至上、生命至上，遵循以人为本、科学防御、统筹规划、社会参与的原则，实行政府主导、部门联动、分级负责的工作机制。

[第 3 条 · 工作机制 · 查看 Lean 形式化](江门市气象灾害防御条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。政府主导、部门联动、分级负责。 -/
def weatherCoordinationMechanismRule (governmentLead agencyCoordination tieredResponsibility : Bool) : Bool :=
  governmentLead && agencyCoordination && tieredResponsibility

theorem weatherCoordinationMechanism : weatherCoordinationMechanismRule true true true = true := by decide

example : weatherCoordinationMechanismRule true true true = true := by decide
example : weatherCoordinationMechanismRule true true false = false := by decide
```

</details>

> 第二十条　下列建设项目应当依照国家和省有关规定开展雷电灾害风险评估：
> （一）大型建设工程、重点工程；
> （二）各类体育场馆、医院、学校、影剧院、大型城市综合体、旅游饭店、汽车站、火车站等人员密集场所；
> （三）油库、气库、弹药库、化学品仓库和烟花爆竹、石化、非煤矿山等爆炸和火灾危险环境场所。
> 区域雷电灾害风险评估应当依照国家和省有关规定执行。
> 从事雷电灾害风险评估工作的单位开展雷电灾害风险评估时，应当使用气象主管机构所属气象台站依法提供或者通过其他合法渠道获得的气象资料，评估报告内容应当符合国家和省有关标准。

[第 20 条 · 评估报告与资料 · 查看 Lean 形式化](江门市气象灾害防御条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评估报告与资料。风险评估所用气象资料须经合法渠道获得，报告内容须符合国家和省有关标准。 -/
def weatherAssessmentRequirementsRule (lawfulWeatherData nationalReportStandards provincialReportStandards : Bool) : Bool :=
  lawfulWeatherData && nationalReportStandards && provincialReportStandards

theorem weatherAssessmentRequirements : weatherAssessmentRequirementsRule true true true = true := by decide

example : weatherAssessmentRequirementsRule true true true = true := by decide
example : weatherAssessmentRequirementsRule true true false = false := by decide
```

</details>

> 第二十四条　各级人民政府应当根据气象灾害防御的需要，在应急避难场所以及学校、养老服务机构、儿童福利机构、医院、车站、公用客货运码头、渡口、旅游景区、大型商场、广场、易燃易爆场所、危险化学品仓库、江河湖泊、交通干线、工（农）业园区、城市易涝点等人口密集区域和气象灾害易发区域或者场所，建立灾害性天气警报、气象灾害预警信号接收和播发设施，并确保有关设施的正常运行。

[第 24 条 · 预警设施运行 · 查看 Lean 形式化](江门市气象灾害防御条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警设施运行。各级政府在有防御需要的相关场所建立警报和预警信号接收、播发设施，并保证正常运行。 -/
def warningFacilitiesComply (needed receiving broadcasting operational : Bool) : Bool :=
  !needed || (receiving && broadcasting && operational)

theorem outageFailsWhenFacilitiesNeeded (receiving broadcasting : Bool) :
    warningFacilitiesComply true receiving broadcasting false = false := by
  cases receiving <;> cases broadcasting <;> decide

example : warningFacilitiesComply true true true true = true := by decide
example : warningFacilitiesComply true true false true = false := by decide
```

</details>

### [江门市海上丝绸之路史迹保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b)

索引公布日 2019-02-11，施行日 2019-03-01。

> 第十四条　在已核定公布为文物保护单位的海丝史迹遗产区或者保护范围内，不得进行与海丝史迹保护无关的建设工程或者爆破、钻探、挖掘等作业，因特殊情况需要进行前述作业的，应当依法报请批准。

[第 14 条 · 核定公布为文物保护单位的海丝史迹遗产区或保护范围内的特殊情况报批 · 查看 Lean 形式化](江门市海上丝绸之路史迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核定公布为文物保护单位的海丝史迹遗产区或保护范围内的特殊情况报批。因特殊情况需要实施本条所限制的活动的，应依法报请批准。 -/
def heritageApprovalRequired
    (publishedProtectedArea restrictedActivity specialNeed : Bool) : Bool :=
  publishedProtectedArea && restrictedActivity && specialNeed

theorem specialNeedRequiresApproval (publishedProtectedArea restrictedActivity : Bool) :
    heritageApprovalRequired publishedProtectedArea restrictedActivity true =
      (publishedProtectedArea && restrictedActivity) := by
  cases publishedProtectedArea <;> cases restrictedActivity <;> decide

example : heritageApprovalRequired true true true = true := by decide
example : heritageApprovalRequired false true true = false := by decide
example : heritageApprovalRequired true false true = false := by decide
```

</details>

### [江门市门楼号牌管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第六条　公安机关以一定顺序对路、街、巷两侧，相对封闭的住宅区、园区、商业区、办公区，自然村等为单位的建筑物编排门楼号。除历史形成的编号顺序以外，不得重号、跳号。
> （一）住宅区、机关、学校、园区、商业区等围闭式建筑群，原则上以主出入口大门编排一个门楼号；该建筑群范围内的建筑物应当以一定顺序编制楼栋号；较大的住宅区、机关、学校、园区、商业区等围闭式建筑群有两个及以上出入门口的，如果有现实需要，可以按照出入门口所在的路、街、巷名称分别编排门楼号，以主要出入口的门牌号为主号；
> （二）同一建筑物中具有两个及以上单独出入楼梯口（门口）的应当编排单元号；楼栋内有两个及以上独立房屋的应当编排户（室）号；
> （三）农村房屋门楼号以村民小组为单位，依照自然地理环境、房屋建筑布局编号；有道路、街巷地名的应当依据道路、街巷名称编号；原则上一块宅基地编排一个门楼号,独立分户的可以编排户（室）号；
> （四）路、街、巷两侧有空地待建设的，应当按规划建设情况预留空号；未预留空号又需要新增号的，可以在现有门牌号下按顺序增加编排附号，附号后不得再增加附号；建筑物翻新、扩建或者改建的，沿用原号。

[第 6 条 · 第一项围闭式建筑群 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项围闭式建筑群。较大建筑群有至少两个门口且有现实需要时可分别编排 -/
def separateEntranceNumbers (large need : Bool) (entrances : Nat) : Bool :=
  large && need && decide (2 ≤ entrances)

theorem multiple_entrances_threshold (large need : Bool) :
    separateEntranceNumbers large need 1 = false := by
  cases large <;> cases need <;> decide

example : separateEntranceNumbers true true 2 = true := by decide
example : separateEntranceNumbers true false 3 = false := by decide
```

</details>

> 第八条　经批准建造的建筑物（含临时建筑物），竣工验收后，建设单位、所有权人或者宅基地使用权人可以向建筑物所在地公安机关申请确认门楼号。
> 预售阶段的商品房（含住宅、商铺、商品厂房等）、需要办理在建工程抵押的建筑物，建设单位或者所有权人应当在建筑物预测绘前向建筑物所在地公安机关申请确认门楼号。
> 申请确认门楼号需要提交以下材料：
> （一）编制门楼号建筑物的建设总平面图；
> （二）建设工程规划许可证（临时建设工程规划许可证）。
> 农村宅基地使用权人需要提交宅基地批准文件或者建筑物所在地镇人民政府、街道办事处（园区）规定的有效证明材料。

[第 8 条 · 第二款 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。预售商品房或需在建工程抵押的建筑物由建设单位或所有权人在预测绘前申请 -/
def requiresEarlyApplication (presale constructionMortgage : Bool) : Bool :=
  presale || constructionMortgage

theorem early_application_trigger (constructionMortgage : Bool) :
    requiresEarlyApplication true constructionMortgage = true := by rfl

example : requiresEarlyApplication false true = true := by decide
example : requiresEarlyApplication false false = false := by decide
```

</details>

> 第十条　未经批准已经建成的建筑物，各县（市、区）公安机关根据行政管理和实际情况的需要，可以根据本条例第六条编制临时门楼号。
> 临时门楼号仅用于标识建筑物地址信息，不作为该建筑物本身合法性的证明以及产权登记信息凭证使用。

[第 10 条 · 第一款 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。未经批准而已建成的建筑物可依行政管理和实际需要选择编制临时号 -/
def mayAssignTemporaryNumber (built approved needed : Bool) : Bool :=
  built && !approved && needed

theorem temporary_number_requires_construction (approved needed : Bool) :
    mayAssignTemporaryNumber false approved needed = false := by rfl

example : mayAssignTemporaryNumber true false true = true := by decide
example : mayAssignTemporaryNumber true true true = false := by decide
```

</details>

> 第十二条　因建筑物拆除、灭失或者地名消失等原因需要注销门楼号的，建筑物所有人或者管理人应当到建筑物所在地公安机关申请注销，公安机关在日常工作中经核实也可以主动注销。注销的原门楼号作为预留号或者历史资料保留存档。

[第 12 条 · 首句 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句。需注销时所有人或管理人可以履行申请义务，另有公安核实后主动注销途径 -/
def cancellationRouteApplies (needed ownerOrManager police verified : Bool) : Bool :=
  needed && (ownerOrManager || (police && verified))

theorem authority_cancellation_requires_verification (needed : Bool) :
    cancellationRouteApplies needed false true false = false := by
  cases needed <;> decide

example : cancellationRouteApplies true false true true = true := by decide
example : cancellationRouteApplies true false true false = false := by decide
```

</details>

> 第十三条　门楼牌设置规范由市公安机关会同有关部门制定，并向社会公布。

[第 13 条 · 设置规范程序 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置规范程序。市公安机关会同有关部门制定并向社会公布设置规范 -/
def signStandardsProcedure (cityAuthority jointFormulation published : Bool) : Bool :=
  cityAuthority && jointFormulation && published

theorem published_standard_requires_joint_formulation (cityAuthority : Bool) :
    signStandardsProcedure cityAuthority false true = false := by
  cases cityAuthority <;> decide

example : signStandardsProcedure true true true = true := by decide
example : signStandardsProcedure true true false = false := by decide
```

</details>

> 第十四条　已确认门楼号的建筑物，由各县(市、区)公安机关按照确认的门楼号设置相应的门楼牌。

[第 14 条 · 设置机关及牌号 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置机关及牌号。门楼号已确认时由县级公安机关依据该号设置门楼牌 -/
def installsConfirmedSign (countyPolice : Bool) (confirmed installed : Option Nat) : Bool :=
  match confirmed with
  | none => true
  | some number => countyPolice && installed == some number

theorem sign_number_must_match_confirmation :
    installsConfirmedSign true (some 1) (some 2) = false := by decide

example : installsConfirmedSign true (some 1) (some 1) = true := by decide
example : installsConfirmedSign false (some 1) (some 1) = false := by decide
```

</details>

> 第十八条　公安机关设置的门楼牌的制作、安装、日常维护和管理费用，纳入同级政府财政预算予以保障。
> 因建筑物所有人或者管理人管理不善导致门楼牌损坏、丢失需要补装的，门楼牌制作、安装费用由建筑物所有人或者管理人承担。

[第 18 条 · 第二款 · 查看 Lean 形式化](江门市门楼号牌管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。管理不善导致损坏或丢失且需补装时由所有人或管理人承担制作和安装费 -/
def privateReplacementCost (poorManagement damaged lost replacementNeeded : Bool) : Bool :=
  poorManagement && (damaged || lost) && replacementNeeded

theorem replacement_cost_conditions (poorManagement damaged lost : Bool) :
    privateReplacementCost poorManagement damaged lost false = false := by
  cases poorManagement <;> cases damaged <;> cases lost <;> decide

example : privateReplacementCost true false true true = true := by decide
example : privateReplacementCost false false true true = false := by decide
```

</details>

### [江门市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d)

索引公布日 2026-10-16。

> 第二十九条　本条例自2026年11月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [江门市侨乡广府菜传承发展条例](原文/江门市侨乡广府菜传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](江门市侨乡广府菜传承发展条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 阶段义务](条文补录501.lean#L15) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 条件许可行为](条文补录901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 并列四项任务](条文补录1101.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L32) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 何时开始施行](条文补录001.lean#L14) |
| [江门市出租屋治安和消防安全管理条例](原文/江门市出租屋治安和消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](江门市出租屋治安和消防安全管理条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 各级职责](条文补录701.lean#L27) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [11](江门市出租屋治安和消防安全管理条例.lean#L25) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 期限余量](数值规则.lean#L26) · [14](江门市出租屋治安和消防安全管理条例.lean#L37) · [第 15 条 · 分项义务](条文补录301.lean#L30) · [第 16 条 · 数量下限](条文补录101.lean#L13) · [17](江门市出租屋治安和消防安全管理条例.lean#L52) · [第 18 条 · 义务](行为规范001.lean#L43) · [第 19 条 · 直接负责事项](条文补录801.lean#L26) · [第 20 条 · 直接负责事项](条文补录801.lean#L41) · [21](江门市出租屋治安和消防安全管理条例.lean#L74) · [22](江门市出租屋治安和消防安全管理条例.lean#L89) · [23](江门市出租屋治安和消防安全管理条例.lean#L101) · [第 24 条 · 及时办理](条文补录1201.lean#L13) · [第 25 条 · 配合职责核对](条文补录2801.lean#L13) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 27 条 · 罚款区间](条文补录001.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L40) · [第 29 条 · 罚款区间](条文补录001.lean#L53) · [第 30 条 · 罚款区间](条文补录001.lean#L66) · [第 31 条 · 罚款区间](条文补录001.lean#L79) · [第 32 条 · 何时开始施行](条文补录001.lean#L92) |
| [江门市制定地方性法规条例](原文/江门市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 义务](行为规范001.lean#L62) · [第 16 条 · 义务](行为规范001.lean#L66) · [第 17 条 · 制定编制主体](条文补录2201.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L105) · [第 19 条 · 职责分工事项](条文补录801.lean#L56) · [第 20 条 · 义务](行为规范001.lean#L70) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 23 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 26 条 · 并列行为核对](条文补录2301.lean#L12) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 35 条 · 过半数](条文补录101.lean#L28) · [第 36 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 并列行为核对](条文补录2301.lean#L26) · [第 39 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 40 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 45 条 · 条件义务](条文补录401.lean#L28) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 47 条 · 派员职责核对](条文补录2801.lean#L39) · [第 48 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 50 条 · 阶段义务](条文补录501.lean#L28) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 52 条 · 报告报送要求](条文补录2401.lean#L11) · [第 53 条 · 报告报送要求](条文补录2401.lean#L24) · [54](江门市制定地方性法规条例.lean#L13) · [第 55 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 56 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 57 条 · 过半数](条文补录101.lean#L41) · [第 58 条 · 可选决策程序](条文补录3101.lean#L68) · [第 59 条 · 可选办理方式](条文补录3101.lean#L82) · [第 60 条 · 可选决策程序](条文补录3101.lean#L96) · [第 61 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 63 条 · 日数余量](条文补录001.lean#L118) · [第 64 条 · 条件义务](条文补录401.lean#L41) · [第 65 条 · 日数余量](条文补录001.lean#L133) · [第 66 条 · 办理管理主体](条文补录2201.lean#L25) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 68 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 69 条 · 过半数](条文补录101.lean#L54) · [第 70 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 71 条 · 日数余量](条文补录001.lean#L146) · [第 72 条 · 条件义务](条文补录401.lean#L54) · [第 73 条 · 报告报送要求](条文补录2401.lean#L37) · [第 74 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 75 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 76 条 · 何时开始施行](条文补录14201.lean#L14) |
| [江门市城市市容和环境卫生管理条例](原文/江门市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [3](江门市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 并列义务](条文补录401.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L150) · [第 10 条 · 义务](行为规范001.lean#L154) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 决定审批主体](条文补录2201.lean#L64) · [13](江门市城市市容和环境卫生管理条例.lean#L24) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L158) · [第 16 条 · 标准规范核对](条文补录1401.lean#L52) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 并列行为核对](条文补录2301.lean#L54) · [第 19 条 · 周期办理](条文补录1201.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 23 条 · 禁止](行为规范001.lean#L166) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 25 条 · 禁止](行为规范001.lean#L170) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 28 条 · 期限余量](数值规则.lean#L59) · [第 29 条 · 禁止行为](条文补录001.lean#L239) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 31 条 · 并列行为核对](条文补录2301.lean#L68) · [第 32 条 · 分句条件禁止](条文补录601.lean#L66) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 34 条 · 普遍禁止](条文补录701.lean#L53) · [第 35 条 · 义务](行为规范001.lean#L174) · [第 36 条 · 义务](行为规范001.lean#L178) · [第 37 条 · 条件禁止](条文补录401.lean#L132) · [第 38 条 · 组织实施主体](条文补录2201.lean#L77) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 40 条 · 禁止](行为规范001.lean#L182) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 42 条 · 分项义务](条文补录301.lean#L111) · [第 43 条 · 义务](行为规范001.lean#L186) · [第 44 条 · 罚款区间](条文补录001.lean#L258) · [第 45 条 · 罚款区间](条文补录001.lean#L278) · [第 46 条 · 罚款区间](条文补录001.lean#L299) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 48 条 · 何时开始施行](条文补录14201.lean#L28) |
| [江门市城市建筑外立面管理条例](原文/江门市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L193) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 结合情形核对](条文补录2701.lean#L12) · [第 9 条 · 阶段禁止](条文补录501.lean#L41) · [第 10 条 · 县级以上职责](条文补录701.lean#L66) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [14](江门市城市建筑外立面管理条例.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 分项禁止](条文补录301.lean#L130) · [第 18 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 19 条 · 规定要求核对](条文补录1401.lean#L65) · [第 20 条 · 并列三项任务](条文补录1101.lean#L91) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 22 条 · 分句条件义务](条文补录601.lean#L118) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 24 条 · 可选办理方式](条文补录3101.lean#L110) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 27 条 · 罚款区间](条文补录001.lean#L315) · [第 28 条 · 罚款区间](条文补录001.lean#L328) · [第 29 条 · 罚款区间](数值规则.lean#L77) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 32 条 · 何时开始施行](条文补录001.lean#L344) |
| [江门市市区山体保护条例](原文/江门市市区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [5](江门市市区山体保护条例.lean#L11) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 逐年办理](条文补录1201.lean#L39) · [第 8 条 · 并列义务](条文补录401.lean#L145) · [第 9 条 · 义务](行为规范001.lean#L235) · [第 10 条 · 义务](行为规范001.lean#L239) · [第 11 条 · 数量下限](条文补录101.lean#L157) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 任一情形](条文补录001.lean#L370) · [第 15 条 · 禁止行为](条文补录001.lean#L388) · [16](江门市市区山体保护条例.lean#L34) · [17](江门市市区山体保护条例.lean#L57) · [第 18 条 · 并列公开核对](条文补录2301.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L243) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 22 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L53) · [24](江门市市区山体保护条例.lean#L71) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 26 条 · 何时开始施行](条文补录14401.lean#L14) |
| [江门市户外广告设施和招牌设置管理条例](原文/江门市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 分句条件义务](条文补录601.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [6](江门市户外广告设施和招牌设置管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L250) · [第 8 条 · 义务](行为规范001.lean#L254) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 列举情形之一](条文补录301.lean#L171) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 日数余量](条文补录001.lean#L408) · [第 18 条 · 日数余量](条文补录001.lean#L428) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 期限余量](数值规则.lean#L103) · [第 26 条 · 规定要求核对](条文补录1401.lean#L78) · [第 27 条 · 日数余量](条文补录001.lean#L441) · [第 28 条 · 层级职责核对](条文补录4701.lean#L43) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 34 条 · 及时办理](条文补录1201.lean#L52) · [第 35 条 · 义务](行为规范001.lean#L258) · [第 36 条 · 义务](行为规范001.lean#L262) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 38 条 · 罚款区间](条文补录001.lean#L454) · [第 39 条 · 罚款区间](条文补录001.lean#L467) · [第 40 条 · 罚款区间](条文补录001.lean#L480) · [第 41 条 · 罚款区间](条文补录001.lean#L493) · [第 42 条 · 罚款区间](条文补录001.lean#L507) · [第 43 条 · 罚款区间](条文补录001.lean#L520) · [第 44 条 · 罚款区间](条文补录001.lean#L533) · [第 45 条 · 罚款区间](条文补录001.lean#L546) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L559) |
| [江门市扬尘污染防治条例](原文/江门市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](江门市扬尘污染防治条例.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [6](江门市扬尘污染防治条例.lean#L24) · [第 7 条 · 并列三项任务](条文补录1101.lean#L143) · [第 8 条 · 义务](行为规范001.lean#L269) · [第 9 条 · 义务](行为规范001.lean#L273) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 11 条 · 义务](行为规范001.lean#L277) · [第 12 条 · 义务](行为规范001.lean#L281) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [14](江门市扬尘污染防治条例.lean#L57) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [16](江门市扬尘污染防治条例.lean#L73) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 制定文件](条文补录1601.lean#L64) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 24 条 · 分句条件义务](条文补录601.lean#L196) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 26 条 · 义务](行为规范001.lean#L285) · [第 27 条 · 义务](行为规范001.lean#L289) · [第 28 条 · 义务](行为规范001.lean#L293) · [第 29 条 · 制定文件](条文补录1601.lean#L77) · [第 30 条 · 主体许可行为](条文补录901.lean#L38) · [第 31 条 · 义务](行为规范001.lean#L297) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 33 条 · 罚款区间](数值规则.lean#L116) · [第 34 条 · 罚款区间](条文补录001.lean#L572) · [第 35 条 · 罚款区间](条文补录001.lean#L588) · [第 36 条 · 罚款区间](条文补录001.lean#L605) · [第 37 条 · 罚款区间](条文补录001.lean#L618) · [第 38 条 · 罚款区间](条文补录001.lean#L631) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 41 条 · 何时开始施行](条文补录001.lean#L644) |
| [江门市文明行为促进条例](原文/江门市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L212) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 5 条 · 义务](行为规范001.lean#L304) · [第 6 条 · 义务](行为规范001.lean#L308) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L312) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 制定文件](条文补录1601.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L316) · [14](江门市文明行为促进条例.lean#L11) · [第 15 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 分句条件禁止](条文补录601.lean#L209) · [17](江门市文明行为促进条例.lean#L31) · [18](江门市文明行为促进条例.lean#L49) · [19](江门市文明行为促进条例.lean#L73) · [20](江门市文明行为促进条例.lean#L90) · [第 21 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [22](江门市文明行为促进条例.lean#L108) · [23](江门市文明行为促进条例.lean#L127) · [第 24 条 · 按项核对办理规定](条文补录9301.lean#L97) · [25](江门市文明行为促进条例.lean#L147) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 30 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 32 条 · 县级以上职责](条文补录701.lean#L79) · [第 33 条 · 鼓励事项](条文补录1501.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L320) · [35](江门市文明行为促进条例.lean#L168) · [第 36 条 · 鼓励事项](条文补录1501.lean#L110) · [第 37 条 · 统筹推进职责核对](条文补录2801.lean#L65) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 39 条 · 义务](行为规范001.lean#L324) · [第 40 条 · 义务](行为规范001.lean#L328) · [第 41 条 · 义务](行为规范001.lean#L332) · [第 42 条 · 并列行为核对](条文补录2301.lean#L96) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 44 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 46 条 · 义务](行为规范001.lean#L336) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L129) · [第 52 条 · 罚款区间](条文补录001.lean#L657) · [第 53 条 · 罚款区间](条文补录001.lean#L670) · [第 54 条 · 罚款区间](条文补录001.lean#L683) · [第 55 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 56 条 · 何时开始施行](条文补录001.lean#L698) |
| [江门市气象灾害防御条例](原文/江门市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c) | 43 | [1](江门市气象灾害防御条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](江门市气象灾害防御条例.lean#L24) · [第 4 条 · 村居委员会职责](条文补录701.lean#L118) · [第 5 条 · 条件义务](条文补录401.lean#L171) · [第 6 条 · 各级职责](条文补录701.lean#L131) · [第 7 条 · 并列三项任务](条文补录1101.lean#L169) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 10 条 · 鼓励事项](条文补录1501.lean#L138) · [第 11 条 · 组织职责核对](条文补录2801.lean#L78) · [第 12 条 · 并列行为核对](条文补录2301.lean#L110) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 并列两项任务](条文补录1101.lean#L182) · [第 15 条 · 各级职责](条文补录701.lean#L144) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 组织活动](条文补录1701.lean#L77) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 19 条 · 阶段义务](条文补录501.lean#L80) · [20](江门市气象灾害防御条例.lean#L37) · [第 21 条 · 义务](行为规范001.lean#L390) · [第 22 条 · 及时办理](条文补录1201.lean#L104) · [第 23 条 · 制定文件](条文补录1601.lean#L142) · [24](江门市气象灾害防御条例.lean#L55) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 26 条 · 并列义务](条文补录401.lean#L184) · [第 27 条 · 及时办理](条文补录1201.lean#L117) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L394) · [第 30 条 · 组织活动](条文补录1701.lean#L90) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 32 条 · 及时办理](条文补录1201.lean#L130) · [第 33 条 · 分句条件义务](条文补录601.lean#L248) · [第 34 条 · 清单许可适用](条文补录2001.lean#L83) · [第 35 条 · 阶段义务](条文补录501.lean#L93) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 37 条 · 义务与禁止](条文补录601.lean#L274) · [第 38 条 · 层级履行核对](条文补录4701.lean#L73) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 罚款上限](条文补录101.lean#L193) · [第 41 条 · 罚款区间](数值规则.lean#L155) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 43 条 · 何时开始施行](条文补录001.lean#L737) |
| [江门市海上丝绸之路史迹保护条例](原文/江门市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L264) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 并列两项任务](条文补录1101.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L401) · [第 10 条 · 数量下限](条文补录101.lean#L205) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 12 条 · 分项义务](条文补录301.lean#L281) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [14](江门市海上丝绸之路史迹保护条例.lean#L11) · [第 15 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 17 条 · 并列行为核对](条文补录2301.lean#L124) · [第 18 条 · 日数余量](条文补录001.lean#L750) · [第 19 条 · 义务](行为规范001.lean#L405) · [第 20 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L409) · [第 22 条 · 规划方案核对](条文补录1401.lean#L91) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 24 条 · 义务](行为规范001.lean#L413) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 26 条 · 并列两项任务](条文补录1101.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 日数余量](条文补录001.lean#L764) · [第 29 条 · 罚款区间](条文补录001.lean#L782) · [第 30 条 · 罚款区间](数值规则.lean#L168) · [第 31 条 · 罚款上限](条文补录101.lean#L219) · [第 32 条 · 何时开始施行](条文补录001.lean#L795) |
| [江门市门楼号牌管理条例](原文/江门市门楼号牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L360) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [6](江门市门楼号牌管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L499) · [8](江门市门楼号牌管理条例.lean#L30) · [第 9 条 · 期限余量](数值规则.lean#L194) · [10](江门市门楼号牌管理条例.lean#L49) · [第 11 条 · 任一情形](条文补录001.lean#L990) · [12](江门市门楼号牌管理条例.lean#L64) · [13](江门市门楼号牌管理条例.lean#L79) · [14](江门市门楼号牌管理条例.lean#L94) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 16 条 · 工作日数余量](条文补录001.lean#L1006) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L138) · [18](江门市门楼号牌管理条例.lean#L110) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L503) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 23 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L1020) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 26 条 · 罚款上限](条文补录101.lean#L271) · [第 27 条 · 罚款上限](条文补录101.lean#L282) · [第 28 条 · 何时开始施行](条文补录001.lean#L1033) |
| [江门市华侨华人文化交流合作促进条例](原文/江门市华侨华人文化交流合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L77) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L81) · [第 15 条 · 层级履行核对](条文补录4701.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L85) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 20 条 · 并列两项任务](条文补录1101.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L89) · [第 22 条 · 并列两项任务](条文补录1101.lean#L65) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 25 条 · 何时开始施行](条文补录001.lean#L159) |
| [江门市历史文化街区和历史建筑保护条例](原文/江门市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 并列两项任务](条文补录1101.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 制定编制主体](条文补录2201.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L96) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L100) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L86) · [第 14 条 · 数量下限](条文补录101.lean#L69) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L82) · [第 21 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 22 条 · 制定编制主体](条文补录2201.lean#L51) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 25 条 · 数量下限](条文补录101.lean#L96) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 27 条 · 制定文件](条文补录1601.lean#L12) · [第 28 条 · 工作日数余量](条文补录001.lean#L172) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 31 条 · 可选委托记录](条文补录9901.lean#L31) · [第 32 条 · 并列原则核对](条文补录1401.lean#L39) · [第 33 条 · 义务](行为规范001.lean#L108) · [第 34 条 · 主体许可行为](条文补录901.lean#L25) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 37 条 · 义务](行为规范001.lean#L112) · [第 38 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 40 条 · 罚款区间](数值规则.lean#L46) · [第 41 条 · 罚款区间](条文补录001.lean#L187) · [第 42 条 · 罚款区间](条文补录001.lean#L200) · [第 43 条 · 何时开始施行](条文补录001.lean#L213) |
| [江门市固体废物污染防治区域协同规定](原文/江门市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L119) · [第 5 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L123) · [第 10 条 · 义务](行为规范001.lean#L127) · [第 11 条 · 义务](行为规范001.lean#L131) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 13 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L135) · [第 15 条 · 义务](行为规范001.lean#L139) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L226) |
| [江门市居家社区养老服务条例](原文/江门市居家社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L200) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L204) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 9 条 · 办理管理主体](条文补录2201.lean#L90) · [第 10 条 · 制定编制主体](条文补录2201.lean#L103) · [第 11 条 · 鼓励事项](条文补录1501.lean#L54) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 13 条 · 禁止](行为规范001.lean#L208) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 15 条 · 清单许可适用](条文补录2001.lean#L13) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 组织活动](条文补录1701.lean#L38) · [第 18 条 · 办理管理主体](条文补录2201.lean#L116) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 义务](行为规范001.lean#L212) · [第 21 条 · 并列两项任务](条文补录1101.lean#L104) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 年满周岁](条文补录101.lean#L116) · [第 26 条 · 并列三项任务](条文补录1101.lean#L130) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 31 条 · 义务](行为规范001.lean#L216) · [第 32 条 · 义务](行为规范001.lean#L220) · [第 33 条 · 比例下限](条文补录101.lean#L128) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 37 条 · 义务](行为规范001.lean#L224) · [第 38 条 · 义务](行为规范001.lean#L228) · [第 39 条 · 阶段义务](条文补录501.lean#L67) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 41 条 · 罚款区间](数值规则.lean#L90) · [第 42 条 · 倍数罚款](条文补录101.lean#L143) · [第 43 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L357) |
| [江门市新会陈皮保护条例](原文/江门市新会陈皮保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 义务](行为规范001.lean#L343) · [第 4 条 · 义务](行为规范001.lean#L347) · [第 5 条 · 义务](行为规范001.lean#L351) · [第 6 条 · 义务](行为规范001.lean#L355) · [第 7 条 · 数量下限](条文补录101.lean#L170) · [第 8 条 · 义务](行为规范001.lean#L359) · [第 9 条 · 普遍禁止](条文补录701.lean#L92) · [第 10 条 · 普遍禁止](条文补录701.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L363) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 14 条 · 义务](行为规范001.lean#L367) · [第 15 条 · 义务](行为规范001.lean#L371) · [第 16 条 · 主体许可行为](条文补录901.lean#L51) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 18 条 · 主体许可行为](条文补录901.lean#L64) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 分项禁止](条文补录301.lean#L246) · [第 21 条 · 义务](行为规范001.lean#L375) · [第 22 条 · 义务](行为规范001.lean#L379) · [第 23 条 · 并列三项任务](条文补录1101.lean#L156) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 加强工作](条文补录1701.lean#L51) · [第 28 条 · 加强工作](条文补录1701.lean#L64) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 30 条 · 义务](行为规范001.lean#L383) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 32 条 · 同版引款前件](条文补录10201.lean#L12) · [第 33 条 · 罚款区间](数值规则.lean#L142) · [第 34 条 · 罚款上限](条文补录101.lean#L182) · [第 35 条 · 罚款区间](条文补录001.lean#L711) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 37 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 38 条 · 何时开始施行](条文补录001.lean#L724) |
| [江门市电动自行车管理条例](原文/江门市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 并列三项任务](条文补录1101.lean#L221) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 并列三项任务](条文补录1101.lean#L234) · [第 6 条 · 分句条件义务](条文补录601.lean#L287) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 8 条 · 直接禁止行为](条文补录14801.lean#L13) · [第 9 条 · 日数余量](条文补录001.lean#L808) · [第 10 条 · 工作日数余量](条文补录001.lean#L824) · [第 11 条 · 日数余量](条文补录001.lean#L842) · [第 12 条 · 日数余量](条文补录001.lean#L862) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 15 条 · 年满周岁](条文补录101.lean#L230) · [第 16 条 · 数量上限](条文补录101.lean#L249) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 18 条 · 分句条件义务](条文补录601.lean#L300) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 分项禁止](条文补录301.lean#L318) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 22 条 · 罚款区间](条文补录001.lean#L876) · [第 23 条 · 条件许可行为](条文补录901.lean#L77) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 25 条 · 罚款区间](条文补录001.lean#L889) · [第 26 条 · 罚款区间](条文补录001.lean#L904) · [第 27 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L920) · [29](施行日期.lean#L1) |
| [江门市谭江流域水质保护条例](原文/江门市谭江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L343) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L420) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L424) · [第 7 条 · 义务](行为规范001.lean#L428) · [第 8 条 · 义务](行为规范001.lean#L432) · [第 9 条 · 工作日数余量](条文补录001.lean#L934) · [第 10 条 · 可选办理方式](条文补录3101.lean#L124) · [第 11 条 · 义务](行为规范001.lean#L436) · [第 12 条 · 层级履行核对](条文补录4701.lean#L88) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 14 条 · 义务](行为规范001.lean#L440) · [第 15 条 · 义务](行为规范001.lean#L444) · [第 16 条 · 义务](行为规范001.lean#L448) · [第 17 条 · 义务](行为规范001.lean#L452) · [第 18 条 · 义务](行为规范001.lean#L456) · [第 19 条 · 分句条件禁止](条文补录601.lean#L326) · [第 20 条 · 并列义务](条文补录401.lean#L210) · [第 21 条 · 义务](行为规范001.lean#L460) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 23 条 · 义务](行为规范001.lean#L464) · [第 24 条 · 义务](行为规范001.lean#L468) · [第 25 条 · 义务](行为规范001.lean#L472) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [第 27 条 · 义务](行为规范001.lean#L476) · [第 28 条 · 义务](行为规范001.lean#L480) · [第 29 条 · 义务](行为规范001.lean#L484) · [第 30 条 · 义务](行为规范001.lean#L488) · [第 31 条 · 义务](行为规范001.lean#L492) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 33 条 · 罚款区间](数值规则.lean#L181) · [第 34 条 · 罚款区间](条文补录001.lean#L949) · [第 35 条 · 罚款区间](条文补录001.lean#L963) · [第 36 条 · 罚款区间](条文补录001.lean#L976) · [第 37 条 · 何时开始施行](条文补录14201.lean#L42) |
