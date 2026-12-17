# 长沙市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 53 件**　共归档 53 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,932 / 1,932 个可计条号，其中 1,887 条涉及具体规则，另有 45 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [浏阳河管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　浏阳河的管理应遵循全面规划，综合防治，统一管理，分级负责，服从防洪，合理利用的原则。

[第 3 条 · 浏阳河管理原则 · 查看 Lean 形式化](浏阳河管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 浏阳河管理原则。六项原则须同时落实。 -/
def principles (planning prevention unified graded flood rational : Bool) : Bool :=
  planning && prevention && unified && graded && flood && rational
theorem comprehensivePlanningRequired : principles false true true true true true = false := rfl
example : principles true true true true true true = true := rfl
example : principles true true true true false true = false := rfl
```

</details>

> 第六条　浏阳河流域应保护自然植被，涵养水源，营造护岸林带，防治水土流失，改善生态环境。

[第 6 条 · 浏阳河流域生态保护 · 查看 Lean 形式化](浏阳河管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 浏阳河流域生态保护。在流域内五项生态保护措施均适用。 -/
def meetsDuties (inBasin vegetation sources bankForest erosion ecology : Bool) : Bool :=
  !inBasin || (vegetation && sources && bankForest && erosion && ecology)
theorem waterConservationRequired : meetsDuties true true false true true true = false := rfl
example : meetsDuties true true true true true true = true := rfl
example : meetsDuties true true true false true true = false := rfl
```

</details>

> 第八条　严格执行国家关于防治地表水污染的规定，禁止向浏阳河倾倒和排放油、酸、碱类等有毒有害物质和工业废渣、垃圾及其他废弃物。

[第 8 条 · 向浏阳河倾倒和排放 · 查看 Lean 形式化](浏阳河管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向浏阳河倾倒和排放。向浏阳河倾倒或排放条文所列有毒有害物质或废弃物均被禁止。 -/
def prohibited (intoRiver dumping discharging toxic industrialSlag garbage otherWaste : Bool) : Bool :=
  intoRiver && (dumping || discharging) && (toxic || industrialSlag || garbage || otherWaste)
theorem garbageDumpingProhibited : prohibited true true false false false true false = true := rfl
example : prohibited true false true false true false false = true := rfl
example : prohibited false true false false false true false = false := rfl
```

</details>

> 第九条　浏阳河的河道管理范围：有堤防的河道为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区，两岸堤防及护堤地。无堤防的河道以历史最高洪水位或者设计洪水位确定。

[第 9 条 · 浏阳河河道管理范围 · 查看 Lean 形式化](浏阳河管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 浏阳河河道管理范围。有堤防时识别两岸堤防之间的列举区域及堤防、护堤地。无堤防时依据依法采用的洪水位界线。 -/
def inRange (embanked betweenListed embankment protectionLand withinApplicableFloodLine : Bool) : Bool :=
  if embanked then betweenListed || embankment || protectionLand else withinApplicableFloodLine
theorem embankmentProtectionLandIncluded : inRange true false false true false = true := rfl
example : inRange false false false false true = true := rfl
example : inRange true false false false true = false := rfl
```

</details>

> 第十四条　浏阳河沿岸各级人民政府应加强对浏阳河渔业和其他水生资源的管理。禁止在河内使用毒品、炸药及禁用渔具非法捕捞水生动物。

[第 14 条 · 沿岸政府水生资源管理职责 · 查看 Lean 形式化](浏阳河管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿岸政府水生资源管理职责。对沿岸各级人民政府同时检查渔业和其他水生资源管理。 -/
def meetsManagementDuty (riparianGovernment fisheries otherAquaticResources : Bool) : Bool :=
  !riparianGovernment || (fisheries && otherAquaticResources)
theorem otherAquaticResourcesRequired : meetsManagementDuty true true false = false := rfl
example : meetsManagementDuty true true true = true := rfl
example : meetsManagementDuty true false true = false := rfl
```

</details>

> 第十七条　在堤防管理范围内，禁止建房、爆破、钻探、开渠、打井、挖窑、取土、葬坟、挖筑鱼塘、存放物料、开采地下资源、进行考古发掘以及开展集市贸易等危及堤防安全的行为。

[第 17 条 · 堤防管理范围内的土地使用限制 · 查看 Lean 形式化](浏阳河管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 堤防管理范围内的土地使用限制。检查管理范围内建房、挖筑鱼塘、存放物料和集市贸易。 -/
def prohibitedLandUse (managed building pond storage market : Bool) : Bool :=
  managed && (building || pond || storage || market)
theorem marketInManagedAreaProhibited : prohibitedLandUse true false false false true = true := rfl
example : prohibitedLandUse true false true false false = true := rfl
example : prohibitedLandUse false false false false true = false := rfl
```

</details>

### [长沙市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67)

索引公布日 2026-04-11，施行日 2026-04-11。

> 第二十二条　常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市实际。

[第 22 条 · 常委会会议对地方性法规案的主要审议事项 · 查看 Lean 形式化](长沙市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议对地方性法规案的主要审议事项。主要审议事项包括草案与宪法、法律、行政法规及本省地方性法规有无抵触，以及草案是否符合本市实际。模型检查审议范围。 -/
def coversMainReviewMatters
    (constitution statutes administrativeRegulations provincialRegulations localConditions : Bool) : Bool :=
  constitution && statutes && administrativeRegulations && provincialRegulations && localConditions

theorem localConditionsAreRequired
    (constitution statutes administrativeRegulations provincialRegulations : Bool) :
    coversMainReviewMatters constitution statutes administrativeRegulations provincialRegulations false =
      false := by
  simp [coversMainReviewMatters]

example : coversMainReviewMatters true true true true true = true := by decide
example : coversMainReviewMatters true true true false true = false := by decide
```

</details>

### [长沙市人民代表大会常务委员会立法听证办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926)

国家库快照版本 4028abcc612777930161287ebb183926。

> 第十六条　听证会设书记员若干名，负责听证记录和其他有关事项。

[第 16 条 · 听证会书记员的设置和职责 · 查看 Lean 形式化](长沙市人民代表大会常务委员会立法听证办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证会书记员的设置和职责。听证会须设书记员，书记员承担听证记录和其他有关事项。条文未列明具体员额。 -/
def hearingClerkArrangement (clerkCount : Nat) (handlesRecord handlesOtherMatters : Bool) : Bool :=
  decide (0 < clerkCount) && handlesRecord && handlesOtherMatters

theorem missingRecordDutyFails (clerkCount : Nat) :
    hearingClerkArrangement clerkCount false true = false := by
  simp [hearingClerkArrangement]

example : hearingClerkArrangement 2 true true = true := by decide
example : hearingClerkArrangement 0 true true = false := by decide
```

</details>

### [长沙市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc)

索引公布日 2009-05-29。

> 第三十五条　管理中心应当在办公场所、服务网站公开住房公积金贷款的条件、程序，在有效防范风险的前提下，住房公积金贷款手续应当简便、快捷。

[第 35 条 · 全文 · 查看 Lean 形式化](长沙市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公积金中心在办公处及网站公开条件程序，防范风险下简化提速。 -/
def housingFundLoanDisclosure35 (managementCenter publishedAtOffice publishedOnWebsite disclosesConditionsProcedures safeguardsRisk efficientProcess : Bool) : Bool := managementCenter && publishedAtOffice && publishedOnWebsite && disclosesConditionsProcedures && safeguardsRisk && efficientProcess
theorem housingFundLoanDisclosure35Positive : housingFundLoanDisclosure35 true true true true true true = true := rfl
example : housingFundLoanDisclosure35 true true true true true true = true := rfl
example : housingFundLoanDisclosure35 true true false true true true = false := rfl
```

</details>

### [长沙市公路管理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1)

国家库快照版本 4028abcc61277793016128729da630a1。

> 第十四条　在大中型公路桥梁、公路渡口上下游各200米和公路隧道上方、洞口外100米范围内禁止采挖砂石、取土、伐木、爆破和倾倒垃圾。

[第 14 条 · 公路桥梁、渡口和隧道相关范围的非爆破作业限制 · 查看 Lean 形式化](长沙市公路管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路桥梁、渡口和隧道相关范围的非爆破作业限制。禁止在桥梁和渡口上下游各200米内，以及隧道上方或洞口外100米内采挖砂石、取土、伐木或倾倒垃圾。 -/
inductive HighwayLocation where
  | upstreamOrDownstreamOfLargeOrMediumBridge (meters : Nat)
  | upstreamOrDownstreamOfFerry (meters : Nat)
  | aboveTunnel
  | outsideTunnelMouth (meters : Nat)
  | elsewhere

inductive HighwayActivity where
  | extractSandOrStone | removeSoil | cutTrees | dumpWaste | other

def inRestrictedHighwayArea : HighwayLocation → Bool
  | .upstreamOrDownstreamOfLargeOrMediumBridge meters
  | .upstreamOrDownstreamOfFerry meters => decide (meters ≤ 200)
  | .aboveTunnel => true
  | .outsideTunnelMouth meters => decide (meters ≤ 100)
  | .elsewhere => false

def highwayActivityProhibited (location : HighwayLocation) (activity : HighwayActivity) : Bool :=
  inRestrictedHighwayArea location && match activity with
  | .extractSandOrStone | .removeSoil | .cutTrees | .dumpWaste => true
  | .other => false

theorem tunnelMouthBoundaryProhibitsSoilRemoval :
    highwayActivityProhibited (.outsideTunnelMouth 100) .removeSoil = true := by decide

example : highwayActivityProhibited (.upstreamOrDownstreamOfFerry 200) .dumpWaste = true := by decide
example : highwayActivityProhibited (.outsideTunnelMouth 101) .removeSoil = false := by decide
```

</details>

### [长沙市关于集会游行示威的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3)

国家库快照版本 4028abcc612777930161287fff3c39e3。

> 第一条　为保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》和有关法规，结合本市情况，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保障权利及维护社会安定和公共秩序。 -/
def assemblyPurposes (protectRights maintainOrder : Bool) : Bool :=
  protectRights && maintainOrder

theorem assemblyPurposes_rule (protectRights maintainOrder : Bool) (ha : protectRights = true) (hb : maintainOrder = true) : assemblyPurposes protectRights maintainOrder = true := by
  simp [assemblyPurposes, *]

example : assemblyPurposes true true = true := by decide
example : assemblyPurposes true false = false := by decide
```

</details>

> 第三条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安分局、县公安局；游行、示威路线经过两个以上区、县的，主管机关是市公安局。

[第 3 条 · 市级主管机关 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管机关。游行或示威路线跨越两个以上区县时由市公安局主管。 -/
def municipalJurisdiction (isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) : Bool :=
  isProcessionOrDemonstration && crossesAtLeastTwoDistrictsOrCounties

theorem municipalJurisdiction_rule (isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) (ha : isProcessionOrDemonstration = true) (hb : crossesAtLeastTwoDistrictsOrCounties = true) : municipalJurisdiction isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties = true := by
  simp [municipalJurisdiction, *]

example : municipalJurisdiction true true = true := by decide
example : municipalJurisdiction true false = false := by decide
```

</details>

> 第六条　申请集会、游行、示威的负责人向主管机关递交书面申请时，应交验本人居民身份证，填写集会游行示威申请登记表，回答经办人员的有关询问。以国家机关、社会团体、企业事业组织的名义组织或参加集会、游行、示威的，还应提交单位主要负责人签名和加盖公章的批准文书。
> 举行集会、游行、示威的申请时间，从主管机关接受集会游行示威申请登记表时起计算。

[第 6 条 · 单位批准文书 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位批准文书。以单位名义组织或参加时的单位批准文书须具备签名及公章。 -/
def organizationApproval (principalSigned officialSeal : Bool) : Bool :=
  principalSigned && officialSeal

theorem organizationApproval_rule (principalSigned officialSeal : Bool) (ha : principalSigned = true) (hb : officialSeal = true) : organizationApproval principalSigned officialSeal = true := by
  simp [organizationApproval, *]

example : organizationApproval true true = true := by decide
example : organizationApproval true false = false := by decide
```

</details>

> 第十一条　主管机关应当采取下列措施，保障依法举行的集会、游行、示威顺利进行：
> （一）派出人民警察维持交通秩序和社会秩序，并指定人民警察现场负责人；
> （二）对集会、游行、示威的机动车辆发给临时专用通行证；
> （三）对使用的音响设备，发给现场使用许可证。

[第 11 条 · 证件措施 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件措施。依法举行活动的机动车辆应发临时专用通行证。 -/
def temporaryVehiclePass (lawfullyHeld usesMotorVehicle : Bool) : Bool :=
  lawfullyHeld && usesMotorVehicle

theorem temporaryVehiclePass_rule (lawfullyHeld usesMotorVehicle : Bool) (ha : lawfullyHeld = true) (hb : usesMotorVehicle = true) : temporaryVehiclePass lawfullyHeld usesMotorVehicle = true := by
  simp [temporaryVehiclePass, *]

example : temporaryVehiclePass true true = true := by decide
example : temporaryVehiclePass true false = false := by decide
```

</details>

> 第十二条　对下列破坏依法举行集会、游行、示威的人民警察应当予以制止；不听制止的，公安机关可以处以警告或者十五日以下拘留：
> (一)以暴力、胁迫手段扰乱集会、游行、示威的；
> (二)聚众冲击集会、游行、示威的；
> (三)以其他方法破坏集会、游行、示威的。

[第 12 条 · 拘留上限 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拘留上限。仅核对本条规定的拘留期限上限。 -/
def withinDetentionCap (days : Nat) : Bool :=
  decide (days ≤ 15)

theorem withinDetentionCap_rule  : withinDetentionCap 15 = true := by
  simp [withinDetentionCap, *]

example : withinDetentionCap 15 = true := by decide
example : withinDetentionCap 16 = false := by decide
```

</details>

> 第十三条　举行集会、游行、示威，不得违反治安管理法规，不得进行犯罪活动或者煽动犯罪。
> 参加集会、游行、示威的公民，必须携带居民身份证或其他能证明本人身份的有效证件，并遵守下列规定：
> （一）不得携带武器、管制刀具、爆炸物品和其他危险物品；
> （二）不得拦截车辆、设置路障，不得破坏交通工具、交通设施；
> （三）不得冲击国家机关、军事机关、广播电台、电视台、报社等单位；
> （四）不得沿途涂写、张贴标语、漫画和其他宣传品；
> （五）不得发表、呼喊、散发与本集会、游行、示威目的不相符合的演讲、口号、传单，不得打出与集会、游行、示威目的不相符的横幅标语；
> （六）不得投掷危及人身安全的物品；
> （七）不得损毁绿地、园林、公共设施；
> （八）不得造谣惑众，不得诽谤、侮辱他人。

[第 13 条 · 身份证件 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 身份证件。参加人须携带身份证或其他有效身份证明。 -/
def carriesIdentityProof (residentId otherValidId : Bool) : Bool :=
  residentId || otherValidId

theorem carriesIdentityProof_rule (otherValidId : Bool) : carriesIdentityProof true otherValidId = true := by
  simp [carriesIdentityProof, *]

example : carriesIdentityProof true false = true := by decide
example : carriesIdentityProof false false = false := by decide
```

</details>

> 第十六条　下列场所周边距离十米至三百米内，非经湖南省人民政府批准不得举行集会、游行、示威：
> （一）国宾下榻处；
> （二）重要军事设施；
> （三）飞机场、火车站。
> 前款所列场所的具体周边距离按省人民政府的规定执行。

[第 16 条 · 批准机关 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准机关。处于条文明示的须批准情形时，由省人民政府批准。 -/
def hasProvincialApproval (approvalRequired provinceApproved : Bool) : Bool :=
  approvalRequired && provinceApproved

theorem hasProvincialApproval_rule (approvalRequired provinceApproved : Bool) (ha : approvalRequired = true) (hb : provinceApproved = true) : hasProvincialApproval approvalRequired provinceApproved = true := by
  simp [hasProvincialApproval, *]

example : hasProvincialApproval true true = true := by decide
example : hasProvincialApproval true false = false := by decide
```

</details>

> 第十七条　集会、游行、示威的负责人，应与人民警察现场负责人保持联系，指定参加集会、游行、示威人数十分之一的人员佩戴统一标志，协助人民警
> 察维持秩序，严格防止其他人加入。

[第 17 条 · 负责人联络及标志 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责人联络及标志。负责人须与现场负责人保持联系，指定的协助人员须佩戴统一标志。 -/
def liaisonAndInsignia (liaisonMaintained uniformInsignia : Bool) : Bool :=
  liaisonMaintained && uniformInsignia

theorem liaisonAndInsignia_rule (liaisonMaintained uniformInsignia : Bool) (ha : liaisonMaintained = true) (hb : uniformInsignia = true) : liaisonAndInsignia liaisonMaintained uniformInsignia = true := by
  simp [liaisonAndInsignia, *]

example : liaisonAndInsignia true true = true := by decide
example : liaisonAndInsignia true false = false := by decide
```

</details>

> 第十八条　在游行、示威队伍行进路线前方出现下列情况之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行、示威队伍的行进路线，并立即通知游行示威的负责人：
> （一）发生重大交通事故或者交通堵塞尚未排除；
> （二）发生火灾事故或其他严重灾害事故；
> （三）发生严重治安或刑事案件；
> （四）发生其他不可预料的情况。

[第 18 条 · 变更后的通知 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更后的通知。现场负责人变更路线后应立即通知游行、示威负责人。 -/
def routeChangeNotice (routeChanged organizerImmediatelyNotified : Bool) : Bool :=
  routeChanged && organizerImmediatelyNotified

theorem routeChangeNotice_rule (routeChanged organizerImmediatelyNotified : Bool) (ha : routeChanged = true) (hb : organizerImmediatelyNotified = true) : routeChangeNotice routeChanged organizerImmediatelyNotified = true := by
  simp [routeChangeNotice, *]

example : routeChangeNotice true true = true := by decide
example : routeChangeNotice true false = false := by decide
```

</details>

> 第十九条　集会、游行、示威在下列单位所在地举行或者经过的，主管机关为维持秩序，可在附近设置临时警戒线，未经人民警察许可，不得逾越：
> （一）国家机关、军事机关和其他重要机关；
> （二）广播电台、电视台等重要新闻单位；
> （三）国家规定的其他重要警卫目标和要害部位。

[第 19 条 · 许可事项 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可事项。仅核对条文所述越线须经人民警察许可的条件。 -/
def permissionToCross (temporaryLineApplies policePermissionGranted : Bool) : Bool :=
  temporaryLineApplies && policePermissionGranted

theorem permissionToCross_rule (temporaryLineApplies policePermissionGranted : Bool) (ha : temporaryLineApplies = true) (hb : policePermissionGranted = true) : permissionToCross temporaryLineApplies policePermissionGranted = true := by
  simp [permissionToCross, *]

example : permissionToCross true true = true := by decide
example : permissionToCross true false = false := by decide
```

</details>

> 第二十条　举行集会、游行、示威时使用未经许可或虽经许可未按主管机关规定使用机动车辆、音响设备和宣传品的，由公安机关予以制止，可以对其负责人和直接责任人员处以警告或者十五日以下拘留；不听制止的，由公安机关责令解散；拒不解散的，强行予以驱散，并将拒不服从的人员强行带离现场或者立即予以拘留。

[第 20 条 · 警告适用条件 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警告适用条件。仅核对使用不符合许可规定的列明物品时可处警告。 -/
def warningAvailable (usesCoveredItem useUnauthorizedOrNoncompliant : Bool) : Bool :=
  usesCoveredItem && useUnauthorizedOrNoncompliant

theorem warningAvailable_rule (usesCoveredItem useUnauthorizedOrNoncompliant : Bool) (ha : usesCoveredItem = true) (hb : useUnauthorizedOrNoncompliant = true) : warningAvailable usesCoveredItem useUnauthorizedOrNoncompliant = true := by
  simp [warningAvailable, *]

example : warningAvailable true true = true := by decide
example : warningAvailable true false = false := by decide
```

</details>

> 第二十一条　举行集会、游行、示威有违法犯罪行为的，破坏依法举行集会、游行、示威的，依法追究法律责任。

[第 21 条 · 依法追责 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法追责。活动中违法犯罪或破坏依法举行的活动，依法追究法律责任。 -/
def legalAccountability (offenseDuringEvent disruptsLawfulEvent : Bool) : Bool :=
  offenseDuringEvent || disruptsLawfulEvent

theorem legalAccountability_rule (disruptsLawfulEvent : Bool) : legalAccountability true disruptsLawfulEvent = true := by
  simp [legalAccountability, *]

example : legalAccountability true false = true := by decide
example : legalAccountability false false = false := by decide
```

</details>

> 第二十三条　本规定自公布之日起施行。1987年1月21日公布的《长沙市关于游行示威的暂行规定》同时废止。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](长沙市关于集会游行示威的规定.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本规定于公布当日开始施行，采用相对日序表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startedOnPublication (publicationDay day : Int) : Bool :=
  decide (publicationDay ≤ day)

theorem startedOnPublication_rule (publicationDay : Int) : startedOnPublication publicationDay publicationDay = true := by
  simp [startedOnPublication, *]

example : startedOnPublication 0 0 = true := by decide
example : startedOnPublication 0 (-1) = false := by decide
```

</details>

### [长沙市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc)

索引公布日 2021-10-20，施行日 2021-10-20。

> 第十四条　严格管理区内饲养普通犬只的，每户限养一只。导盲犬和肢体重残人扶助犬除外。

[第 14 条 · 全文 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。严格管理区普通犬每户一只，导盲及肢残扶助犬除外。 -/
def ordinaryDogCountAllowed14 (strictArea : Bool) (ordinaryCount : Nat) : Bool :=
  !strictArea || decide (ordinaryCount ≤ 1)
theorem strictZoneDogCount14 : ordinaryDogCountAllowed14 true 1 = true := by decide
example : ordinaryDogCountAllowed14 false 2 = true := by decide
example : ordinaryDogCountAllowed14 true 2 = false := by decide
```

</details>

> 第十五条　养犬人应当将犬只送农业（畜牧）行政管理部门设置的犬只免疫点进行狂犬病疫苗免疫接种，取得犬只免疫证明。
> 初生幼犬三月龄时进行狂犬病疫苗初次免疫，十二月龄时进行第二次免疫，以后每隔十二个月免疫一次。
> 相关部门应当将犬只免疫情况录入养犬管理服务信息系统。

[第 15 条 · 行政手续 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政手续。养犬人须经指定点取得凭证，主管部门录入管理服务系统。 -/
def dogAdministrativeRecords15 (dogOwner designatedSite obtainedImmunizationProof agencyRecordedInSystem : Bool) : Bool := dogOwner && designatedSite && obtainedImmunizationProof && agencyRecordedInSystem
theorem dogAdministrativeRecords15Positive : dogAdministrativeRecords15 true true true true = true := rfl
example : dogAdministrativeRecords15 true true true true = true := rfl
example : dogAdministrativeRecords15 true true false true = false := rfl
```

</details>

> 第三十五条　鼓励具备条件的相关行业协会、动物保护组织等依法成立的社会团体开展犬只的收容、领养工作，但不得从事犬只营利性活动，并接受相关管理部门的监督。

[第 35 条 · 全文 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。鼓励合格社会团体依法开展非营利收容领养，须接受监管。 -/
def dogShelterSupport35 (lawfulQualifiedSocialGroup shelter adoption forProfit acceptsOversight : Bool) : Bool := lawfulQualifiedSocialGroup && (shelter || adoption) && !forProfit && acceptsOversight
theorem dogShelterSupport35Positive : dogShelterSupport35 true false true false true = true := rfl
example : dogShelterSupport35 true false true false true = true := rfl
example : dogShelterSupport35 true false true true true = false := rfl
```

</details>

> 第三十九条　违反本条例第十四条规定，在严格管理区内饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收超养犬只，每超养一只并处一千元罚款。

[第 39 条 · 逾期未改正的并处罚款 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正的并处罚款。严格管理区内超养且逾期未改正的，每超养一只罚一千元 -/
def excessDogFine (strictArea overdue : Bool) (dogs limit : Nat) : Nat :=
  if strictArea && overdue then (dogs - limit) * 1000 else 0

theorem twoExcessDogsFine (limit : Nat) :
    excessDogFine true true (limit + 2) limit = 2000 := by
  have h : limit + 2 - limit = 2 := by omega
  simp [excessDogFine, h]

example : excessDogFine true true 4 1 = 3000 := by decide
example : excessDogFine true false 4 1 = 0 := by decide
```

</details>

> 第四十三条　违反本条例第二十条规定，携带未在本市取得许可的普通犬只进入本市严格管理区且超过三个月的，由公安机关责令限期改正；逾期不改正的，扣押犬只，处一千元罚款。

[第 43 条 · 逾期未改正的罚款 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正的罚款。未在本市许可的普通犬进入本市严格管理区超过三个月，逾期不改正的罚一千元 -/
def visitingDogFine (ordinary localPermit strictArea overdue : Bool)
    (overThreeMonths : Bool) : Nat :=
  if ordinary && !localPermit && strictArea && overdue && overThreeMonths then 1000 else 0

theorem threeMonthsNoFine :
    visitingDogFine true false true true false = 0 := by decide

example : visitingDogFine true false true true true = 1000 := by decide
example : visitingDogFine true true true true true = 0 := by decide
```

</details>

> 第四十八条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收犬只，吊销养犬许可，五年内不予许可养犬。

[第 48 条 · 五年内不予许可 · 查看 Lean 形式化](长沙市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内不予许可。违法养犬两年内累计受行政处罚三次以上的，五年内不予许可养犬 -/
def permitDenialYears (penaltiesInTwoYears : Nat) : Nat :=
  if 3 ≤ penaltiesInTwoYears then 5 else 0

theorem thirdPenaltyTriggersDenial : permitDenialYears 3 = 5 := by decide

example : permitDenialYears 4 = 5 := by decide
example : permitDenialYears 2 = 0 := by decide
```

</details>

### [长沙市城乡建设档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051)

索引公布日 2010-08-10。

> 第二十五条　向城市建设档案馆移交、捐赠、寄存城乡建设档案的单位和个人,对其档案享有优先利用权,并可以对档案中不宜向社会开放的部分提出限制利用的意见,城市建设档案馆应当维护其合法利益。

[第 25 条 · 档案提供者的优先利用权 · 查看 Lean 形式化](长沙市城乡建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案提供者的优先利用权。移交、捐赠、寄存城建档案的单位个人对相应档案享有优先利用权 -/
def archivalContributorPriority (transfer donation deposit sentToUrbanConstructionArchive accessOwnContributedArchive : Bool) : Bool :=
  (transfer || donation || deposit) && sentToUrbanConstructionArchive && accessOwnContributedArchive

theorem archivalContributorPriorityBoundary :
    archivalContributorPriority true true true true true = true ∧ archivalContributorPriority true true true true false = false := by decide

example : archivalContributorPriority true true true true true = true := by decide
example : archivalContributorPriority true true true true false = false := by decide
```

</details>

### [长沙市城市中小学校幼儿园规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02)

索引公布日 2022-12-02，施行日 2022-12-02。

> 第二条　本市市区和县（市）人民政府所在地的城镇中小学校、幼儿园的规划和建设均应遵守本条例。

[第 2 条 · 学校和幼儿园规划建设 · 查看 Lean 形式化](长沙市城市中小学校幼儿园规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和幼儿园规划建设。按地域、机构类别及事项判断是否纳入。 -/
def covered (urban countySeat school kindergarten planning construction : Bool) : Bool :=
  (urban || countySeat) && (school || kindergarten) && (planning || construction)
theorem countySeatKindergartenConstructionCovered : covered false true false true false true = true := rfl
example : covered true false true false true false = true := rfl
example : covered false false false true false true = false := rfl
```

</details>

### [长沙市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十五条　用于城市供水的新设备、新管网投产前或者旧设备、旧管网改造后，城市供水企业必须严格进行清洗消毒，按国家规定检测合格后方可投入使用。

[第 15 条 · 新投产或改造供水设施的投入使用条件 · 查看 Lean 形式化](长沙市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新投产或改造供水设施的投入使用条件。新设备、新管网投产前和旧设备、旧管网改造后，供水企业须完成清洗消毒且按国家规定检测合格。 -/
inductive SupplyFacilityChange where
  | newEquipment | newNetwork | renovatedEquipment | renovatedNetwork

def passesCommissioningRequirements
    (change : SupplyFacilityChange) (cleanedAndDisinfected nationalTestPassed : Bool) : Bool :=
  match change with
  | .newEquipment | .newNetwork | .renovatedEquipment | .renovatedNetwork =>
    cleanedAndDisinfected && nationalTestPassed

theorem listedFacilitiesRequireBothChecks (change : SupplyFacilityChange)
    (cleanedAndDisinfected nationalTestPassed : Bool) :
    passesCommissioningRequirements change cleanedAndDisinfected nationalTestPassed = true ↔
      cleanedAndDisinfected = true ∧ nationalTestPassed = true := by
  cases change <;> cases cleanedAndDisinfected <;> cases nationalTestPassed <;> decide

example : passesCommissioningRequirements .renovatedNetwork true true = true := by decide
example : passesCommissioningRequirements .newEquipment true false = false := by decide
```

</details>

### [长沙市城市公共客运条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6)

索引公布日 2005-10-24。

> 第十九条　利用城市公共客运设施和运营车辆设置广告的，除应当符合广告、市容、车辆管理的法律法规外，还应当符合城市公共客运设施管理规范，不得影响车辆安全运营和服务标识、车辆号牌的识别。

[第 19 条 · 广告设置条件 · 查看 Lean 形式化](长沙市城市公共客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广告设置条件。设置广告应符合法律法规和设施管理规范，且不得影响安全运营或服务标识、号牌识别 -/
def adMeetsArticle (followsLaws followsFacilityRules safeOperation
    serviceSignsReadable platesReadable : Bool) : Bool :=
  followsLaws && followsFacilityRules && safeOperation && serviceSignsReadable && platesReadable

theorem obscuredPlateFailsAdRequirements (laws rules safe signs : Bool) :
    adMeetsArticle laws rules safe signs false = false := by
  simp [adMeetsArticle]

example : adMeetsArticle true true true true true = true := by decide
example : adMeetsArticle true false true true true = false := by decide
```

</details>

> 第二十九条　出租汽车驾驶人具备下列基本条件的，由公共客运主管部门核发客运服务资格证：
> （一）符合岗位需要的身体条件和年龄要求，无传染性疾病；
> （二）持有与准驾车型一致的驾驶证并经从业资格培训合格；
> 被吊销客运服务资格证的驾驶人，从吊销之日起满5年方可申领客运服务资格证。

[第 29 条 · 全文 · 查看 Lean 形式化](长沙市城市公共客运条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。符合身体年龄及无传染性疾病条件，持匹配驾照并培训合格，可由主管部门发证；被吊销满五年才可申领。 -/
def taxiCredentialEligible29 (physicalAgeCompatible noInfectiousDisease matchingLicense trained revoked : Bool)
    (elapsedYears : Nat) : Bool :=
  physicalAgeCompatible && noInfectiousDisease && matchingLicense && trained &&
    (!revoked || decide (5 ≤ elapsedYears))
theorem taxiCredentialAfterFive29 : taxiCredentialEligible29 true true true true true 5 = true := by decide
example : taxiCredentialEligible29 true true true true false 0 = true := by decide
example : taxiCredentialEligible29 true true true true true 4 = false := by decide
```

</details>

> 第四十三条　未取得线路经营许可证、出租汽车车辆运营证的车辆，不得用于城市公共客运运营，不得擅自安装顶灯、计价器等与城市公共客运有关的配套设备，不得伪造、套用公共客运车辆专用号牌和服务标识标志。
> 禁止利用摩托车、客货两用车、残疾人专用车等非法从事城市公共客运活动，禁止异地出租汽车从事起点和终点都在本市市区的运营活动。

[第 43 条 · 异地出租汽车运营限制 · 查看 Lean 形式化](长沙市城市公共客运条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异地出租汽车运营限制。禁止异地出租汽车从事起点和终点均在本市市区的运营活动 -/
def outsideTaxiTripProhibited (outsideTaxi cityOrigin cityDestination : Bool) : Bool :=
  outsideTaxi && cityOrigin && cityDestination

theorem outsideTaxiCityOriginOnly :
    outsideTaxiTripProhibited true true false = false := by decide

example : outsideTaxiTripProhibited true true true = true := by decide
example : outsideTaxiTripProhibited false true true = false := by decide
```

</details>

### [长沙市城市地下管线工程档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380)

国家库快照版本 4028abcc6127779301612821b28b6380。

> 第二十七条　军事、人防地下管线工程档案按照国家有关法律法规管理。

[第 27 条 · 军事人防档案的规范适用 · 查看 Lean 形式化](长沙市城市地下管线工程档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军事人防档案的规范适用。军事或人防地下管线工程档案依国家有关法律法规管理 -/
def nationalUndergroundArchiveRules (undergroundPipelineProjectArchive militaryProject civilDefenseProject : Bool) : Bool :=
  undergroundPipelineProjectArchive && (militaryProject || civilDefenseProject)

theorem nationalUndergroundArchiveRulesBoundary :
    nationalUndergroundArchiveRules true true true = true ∧ nationalUndergroundArchiveRules false true true = false := by decide

example : nationalUndergroundArchiveRules true true true = true := by decide
example : nationalUndergroundArchiveRules false true true = false := by decide
```

</details>

### [长沙市城市桥梁隧道安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe)

索引公布日 2014-04-15。

> 第十二条　禁止在城市桥梁下的陆域空间从事妨碍桥梁检测与维护的活动。
> 城市桥梁下的陆域空间除作为临时公共停车场使用外，不得用于其他经营活动；作为临时公共停车场使用的，该公共停车场建设单位或者经营管理者应当按照规定向公安机关交通管理部门报送相关信息，并对桥体及其附属设施采取安全防护措施。

[第 12 条 · 桥下陆域空间经营限制 · 查看 Lean 形式化](长沙市城市桥梁隧道安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 桥下陆域空间经营限制。除用作临时公共停车场外，桥下陆域空间不得用于其他经营活动 -/
def underBridgeBusinessProhibited (underBridgeLand commercial temporaryPublicParking : Bool) :
    Bool :=
  underBridgeLand && commercial && !temporaryPublicParking

theorem nonParkingBusinessUnderBridgeProhibited :
    underBridgeBusinessProhibited true true false = true := by decide

example : underBridgeBusinessProhibited true true true = false := by decide
example : underBridgeBusinessProhibited false true false = false := by decide
```

</details>

> 第二十三条　城市桥梁、隧道遭遇自然灾害或者人为事故造成损坏时，城市桥梁隧道管理机构和城市桥梁、隧道养护人等应当采取措施，迅速组织抢修，防止损失扩大。
> 4.  法律责任

[第 23 条 · 损坏后的抢修义务 · 查看 Lean 形式化](长沙市城市桥梁隧道安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏后的抢修义务。自然灾害或者人为事故造成损坏时，有关管理和养护主体应当迅速组织抢修 -/
def urgentRepairRequired (responsible damage naturalDisaster humanAccident : Bool) : Bool :=
  responsible && damage && (naturalDisaster || humanAccident)

theorem disasterWithoutDamageDoesNotTriggerRepair (responsible humanAccident : Bool) :
    urgentRepairRequired responsible false true humanAccident = false := by
  simp [urgentRepairRequired]

example : urgentRepairRequired true true false true = true := by decide
example : urgentRepairRequired true true false false = false := by decide
```

</details>

### [长沙市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da)

索引公布日 2026-06-11，施行日 2026-06-11。

> 第二十六条　本市城市管理行政执法工作依据《中华人民共和国行政处罚法》、《湖南省城市综合管理条例》的规定和国务院、省人民政府有关决定，实行相对集中行政处罚权制度，相对集中行使规定的行政处罚权。

[第 26 条 · 城管行政处罚权的集中行使范围 · 查看 Lean 形式化](长沙市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城管行政处罚权的集中行使范围。依法和依照国务院、省政府决定，相对集中行使规定的城管处罚权 -/
def centralizedUrbanPenaltyPower (municipalUrbanManagement administrativePenalty includedInAuthorizedConcentration : Bool) : Bool :=
  municipalUrbanManagement && administrativePenalty && includedInAuthorizedConcentration

theorem centralizedUrbanPenaltyPowerBoundary :
    centralizedUrbanPenaltyPower true true true = true ∧ centralizedUrbanPenaltyPower true true false = false := by decide

example : centralizedUrbanPenaltyPower true true true = true := by decide
example : centralizedUrbanPenaltyPower true true false = false := by decide
```

</details>

### [长沙市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85)

索引公布日 2019-08-09，施行日 2019-08-09。

> 第一条　为了促进城市绿化事业的发展，改善生态环境，建设宜居城市，根据国务院《城市绿化条例》和有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长沙市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。取发展城市绿化事业与改善生态环境两个目的。 -/
def greeningPurposes (promoteGreening improveEcology : Bool) : Bool :=
  promoteGreening && improveEcology

theorem greeningPurposes_rule (promoteGreening improveEcology : Bool) (ha : promoteGreening = true) (hb : improveEcology = true) : greeningPurposes promoteGreening improveEcology = true := by
  simp [greeningPurposes, *]

example : greeningPurposes true true = true := by decide
example : greeningPurposes true false = false := by decide
```

</details>

> 第二条　长沙市城市规划区内的城市绿化适用本条例。
> 本条例所称城市绿化，是指植树、种草、栽花、育苗以及园林绿地的规划、建设、保护和管理。

[第 2 条 · 地域与事项 · 查看 Lean 形式化](长沙市城市绿化条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项。适用于长沙城市规划区内的城市绿化。 -/
def coveredUrbanGreening (inChangshaPlanningArea isUrbanGreening : Bool) : Bool :=
  inChangshaPlanningArea && isUrbanGreening

theorem coveredUrbanGreening_rule (inChangshaPlanningArea isUrbanGreening : Bool) (ha : inChangshaPlanningArea = true) (hb : isUrbanGreening = true) : coveredUrbanGreening inChangshaPlanningArea isUrbanGreening = true := by
  simp [coveredUrbanGreening, *]

example : coveredUrbanGreening true true = true := by decide
example : coveredUrbanGreening true false = false := by decide
```

</details>

> 第十六条　城市绿地建设资金，按照下列渠道筹措：
> （一）市、区县（市）人民政府的财政性资金；
> （二）社会组织和个人的投资；
> （三）开发建设单位纳入综合开发计划的建设资金；
> （四）其他渠道。

[第 16 条 · 资金渠道 · 查看 Lean 形式化](长沙市城市绿化条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资金渠道。财政性资金或社会组织和个人的投资属于规定渠道。 -/
def listedGreeningFunding (publicFiscalFunding socialInvestment : Bool) : Bool :=
  publicFiscalFunding || socialInvestment

theorem listedGreeningFunding_rule (socialInvestment : Bool) : listedGreeningFunding true socialInvestment = true := by
  simp [listedGreeningFunding, *]

example : listedGreeningFunding true false = true := by decide
example : listedGreeningFunding false false = false := by decide
```

</details>

> 第三十九条　无移栽价值的树木，可以向城市绿化行政主管部门申请砍伐。但是，城市规划区内依法由林业、铁路、公路等主管部门管理的林木需要采伐的，应当向相应主管部门申请采伐。

[第 39 条 · 采伐申请 · 查看 Lean 形式化](长沙市城市绿化条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采伐申请。规划区内依法由其他主管部门管理的林木需要采伐时，向对应部门申请。 -/
def applyToSectorAgency (regulatedBySectorAgency fellingNeeded : Bool) : Bool :=
  regulatedBySectorAgency && fellingNeeded

theorem applyToSectorAgency_rule (regulatedBySectorAgency fellingNeeded : Bool) (ha : regulatedBySectorAgency = true) (hb : fellingNeeded = true) : applyToSectorAgency regulatedBySectorAgency fellingNeeded = true := by
  simp [applyToSectorAgency, *]

example : applyToSectorAgency true true = true := by decide
example : applyToSectorAgency true false = false := by decide
```

</details>

> 第四十九条　本条例规定的行政处罚，按照城市管理相对集中行政处罚权规定，由相关综合执法部门行使的，从其规定。

[第 49 条 · 执法主体 · 查看 Lean 形式化](长沙市城市绿化条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法主体。相对集中行政处罚权的规定将处罚权交相关综合执法部门时，从其规定。 -/
def comprehensiveEnforcement (ordinancePenalty assignedByConcentrationRules : Bool) : Bool :=
  ordinancePenalty && assignedByConcentrationRules

theorem comprehensiveEnforcement_rule (ordinancePenalty assignedByConcentrationRules : Bool) (ha : ordinancePenalty = true) (hb : assignedByConcentrationRules = true) : comprehensiveEnforcement ordinancePenalty assignedByConcentrationRules = true := by
  simp [comprehensiveEnforcement, *]

example : comprehensiveEnforcement true true = true := by decide
example : comprehensiveEnforcement true false = false := by decide
```

</details>

### [长沙市城市道路车辆通行若干规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939)

索引公布日 2019-08-09，施行日 2019-08-09。

> 第八条　 符合国家安全技术标准的电动自行车，应当按照《湖南省实施\<中华人民共和国道路交通安全法\>办法》的规定，登记上牌后，由公安机关交通管理部门发放行驶证方能上道路行驶，最高时速不得超过十五公里。

[第 8 条 · 符合国家安全技术标准的电动自行车上道路行驶 · 查看 Lean 形式化](长沙市城市道路车辆通行若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合国家安全技术标准的电动自行车上道路行驶。按本条检查依法登记上牌、公安机关交通管理部门登记上牌后发放行驶证以及十五公里每小时上限。 -/
def compliantBikeRoadConditions (registeredAndPlatedUnderProvincialRules certificateIssuedAfterRegistration : Bool)
    (speedKmh : Nat) : Bool :=
  registeredAndPlatedUnderProvincialRules && certificateIssuedAfterRegistration && decide (speedKmh ≤ 15)

theorem speedLimitBoundary :
    compliantBikeRoadConditions true true 15 = true ∧
    compliantBikeRoadConditions true true 16 = false := by decide

example : compliantBikeRoadConditions true true 10 = true := by decide
example : compliantBikeRoadConditions false true 15 = false := by decide
example : compliantBikeRoadConditions true false 15 = false := by decide
```

</details>

### [长沙市平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644)

索引公布日 2022-08-09，施行日 2022-10-01。

> 第三条　平安建设遵循总体国家安全观，坚持以人民为中心，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则，坚持系统治理、依法治理、综合治理、源头治理。

[第 3 条 · 平安建设治理原则 · 查看 Lean 形式化](长沙市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平安建设治理原则。检查系统、依法、综合及源头治理。 -/
def meetsGovernancePrinciples (systematic lawful comprehensive source : Bool) : Bool :=
  systematic && lawful && comprehensive && source
theorem sourceGovernanceRequired : meetsGovernancePrinciples true true true false = false := rfl
example : meetsGovernancePrinciples true true true true = true := rfl
example : meetsGovernancePrinciples true false true true = false := rfl
```

</details>

> 第三十一条　公安、网信、文旅广电、金融监管、工业和信息化等部门应当按照各自职责加强网络监管和治理，建立健全网络综合防控体系，开展网络安全宣传教育，加强公民个人信息保护，预防和惩治网络违法犯罪行为。
> 网络运营者应当履行网络安全主体责任，制定网络安全应急预案，保障网络数据安全和用户信息安全，防范网络安全风险。

[第 31 条 · 部门个人信息保护职责 · 查看 Lean 形式化](长沙市平安建设条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门个人信息保护职责。主管部门应在职责范围内落实个人信息保护及网络安全宣传教育。 -/
def meetsPublicDuties (responsible education privacy : Bool) : Bool :=
  !responsible || (education && privacy)
theorem personalInformationProtectionRequired : meetsPublicDuties true true false = false := rfl
example : meetsPublicDuties true true true = true := rfl
example : meetsPublicDuties true false true = false := rfl
```

</details>

> 第四十六条　推动与株洲市、湘潭市等共同建立平安建设区域协作机制，加强长株潭公共安全、重大突发事件联防联控、重大安保维稳、特殊人群管理服务、社会心理服务等方面的合作，采取定期会商、即时互通、联治联创、联防联控、部门互动等方式，维护区域社会稳定，提高区域治理发展水平。

[第 46 条 · 区域协作方式 · 查看 Lean 形式化](长沙市平安建设条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作方式。识别定期会商、即时互通、联治联创和部门互动等明列方式。 -/
def listedMethod (consultation communication jointGovernance interdepartmental : Bool) : Bool :=
  consultation || communication || jointGovernance || interdepartmental
theorem regularConsultationRecognized : listedMethod true false false false = true := rfl
example : listedMethod false false false true = true := rfl
example : listedMethod false false false false = false := rfl
```

</details>

> 第四十七条　推动与株洲市、湘潭市等共同建立数据资源共享交换机制，协同开展平安建设工作。

[第 47 条 · 区域数据资源共享交换 · 查看 Lean 形式化](长沙市平安建设条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域数据资源共享交换。以与周边城市共同建设、支持共享与交换为条文所列的机制条件。 -/
def meetsMechanismCriteria (joint sharing exchange : Bool) : Bool :=
  joint && sharing && exchange
theorem jointEstablishmentRequired : meetsMechanismCriteria false true true = false := rfl
example : meetsMechanismCriteria true true true = true := rfl
example : meetsMechanismCriteria true true false = false := rfl
```

</details>

> 第四十八条　与株洲市、湘潭市等共同加强边界区域内矛盾纠纷联调、社会治安联防、边界警务联动，建立边界综合防控体系，打造环长株潭治安防控圈，提升维护边界稳定能力。

[第 48 条 · 边界区域矛盾纠纷联调 · 查看 Lean 形式化](长沙市平安建设条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 边界区域矛盾纠纷联调。以边界区域和共同调解识别条文中的矛盾纠纷联调。 -/
def isBoundaryJointMediation (boundary dispute jointMediation : Bool) : Bool :=
  boundary && dispute && jointMediation
theorem boundaryDisputeMediationRequiresBoundary : isBoundaryJointMediation false true true = false := rfl
example : isBoundaryJointMediation true true true = true := rfl
example : isBoundaryJointMediation true true false = false := rfl
```

</details>

### [长沙市机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　机动车和非道路移动机械排放污染防治坚持源头防范、标本兼治、公众参与、区域协同、综合治理的原则。

[第 3 条 · 移动源排放污染防治原则 · 查看 Lean 形式化](长沙市机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移动源排放污染防治原则。检查源头防范、标本兼治、公众参与、区域协同及综合治理。 -/
def meetsPrinciples (prevention symptomsAndCauses participation regional comprehensive : Bool) : Bool :=
  prevention && symptomsAndCauses && participation && regional && comprehensive
theorem publicParticipationRequired : meetsPrinciples true true false true true = false := rfl
example : meetsPrinciples true true true true true = true := rfl
example : meetsPrinciples true true true false true = false := rfl
```

</details>

> 第十一条　市、区县（市）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以依法采取限制部分机动车通行道路、通行时段等措施，并向社会公布。
> 市、区县（市）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。

[第 11 条 · 重污染天气机动车限行程序 · 查看 Lean 形式化](长沙市机动车和非道路移动机械排放污染防治条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气机动车限行程序。检查有权政府采取限行措施时的应急需要、依法采取及公布条件。 -/
def meetsRestrictionConditions (competentGovernment emergencyNeed lawful published : Bool) : Bool :=
  competentGovernment && emergencyNeed && lawful && published
theorem trafficRestrictionRequiresPublication : meetsRestrictionConditions true true true false = false := rfl
example : meetsRestrictionConditions true true true true = true := rfl
example : meetsRestrictionConditions true false true true = false := rfl
```

</details>

> 第三十四条　依法实行综合行政执法的行政区域，由相应机关行使行政处罚权。

[第 34 条 · 综合行政执法区域的处罚权 · 查看 Lean 形式化](长沙市机动车和非道路移动机械排放污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合行政执法区域的处罚权。在依法实行综合行政执法的区域，由相应机关行使处罚权。 -/
def exercisesPowerUnderArticle (lawfulIntegratedEnforcement correspondingAuthority : Bool) : Bool :=
  lawfulIntegratedEnforcement && correspondingAuthority
theorem correspondingAuthorityRequired : exercisesPowerUnderArticle true false = false := rfl
example : exercisesPowerUnderArticle true true = true := rfl
example : exercisesPowerUnderArticle false true = false := rfl
```

</details>

### [长沙市株树桥水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe)

国家库快照版本 4028abcc612777930161282673c368fe。

> 第七条　本行政区域内株树桥水库集水区域为饮用水水源保护范围，其中包括自然保护区和一级保护区；在一级保护区内划定核心保护区。

[第 7 条 · 株树桥水库饮用水水源保护范围 · 查看 Lean 形式化](长沙市株树桥水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 株树桥水库饮用水水源保护范围。以行政区域内的水库集水区域确定保护范围，并检查自然保护区和一级保护区对该范围的归属以及核心保护区的嵌套。 -/
def protectedCatchment (inAdministrativeArea inReservoirCatchment : Bool) : Bool :=
  inAdministrativeArea && inReservoirCatchment

def zoningConsistent (inArea inCatchment naturalReserve primaryZone coreZone : Bool) : Bool :=
  (!(naturalReserve || primaryZone) || protectedCatchment inArea inCatchment) &&
  (!coreZone || primaryZone)

theorem coreWithinProtectedCatchment (inArea inCatchment naturalReserve primaryZone : Bool)
    (valid : zoningConsistent inArea inCatchment naturalReserve primaryZone true = true) :
    protectedCatchment inArea inCatchment = true := by
  cases inArea <;> cases inCatchment <;> cases naturalReserve <;> cases primaryZone <;>
    simp_all [zoningConsistent, protectedCatchment]

example : zoningConsistent true true false true true = true := by decide
example : zoningConsistent true true true false true = false := by decide
example : zoningConsistent false true false true false = false := by decide
```

</details>

### [长沙市沩山风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十四条　沩山风景名胜区内的禁火区户外严禁燃放烟花爆竹。在其他区域，宁乡市人民政府可以根据沩山风景名胜区的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类，并向社会公布。

[第 24 条 · 禁火区户外燃放禁令 · 查看 Lean 形式化](长沙市沩山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁火区户外燃放禁令。沩山风景名胜区禁火区内严禁在户外燃放烟花爆竹 -/
def outdoorFireworksBanned (weishanScenicArea fireProhibitionZone outdoors fireworksDischarge : Bool) : Bool :=
  weishanScenicArea && fireProhibitionZone && outdoors && fireworksDischarge

theorem outdoorFireworksBannedBoundary :
    outdoorFireworksBanned true true true true = true ∧ outdoorFireworksBanned true true true false = false := by decide

example : outdoorFireworksBanned true true true true = true := by decide
example : outdoorFireworksBanned true true true false = false := by decide
```

</details>

### [长沙市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad)

索引公布日 2019-12-12，施行日 2020-05-01。

> 第一条　为了加强湿地保护，改善湿地生态环境，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，推进生态文明建设，根据有关法律、法规的规定，结合本市实际情况，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长沙市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。取加强湿地保护以及改善湿地生态环境两个目的。 -/
def wetlandPurposes (strengthenProtection improveEcology : Bool) : Bool :=
  strengthenProtection && improveEcology

theorem wetlandPurposes_rule (strengthenProtection improveEcology : Bool) (ha : strengthenProtection = true) (hb : improveEcology = true) : wetlandPurposes strengthenProtection improveEcology = true := by
  simp [wetlandPurposes, *]

example : wetlandPurposes true true = true := by decide
example : wetlandPurposes true false = false := by decide
```

</details>

> 第二十条　除法律法规有特别规定的以外，在目录范围内的湿地禁止从事下列活动：
> （一）开（围）垦、占用、填埋或者排干湿地；
> （二）挖沙、采矿；
> （三）倾倒有毒有害物质、废弃物、垃圾；
> （四）引进外来物种；
> （五）擅自放牧、捕捞、取土、取水、排污、放生；
> （六）损毁、涂改、移动湿地保护标志，涂改、移动、掩埋、损毁、破坏湿地保护相关设施及监测设施设备；
> （七）其他破坏湿地及其生态功能的活动。

[第 20 条 · 目录内湿地挖沙 · 查看 Lean 形式化](长沙市湿地保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录内湿地挖沙。在目录范围内湿地，无法律法规特别规定时禁止挖沙。 -/
def sandMiningProhibited (listed specialRule : Bool) : Bool :=
  listed && !specialRule

theorem sandMiningProhibited_rule (listed : Bool) (h : listed = true) : sandMiningProhibited listed false = true := by
  simp [sandMiningProhibited, *]

example : sandMiningProhibited true false = true := by decide
example : sandMiningProhibited true true = false := by decide
```

</details>

### [长沙市炭河里遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b)

索引公布日 2019-08-09，施行日 2019-08-09。

> 第十九条　炭河里遗址保护范围内，不得进行与炭河里遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须依法履行报批手续。

[第 19 条 · 遗址保护范围内无关建设工程的行政限制 · 查看 Lean 形式化](长沙市炭河里遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内无关建设工程的行政限制。炭河里遗址保护范围内原则上禁止与保护无关的建设工程。因特殊情况需要进行该类工程的，必须依法履行报批手续。模型检验本条所列建设工程限制。 -/
def satisfiesConstructionRestriction
    (insideProtectedArea unrelatedToProtection specialNeed approvalProcedureCompleted : Bool) : Bool :=
  !(insideProtectedArea && unrelatedToProtection) || (specialNeed && approvalProcedureCompleted)

theorem specialNeedDoesNotReplaceApproval :
    satisfiesConstructionRestriction true true true false = false := by decide

example : satisfiesConstructionRestriction true true true true = true := by decide
example : satisfiesConstructionRestriction true true false true = false := by decide
example : satisfiesConstructionRestriction true false false false = true := by decide
```

</details>

### [长沙市烟花爆竹安全生产与产业引导条例](https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db)

索引公布日 2021-08-18，施行日 2021-11-01。

> 第一条　为了加强烟花爆竹安全生产工作，预防和减少生产安全事故，引导烟花爆竹产业健康发展，根据《中华人民共和国安全生产法》《烟花爆竹安全管理条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。取预防减少生产安全事故与引导产业健康发展两个目的。 -/
def industryPurposes (preventAccidents guideIndustry : Bool) : Bool :=
  preventAccidents && guideIndustry

theorem industryPurposes_rule (preventAccidents guideIndustry : Bool) (ha : preventAccidents = true) (hb : guideIndustry = true) : industryPurposes preventAccidents guideIndustry = true := by
  simp [industryPurposes, *]

example : industryPurposes true true = true := by decide
example : industryPurposes true false = false := by decide
```

</details>

> 第二条　本市烟花爆竹生产企业（以下简称生产企业）的安全生产、监督管理及产业引导工作，适用本条例。

[第 2 条 · 生产企业地域范围 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产企业地域范围。适用于本市生产企业的相关事项。 -/
def coveredProducer (withinChangsha isProducer : Bool) : Bool :=
  withinChangsha && isProducer

theorem coveredProducer_rule (withinChangsha isProducer : Bool) (ha : withinChangsha = true) (hb : isProducer = true) : coveredProducer withinChangsha isProducer = true := by
  simp [coveredProducer, *]

example : coveredProducer true true = true := by decide
example : coveredProducer true false = false := by decide
```

</details>

> 第五条　烟花爆竹行业协会根据章程建立行业自律机制，参与本行业发展规划和相关标准的研究与制定，总结推广新技术和先进管理经验，组织开展经贸交易活动，促进企业安全生产和产业提质发展。

[第 5 条 · 协会职责 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协会职责。取按章程建立自律机制及参与行业发展规划研究制定。 -/
def listedAssociationRole (establishesSelfDiscipline participatesInPlanning : Bool) : Bool :=
  establishesSelfDiscipline || participatesInPlanning

theorem listedAssociationRole_rule (participatesInPlanning : Bool) : listedAssociationRole true participatesInPlanning = true := by
  simp [listedAssociationRole, *]

example : listedAssociationRole true false = true := by decide
example : listedAssociationRole false false = false := by decide
```

</details>

> 第十七条　生产企业应当建立安全风险分级管控和事故隐患排查治理双重预防机制，定期重点排查下列隐患，并建立台账：
> （一）工房建设是否符合烟花爆竹工程设计安全规范；
> （二）工（库）房使用是否符合设计用途要求;
> （三）生产产品是否超药量、超范围、超级别；
> （四）安全通道是否畅通；
> （五）原材料是否属于违禁药种；
> （六）待修机械设备内是否残存药物；
> （七）余废药物是否及时、安全处置；
> （八）试验性燃放是否安全；
> （九）机械设备是否符合相关安全要求；
> （十）防雷、防火、防爆、防静电等安全设施、器材、生产设备、电气设备是否符合国家标准和规范；
> （十一）其它重大隐患。
> 生产企业应当建立隐患报告和举报奖励制度，鼓励从业人员及时发现、报告和消除隐患。

[第 17 条 · 报告和奖励制度 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告和奖励制度。生产企业应建立隐患报告和举报奖励制度。 -/
def hazardReportingSystem (reportsEstablished rewardsEstablished : Bool) : Bool :=
  reportsEstablished && rewardsEstablished

theorem hazardReportingSystem_rule (reportsEstablished rewardsEstablished : Bool) (ha : reportsEstablished = true) (hb : rewardsEstablished = true) : hazardReportingSystem reportsEstablished rewardsEstablished = true := by
  simp [hazardReportingSystem, *]

example : hazardReportingSystem true true = true := by decide
example : hazardReportingSystem true false = false := by decide
```

</details>

> 第十九条　生产企业应当建立烟花爆竹流向管理制度和应用烟花爆竹流向管理信息系统，如实记录其生产、储存的烟花爆竹、黑火药、引火线及易制爆原材料的数量、流向，并将烟花爆竹、黑火药、引火线的流向信息及时录入应急管理部门烟花爆竹流向管理信息系统，将易制爆原材料流向的信息及时录入公安部门易制爆危险化学品流向信息管理系统。
> 生产企业应当采取必要的安全防范措施，防止黑火药、引火线及易制爆原材料丢失或者被盗；发现丢失或者被盗的，应当立即向当地应急管理部门和公安部门报告。

[第 19 条 · 遗失或被盗的报告对象 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗失或被盗的报告对象。发生遗失或被盗时立即向本地应急管理部门和公安部门报告。 -/
def reportedToBothDepartments (emergencyDepartmentNotified publicSecurityDepartmentNotified : Bool) : Bool :=
  emergencyDepartmentNotified && publicSecurityDepartmentNotified

theorem reportedToBothDepartments_rule (emergencyDepartmentNotified publicSecurityDepartmentNotified : Bool) (ha : emergencyDepartmentNotified = true) (hb : publicSecurityDepartmentNotified = true) : reportedToBothDepartments emergencyDepartmentNotified publicSecurityDepartmentNotified = true := by
  simp [reportedToBothDepartments, *]

example : reportedToBothDepartments true true = true := by decide
example : reportedToBothDepartments true false = false := by decide
```

</details>

> 第二十条　生产企业转产、停产或者解散的，应当采取科学有效的措施及时、安全处置库存的烟花爆竹、黑火药、烟火药、引火线及易制爆原材料，清理生产场所和机械设备。
> 生产企业恢复生产前，应当制定复产方案，全面组织员工教育培训，完成工（库）房清理和危险性废物的处理，做好机械设备调试及防静电、防雷、防爆、防火等安全设施性能检测查验等准备工作。

[第 20 条 · 复产准备的管理事项 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复产准备的管理事项。复产前制定复产方案并全面组织员工教育培训。 -/
def restartAdministrativePreparation (restartPlanPrepared employeeEducationOrganized : Bool) : Bool :=
  restartPlanPrepared && employeeEducationOrganized

theorem restartAdministrativePreparation_rule (restartPlanPrepared employeeEducationOrganized : Bool) (ha : restartPlanPrepared = true) (hb : employeeEducationOrganized = true) : restartAdministrativePreparation restartPlanPrepared employeeEducationOrganized = true := by
  simp [restartAdministrativePreparation, *]

example : restartAdministrativePreparation true true = true := by decide
example : restartAdministrativePreparation true false = false := by decide
```

</details>

> 第二十一条　长沙市及浏阳市、宁乡市人民政府应当遵循分级负责、属地监管的原则，建立政府统一领导、部门依法监管、行业自律、生产企业承担主体责任、职工参与、社会监督的烟花爆竹安全生产监督管理工作机制。

[第 21 条 · 监管原则 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管原则。应遵循分级负责和属地监管原则。 -/
def regulatoryPrinciples (tieredResponsibility territorialOversight : Bool) : Bool :=
  tieredResponsibility && territorialOversight

theorem regulatoryPrinciples_rule (tieredResponsibility territorialOversight : Bool) (ha : tieredResponsibility = true) (hb : territorialOversight = true) : regulatoryPrinciples tieredResponsibility territorialOversight = true := by
  simp [regulatoryPrinciples, *]

example : regulatoryPrinciples true true = true := by decide
example : regulatoryPrinciples true false = false := by decide
```

</details>

> 第二十二条　长沙市及浏阳市、宁乡市人民政府应当加强烟花爆竹安全监管队伍建设，烟花爆竹产区所在的乡镇人民政府、街道办事处要明确管理人员；加强安全监管人员业务知识和相关法律法规培训，不断提高安全监管能力和执法水平。

[第 22 条 · 基层管理人员 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层管理人员。产区所在的乡镇政府和街道办事处应明确管理人员。 -/
def localStaffAssignment (locatedInProductionArea isTownshipOrSubdistrict : Bool) : Bool :=
  locatedInProductionArea && isTownshipOrSubdistrict

theorem localStaffAssignment_rule (locatedInProductionArea isTownshipOrSubdistrict : Bool) (ha : locatedInProductionArea = true) (hb : isTownshipOrSubdistrict = true) : localStaffAssignment locatedInProductionArea isTownshipOrSubdistrict = true := by
  simp [localStaffAssignment, *]

example : localStaffAssignment true true = true := by decide
example : localStaffAssignment true false = false := by decide
```

</details>

> 第二十四条　长沙市及浏阳市、宁乡市人民政府及其有关部门应当充分运用互联网、大数据等技术手段，加强监管信息归集共享和关联整合，推行信息化监管、移动监管、预警防控，推广应用全面覆盖烟花爆竹安全生产监控指标，出现隐患时能及时、自动报警的监管系统，提升监管的精准化、智能化水平。
> 生产企业不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息。

[第 24 条 · 监管信息管理 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管信息管理。取监管信息归集共享与关联整合。 -/
def regulatoryInformationWork (collectAndShare integrateRelatedInformation : Bool) : Bool :=
  collectAndShare && integrateRelatedInformation

theorem regulatoryInformationWork_rule (collectAndShare integrateRelatedInformation : Bool) (ha : collectAndShare = true) (hb : integrateRelatedInformation = true) : regulatoryInformationWork collectAndShare integrateRelatedInformation = true := by
  simp [regulatoryInformationWork, *]

example : regulatoryInformationWork true true = true := by decide
example : regulatoryInformationWork true false = false := by decide
```

</details>

> 第二十八条　浏阳市、宁乡市人民政府应当建立生产企业分类管理制度，对烟花爆竹、引火线、黑火药生产企业进行分类管理。

[第 28 条 · 分类管理主体 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类管理主体。浏阳和宁乡两市人民政府均属条文规定的建立主体。 -/
def classificationAuthorities (liuyangIncluded ningxiangIncluded : Bool) : Bool :=
  liuyangIncluded && ningxiangIncluded

theorem classificationAuthorities_rule (liuyangIncluded ningxiangIncluded : Bool) (ha : liuyangIncluded = true) (hb : ningxiangIncluded = true) : classificationAuthorities liuyangIncluded ningxiangIncluded = true := by
  simp [classificationAuthorities, *]

example : classificationAuthorities true true = true := by decide
example : classificationAuthorities true false = false := by decide
```

</details>

> 第二十九条　浏阳市、宁乡市人民政府应当规划建设烟花爆竹处置场（燃放试验场）并制定管理办法，规范非法生产、废弃的烟花爆竹销毁等行为。

[第 29 条 · 规划及管理办法 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划及管理办法。取两市人民政府规划建设及制定管理办法的职责。 -/
def disposalSiteAdministration (plansConstruction adoptsManagementRules : Bool) : Bool :=
  plansConstruction && adoptsManagementRules

theorem disposalSiteAdministration_rule (plansConstruction adoptsManagementRules : Bool) (ha : plansConstruction = true) (hb : adoptsManagementRules = true) : disposalSiteAdministration plansConstruction adoptsManagementRules = true := by
  simp [disposalSiteAdministration, *]

example : disposalSiteAdministration true true = true := by decide
example : disposalSiteAdministration true false = false := by decide
```

</details>

> 第三十条　乡镇人民政府、街道办事处可以依法查处本行政区域内生产企业违反烟花爆竹安全生产法律法规的行为。

[第 30 条 · 属地查处 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地查处。取乡镇政府、街道办事处查处本区生产企业违法行为的适用条件。 -/
def localEnforcementAvailable (isTownshipOrSubdistrict coveredViolationInTerritory : Bool) : Bool :=
  isTownshipOrSubdistrict && coveredViolationInTerritory

theorem localEnforcementAvailable_rule (isTownshipOrSubdistrict coveredViolationInTerritory : Bool) (ha : isTownshipOrSubdistrict = true) (hb : coveredViolationInTerritory = true) : localEnforcementAvailable isTownshipOrSubdistrict coveredViolationInTerritory = true := by
  simp [localEnforcementAvailable, *]

example : localEnforcementAvailable true true = true := by decide
example : localEnforcementAvailable true false = false := by decide
```

</details>

> 第三十一条　长沙市及浏阳市、宁乡市人民政府应当按照烟花爆竹产业发展规划，推进产业结构调整，引导烟花爆竹产业实现安全环保、传承创新和文旅融合发展。

[第 31 条 · 产业结构调整 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业结构调整。应按产业发展规划推进产业结构调整。 -/
def industrialAdjustment (followsIndustryPlan advancesRestructuring : Bool) : Bool :=
  followsIndustryPlan && advancesRestructuring

theorem industrialAdjustment_rule (followsIndustryPlan advancesRestructuring : Bool) (ha : followsIndustryPlan = true) (hb : advancesRestructuring = true) : industrialAdjustment followsIndustryPlan advancesRestructuring = true := by
  simp [industrialAdjustment, *]

example : industrialAdjustment true true = true := by decide
example : industrialAdjustment true false = false := by decide
```

</details>

> 第三十八条　注重对烟花爆竹地理标志产品的创建、保护和宣传，建设"浏阳花炮"文化博物馆，举办中国（浏阳）国际花炮文化节和焰火燃放展示活动，提升地理标志产品在国内外市场的认知度和长沙市作为全球烟花爆竹主产区的知名度。

[第 38 条 · 文化推广 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化推广。取文化博物馆建设与文化节举办。 -/
def listedCulturalPromotion (museumConstruction festivalOrganization : Bool) : Bool :=
  museumConstruction || festivalOrganization

theorem listedCulturalPromotion_rule (festivalOrganization : Bool) : listedCulturalPromotion true festivalOrganization = true := by
  simp [listedCulturalPromotion, *]

example : listedCulturalPromotion true false = true := by decide
example : listedCulturalPromotion false false = false := by decide
```

</details>

> 第三十九条　支持大中专院校开设烟花爆竹相关课程，培养烟花爆竹科研和生产专业人才。
> 支持行业协会、生产企业与院校开展从业人员培训合作，提高产业人员技术水平。
> 加强工艺美术系列、注册安全工程师等烟花爆竹行业专业技术人才的培养、使用工作。
> 制定人才引进优惠政策，吸引优秀人才来本市烟花爆竹行业就业、创业。

[第 39 条 · 人才引进 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才引进。通过人才引进优惠政策吸引人才在长沙相关产业就业或创业。 -/
def localTalentRecruitment (preferentialPolicy localEmploymentOrEntrepreneurship : Bool) : Bool :=
  preferentialPolicy && localEmploymentOrEntrepreneurship

theorem localTalentRecruitment_rule (preferentialPolicy localEmploymentOrEntrepreneurship : Bool) (ha : preferentialPolicy = true) (hb : localEmploymentOrEntrepreneurship = true) : localTalentRecruitment preferentialPolicy localEmploymentOrEntrepreneurship = true := by
  simp [localTalentRecruitment, *]

example : localTalentRecruitment true true = true := by decide
example : localTalentRecruitment true false = false := by decide
```

</details>

> 第四十条　长沙市及浏阳市、宁乡市人民政府应当安排资金用于烟花爆竹产业的技术创新，改进产品生产工艺，研发新产品。
> 建立健全产学研融合机制，搭建烟花爆竹产业科研平台及项目孵化基地，制定成果推广应用工作指南。
> 鼓励烟花爆竹产业与文化、旅游、演艺等产业的融合，构建新型焰火文化旅游产业链。

[第 40 条 · 文旅融合 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L239)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文旅融合。取鼓励产业融合及构建文化旅游产业链。 -/
def culturalTourismIntegration (encouragesIntegration buildsCultureTourismChain : Bool) : Bool :=
  encouragesIntegration && buildsCultureTourismChain

theorem culturalTourismIntegration_rule (encouragesIntegration buildsCultureTourismChain : Bool) (ha : encouragesIntegration = true) (hb : buildsCultureTourismChain = true) : culturalTourismIntegration encouragesIntegration buildsCultureTourismChain = true := by
  simp [culturalTourismIntegration, *]

example : culturalTourismIntegration true true = true := by decide
example : culturalTourismIntegration true false = false := by decide
```

</details>

> 第四十二条　支持生产企业、行业协会、科研机构发挥烟花爆竹主产区优势，开展烟花爆竹安全、质量、生产、经营、运输相关标准研究，积极参与国际、国家标准的制定。
> 制定涉药机械产品安全质量、主要原材料、模压工艺烟花环保控制标准、安全环保烟花等地方标准或者团体标准，促进行业标准化水平的提高。
> 推动烟花爆竹国际标准化合作与交流，推进国内标准与国外标准的转化运用。

[第 42 条 · 标准化合作 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准化合作。取推动国际标准化合作及交流。 -/
def internationalStandardsWork (promotesCooperation promotesExchange : Bool) : Bool :=
  promotesCooperation || promotesExchange

theorem internationalStandardsWork_rule (promotesExchange : Bool) : internationalStandardsWork true promotesExchange = true := by
  simp [internationalStandardsWork, *]

example : internationalStandardsWork true false = true := by decide
example : internationalStandardsWork false false = false := by decide
```

</details>

> 第四十四条　负有烟花爆竹安全生产和产业引导职责的部门及其工作人员，在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。

[第 44 条 · 依法处理 · 查看 Lean 形式化](长沙市烟花爆竹安全生产与产业引导条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法处理。负有相关职责的部门及其工作人员出现所列职务违法情形时依法处理。 -/
def officialAccountability (hasRelevantDuties listedMisconduct : Bool) : Bool :=
  hasRelevantDuties && listedMisconduct

theorem officialAccountability_rule (hasRelevantDuties listedMisconduct : Bool) (ha : hasRelevantDuties = true) (hb : listedMisconduct = true) : officialAccountability hasRelevantDuties listedMisconduct = true := by
  simp [officialAccountability, *]

example : officialAccountability true true = true := by decide
example : officialAccountability true false = false := by decide
```

</details>

### [长沙市爱国卫生工作若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56)

索引公布日 2023-12-21，施行日 2024-01-01。

> 第十三条　本市行政区域内生活垃圾管理、市容环境卫生管理、病媒生物预防控制、饮用水安全保障、养犬管理等与爱国卫生有关的其他工作，按照相关法律法规规章执行。

[第 13 条 · 本市相关爱国卫生工作的规范转引 · 查看 Lean 形式化](长沙市爱国卫生工作若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市相关爱国卫生工作的规范转引。对生活垃圾管理、市容环境卫生管理、饮用水安全保障、养犬管理等相关工作的执行转引法律法规规章。 -/
inductive RelatedWork where
  | householdWaste | citySanitation | drinkingWaterSafety | dogManagement
  | other (relatedToPatrioticHealth : Bool)

def refersWorkToRelevantRules (insideCity : Bool) (work : RelatedWork) : Bool :=
  insideCity && match work with
  | .householdWaste | .citySanitation | .drinkingWaterSafety | .dogManagement => true
  | .other related => related

theorem referralRequiresLocalJurisdiction (work : RelatedWork) :
    refersWorkToRelevantRules false work = false := by
  cases work <;> rfl

example : refersWorkToRelevantRules true .dogManagement = true := by decide
example : refersWorkToRelevantRules true (.other false) = false := by decide
```

</details>

### [长沙市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3)

2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本。

> 第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
> 轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
> 市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
> 轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。

[第 53 条 · 第二、三款 · 查看 Lean 形式化](长沙市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]
```

</details>

> 第七十六条　本条例所称轨道交通设施，包括轨道、路基、桥梁、隧道、高架、车站、出入口、通风亭、冷却塔、变电所、集中冷站、控制中心、车辆基地、管线缆通道、区间风井、隔音屏障、人防设施等土建工程，车辆、供电、通风空调、通信、信号、给排水、消防、防灾报警、环境设备监控、自动售检票、电梯、屏蔽门、防淹门、站台门、导向标志、乘客信息系统等系统设备，以及为保障轨道交通运营和为乘客提供便利服务而设置的其他相关设施。

[第 76 条 · 全文 · 查看 Lean 形式化](长沙市轨道交通条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。轨道交通设施覆盖土建、系统设备及为运营和便利乘客设置的其他相关设施。 -/
def railFacilityCategories76 (civilEngineering systemEquipment otherRelated operatingSupport passengerConvenience : Bool) : Bool := civilEngineering || systemEquipment || (otherRelated && operatingSupport && passengerConvenience)
theorem railFacilityCategories76Positive : railFacilityCategories76 false false true true true = true := rfl
example : railFacilityCategories76 false false true true true = true := rfl
example : railFacilityCategories76 false false true true false = false := rfl
```

</details>

### [长沙市院前医疗急救管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907)

索引公布日 2015-04-12。

> 第六条　按照"统筹规划、整合资源、合理配置、提高效能"的原则，本市建立以120急救（指挥）中心和承担院前医疗急救任务的医院（以下简称急救网络医院）为主体、社会共同参与的院前医疗急救体系。

[第 6 条 · 院前医疗急救体系的组织构成 · 查看 Lean 形式化](长沙市院前医疗急救管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前医疗急救体系的组织构成。指挥中心和承担任务的网络医院为主体，社会共同参与。体系按统筹规划、整合资源、合理配置和提高效能的原则建立。 -/
inductive SystemParticipant where
  | commandCenter | networkHospital | community

def isCoreParticipant : SystemParticipant → Bool
  | .commandCenter | .networkHospital => true
  | .community => false

def participatesInSystem : SystemParticipant → Bool
  | .commandCenter | .networkHospital | .community => true

def meetsSystemPlanningPrinciples
    (coordinatedPlanning resourcesIntegrated rationalAllocation efficiencyImproved : Bool) : Bool :=
  coordinatedPlanning && resourcesIntegrated && rationalAllocation && efficiencyImproved

theorem systemPlanningRequiresResourceIntegration (planning allocation efficiency : Bool) :
    meetsSystemPlanningPrinciples planning false allocation efficiency = false := by
  cases planning <;> rfl

example : meetsSystemPlanningPrinciples true true true true = true := by decide
example : meetsSystemPlanningPrinciples true true false true = false := by decide

theorem centerAndNetworkHospitalsAreCore :
    isCoreParticipant .commandCenter = true ∧
    isCoreParticipant .networkHospital = true ∧
    participatesInSystem .community = true := by decide

example : isCoreParticipant .networkHospital = true := by decide
example : isCoreParticipant .community = false := by decide
```

</details>

> 第十八条　"120"为本市行政区域内统一的院前医疗急救呼叫号码。
> 120急救（指挥）中心设置"120"呼叫受理系统和指挥中心，其他任何单位和个人不得设置"120"呼叫号码。
> 120急救体系纳入本市社会应急联动系统，与110、119、122等应急体系实现信息和资源共享。

[第 18 条 · 统一呼叫号码及设置主体 · 查看 Lean 形式化](长沙市院前医疗急救管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一呼叫号码及设置主体。120是行政区域内的统一院前医疗急救呼叫号码，由急救指挥中心设置呼叫受理系统和指挥中心。 -/
inductive NumberOperator where
  | commandCenter | otherOrganization | individual

def isUnifiedCallNumber (number : Nat) : Bool :=
  number == 120

def maySetUnifiedCallNumber : NumberOperator → Bool
  | .commandCenter => true
  | .otherOrganization | .individual => false

def meetsCallCenterSetupRequirement (hasCallIntake hasCommandCenter : Bool) : Bool :=
  hasCallIntake && hasCommandCenter

theorem callIntakeAloneDoesNotCompleteSetup :
    meetsCallCenterSetupRequirement true false = false := by decide

example : meetsCallCenterSetupRequirement true true = true := by decide
example : meetsCallCenterSetupRequirement false true = false := by decide

theorem otherActorsCannotSetOfficialNumber :
    maySetUnifiedCallNumber .otherOrganization = false ∧
    maySetUnifiedCallNumber .individual = false := by decide

example : isUnifiedCallNumber 120 && maySetUnifiedCallNumber .commandCenter = true := by decide
example : isUnifiedCallNumber 119 = false := by decide
```

</details>

> 第三十七条　院前医疗急救过程中发生的医疗纠纷，按照相关法律、法规的规定处理。
> 6.  附则

[第 37 条 · 医疗纠纷处理的规范转引 · 查看 Lean 形式化](长沙市院前医疗急救管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗纠纷处理的规范转引。院前医疗急救过程中发生的医疗纠纷按照相关法律、法规处理。 -/
def refersDisputeToRelevantLaws (duringPrehospitalCare medicalDispute : Bool) : Bool :=
  duringPrehospitalCare && medicalDispute

theorem disputeReferralRequiresBothConditions (duringPrehospitalCare medicalDispute : Bool) :
    refersDisputeToRelevantLaws duringPrehospitalCare medicalDispute = true ↔
      duringPrehospitalCare = true ∧ medicalDispute = true := by
  cases duringPrehospitalCare <;> cases medicalDispute <;> decide

example : refersDisputeToRelevantLaws true true = true := by decide
example : refersDisputeToRelevantLaws true false = false := by decide
```

</details>

> 第三十八条　在突发事件中，公民、法人和其他组织实施的医疗急救行为适用其他相关法律、法规。

[第 38 条 · 突发事件中社会主体急救行为的规范转引 · 查看 Lean 形式化](长沙市院前医疗急救管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件中社会主体急救行为的规范转引。突发事件中公民、法人和其他组织实施的医疗急救行为适用其他相关法律、法规。 -/
inductive CivilActor where
  | citizen | legalPerson | otherOrganization

def refersCivilFirstAidToOtherLaws
    (actor : CivilActor) (duringEmergency performsFirstAid : Bool) : Bool :=
  match actor with
  | .citizen | .legalPerson | .otherOrganization => duringEmergency && performsFirstAid

theorem emergencyReferralCoversListedActors (actor : CivilActor) :
    refersCivilFirstAidToOtherLaws actor true true = true := by
  cases actor <;> decide

example : refersCivilFirstAidToOtherLaws .legalPerson true true = true := by decide
example : refersCivilFirstAidToOtherLaws .citizen false true = false := by decide
```

</details>

### [长沙市餐饮业油烟污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第六条　房地产开发企业预售、销售未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层，应当书面告知买受人不得用于开设产生油烟的餐饮服务项目。
> 本规定第五条规定的禁止场所范围内的业主，在出租或者出借房屋时应当明确告知承租人或者借用人不得开设产生油烟的餐饮服务项目。
> 物业服务人对物业服务区域内违反本规定第五条规定的新建、改建、扩建产生油烟的餐饮服务项目的行为应当采取合理措施制止，及时向乡镇人民政府、街道办事处或者城市管理与综合执法部门等报告并协助处理。

[第 6 条 · 油烟餐饮项目相关告知和物业处置 · 查看 Lean 形式化](长沙市餐饮业油烟污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 油烟餐饮项目相关告知和物业处置。分别判断开发企业书面告知、业主明确告知以及物业服务人的三项处置义务。 -/
def developerNoticeRequired (presaleOrSale mixedUseWithoutFlue adjacentCommercial : Bool) : Bool :=
  presaleOrSale && (mixedUseWithoutFlue || adjacentCommercial)

def ownerNoticeRequired (prohibitedSite leaseOrLoan : Bool) : Bool :=
  prohibitedSite && leaseOrLoan

def propertyDutiesMet (withinServiceArea articleFiveViolation reasonableRestraint timelyReport assisted : Bool) : Bool :=
  !(withinServiceArea && articleFiveViolation) || (reasonableRestraint && timelyReport && assisted)

theorem propertyAssistanceRequired :
    propertyDutiesMet true true true true false = false := by decide

example : developerNoticeRequired true false true = true := by decide
example : developerNoticeRequired false true true = false := by decide
example : ownerNoticeRequired true true = true := by decide
example : ownerNoticeRequired false true = false := by decide
example : propertyDutiesMet true true true true true = true := by decide
example : propertyDutiesMet true true true false true = false := by decide
```

</details>

> 第七条　在餐饮业许可过程中，市场监督管理部门应当告知餐饮业经营者必须遵守的关于油烟污染防治的法律、法规规定。

[第 7 条 · 餐饮业许可过程 · 查看 Lean 形式化](长沙市餐饮业油烟污染防治若干规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮业许可过程。判断许可过程中市场监督管理部门是否履行向经营者告知油烟污染防治法律、法规规定的义务。 -/
def licensingNoticeMet (duringCateringLicensing informedOperatorOfApplicableRules : Bool) : Bool :=
  !duringCateringLicensing || informedOperatorOfApplicableRules

theorem missingNoticeDuringLicensing : licensingNoticeMet true false = false := by decide

example : licensingNoticeMet true true = true := by decide
example : licensingNoticeMet false false = true := by decide
```

</details>

### [长沙铜官窑遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684)

索引公布日 2019-08-09，施行日 2019-08-09。

> 第十七条　长沙铜官窑遗址保护范围内，不得进行与长沙铜官窑遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须依法履行报批手续。

[第 17 条 · 遗址保护范围内无关建设工程的行政限制 · 查看 Lean 形式化](长沙铜官窑遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内无关建设工程的行政限制。长沙铜官窑遗址保护范围内原则上禁止与保护无关的建设工程。因特殊情况需要进行该类工程的，必须依法履行报批手续。模型检验本条所列建设工程限制。 -/
def satisfiesConstructionRestriction
    (insideProtectedArea unrelatedToProtection specialNeed approvalProcedureCompleted : Bool) : Bool :=
  !(insideProtectedArea && unrelatedToProtection) || (specialNeed && approvalProcedureCompleted)

theorem specialNeedDoesNotReplaceApproval :
    satisfiesConstructionRestriction true true true false = false := by decide

example : satisfiesConstructionRestriction true true true true = true := by decide
example : satisfiesConstructionRestriction true true false true = false := by decide
example : satisfiesConstructionRestriction true false false false = true := by decide
```

</details>

### [长沙市会展业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5)

索引公布日 2026-08-17。

> 第二十九条　本条例自2026年9月28日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260928 day

theorem boundary : ¬ started 20260927 ∧ started 20260928 := by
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
| [浏阳河管理条例](原文/浏阳河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](浏阳河管理条例.lean#L11) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](浏阳河管理条例.lean#L22) · [第 7 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [8](浏阳河管理条例.lean#L33) · [9](浏阳河管理条例.lean#L44) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 禁止行为](条文补录001.lean#L14) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [14](浏阳河管理条例.lean#L55) · [第 15 条 · 数量下限](条文补录101.lean#L13) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [17](浏阳河管理条例.lean#L66) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 20 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 22 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) |
| [长沙市人民代表大会及其常务委员会制定地方性法规条例](原文/长沙市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 14 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 16 条 · 过半数](条文补录101.lean#L24) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 条件许可行为](条文补录901.lean#L12) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [22](长沙市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 27 条 · 阶段义务](条文补录501.lean#L28) · [第 28 条 · 报告报送要求](条文补录2401.lean#L11) · [第 29 条 · 数量下限](条文补录101.lean#L37) · [第 30 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 32 条 · 可选决策程序](条文补录3101.lean#L68) · [第 33 条 · 过半数](条文补录101.lean#L50) · [第 34 条 · 可选办理方式](条文补录3101.lean#L82) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 36 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 38 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 39 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 40 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 41 条 · 过半数](条文补录101.lean#L65) · [第 42 条 · 期限余量](数值规则.lean#L24) · [第 43 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 44 条 · 决定审批主体](条文补录2201.lean#L12) · [第 45 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 46 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 47 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 51 条 · 报告报送要求](条文补录2401.lean#L24) · [第 52 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 53 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 55 条 · 并列两项任务](条文补录1101.lean#L26) · [第 56 条 · 条件义务](条文补录401.lean#L41) · [第 57 条 · 及时办理](条文补录1201.lean#L65) · [第 58 条 · 加强工作](条文补录1701.lean#L12) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 60 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) |
| [长沙市人民代表大会常务委员会立法听证办法](原文/长沙市人民代表大会常务委员会立法听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926) | 30 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L29) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 6 条 · 决定审批主体](条文补录2201.lean#L25) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 公示公开要求](条文补录2401.lean#L37) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 主体许可行为](条文补录901.lean#L25) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L110) · [16](长沙市人民代表大会常务委员会立法听证办法.lean#L11) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 20 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 25 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 26 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 报告报送要求](条文补录2401.lean#L50) · [第 29 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [长沙市住房公积金管理条例](原文/长沙市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L79) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L137) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 数量下限](条文补录101.lean#L78) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 比例下限](条文补录101.lean#L90) · [第 12 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 14 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 期限余量](数值规则.lean#L37) · [第 17 条 · 日数余量](条文补录001.lean#L49) · [第 18 条 · 义务](行为规范001.lean#L141) · [第 19 条 · 日数余量](条文补录001.lean#L63) · [第 20 条 · 日数余量](条文补录001.lean#L76) · [第 21 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 25 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 26 条 · 任一情形](条文补录001.lean#L94) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 28 条 · 工作日数余量](条文补录001.lean#L111) · [第 29 条 · 分项义务](条文补录301.lean#L95) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 工作日数余量](条文补录001.lean#L125) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L52) · [35](长沙市住房公积金管理条例.lean#L11) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 39 条 · 及时办理](条文补录1201.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L145) · [第 41 条 · 分句条件义务](条文补录601.lean#L27) · [第 42 条 · 义务](行为规范001.lean#L149) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 45 条 · 义务与禁止](条文补录601.lean#L40) · [第 46 条 · 条件许可行为](条文补录901.lean#L64) · [第 47 条 · 工作日数余量](条文补录001.lean#L139) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 50 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 51 条 · 罚款区间](条文补录001.lean#L153) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 53 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 54 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 55 条 · 何时开始施行](条文补录14201.lean#L42) |
| [长沙市公路管理规定](原文/长沙市公路管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 8 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 12 条 · 数量下限](条文补录101.lean#L106) · [第 13 条 · 分项禁止](条文补录301.lean#L133) · [14](长沙市公路管理规定.lean#L11) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 20 条 · 责令事项核对](条文补录2601.lean#L12) · [第 21 条 · 罚款上限](条文补录101.lean#L118) · [第 22 条 · 罚款上限](条文补录101.lean#L129) · [第 23 条 · 罚款上限](条文补录101.lean#L144) · [第 24 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 25 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 28 条 · 指定事件之后的办理记录](条文补录14202.lean#L10) |
| [长沙市关于集会游行示威的规定](原文/长沙市关于集会游行示威的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3) | 23 | [1](长沙市关于集会游行示威的规定.lean#L11) · [第 2 条 · 规定要求核对](条文补录1401.lean#L65) · [3](长沙市关于集会游行示威的规定.lean#L25) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 分项义务](条文补录301.lean#L154) · [6](长沙市关于集会游行示威的规定.lean#L39) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 8 条 · 期限余量](数值规则.lean#L50) · [第 9 条 · 任一情形](条文补录001.lean#L180) · [第 10 条 · 日数余量](条文补录001.lean#L199) · [11](长沙市关于集会游行示威的规定.lean#L54) · [12](长沙市关于集会游行示威的规定.lean#L71) · [13](长沙市关于集会游行示威的规定.lean#L88) · [第 14 条 · 数量上限](条文补录101.lean#L155) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [16](长沙市关于集会游行示威的规定.lean#L111) · [17](长沙市关于集会游行示威的规定.lean#L129) · [18](长沙市关于集会游行示威的规定.lean#L144) · [19](长沙市关于集会游行示威的规定.lean#L162) · [20](长沙市关于集会游行示威的规定.lean#L179) · [21](长沙市关于集会游行示威的规定.lean#L193) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [23](长沙市关于集会游行示威的规定.lean#L207) |
| [长沙市养犬管理条例](原文/长沙市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 6 条 · 分项义务](条文补录301.lean#L176) · [第 7 条 · 分项义务](条文补录301.lean#L196) · [第 8 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 9 条 · 分项义务](条文补录301.lean#L217) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [14](长沙市养犬管理条例.lean#L65) · [15](长沙市养犬管理条例.lean#L76) · [第 16 条 · 日数余量](条文补录001.lean#L214) · [第 17 条 · 分项义务](条文补录301.lean#L236) · [第 18 条 · 分项义务](条文补录301.lean#L255) · [第 19 条 · 任一情形](条文补录001.lean#L229) · [第 20 条 · 日数余量](条文补录001.lean#L246) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 分项义务](条文补录301.lean#L275) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 立即办理](条文补录1201.lean#L91) · [第 28 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 29 条 · 日数余量](条文补录001.lean#L259) · [第 30 条 · 及时办理](条文补录1201.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L171) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 33 条 · 日数余量](条文补录001.lean#L272) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L116) · [35](长沙市养犬管理条例.lean#L88) · [第 36 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 37 条 · 任一情形](条文补录001.lean#L286) · [第 38 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [39](长沙市养犬管理条例.lean#L11) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 41 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L29) · [第 42 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [43](长沙市养犬管理条例.lean#L27) · [第 44 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 46 条 · 罚款区间](条文补录001.lean#L303) · [第 47 条 · 罚款区间](条文补录001.lean#L318) · [48](长沙市养犬管理条例.lean#L42) · [第 49 条 · 限定方式与履行义务](条文补录14403.lean#L11) · [第 50 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 51 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 52 条 · 期限余量](数值规则.lean#L63) · [第 53 条 · 何时开始施行](条文补录14402.lean#L14) |
| [长沙市城乡建设档案管理条例](原文/长沙市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 23 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L10) · [25](长沙市城乡建设档案管理条例.lean#L11) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 28 条 · 罚款区间](数值规则.lean#L104) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 30 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 31 条 · 何时开始施行](条文补录14201.lean#L70) |
| [长沙市城市中小学校幼儿园规划建设管理条例](原文/长沙市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](长沙市城市中小学校幼儿园规划建设管理条例.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 5 条 · 义务](行为规范001.lean#L26) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 7 条 · 禁止](行为规范001.lean#L30) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 分项义务](条文补录301.lean#L338) · [第 11 条 · 两项禁止](条文补录601.lean#L92) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 14 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 条件许可行为](条文补录901.lean#L77) · [第 22 条 · 指定事件之后的办理记录](条文补录14202.lean#L26) |
| [长沙市城市供水用水管理条例](原文/长沙市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 规定要求核对](条文补录1401.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L232) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 13 条 · 办理管理主体](条文补录2201.lean#L38) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [15](长沙市城市供水用水管理条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L461) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 19 条 · 义务](行为规范001.lean#L236) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 23 条 · 立即办理](条文补录1201.lean#L130) · [第 24 条 · 义务](行为规范001.lean#L244) · [第 25 条 · 提前量](条文补录101.lean#L171) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 27 条 · 期限余量](数值规则.lean#L117) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 29 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 30 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 33 条 · 义务](行为规范001.lean#L248) · [第 34 条 · 日数余量](条文补录001.lean#L481) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 36 条 · 义务](行为规范001.lean#L252) · [第 37 条 · 义务](行为规范001.lean#L256) · [第 38 条 · 义务](行为规范001.lean#L260) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 40 条 · 书面方式](条文补录1201.lean#L143) · [第 41 条 · 条件义务](条文补录401.lean#L106) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 44 条 · 条件义务](条文补录401.lean#L119) · [第 45 条 · 义务](行为规范001.lean#L264) · [第 46 条 · 罚款区间](条文补录001.lean#L494) · [第 47 条 · 罚款区间](条文补录001.lean#L507) · [第 48 条 · 罚款区间](条文补录001.lean#L520) · [第 49 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 52 条 · 条件许可行为](条文补录901.lean#L90) · [第 53 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 54 条 · 何时开始施行](条文补录14201.lean#L84) |
| [长沙市城市公共客运条例](原文/长沙市城市公共客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 4 条 · 并列四项任务](条文补录1101.lean#L169) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 6 条 · 主体许可行为](条文补录901.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L271) · [第 8 条 · 适应关系核对](条文补录2701.lean#L64) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 明示途径核对](条文补录2701.lean#L77) · [第 11 条 · 限定方式与禁止行为](条文补录14807.lean#L11) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L275) · [第 14 条 · 标准规范核对](条文补录1401.lean#L117) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 16 条 · 适用语境与履行义务](条文补录14403.lean#L28) · [第 17 条 · 决定审批主体](条文补录2201.lean#L51) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [19](长沙市城市公共客运条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 清单义务适用](条文补录2001.lean#L41) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 24 条 · 任一情形](条文补录001.lean#L535) · [第 25 条 · 分句条件义务](条文补录601.lean#L118) · [第 26 条 · 普遍禁止](条文补录701.lean#L40) · [第 27 条 · 任一情形](条文补录001.lean#L551) · [第 28 条 · 分句条件义务](条文补录601.lean#L131) · [29](长沙市城市公共客运条例.lean#L52) · [第 30 条 · 提前量](条文补录101.lean#L183) · [第 31 条 · 禁止](行为规范001.lean#L279) · [第 32 条 · 可选决策程序](条文补录3101.lean#L124) · [第 33 条 · 规定要求核对](条文补录1401.lean#L130) · [第 34 条 · 分项义务](条文补录301.lean#L356) · [第 35 条 · 条件义务](条文补录401.lean#L145) · [第 36 条 · 分项义务](条文补录301.lean#L380) · [第 37 条 · 分项义务](条文补录301.lean#L400) · [第 38 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 39 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 40 条 · 并列行为核对](条文补录2301.lean#L12) · [第 41 条 · 普遍禁止](条文补录701.lean#L53) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [43](长沙市城市公共客运条例.lean#L27) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 46 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L283) · [第 48 条 · 条件许可行为](条文补录901.lean#L116) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 51 条 · 日数余量](条文补录001.lean#L567) · [第 52 条 · 条件许可行为](条文补录901.lean#L129) · [第 53 条 · 阶段义务](条文补录501.lean#L119) · [第 54 条 · 任一情形](条文补录001.lean#L581) · [第 55 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 56 条 · 罚款区间](条文补录001.lean#L599) · [第 57 条 · 罚款区间](条文补录001.lean#L612) · [第 58 条 · 罚款区间](条文补录001.lean#L626) · [第 59 条 · 罚款区间](数值规则.lean#L134) · [第 60 条 · 任一情形](条文补录001.lean#L639) · [第 61 条 · 任一情形](条文补录001.lean#L660) · [第 62 条 · 条件许可行为](条文补录901.lean#L142) · [第 63 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 64 条 · 条件许可行为](条文补录901.lean#L155) · [第 65 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 66 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 67 条 · 何时开始施行](条文补录14402.lean#L28) |
| [长沙市城市地下管线工程档案管理条例](原文/长沙市城市地下管线工程档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 机构身份与职责记录](条文补录14805.lean#L10) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 6 条 · 义务](行为规范001.lean#L290) · [第 7 条 · 办理依据核对](条文补录3801.lean#L68) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 16 条 · 阶段义务](条文补录501.lean#L145) · [第 17 条 · 义务](行为规范001.lean#L294) · [第 18 条 · 及时办理](条文补录1201.lean#L169) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 23 条 · 罚款区间](数值规则.lean#L150) · [第 24 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [27](长沙市城市地下管线工程档案管理条例.lean#L11) · [第 28 条 · 何时开始施行](条文补录18101.lean#L14) |
| [长沙市城市桥梁隧道安全管理条例](原文/长沙市城市桥梁隧道安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14803.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L161) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 分句条件义务](条文补录601.lean#L235) · [第 6 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 7 条 · 清单义务适用](条文补录2001.lean#L83) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L166) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 11 条 · 分项禁止](条文补录301.lean#L462) · [12](长沙市城市桥梁隧道安全管理条例.lean#L11) · [第 13 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 14 条 · 义务](行为规范001.lean#L347) · [第 15 条 · 制定文件](条文补录1601.lean#L181) · [第 16 条 · 首项核对列明工作](条文补录17501.lean#L75) · [第 17 条 · 适用语境与履行义务](条文补录14807.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L351) · [第 19 条 · 分句条件义务](条文补录601.lean#L261) · [第 20 条 · 义务](行为规范001.lean#L355) · [第 21 条 · 两项禁止](条文补录601.lean#L274) · [第 22 条 · 立即办理](条文补录1201.lean#L208) · [23](长沙市城市桥梁隧道安全管理条例.lean#L27) · [第 24 条 · 罚款区间](条文补录001.lean#L877) · [第 25 条 · 罚款区间](条文补录001.lean#L890) · [第 26 条 · 限期指令核对](条文补录2601.lean#L26) · [第 27 条 · 罚款区间](数值规则.lean#L189) · [第 28 条 · 罚款区间](条文补录001.lean#L903) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 33 条 · 何时开始施行](条文补录14402.lean#L42) |
| [长沙市城市管理条例](原文/长沙市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 8 条 · 并列原则核对](条文补录1401.lean#L182) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L362) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 规定要求核对](条文补录1401.lean#L195) · [第 13 条 · 清单义务适用](条文补录2001.lean#L97) · [第 14 条 · 编制文件](条文补录1601.lean#L194) · [第 15 条 · 分项义务](条文补录301.lean#L485) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 17 条 · 办理管理主体](条文补录2201.lean#L64) · [第 18 条 · 组织实施主体](条文补录2201.lean#L77) · [第 19 条 · 职责分工事项](条文补录801.lean#L191) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 22 条 · 义务](行为规范001.lean#L366) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 24 条 · 并列两项任务](条文补录1101.lean#L182) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L260) · [26](长沙市城市管理条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L370) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 29 条 · 义务](行为规范001.lean#L374) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L180) · [第 31 条 · 数量下限](条文补录101.lean#L206) · [第 32 条 · 条件义务](条文补录401.lean#L223) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 34 条 · 条件权利行使](条文补录901.lean#L194) · [第 35 条 · 协同办理义务核对](条文补录4401.lean#L12) · [第 36 条 · 期限余量](数值规则.lean#L202) · [第 37 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 38 条 · 义务](行为规范001.lean#L378) · [第 39 条 · 任一情形](条文补录001.lean#L916) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 41 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 42 条 · 罚款区间](条文补录001.lean#L933) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 45 条 · 主体许可行为](条文补录901.lean#L207) · [第 46 条 · 可选行为记录](条文补录9901.lean#L31) · [第 47 条 · 何时开始施行](条文补录14201.lean#L112) |
| [长沙市城市绿化条例](原文/长沙市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85) | 51 | [1](长沙市城市绿化条例.lean#L11) · [2](长沙市城市绿化条例.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 主体许可行为](条文补录901.lean#L220) · [第 7 条 · 义务](行为规范001.lean#L385) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 9 条 · 义务](行为规范001.lean#L389) · [第 10 条 · 义务](行为规范001.lean#L393) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 义务](行为规范001.lean#L397) · [第 13 条 · 阶段义务](条文补录501.lean#L210) · [第 14 条 · 征求职责核对](条文补录2801.lean#L117) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [16](长沙市城市绿化条例.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L401) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 20 条 · 听取职责核对](条文补录2801.lean#L130) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L313) · [第 22 条 · 配套单阶段核对](条文补录5601.lean#L11) · [第 23 条 · 阶段义务](条文补录501.lean#L223) · [第 24 条 · 阶段义务](条文补录501.lean#L236) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 26 条 · 义务](行为规范001.lean#L405) · [第 27 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 28 条 · 办理程度核对](条文补录2501.lean#L78) · [第 29 条 · 办理管理主体](条文补录2201.lean#L90) · [第 30 条 · 分项义务](条文补录301.lean#L503) · [第 31 条 · 义务](行为规范001.lean#L409) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 禁止](行为规范001.lean#L413) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 35 条 · 义务](行为规范001.lean#L417) · [第 36 条 · 加强工作](条文补录1701.lean#L90) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 38 条 · 禁止](行为规范001.lean#L421) · [39](长沙市城市绿化条例.lean#L58) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 41 条 · 禁止行为](条文补录001.lean#L947) · [第 42 条 · 义务](行为规范001.lean#L425) · [第 43 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 45 条 · 分句条件义务](条文补录601.lean#L326) · [第 46 条 · 倍数罚款](条文补录101.lean#L222) · [第 47 条 · 罚款区间](数值规则.lean#L215) · [第 48 条 · 倍数罚款](条文补录101.lean#L236) · [49](长沙市城市绿化条例.lean#L72) · [第 50 条 · 可选行为记录](条文补录9901.lean#L50) · [第 51 条 · 何时开始施行](条文补录14201.lean#L126) |
| [长沙市城市道路车辆通行若干规定](原文/长沙市城市道路车辆通行若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 义务](行为规范001.lean#L432) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 制度运行与推行核对](条文补录14804.lean#L11) · [8](长沙市城市道路车辆通行若干规定.lean#L11) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 10 条 · 年满周岁](条文补录101.lean#L250) · [第 11 条 · 分项义务](条文补录301.lean#L523) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 分句条件义务](条文补录601.lean#L339) · [第 14 条 · 制度运行与推行核对](条文补录14804.lean#L26) · [第 15 条 · 清单义务适用](条文补录2001.lean#L111) · [第 16 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 17 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 19 条 · 罚款区间](数值规则.lean#L230) · [第 20 条 · 罚款区间](条文补录001.lean#L967) · [第 21 条 · 分句条件义务](条文补录601.lean#L352) · [第 22 条 · 任一情形](条文补录001.lean#L981) · [第 23 条 · 条件许可行为](条文补录901.lean#L233) · [第 24 条 · 可选行为记录](条文补录9901.lean#L69) · [第 25 条 · 何时开始施行](条文补录14201.lean#L140) |
| [长沙市平安建设条例](原文/长沙市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](长沙市平安建设条例.lean#L11) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 5 条 · 清单职责适用](条文补录2001.lean#L125) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L541) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [第 9 条 · 义务](行为规范001.lean#L545) · [第 10 条 · 义务](行为规范001.lean#L549) · [第 11 条 · 并列四项任务](条文补录1101.lean#L260) · [第 12 条 · 并列两项任务](条文补录1101.lean#L273) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 14 条 · 加强工作](条文补录1701.lean#L142) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 22 条 · 职责分工事项](条文补录801.lean#L236) · [第 23 条 · 加强工作](条文补录1701.lean#L155) · [第 24 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 25 条 · 职责分工事项](条文补录801.lean#L251) · [第 26 条 · 职责分工事项](条文补录801.lean#L266) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 28 条 · 加强工作](条文补录1701.lean#L168) · [第 29 条 · 条件禁止](条文补录401.lean#L314) · [第 30 条 · 职责分工事项](条文补录801.lean#L281) · [31](长沙市平安建设条例.lean#L22) · [第 32 条 · 并列两项任务](条文补录1101.lean#L286) · [第 33 条 · 分句条件义务](条文补录601.lean#L391) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 35 条 · 并列三项任务](条文补录1101.lean#L299) · [第 36 条 · 义务](行为规范001.lean#L553) · [第 37 条 · 并列三项任务](条文补录1101.lean#L312) · [第 38 条 · 可选行为及其限定核对](条文补录7601.lean#L300) · [第 39 条 · 并列两项任务](条文补录1101.lean#L325) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [46](长沙市平安建设条例.lean#L34) · [47](长沙市平安建设条例.lean#L45) · [48](长沙市平安建设条例.lean#L56) · [第 49 条 · 任一情形](条文补录001.lean#L1054) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 52 条 · 何时开始施行](条文补录001.lean#L1073) |
| [长沙市机动车和非道路移动机械排放污染防治条例](原文/长沙市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L577) · [3](长沙市机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L182) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 工作措施与目标分列核对](条文补录14806.lean#L12) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L51) · [11](长沙市机动车和非道路移动机械排放污染防治条例.lean#L22) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 13 条 · 标准规范核对](条文补录1401.lean#L260) · [第 14 条 · 符合要求核对](条文补录3801.lean#L138) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L371) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 18 条 · 义务](行为规范001.lean#L571) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L97) · [第 20 条 · 清单义务适用](条文补录2001.lean#L139) · [第 21 条 · 登记备案要求](条文补录2401.lean#L63) · [第 22 条 · 列举前两项禁止核对](条文补录6101.lean#L79) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 24 条 · 直接负责事项](条文补录801.lean#L296) · [第 25 条 · 义务](行为规范001.lean#L575) · [第 26 条 · 义务](行为规范001.lean#L579) · [第 27 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 29 条 · 义务](行为规范001.lean#L583) · [第 30 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 31 条 · 罚款区间](数值规则.lean#L262) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 33 条 · 责任转致核对](条文补录3301.lean#L68) · [34](长沙市机动车和非道路移动机械排放污染防治条例.lean#L34) · [第 35 条 · 何时开始施行](条文补录14201.lean#L210) |
| [长沙市株树桥水库饮用水水源保护条例](原文/长沙市株树桥水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 法律法规转致](条文补录1001.lean#L195) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 义务](行为规范001.lean#L44) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [7](长沙市株树桥水库饮用水水源保护条例.lean#L11) · [第 8 条 · 普遍禁止](条文补录701.lean#L157) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 10 条 · 首项明确行为的禁止行为](条文补录18401.lean#L79) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 12 条 · 清单义务适用](条文补录2001.lean#L153) · [第 13 条 · 义务](行为规范001.lean#L48) · [第 14 条 · 义务](行为规范001.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L56) · [第 16 条 · 义务](行为规范001.lean#L60) · [第 17 条 · 义务](行为规范001.lean#L64) · [第 18 条 · 并列义务](条文补录401.lean#L327) · [第 19 条 · 义务](行为规范001.lean#L68) · [第 20 条 · 及时办理](条文补录1201.lean#L312) · [第 21 条 · 并列义务](条文补录401.lean#L340) · [第 22 条 · 义务](行为规范001.lean#L72) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 25 条 · 同版引项前件](条文补录10201.lean#L48) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 29 条 · 何时开始施行](条文补录14201.lean#L224) |
| [长沙市沩山风景名胜区条例](原文/长沙市沩山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L624) · [第 8 条 · 义务](行为规范001.lean#L628) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 11 条 · 阶段义务](条文补录501.lean#L288) · [第 12 条 · 并列义务](条文补录401.lean#L418) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 15 条 · 规划方案核对](条文补录1401.lean#L286) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 17 条 · 义务](行为规范001.lean#L632) · [第 18 条 · 义务](行为规范001.lean#L636) · [第 19 条 · 义务](行为规范001.lean#L640) · [第 20 条 · 义务](行为规范001.lean#L644) · [第 21 条 · 义务](行为规范001.lean#L648) · [第 22 条 · 条件义务](条文补录401.lean#L431) · [第 23 条 · 清单禁止适用](条文补录2001.lean#L167) · [24](长沙市沩山风景名胜区条例.lean#L11) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 26 条 · 规划方案核对](条文补录1401.lean#L299) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 28 条 · 及时办理](条文补录1201.lean#L351) · [第 29 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 30 条 · 义务](行为规范001.lean#L652) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 32 条 · 并列行为核对](条文补录2301.lean#L124) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 34 条 · 义务](行为规范001.lean#L656) · [第 35 条 · 义务](行为规范001.lean#L660) · [第 36 条 · 罚款区间](条文补录001.lean#L1293) · [第 37 条 · 罚款区间](条文补录001.lean#L1314) · [第 38 条 · 罚款区间](条文补录001.lean#L1327) · [第 39 条 · 罚款区间](数值规则.lean#L304) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 41 条 · 任一情形](条文补录001.lean#L1349) · [第 42 条 · 责任转致核对](条文补录3301.lean#L110) · [第 43 条 · 何时开始施行](条文补录14201.lean#L252) |
| [长沙市湿地保护条例](原文/长沙市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad) | 27 | [1](长沙市湿地保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L609) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 7 条 · 完整前件与指定办理分支](条文补录13201.lean#L147) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 9 条 · 义务](行为规范001.lean#L682) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 11 条 · 义务](行为规范001.lean#L686) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 规划方案核对](条文补录1401.lean#L338) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L86) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L416) · [20](长沙市湿地保护条例.lean#L25) · [第 21 条 · 工作日数余量](条文补录001.lean#L1435) · [第 22 条 · 任一情形](条文补录001.lean#L1449) · [第 23 条 · 罚款区间](条文补录001.lean#L1466) · [第 24 条 · 倍数罚款](条文补录101.lean#L297) · [第 25 条 · 罚款区间](数值规则.lean#L331) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 27 条 · 何时开始施行](条文补录001.lean#L1479) |
| [长沙市炭河里遗址保护条例](原文/长沙市炭河里遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 5 条 · 主体许可行为](条文补录901.lean#L324) · [第 6 条 · 鼓励事项](条文补录1501.lean#L194) · [第 7 条 · 义务](行为规范001.lean#L736) · [第 8 条 · 义务](行为规范001.lean#L740) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 义务](行为规范001.lean#L744) · [第 11 条 · 义务](行为规范001.lean#L748) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 13 条 · 禁止](行为规范001.lean#L752) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 15 条 · 阶段义务](条文补录501.lean#L301) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 17 条 · 义务](行为规范001.lean#L756) · [第 18 条 · 禁止行为](条文补录001.lean#L1505) · [19](长沙市炭河里遗址保护条例.lean#L11) · [第 20 条 · 规划方案核对](条文补录1401.lean#L351) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 22 条 · 条件义务](条文补录401.lean#L483) · [第 23 条 · 并列两项任务](条文补录1101.lean#L455) · [第 24 条 · 义务](行为规范001.lean#L760) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 27 条 · 分句条件义务](条文补录601.lean#L573) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 29 条 · 义务](行为规范001.lean#L764) · [第 30 条 · 组织活动](条文补录1701.lean#L298) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 32 条 · 义务](行为规范001.lean#L768) · [第 33 条 · 任一情形](条文补录001.lean#L1526) · [第 34 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 35 条 · 罚款区间](数值规则.lean#L357) · [第 36 条 · 责令事项核对](条文补录2601.lean#L68) · [第 37 条 · 责令事项核对](条文补录2601.lean#L82) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L227) · [第 39 条 · 何时开始施行](条文补录14201.lean#L294) |
| [长沙市烟花爆竹安全生产与产业引导条例](原文/长沙市烟花爆竹安全生产与产业引导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db) | 47 | [1](长沙市烟花爆竹安全生产与产业引导条例.lean#L11) · [2](长沙市烟花爆竹安全生产与产业引导条例.lean#L25) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [5](长沙市烟花爆竹安全生产与产业引导条例.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L775) · [第 7 条 · 未满周岁](条文补录101.lean#L311) · [第 8 条 · 义务](行为规范001.lean#L779) · [第 9 条 · 义务](行为规范001.lean#L783) · [第 10 条 · 数量下限](条文补录101.lean#L324) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 12 条 · 义务](行为规范001.lean#L787) · [第 13 条 · 禁止行为](条文补录001.lean#L1544) · [第 14 条 · 义务](行为规范001.lean#L791) · [第 15 条 · 义务](行为规范001.lean#L795) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [17](长沙市烟花爆竹安全生产与产业引导条例.lean#L53) · [第 18 条 · 立即办理](条文补录1201.lean#L403) · [19](长沙市烟花爆竹安全生产与产业引导条例.lean#L79) · [20](长沙市烟花爆竹安全生产与产业引导条例.lean#L94) · [21](长沙市烟花爆竹安全生产与产业引导条例.lean#L109) · [22](长沙市烟花爆竹安全生产与产业引导条例.lean#L123) · [第 23 条 · 义务](行为规范001.lean#L799) · [24](长沙市烟花爆竹安全生产与产业引导条例.lean#L137) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 26 条 · 义务](行为规范001.lean#L803) · [第 27 条 · 义务](行为规范001.lean#L807) · [28](长沙市烟花爆竹安全生产与产业引导条例.lean#L152) · [29](长沙市烟花爆竹安全生产与产业引导条例.lean#L166) · [30](长沙市烟花爆竹安全生产与产业引导条例.lean#L180) · [31](长沙市烟花爆竹安全生产与产业引导条例.lean#L194) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 34 条 · 义务](行为规范001.lean#L811) · [第 35 条 · 阶段义务](条文补录501.lean#L314) · [第 36 条 · 并列三项任务](条文补录1101.lean#L468) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [38](长沙市烟花爆竹安全生产与产业引导条例.lean#L208) · [39](长沙市烟花爆竹安全生产与产业引导条例.lean#L222) · [40](长沙市烟花爆竹安全生产与产业引导条例.lean#L239) · [第 41 条 · 义务](行为规范001.lean#L815) · [42](长沙市烟花爆竹安全生产与产业引导条例.lean#L255) · [第 43 条 · 并列两项任务](条文补录1101.lean#L481) · [44](长沙市烟花爆竹安全生产与产业引导条例.lean#L271) · [第 45 条 · 罚款区间](数值规则.lean#L370) · [第 46 条 · 责任转致核对](条文补录3301.lean#L138) · [第 47 条 · 何时开始施行](条文补录001.lean#L1563) |
| [长沙市爱国卫生工作若干规定](原文/长沙市爱国卫生工作若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56) | 14 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L654) · [第 3 条 · 加强工作](条文补录1701.lean#L311) · [第 4 条 · 分项义务](条文补录301.lean#L670) · [第 5 条 · 村居委员会职责](条文补录701.lean#L261) · [第 6 条 · 并列两项任务](条文补录1101.lean#L494) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 9 条 · 并列两项任务](条文补录1101.lean#L507) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 11 条 · 免费办理](条文补录1201.lean#L455) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L468) · [13](长沙市爱国卫生工作若干规定.lean#L11) · [第 14 条 · 何时开始施行](条文补录001.lean#L1617) |
| [长沙市轨道交通条例](原文/长沙市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 4 条 · 义务](行为规范001.lean#L957) · [第 5 条 · 决定审批主体](条文补录2201.lean#L194) · [第 6 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 9 条 · 会同分工核对](条文补录4401.lean#L28) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 11 条 · 并列义务](条文补录401.lean#L587) · [第 12 条 · 义务](行为规范001.lean#L961) · [第 13 条 · 条件许可行为](条文补录901.lean#L363) · [第 14 条 · 制定编制主体](条文补录2201.lean#L207) · [第 15 条 · 条件义务](条文补录401.lean#L600) · [第 16 条 · 鼓励事项](条文补录1501.lean#L348) · [第 17 条 · 办理管理主体](条文补录2201.lean#L220) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 19 条 · 办理程度核对](条文补录2501.lean#L169) · [第 20 条 · 条件义务](条文补录401.lean#L613) · [第 21 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 22 条 · 规定要求核对](条文补录1401.lean#L442) · [第 23 条 · 义务](行为规范001.lean#L965) · [第 24 条 · 义务](行为规范001.lean#L969) · [第 25 条 · 义务](行为规范001.lean#L973) · [第 26 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 27 条 · 并列五项任务](条文补录1101.lean#L598) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 义务](行为规范001.lean#L977) · [第 30 条 · 普遍禁止](条文补录701.lean#L300) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 32 条 · 数量下限](条文补录101.lean#L358) · [第 33 条 · 分项义务](条文补录301.lean#L766) · [第 34 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 35 条 · 义务](行为规范001.lean#L981) · [第 36 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L985) · [第 38 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 39 条 · 制定编制主体](条文补录2201.lean#L233) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L533) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 42 条 · 禁止](行为规范001.lean#L989) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 45 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 46 条 · 义务](行为规范001.lean#L993) · [第 47 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 48 条 · 禁止行为](条文补录001.lean#L1744) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L664) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 52 条 · 及时办理](条文补录1201.lean#L546) · [53](长沙市轨道交通条例.lean#L11) · [第 54 条 · 及时办理](条文补录1201.lean#L559) · [第 55 条 · 义务](行为规范001.lean#L997) · [第 56 条 · 并列义务](条文补录401.lean#L639) · [第 57 条 · 义务](行为规范001.lean#L1001) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 59 条 · 义务](行为规范001.lean#L1005) · [第 60 条 · 普遍禁止](条文补录701.lean#L313) · [第 61 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 62 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 63 条 · 立即办理](条文补录1201.lean#L572) · [第 64 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 65 条 · 义务](行为规范001.lean#L1009) · [第 66 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 67 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 68 条 · 明示途径核对](条文补录2701.lean#L181) · [第 69 条 · 追责前提及认定核对](条文补录13701.lean#L299) · [第 70 条 · 任一情形](条文补录001.lean#L1762) · [第 71 条 · 任一情形](条文补录001.lean#L1779) · [第 72 条 · 罚款区间](条文补录001.lean#L1796) · [第 73 条 · 罚款区间](条文补录001.lean#L1809) · [第 74 条 · 罚款区间](条文补录001.lean#L1822) · [第 75 条 · 责任转致核对](条文补录3301.lean#L180) · [76](长沙市轨道交通条例.lean#L44) · [第 77 条 · 何时开始施行](条文补录14201.lean#L336) |
| [长沙市院前医疗急救管理条例](原文/长沙市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907) | 39 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [6](长沙市院前医疗急救管理条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L790) · [第 8 条 · 规定要求核对](条文补录1401.lean#L455) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 10 条 · 分项义务](条文补录301.lean#L814) · [第 11 条 · 规定要求核对](条文补录1401.lean#L468) · [第 12 条 · 条件义务](条文补录401.lean#L652) · [第 13 条 · 清单许可适用](条文补录2001.lean#L195) · [第 14 条 · 办理程度核对](条文补录2501.lean#L195) · [第 15 条 · 周期办理](条文补录1201.lean#L585) · [第 16 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [18](长沙市院前医疗急救管理条例.lean#L45) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L690) · [第 20 条 · 任一情形](条文补录001.lean#L1835) · [第 21 条 · 义务](行为规范001.lean#L1016) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 24 条 · 禁止行为](条文补录001.lean#L1851) · [第 25 条 · 义务](行为规范001.lean#L1020) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 27 条 · 鼓励事项](条文补录1501.lean#L362) · [第 28 条 · 条件义务](条文补录401.lean#L665) · [第 29 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L96) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 31 条 · 责令事项核对](条文补录2601.lean#L124) · [第 32 条 · 罚款区间](数值规则.lean#L439) · [第 33 条 · 罚款区间](条文补录001.lean#L1871) · [第 34 条 · 罚款区间](条文补录001.lean#L1884) · [第 35 条 · 任一情形](条文补录001.lean#L1897) · [第 36 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L47) · [37](长沙市院前医疗急救管理条例.lean#L78) · [38](长沙市院前医疗急救管理条例.lean#L95) · [第 39 条 · 何时开始施行](条文补录14402.lean#L56) |
| [长沙市餐饮业油烟污染防治若干规定](原文/长沙市餐饮业油烟污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L446) · [第 4 条 · 义务](行为规范001.lean#L1027) · [第 5 条 · 按项核对明列禁止](条文补录9301.lean#L233) · [6](长沙市餐饮业油烟污染防治若干规定.lean#L11) · [7](长沙市餐饮业油烟污染防治若干规定.lean#L37) · [第 8 条 · 义务](行为规范001.lean#L1031) · [第 9 条 · 罚款区间](数值规则.lean#L452) · [第 10 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 11 条 · 何时开始施行](条文补录14201.lean#L350) |
| [长沙铜官窑遗址保护条例](原文/长沙铜官窑遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 5 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 6 条 · 鼓励事项](条文补录1501.lean#L376) · [第 7 条 · 义务](行为规范001.lean#L1038) · [第 8 条 · 义务](行为规范001.lean#L1042) · [第 9 条 · 义务](行为规范001.lean#L1046) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 11 条 · 禁止](行为规范001.lean#L1050) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 13 条 · 阶段义务](条文补录501.lean#L353) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 15 条 · 义务](行为规范001.lean#L1054) · [第 16 条 · 禁止行为](条文补录001.lean#L1918) · [17](长沙铜官窑遗址保护条例.lean#L11) · [第 18 条 · 规划方案核对](条文补录1401.lean#L481) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 20 条 · 条件义务](条文补录401.lean#L678) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 22 条 · 义务](行为规范001.lean#L1058) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 24 条 · 义务](行为规范001.lean#L1062) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 27 条 · 分句条件义务](条文补录601.lean#L729) · [第 28 条 · 义务](行为规范001.lean#L1066) · [第 29 条 · 义务](行为规范001.lean#L1070) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L265) · [第 31 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 32 条 · 罚款上限](条文补录101.lean#L370) · [第 33 条 · 责令事项核对](条文补录2601.lean#L138) · [第 34 条 · 责令事项核对](条文补录2601.lean#L152) · [第 35 条 · 追责前提及认定核对](条文补录13701.lean#L317) · [第 36 条 · 何时开始施行](条文补录14201.lean#L364) |
| [岳麓山风景名胜区保护条例](原文/岳麓山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L83) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L87) · [第 9 条 · 义务](行为规范001.lean#L91) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 12 条 · 会同办理](条文补录1201.lean#L13) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L95) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 20 条 · 分项禁止](条文补录301.lean#L14) · [第 21 条 · 分项禁止](条文补录301.lean#L42) · [第 22 条 · 规划方案核对](条文补录1401.lean#L13) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 24 条 · 社会公开](条文补录1201.lean#L39) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L52) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [长沙市会展业促进条例](原文/长沙市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L61) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L102) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 8 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 9 条 · 并列三项任务](条文补录1101.lean#L39) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L114) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L118) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 并列三项任务](条文补录1101.lean#L65) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 并列三项任务](条文补录1101.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L122) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 义务](行为规范001.lean#L126) · [第 25 条 · 义务](行为规范001.lean#L130) · [第 26 条 · 禁止行为](条文补录001.lean#L31) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 28 条 · 法律法规转致](条文补录1001.lean#L52) · [29](施行日期.lean#L1) |
| [长沙市促进工程机械产业发展条例](原文/长沙市促进工程机械产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 并列原则核对](条文补录1401.lean#L52) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L156) · [第 9 条 · 支持事项](条文补录1501.lean#L12) · [第 10 条 · 支持职责核对](条文补录2801.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L160) · [第 12 条 · 并列两项任务](条文补录1101.lean#L104) · [第 13 条 · 并列三项任务](条文补录1101.lean#L117) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 17 条 · 何时开始施行](条文补录001.lean#L167) |
| [长沙市农村村民住宅建设管理条例](原文/长沙市农村村民住宅建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L178) · [第 9 条 · 义务](行为规范001.lean#L182) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L186) · [第 15 条 · 列举情形之一](条文补录301.lean#L300) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 17 条 · 日数余量](条文补录001.lean#L332) · [第 18 条 · 期限余量](数值规则.lean#L76) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L347) · [第 21 条 · 分句条件义务](条文补录601.lean#L53) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 24 条 · 义务](行为规范001.lean#L190) · [第 25 条 · 工作日数余量](条文补录001.lean#L361) · [第 26 条 · 阶段义务](条文补录501.lean#L93) · [第 27 条 · 义务](行为规范001.lean#L194) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 30 条 · 义务](行为规范001.lean#L198) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L202) · [第 33 条 · 义务](行为规范001.lean#L206) · [第 34 条 · 义务](行为规范001.lean#L210) · [第 35 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 36 条 · 义务](行为规范001.lean#L214) · [第 37 条 · 分句条件义务](条文补录601.lean#L66) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 39 条 · 任一情形](条文补录001.lean#L374) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 罚款区间](条文补录001.lean#L393) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 43 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L406) |
| [长沙市历史文化名城保护条例](原文/长沙市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L93) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L221) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 10 条 · 禁止](行为规范001.lean#L225) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 12 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 14 条 · 符合要求核对](条文补录3801.lean#L40) · [第 15 条 · 协调关系核对](条文补录2701.lean#L25) · [第 16 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 并列三项任务](条文补录1101.lean#L156) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 21 条 · 组织活动](条文补录1701.lean#L38) · [第 22 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 24 条 · 必经手续要求](条文补录3501.lean#L13) · [第 25 条 · 明示途径核对](条文补录2701.lean#L38) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 28 条 · 日数余量](条文补录001.lean#L419) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 32 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 34 条 · 支持事项](条文补录1501.lean#L68) · [第 35 条 · 分句条件义务](条文补录601.lean#L79) · [第 36 条 · 任一情形](条文补录001.lean#L432) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L448) · [第 39 条 · 罚款区间](数值规则.lean#L91) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 41 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 42 条 · 何时开始施行](条文补录14201.lean#L56) |
| [长沙市城市地下管线管理条例](原文/长沙市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L301) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L305) · [第 8 条 · 普遍禁止](条文补录701.lean#L66) · [第 9 条 · 明确事项核对](条文补录3001.lean#L25) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 11 条 · 阶段义务](条文补录501.lean#L158) · [第 12 条 · 工作日数余量](条文补录001.lean#L682) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 14 条 · 编制文件](条文补录1601.lean#L168) · [第 15 条 · 阶段义务](条文补录501.lean#L171) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 阶段义务](条文补录501.lean#L184) · [第 22 条 · 组织职责核对](条文补录2801.lean#L104) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 24 条 · 分项义务](条文补录301.lean#L422) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 26 条 · 阶段义务](条文补录501.lean#L197) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 28 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 31 条 · 义务](行为规范001.lean#L309) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 规定要求核对](条文补录1401.lean#L156) · [第 34 条 · 条件禁令分支核对](条文补录3701.lean#L138) · [第 35 条 · 条件许可行为](条文补录901.lean#L168) · [第 36 条 · 清单义务适用](条文补录2001.lean#L55) · [第 37 条 · 清单义务适用](条文补录2001.lean#L69) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L313) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 42 条 · 任一情形](条文补录001.lean#L696) · [第 43 条 · 罚款上限](条文补录101.lean#L195) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 45 条 · 罚款区间](条文补录001.lean#L715) · [第 46 条 · 罚款区间](数值规则.lean#L163) · [第 47 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 48 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L25) · [第 49 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) · [第 50 条 · 何时开始施行](条文补录14201.lean#L98) |
| [长沙市城市市容和环境卫生管理办法](原文/长沙市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L320) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L324) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L171) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L328) · [第 12 条 · 加强工作](条文补录1701.lean#L51) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 17 条 · 禁止](行为规范001.lean#L332) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 20 条 · 禁止](行为规范001.lean#L336) · [第 21 条 · 禁止](行为规范001.lean#L340) · [第 22 条 · 禁止行为](条文补录001.lean#L728) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 26 条 · 条件义务](条文补录401.lean#L197) · [第 27 条 · 分句条件义务](条文补录601.lean#L196) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 30 条 · 禁止行为](条文补录001.lean#L745) · [第 31 条 · 及时办理](条文补录1201.lean#L195) · [第 32 条 · 禁止行为](条文补录001.lean#L767) · [第 33 条 · 分项义务](条文补录301.lean#L443) · [第 34 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 36 条 · 标准规范核对](条文补录1401.lean#L169) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 39 条 · 两项禁止](条文补录601.lean#L222) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 41 条 · 罚款区间](条文补录001.lean#L786) · [第 42 条 · 罚款区间](条文补录001.lean#L799) · [第 43 条 · 罚款区间](条文补录001.lean#L812) · [第 44 条 · 罚款区间](数值规则.lean#L176) · [第 45 条 · 罚款区间](条文补录001.lean#L825) · [第 46 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 47 条 · 罚款区间](条文补录001.lean#L838) · [第 48 条 · 同版引条前件](条文补录10201.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L851) · [第 50 条 · 罚款区间](条文补录001.lean#L864) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 条件许可行为](条文补录901.lean#L181) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 54 条 · 指定主体实际经办的核对](条文补录14203.lean#L44) |
| [长沙市大围山区域生态和人文资源保护条例](原文/长沙市大围山区域生态和人文资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 6 条 · 主体许可行为](条文补录901.lean#L246) · [第 7 条 · 义务](行为规范001.lean#L439) · [第 8 条 · 逐年办理](条文补录1201.lean#L221) · [第 9 条 · 加强工作](条文补录1701.lean#L116) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L443) · [第 13 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L262) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 16 条 · 义务](行为规范001.lean#L447) · [第 17 条 · 义务](行为规范001.lean#L451) · [第 18 条 · 义务](行为规范001.lean#L455) · [第 19 条 · 义务](行为规范001.lean#L459) · [第 20 条 · 义务](行为规范001.lean#L463) · [第 21 条 · 义务](行为规范001.lean#L467) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 23 条 · 加强工作](条文补录1701.lean#L129) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 25 条 · 义务](行为规范001.lean#L471) · [第 26 条 · 义务](行为规范001.lean#L475) · [第 27 条 · 义务](行为规范001.lean#L479) · [第 28 条 · 义务](行为规范001.lean#L483) · [第 29 条 · 并列两项任务](条文补录1101.lean#L195) · [第 30 条 · 组织职责核对](条文补录2801.lean#L143) · [第 31 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 33 条 · 义务](行为规范001.lean#L487) · [第 34 条 · 义务](行为规范001.lean#L491) · [第 35 条 · 并列原则核对](条文补录1401.lean#L208) · [第 36 条 · 条件义务](条文补录401.lean#L275) · [第 37 条 · 并列三项任务](条文补录1101.lean#L208) · [第 38 条 · 可选办理方式](条文补录3101.lean#L138) · [第 39 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 40 条 · 规划方案核对](条文补录1401.lean#L221) · [第 41 条 · 普遍禁止](条文补录701.lean#L92) · [第 42 条 · 明示途径核对](条文补录2701.lean#L90) · [第 43 条 · 义务](行为规范001.lean#L495) · [第 44 条 · 禁止行为](条文补录001.lean#L1000) · [第 45 条 · 义务与禁止](条文补录601.lean#L365) · [第 46 条 · 义务](行为规范001.lean#L499) · [第 47 条 · 制定编制主体](条文补录2201.lean#L103) · [第 48 条 · 鼓励事项](条文补录1501.lean#L96) · [第 49 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 50 条 · 义务](行为规范001.lean#L503) · [第 51 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 53 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 55 条 · 何时开始施行](条文补录14201.lean#L154) |
| [长沙市居家养老服务条例](原文/长沙市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L544) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 义务](行为规范001.lean#L510) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 义务](行为规范001.lean#L514) · [第 12 条 · 条件义务](条文补录401.lean#L288) · [第 13 条 · 并列两项任务](条文补录1101.lean#L221) · [第 14 条 · 支持事项](条文补录1501.lean#L110) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 并列义务](条文补录401.lean#L301) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 义务](行为规范001.lean#L518) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 义务](行为规范001.lean#L522) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 29 条 · 义务](行为规范001.lean#L526) · [第 30 条 · 比例下限](条文补录101.lean#L271) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 33 条 · 周期办理](条文补录1201.lean#L247) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 37 条 · 会同办理](条文补录1201.lean#L260) · [第 38 条 · 义务](行为规范001.lean#L530) · [第 39 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 40 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 41 条 · 依规办理核对](条文补录3801.lean#L124) · [第 42 条 · 义务](行为规范001.lean#L534) · [第 43 条 · 并列四项任务](条文补录1101.lean#L234) · [第 44 条 · 支持事项](条文补录1501.lean#L124) · [第 45 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 46 条 · 任一情形](条文补录001.lean#L1025) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 48 条 · 何时开始施行](条文补录001.lean#L1041) |
| [长沙市征地补偿安置若干规定](原文/长沙市征地补偿安置若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 3 条 · 组织活动](条文补录1701.lean#L181) · [第 4 条 · 及时办理](条文补录1201.lean#L286) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 6 条 · 任一情形](条文补录001.lean#L1086) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 8 条 · 制定编制主体](条文补录2201.lean#L116) · [第 9 条 · 制定编制主体](条文补录2201.lean#L129) · [第 10 条 · 数量下限](条文补录101.lean#L285) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L208) · [第 13 条 · 规定要求核对](条文补录1401.lean#L234) · [第 14 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 15 条 · 何时开始施行](条文补录14201.lean#L168) |
| [长沙市慈善事业促进条例](原文/长沙市慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 法律法规转致](条文补录1001.lean#L182) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 条件许可行为](条文补录901.lean#L259) · [第 6 条 · 分句条件义务](条文补录601.lean#L404) · [第 7 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 8 条 · 并列公开核对](条文补录2301.lean#L82) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 10 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 12 条 · 依法许可事项核对](条文补录5501.lean#L54) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 14 条 · 及时办理](条文补录1201.lean#L299) · [第 15 条 · 条件许可行为](条文补录901.lean#L272) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 17 条 · 鼓励事项](条文补录1501.lean#L138) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 22 条 · 义务](行为规范001.lean#L37) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 26 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 28 条 · 何时开始施行](条文补录14201.lean#L182) |
| [长沙市文明行为促进条例](原文/长沙市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [第 6 条 · 义务](行为规范001.lean#L560) · [第 7 条 · 首项核对政策支持](条文补录17501.lean#L117) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 11 条 · 并列三项任务](条文补录1101.lean#L338) · [第 12 条 · 办理程度核对](条文补录2501.lean#L91) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 15 条 · 禁止行为](条文补录001.lean#L1104) · [第 16 条 · 禁止行为](条文补录001.lean#L1122) · [第 17 条 · 禁止行为](条文补录001.lean#L1141) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L129) · [第 20 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 22 条 · 主体权利行使](条文补录901.lean#L285) · [第 23 条 · 层级履行核对](条文补录4701.lean#L73) · [第 24 条 · 层级履行核对](条文补录4701.lean#L88) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 27 条 · 义务](行为规范001.lean#L564) · [第 28 条 · 组织开展活动](条文补录1701.lean#L194) · [第 29 条 · 制定文件](条文补录1601.lean#L350) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 31 条 · 明示途径核对](条文补录2701.lean#L103) · [第 32 条 · 同版引条前件](条文补录10201.lean#L30) · [第 33 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 34 条 · 罚款区间](数值规则.lean#L249) · [第 35 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L155) · [第 36 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L173) · [第 37 条 · 主体许可行为](条文补录901.lean#L298) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 39 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 41 条 · 何时开始施行](条文补录14201.lean#L196) |
| [长沙市档案管理若干规定](原文/长沙市档案管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L593) · [第 3 条 · 加强工作](条文补录1701.lean#L207) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 5 条 · 并列行为核对](条文补录2301.lean#L96) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 10 条 · 分句条件义务](条文补录601.lean#L430) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 12 条 · 两项禁止](条文补录601.lean#L456) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 14 条 · 并列两项任务](条文补录1101.lean#L351) · [第 15 条 · 并列三项任务](条文补录1101.lean#L364) · [第 16 条 · 何时开始施行](条文补录001.lean#L1160) |
| [长沙市殡葬管理条例](原文/长沙市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 并列三项任务](条文补录1101.lean#L377) · [第 5 条 · 村居委员会职责](条文补录701.lean#L183) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L590) · [第 9 条 · 义务](行为规范001.lean#L594) · [第 10 条 · 阶段义务](条文补录501.lean#L249) · [第 11 条 · 义务](行为规范001.lean#L598) · [第 12 条 · 义务](行为规范001.lean#L602) · [第 13 条 · 并列依据核对](条文补录2301.lean#L110) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 21 条 · 阶段义务](条文补录501.lean#L262) · [第 22 条 · 加强工作](条文补录1701.lean#L220) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 24 条 · 期限余量](数值规则.lean#L275) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 33 条 · 并列义务](条文补录401.lean#L366) · [第 34 条 · 义务](行为规范001.lean#L606) · [第 35 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 37 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L191) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 42 条 · 何时开始施行](条文补录001.lean#L1173) |
| [长沙市水资源管理条例](原文/长沙市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 8 条 · 制定编制主体](条文补录2201.lean#L142) · [第 9 条 · 阶段义务](条文补录501.lean#L275) · [第 10 条 · 并列义务](条文补录401.lean#L379) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 13 条 · 加强工作](条文补录1701.lean#L233) · [第 14 条 · 加强工作](条文补录1701.lean#L246) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 16 条 · 加强工作](条文补录1701.lean#L259) · [第 17 条 · 会同办理](条文补录1201.lean#L338) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 19 条 · 任一情形](条文补录001.lean#L1186) · [第 20 条 · 任一情形](条文补录001.lean#L1205) · [第 21 条 · 分句条件义务](条文补录601.lean#L469) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 23 条 · 并列五项任务](条文补录1101.lean#L390) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 25 条 · 层级履行核对](条文补录4701.lean#L103) · [第 26 条 · 义务](行为规范001.lean#L613) · [第 27 条 · 义务](行为规范001.lean#L617) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L232) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 30 条 · 禁止行为](条文补录001.lean#L1221) · [第 31 条 · 禁止行为](条文补录001.lean#L1239) · [第 32 条 · 禁止行为](条文补录001.lean#L1256) · [第 33 条 · 并列两项任务](条文补录1101.lean#L403) · [第 34 条 · 条件义务](条文补录401.lean#L392) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 37 条 · 组织活动](条文补录1701.lean#L272) · [第 38 条 · 条件义务](条文补录401.lean#L405) · [第 39 条 · 并列四项任务](条文补录1101.lean#L416) · [第 40 条 · 并列两项任务](条文补录1101.lean#L429) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 42 条 · 任一情形](条文补录001.lean#L1274) · [第 43 条 · 罚款区间](数值规则.lean#L291) · [第 44 条 · 责令事项核对](条文补录2601.lean#L40) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 47 条 · 何时开始施行](条文补录14201.lean#L238) |
| [长沙市湘江流域水污染防治条例](原文/长沙市湘江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 5 条 · 逐年办理](条文补录1201.lean#L364) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L428) · [第 8 条 · 条件许可行为](条文补录901.lean#L311) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 11 条 · 普遍禁止](条文补录701.lean#L196) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 13 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 14 条 · 条件禁止](条文补录401.lean#L444) · [第 15 条 · 分句条件禁止](条文补录601.lean#L508) · [第 16 条 · 可选办理依据核对](条文补录6301.lean#L42) · [第 17 条 · 公示公开要求](条文补录2401.lean#L76) · [第 18 条 · 义务](行为规范001.lean#L667) · [第 19 条 · 义务](行为规范001.lean#L671) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 21 条 · 条件禁止](条文补录401.lean#L457) · [第 22 条 · 义务](行为规范001.lean#L675) · [第 23 条 · 分句条件义务](条文补录601.lean#L521) · [第 24 条 · 标准规范核对](条文补录1401.lean#L312) · [第 25 条 · 任一情形](条文补录001.lean#L1367) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 27 条 · 并列两项任务](条文补录1101.lean#L442) · [第 28 条 · 普遍禁止](条文补录701.lean#L209) · [第 29 条 · 分句条件义务](条文补录601.lean#L534) · [第 30 条 · 报告报送要求](条文补录2401.lean#L89) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 32 条 · 条件义务](条文补录401.lean#L470) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 35 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 36 条 · 清单禁止适用](条文补录2001.lean#L181) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 38 条 · 办理管理主体](条文补录2201.lean#L155) · [第 39 条 · 明示途径核对](条文补录2701.lean#L116) · [第 40 条 · 任一情形](条文补录001.lean#L1386) · [第 41 条 · 任一情形](条文补录001.lean#L1404) · [第 42 条 · 责令事项核对](条文补录2601.lean#L54) · [第 43 条 · 罚款区间](条文补录001.lean#L1422) · [第 44 条 · 罚款区间](数值规则.lean#L317) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 46 条 · 何时开始施行](条文补录14201.lean#L266) |
| [长沙市灰汤地热资源保护条例](原文/长沙市灰汤地热资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L693) · [第 5 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范001.lean#L697) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 9 条 · 禁止](行为规范001.lean#L701) · [第 10 条 · 并列方式核对](条文补录2301.lean#L138) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 12 条 · 义务](行为规范001.lean#L705) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 15 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 17 条 · 义务](行为规范001.lean#L709) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 19 条 · 制定文件](条文补录1601.lean#L454) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 21 条 · 义务](行为规范001.lean#L713) · [第 22 条 · 义务](行为规范001.lean#L717) · [第 23 条 · 义务](行为规范001.lean#L721) · [第 24 条 · 义务](行为规范001.lean#L725) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 27 条 · 义务](行为规范001.lean#L729) · [第 28 条 · 鼓励事项](条文补录1501.lean#L180) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 31 条 · 罚款区间](数值规则.lean#L344) · [第 32 条 · 罚款区间](条文补录001.lean#L1492) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L280) |
| [长沙市燃气管理条例](原文/长沙市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 7 条 · 并列行为核对](条文补录2301.lean#L152) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L396) · [第 9 条 · 义务](行为规范001.lean#L822) · [第 10 条 · 阶段义务](条文补录501.lean#L327) · [第 11 条 · 日数余量](条文补录001.lean#L1576) · [第 12 条 · 义务与禁止](条文补录601.lean#L599) · [第 13 条 · 条件义务](条文补录401.lean#L496) · [第 14 条 · 义务](行为规范001.lean#L826) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L63) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 18 条 · 提前量](条文补录101.lean#L335) · [第 19 条 · 义务](行为规范001.lean#L830) · [第 20 条 · 如实提供](条文补录1201.lean#L416) · [第 21 条 · 分项禁止](条文补录301.lean#L626) · [第 22 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 23 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 24 条 · 禁止](行为规范001.lean#L834) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 26 条 · 条件义务](条文补录401.lean#L509) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 28 条 · 期限余量](数值规则.lean#L383) · [第 29 条 · 及时办理](条文补录1201.lean#L429) · [第 30 条 · 条件许可行为](条文补录901.lean#L337) · [第 31 条 · 义务](行为规范001.lean#L838) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 33 条 · 规定要求核对](条文补录1401.lean#L364) · [第 34 条 · 征求职责核对](条文补录2801.lean#L234) · [第 35 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 36 条 · 义务](行为规范001.lean#L842) · [第 37 条 · 禁止](行为规范001.lean#L846) · [第 38 条 · 鼓励事项](条文补录1501.lean#L208) · [第 39 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 40 条 · 义务](行为规范001.lean#L850) · [第 41 条 · 义务](行为规范001.lean#L854) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 43 条 · 分句条件义务](条文补录601.lean#L612) · [第 44 条 · 会同办理](条文补录1201.lean#L442) · [第 45 条 · 日数余量](条文补录001.lean#L1589) · [第 46 条 · 罚款上限](条文补录101.lean#L347) · [第 47 条 · 责任转致核对](条文补录3301.lean#L152) · [第 48 条 · 何时开始施行](条文补录001.lean#L1604) |
| [长沙市生活垃圾管理条例](原文/长沙市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L692) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 4 条 · 明列经办方与办理记录](条文补录15001.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 直接负责事项](条文补录801.lean#L386) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 8 条 · 制定编制主体](条文补录2201.lean#L168) · [第 9 条 · 阶段义务](条文补录501.lean#L340) · [第 10 条 · 义务](行为规范001.lean#L861) · [第 11 条 · 义务](行为规范001.lean#L865) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 14 条 · 并列两项任务](条文补录1101.lean#L520) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 16 条 · 规定要求核对](条文补录1401.lean#L377) · [第 17 条 · 禁止](行为规范001.lean#L869) · [第 18 条 · 加强工作](条文补录1701.lean#L324) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 20 条 · 依规办理核对](条文补录3801.lean#L166) · [第 21 条 · 制度运行与推行核对](条文补录14804.lean#L41) · [第 22 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 23 条 · 公示公开要求](条文补录2401.lean#L102) · [第 24 条 · 前件合读与禁止行为](条文补录15301.lean#L479) · [第 25 条 · 日数余量](条文补录001.lean#L1630) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 29 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L625) · [第 31 条 · 义务](行为规范001.lean#L873) · [第 32 条 · 条件许可行为](条文补录901.lean#L350) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 34 条 · 义务](行为规范001.lean#L877) · [第 35 条 · 义务](行为规范001.lean#L881) · [第 36 条 · 鼓励事项](条文补录1501.lean#L222) · [第 37 条 · 鼓励事项](条文补录1501.lean#L236) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 39 条 · 制定文件](条文补录1601.lean#L519) · [第 40 条 · 鼓励事项](条文补录1501.lean#L250) · [第 41 条 · 义务](行为规范001.lean#L885) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 43 条 · 义务](行为规范001.lean#L889) · [第 44 条 · 直接负责事项](条文补录801.lean#L401) · [第 45 条 · 义务](行为规范001.lean#L893) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 47 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 51 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 52 条 · 层级权限核对](条文补录4701.lean#L118) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 54 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 55 条 · 罚款区间](条文补录001.lean#L1644) · [第 56 条 · 罚款区间](条文补录001.lean#L1657) · [第 57 条 · 罚款区间](条文补录001.lean#L1670) · [第 58 条 · 任一情形](条文补录001.lean#L1683) · [第 59 条 · 罚款区间](数值规则.lean#L396) · [第 60 条 · 处理依据转引核对](条文补录13701.lean#L245) · [第 61 条 · 制定编制主体](条文补录2201.lean#L181) · [第 62 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 63 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 64 条 · 何时开始施行](条文补录14201.lean#L308) |
| [长沙市知识产权保护若干规定](原文/长沙市知识产权保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530) | 15 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 2 条 · 加强工作](条文补录1701.lean#L337) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [第 4 条 · 鼓励事项](条文补录1501.lean#L264) · [第 5 条 · 会同办理](条文补录1201.lean#L481) · [第 6 条 · 义务](行为规范001.lean#L900) · [第 7 条 · 义务](行为规范001.lean#L904) · [第 8 条 · 义务](行为规范001.lean#L908) · [第 9 条 · 条件义务](条文补录401.lean#L522) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 义务](行为规范001.lean#L912) · [第 12 条 · 鼓励事项](条文补录1501.lean#L292) · [第 13 条 · 加强工作](条文补录1701.lean#L350) · [第 14 条 · 期限余量](数值规则.lean#L409) · [第 15 条 · 何时开始施行](条文补录001.lean#L1699) |
| [长沙市自动驾驶汽车发展条例](原文/长沙市自动驾驶汽车发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L709) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L919) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 并列两项任务](条文补录1101.lean#L533) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 9 条 · 义务](行为规范001.lean#L923) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 鼓励事项](条文补录1501.lean#L320) · [第 17 条 · 并列两项任务](条文补录1101.lean#L546) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 19 条 · 义务](行为规范001.lean#L927) · [第 20 条 · 并列义务](条文补录401.lean#L535) · [第 21 条 · 规定要求核对](条文补录1401.lean#L390) · [第 22 条 · 并列行为核对](条文补录2301.lean#L166) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 机构身份与应办事项记录](条文补录14805.lean#L28) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 26 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 27 条 · 并列三项任务](条文补录1101.lean#L559) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 30 条 · 分项义务](条文补录301.lean#L726) · [第 31 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 32 条 · 立即办理](条文补录1201.lean#L494) · [第 33 条 · 鼓励事项](条文补录1501.lean#L334) · [第 34 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 35 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 36 条 · 何时开始施行](条文补录001.lean#L1712) |
| [长沙市蔬菜基地管理条例](原文/长沙市蔬菜基地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 加强工作](条文补录1701.lean#L363) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 5 条 · 并列原则核对](条文补录1401.lean#L403) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 会同办理](条文补录1201.lean#L507) · [第 8 条 · 义务](行为规范001.lean#L934) · [第 9 条 · 禁止行为](条文补录001.lean#L1725) · [第 10 条 · 义务](行为规范001.lean#L938) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 分句条件义务](条文补录601.lean#L638) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 15 条 · 普遍禁止](条文补录701.lean#L287) · [第 16 条 · 列举情形之一](条文补录301.lean#L745) · [第 17 条 · 条件义务](条文补录401.lean#L561) · [第 18 条 · 义务](行为规范001.lean#L942) · [第 19 条 · 层级履行核对](条文补录4701.lean#L133) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 21 条 · 义务](行为规范001.lean#L946) · [第 22 条 · 并列三项任务](条文补录1101.lean#L572) · [第 23 条 · 义务](行为规范001.lean#L950) · [第 24 条 · 并列四项任务](条文补录1101.lean#L585) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 28 条 · 限期指令核对](条文补录2601.lean#L96) · [第 29 条 · 限期指令核对](条文补录2601.lean#L110) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 31 条 · 何时开始施行](条文补录14201.lean#L322) |
| [长沙市行政执法监督条例](原文/长沙市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 层级职责核对](条文补录4701.lean#L148) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 7 条 · 如实提供](条文补录1201.lean#L520) · [第 8 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L148) · [第 9 条 · 条件义务](条文补录401.lean#L574) · [第 10 条 · 期限余量](数值规则.lean#L424) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 12 条 · 分句条件义务](条文补录601.lean#L651) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 15 条 · 督促职责核对](条文补录2801.lean#L247) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 18 条 · 指定事件之后的办理记录](条文补录14202.lean#L42) |
| [长沙市房屋安全管理条例](原文/长沙市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820739d6212) | 待核 | [原文第 29 行](原文/长沙市房屋安全管理条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L8) |
| [长沙高新技术产业开发区条例](原文/长沙高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827d0126a97) | 待核 | [原文第 139 行](原文/长沙高新技术产业开发区条例.md?plain=1#L139) · [节选 · 行为要求](条文节选.lean#L28) |
