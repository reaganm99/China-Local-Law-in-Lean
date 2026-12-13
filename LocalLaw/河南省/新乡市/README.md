# 新乡市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 654 / 654 个可计条号，其中 637 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [新乡市不可移动文物保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a)

索引公布日 2021-12-27，施行日 2022-03-01。

> 第四条　不可移动文物保护工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、属地管理、分级负责、社会参与的原则。

[第 4 条 · 政府主导和属地管理原则 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导和属地管理原则。不可移动文物保护遵循政府主导、属地管理等原则 -/
def heritageGovernancePrinciplesApplies (governmentLed territorialManagement : Bool) : Bool :=
  governmentLed && territorialManagement

theorem heritageGovernancePrinciples (territorialManagement : Bool) : heritageGovernancePrinciplesApplies true territorialManagement = territorialManagement := rfl

example : heritageGovernancePrinciplesApplies true true = true := by decide
example : heritageGovernancePrinciplesApplies false true = false := by decide
```

</details>

> 第七条　市、县（市、区）文物行政主管部门对本行政区域内的不可移动文物保护实施监督管理。
> 发展改革、民族宗教、公安、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、消防救援等有关部门和机构，按照各自职责共同做好不可移动文物保护工作。

[第 7 条 · 属地文物监督管理 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地文物监督管理。市或县级文物行政主管部门在本行政区域内实施监督管理 -/
def heritageOversightApplies (heritageAuthority withinJurisdiction : Bool) : Bool :=
  heritageAuthority && withinJurisdiction

theorem heritageOversight (withinJurisdiction : Bool) : heritageOversightApplies true withinJurisdiction = withinJurisdiction := rfl

example : heritageOversightApplies true true = true := by decide
example : heritageOversightApplies false true = false := by decide
```

</details>

> 第十四条　不可移动文物保护管理责任人有权依法利用不可移动文物、享有相关收益，并遵守下列规定：
> （一）负责不可移动文物的安全管理、修缮、保养；
> （二）不得改变不可移动文物原建筑立面、结构体系、色彩色调、基本平面布局和有特色的内部装饰等；
> （三）不得损毁或者擅自改建、添建、拆除与不可移动文物相关的建筑物以及其他设施；
> （四）不得擅自改变国有不可移动文物的用途；
> （五）不得过度开发经营、拆真建假；
> （六）发生或者可能发生危及不可移动文物安全险情时，及时采取保护措施，并立即向所在地文物行政主管部门报告；
> （七）法律、法规的其他规定。

[第 14 条 · 险情报告义务 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 险情报告义务。不可移动文物实际发生或可能发生安全险情时，保护管理责任人立即向属地文物行政主管部门报告 -/
def heritageDangerReportingApplies (responsibleManager actualOrPossibleDanger : Bool) : Bool :=
  responsibleManager && actualOrPossibleDanger

theorem heritageDangerReporting (actualOrPossibleDanger : Bool) : heritageDangerReportingApplies true actualOrPossibleDanger = actualOrPossibleDanger := rfl

example : heritageDangerReportingApplies true true = true := by decide
example : heritageDangerReportingApplies false true = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府应当对下列不可移动文物实行重点保护，具体保护措施由文物行政主管部门制定并公布：
> （一）共城城址、琉璃阁遗址、孟庄遗址、沙门城址等古遗址；
> （二）潞简王墓、山彪战国墓地等古墓葬；
> （三）百泉、比干庙、白云寺、望京楼、新乡文庙、原武城隍庙、玲珑塔、天王寺善济塔、广唐寺塔、大觉寺万寿塔、同盟山武王庙、夏家院民居、学堂岗圣庙等古建筑；
> （四）香泉寺石窟、西明寺造像碑、陀罗尼经幢、大观圣作之碑等石窟寺和石刻；
> （五）河朔图书馆旧址、太行军区第七军分区司令部旧址、延浚汲淇四县边抗日办事处旧址、中共平原省委旧址、徐氏家祠、博济惠民医院旧址、华新纱厂旧址等近代现代重要史迹；
> （六）大运河永济渠新乡段、赵长城遗址等线性文化遗产；
> （七）其他需要重点保护的不可移动文物。

[第 17 条 · 制定公布保护措施 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定公布保护措施。文物行政主管部门制定并公布列举类重点文物的具体保护措施 -/
def priorityHeritageMeasuresApplies (heritageAuthority priorityHeritage : Bool) : Bool :=
  heritageAuthority && priorityHeritage

theorem priorityHeritageMeasures (priorityHeritage : Bool) : priorityHeritageMeasuresApplies true priorityHeritage = priorityHeritage := rfl

example : priorityHeritageMeasuresApplies true true = true := by decide
example : priorityHeritageMeasuresApplies false true = false := by decide
```

</details>

> 第十九条　在文物保护单位的保护范围内禁止下列行为:
> （一）攀爬、踩踏、刻划、涂污、损坏文物；
> （二）损毁或者擅自移动文物保护单位标志；
> （三）损坏文物保护设施；
> （四）开山、采石、挖砂、取土、毁林开荒、擅自开挖沟渠；
> （五）生产、存放和使用易燃易爆、放射性、腐蚀性物品；
> （六）新建人造景点或者与文物保护无关的建筑物、构筑物，建设污染文物保护单位及其环境的设施；
> （七）随意倾倒、抛撒、堆放生活垃圾、建筑垃圾等固体废物；
> （八）其他可能影响文物保护单位安全及其环境的行为。

[第 19 条 · 保护范围内的固体废物禁令 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的固体废物禁令。文物保护单位保护范围内不得随意倾倒、抛撒、堆放固体废物 -/
def heritageWasteProhibitionApplies (withinProtectedArea indiscriminateSolidWasteDisposal : Bool) : Bool :=
  withinProtectedArea && indiscriminateSolidWasteDisposal

theorem heritageWasteProhibition (indiscriminateSolidWasteDisposal : Bool) : heritageWasteProhibitionApplies true indiscriminateSolidWasteDisposal = indiscriminateSolidWasteDisposal := rfl

example : heritageWasteProhibitionApplies true true = true := by decide
example : heritageWasteProhibitionApplies false true = false := by decide
```

</details>

> 第三十条　市、县（市、区）人民政府应当鼓励、支持公民、法人和其他组织通过以下方式依法合理利用不可移动文物：
> （一）开办博物馆、图书馆、纪念馆等；
> （二）开办民间工艺品、文物经营场所；
> （三）开办文化创意产业基地；
> （四）建设文化遗址公园；
> （五）设立教育基地，开展红色教育、研学教育等活动；
> （六）开展旅游业、传统手工业等经营活动；
> （七）其他有利于不可移动文物保护和价值传播的方式。

[第 30 条 · 依法合理利用的政府支持 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法合理利用的政府支持。开办博物馆等属于市县政府对依法合理利用不可移动文物予以鼓励支持的方式 -/
def heritageMuseumSupportApplies (lawfulReasonableUse museumEstablishment : Bool) : Bool :=
  lawfulReasonableUse && museumEstablishment

theorem heritageMuseumSupport (museumEstablishment : Bool) : heritageMuseumSupportApplies true museumEstablishment = museumEstablishment := rfl

example : heritageMuseumSupportApplies true true = true := by decide
example : heritageMuseumSupportApplies false true = false := by decide
```

</details>

> 第三十五条　新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府授权，依照本条例做好不可移动文物保护工作。

[第 35 条 · 平原示范区的文物保护职责 · 查看 Lean 形式化](新乡市不可移动文物保护条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平原示范区的文物保护职责。示范区管委会根据新乡市人民政府授权开展保护工作 -/
def delegatedHeritageProtectionApplies (demonstrationZoneCommittee cityAuthorization : Bool) : Bool :=
  demonstrationZoneCommittee && cityAuthorization

theorem delegatedHeritageProtection (cityAuthorization : Bool) : delegatedHeritageProtectionApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedHeritageProtectionApplies true true = true := by decide
example : delegatedHeritageProtectionApplies false true = false := by decide
```

</details>

### [新乡市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77)

索引公布日 2017-08-14，施行日 2017-09-01。

> 第三条　本条例所称中小学校、幼儿园，是指小学、初中、普通高中、中等职业学校和幼儿园。

[第 3 条 · 条例所称学校与幼儿园 · 查看 Lean 形式化](新乡市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所称学校与幼儿园。列举五类适用教育机构 -/
inductive EducationInstitution where
  | primary | juniorSecondary | ordinarySeniorSecondary | secondaryVocational | preschool | other

def educationInstitutionCovered : EducationInstitution → Bool
  | .other => false
  | _ => true

theorem vocationalSchoolIncluded : educationInstitutionCovered .secondaryVocational = true := rfl

example : educationInstitutionCovered .preschool = true := by decide
example : educationInstitutionCovered .other = false := by decide
```

</details>

> 第三十八条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作。

[第 38 条 · 开发区和示范区的规划建设职责 · 查看 Lean 形式化](新乡市中小学校幼儿园规划建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区和示范区的规划建设职责。列明的区域在市人民政府授权下负责中小学校、幼儿园规划建设 -/
def delegatedSchoolPlanningApplies (listedZone cityAuthorization : Bool) : Bool :=
  listedZone && cityAuthorization

theorem delegatedSchoolPlanning (cityAuthorization : Bool) : delegatedSchoolPlanningApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedSchoolPlanningApplies true true = true := by decide
example : delegatedSchoolPlanningApplies false true = false := by decide
```

</details>

### [新乡市卫河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第一条　为了加强卫河流域生态环境保护，防御、减轻洪涝灾害，推动高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的洪涝风险 · 查看 Lean 形式化](新乡市卫河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的洪涝风险。防御和减轻洪涝灾害均属于立法目的 -/
def floodProtectionPurpose (prevention mitigation : Bool) : Bool :=
  prevention && mitigation

theorem floodProtectionPurposeVerified (prevention : Bool) :
    floodProtectionPurpose prevention false = false := by cases prevention <;> rfl

example : floodProtectionPurpose true true = true := by decide
example : floodProtectionPurpose true false = false := by decide
```

</details>

> 第七条　市、卫河流域县级人民政府应当运用网络技术和科技手段，在卫河主要支流汇入口、水库、大坝、入河排污口以及行政区划交界断面等场所设置视频监控、在线监测等设备，提高水情、水质监管能力，促进卫河流域精细化、智能化管理。

[第 7 条 · 入河排污口的水质监测职责 · 查看 Lean 形式化](新乡市卫河保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入河排污口的水质监测职责。市或流域县级人民政府在入河排污口设置在线监测等设备 -/
def outfallMonitoringApplies (competentGovernment riverOutfall : Bool) : Bool :=
  competentGovernment && riverOutfall

theorem outfallMonitoring (riverOutfall : Bool) : outfallMonitoringApplies true riverOutfall = riverOutfall := rfl

example : outfallMonitoringApplies true true = true := by decide
example : outfallMonitoringApplies false true = false := by decide
```

</details>

> 第十七条　市、卫河流域县级司法机关应当与毗邻的同级司法机关协同，建立健全卫河保护工作的司法协作机制，共同预防和惩治破坏流域生态保护和灾害防治等各类违法犯罪活动。

[第 17 条 · 横向司法协作 · 查看 Lean 形式化](新乡市卫河保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 横向司法协作。市或流域县级司法机关与毗邻的同级司法机关建立卫河保护协作机制 -/
def judicialCooperationApplies (adjacent sameLevel : Bool) : Bool :=
  adjacent && sameLevel

theorem judicialCooperation (sameLevel : Bool) : judicialCooperationApplies true sameLevel = sameLevel := rfl

example : judicialCooperationApplies true true = true := by decide
example : judicialCooperationApplies false true = false := by decide
```

</details>

> 第三十二条　市、卫河流域县级人民政府应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
> 可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急预案，并定期组织演练。
> 生产、经营、储存、运输危险化学品的企业事业单位，应当采取必要措施，防止在处理安全生产事故过程中产生的可能严重污染水体的消防废物直接排入卫河。

[第 32 条 · 突发生态环境事件应急预案备案 · 查看 Lean 形式化](新乡市卫河保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发生态环境事件应急预案备案。市或流域县级人民政府制定本行政区域预案并依规定备案 -/
def environmentalPlanFilingApplies (competentGovernment localEmergencyPlan : Bool) : Bool :=
  competentGovernment && localEmergencyPlan

theorem environmentalPlanFiling (localEmergencyPlan : Bool) : environmentalPlanFilingApplies true localEmergencyPlan = localEmergencyPlan := rfl

example : environmentalPlanFilingApplies true true = true := by decide
example : environmentalPlanFilingApplies false true = false := by decide
```

</details>

> 第三十四条　有条件的工业园区、城镇和农村建设生活污水处理设施时，应当配套建设尾水湿地，通过水生植物和微生物作用等净化水质、修复水生态环境。

[第 34 条 · 污水设施配套建设 · 查看 Lean 形式化](新乡市卫河保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污水设施配套建设。具备条件的地区建设生活污水处理设施时配建尾水湿地 -/
def tailwaterWetlandApplies (eligibleArea buildsWastewaterFacility : Bool) : Bool :=
  eligibleArea && buildsWastewaterFacility

theorem tailwaterWetland (buildsWastewaterFacility : Bool) : tailwaterWetlandApplies true buildsWastewaterFacility = buildsWastewaterFacility := rfl

example : tailwaterWetlandApplies true true = true := by decide
example : tailwaterWetlandApplies false true = false := by decide
```

</details>

### [新乡市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第二十六条　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会，根据新乡市人民政府的授权，依照本条例做好辖区内古树名木保护管理工作。

[第 26 条 · 古树名木保护管理 · 查看 Lean 形式化](新乡市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木保护管理。三个列明区域的管理委员会根据市人民政府授权，依条例承担辖区内古树名木保护管理工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def treeProtectionDuty (area : Area) (municipalAuthorization inJurisdiction : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization && inJurisdiction
  | .other => false

theorem treeDutyRequiresMunicipalAuthorization :
    treeProtectionDuty .highTech false true = false := rfl

example : treeProtectionDuty .plainDemonstration true true = true := rfl
example : treeProtectionDuty .other true true = false := rfl
example : treeProtectionDuty .economicDevelopment true false = false := rfl
```

</details>

### [新乡市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9)

索引公布日 2026-06-16，施行日 2026-09-01。

> 第三十二条　环境卫生专业服务单位或者所有权人、管理人应当对垃圾收集站（点）、转运站、公共厕所等环境卫生设施定期灭害消毒，废物箱应当加盖（罩），防止污染环境和蚊蝇等虫害孳生。

[第 32 条 · 废物箱的盖罩 · 查看 Lean 形式化](新乡市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废物箱的盖罩。废物箱应当加盖或者加罩。本模型只涵盖盖罩要求。 -/
def wasteBinCoverDutyViolated (isWasteBin hasLid hasHood : Bool) : Bool :=
  isWasteBin && !(hasLid || hasHood)

theorem uncoveredWasteBinViolatesDuty :
    wasteBinCoverDutyViolated true false false = true := rfl

example : wasteBinCoverDutyViolated true true false = false := rfl
example : wasteBinCoverDutyViolated true false true = false := rfl
example : wasteBinCoverDutyViolated false false false = false := rfl
```

</details>

> 第六十条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好城市市容和环境卫生管理工作。

[第 60 条 · 城市市容和环境卫生管理 · 查看 Lean 形式化](新乡市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市容和环境卫生管理。三个列明区域根据市人民政府授权，依条例承担城市市容和环境卫生管理工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def amenityManagementDuty (area : Area) (municipalAuthorization : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization
  | .other => false

theorem amenityDutyRequiresMunicipalAuthorization :
    amenityManagementDuty .highTech false = false := rfl

example : amenityManagementDuty .plainDemonstration true = true := rfl
example : amenityManagementDuty .other true = false := rfl
```

</details>

### [新乡市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第五条　市人民政府城市管理主管部门应当会同公安、自然资源和规划、生态环境、住房城乡建设、交通运输、政务大数据等部门，建立全市互联共享的建筑垃圾管理综合信息平台，对下列信息实行动态管理，并向社会公开，推进建筑垃圾全过程监控和信息化追溯：
> （一）建筑垃圾产生与需求信息；
> （二）建筑垃圾处置核准、处理方案备案信息；
> （三）建筑垃圾运输单位名录及运输车辆信息；
> （四）建筑垃圾处置场所、综合利用场所和中转场所信息；
> （五）相关行政执法信息；
> （六）其他应当公开的信息。

[第 5 条 · 建筑垃圾管理综合信息平台 · 查看 Lean 形式化](新乡市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾管理综合信息平台。对六类信息同时实施动态管理和社会公开，由市城市管理主管部门会同相关部门建立互联共享平台。 -/
inductive WasteInformation where
  | generationAndDemand
  | approvalAndPlanFiling
  | carriersAndVehicles
  | disposalUtilizationAndTransferSites
  | administrativeEnforcement
  | other (publicationRequired : Bool)

def requiresWasteDisclosure : WasteInformation → Bool
  | .other required => required
  | _ => true

def wastePlatformRecordComplies (info : WasteInformation)
    (dynamicallyManaged publicAccess : Bool) : Bool :=
  !requiresWasteDisclosure info || (dynamicallyManaged && publicAccess)

def requiredPlatformEstablished (cityManagementLed jointlyEstablished
    citywideInterconnected shared : Bool) : Bool :=
  cityManagementLed && jointlyEstablished && citywideInterconnected && shared

theorem unpublishedRequiredInformation (info : WasteInformation)
    (h : requiresWasteDisclosure info = true) :
    wastePlatformRecordComplies info true false = false := by
  simp [wastePlatformRecordComplies, h]

example : wastePlatformRecordComplies .carriersAndVehicles true true = true := by decide
example : wastePlatformRecordComplies .approvalAndPlanFiling false true = false := by decide
example : requiredPlatformEstablished true true false true = false := by decide
```

</details>

### [新乡市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d)

索引公布日 2025-12-30，施行日 2025-12-30。

> 第二十九条　批准砍伐城市树木，应当符合下列条件之一：
> （一）实施国土空间规划所需要的；
> （二）建设工程施工所必需的；
> （三）发生严重病虫害已无法挽救或者自然死亡的；
> （四）危及人身、建筑物或者其他设施安全的；
> （五）妨碍交通、消防、医疗救治、防灾避险的；
> （六）密度过大需要间伐、间移的；
> （七）改造绿化设施所必需的；
> （八）法律、法规规定的其他情形。

[第 29 条 · 批准砍伐城市树木的事由门槛 · 查看 Lean 形式化](新乡市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准砍伐城市树木的事由门槛。批准前须具备八项法定事由之一。各输入表示对应事由已完整满足。 -/
def meetsFellingGrounds (spatialPlan construction unavoidableDamageOrDeath
    endangersSafety obstructsProtectedActivity excessiveDensity greenFacilityRenovation
    otherStatutoryGround : Bool) : Bool :=
  spatialPlan || construction || unavoidableDamageOrDeath || endangersSafety ||
    obstructsProtectedActivity || excessiveDensity || greenFacilityRenovation || otherStatutoryGround

theorem constructionNeedMeetsGrounds (spatialPlan damage danger obstruction density
    renovation other : Bool) :
    meetsFellingGrounds spatialPlan true damage danger obstruction density renovation other =
      true := by
  cases spatialPlan <;> rfl

example : meetsFellingGrounds false false false false false true false false = true := rfl
example : meetsFellingGrounds false false false false false false false false = false := rfl
```

</details>

> 第五十三条　对违反本条例规定的企业给予行政处罚的，作出行政处罚的单位应当按照有关规定将行政处罚信息记入国家企业信用信息公示系统或者其他系统。

[第 53 条 · 企业行政处罚信息录入系统 · 查看 Lean 形式化](新乡市城市绿化条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业行政处罚信息录入系统。企业因违反本条例受到行政处罚时，由处罚单位按规定将处罚信息录入国家企业信用信息公示系统或者其他系统。 -/
def recordingDutyApplies (enterprise penalizedForOrdinanceViolation : Bool) : Bool :=
  enterprise && penalizedForOrdinanceViolation

def fulfillsRecordingDuty (enterprise penalizedForOrdinanceViolation byPenalizingAuthority
    enteredNationalSystem enteredOtherAuthorizedSystem : Bool) : Bool :=
  !(recordingDutyApplies enterprise penalizedForOrdinanceViolation) ||
    (byPenalizingAuthority && (enteredNationalSystem || enteredOtherAuthorizedSystem))

theorem authorizedOtherSystemMeetsDuty (enterprise penalizedForOrdinanceViolation : Bool) :
    fulfillsRecordingDuty enterprise penalizedForOrdinanceViolation true false true = true := by
  cases enterprise <;> cases penalizedForOrdinanceViolation <;> rfl

example : fulfillsRecordingDuty true true true true false = true := rfl
example : fulfillsRecordingDuty true true false true false = false := rfl
example : fulfillsRecordingDuty true true true false false = false := rfl
```

</details>

> 第五十六条　新乡高新技术产业开发区、新乡经济技术开发区根据市人民政府的授权，依照本条例做好辖区内绿化工作；新乡市平原城乡一体化示范区根据市人民政府的授权，参照本条例做好辖区内绿化工作。

[第 56 条 · 三地的辖区绿化工作 · 查看 Lean 形式化](新乡市城市绿化条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三地的辖区绿化工作。经市人民政府授权，两开发区依照本条例，新乡市平原城乡一体化示范区参照本条例开展辖区绿化 -/
inductive GreeningArea where
  | highTechDevelopmentZone | economicDevelopmentZone | pingyuanDemonstrationZone
  deriving DecidableEq

inductive GreeningMode where
  | underOrdinance | byReferenceToOrdinance
  deriving DecidableEq

def localGreeningMode (area : GreeningArea)
    (cityGovernmentAuthorized withinJurisdiction : Bool) : Option GreeningMode :=
  if cityGovernmentAuthorized && withinJurisdiction then
    match area with
    | .highTechDevelopmentZone | .economicDevelopmentZone => some .underOrdinance
    | .pingyuanDemonstrationZone => some .byReferenceToOrdinance
  else none

theorem authorized_local_greening_modes :
    localGreeningMode .highTechDevelopmentZone true true = some .underOrdinance ∧
    localGreeningMode .economicDevelopmentZone true true = some .underOrdinance ∧
    localGreeningMode .pingyuanDemonstrationZone true true = some .byReferenceToOrdinance := by
  decide

example : localGreeningMode .pingyuanDemonstrationZone true true =
    some .byReferenceToOrdinance := by decide
example : localGreeningMode .pingyuanDemonstrationZone true true ≠
    some .underOrdinance := by decide
example : localGreeningMode .economicDevelopmentZone false true = none := by decide
example : localGreeningMode .highTechDevelopmentZone true false = none := by decide
```

</details>

### [新乡市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第四十条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好辖区内大气污染防治工作。

[第 40 条 · 大气污染防治 · 查看 Lean 形式化](新乡市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大气污染防治。三个列明区域根据市人民政府授权，依条例承担辖区内大气污染防治工作。 -/
inductive Area where
  | highTech | economicDevelopment | plainDemonstration | other

def airPollutionControlDuty (area : Area) (municipalAuthorization inJurisdiction : Bool) : Bool :=
  match area with
  | .highTech | .economicDevelopment | .plainDemonstration =>
      municipalAuthorization && inJurisdiction
  | .other => false

theorem airDutyRequiresMunicipalAuthorization :
    airPollutionControlDuty .highTech false true = false := rfl

example : airPollutionControlDuty .plainDemonstration true true = true := rfl
example : airPollutionControlDuty .other true true = false := rfl
example : airPollutionControlDuty .economicDevelopment true false = false := rfl
```

</details>

### [新乡市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b)

索引公布日 2026-06-16，施行日 2026-09-01。

> 第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。

[第 3 条 · 消防管理方针 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防管理方针。住宅区消防安全管理贯彻预防为主、防消结合 -/
def fireManagementPolicyApplies (preventionFirst combinesPreventionAndResponse : Bool) : Bool :=
  preventionFirst && combinesPreventionAndResponse

theorem fireManagementPolicy (combinesPreventionAndResponse : Bool) : fireManagementPolicyApplies true combinesPreventionAndResponse = combinesPreventionAndResponse := rfl

example : fireManagementPolicyApplies true true = true := by decide
example : fireManagementPolicyApplies false true = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应急管理部门对本行政区域内的居民住宅区消防安全管理工作实施监督管理，并由本级人民政府消防救援机构负责实施。
> 市、县（市、区）人民政府公安、住房城乡建设、自然资源和规划、城市管理部门按照分工做好职责范围内的消防安全工作。
> 市、县（市、区）人民政府民政、教育、市场监管、农业农村等部门按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内依法做好本行业、本系统的消防安全工作。

[第 5 条 · 消防监督实施主体 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防监督实施主体。市或县级政府的消防救援机构负责实施本行政区域内住宅区消防安全监督管理 -/
def fireOversightImplementationApplies (sameLevelRescueAgency withinJurisdiction : Bool) : Bool :=
  sameLevelRescueAgency && withinJurisdiction

theorem fireOversightImplementation (withinJurisdiction : Bool) : fireOversightImplementationApplies true withinJurisdiction = withinJurisdiction := rfl

example : fireOversightImplementationApplies true true = true := by decide
example : fireOversightImplementationApplies false true = false := by decide
```

</details>

> 第六条　维护居民住宅区消防安全是全社会的共同责任。任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权投诉、举报消防安全违法行为，有权检举、控告负有消防安全管理职责的部门及其工作人员的违法失职行为。

[第 6 条 · 举报权 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报权。单位及个人有权举报消防安全违法行为 -/
def fireViolationReportApplies (personOrOrganization fireSafetyViolation : Bool) : Bool :=
  personOrOrganization && fireSafetyViolation

theorem fireViolationReport (fireSafetyViolation : Bool) : fireViolationReportApplies true fireSafetyViolation = fireSafetyViolation := rfl

example : fireViolationReportApplies true true = true := by decide
example : fireViolationReportApplies false true = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府消防救援机构应当对居民住宅区中功能复杂、规模大、消防安全技术要求高的消防安全重点单位实施消防监督检查，依法查处消防安全违法行为，督促火灾隐患整改，及时通报重大火灾隐患。

[第 10 条 · 重点单位消防检查 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位消防检查。市或县级消防救援机构监督检查住宅区内的消防安全重点单位 -/
def keyUnitInspectionApplies (inResidentialDistrict designatedKeyUnit : Bool) : Bool :=
  inResidentialDistrict && designatedKeyUnit

theorem keyUnitInspection (designatedKeyUnit : Bool) : keyUnitInspectionApplies true designatedKeyUnit = designatedKeyUnit := rfl

example : keyUnitInspectionApplies true true = true := by decide
example : keyUnitInspectionApplies false true = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府住房城乡建设部门应当对纳入监管范围的特殊住宅类建设工程依法进行消防设计审查、消防验收。
> 前款规定以外的其他住宅类建设工程，建设单位在验收后应当报住房城乡建设部门备案，住房城乡建设部门应当进行抽查。
> 住房城乡建设部门对物业服务企业按照物业服务合同履行消防安全责任情况进行监督管理；负责居民住宅所用外墙保温材料的监督管理。

[第 12 条 · 其他住宅建设工程备案 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他住宅建设工程备案。特殊住宅类工程范围以外的住宅工程验收后由建设单位备案 -/
def housingFilingDue (specialResidentialProject acceptanceCompleted : Bool) : Bool :=
  !specialResidentialProject && acceptanceCompleted

theorem housingFilingBeforeAcceptance (specialResidentialProject : Bool) :
    housingFilingDue specialResidentialProject false = false := by
  cases specialResidentialProject <;> rfl

example : housingFilingDue false true = true := by decide
example : housingFilingDue true true = false := by decide
```

</details>

> 第十三条　城市管理部门依法对居民住宅区户外广告妨碍消防安全疏散、灭火救援、建筑防排烟等问题进行监督管理；督促燃气经营者指导用户安全用气并对燃气设施定期进行安全检查，依法查处燃气违法行为；负责对住房城乡建设部门发现并移交的消防安全违法行为实施行政处罚。

[第 13 条 · 移交后的行政处罚职责 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移交后的行政处罚职责。城市管理部门负责处罚住建部门发现并移交的消防安全违法行为 -/
def transferredFirePenaltyApplies (foundByHousingDepartment transferredByHousingDepartment : Bool) : Bool :=
  foundByHousingDepartment && transferredByHousingDepartment

theorem transferredFirePenalty (transferredByHousingDepartment : Bool) : transferredFirePenaltyApplies true transferredByHousingDepartment = transferredByHousingDepartment := rfl

example : transferredFirePenaltyApplies true true = true := by decide
example : transferredFirePenaltyApplies false true = false := by decide
```

</details>

> 第十四条　乡镇人民政府、街道办事处应当确定消防安全管理人，建立健全消防安全组织；依法开展消防行政执法工作，加强居民住宅区的消防安全检查，协调相关职能部门解决公共消防设施建设和维护管理问题，及时将无权查处的消防安全违法行为移交消防救援机构或者公安派出所；组织开展经常性的消防宣传教育，定期检查指导村（居）民委员会开展群众性消防工作。

[第 14 条 · 乡镇与街道移交职责 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇与街道移交职责。乡镇人民政府或街道办事处对无权查处的消防违法及时移交 -/
def fireViolationReferralApplies (fireSafetyViolation lacksEnforcementAuthority : Bool) : Bool :=
  fireSafetyViolation && lacksEnforcementAuthority

theorem fireViolationReferral (lacksEnforcementAuthority : Bool) : fireViolationReferralApplies true lacksEnforcementAuthority = lacksEnforcementAuthority := rfl

example : fireViolationReferralApplies true true = true := by decide
example : fireViolationReferralApplies false true = false := by decide
```

</details>

> 第十五条　村（居）民委员会应当确定消防安全管理人，组织制定防火安全公约，进行防火安全检查；根据需要，成立志愿消防队伍，开展消防演练和群众性自防自救工作；对孤寡老人、残疾人、瘫痪病人等行动不便人员登记造册，帮助其排查火灾隐患，宣传消防安全知识。
> 村民委员会在农业收获季节开展有针对性的消防宣传教育，增加防火安全检查频率，及时发现和消除火灾隐患。

[第 15 条 · 村委会收获季宣传 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村委会收获季宣传。村民委员会在农业收获季节开展针对性的消防宣传教育 -/
def harvestFireEducationApplies (villageCommittee harvestSeason : Bool) : Bool :=
  villageCommittee && harvestSeason

theorem harvestFireEducation (harvestSeason : Bool) : harvestFireEducationApplies true harvestSeason = harvestSeason := rfl

example : harvestFireEducationApplies true true = true := by decide
example : harvestFireEducationApplies false true = false := by decide
```

</details>

> 第十七条　居民住宅区的物业服务企业或者管理单位应当在管理区域内履行下列消防安全责任：
> （一）制定并落实消防安全制度；
> （二）开展经常性的消防安全宣传教育，设置消防知识宣传设施，结合火灾特点和形势，定期更新宣传内容；
> （三）每月至少进行一次防火检查，每年对建筑消防设施至少进行一次全面检测，确保设施完好有效，并予以记录、存档；
> （四）按照消防安全管理规定，在安全出口、疏散通道、消防车通道、消防设施等附近设置消防安全标志，在电动自行车、电动三轮车集中停放场所设置防火警示标志，并定期维护；
> （五）组织本单位员工、业主、物业使用人每年至少开展一次以消防设施和器材使用、灭火和安全疏散为重点的消防演练；
> （六）法律、法规规定的其他消防安全责任。
> 没有物业服务企业或者管理单位管理的居民住宅区，由乡镇人民政府、街道办事处和村（居）民委员会依托网格化管理平台确定消防安全楼（院）长，具体负责日常消防安全管理工作。

[第 17 条 · 物业或管理单位检查及检测频次 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业或管理单位检查及检测频次。每月至少一次防火检查，每年至少一次全面检测 -/
def fireInspectionFrequencyMet (minimumMonthlyInspections annualFullTests : Nat) : Bool :=
  decide (1 ≤ minimumMonthlyInspections) && decide (1 ≤ annualFullTests)

theorem minimumFireInspectionFrequency : fireInspectionFrequencyMet 1 1 = true := by decide

example : fireInspectionFrequencyMet 2 1 = true := by decide
example : fireInspectionFrequencyMet 0 2 = false := by decide
```

</details>

> 第十八条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任：
> （一）组织、督促业主、物业使用人履行消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
> （二）监督物业服务企业、管理单位落实消防安全防范服务事项；
> （三）配合村（居）民委员会依法履行消防安全自治管理职责，支持村（居）民委员会开展消防工作，并接受其指导和监督；
> （四）依法审核、列支、筹集专项维修资金用于共用消防设施的维修、更新和改造；
> （五）法律、法规规定的其他消防安全责任。

[第 18 条 · 共用消防设施专项维修资金 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用消防设施专项维修资金。业主大会或委员会依法办理供维修、更新或改造共用消防设施使用的专项资金 -/
def commonFireFacilityFundsApplies (ownersAssemblyOrCommittee commonFireFacilityWork : Bool) : Bool :=
  ownersAssemblyOrCommittee && commonFireFacilityWork

theorem commonFireFacilityFunds (commonFireFacilityWork : Bool) : commonFireFacilityFundsApplies true commonFireFacilityWork = commonFireFacilityWork := rfl

example : commonFireFacilityFundsApplies true true = true := by decide
example : commonFireFacilityFundsApplies false true = false := by decide
```

</details>

> 第十九条　居民住宅区的业主、物业使用人应当履行下列消防安全责任：
> （一）遵守消防安全管理规定、管理规约和物业服务合同约定的消防安全事项，执行业主大会和业主委员会作出的有关消防安全管理工作的决定；
> （二）按照自然资源和规划部门批准或者不动产权属证书载明的用途使用房屋；
> （三）配合村（居）民委员会、物业服务企业、管理单位做好消防安全工作，发现火灾隐患及时报告；
> （四）按照规定承担消防设施维修、更新和改造的相关费用；
> （五）做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患；
> （六）法律、法规规定的其他消防安全责任。

[第 19 条 · 住宅批准用途 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅批准用途。业主及物业使用人应按规划部门批准或者权属证书载明的用途使用房屋 -/
def housingUseMatches (approvedUse recordedUse : Bool) : Bool :=
  approvedUse || recordedUse

theorem documentedHousingUse (approvedUse : Bool) :
    housingUseMatches approvedUse true = true := by cases approvedUse <;> rfl

example : housingUseMatches true false = true := by decide
example : housingUseMatches false false = false := by decide
```

</details>

> 第二十五条　高层住宅建筑的物业服务企业或者管理单位应当建立微型消防站，配备必要的消防器材，加强日常训练和管理。

[第 25 条 · 高层住宅微型消防站设置主体 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高层住宅微型消防站设置主体。高层住宅建筑的物业服务企业或者管理单位负有建立微型消防站义务 -/
def highRiseFireStationApplies (highRiseResidential propertyServiceOrManager : Bool) : Bool :=
  highRiseResidential && propertyServiceOrManager

theorem highRiseFireStation (propertyServiceOrManager : Bool) : highRiseFireStationApplies true propertyServiceOrManager = propertyServiceOrManager := rfl

example : highRiseFireStationApplies true true = true := by decide
example : highRiseFireStationApplies false true = false := by decide
```

</details>

> 第三十四条　居民住宅设置合租居住用房或者集体活动场所的，出租人和承租人应当约定建立消防安全管理制度，确定消防安全管理人，落实消防安全管理责任，并将相关登记信息报所在地公安机关备案。
> 单位承租居民住宅作为集体宿舍供本单位职工居住的，应当按照前款规定办理相关手续，落实消防安全管理责任。

[第 34 条 · 合租或集体活动场所备案 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合租或集体活动场所备案。住宅用于合租居住或集体活动场所时，双方将登记信息报所在地公安机关备案 -/
def sharedHousingFireFilingApplies (residentialProperty sharedHousingOrGroupActivity : Bool) : Bool :=
  residentialProperty && sharedHousingOrGroupActivity

theorem sharedHousingFireFiling (sharedHousingOrGroupActivity : Bool) : sharedHousingFireFilingApplies true sharedHousingOrGroupActivity = sharedHousingOrGroupActivity := rfl

example : sharedHousingFireFilingApplies true true = true := by decide
example : sharedHousingFireFilingApplies false true = false := by decide
```

</details>

> 第三十五条　任何单位和个人不得在居民住宅区内实施下列行为：
> （一）生产、储存、运输、销售、使用、销毁易燃易爆危险品的；
> （二）在居住建筑物的公共走道、楼梯间、门厅内存放电动自行车、电动三轮车或者为电动自行车、电动三轮车充电的；
> （三）占用、堵塞、封闭消防车通道、疏散通道、安全出口，或者其他妨碍消防车通行、安全疏散的；
> （四）利用架空层、设备层、避难层、地下车库堆放杂物等影响消防安全的；
> （五）擅自改变楼梯间、楼梯（电梯）前室等共用区域使用性质的；
> （六）违反燃气安全使用规定，擅自安装、改装、拆除户内燃气设施和燃气计量装置的；
> （七）违法设置经营性场所、库房或者住宿与生产、储存、经营合用场所的；
> （八）携带电动自行车或者其充电电池进入电梯轿厢；
> （九）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
> （十）其他影响消防安全的。

[第 35 条 · 住宅区禁止擅改共用区域用途 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区禁止擅改共用区域用途。住宅区内禁止擅自改变楼梯间、楼梯或电梯前室等共用区域的使用性质 -/
def commonAreaUnauthorizedUseApplies (residentialCommonArea unauthorizedChangeOfUse : Bool) : Bool :=
  residentialCommonArea && unauthorizedChangeOfUse

theorem commonAreaUnauthorizedUse (unauthorizedChangeOfUse : Bool) : commonAreaUnauthorizedUseApplies true unauthorizedChangeOfUse = unauthorizedChangeOfUse := rfl

example : commonAreaUnauthorizedUseApplies true true = true := by decide
example : commonAreaUnauthorizedUseApplies false true = false := by decide
```

</details>

> 第三十九条　违反本条例规定，在居住建筑物的公共走道、楼梯间、门厅内为电动自行车、电动三轮车充电的，由乡镇人民政府、街道办事处或者公安派出所责令改正；拒不改正的，处以二百元罚款。

[第 39 条 · 公共空间充电违法的改正和处罚 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共空间充电违法的改正和处罚。责令改正后拒不改正处二百元罚款 -/
def residentialChargingFine (coveredCharging refusedCorrection : Bool) : Option Nat :=
  if coveredCharging && refusedCorrection then some 200 else none

theorem refusalFireFine : residentialChargingFine true true = some 200 := rfl

example : residentialChargingFine true true = some 200 := by decide
example : residentialChargingFine true false = none := by decide
```

</details>

> 第四十条　新乡高新技术产业开发区管理委员会、新乡经济技术开发区管理委员会、新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府的授权，依照本条例做好辖区内居民住宅区消防安全管理工作。

[第 40 条 · 开发区、示范区管理委员会职责 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区、示范区管理委员会职责。列举的管理委员会按市人民政府授权开展辖区管理工作 -/
def delegatedResidentialFireManagementApplies (listedCommittee cityAuthorization : Bool) : Bool :=
  listedCommittee && cityAuthorization

theorem delegatedResidentialFireManagement (cityAuthorization : Bool) : delegatedResidentialFireManagementApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedResidentialFireManagementApplies true true = true := by decide
example : delegatedResidentialFireManagementApplies false true = false := by decide
```

</details>

> 第四十一条　本条例自2020年9月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](新乡市居民住宅区消防安全管理条例.lean#L256)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以原文2020年9月1日为施行日，日期用年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def residentialFireCommencementApplies (date : Nat) : Bool := decide (20200901 ≤ date)

theorem residentialFireCommencement : residentialFireCommencementApplies 20200901 = true := by decide

example : residentialFireCommencementApplies 20200901 = true := by decide
example : residentialFireCommencementApplies 20200831 = false := by decide
```

</details>

### [新乡市户外广告设置管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e)

索引公布日 2021-02-19，施行日 2021-05-01。

> 第十三条　大型户外广告设置人应当向户外广告设施所在地城市管理行政主管部门提出申请，并提交下列材料：
> （一）户外广告设置申请表；
> （二）营业执照或者其他证明主体资格合法有效的文件；
> （三）设置的位置图及全景彩色效果图；
> （四）设置户外广告的场地、建（构）筑物的所有权、使用权证明文件。

[第 13 条 · 大型户外广告设置申请材料与受理机关 · 查看 Lean 形式化](新乡市户外广告设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型户外广告设置申请材料与受理机关。向设施所在地城管主管部门提出申请，材料包括申请表、主体资格证明、两种图件与权利证明。 -/
def applicationMeetsRequirements (localDepartment form license otherCredential locationMap
    panoramicRendering rightsProof : Bool) : Bool :=
  localDepartment && form && (license || otherCredential) && locationMap &&
    panoramicRendering && rightsProof

theorem otherCredentialSuffices (license : Bool) :
    applicationMeetsRequirements true true license true true true true = true := by
  cases license <;> rfl

example : applicationMeetsRequirements true true false true true true true = true := rfl
example : applicationMeetsRequirements true true true false true false true = false := rfl
```

</details>

> 第十六条　电子显示装置类的大型户外广告设置有效期不超过五年，其他大型户外广告设置有效期不超过三年。
> 期满需要延期的，设置人应当于有效期届满三十日前向原审批机关申请延期，审批机关应当在有效期届满前作出是否准予延期的决定；逾期未作出决定的，视为准予延续。期满后不再设置或者未取得延期许可的，设置人应当于有效期届满之日起十日内自行拆除，并将载体恢复原状。

[第 16 条 · 大型户外广告设置有效期上限 · 查看 Lean 形式化](新乡市户外广告设置管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型户外广告设置有效期上限。电子显示装置类设置期限最多五年，其他大型户外广告最多三年。 -/
def termWithinLimit (electronicDisplay : Bool) (years : Nat) : Bool :=
  decide (years ≤ if electronicDisplay then 5 else 3)

theorem fiveYearsOnlyForElectronic (electronicDisplay : Bool) :
    termWithinLimit electronicDisplay 5 = electronicDisplay := by
  cases electronicDisplay <;> decide

example : termWithinLimit false 3 = true := by decide
example : termWithinLimit false 4 = false := by decide
```

</details>

> 第二十六条　户外广告设施的维护、管理由设置人负责，并承担安全检测和检查责任。

[第 26 条 · 户外广告设施设置人的责任 · 查看 Lean 形式化](新乡市户外广告设置管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设施设置人的责任。设置人负责维护、管理，并承担安全检测和检查责任 -/
inductive FacilityDuty where
  | maintenance | management | safetyTesting | safetyInspection
  deriving DecidableEq

def facilityDutyAssigned (installer actor : Nat) (duty : FacilityDuty) : Bool :=
  match duty with
  | .maintenance | .management | .safetyTesting | .safetyInspection =>
      decide (actor = installer)

theorem installer_bears_facility_duties (installer : Nat) (duty : FacilityDuty) :
    facilityDutyAssigned installer installer duty = true := by
  cases duty <;> simp [facilityDutyAssigned]

example : facilityDutyAssigned 7 7 .maintenance = true := by decide
example : facilityDutyAssigned 7 7 .management = true := by decide
example : facilityDutyAssigned 7 7 .safetyTesting = true := by decide
example : facilityDutyAssigned 7 7 .safetyInspection = true := by decide
example : facilityDutyAssigned 7 8 .management = false := by decide
```

</details>

> 第三十条　违反本条例第十一条规定，未按照户外广告设置专项规划设置户外广告的，由城市管理行政主管部门责令限期改正；逾期不改正的，依法强制拆除，处以二千元以上二万元以下罚款。

[第 30 条 · 违反专项规划且逾期不改正的罚款幅度 · 查看 Lean 形式化](新乡市户外广告设置管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反专项规划且逾期不改正的罚款幅度。未按专项规划设置户外广告且被责令限期改正后逾期未改正的，罚款为二千元至二万元。 -/
def fineMeetsRule (violatesPlan correctionDeadlineMissed : Bool) (yuan : Nat) : Bool :=
  violatesPlan && correctionDeadlineMissed && decide (2000 ≤ yuan ∧ yuan ≤ 20000)

theorem fineEndpointsIncluded :
    fineMeetsRule true true 2000 = true ∧ fineMeetsRule true true 20000 = true := by
  decide

example : fineMeetsRule true true 12000 = true := by decide
example : fineMeetsRule true true 20001 = false := by decide
example : fineMeetsRule true false 12000 = false := by decide
```

</details>

### [新乡市政务服务条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851)

索引公布日 2023-12-28，施行日 2024-03-01。

> 第二十四条　分类编制并公布惠企政策、惠民政策、人才政策、招商政策、金融服务政策等清单，推动免申即享全覆盖。

[第 24 条 · 列举的五类政策清单及免申即享 · 查看 Lean 形式化](新乡市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的五类政策清单及免申即享。分类编制并公布惠企、惠民、人才、招商及金融服务政策清单，并推动免申即享全覆盖。 -/
structure PolicyLists where
  business : Bool
  residents : Bool
  talent : Bool
  investment : Bool
  finance : Bool

def policyMeasuresFulfilled (prepared published : PolicyLists)
    (promotesCoverage : Bool) : Bool :=
  (prepared.business && published.business) &&
  (prepared.residents && published.residents) &&
  (prepared.talent && published.talent) &&
  (prepared.investment && published.investment) &&
  (prepared.finance && published.finance) &&
  promotesCoverage

theorem missingTalentListPreventsFulfillment :
    policyMeasuresFulfilled ⟨true, true, false, true, true⟩
      ⟨true, true, true, true, true⟩ true = false := rfl

example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, true⟩ true = true := rfl
example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, false, true⟩ true = false := rfl
example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, true⟩ false = false := rfl
```

</details>

### [新乡市河道保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8)

索引公布日 2022-11-15，施行日 2023-01-01。

> 第十三条　河道保护与管理规划应当包括河道现状分析，水域岸线空间管控、防洪、供水、生态环境保护、水资源消耗总量和强度的总体要求，保护和治理目标、任务和措施以及责任主体，允许或者限制、禁止开发利用的项目等内容。

[第 13 条 · 河道保护与管理规划 · 查看 Lean 形式化](新乡市河道保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道保护与管理规划。规划应载明现状分析、各项总体要求、保护治理安排和开发利用分类项目。 -/
structure RiverPlanContents where
  currentConditions : Bool
  shorelineSpatialControls : Bool
  floodControl : Bool
  waterSupply : Bool
  ecologicalProtection : Bool
  totalWaterConsumption : Bool
  waterConsumptionIntensity : Bool
  protectionGoals : Bool
  tasks : Bool
  measures : Bool
  responsibleParties : Bool
  developmentProjectClassifications : Bool

def completeRiverPlan (plan : RiverPlanContents) : Bool :=
  plan.currentConditions && plan.shorelineSpatialControls && plan.floodControl &&
    plan.waterSupply && plan.ecologicalProtection && plan.totalWaterConsumption &&
    plan.waterConsumptionIntensity && plan.protectionGoals && plan.tasks &&
    plan.measures && plan.responsibleParties && plan.developmentProjectClassifications

theorem riverPlanRequiresConsumptionIntensity (plan : RiverPlanContents)
    (h : plan.waterConsumptionIntensity = false) :
    completeRiverPlan plan = false := by
  simp [completeRiverPlan, h]

example : completeRiverPlan
    ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : completeRiverPlan
    ⟨true, true, true, true, true, true, true, true, true, false, true, true⟩ = false := by decide
```

</details>

> 第十九条　在堤防安全保护区内，禁止打井、钻探、爆破、挖筑鱼塘、采石、取土及其他危害堤防安全的活动。

[第 19 条 · 堤防安全保护区的活动禁止 · 查看 Lean 形式化](新乡市河道保护管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 堤防安全保护区的活动禁止。保护区内禁止本条列明的活动及其他危害堤防安全的活动。 -/
inductive LeveeActivity where
  | wellDigging
  | drilling
  | blasting
  | fishPondExcavation
  | stoneQuarrying
  | earthRemoval
  | other (endangersLeveeSafety : Bool)

def prohibitedLeveeActivity (insideProtectionZone : Bool) (activity : LeveeActivity) : Bool :=
  insideProtectionZone && match activity with
    | .other endangers => endangers
    | _ => true

theorem harmfulOtherActivityProhibited :
    prohibitedLeveeActivity true (.other true) = true := by decide

example : prohibitedLeveeActivity true .wellDigging = true := by decide
example : prohibitedLeveeActivity false .wellDigging = false := by decide
example : prohibitedLeveeActivity true (.other false) = false := by decide
```

</details>

### [新乡市社会治理网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413)

索引公布日 2025-10-20，施行日 2026-01-01。

> 第四条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。

[第 4 条 · 网格化服务管理 · 查看 Lean 形式化](新乡市社会治理网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理。七项原则须同时体现。 -/
def gridPrinciples (partyLeadership governmentResponsibility democraticConsultation
    socialCoordination publicParticipation ruleOfLaw technologySupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && democraticConsultation &&
    socialCoordination && publicParticipation && ruleOfLaw && technologySupport

theorem missingPublicParticipation (a b c d e f : Bool) :
    gridPrinciples a b c d false e f = false := by
  simp [gridPrinciples]

example : gridPrinciples true true true true true true true = true := by decide
example : gridPrinciples true true false true true true true = false := by decide
```

</details>

### [新乡市集中供热条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87)

索引公布日 2024-10-10，施行日 2024-11-01。

> 第五条　市城市管理部门是集中供热主管部门，负责本市集中供热监督管理工作；县（市）、区人民政府确定的集中供热主管部门负责本行政区域内的集中供热监督管理工作。
> 发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、应急管理、市场监管等部门，按照各自职责做好集中供热管理工作。

[第 5 条 · 集中供热监督管理和部门分工 · 查看 Lean 形式化](新乡市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中供热监督管理和部门分工。市城市管理部门负责本市集中供热监督管理；县（市）、区政府确定的主管部门负责本行政区域监督管理，相关部门按各自职责承担管理。 -/
inductive HeatingJurisdiction where
  | municipality
  | countyOrDistrict
  deriving DecidableEq

inductive HeatingOffice where
  | municipalUrbanManagement
  | localHeatingOffice (designatedByLocalGovernment : Bool)
  | supportingDepartment

def supervisesHeating : HeatingOffice → HeatingJurisdiction → Bool
  | .municipalUrbanManagement, .municipality => true
  | .localHeatingOffice designated, .countyOrDistrict => designated
  | _, _ => false

def carriesHeatingManagementDuty (office : HeatingOffice) (withinAssignedDuties : Bool) : Bool :=
  match office with
  | .supportingDepartment => withinAssignedDuties
  | _ => false

theorem localSupervisorMustBeDesignated (designated : Bool)
    (h : supervisesHeating (.localHeatingOffice designated) .countyOrDistrict = true) :
    designated = true := h

example : supervisesHeating .municipalUrbanManagement .municipality = true := by decide
example : supervisesHeating (.localHeatingOffice false) .countyOrDistrict = false := by decide
example : carriesHeatingManagementDuty .supportingDepartment true = true := by decide
```

</details>

> 第四十二条　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会，根据新乡市人民政府授权，依照本条例做好辖区内集中供热管理工作。

[第 42 条 · 三个开发区和示范区管理委员会 · 查看 Lean 形式化](新乡市集中供热条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个开发区和示范区管理委员会。管理委员会根据市政府授权，依本条例在各自辖区管理集中供热。 -/
inductive HeatingDistrict where
  | highTech
  | economicDevelopment
  | pingyuanDemonstration
  deriving DecidableEq

def districtHeatingAuthority (committee territory : HeatingDistrict)
    (municipalAuthorization followsOrdinance : Bool) : Bool :=
  decide (committee = territory) && municipalAuthorization && followsOrdinance

theorem heatingAuthorityIsTerritorial (committee territory : HeatingDistrict)
    (h : committee ≠ territory) (authorization compliant : Bool) :
    districtHeatingAuthority committee territory authorization compliant = false := by
  simp [districtHeatingAuthority, h]

example : districtHeatingAuthority .highTech .highTech true true = true := by decide
example : districtHeatingAuthority .economicDevelopment .economicDevelopment false true = false :=
  by decide
example : districtHeatingAuthority .highTech .pingyuanDemonstration true true = false := by decide
```

</details>

### [新乡市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4)

索引公布日 2025-12-30。

> 第二十九条　本条例自2026年3月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [新乡市不可移动文物保护条例](原文/新乡市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [4](新乡市不可移动文物保护条例.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [7](新乡市不可移动文物保护条例.lean#L24) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 周期办理](条文补录1201.lean#L13) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 逐年办理](条文补录1201.lean#L26) · [第 13 条 · 期限余量](数值规则.lean#L11) · [14](新乡市不可移动文物保护条例.lean#L38) · [第 15 条 · 条件许可行为](条文补录901.lean#L12) · [第 16 条 · 条件许可行为](条文补录901.lean#L25) · [17](新乡市不可移动文物保护条例.lean#L58) · [第 18 条 · 编制文件](条文补录1601.lean#L12) · [19](新乡市不可移动文物保护条例.lean#L78) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 组织实施主体](条文补录2201.lean#L12) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 并列三项任务](条文补录1101.lean#L13) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 26 条 · 并列行为核对](条文补录2301.lean#L12) · [第 27 条 · 日数余量](条文补录001.lean#L14) · [第 28 条 · 主体许可行为](条文补录901.lean#L38) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [30](新乡市不可移动文物保护条例.lean#L99) · [第 31 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 32 条 · 法律法规转致](条文补录1001.lean#L13) · [第 33 条 · 罚款区间](条文补录001.lean#L27) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [35](新乡市不可移动文物保护条例.lean#L119) · [第 36 条 · 何时开始施行](条文补录001.lean#L40) |
| [新乡市中小学校幼儿园规划建设条例](原文/新乡市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](新乡市中小学校幼儿园规划建设条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L13) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 期限余量](数值规则.lean#L29) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 任一情形](条文补录001.lean#L53) · [第 14 条 · 分项义务](条文补录301.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L19) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 两项禁止](条文补录601.lean#L40) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 20 条 · 会同分工核对](条文补录4401.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L31) · [第 23 条 · 直接负责事项](条文补录801.lean#L26) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L35) · [第 28 条 · 规定要求核对](条文补录1401.lean#L26) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 34 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 任一情形](条文补录001.lean#L70) · [38](新乡市中小学校幼儿园规划建设条例.lean#L28) · [第 39 条 · 何时开始施行](条文补录001.lean#L85) |
| [新乡市卫河保护条例](原文/新乡市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0) | 54 | [1](新乡市卫河保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L84) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [7](新乡市卫河保护条例.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L88) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 12 条 · 义务](行为规范001.lean#L96) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L100) · [17](新乡市卫河保护条例.lean#L38) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [第 20 条 · 会同办理](条文补录1201.lean#L52) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 22 条 · 办理程度核对](条文补录2501.lean#L26) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L108) · [第 26 条 · 制定文件](条文补录1601.lean#L64) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 30 条 · 义务](行为规范001.lean#L112) · [第 31 条 · 义务](行为规范001.lean#L116) · [32](新乡市卫河保护条例.lean#L51) · [第 33 条 · 组织活动](条文补录1701.lean#L38) · [34](新乡市卫河保护条例.lean#L66) · [第 35 条 · 鼓励事项](条文补录1501.lean#L82) · [第 36 条 · 义务](行为规范001.lean#L120) · [第 37 条 · 义务](行为规范001.lean#L124) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 40 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 41 条 · 并列两项任务](条文补录1101.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L128) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 46 条 · 制定文件](条文补录1601.lean#L77) · [第 47 条 · 义务](行为规范001.lean#L132) · [第 48 条 · 义务](行为规范001.lean#L136) · [第 49 条 · 义务](行为规范001.lean#L140) · [第 50 条 · 法律法规转致](条文补录1001.lean#L78) · [第 51 条 · 罚款区间](条文补录001.lean#L168) · [第 52 条 · 罚款区间](数值规则.lean#L55) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 54 条 · 何时开始施行](条文补录14201.lean#L28) |
| [新乡市古树名木保护条例](原文/新乡市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 普遍禁止](条文补录701.lean#L40) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 12 条 · 并列义务](条文补录401.lean#L41) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L54) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 条件许可行为](条文补录901.lean#L51) · [第 17 条 · 义务](行为规范001.lean#L151) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 19 条 · 禁止](行为规范001.lean#L155) · [第 20 条 · 禁止行为](条文补录001.lean#L181) · [第 21 条 · 罚款区间](条文补录001.lean#L202) · [第 22 条 · 罚款区间](数值规则.lean#L68) · [第 23 条 · 罚款区间](条文补录001.lean#L220) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 25 条 · 法律法规转致](条文补录1001.lean#L117) · [26](新乡市古树名木保护条例.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L233) |
| [新乡市城市市容和环境卫生管理条例](原文/新乡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9) | 61 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L162) · [第 9 条 · 义务](行为规范001.lean#L166) · [第 10 条 · 日数余量](条文补录001.lean#L246) · [第 11 条 · 决定审批主体](条文补录2201.lean#L38) · [第 12 条 · 分项义务](条文补录301.lean#L92) · [第 13 条 · 并列两项任务](条文补录1101.lean#L65) · [第 14 条 · 分项义务](条文补录301.lean#L111) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L170) · [第 20 条 · 普遍禁止](条文补录701.lean#L66) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 26 条 · 清单义务适用](条文补录2001.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L174) · [第 28 条 · 日数余量](条文补录001.lean#L261) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 鼓励事项](条文补录1501.lean#L138) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [32](新乡市城市市容和环境卫生管理条例.lean#L11) · [第 33 条 · 禁止](行为规范001.lean#L178) · [第 34 条 · 义务](行为规范001.lean#L182) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 36 条 · 条件许可行为](条文补录901.lean#L64) · [第 37 条 · 普遍禁止](条文补录701.lean#L79) · [第 38 条 · 禁止](行为规范001.lean#L186) · [第 39 条 · 普遍禁止](条文补录701.lean#L92) · [第 40 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 42 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 43 条 · 禁止行为](条文补录001.lean#L275) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L293) · [第 46 条 · 罚款区间](条文补录001.lean#L306) · [第 47 条 · 罚款区间](条文补录001.lean#L322) · [第 48 条 · 罚款区间](条文补录001.lean#L338) · [第 49 条 · 任一情形](条文补录001.lean#L351) · [第 50 条 · 罚款区间](条文补录001.lean#L366) · [第 51 条 · 罚款区间](数值规则.lean#L81) · [第 52 条 · 罚款区间](条文补录001.lean#L381) · [第 53 条 · 罚款区间](条文补录001.lean#L396) · [第 54 条 · 罚款区间](条文补录001.lean#L411) · [第 55 条 · 罚款区间](条文补录001.lean#L428) · [第 56 条 · 罚款区间](条文补录001.lean#L441) · [第 57 条 · 罚款区间](条文补录001.lean#L454) · [第 58 条 · 罚款区间](条文补录001.lean#L469) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L130) · [60](新乡市城市市容和环境卫生管理条例.lean#L26) · [第 61 条 · 何时开始施行](条文补录14201.lean#L42) |
| [新乡市城市建筑垃圾管理条例](原文/新乡市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [5](新乡市城市建筑垃圾管理条例.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L80) · [第 7 条 · 日数余量](条文补录001.lean#L484) · [第 8 条 · 义务](行为规范001.lean#L193) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L130) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 12 条 · 分项义务](条文补录301.lean#L151) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 分项义务](条文补录301.lean#L172) · [第 15 条 · 并列两项任务](条文补录1101.lean#L78) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 17 条 · 罚款区间](数值规则.lean#L94) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 19 条 · 法律法规转致](条文补录1001.lean#L156) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 21 条 · 何时开始施行](条文补录14201.lean#L56) |
| [新乡市城市绿化条例](原文/新乡市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 鼓励事项](条文补录1501.lean#L152) · [第 5 条 · 并列五项任务](条文补录1101.lean#L91) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L200) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 数量下限](条文补录101.lean#L39) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 阶段禁止](条文补录501.lean#L93) · [第 13 条 · 比例下限](条文补录101.lean#L52) · [第 14 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 17 条 · 工作日数余量](条文补录001.lean#L498) · [第 18 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 规定要求核对](条文补录1401.lean#L52) · [第 20 条 · 阶段义务](条文补录501.lean#L106) · [第 21 条 · 决定审批主体](条文补录2201.lean#L51) · [第 22 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L204) · [第 24 条 · 会同办理](条文补录1201.lean#L104) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 28 条 · 禁止](行为规范001.lean#L208) · [29](新乡市城市绿化条例.lean#L11) · [第 30 条 · 工作日数余量](条文补录001.lean#L511) · [第 31 条 · 制定编制主体](条文补录2201.lean#L64) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 33 条 · 义务](行为规范001.lean#L212) · [第 34 条 · 加强工作](条文补录1701.lean#L90) · [第 35 条 · 并列义务](条文补录401.lean#L93) · [第 36 条 · 加强工作](条文补录1701.lean#L103) · [第 37 条 · 制定文件](条文补录1601.lean#L90) · [第 38 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 39 条 · 义务与禁止](条文补录601.lean#L92) · [第 40 条 · 期限余量](数值规则.lean#L107) · [第 41 条 · 工作日数余量](条文补录001.lean#L524) · [第 42 条 · 法律法规转致](条文补录1001.lean#L169) · [第 43 条 · 同版引条前件](条文补录10201.lean#L12) · [第 44 条 · 同版引条前件](条文补录10201.lean#L30) · [第 45 条 · 工作日数余量](条文补录001.lean#L543) · [第 46 条 · 限期指令核对](条文补录2601.lean#L26) · [第 47 条 · 同版引条前件](条文补录10201.lean#L48) · [第 48 条 · 任一情形](条文补录001.lean#L556) · [第 49 条 · 罚款区间](条文补录001.lean#L572) · [第 50 条 · 任一情形](条文补录001.lean#L585) · [第 51 条 · 罚款区间](条文补录001.lean#L602) · [第 52 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [53](新乡市城市绿化条例.lean#L39) · [第 54 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 55 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [56](新乡市城市绿化条例.lean#L70) · [第 57 条 · 何时开始施行](条文补录14401.lean#L14) |
| [新乡市大气污染防治条例](原文/新乡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L219) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 公示公开要求](条文补录2401.lean#L11) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 12 条 · 适用语境与履行义务](条文补录14803.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L117) · [第 14 条 · 会同办理](条文补录1201.lean#L130) · [第 15 条 · 标准规范核对](条文补录1401.lean#L65) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L223) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 条件禁止](条文补录401.lean#L106) · [第 23 条 · 标准规范核对](条文补录1401.lean#L78) · [第 24 条 · 分项义务](条文补录301.lean#L192) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 29 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 32 条 · 法律法规转致](条文补录1001.lean#L182) · [第 33 条 · 罚款区间](条文补录001.lean#L615) · [第 34 条 · 罚款区间](条文补录001.lean#L628) · [第 35 条 · 罚款区间](数值规则.lean#L120) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 罚款区间](条文补录001.lean#L641) · [第 38 条 · 罚款区间](条文补录001.lean#L654) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L25) · [40](新乡市大气污染防治条例.lean#L11) · [第 41 条 · 何时开始施行](条文补录14201.lean#L70) |
| [新乡市居民住宅区消防安全管理条例](原文/新乡市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L217) · [3](新乡市居民住宅区消防安全管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [5](新乡市居民住宅区消防安全管理条例.lean#L24) · [6](新乡市居民住宅区消防安全管理条例.lean#L39) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 加强工作](条文补录1701.lean#L155) · [10](新乡市居民住宅区消防安全管理条例.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L230) · [12](新乡市居民住宅区消防安全管理条例.lean#L65) · [13](新乡市居民住宅区消防安全管理条例.lean#L82) · [14](新乡市居民住宅区消防安全管理条例.lean#L95) · [15](新乡市居民住宅区消防安全管理条例.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L234) · [17](新乡市居民住宅区消防安全管理条例.lean#L122) · [18](新乡市居民住宅区消防安全管理条例.lean#L142) · [19](新乡市居民住宅区消防安全管理条例.lean#L160) · [第 20 条 · 规划方案核对](条文补录1401.lean#L91) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 22 条 · 办理管理主体](条文补录2201.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L238) · [第 24 条 · 立即办理](条文补录1201.lean#L143) · [25](新乡市居民住宅区消防安全管理条例.lean#L180) · [第 26 条 · 鼓励事项](条文补录1501.lean#L180) · [第 27 条 · 规定要求核对](条文补录1401.lean#L104) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 29 条 · 及时办理](条文补录1201.lean#L156) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 32 条 · 符合要求核对](条文补录3801.lean#L26) · [第 33 条 · 条件禁止](条文补录401.lean#L119) · [34](新乡市居民住宅区消防安全管理条例.lean#L193) · [35](新乡市居民住宅区消防安全管理条例.lean#L207) · [第 36 条 · 法律法规转致](条文补录1001.lean#L195) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 38 条 · 罚款区间](数值规则.lean#L133) · [39](新乡市居民住宅区消防安全管理条例.lean#L230) · [40](新乡市居民住宅区消防安全管理条例.lean#L243) · [41](新乡市居民住宅区消防安全管理条例.lean#L256) |
| [新乡市户外广告设置管理条例](原文/新乡市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域边界与适用事项比对](条文补录14802.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14801.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14803.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 分句条件义务](条文补录601.lean#L105) · [第 7 条 · 公示公开要求](条文补录2401.lean#L24) · [第 8 条 · 会同职责核对](条文补录2801.lean#L13) · [第 9 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 标准规范核对](条文补录1401.lean#L117) · [第 12 条 · 日数余量](条文补录001.lean#L668) · [13](新乡市户外广告设置管理条例.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L148) · [第 15 条 · 工作日数余量](条文补录001.lean#L682) · [16](新乡市户外广告设置管理条例.lean#L32) · [第 17 条 · 日数余量](条文补录001.lean#L700) · [第 18 条 · 提前量](条文补录101.lean#L70) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 条件义务](条文补录401.lean#L145) · [第 22 条 · 义务](行为规范001.lean#L245) · [第 23 条 · 义务](行为规范001.lean#L249) · [第 24 条 · 日数余量](条文补录001.lean#L713) · [第 25 条 · 义务](行为规范001.lean#L253) · [26](新乡市户外广告设置管理条例.lean#L74) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 29 条 · 法律法规转致](条文补录1001.lean#L221) · [30](新乡市户外广告设置管理条例.lean#L48) · [第 31 条 · 罚款区间](条文补录001.lean#L726) · [第 32 条 · 罚款区间](条文补录001.lean#L739) · [第 33 条 · 罚款区间](条文补录001.lean#L752) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 35 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 38 条 · 何时开始施行](条文补录001.lean#L765) |
| [新乡市政务服务条例](原文/新乡市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L235) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 加强工作](条文补录1701.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L260) · [第 8 条 · 义务](行为规范001.lean#L264) · [第 9 条 · 义务](行为规范001.lean#L268) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 义务](行为规范001.lean#L272) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 义务](行为规范001.lean#L276) · [第 16 条 · 并列五项任务](条文补录1101.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L280) · [第 18 条 · 分句条件义务](条文补录601.lean#L118) · [第 19 条 · 条件禁止](条文补录401.lean#L171) · [第 20 条 · 义务](行为规范001.lean#L284) · [第 21 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L288) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [24](新乡市政务服务条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L292) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 27 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 阶段义务](条文补录501.lean#L119) · [第 30 条 · 层级履行核对](条文补录4701.lean#L118) · [第 31 条 · 并列两项任务](条文补录1101.lean#L143) · [第 32 条 · 期限余量](数值规则.lean#L162) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L296) · [第 35 条 · 法律法规转致](条文补录1001.lean#L247) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 38 条 · 何时开始施行](条文补录001.lean#L778) |
| [新乡市河道保护管理条例](原文/新乡市河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 公示公开要求](条文补录2401.lean#L37) · [第 7 条 · 组织实施主体](条文补录2201.lean#L90) · [第 8 条 · 并列三项任务](条文补录1101.lean#L169) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L70) · [13](新乡市河道保护管理条例.lean#L11) · [第 14 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 17 条 · 普遍禁止](条文补录701.lean#L170) · [第 18 条 · 分项禁止](条文补录301.lean#L269) · [19](新乡市河道保护管理条例.lean#L46) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 21 条 · 分项义务](条文补录301.lean#L288) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 23 条 · 周期办理](条文补录1201.lean#L169) · [第 24 条 · 制定文件](条文补录1601.lean#L142) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 26 条 · 规定要求核对](条文补录1401.lean#L156) · [第 27 条 · 加强工作](条文补录1701.lean#L194) · [第 28 条 · 周期办理](条文补录1201.lean#L182) · [第 29 条 · 组织实施主体](条文补录2201.lean#L103) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 31 条 · 加强工作](条文补录1701.lean#L207) · [第 32 条 · 加强工作](条文补录1701.lean#L220) · [第 33 条 · 办理程度核对](条文补录2501.lean#L78) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 35 条 · 层级履行核对](条文补录4701.lean#L133) · [第 36 条 · 法律法规转致](条文补录1001.lean#L273) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 38 条 · 罚款区间](条文补录001.lean#L804) · [第 39 条 · 罚款区间](数值规则.lean#L177) · [第 40 条 · 限期指令核对](条文补录2601.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L818) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 43 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 44 条 · 何时开始施行](条文补录001.lean#L831) |
| [新乡市社会治理网格化服务管理条例](原文/新乡市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [4](新乡市社会治理网格化服务管理条例.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 及时办理](条文补录1201.lean#L195) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L318) · [第 16 条 · 义务](行为规范001.lean#L322) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 禁止行为](条文补录001.lean#L844) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 22 条 · 法律法规转致](条文补录1001.lean#L312) · [第 23 条 · 何时开始施行](条文补录001.lean#L862) |
| [新乡市集中供热条例](原文/新乡市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L308) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [5](新乡市集中供热条例.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L329) · [第 8 条 · 义务](行为规范001.lean#L333) · [第 9 条 · 标准规范核对](条文补录1401.lean#L182) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 条件禁止](条文补录401.lean#L210) · [第 14 条 · 可选决策程序](条文补录3101.lean#L12) · [第 15 条 · 条件许可行为](条文补录901.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L337) · [第 17 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 19 条 · 条件义务](条文补录401.lean#L223) · [第 20 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 21 条 · 条件义务](条文补录401.lean#L236) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 分项义务](条文补录301.lean#L326) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 25 条 · 义务](行为规范001.lean#L341) · [第 26 条 · 日数余量](条文补录001.lean#L875) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L345) · [第 29 条 · 办理管理主体](条文补录2201.lean#L116) · [第 30 条 · 义务](行为规范001.lean#L349) · [第 31 条 · 并列义务](条文补录401.lean#L249) · [第 32 条 · 禁止行为](条文补录001.lean#L888) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 禁止行为](条文补录001.lean#L908) · [第 35 条 · 义务](行为规范001.lean#L353) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 37 条 · 法律法规转致](条文补录1001.lean#L325) · [第 38 条 · 罚款区间](条文补录001.lean#L927) · [第 39 条 · 罚款区间](条文补录001.lean#L943) · [第 40 条 · 罚款区间](数值规则.lean#L190) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L338) · [42](新乡市集中供热条例.lean#L45) · [第 43 条 · 何时开始施行](条文补录001.lean#L956) |
| [新乡市传统村落保护条例](原文/新乡市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分项义务](条文补录301.lean#L69) · [第 7 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 日数余量](条文补录001.lean#L98) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 15 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 会同办理](条文补录1201.lean#L39) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 24 条 · 鼓励事项](条文补录1501.lean#L54) · [第 25 条 · 罚款区间](条文补录001.lean#L115) · [第 26 条 · 罚款区间](条文补录001.lean#L128) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [29](施行日期.lean#L1) |
| [新乡市北部矿山生态保护与修复条例](原文/新乡市北部矿山生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L28) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 义务](行为规范001.lean#L53) · [第 10 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L57) · [第 12 条 · 义务](行为规范001.lean#L61) · [第 13 条 · 义务](行为规范001.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L69) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L73) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L77) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 法律法规转致](条文补录1001.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L142) · [第 30 条 · 罚款区间](数值规则.lean#L42) · [第 31 条 · 罚款区间](条文补录001.lean#L155) · [第 32 条 · 倍数罚款](条文补录101.lean#L25) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [新乡市文明行为促进条例](原文/新乡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L303) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 15 条 · 鼓励事项](条文补录1501.lean#L208) · [第 16 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 义务](行为规范001.lean#L307) · [第 19 条 · 并列三项任务](条文补录1101.lean#L156) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [第 21 条 · 义务](行为规范001.lean#L311) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 23 条 · 责任转致核对](条文补录3301.lean#L12) · [第 24 条 · 可选承办与办理环节](条文补录6501.lean#L26) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 27 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 28 条 · 何时开始施行](条文补录001.lean#L791) |
