# 周口市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 616 / 616 个可计条号，其中 603 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [周口市中医药发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb)

索引公布日 2025-12-30，施行日 2026-03-01。

> 第一条　为了保护和发展中医药，发挥中医药在保障人民健康和经济社会发展中的作用，促进中医药高质量发展，根据《中华人民共和国中医药法》、《河南省中医药条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的保护和发展 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的保护和发展。中医药保护与发展均为立法目的。 -/
def preservationAndDevelopment (preservation development : Bool) : Bool :=
  preservation && development

theorem preservationAndDevelopmentRequiresBoth (preservation development : Bool) (h : preservationAndDevelopment preservation development = true) :
    preservation = true ∧ development = true := by
  cases preservation <;> cases development <;> simp_all [preservationAndDevelopment]

example : preservationAndDevelopment true true = true := by decide
example : preservationAndDevelopment true false = false := by decide
```

</details>

> 第二条　本市行政区域内中医药发展促进等活动适用本条例。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 地域和事项范围 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项范围。本市行政区域内中医药发展促进活动适用条例。 -/
def localPromotionScope (withinCity promotionActivity : Bool) : Bool :=
  withinCity && promotionActivity

theorem localPromotionScopeRequiresBoth (withinCity promotionActivity : Bool) (h : localPromotionScope withinCity promotionActivity = true) :
    withinCity = true ∧ promotionActivity = true := by
  cases withinCity <;> cases promotionActivity <;> simp_all [localPromotionScope]

example : localPromotionScope true true = true := by decide
example : localPromotionScope true false = false := by decide
```

</details>

> 第三条　发展中医药应当坚持以人民健康为中心，遵循中医药发展规律，传承精华、守正创新，发挥中医药特色和优势，实行中西医并重的方针，推动中医药医疗、保健、产业、科研、教育、文化等全面发展。

[第 3 条 · 发展方针 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展方针。中西医并重要求同时重视中医和西医。 -/
def equalAttention (valuesChineseMedicine valuesWesternMedicine : Bool) : Bool :=
  valuesChineseMedicine && valuesWesternMedicine

theorem equalAttentionRequiresBoth (valuesChineseMedicine valuesWesternMedicine : Bool) (h : equalAttention valuesChineseMedicine valuesWesternMedicine = true) :
    valuesChineseMedicine = true ∧ valuesWesternMedicine = true := by
  cases valuesChineseMedicine <;> cases valuesWesternMedicine <;> simp_all [equalAttention]

example : equalAttention true true = true := by decide
example : equalAttention true false = false := by decide
```

</details>

> 第九条　市、县（市）、区人民政府应当采取下列措施，加强中医药服务设施建设：
> （一）举办规模适宜的中医医院，完善公立中医医院基础设施建设，加强中医药人员配备和设备配置；
> （二）支持中医医院申报建设国家和省级医疗中心、重点专科等，推动形成有区域影响力的中医专科品牌；
> （三）支持综合医院、专科医院、妇幼保健机构建设符合标准的中医药科室，设置中医药综合服务区或者中医治疗室，提供中医医疗、康复、治未病等服务；
> （四）乡镇卫生院和社区卫生服务中心按照要求建设中医馆，鼓励在村卫生室建设中医阁，提供适宜中医药技术服务；
> （五）其他加强中医药服务设施建设的措施。

[第 9 条 · 第一项公立医院基础设施与资源配置 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项公立医院基础设施与资源配置。第一项要求加强人员配备和设备配置。 -/
def hospitalResourceProvision (staffProvision equipmentProvision : Bool) : Bool :=
  staffProvision && equipmentProvision

theorem hospitalResourceProvisionRequiresBoth (staffProvision equipmentProvision : Bool) (h : hospitalResourceProvision staffProvision equipmentProvision = true) :
    staffProvision = true ∧ equipmentProvision = true := by
  cases staffProvision <;> cases equipmentProvision <;> simp_all [hospitalResourceProvision]

example : hospitalResourceProvision true true = true := by decide
example : hospitalResourceProvision true false = false := by decide
```

</details>

> 第十一条　市、县（市）、区人民政府卫生健康部门应当建立中西医协同发展体系，科学配置中西医资源，推广中医药技术方法和现代医学技术，推动医疗机构中西医联合诊疗、临床协作，促进中西医结合。

[第 11 条 · 行政机制与资源配置 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机制与资源配置。卫生健康部门应建立协同体系并科学配置中西医资源。 -/
def coordinationAdministration (systemEstablished resourcesScientificallyAllocated : Bool) : Bool :=
  systemEstablished && resourcesScientificallyAllocated

theorem coordinationAdministrationRequiresBoth (systemEstablished resourcesScientificallyAllocated : Bool) (h : coordinationAdministration systemEstablished resourcesScientificallyAllocated = true) :
    systemEstablished = true ∧ resourcesScientificallyAllocated = true := by
  cases systemEstablished <;> cases resourcesScientificallyAllocated <;> simp_all [coordinationAdministration]

example : coordinationAdministration true true = true := by decide
example : coordinationAdministration true false = false := by decide
```

</details>

> 第十二条　支持中医医疗机构建设中医医疗联合体，采取临床带教、业务指导、科研和项目协作、医疗机构中药制剂共享、学术活动和培训交流等方式，共享优质中医药资源，推动中医药服务城乡一体化发展。

[第 12 条 · 科研和项目协作 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研和项目协作。中医医疗联合体共享资源方式包括科研和项目协作。 -/
def researchProjectCollaboration (researchCollaboration projectCollaboration : Bool) : Bool :=
  researchCollaboration && projectCollaboration

theorem researchProjectCollaborationRequiresBoth (researchCollaboration projectCollaboration : Bool) (h : researchProjectCollaboration researchCollaboration projectCollaboration = true) :
    researchCollaboration = true ∧ projectCollaboration = true := by
  cases researchCollaboration <;> cases projectCollaboration <;> simp_all [researchProjectCollaboration]

example : researchProjectCollaboration true true = true := by decide
example : researchProjectCollaboration true false = false := by decide
```

</details>

> 第十四条　市、县（市）、区人民政府应当将中医药纳入公共卫生应急管理体系，建立中医药参与应急网络和应急救治工作协调机制，加强中医药应急物资、设备、设施、技术与人才资源储备。
> 支持中医医疗机构在公共卫生事件发生时，采取中医药有效方剂和特色技术，开展中医疫病防治、紧急医学救援等公共卫生服务。

[第 14 条 · 首款行政机制 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款行政机制。地方人民政府应建立中医药参与应急网络和工作协调机制。 -/
def emergencyAdministration (participationNetwork coordinationMechanism : Bool) : Bool :=
  participationNetwork && coordinationMechanism

theorem emergencyAdministrationRequiresBoth (participationNetwork coordinationMechanism : Bool) (h : emergencyAdministration participationNetwork coordinationMechanism = true) :
    participationNetwork = true ∧ coordinationMechanism = true := by
  cases participationNetwork <;> cases coordinationMechanism <;> simp_all [emergencyAdministration]

example : emergencyAdministration true true = true := by decide
example : emergencyAdministration true false = false := by decide
```

</details>

> 第二十条　市、县（市）、区人民政府卫生健康部门组织搜集整理中医药经典名方、验方、秘方和传统疗法，挖掘整理传统中药制剂、中药材鉴定、炮制技术以及老药工技艺，推广有科学研究和临床应用价值的中医药文化成果，重点保护和扶持中医药老字号、确有疗效的民间诊疗技术。

[第 20 条 · 老字号的保护扶持 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老字号的保护扶持。重点保护和扶持中医药老字号。 -/
def heritageBrandSupport (heritageProtected supported : Bool) : Bool :=
  heritageProtected && supported

theorem heritageBrandSupportRequiresBoth (heritageProtected supported : Bool) (h : heritageBrandSupport heritageProtected supported = true) :
    heritageProtected = true ∧ supported = true := by
  cases heritageProtected <;> cases supported <;> simp_all [heritageBrandSupport]

example : heritageBrandSupport true true = true := by decide
example : heritageBrandSupport true false = false := by decide
```

</details>

> 第二十三条　市、县（市）、区人民政府应当加强与毗邻同级人民政府的合作，推进中医药发展规划衔接、服务资源共建共享、信息互联互通，推动中医药区域协同发展。
> 鼓励各类机构按照国家、省规定开展中医药区域协同、对外合作、文化传播、推广应用和服务贸易，推动中医药技术、药物、标准和服务等对外交流。
> 发挥港口优势，鼓励有条件的中医药机构将中医药特色服务、产品融入中原—长三角经济走廊，对接长三角和海上丝绸之路、陆上丝绸之路建设，提升中医药影响力。

[第 23 条 · 首款政府间合作适用对象 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款政府间合作适用对象。毗邻且同级的人民政府为本款政府间合作对象。 -/
def neighborGovernmentPartner (adjacent sameLevel : Bool) : Bool :=
  adjacent && sameLevel

theorem neighborGovernmentPartnerRequiresBoth (adjacent sameLevel : Bool) (h : neighborGovernmentPartner adjacent sameLevel = true) :
    adjacent = true ∧ sameLevel = true := by
  cases adjacent <;> cases sameLevel <;> simp_all [neighborGovernmentPartner]

example : neighborGovernmentPartner true true = true := by decide
example : neighborGovernmentPartner true false = false := by decide
```

</details>

> 第二十四条　市、县（市）、区人民政府及其有关部门采取下列措施，提升中医药科技创新能力：
> （一）根据中医药发展规律和特点，加强中医药科技创新平台建设；
> （二）加强中医药科研机构、重点研究室、重点实验室和临床研究基地建设；
> （三）支持中医药企业与高等院校、科研机构、医疗机构合作建设产业技术创新战略联盟和技术创新中心；
> （四）开展中医药理论、临床研究、技术创新以及中药材种植养殖技术研究；
> （五）加强与中医药相关的科技企业孵化器建设，促进中医药科技成果的转化和推广；
> （六）保护中医药科研成果、独特诊疗技术和工艺等知识产权；
> （七）运用新技术、新工艺、新剂型改良已上市中药品种，培育周口中药品牌；
> （八）其他提升中医药科技创新能力的措施。

[第 24 条 · 第三项产业合作 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项产业合作。支持中医药企业与列举机构合作建设产业技术创新战略联盟和技术创新中心，合取表示两类建设均纳入支持范围。 -/
def innovationCooperation (allianceSupported centerSupported : Bool) : Bool :=
  allianceSupported && centerSupported

theorem innovationCooperationRequiresBoth (allianceSupported centerSupported : Bool) (h : innovationCooperation allianceSupported centerSupported = true) :
    allianceSupported = true ∧ centerSupported = true := by
  cases allianceSupported <;> cases centerSupported <;> simp_all [innovationCooperation]

example : innovationCooperation true true = true := by decide
example : innovationCooperation true false = false := by decide
```

</details>

> 第二十六条　市、县（市）、区人民政府加强中药材品种鉴定管理和产地生态环境保护，支持品种选育、提纯复壮、良种扩繁和推广应用，提升中药材种业发展水平。

[第 26 条 · 行政管理与产地生态环境 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理与产地生态环境。政府加强品种鉴定管理和产地生态环境保护。 -/
def originAdministration (identificationManaged originEcologyProtected : Bool) : Bool :=
  identificationManaged && originEcologyProtected

theorem originAdministrationRequiresBoth (identificationManaged originEcologyProtected : Bool) (h : originAdministration identificationManaged originEcologyProtected = true) :
    identificationManaged = true ∧ originEcologyProtected = true := by
  cases identificationManaged <;> cases originEcologyProtected <;> simp_all [originAdministration]

example : originAdministration true true = true := by decide
example : originAdministration true false = false := by decide
```

</details>

> 第二十七条　结合产业基础、资源禀赋和区位条件，因地制宜规划中药材种植区域，种植西红花、白术、黑芝麻等道地中药材和丹参、白芷、菊花、蒲公英等大宗中药材，提升规范化、标准化种植水平。

[第 27 条 · 规划依据中的基础和资源 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划依据中的基础和资源。种植区域规划应结合产业基础、资源禀赋，并兼顾本条另列区位条件。 -/
def plantingPlanningFactors (industrialBaseConsidered naturalEndowmentConsidered : Bool) : Bool :=
  industrialBaseConsidered && naturalEndowmentConsidered

theorem plantingPlanningFactorsRequiresBoth (industrialBaseConsidered naturalEndowmentConsidered : Bool) (h : plantingPlanningFactors industrialBaseConsidered naturalEndowmentConsidered = true) :
    industrialBaseConsidered = true ∧ naturalEndowmentConsidered = true := by
  cases industrialBaseConsidered <;> cases naturalEndowmentConsidered <;> simp_all [plantingPlanningFactors]

example : plantingPlanningFactors true true = true := by decide
example : plantingPlanningFactors true false = false := by decide
```

</details>

> 第二十八条　支持药品生产企业、中药材加工企业以及其他以中药材为主要原料的生产企业采用绿色、有机农产品标准种植养殖的中药材，开展趁鲜切制和精深加工。
> 加强中药资源循环利用研究，开展非药用部位、废弃物、副产物的综合利用。

[第 28 条 · 第二款综合利用对象的两项列举 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款综合利用对象的两项列举。废弃物和副产物分别属于开展综合利用的对象。 -/
def resourceReuseCategory (waste byproduct : Bool) : Bool :=
  waste || byproduct

theorem resourceReuseCategoryFromSecond (waste : Bool) : resourceReuseCategory waste true = true := by
  cases waste <;> decide

example : resourceReuseCategory false true = true := by decide
example : resourceReuseCategory false false = false := by decide
```

</details>

> 第二十九条　市、县（市）、区人民政府及其有关部门应当利用本区域中医药资源优势，引导药品生产企业、中药材加工企业以及其他以中药材为主要原料的生产企业向中药材产地延伸产业链，推进中医药与养老、文化旅游、观光休闲、康养、食品等产业融合发展。
> 市、县（市）、区人民政府应当扶持中药材资源丰富或者在中药材种植、加工、流通等方面具有优势的乡镇、村，建设中药材特色乡镇、村。

[第 29 条 · 第二款特色乡镇村扶持 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款特色乡镇村扶持。乡镇村资源丰富或具有种植加工流通等方面优势时属于扶持对象。 -/
def distinctiveLocalitySupport (resourceRich sectorAdvantage : Bool) : Bool :=
  resourceRich || sectorAdvantage

theorem distinctiveLocalitySupportFromSecond (resourceRich : Bool) : distinctiveLocalitySupport resourceRich true = true := by
  cases resourceRich <;> decide

example : distinctiveLocalitySupport false true = true := by decide
example : distinctiveLocalitySupport false false = false := by decide
```

</details>

> 第三十三条　社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、职称评定、学科建设等方面享有与公立中医医疗机构同等的权利。

[第 33 条 · 准入与执业平权 · 查看 Lean 形式化](周口市中医药发展促进条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准入与执业平权。社会力量举办机构享有与公立机构同等的准入和执业权利。 -/
def equalAccessAndPractice (equalAccess equalPractice : Bool) : Bool :=
  equalAccess && equalPractice

theorem equalAccessAndPracticeRequiresBoth (equalAccess equalPractice : Bool) (h : equalAccessAndPractice equalAccess equalPractice = true) :
    equalAccess = true ∧ equalPractice = true := by
  cases equalAccess <;> cases equalPractice <;> simp_all [equalAccessAndPractice]

example : equalAccessAndPractice true true = true := by decide
example : equalAccessAndPractice true false = false := by decide
```

</details>

> 第三十七条　本条例自2026年3月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [周口市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第八条　任何单位和个人享有整洁、优美、宜居的城市市容环境的权利，负有维护市容整洁、保持环境卫生的义务，对违反城市市容和环境卫生规定的行为有权进行劝阻、举报和投诉。
> 鼓励单位和个人为城市市容和环境卫生工作提供技术、资金支持，开展志愿服务活动。

[第 8 条 · 单位和个人的市容环境权利义务 · 查看 Lean 形式化](周口市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的市容环境权利义务。维护市容整洁和环境卫生是义务，对违规行为可劝阻、举报和投诉，技术、资金支持及志愿服务属于鼓励事项。 -/
def sanitationDutyMet (cleanAppearance sanitaryEnvironment : Bool) : Prop :=
  cleanAppearance = true ∧ sanitaryEnvironment = true

def sanitationResponseProtected (violation : Bool) (response : Fin 3) : Prop :=
  violation = true ∧ (response = 0 ∨ response = 1 ∨ response = 2)

theorem sanitationDutyIndependentOfVolunteering {clean sanitary volunteer : Bool}
    (h : sanitationDutyMet clean sanitary ∧ volunteer = false) : sanitary = true := h.1.2

example : sanitationDutyMet true true ∧ false = false ∧ sanitationResponseProtected true 2 := by
  unfold sanitationDutyMet sanitationResponseProtected
  decide
example : ¬ sanitationDutyMet true false ∧ ¬ sanitationResponseProtected false 1 := by
  unfold sanitationDutyMet sanitationResponseProtected
  decide
```

</details>

> 第十七条　新建建筑物外墙或者顶部安装的空调外机、太阳能板（管）、防盗网等设施设备，应当规范设置。

[第 17 条 · 新建建筑外墙或顶部的所列设施设备 · 查看 Lean 形式化](周口市城市市容和环境卫生管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建建筑外墙或顶部的所列设施设备。在新建建筑物外墙或顶部安装本条所指设备时，应规范设置。 -/
def equipmentInstallationDuty (newBuilding exteriorWall roof listedEquipment : Bool) : Prop :=
  newBuilding = true ∧ (exteriorWall = true ∨ roof = true) ∧ listedEquipment = true

theorem roofEquipmentRequiresConformingInstallation (exteriorWall : Bool) :
    equipmentInstallationDuty true exteriorWall true true :=
  ⟨rfl, Or.inr rfl, rfl⟩

example : equipmentInstallationDuty true true false true := by
  unfold equipmentInstallationDuty
  decide
example : ¬ equipmentInstallationDuty false false true true := by
  unfold equipmentInstallationDuty
  decide
```

</details>

### [周口市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665)

索引公布日 2019-11-05，施行日 2020-01-01。

> 第二十九条　有绿地保护和管理责任的单位或者个人，应当按照绿化养护技术规范对城市绿地进行养护管理，加强绿地植物养护、卫生清洁、设施维护和病虫害防治等，保持绿地功能完整和设施完好。

[第 29 条 · 负有城市绿地保护管理责任的单位和个人 · 查看 Lean 形式化](周口市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负有城市绿地保护管理责任的单位和个人。按技术规范管理，落实植物养护、清洁、设施维护和病虫害防治，并保证绿地功能及设施状态。 -/
def urbanGreenSpaceCare (responsible standards plants cleaning maintenance pestControl
    completeFunction intactFacilities : Bool) : Prop :=
  responsible = true →
    standards = true ∧ plants = true ∧ cleaning = true ∧ maintenance = true ∧
      pestControl = true ∧ completeFunction = true ∧ intactFacilities = true

theorem responsibleGreenSpaceCarePreservesFunctionAndFacilities
    {responsible standards plants cleaning maintenance pestControl completeFunction intactFacilities : Bool}
    (h : urbanGreenSpaceCare responsible standards plants cleaning maintenance pestControl
      completeFunction intactFacilities) (hr : responsible = true) :
    completeFunction = true ∧ intactFacilities = true :=
  (h hr).2.2.2.2.2

example : urbanGreenSpaceCare true true true true true true true true := by
  unfold urbanGreenSpaceCare
  decide
example : ¬ urbanGreenSpaceCare true true true true true true true false := by
  unfold urbanGreenSpaceCare
  decide
```

</details>

### [周口市居家社区养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea)

索引公布日 2024-12-24，施行日 2025-03-01。

> 第十三条　居家养老服务，主要通过上门、远程支持等方式，为老年人在其住所内提供生活照料、常用临床护理等照护服务及其他支持性服务。

[第 13 条 · 居家养老非临床支持服务 · 查看 Lean 形式化](周口市居家社区养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家养老非临床支持服务。面向老年人在其住所提供生活照料或其他支持，上门和远程支持是典型方式。 -/
inductive HomeSupportMode where
  | visit | remote | other

def homeDailySupport (olderPerson atResidence dailyCare otherSupport : Bool)
    (_mode : HomeSupportMode) : Prop :=
  olderPerson = true ∧ atResidence = true ∧ (dailyCare = true ∨ otherSupport = true)

theorem remoteDailySupportAtResidence (otherSupport : Bool) :
    homeDailySupport true true true otherSupport .remote :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : homeDailySupport true true false true .visit := by
  unfold homeDailySupport
  decide
example : ¬ homeDailySupport true false true false .remote := by
  unfold homeDailySupport
  decide
```

</details>

> 第十八条　社区养老服务，主要依托社区养老服务设施或者场所，为老年人提供日间照护、短期托养、助餐等服务以及其他支持性服务。

[第 18 条 · 依托社区养老设施或场所的养老服务 · 查看 Lean 形式化](周口市居家社区养老服务促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依托社区养老设施或场所的养老服务。社区养老服务主要依托社区养老设施或场所，面向老人提供日间照护、短期托养、助餐及其他支持。 -/
def typicalCommunityCare (olderPerson facility site dayCare respite meal other : Bool) : Prop :=
  olderPerson = true ∧ (facility = true ∨ site = true) ∧
    (dayCare = true ∨ respite = true ∨ meal = true ∨ other = true)

theorem mealAssistanceThroughCommunitySite :
    typicalCommunityCare true false true false false true false :=
  ⟨rfl, Or.inr rfl, Or.inr (Or.inr (Or.inl rfl))⟩

example : typicalCommunityCare true true false false true false false := by
  unfold typicalCommunityCare
  decide
example : ¬ typicalCommunityCare true false false false true false false := by
  unfold typicalCommunityCare
  decide
```

</details>

> 第二十八条　市、县（市）、区人民政府依托本市行政区域内资源禀赋，打造康养小镇、康养园区、田园综合体等居家社区养老康养载体，开发地方特色品牌康养项目，培育银发经济经营主体，满足多样化养老消费需求，推进居家社区养老服务多业态发展。

[第 28 条 · 市、县（市）、区政府推动居家社区养老康养业态 · 查看 Lean 形式化](周口市居家社区养老服务促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市）、区政府推动居家社区养老康养业态。依托本地资源，建设康养载体、开发地方特色品牌项目并培育银发经济经营主体。 -/
def eldercareDevelopment (localResources platforms localBrand operators : Bool) : Prop :=
  localResources = true ∧ platforms = true ∧ localBrand = true ∧ operators = true

theorem eldercareDevelopmentRequiresLocalBrand {a b c d : Bool}
    (h : eldercareDevelopment a b c d) : c = true := h.2.2.1

example : eldercareDevelopment true true true true := by
  unfold eldercareDevelopment
  decide
example : ¬ eldercareDevelopment true true false true := by
  unfold eldercareDevelopment
  decide
```

</details>

> 第三十二条　市、县（市）、区人民代表大会常务委员会通过听取和审议专项工作报告，开展执法检查，组织人大代表开展专题调研、视察、联动监督等方式，加强对本行政区域内居家社区养老服务工作的监督。

[第 32 条 · 人大常委会对本行政区域居家社区养老服务的监督 · 查看 Lean 形式化](周口市居家社区养老服务促进条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大常委会对本行政区域居家社区养老服务的监督。条文列举专项报告听审、执法检查及组织人大代表调研、视察、联动监督等方式。 -/
inductive EldercareOversightMethod where
  | specialReport | enforcementInspection | deputyResearch | deputyVisit | jointOversight
  | other
  deriving DecidableEq

def listedEldercareOversight (standingCommittee ownJurisdiction : Bool)
    (method : EldercareOversightMethod) : Prop :=
  standingCommittee = true ∧ ownJurisdiction = true ∧ method ≠ .other

theorem enforcementInspectionIsListedOversight :
    listedEldercareOversight true true .enforcementInspection :=
  ⟨rfl, rfl, by decide⟩

example : listedEldercareOversight true true .jointOversight := by
  unfold listedEldercareOversight
  decide
example : ¬ listedEldercareOversight true false .specialReport := by
  unfold listedEldercareOversight
  decide
```

</details>

### [周口市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第九条　公民应当维护公共秩序，遵守下列规定：
> （一）公众场合衣着整洁得体，言行举止符合公共礼仪，文明使用公共设施；
> （二）在公共交通工具上使用电子设备时不外放声音；
> （三）等待服务或者参加活动时遵守秩序，服从管理；
> （四）遇突发事件，服从现场指挥，配合应急处置，不聚集、围观；
> （五）法律、法规的其他规定。

[第 9 条 · 第二项 · 查看 Lean 形式化](周口市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。在公共交通工具上使用电子设备时，外放声音违反该项规定。 -/
def playbackViolation (onPublicTransit usingDevice audiblePlayback : Bool) : Bool :=
  onPublicTransit && usingDevice && audiblePlayback

theorem publicTransitPlaybackViolates : playbackViolation true true true = true := rfl

example : playbackViolation true true true = true := rfl
example : playbackViolation true true false = false := rfl
example : playbackViolation false true true = false := rfl
```

</details>

> 第十条　公民应当文明出行，遵守下列规定：
> （一）驾驶机动车辆应当礼让行人，规范使用灯光喇叭，积水路段低速行驶，拥堵路段依次通行，不强行超车、突然变道、急转急停，主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其它有紧急情况的车辆；
> （二）驾驶非机动车应当按照交通信号灯指示行驶，不逆向行驶，不长时间并道行驶和追逐嬉戏，不违反规定进入机动车道、人行道；
> （三）驾驶机动车辆、非机动车辆，应当按照规定系安全带或者佩戴头盔；不以手持方式使用通讯工具；不超载、超速；不向车外抛洒物品；
> （四）公共客运车辆、出租车驾驶员应当遵守职业规范，保持车辆性能良好，整洁卫生，按照规定线路和速度行驶，在规定站点有序停靠和上下乘客，不甩客、不欺客、不拒客，按照规定计价收费；
> （五）按照交通信号灯指示通行，在人行道内行走；横过道路时应当快速安全通过人行横道或者过街设施，不低头看手机或者接打电话；不乱穿马路，不跨越道路隔离设施，不在行车道内停留、嬉戏；
> （六）不损坏共享交通工具及其相关设施设备，使用后按照指定地点有序停放；
> （七）不在行车道内、交通信号灯路口兜售、发放物品或者乞讨；
> （八）法律、法规的其他规定。

[第 10 条 · 第六项 · 查看 Lean 形式化](周口市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项。共享交通工具与相关设施设备不得损坏，工具使用后应在指定地点有序停放。 -/
def sharedVehicleCompliant (damaged finished designatedPlace orderly : Bool) : Bool :=
  !damaged && (!finished || (designatedPlace && orderly))

theorem sharedVehicleParkingRequired (orderly : Bool) :
    sharedVehicleCompliant false true false orderly = false := by
  cases orderly <;> rfl

example : sharedVehicleCompliant false true true true = true := rfl
example : sharedVehicleCompliant false true true false = false := rfl
example : sharedVehicleCompliant true false false false = false := rfl
```

</details>

> 第三十八条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。

[第 38 条 · 从轻、减轻或不予行政处罚 · 查看 Lean 形式化](周口市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从轻、减轻或不予行政处罚。将是否违反本条例实施不文明行为作为前提，并分别判断主动消除或减轻危害后果和轻微及时纠正且无危害后果。 -/
def noPenalty (violation minor promptCorrection harmful : Bool) : Bool :=
  violation && minor && promptCorrection && !harmful

def mitigationRequired (violation voluntarilyEliminated voluntarilyReduced : Bool) : Bool :=
  violation && (voluntarilyEliminated || voluntarilyReduced)

theorem minorCorrectedHarmlessViolationUnpunished :
    noPenalty true true true false = true := rfl

example : noPenalty true true true false = true := rfl
example : noPenalty true true false false = false := rfl
example : noPenalty true true true true = false := rfl
example : mitigationRequired true false true = true := rfl
example : mitigationRequired true false false = false := rfl
```

</details>

### [周口市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a)

索引公布日 2022-11-16，施行日 2023-01-01。

> 第六条　建设本市行政区域内的现代化水网，逐步连通沙河、颍河、涡河、贾鲁河、汾河以及其他自然水系，加强引调水后续工程和调蓄工程及其配套设施建设，实行智慧化调控，构建内外连通、蓄泄兼备、旱浇涝排、功能多样、生态宜居的现代化水网，实现丰枯调剂，相互补充，优化水资源配置，提高供水保障能力。

[第 6 条 · 周口市现代化水网建设 · 查看 Lean 形式化](周口市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周口市现代化水网建设。逐步连通自然水系，并加强引调水、调蓄及配套设施建设，实行智慧化调控。 -/
def waterNetworkPlan (riverConnections transferWorks storageWorks supportingFacilities smartControl : Bool) : Prop :=
  riverConnections = true ∧ transferWorks = true ∧ storageWorks = true ∧
    supportingFacilities = true ∧ smartControl = true

theorem waterNetworkRequiresSmartControl {a b c d e : Bool}
    (h : waterNetworkPlan a b c d e) : e = true := h.2.2.2.2

example : waterNetworkPlan true true true true true := by
  unfold waterNetworkPlan
  decide
example : ¬ waterNetworkPlan true true true true false := by
  unfold waterNetworkPlan
  decide
```

</details>

### [周口市淮阳龙湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十条　《淮阳龙湖保护总体规划》《河南省淮阳龙湖国家湿地公园总体规划》是淮阳龙湖保护、管理和利用的依据。

[第 10 条 · 淮阳龙湖保护、管理和利用的规划依据 · 查看 Lean 形式化](周口市淮阳龙湖保护条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 淮阳龙湖保护、管理和利用的规划依据。两部列名总体规划作为保护、管理和利用三类活动的依据。 -/
inductive Plan where
  | lakeProtection | nationalWetlandPark | other
  deriving DecidableEq
inductive Activity where
  | protect | manage | use

def isBasis : Plan → Activity → Bool
  | .lakeProtection, _ => true
  | .nationalWetlandPark, _ => true
  | .other, _ => false

theorem namedPlansCoverAllUses (activity : Activity) :
    isBasis .lakeProtection activity = true ∧
    isBasis .nationalWetlandPark activity = true := ⟨rfl, rfl⟩

example : isBasis .nationalWetlandPark .manage = true := rfl
example : isBasis .other .use = false := rfl
```

</details>

> 第十五条　淮阳龙湖保护区内的违法建（构）筑物应当依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规和本条例相关规定限期予以处理。

[第 15 条 · 违法建（构）筑物的处理期限 · 查看 Lean 形式化](周口市淮阳龙湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建（构）筑物的处理期限。保护区内的违法建（构）筑物应依法限期处理。处理期限由适用规定确定。 -/
def structureDispositionTimely (inProtectedArea unlawful : Bool)
    (completionDay deadline : Nat) : Prop :=
  inProtectedArea = true → unlawful = true → completionDay ≤ deadline

theorem lateStructureDispositionFails {completionDay deadline : Nat}
    (late : deadline < completionDay) :
    ¬ structureDispositionTimely true true completionDay deadline := by
  intro timely
  exact Nat.not_lt_of_ge (timely rfl rfl) late

example : structureDispositionTimely true true 7 7 := by
  intro _ _
  decide
example : ¬ structureDispositionTimely true true 8 7 :=
  lateStructureDispositionFails (by decide)
example : structureDispositionTimely false true 8 7 := by
  intro outside _
  cases outside
```

</details>

> 第三十三条　淮阳龙湖管理机构可以根据淮阳龙湖保护区环境容量和实际需要，合理确定游览接待容量、年可游天数和游览线路；可以限制或者调整部分区域游览线路，但是应当提前公示限制或者调整内容。

[第 33 条 · 游览线路限制、调整的提前公示 · 查看 Lean 形式化](周口市淮阳龙湖保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游览线路限制、调整的提前公示。对部分区域游览线路采取限制或调整措施，应提前公示对应内容。 -/
def routeNoticeSatisfied (restricts adjusts noticeGivenInAdvance : Bool) : Bool :=
  !(restricts || adjusts) || noticeGivenInAdvance

theorem routeAdjustmentRequiresNotice :
    routeNoticeSatisfied false true false = false := rfl

example : routeNoticeSatisfied true false true = true := rfl
example : routeNoticeSatisfied true false false = false := rfl
example : routeNoticeSatisfied false false false = true := rfl
```

</details>

> 第四十六条　违反本条例规定，相关行政主管部门已经给予罚款处罚的，淮阳龙湖管理机构不再给予罚款的行政处罚。
> 同一个违法行为违反多个法律规范应当给予罚款处罚的，按照罚款数额高的规定处罚。

[第 46 条 · 罚款避免重复及数额选择 · 查看 Lean 形式化](周口市淮阳龙湖保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款避免重复及数额选择。对已由相关主管部门处以罚款的同一违反条例行为，管理机构不得再罚款。同一违法行为同时触发两项罚款规定时，按数额较高的规定处罚。 -/
def managementFineBarred (ordinanceViolation priorDepartmentFine : Bool) : Bool :=
  ordinanceViolation && priorDepartmentFine

def higherFineAmount (first second : Nat) : Nat := max first second

theorem priorFineBarsManagementFine :
    managementFineBarred true true = true := rfl

example : managementFineBarred true true = true := rfl
example : managementFineBarred true false = false := rfl
example : higherFineAmount 50 80 = 80 := by decide
example : higherFineAmount 80 50 ≠ 50 := by decide
```

</details>

### [周口市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764)

索引公布日 2022-08-29，施行日 2022-11-01。

> 第三条　本条例所称电梯，是指按照国务院批准的特种设备目录确定的电梯，包括载人（货）电梯、自动扶梯、自动人行道和杂物电梯等。

[第 3 条 · 目录认定依据 · 查看 Lean 形式化](周口市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录认定依据。电梯定义以国务院批准的特种设备目录确定为依据。 -/
def catalogElevator (catalogStateCouncilApproved listedAsElevator : Bool) : Bool :=
  catalogStateCouncilApproved && listedAsElevator

theorem catalogElevatorRequiresBoth (catalogStateCouncilApproved listedAsElevator : Bool) (h : catalogElevator catalogStateCouncilApproved listedAsElevator = true) :
    catalogStateCouncilApproved = true ∧ listedAsElevator = true := by
  cases catalogStateCouncilApproved <;> cases listedAsElevator <;> simp_all [catalogElevator]

example : catalogElevator true true = true := by decide
example : catalogElevator true false = false := by decide
```

</details>

> 第六条　市、县（市）、区市场监督管理部门是特种设备安全监督主管部门，对本行政区域内电梯安全实施监督管理。
> 发展改革、教育、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、商务、文化广电旅游、应急管理、消防救援等部门或者机构应当按照各自职责，共同做好电梯安全监督管理相关工作。

[第 6 条 · 市场监管部门监督范围 · 查看 Lean 形式化](周口市电梯安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管部门监督范围。由本行政区域的市场监督管理部门实施电梯安全监督管理。 -/
def elevatorSupervisionAuthority (marketRegulator withinJurisdiction : Bool) : Bool :=
  marketRegulator && withinJurisdiction

theorem elevatorSupervisionAuthorityRequiresBoth (marketRegulator withinJurisdiction : Bool) (h : elevatorSupervisionAuthority marketRegulator withinJurisdiction = true) :
    marketRegulator = true ∧ withinJurisdiction = true := by
  cases marketRegulator <;> cases withinJurisdiction <;> simp_all [elevatorSupervisionAuthority]

example : elevatorSupervisionAuthority true true = true := by decide
example : elevatorSupervisionAuthority true false = false := by decide
```

</details>

> 第十五条　电梯生产单位应当对电梯安全性能负责，并遵守下列规定:
> （一）在电梯投入使用前，为电梯使用单位提供安全使用培训服务；
> （二）对电梯安全运行和维护保养情况进行跟踪调查和了解并如实记录；对存在的问题提出改进建议；
> （三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，并向特种设备安全监督主管部门报告；
> （四）法律、法规以及安全技术规范和相关标准等其他规定。

[第 15 条 · 第二项运行和维保跟踪义务 · 查看 Lean 形式化](周口市电梯安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项运行和维保跟踪义务。生产单位应跟踪调查了解电梯运行和维保情况并如实记录。 -/
def manufacturerFollowUp (operatingAndMaintenanceFollowed truthfullyRecorded : Bool) : Bool :=
  operatingAndMaintenanceFollowed && truthfullyRecorded

theorem manufacturerFollowUpRequiresBoth (operatingAndMaintenanceFollowed truthfullyRecorded : Bool) (h : manufacturerFollowUp operatingAndMaintenanceFollowed truthfullyRecorded = true) :
    operatingAndMaintenanceFollowed = true ∧ truthfullyRecorded = true := by
  cases operatingAndMaintenanceFollowed <;> cases truthfullyRecorded <;> simp_all [manufacturerFollowUp]

example : manufacturerFollowUp true true = true := by decide
example : manufacturerFollowUp true false = false := by decide
```

</details>

> 第十九条　电梯所有权人应当承担电梯改造、修理、更新、维护保养、检验、检测、日常运行等相关费用，并定期公示费用使用情况。委托物业服务企业或者其他管理人管理电梯并另有约定的，从其约定。
> 住宅小区电梯的改造、修理、更新以及加装视频监控设施、配置备用电源或者电梯自动救援操作装置等费用，依照有关规定从住宅专项维修资金中列支；无住宅专项维修资金或者资金不足的，由电梯所有权人筹集。
> 经电梯所有权人共同决定，住宅小区电梯投放商业广告的收入可以优先用于电梯修理、维护保养和保险等支出。

[第 19 条 · 一般费用和公示义务 · 查看 Lean 形式化](周口市电梯安全管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般费用和公示义务。一般安排下所有权人承担电梯相关费用并定期公示使用情况。 -/
def ownerExpenseDuties (ownerBearsCosts periodicDisclosure : Bool) : Bool :=
  ownerBearsCosts && periodicDisclosure

theorem ownerExpenseDutiesRequiresBoth (ownerBearsCosts periodicDisclosure : Bool) (h : ownerExpenseDuties ownerBearsCosts periodicDisclosure = true) :
    ownerBearsCosts = true ∧ periodicDisclosure = true := by
  cases ownerBearsCosts <;> cases periodicDisclosure <;> simp_all [ownerExpenseDuties]

example : ownerExpenseDuties true true = true := by decide
example : ownerExpenseDuties true false = false := by decide
```

</details>

> 第二十一条　电梯维护保养单位应当对其维护保养的电梯安全性能负责，确保维护保养质量，遵守下列规定：
> （一）根据法律、法规以及安全技术规范和相关标准等规定，按照维护保养合同、产品使用维护说明书对电梯进行维护保养；
> （二）维护保养人员具有相应资格，在维护保养现场采取必要的安全防护措施，保证作业安全；
> （三）定期对维护保养人员进行安全教育和培训，建立教育培训档案，培训记录等资料保存期限不少于规定时限；
> （四）接到故障通知、事故报告或者电梯乘用人求助后，立即赶赴现场，及时排除故障，并实施救援；
> （五）在维护保养过程中发现电梯未经定期检验、检验不合格的，存在事故隐患、报停、报废电梯的，或者违规进行电梯更新、改造、修理的，立即书面告知电梯使用单位；
> （六）对公众聚集场所使用频次较高的电梯以及使用年限超过十五年的电梯，根据电梯运行的实际状况，增加维护保养次数和维护保养项目；
> （七）不得将维护保养业务转包或者以授权、委托、挂靠等方式变相转包；
> （八）法律、法规以及安全技术规范和相关标准等其他规定。

[第 21 条 · 第三项定期培训及档案 · 查看 Lean 形式化](周口市电梯安全管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项定期培训及档案。维护保养单位须组织定期培训并建立教育培训档案。 -/
def maintenanceTrainingDuties (periodicTraining trainingArchive : Bool) : Bool :=
  periodicTraining && trainingArchive

theorem maintenanceTrainingDutiesRequiresBoth (periodicTraining trainingArchive : Bool) (h : maintenanceTrainingDuties periodicTraining trainingArchive = true) :
    periodicTraining = true ∧ trainingArchive = true := by
  cases periodicTraining <;> cases trainingArchive <;> simp_all [maintenanceTrainingDuties]

example : maintenanceTrainingDuties true true = true := by decide
example : maintenanceTrainingDuties true false = false := by decide
```

</details>

### [周口市贾鲁河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，促进跨行政区域流域协同保护，推动经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 生态环境与跨区保护目的 · 查看 Lean 形式化](周口市贾鲁河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境与跨区保护目的。立法目的包括加强流域生态环境保护与促进跨行政区域协同保护。 -/
def basinProtectionPurposes (environmentalProtection crossRegionCooperation : Bool) : Bool :=
  environmentalProtection && crossRegionCooperation

theorem basinProtectionPurposesRequiresBoth (environmentalProtection crossRegionCooperation : Bool) (h : basinProtectionPurposes environmentalProtection crossRegionCooperation = true) :
    environmentalProtection = true ∧ crossRegionCooperation = true := by
  cases environmentalProtection <;> cases crossRegionCooperation <;> simp_all [basinProtectionPurposes]

example : basinProtectionPurposes true true = true := by decide
example : basinProtectionPurposes true false = false := by decide
```

</details>

> 第十四条　市人民政府应当与郑州市、开封市、许昌市人民政府建立健全贾鲁河生态环境保护联合预防预警机制和应急处置联动机制，发现重大隐患和问题的，应当采取措施及时协调处置；发生突发生态环境事件时，协同采取措施控制污染，共同推动生态环境治理和修复工作。

[第 14 条 · 跨市生态保护机制 · 查看 Lean 形式化](周口市贾鲁河保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市生态保护机制。市政府与三市共同建立健全联合预防预警和应急处置联动机制。 -/
def jointProtectionMechanisms (jointEarlyWarning coordinatedResponse : Bool) : Bool :=
  jointEarlyWarning && coordinatedResponse

theorem jointProtectionMechanismsRequiresBoth (jointEarlyWarning coordinatedResponse : Bool) (h : jointProtectionMechanisms jointEarlyWarning coordinatedResponse = true) :
    jointEarlyWarning = true ∧ coordinatedResponse = true := by
  cases jointEarlyWarning <;> cases coordinatedResponse <;> simp_all [jointProtectionMechanisms]

example : jointProtectionMechanisms true true = true := by decide
example : jointProtectionMechanisms true false = false := by decide
```

</details>

> 第十八条　市、贾鲁河流域县、区司法机关应当与毗邻同级司法机关协同，建立健全贾鲁河保护工作的司法协作机制，完善执法信息交换互通、案件线索移送等工作制度，共同预防和惩治破坏流域防洪安全、生态安全、工程安全和供水安全等违法犯罪活动。

[第 18 条 · 司法协作制度 · 查看 Lean 形式化](周口市贾鲁河保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法协作制度。司法机关协作机制包括执法信息交换互通和案件线索移送制度。 -/
def judicialCooperationProcedures (informationExchange clueTransfer : Bool) : Bool :=
  informationExchange && clueTransfer

theorem judicialCooperationProceduresRequiresBoth (informationExchange clueTransfer : Bool) (h : judicialCooperationProcedures informationExchange clueTransfer = true) :
    informationExchange = true ∧ clueTransfer = true := by
  cases informationExchange <;> cases clueTransfer <;> simp_all [judicialCooperationProcedures]

example : judicialCooperationProcedures true true = true := by decide
example : judicialCooperationProcedures true false = false := by decide
```

</details>

> 第四十七条　鼓励在保护生态环境的前提下，充分利用贾鲁河流域资源禀赋，因地制宜发展优质蔬菜、畜禽生产、农作物新品种、餐饮食品等特色产业，持续擦亮中原粮仓名片，打造中原菜都品牌，创建中原牧场样板。

[第 47 条 · 特色产业发展前提 · 查看 Lean 形式化](周口市贾鲁河保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色产业发展前提。特色产业发展受生态保护前提约束并需因地制宜。 -/
def distinctiveIndustryCondition (protectsEcology locallyAdapted : Bool) : Bool :=
  protectsEcology && locallyAdapted

theorem distinctiveIndustryConditionRequiresBoth (protectsEcology locallyAdapted : Bool) (h : distinctiveIndustryCondition protectsEcology locallyAdapted = true) :
    protectsEcology = true ∧ locallyAdapted = true := by
  cases protectsEcology <;> cases locallyAdapted <;> simp_all [distinctiveIndustryCondition]

example : distinctiveIndustryCondition true true = true := by decide
example : distinctiveIndustryCondition true false = false := by decide
```

</details>

### [周口市高标准农田建设保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8)

索引公布日 2025-10-24，施行日 2026-01-01。

> 第三条　高标准农田建设和保护坚持政府主导、社会参与，统筹规划、分步实施，建管并重、量质并举，绿色发展、永续利用原则。

[第 3 条 · 政府主导与社会参与原则 · 查看 Lean 形式化](周口市高标准农田建设保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导与社会参与原则。建设保护工作坚持政府主导和社会参与。 -/
def farmlandGovernancePrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem farmlandGovernancePrinciplesRequiresBoth (governmentLed publicParticipation : Bool) (h : farmlandGovernancePrinciples governmentLed publicParticipation = true) :
    governmentLed = true ∧ publicParticipation = true := by
  cases governmentLed <;> cases publicParticipation <;> simp_all [farmlandGovernancePrinciples]

example : farmlandGovernancePrinciples true true = true := by decide
example : farmlandGovernancePrinciples true false = false := by decide
```

</details>

> 第十条　下列区域为高标准农田建设限制区域：
> （一）生态脆弱区域；
> （二）历史遗留的挖损、塌陷、压占等造成土地严重损毁且难以恢复的区域；
> （三）安全利用类耕地；
> （四）易受自然灾害损毁且难以恢复的区域；
> （五）建设限制的其他区域。

[第 10 条 · 首项和第三项限制情形 · 查看 Lean 形式化](周口市高标准农田建设保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首项和第三项限制情形。生态脆弱区域与安全利用类耕地分别属于建设限制区域。 -/
def someRestrictedFarmland (ecologicallyFragile safeUseCropland : Bool) : Bool :=
  ecologicallyFragile || safeUseCropland

theorem someRestrictedFarmlandFromSecond (ecologicallyFragile : Bool) : someRestrictedFarmland ecologicallyFragile true = true := by
  cases ecologicallyFragile <;> decide

example : someRestrictedFarmland false true = true := by decide
example : someRestrictedFarmland false false = false := by decide
```

</details>

> 第十七条　市、县（市）、区人民政府鼓励高标准农田数字化建设，应用物联网、大数据、人工智能等新质生产力技术，推动水肥一体化、智能灌溉、墒情病情虫情苗情灾情自动监测、智慧气象服务等，提高生产精准化、智能化水平。

[第 17 条 · 数字化建设的两类用途 · 查看 Lean 形式化](周口市高标准农田建设保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化建设的两类用途。智能灌溉与智慧气象服务均是条文列举的数字化建设方向。 -/
def digitalFarmingApplications (smartIrrigation smartWeatherService : Bool) : Bool :=
  smartIrrigation && smartWeatherService

theorem digitalFarmingApplicationsRequiresBoth (smartIrrigation smartWeatherService : Bool) (h : digitalFarmingApplications smartIrrigation smartWeatherService = true) :
    smartIrrigation = true ∧ smartWeatherService = true := by
  cases smartIrrigation <;> cases smartWeatherService <;> simp_all [digitalFarmingApplications]

example : digitalFarmingApplications true true = true := by decide
example : digitalFarmingApplications true false = false := by decide
```

</details>

> 第二十三条　高标准农田设施按照谁受益、谁管护，谁使用、谁管护的原则，确定管护主体：
> （一）村集体统一经营使用的，由农村集体经济组织负责管护；
> （二）流转给新型农业经营主体的，由经营主体负责管护；
> （三）自主组织实施建设的，由项目建设主体负责管护；
> （四）县（市）、区农业农村部门会同乡镇人民政府确定的其他管护主体。

[第 23 条 · 前三项管护主体 · 查看 Lean 形式化](周口市高标准农田建设保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三项管护主体。集体统一经营、向新型农业经营主体流转和自主组织建设分别对应法定管护人。 -/
inductive FacilityArrangement where
  | collectiveOperation | transferred | selfBuilt
  deriving DecidableEq

inductive ResponsibleParty where
  | ruralCollective | agriculturalOperator | projectBuilder
  deriving DecidableEq

def facilityManager : FacilityArrangement → ResponsibleParty
  | .collectiveOperation => .ruralCollective
  | .transferred => .agriculturalOperator
  | .selfBuilt => .projectBuilder

theorem transferredFacilityManagedByOperator :
    facilityManager .transferred = .agriculturalOperator := by rfl

example : facilityManager .collectiveOperation = .ruralCollective := by decide
example : facilityManager .selfBuilt ≠ .agriculturalOperator := by decide
```

</details>

> 第三十三条　本条例自2026年1月1日施行。

[第 33 条 · 施行日起点 · 查看 Lean 形式化](周口市高标准农田建设保护条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日起点。以 YYYYMMDD 编码的有效日期自 2026 年 1 月 1 日起满足本条起点。 -/
def onOrAfterCommencement (date : Nat) : Bool :=
  decide (20260101 ≤ date)

theorem previousDayBeforeCommencement :
    onOrAfterCommencement 20251231 = false := by decide

example : onOrAfterCommencement 20260101 = true := by decide
example : onOrAfterCommencement 20251231 ≠ true := by decide
```

</details>

### [河南周口国家农业高新技术产业示范区发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796)

索引公布日 2023-12-28，施行日 2024-03-01。

> 第十六条　农高区应当根据国土空间规划，结合功能定位，坚持农地农用，创新土地管理和供应方式，加强土地用途管制，节约集约使用土地。

[第 16 条 · 土地使用的规划、定位和用途 · 查看 Lean 形式化](河南周口国家农业高新技术产业示范区发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用的规划、定位和用途。核对农高区土地使用是否符合国土空间规划和功能定位，并核对农地用途、用途管制和节约集约要求。 -/
def landUseConditions (followsPlan fitsFunction agriculturalLand agriculturalUse
    respectsUseControls efficientUse : Bool) : Bool :=
  followsPlan && fitsFunction && (!agriculturalLand || agriculturalUse) &&
    respectsUseControls && efficientUse

theorem divertedAgriculturalLandFails :
    landUseConditions true true true false true true = false := rfl

example : landUseConditions true true true true true true = true := rfl
example : landUseConditions true true true false true true = false := rfl
example : landUseConditions true true false false true true = true := rfl
example : landUseConditions false true true true true true = false := rfl
```

</details>

> 第三十一条　鼓励农高区内的企业联合高等院校、科研机构开展科技研发、人才联合培养等协同创新活动，建立企业技术中心、国家重点实验室、行业创新中心等研发机构，形成以企业为主体、市场为导向的产学研用结合的技术创新体系。

[第 31 条 · 农高区企业的协同创新 · 查看 Lean 形式化](河南周口国家农业高新技术产业示范区发展促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农高区企业的协同创新。列举农高区内企业联合高校或科研机构开展的研发与人才联合培养，以及列名研发机构和技术创新体系目标。 -/
inductive Partner where
  | university | researchInstitution | other
inductive Innovation where
  | research | jointTraining | other
inductive ResearchBody where
  | enterpriseTechnologyCenter | nationalKeyLaboratory | industryInnovationCenter | other

def listedCollaboration (enterpriseInZone : Bool) : Partner → Innovation → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => enterpriseInZone

def listedResearchBody (enterpriseInZone : Bool) : ResearchBody → Bool
  | .enterpriseTechnologyCenter | .nationalKeyLaboratory | .industryInnovationCenter =>
    enterpriseInZone
  | .other => false

def innovationSystemTarget (enterpriseLed marketOriented integratesIndustryAcademiaResearchUse : Bool) : Bool :=
  enterpriseLed && marketOriented && integratesIndustryAcademiaResearchUse

theorem universityTrainingEncouraged :
    listedCollaboration true .university .jointTraining = true := rfl

example : listedResearchBody true .industryInnovationCenter = true := rfl
example : listedCollaboration false .researchInstitution .research = false := rfl
example : innovationSystemTarget true true false = false := rfl
```

</details>

> 第四十三条　鼓励社会化服务组织为农高区提供病虫害统防统治、农业机械专业作业、农业废弃物回收处理等服务，加强社会化服务组织与公益性农业技术推广机构的合作衔接，提高农高区社会化服务水平。

[第 43 条 · 农高区社会化服务（节选） · 查看 Lean 形式化](河南周口国家农业高新技术产业示范区发展促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农高区社会化服务（节选）。适用主体为社会化服务组织，节选建模面向农高区的农业机械专业作业、农业废弃物回收处理，以及与公益性农业技术推广机构的合作衔接。 -/
inductive Service where
  | professionalMachineryOperations | agriculturalWasteRecoveryAndTreatment | other

def listedService (socializedServiceOrganization servesZone : Bool) : Service → Bool
  | .professionalMachineryOperations | .agriculturalWasteRecoveryAndTreatment =>
    socializedServiceOrganization && servesZone
  | .other => false

def listedCooperation (socializedServiceOrganization publicInterestAgriculturalExtension : Bool) : Bool :=
  socializedServiceOrganization && publicInterestAgriculturalExtension

theorem listedServicesEncouragedInZone :
    listedService true true .professionalMachineryOperations = true ∧
    listedService true true .agriculturalWasteRecoveryAndTreatment = true := ⟨rfl, rfl⟩

example : listedCooperation true true = true := rfl
example : listedService true false .professionalMachineryOperations = false := rfl
```

</details>

> 第四十四条　农高区实施和深化行政审批改革，创新管理服务方式，优化审批流程，完善联审联批、绿色通道、全程代办等服务措施，加强事中事后监管。

[第 44 条 · 审批服务措施与监管 · 查看 Lean 形式化](河南周口国家农业高新技术产业示范区发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批服务措施与监管。区内审批改革应涵盖联合审查审批、绿色通道、全程代办，并加强事中和事后监管。 -/
def approvalMeasuresCovered (jointReview greenChannel fullAgency duringOversight
    followUpOversight : Bool) : Bool :=
  jointReview && greenChannel && fullAgency && duringOversight && followUpOversight

theorem approvalReformNeedsFollowUp :
    approvalMeasuresCovered true true true true false = false := rfl

example : approvalMeasuresCovered true true true true true = true := rfl
example : approvalMeasuresCovered true true true true false = false := rfl
example : approvalMeasuresCovered true true false true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [周口市中医药发展促进条例](原文/周口市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb) | 37 | [1](周口市中医药发展促进条例.lean#L11) · [2](周口市中医药发展促进条例.lean#L26) · [3](周口市中医药发展促进条例.lean#L42) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [9](周口市中医药发展促进条例.lean#L57) · [第 10 条 · 义务](行为规范001.lean#L12) · [11](周口市中医药发展促进条例.lean#L77) · [12](周口市中医药发展促进条例.lean#L92) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [14](周口市中医药发展促进条例.lean#L107) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [20](周口市中医药发展促进条例.lean#L123) · [第 21 条 · 并列四项任务](条文补录1101.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L39) · [23](周口市中医药发展促进条例.lean#L138) · [24](周口市中医药发展促进条例.lean#L155) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L12) · [26](周口市中医药发展促进条例.lean#L178) · [27](周口市中医药发展促进条例.lean#L193) · [28](周口市中医药发展促进条例.lean#L208) · [29](周口市中医药发展促进条例.lean#L223) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L28) · [第 32 条 · 并列三项任务](条文补录1101.lean#L52) · [33](周口市中医药发展促进条例.lean#L238) · [第 34 条 · 并列两项任务](条文补录1101.lean#L65) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [37](施行日期.lean#L1) |
| [周口市城市市容和环境卫生管理条例](原文/周口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [8](周口市城市市容和环境卫生管理条例.lean#L11) · [第 9 条 · 依规办理核对](条文补录3801.lean#L26) · [第 10 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L25) · [第 12 条 · 分项义务](条文补录301.lean#L54) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 及时办理](条文补录1201.lean#L13) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [17](周口市城市市容和环境卫生管理条例.lean#L33) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 20 条 · 禁止](行为规范001.lean#L62) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 禁止](行为规范001.lean#L66) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 义务](行为规范001.lean#L70) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 两项禁止](条文补录601.lean#L66) · [第 28 条 · 普遍禁止](条文补录701.lean#L27) · [第 29 条 · 分项义务](条文补录301.lean#L74) · [第 30 条 · 禁止行为](条文补录001.lean#L62) · [第 31 条 · 阶段义务](条文补录501.lean#L41) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 37 条 · 制定编制主体](条文补录2201.lean#L38) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 42 条 · 办理管理主体](条文补录2201.lean#L51) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 罚款区间](条文补录001.lean#L85) · [第 45 条 · 罚款区间](条文补录001.lean#L100) · [第 46 条 · 罚款区间](条文补录001.lean#L113) · [第 47 条 · 罚款区间](条文补录001.lean#L126) · [第 48 条 · 罚款区间](条文补录001.lean#L141) · [第 49 条 · 罚款区间](数值规则.lean#L24) · [第 50 条 · 罚款区间](条文补录001.lean#L154) · [第 51 条 · 罚款区间](条文补录001.lean#L170) · [第 52 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 53 条 · 罚款区间](条文补录001.lean#L184) · [第 54 条 · 罚款区间](条文补录001.lean#L198) · [第 55 条 · 罚款区间](条文补录001.lean#L211) · [第 56 条 · 罚款区间](条文补录001.lean#L224) · [第 57 条 · 罚款区间](条文补录001.lean#L241) · [第 58 条 · 罚款区间](条文补录001.lean#L254) · [第 59 条 · 罚款区间](条文补录001.lean#L269) · [第 60 条 · 罚款区间](条文补录001.lean#L282) · [第 61 条 · 罚款区间](条文补录001.lean#L296) · [第 62 条 · 罚款区间](条文补录001.lean#L309) · [第 63 条 · 罚款区间](条文补录001.lean#L322) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [周口市城市绿化条例](原文/周口市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 比例下限](条文补录101.lean#L33) · [第 11 条 · 义务](行为规范001.lean#L77) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 13 条 · 数量下限](条文补录101.lean#L46) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 15 条 · 标准规范核对](条文补录1401.lean#L52) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L67) · [第 18 条 · 期限余量](数值规则.lean#L37) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 23 条 · 比例下限](条文补录101.lean#L65) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 28 条 · 义务](行为规范001.lean#L81) · [29](周口市城市绿化条例.lean#L11) · [第 30 条 · 并列行为核对](条文补录2301.lean#L40) · [第 31 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 33 条 · 禁止](行为规范001.lean#L85) · [第 34 条 · 禁止](行为规范001.lean#L89) · [第 35 条 · 禁止](行为规范001.lean#L93) · [第 36 条 · 禁止](行为规范001.lean#L97) · [第 37 条 · 禁止行为](条文补录001.lean#L335) · [第 38 条 · 义务](行为规范001.lean#L101) · [第 39 条 · 禁止行为](条文补录001.lean#L357) · [第 40 条 · 义务](行为规范001.lean#L105) · [第 41 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L375) · [第 43 条 · 罚款区间](条文补录001.lean#L388) · [第 44 条 · 罚款区间](条文补录001.lean#L401) · [第 45 条 · 罚款区间](条文补录001.lean#L414) · [第 46 条 · 罚款区间](条文补录001.lean#L430) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 48 条 · 何时开始施行](条文补录001.lean#L446) |
| [周口市居家社区养老服务促进条例](原文/周口市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 普遍禁止](条文补录701.lean#L79) · [第 4 条 · 义务](行为规范001.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 支持事项](条文补录1501.lean#L96) · [第 11 条 · 支持事项](条文补录1501.lean#L110) · [第 12 条 · 并列三项任务](条文补录1101.lean#L104) · [13](周口市居家社区养老服务促进条例.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [18](周口市居家社区养老服务促进条例.lean#L34) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 25 条 · 义务](行为规范001.lean#L135) · [第 26 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 并列两项任务](条文补录1101.lean#L117) · [28](周口市居家社区养老服务促进条例.lean#L54) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 31 条 · 并列五项任务](条文补录1101.lean#L130) · [32](周口市居家社区养老服务促进条例.lean#L72) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 34 条 · 法律法规转致](条文补录1001.lean#L117) · [第 35 条 · 何时开始施行](条文补录001.lean#L498) |
| [周口市文明行为促进条例](原文/周口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L92) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L142) · [第 8 条 · 制定文件](条文补录1601.lean#L116) · [9](周口市文明行为促进条例.lean#L11) · [10](周口市文明行为促进条例.lean#L30) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 17 条 · 义务](行为规范001.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 义务](行为规范001.lean#L154) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 并列三项任务](条文补录1101.lean#L143) · [第 27 条 · 明示途径核对](条文补录2701.lean#L38) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 32 条 · 社会公开](条文补录1201.lean#L78) · [第 33 条 · 首项明确行为的行使权利](条文补录18401.lean#L11) · [第 34 条 · 责任转致核对](条文补录3301.lean#L12) · [第 35 条 · 罚款区间](数值规则.lean#L64) · [第 36 条 · 罚款区间](条文补录001.lean#L511) · [第 37 条 · 罚款区间](条文补录001.lean#L524) · [38](周口市文明行为促进条例.lean#L54) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 41 条 · 制定编制主体](条文补录2201.lean#L64) · [第 42 条 · 何时开始施行](条文补录14401.lean#L14) |
| [周口市水资源管理条例](原文/周口市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 鼓励事项](条文补录1501.lean#L124) · [6](周口市水资源管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L161) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L165) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 鼓励事项](条文补录1501.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L169) · [第 14 条 · 实施事项](条文补录1701.lean#L77) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 16 条 · 义务与禁止](条文补录601.lean#L144) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 20 条 · 义务](行为规范001.lean#L173) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 并列四项任务](条文补录1101.lean#L169) · [第 23 条 · 义务](行为规范001.lean#L177) · [第 24 条 · 义务](行为规范001.lean#L181) · [第 25 条 · 罚款区间](数值规则.lean#L77) · [第 26 条 · 罚款区间](条文补录001.lean#L538) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 何时开始施行](条文补录001.lean#L554) |
| [周口市淮阳龙湖保护条例](原文/周口市淮阳龙湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 数量下限](条文补录101.lean#L95) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 职责分工事项](条文补录801.lean#L86) · [第 7 条 · 分项义务](条文补录301.lean#L117) · [第 8 条 · 并列三项任务](条文补录1101.lean#L182) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [10](周口市淮阳龙湖保护条例.lean#L79) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 适用语境与履行义务](条文补录14801.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L188) · [15](周口市淮阳龙湖保护条例.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 22 条 · 并列四项任务](条文补录1101.lean#L195) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 26 条 · 禁止行为](条文补录001.lean#L567) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 28 条 · 禁止行为](条文补录001.lean#L588) · [第 29 条 · 加强工作](条文补录1701.lean#L103) · [第 30 条 · 义务](行为规范001.lean#L192) · [第 31 条 · 加强工作](条文补录1701.lean#L116) · [第 32 条 · 义务](行为规范001.lean#L196) · [33](周口市淮阳龙湖保护条例.lean#L35) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 35 条 · 及时办理](条文补录1201.lean#L91) · [第 36 条 · 规定要求核对](条文补录1401.lean#L91) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 38 条 · 义务](行为规范001.lean#L200) · [第 39 条 · 法律法规转致](条文补录1001.lean#L143) · [第 40 条 · 罚款区间](数值规则.lean#L90) · [第 41 条 · 罚款区间](条文补录001.lean#L605) · [第 42 条 · 罚款区间](条文补录001.lean#L623) · [第 43 条 · 罚款区间](条文补录001.lean#L644) · [第 44 条 · 同版引款前件](条文补录10201.lean#L12) · [第 45 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [46](周口市淮阳龙湖保护条例.lean#L50) · [第 47 条 · 何时开始施行](条文补录14401.lean#L28) |
| [周口市电梯安全管理条例](原文/周口市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](周口市电梯安全管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [6](周口市电梯安全管理条例.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L258) · [第 8 条 · 义务](行为规范001.lean#L262) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 标准规范核对](条文补录1401.lean#L143) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 13 条 · 并列原则核对](条文补录1401.lean#L156) · [第 14 条 · 禁止](行为规范001.lean#L266) · [15](周口市电梯安全管理条例.lean#L42) · [第 16 条 · 数量下限](条文补录101.lean#L107) · [第 17 条 · 择一事由和适用性核对](条文补录7901.lean#L66) · [第 18 条 · 列举情形之一](条文补录301.lean#L139) · [19](周口市电梯安全管理条例.lean#L61) · [第 20 条 · 分项禁止](条文补录301.lean#L159) · [21](周口市电梯安全管理条例.lean#L78) · [第 22 条 · 主体许可行为](条文补录901.lean#L12) · [第 23 条 · 立即办理](条文补录1201.lean#L104) · [第 24 条 · 义务](行为规范001.lean#L270) · [第 25 条 · 期限余量](数值规则.lean#L116) · [第 26 条 · 并列三项任务](条文补录1101.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L274) · [第 28 条 · 罚款区间](条文补录001.lean#L753) · [第 29 条 · 罚款区间](条文补录001.lean#L766) · [第 30 条 · 罚款区间](条文补录001.lean#L779) · [第 31 条 · 罚款区间](条文补录001.lean#L792) · [第 32 条 · 罚款区间](条文补录001.lean#L805) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 35 条 · 何时开始施行](条文补录001.lean#L818) |
| [周口市贾鲁河保护条例](原文/周口市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb) | 55 | [1](周口市贾鲁河保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 开展活动](条文补录1701.lean#L168) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 办理程度核对](条文补录2501.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L281) · [第 12 条 · 义务](行为规范001.lean#L285) · [第 13 条 · 义务](行为规范001.lean#L289) · [14](周口市贾鲁河保护条例.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L293) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 17 条 · 义务](行为规范001.lean#L297) · [18](周口市贾鲁河保护条例.lean#L41) · [第 19 条 · 并列四项任务](条文补录1101.lean#L234) · [第 20 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L301) · [第 22 条 · 并列四项任务](条文补录1101.lean#L247) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 义务](行为规范001.lean#L305) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L260) · [第 28 条 · 义务](行为规范001.lean#L309) · [第 29 条 · 义务](行为规范001.lean#L313) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 32 条 · 及时办理](条文补录1201.lean#L117) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 34 条 · 禁止行为](条文补录001.lean#L831) · [第 35 条 · 并列两项任务](条文补录1101.lean#L273) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 38 条 · 明示途径核对](条文补录2701.lean#L77) · [第 39 条 · 禁止行为](条文补录001.lean#L850) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 41 条 · 义务](行为规范001.lean#L317) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 43 条 · 鼓励事项](条文补录1501.lean#L166) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L181) · [47](周口市贾鲁河保护条例.lean#L56) · [第 48 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 49 条 · 办理程度核对](条文补录2501.lean#L78) · [第 50 条 · 法律法规转致](条文补录1001.lean#L169) · [第 51 条 · 罚款区间](数值规则.lean#L129) · [第 52 条 · 罚款区间](条文补录001.lean#L868) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 55 条 · 何时开始施行](条文补录14201.lean#L42) |
| [周口市高标准农田建设保护条例](原文/周口市高标准农田建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L181) · [3](周口市高标准农田建设保护条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 加强工作](条文补录1701.lean#L181) · [第 7 条 · 征求职责核对](条文补录2801.lean#L39) · [第 8 条 · 条件义务](条文补录401.lean#L197) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [10](周口市高标准农田建设保护条例.lean#L26) · [第 11 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 征求职责核对](条文补录2801.lean#L52) · [第 14 条 · 协调职责核对](条文补录2801.lean#L65) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 并列三项任务](条文补录1101.lean#L286) · [17](周口市高标准农田建设保护条例.lean#L45) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 20 条 · 听取职责核对](条文补录2801.lean#L78) · [第 21 条 · 事后履责分支核对](条文补录3701.lean#L68) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L194) · [23](周口市高标准农田建设保护条例.lean#L60) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 27 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 29 条 · 公示公开要求](条文补录2401.lean#L24) · [第 30 条 · 禁止行为](条文补录001.lean#L885) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 32 条 · 法律法规转致](条文补录1001.lean#L195) · [33](周口市高标准农田建设保护条例.lean#L88) |
| [河南周口国家农业高新技术产业示范区发展促进条例](原文/河南周口国家农业高新技术产业示范区发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L324) · [第 6 条 · 义务](行为规范001.lean#L328) · [第 7 条 · 职责分工事项](条文补录801.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L332) · [第 9 条 · 义务](行为规范001.lean#L336) · [第 10 条 · 分项义务](条文补录301.lean#L199) · [第 11 条 · 主体许可行为](条文补录901.lean#L25) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 并列行为核对](条文补录2301.lean#L82) · [第 14 条 · 规划方案核对](条文补录1401.lean#L182) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [16](河南周口国家农业高新技术产业示范区发展促进条例.lean#L11) · [第 17 条 · 规划方案核对](条文补录1401.lean#L195) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 20 条 · 统筹推进职责核对](条文补录2801.lean#L91) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 27 条 · 支持事项](条文补录1501.lean#L194) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [31](河南周口国家农业高新技术产业示范区发展促进条例.lean#L55) · [第 32 条 · 支持事项](条文补录1501.lean#L208) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 34 条 · 层级履行核对](条文补录4701.lean#L58) · [第 35 条 · 职责分工事项](条文补录801.lean#L146) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 37 条 · 并列五项任务](条文补录1101.lean#L299) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 41 条 · 鼓励事项](条文补录1501.lean#L222) · [第 42 条 · 阶段义务](条文补录501.lean#L106) · [43](河南周口国家农业高新技术产业示范区发展促进条例.lean#L87) · [44](河南周口国家农业高新技术产业示范区发展促进条例.lean#L29) · [第 45 条 · 会同职责核对](条文补录2801.lean#L117) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 48 条 · 法律法规转致](条文补录1001.lean#L208) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 50 条 · 何时开始施行](条文补录001.lean#L904) |
| [周口市公园条例](原文/周口市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L15) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L35) · [第 15 条 · 规定要求核对](条文补录1401.lean#L13) · [第 16 条 · 规定要求核对](条文补录1401.lean#L26) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 19 条 · 分项义务](条文补录301.lean#L32) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L43) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 禁止](行为规范001.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L55) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 规定要求核对](条文补录1401.lean#L39) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 30 条 · 禁止行为](条文补录001.lean#L14) · [第 31 条 · 法律法规转致](条文补录1001.lean#L39) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L34) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L49) |
| [周口市大气污染防治条例](原文/周口市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 普遍义务](条文补录701.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L112) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 义务](行为规范001.lean#L124) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 并列义务](条文补录401.lean#L93) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 并列公开核对](条文补录2301.lean#L54) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 条件禁止](条文补录401.lean#L106) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 条件义务](条文补录401.lean#L119) · [第 23 条 · 两项禁止](条文补录601.lean#L118) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 25 条 · 标准规范核对](条文补录1401.lean#L65) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 29 条 · 加强工作](条文补录1701.lean#L64) · [第 30 条 · 职责分工事项](条文补录801.lean#L56) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 32 条 · 制定文件](条文补录1601.lean#L51) · [第 33 条 · 各级职责](条文补录701.lean#L53) · [第 34 条 · 及时办理](条文补录1201.lean#L39) · [第 35 条 · 周期办理](条文补录1201.lean#L52) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 37 条 · 普遍禁止](条文补录701.lean#L66) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 39 条 · 法律法规转致](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L459) · [第 41 条 · 倍数罚款](条文补录101.lean#L81) · [第 42 条 · 罚款区间](条文补录001.lean#L472) · [第 43 条 · 罚款区间](数值规则.lean#L51) · [第 44 条 · 罚款区间](条文补录001.lean#L485) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [周口市港口和航道条例](原文/周口市港口和航道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 3 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L207) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 12 条 · 规划方案核对](条文补录1401.lean#L117) · [第 13 条 · 加强工作](条文补录1701.lean#L129) · [第 14 条 · 规划方案核对](条文补录1401.lean#L130) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 义务](行为规范001.lean#L211) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 义务](行为规范001.lean#L215) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 26 条 · 义务](行为规范001.lean#L219) · [第 27 条 · 义务](行为规范001.lean#L223) · [第 28 条 · 义务](行为规范001.lean#L227) · [第 29 条 · 义务](行为规范001.lean#L231) · [第 30 条 · 义务](行为规范001.lean#L235) · [第 31 条 · 义务](行为规范001.lean#L239) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 35 条 · 禁止行为](条文补录001.lean#L659) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 禁止行为](条文补录001.lean#L680) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 39 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 41 条 · 并列义务](条文补录401.lean#L184) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L243) · [第 44 条 · 义务](行为规范001.lean#L247) · [第 45 条 · 并列四项任务](条文补录1101.lean#L208) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 47 条 · 组织活动](条文补录1701.lean#L142) · [第 48 条 · 阶段义务](条文补录501.lean#L80) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 50 条 · 义务](行为规范001.lean#L251) · [第 51 条 · 责任转致核对](条文补录3301.lean#L26) · [第 52 条 · 罚款区间](条文补录001.lean#L701) · [第 53 条 · 罚款区间](条文补录001.lean#L714) · [第 54 条 · 罚款区间](条文补录001.lean#L727) · [第 55 条 · 罚款区间](数值规则.lean#L103) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 58 条 · 何时开始施行](条文补录001.lean#L740) |
