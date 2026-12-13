# 阳江市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 434 / 434 个可计条号，其中 422 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阳江市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144)

索引公布日 2024-08-01，施行日 2024-09-01。

> 第三条　本市主动融入粤港澳大湾区建设，加强与粤港澳大湾区相关城市的交流合作，推动市场规则衔接和政务服务协作，更好承接大湾区辐射、打造西海岸重要支点，优化开放合作环境。发挥广东自由贸易试验区联动发展区和中国（阳江）跨境电子商务综合试验区等作用。

[第 3 条 · 融入粤港澳大湾区的合作事项 · 查看 Lean 形式化](阳江市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 融入粤港澳大湾区的合作事项。加强与大湾区相关城市交流合作，推进市场规则衔接和政务服务协作。 -/
def cooperationMeasuresCovered (cityExchange ruleAlignment serviceCooperation : Bool) : Bool :=
  cityExchange && ruleAlignment && serviceCooperation

theorem cooperation_needs_rule_alignment (exchange serviceCooperation : Bool) :
    cooperationMeasuresCovered exchange false serviceCooperation = false := by
  cases exchange <;> cases serviceCooperation <;> decide

example : cooperationMeasuresCovered true true true = true := by decide
example : cooperationMeasuresCovered false true true = false := by decide
```

</details>

> 第二十条　创新智慧政务服务方式，依托全市一体化政务服务平台，推动政务服务从网上可办向全程网办、好办易办转变。
> 实行同一政务服务事项受理条件、服务对象、办理流程、申请材料、法定办结时限、办理结果等要素在全市范围内统一，实现同一政务服务事项无差别受理、同标准办理。
> 对关联性强、办理量大、办理时间相对集中的需要多部门或者跨层级办理的事项，采取申请表单多表合一、线上一网申请、材料一次提交的方式，实现集成办理。

[第 20 条 · 第三款集成办理对象 · 查看 Lean 形式化](阳江市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款集成办理对象。事项关联性强、办理量大、办理时间相对集中并需多部门或跨层级办理时，采取集成办理。 -/
def integratedProcessingApplies (related largeVolume concentrated multipleDepartments crossLevel : Bool) :
    Bool :=
  related && largeVolume && concentrated && (multipleDepartments || crossLevel)

theorem cross_level_integrates :
    integratedProcessingApplies true true true false true = true := by decide

example : integratedProcessingApplies true true true true false = true := by decide
example : integratedProcessingApplies true true false true true = false := by decide
```

</details>

> 第三十条　市、县（市、区）人民政府及有关部门应当按照鼓励创新原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，依法建立统一的市场管理容错机制，留足行业发展空间，引导健康规范发展。坚持处罚与教育相结合，鼓励行政机关建立与企业和群众常态化沟通机制。
> 市人民政府应当建立市场主体轻微违法违规经营行为免予行政处罚和行政强制清单，对违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚；对违法行为情节轻微或者社会危害较小的，可以不实施行政强制。对违法行为依法需要采取行政强制措施或者给予行政处罚的，应当与违法行为的事实、性质、情节以及社会危害程度相当。

[第 30 条 · 第二款轻微违法不予处罚 · 查看 Lean 形式化](阳江市优化营商环境条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款轻微违法不予处罚。违法行为轻微、及时改正、未造成危害后果三项齐备时，适用本款不予行政处罚规则。 -/
def minorViolationNonPenaltyApplies (minor correctedInTime harmfulConsequence : Bool) : Bool :=
  minor && correctedInTime && !harmfulConsequence

theorem harm_blocks_this_exemption (minor correctedInTime : Bool) :
    minorViolationNonPenaltyApplies minor correctedInTime true = false := by
  cases minor <;> cases correctedInTime <;> decide

example : minorViolationNonPenaltyApplies true true false = true := by decide
example : minorViolationNonPenaltyApplies true false false = false := by decide
```

</details>

### [阳江市公园绿地管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37)

索引公布日 2026-03-31，施行日 2026-03-31。

> 第十七条　公园绿地管理机构应当按照以下规定设置各类标识标志：
> （一）公园绿地入口处明显位置应当设置公园绿地范围图、游园示意图、公园绿地简介、开放时间、游园须知以及公园绿地管理机构名称和服务监督电话；
> （二）主要路口应当设置导向标识；
> （三）展室入口处应当设置简介；
> （四）对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌；
> （五）禁止游泳区、防火区、禁烟区、高压变电区、禁止动物入内区等应当设置明显的禁止标识；
> （六）公园绿地应当在显著位置设置疏散路线、消防设施示意图和消防安全警示标识。

[第 17 条 · 第一项入口标识 · 查看 Lean 形式化](阳江市公园绿地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项入口标识。入口明显位置应同时提供范围图、游园示意图、简介、开放时间、游园须知、管理机构名称及服务监督电话。 -/
def entranceSignComplete (visible map visitorMap intro hours rules manager phone : Bool) : Bool :=
  visible && map && visitorMap && intro && hours && rules && manager && phone

theorem openingHoursRequired (visible map visitorMap intro rules manager phone : Bool) :
    entranceSignComplete visible map visitorMap intro false rules manager phone = false := by
  simp [entranceSignComplete]

example : entranceSignComplete true true true true true true true true = true := by decide
example : entranceSignComplete true true true true true true true false = false := by decide
```

</details>

> 第二十三条　除下列车辆外，未经公园绿地管理机构准许的车辆不得进入公园绿地停车场以外的区域：
> （一）老、幼、病、残者专用的非机动车；
> （二）公园绿地内专用观光车辆；
> （三）公园绿地内施工、养护管理等作业车辆；
> （四）执行公务的公安、消防、救护、抢险等车辆。
> 设有自行车道的公园绿地，未安装动力驱动装置的自行车可以进入。
> 准许进入公园绿地的车辆应当按照公园绿地管理机构规定的路线和速度行驶，在指定的地点停放，但执行紧急任务的公务车辆除外。

[第 23 条 · 第一、二款进入停车场以外区域 · 查看 Lean 形式化](阳江市公园绿地管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款进入停车场以外区域。经管理机构准许、属于法定例外，或在设有自行车道的公园绿地骑用无动力自行车，均可依所列条件进入。 -/
def outsideParkingAllowed (permission listedException bicycleLane unpoweredBicycle : Bool) : Bool :=
  permission || listedException || (bicycleLane && unpoweredBicycle)

theorem bicycleLaneRequiredForBicycleException :
    outsideParkingAllowed false false false true = false := rfl

example : outsideParkingAllowed false false true true = true := by decide
example : outsideParkingAllowed false false true false = false := by decide
```

</details>

### [阳江市农村生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d)

索引公布日 2022-08-01，施行日 2022-10-01。

> 第三条　农村生活垃圾管理遵循政府主导、城乡统筹、属地管理、公众参与、因地制宜、简便易行、分类处理的原则，促进农村生活垃圾减量化、资源化、无害化。

[第 3 条 · 农村生活垃圾管理原则 · 查看 Lean 形式化](阳江市农村生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾管理原则。管理应落实政府主导、城乡统筹、属地管理、公众参与、因地制宜、简便易行、分类处理七项原则。 -/
def wastePrinciplesCovered
    (government integration localAuthority participation adaptation ease sorting : Bool) : Bool :=
  government && integration && localAuthority && participation && adaptation && ease && sorting

theorem public_participation_required (participation : Bool) :
    wastePrinciplesCovered true true true participation true true true = participation := by
  cases participation <;> decide

example : wastePrinciplesCovered true true true true true true true = true := by decide
example : wastePrinciplesCovered true true true true false true true = false := by decide
```

</details>

> 第八条　本市农村生活垃圾按照以下标准分类:
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
> （三）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品及电池等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
> 农村生活垃圾的具体分类标准，可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整。

[第 8 条 · 其他垃圾的排除条件 · 查看 Lean 形式化](阳江市农村生活垃圾管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾的排除条件。生活垃圾只有在不属于可回收物、厨余垃圾或有害垃圾时才属于其他垃圾。 -/
def otherWaste (household recyclable kitchen hazardous : Bool) : Bool :=
  household && !(recyclable || kitchen || hazardous)

theorem kitchen_waste_excludes_other (household recyclable hazardous : Bool) :
    otherWaste household recyclable true hazardous = false := by
  cases household <;> cases recyclable <;> cases hazardous <;> decide

example : otherWaste true false false false = true := by decide
example : otherWaste true false false true = false := by decide
```

</details>

> 第十七条　农村生活垃圾处置单位应当执行行业规范和操作规范，并遵守下列规定:
> （一） 保持生活垃圾处置设施、设备正常运行，严格按照工程技术规范、操作规程、污染控制标准处置生活垃圾以及处置过程中产生的废水、废气、废渣等；
> （二）按照技术标准分类处置农村生活垃圾，不得将已分类的生活垃圾混合处置;
> （三）对废水、废气、废渣等进行处理，造成土壤污染的，按照规定进行土壤污染风险管控和修复。

[第 17 条 · 第二项按类处置 · 查看 Lean 形式化](阳江市农村生活垃圾管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项按类处置。处置单位须依技术标准分类处置，不得将已经分类的生活垃圾混合处置。 -/
def disposalSortingComplies (standardMet presorted mixed : Bool) : Bool :=
  standardMet && !(presorted && mixed)

theorem sorted_waste_mixing_fails (standardMet : Bool) :
    disposalSortingComplies standardMet true true = false := by cases standardMet <;> decide

example : disposalSortingComplies true true false = true := by decide
example : disposalSortingComplies false true false = false := by decide
```

</details>

> 第二十三条　违反本条例第十三条第一款、第二款规定的，依照《中华人民共和国固体废物污染环境防治法》《中华人民共和国水污染防治法》《中华人民共和国动物防疫法》《医疗废物管理条例》《广东省城乡生活垃圾管理条例》等法律、法规有关规定处理。

[第 23 条 · 处理依据的转致 · 查看 Lean 形式化](阳江市农村生活垃圾管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理依据的转致。违反第十三条第一款或第二款时，依有关法律法规规定处理 -/
def appliesExternalHandlingRules (violatesFirst violatesSecond : Bool) : Bool :=
  violatesFirst || violatesSecond

theorem secondParagraphTriggersReferral (violatesFirst : Bool) :
    appliesExternalHandlingRules violatesFirst true = true := by
  cases violatesFirst <;> decide

example : appliesExternalHandlingRules true false = true := by decide
example : appliesExternalHandlingRules false false = false := by decide
```

</details>

### [阳江市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd)

按索引 2024-12-18 公布版本，2024-12-18 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](阳江市制定地方性法规条例.lean#L13)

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

### [阳江市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3)

索引公布日 2025-06-06，施行日 2025-08-01。

> 第三条　城市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物、小型废弃家电等；
> （二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和家庭产生的小型树枝、花草、落叶等；
> （三）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括电池、灯管、家用化学品、医药用品、油漆、杀虫剂等；
> （四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾外的生活垃圾。
> 生活垃圾的具体分类标准可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整。

[第 3 条 · 第一款第四项 · 查看 Lean 形式化](阳江市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第四项。前三类均不适用的生活垃圾归入其他垃圾。 -/
def otherWaste (recyclable kitchen hazardous : Bool) : Bool :=
  !(recyclable || kitchen || hazardous)

theorem recyclableExcludesOther (kitchen hazardous : Bool) :
    otherWaste true kitchen hazardous = false := rfl

example : otherWaste false false false = true := by decide
example : otherWaste false true false = false := by decide
```

</details>

> 第十七条　已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理。禁止垃圾分类投放后混合收集、运输和处理。
> 从事城市生活垃圾收集、运输和处理的单位除遵守《广东省城乡生活垃圾管理条例》的规定以外，还应当遵守以下规定：
> （一）按照规定具备相应的资质，制定安全管理制度；
> （二）配备使用符合标准的城市生活垃圾运输车辆，在车身清晰标示投诉电话及所载生活垃圾的类别；配备符合规定的专门作业人员，保障运输车辆安全作业；
> （三）城市生活垃圾分类运输时间应当避让道路交通高峰时段，减少对市民生活的影响；
> （四）从事餐厨垃圾的收集、运输和处理的单位实行联单管理制度，餐厨垃圾收集、运输单位在收集、运输过程中应当携带联单，餐厨垃圾产生、收集、运输、处理单位应当核对联单载明事项，确保联单内容与餐厨垃圾的实际情况相符；
> （五）城市生活垃圾处理单位发现交付处理的城市生活垃圾不符合分类标准的，应当向城市环境卫生主管部门报告，由城市环境卫生主管部门及时处理；
> （六）从事可回收物、厨余垃圾、其他垃圾处理的单位发现接收的垃圾有数量较大的有害垃圾的，应当及时向城市环境卫生主管部门报告。城市环境卫生主管部门应当调查有害垃圾的来源，并会同生态环境主管部门处置；
> （七）法律、法规规定的其他要求。

[第 17 条 · 第二款第四项 · 查看 Lean 形式化](阳江市城市生活垃圾分类管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第四项。餐厨垃圾收集、运输两个环节均须携带联单。 -/
def carriesRequiredManifests (collection transport : Bool) : Bool :=
  collection && transport

theorem transportManifestRequired (collection : Bool) :
    carriesRequiredManifests collection false = false := by
  cases collection <;> decide

example : carriesRequiredManifests true true = true := by decide
example : carriesRequiredManifests false true = false := by decide
```

</details>

### [阳江市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8)

索引公布日 2022-02-18，施行日 2022-05-01。

> 第二十条　运输砂石、渣土、水泥、泥浆、瓷泥、煤炭、垃圾等散装、流体物料的车辆，应当密闭运输，配备卫星定位装置，在除泥、冲洗干净后方可驶出作业场所，按照规定的时间和路线行驶。

[第 20 条 · 运输所列散装或流体物料的车辆 · 查看 Lean 形式化](阳江市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输所列散装或流体物料的车辆。车辆应密闭运输、配备卫星定位装置，在除泥且冲洗干净后驶出作业场所，并按规定时间和路线行驶。 -/
def bulkTransportComplies (sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute : Bool) : Bool :=
  sealed && satellitePositioning && (mudRemoved && washedClean) && permittedTime && permittedRoute

theorem bulkTransport_requiresDepartureCleaning
    (sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute : Bool)
    (h : bulkTransportComplies sealed satellitePositioning mudRemoved washedClean permittedTime permittedRoute = true) :
    mudRemoved = true ∧ washedClean = true := by
  simp [bulkTransportComplies, Bool.and_eq_true] at h
  exact ⟨h.1.1.2.1, h.1.1.2.2⟩

example : bulkTransportComplies true true true true true true = true := by decide
example : bulkTransportComplies true true true false true true = false := by decide
example : bulkTransportComplies true true true true true false = false := by decide
```

</details>

### [阳江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e)

索引公布日 2023-02-24，施行日 2023-05-01。

> 第十一条　在维护公共场所安全与秩序方面，自觉遵守下列行为规范：
> （一）衣着得体，礼貌待人，文明用语，不得大声喧哗，控制手机、电脑等电子产品的外放音量，避免干扰他人；
> （二）遵守公共秩序，服从公共场所经营管理单位及相关行政主管部门的引导与安排，等候服务依次排队，礼让老、弱、病、残、孕和抱婴者；
> （三）开展歌舞、健身、集会、网络直播等活动时，应当遵守环境噪音管理规定，合理选择场地、时间，控制音量；
> （四）爱护公共设施，不得侵占、损坏或者以不恰当方式使用公共设施，保持人行道、盲道、消防通道、无障碍坡道和其他公共通道畅通无阻；
> （五）操控无人机等智能设备设施应当遵守相关规定，不得危害公共安全，不得损害他人的人身、财产等合法权益；
> （六）不得从建筑物、构筑物、车辆等向外抛掷物品；
> （七）友善对待他人，为他人提供力所能及的帮助，为不懂使用电子设备配合公共场所管理的老人等提供协助；
> （八）其他公共场所文明行为规范。

[第 11 条 · 第三项群体活动噪声管理 · 查看 Lean 形式化](阳江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项群体活动噪声管理。公共场所相关活动要遵守噪声规定、合理选址择时、控制音量。 -/
def publicActivityComplies (noiseRules venue time volume : Bool) : Bool :=
  noiseRules && venue && time && volume

theorem activity_noise_rules (rules : Bool) :
    publicActivityComplies rules true true true = rules := by cases rules <;> decide

example : publicActivityComplies true true true true = true := by decide
example : publicActivityComplies true true false true = false := by decide
```

</details>

> 第十二条　在维护公共环境卫生方面，自觉遵守下列行为规范：
> （一）爱护市容环境，维护公共场所干净整洁，不得乱张贴、涂写、刻画、喷涂及挂置宣传物品；
> （二）不乱丢纸屑、果皮、烟头等废弃物，不随地吐痰、便溺；
> （三）不得在禁止吸烟的场所（区域）吸烟，在非禁止吸烟场所（区域）吸烟时注意避开他人；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻；患有或者疑似患有呼吸道传染性疾病，应当采取佩戴口罩等措施防止传染他人；
> （五）患有传染性疾病时，应当采取必要有效措施防止疾病传播，尽快就医，自觉遵守有关公共卫生防疫的规定，接受有关部门和机构的监督管理；
> （六）不得在城市市区内使用未经无害化处理的粪便肥料；
> （七）不得在城市市区内违规饲养家禽家畜；
> （八）维护公共厕所清洁卫生，不得占用无障碍卫生间、母婴室；
> （九）餐饮服务单位不乱排厨余污水，确保雨污分流；
> （十）其他公共卫生文明行为规范。

[第 12 条 · 第三项吸烟行为规范 · 查看 Lean 形式化](阳江市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项吸烟行为规范。禁烟区域不能吸烟，其他区域吸烟须注意避开他人。 -/
def smokingConductComplies (smoking banned avoidsOthers : Bool) : Bool :=
  !smoking || (!banned && avoidsOthers)

theorem smoking_ban_controls (avoidsOthers : Bool) :
    smokingConductComplies true true avoidsOthers = false := by cases avoidsOthers <;> decide

example : smokingConductComplies true false true = true := by decide
example : smokingConductComplies true false false = false := by decide
```

</details>

> 第十六条　在维护医疗秩序方面，自觉遵守下列行为规范：
> （一）遵守医疗机构有关诊疗、检查的规定，听从工作人员指引，保持诊疗场所整洁和安静，不随意丢弃医疗废弃物；
> （二）通过合法途径处理医疗纠纷，不得在诊疗场所聚众滋事，不得侮辱、谩骂、威胁医务人员，不得危害医务人员人身安全；
> （三）医疗机构应当优化服务流程，对危重急诊患者遵循"先救治，后收费"的原则实施救治，不得拒绝、推诿或者拖延；
> （四）医务人员应当遵守行业规范，恪守医德，保障患者的知情权、同意权和隐私权，维护患者合法权益；
> （五）其他医疗文明行为规范。

[第 16 条 · 第二项医疗纠纷处理途径 · 查看 Lean 形式化](阳江市文明行为促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项医疗纠纷处理途径。处理医疗纠纷应通过合法途径，且不得在诊疗场所聚众滋事。 -/
def disputeConductComplies (lawfulChannel disturbanceAtFacility : Bool) : Bool :=
  lawfulChannel && !disturbanceAtFacility

theorem lawful_dispute_channel_insufficient :
    disputeConductComplies true true = false := by decide

example : disputeConductComplies true false = true := by decide
example : disputeConductComplies false false = false := by decide
```

</details>

> 第二十四条　在文明用餐方面，倡导下列文明行为：
> （一）爱惜粮食，节约用餐，践行"光盘行动"，剩食打包；
> （二）推行分餐制，使用公筷公勺；
> （三）不过度饮酒，不强行劝酒，不强迫他人饮酒；
> （四）其他文明用餐行为。

[第 24 条 · 文明用餐倡导的四类行为 · 查看 Lean 形式化](阳江市文明行为促进条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明用餐倡导的四类行为。倡导爱惜粮食、节约用餐、光盘行动、剩食打包、分餐、使用公筷公勺、节制饮酒、不强行劝酒、不强迫他人饮酒，以及其他文明用餐行为 -/
inductive DiningPractice where
  | valueFood | dineEconomically | clearPlate | packLeftovers
  | serveSeparately | useServingChopsticks | useServingSpoons
  | avoidExcessiveDrinking | refrainFromForcefulUrging | refrainFromCoercion
  | other (civilized : Bool)

def encouragesDiningPractice (duringDining : Bool) : DiningPractice → Bool
  | .valueFood | .dineEconomically | .clearPlate | .packLeftovers
  | .serveSeparately | .useServingChopsticks | .useServingSpoons
  | .avoidExcessiveDrinking | .refrainFromForcefulUrging | .refrainFromCoercion =>
      duringDining
  | .other civilized => duringDining && civilized

theorem packingLeftoversEncouraged :
    encouragesDiningPractice true .packLeftovers = true := by decide

example : encouragesDiningPractice true .useServingSpoons = true := by decide
example : encouragesDiningPractice true (.other false) = false := by decide
example : encouragesDiningPractice false .packLeftovers = false := by decide
```

</details>

### [阳江市水产养殖尾水污染防治规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b)

索引公布日 2025-01-23，施行日 2025-03-01。

> 第八条　水产养殖生产者应当合理使用水产养殖用兽药、饲料、饵料、添加剂等水产养殖投入品，并做好使用记录，不得使用含有毒有害物质的水产养殖用兽药、饲料、饵料、添加剂等，从源头防止水产养殖尾水污染。
> 县级以上人民政府渔业主管部门应当加强水产养殖投入品监督管理。将水环境改良剂等制品依法纳入管理，加强水产养殖用药指导，严格落实兽药安全使用管理规定、兽用处方药管理制度以及饲料使用管理制度，加强对水产养殖投入品使用的执法检查。
> 县级以上人民政府渔业主管部门应当推广疫苗免疫、生态防控措施，推进水产养殖用兽药减量。

[第 8 条 · 第一款投入品使用记录义务 · 查看 Lean 形式化](阳江市水产养殖尾水污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款投入品使用记录义务。生产者使用养殖投入品时须做好使用记录。 -/
def inputRecordRequirement (used documented : Bool) : Bool :=
  !used || documented

theorem undocumentedUseFails : inputRecordRequirement true false = false := by decide

example : inputRecordRequirement true true = true := by decide
example : inputRecordRequirement true false = false := by decide
```

</details>

> 第二十六条　符合条件的镇人民政府、街道办事处可以依照《中华人民共和国行政处罚法》和省人民政府的决定，行使本法规规定的由县级人民政府部门行使的行政处罚权。

[第 26 条 · 行政处罚权下放 · 查看 Lean 形式化](阳江市水产养殖尾水污染防治规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权下放。符合条件的镇政府或街道办须依行政处罚法和省政府决定行使所涉县级行政处罚权。 -/
def delegatedPenaltyPower (townOrStreet eligible lawBasis provincialBasis : Bool) : Bool :=
  townOrStreet && eligible && lawBasis && provincialBasis

theorem provincialDecisionRequired (townOrStreet eligible lawBasis : Bool) :
    delegatedPenaltyPower townOrStreet eligible lawBasis false = false := by
  cases townOrStreet <;> cases eligible <;> cases lawBasis <;> decide

example : delegatedPenaltyPower true true true true = true := by decide
example : delegatedPenaltyPower true false true true = false := by decide
```

</details>

### [阳江市漠阳江流域水质保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946)

索引公布日 2018-11-30，施行日 2018-12-30。

> 第四条　漠阳江流域内各级人民政府承担属地管理责任，实行流域管理和区域行政管理相结合的管理体制。全面实行市、县、镇、村四级河（湖）长制，各级河（湖）长是所辖河湖保护的直接责任人，负责组织领导所辖河湖的管理和保护工作。
> 县级以上人民政府生态环境主管部门对本行政区域内漠阳江流域水质保护工作实行统一监督管理。
> 县级以上人民政府水、林业、农业农村、卫生健康、自然资源、财政、市场监管、发展改革、经济和信息化、住房和城乡建设、交通、城市管理、海洋渔业、海事、港务、公安等主管部门在各自职责范围内，做好漠阳江流域水质保护工作。

[第 4 条 · 生态环境主管部门的统一监督管理 · 查看 Lean 形式化](阳江市漠阳江流域水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境主管部门的统一监督管理。县级以上政府生态环境主管部门对本行政区域内漠阳江流域水质保护实行统一监督管理。 -/
def unifiedWaterSupervisionApplies (atLeastCounty environmentDepartment inLocalBasin : Bool) :
    Bool :=
  atLeastCounty && environmentDepartment && inLocalBasin

theorem unified_supervision_requires_environment_authority (level localBasin : Bool) :
    unifiedWaterSupervisionApplies level false localBasin = false := by
  cases level <;> cases localBasin <;> decide

example : unifiedWaterSupervisionApplies true true true = true := by decide
example : unifiedWaterSupervisionApplies true true false = false := by decide
```

</details>

> 第十七条　漠阳江流域内禁止利用渗井、渗坑、裂隙和溶洞排放或者倾倒、输送、存贮含有毒有害污染物的废水、含病原体的污水和其他废弃物，禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮上述物质。

[第 17 条 · 仅其他废弃物的流域内禁令 · 查看 Lean 形式化](阳江市漠阳江流域水质保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅其他废弃物的流域内禁令。在流域内使用前句所列设施排放、倾倒、输送或者存贮其他废弃物，或者利用缺乏防渗漏措施的沟渠、坑塘等输送或者存贮其他废弃物，适用本条禁令 -/
inductive WasteAction where
  | discharge | dump | transport | store

def otherWasteProhibited (inBasin usesListedFacility usesUnprotectedChannelOrPond : Bool)
    (action : WasteAction) : Bool :=
  inBasin &&
    (usesListedFacility ||
      (usesUnprotectedChannelOrPond &&
        match action with
        | .transport | .store => true
        | .discharge | .dump => false))

theorem storageInUnprotectedFacilityProhibited (listed : Bool) :
    otherWasteProhibited true listed true .store = true := by
  cases listed <;> decide

example : otherWasteProhibited true true false .dump = true := by decide
example : otherWasteProhibited true false true .dump = false := by decide
example : otherWasteProhibited false true true .store = false := by decide
```

</details>

> 第二十四条　畜禽养殖场、养殖小区应当实施雨污分流，将污水纳入集中处理的污水管网系统，配套建设污染防治设施和综合利用设施，并保证正常运转。畜禽养殖场、养殖小区应当对养殖废弃物进行无害化处理，排放污染物不得超过国家和省规定的畜禽养殖业污染排放标准。
> 畜禽养殖场、养殖小区或村（居）民从事畜禽养殖活动，应当对粪便、废水等养殖废弃物进行无害化处理或者综合利用。对染疫畜禽尸体和病害畜禽养殖废弃物的处理应当按照有关法律、法规和部门规章的规定，进行深埋、化制、焚烧等无害化处理。

[第 24 条 · 首款养殖场和养殖小区设施义务 · 查看 Lean 形式化](阳江市漠阳江流域水质保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款养殖场和养殖小区设施义务。养殖场与养殖小区均须雨污分流、接入集中处理污水管网，并配套建设、正常运行污染防治和综合利用设施。 -/
def farmFacilitiesComply (farm farmingZone separated connected control reuse operating : Bool) :
    Bool :=
  !(farm || farmingZone) || (separated && connected && control && reuse && operating)

theorem facilities_must_operate (farmingZone : Bool) :
    farmFacilitiesComply true farmingZone true true true true false = false := by
  cases farmingZone <;> decide

example : farmFacilitiesComply false true true true true true true = true := by decide
example : farmFacilitiesComply false true true false true true true = false := by decide
```

</details>

> 第二十五条　漠阳江流域内推广无公害水产养殖、生态养殖、循环水养殖等，减少水产养殖业污染。
> 禁止在水产养殖中使用以下渔药：
> （一）高毒、高残留或具有致癌、致畸、致突变等毒性的渔药；
> （二）对水域环境有严重破坏而又难以修复的渔药；
> （三）其他法律法规禁用的渔药。

[第 25 条 · 第一款流域内推广养殖方式 · 查看 Lean 形式化](阳江市漠阳江流域水质保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款流域内推广养殖方式。流域内推广无公害水产养殖、生态养殖、循环水养殖等，本模型仅列明文列举三类。 -/
def listedAquaculturePromotionApplies (inBasin nonPolluting ecological recirculating : Bool) :
    Bool :=
  inBasin && (nonPolluting || ecological || recirculating)

theorem recirculation_outside_basin :
    listedAquaculturePromotionApplies false false false true = false := by decide

example : listedAquaculturePromotionApplies true false false true = true := by decide
example : listedAquaculturePromotionApplies true false false false = false := by decide
```

</details>

### [阳江市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43)

索引公布日 2025-10-28，施行日 2025-12-01。

> 第十三条　生态环境主管部门根据畜禽养殖场、养殖专业户、养殖散户污染物产生量、排放量、对环境的影响程度等因素，按照《固定污染源排污许可分类管理名录》实行排污许可重点管理和登记管理。
> 对设有污水排放口的畜禽养殖场实行排污许可重点管理。对无污水排放口的畜禽养殖场，设有污水排放口的养殖专业户、养殖散户，实行排污登记管理。

[第 13 条 · 第二款所列排污管理类型 · 查看 Lean 形式化](阳江市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列排污管理类型。有排放口的养殖场实行重点管理，无排放口的养殖场及有排放口的专业户或散户实行登记管理。 -/
inductive PermitManagement where
  | priority
  | registration
  deriving DecidableEq

def listedManagement (farm outlet : Bool) : Option PermitManagement :=
  match farm, outlet with
  | true, true => some .priority
  | true, false | false, true => some .registration
  | false, false => none

theorem farmOutletNeedsPriority : listedManagement true true = some .priority := rfl

example : listedManagement false true = some .registration := by decide
example : listedManagement true false ≠ some .priority := by decide
```

</details>

> 第十六条　畜禽养殖场、养殖专业户和养殖散户应当及时对畜禽食物残渣、粪便、污水等日常废弃物进行收集、贮存、清运和无害化处理，并符合环境保护、动物防疫的相关技术要求。

[第 16 条 · 日常废弃物管理环节 · 查看 Lean 形式化](阳江市畜禽养殖污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常废弃物管理环节。收集、贮存、清运、无害化处理均应及时完成。 -/
def timelyWasteManagement (collection storage removal treatment : Bool) : Bool :=
  collection && storage && removal && treatment

theorem timelyRemovalRequired (collection storage treatment : Bool) :
    timelyWasteManagement collection storage false treatment = false := by
  cases collection <;> cases storage <;> cases treatment <;> decide

example : timelyWasteManagement true true true true = true := by decide
example : timelyWasteManagement true false true true = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府建立病死畜禽和病害畜禽产品无害化处理运行机制，加强监管，推动建设无害化处理场。农业农村主管部门负责对病死畜禽和病害畜禽产品无害化处理工作的指导和监督管理。
> 畜禽养殖场、养殖专业户和养殖散户应当按照国家有关规定对染疫畜禽及其排泄物、染疫畜禽产品，运载工具中的畜禽排泄物以及垫料、包装物、容器等被污染的物品进行处理，不得随意处置。
> 畜禽养殖场、养殖专业户和养殖散户应当按照国家有关规定做好病死畜禽、病害畜禽产品的无害化处理，或者委托畜禽和畜禽产品无害化处理场所处理，不得随意弃置病死畜禽和病害畜禽产品。
> 在江河、湖泊、水库等水域发现的畜禽尸体，由所在地县级人民政府组织收集、处理并溯源；在陆域公共场所发现的畜禽尸体，由所在地镇人民政府、街道办事处组织收集、处理并溯源。

[第 17 条 · 第四款属地组织职责 · 查看 Lean 形式化](阳江市畜禽养殖污染防治条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款属地组织职责。水域发现归所在地县级政府组织，陆域公共场所发现归所在地镇政府或街道办组织。 -/
inductive DiscoverySite where
  | waters
  | publicLand

inductive OrganizingAuthority where
  | county
  | townOrStreet
  deriving DecidableEq

def organizingAuthority : DiscoverySite → OrganizingAuthority
  | .waters => .county
  | .publicLand => .townOrStreet

theorem waterAssignedToCounty : organizingAuthority .waters = .county := rfl

example : organizingAuthority .publicLand = .townOrStreet := by decide
example : organizingAuthority .waters ≠ .townOrStreet := by decide
```

</details>

> 第十八条　畜禽养殖废弃物应当经无害化处理后进行资源化利用。
> 畜禽养殖场、养殖专业户和养殖散户可以自行配套耕地、林地等对畜禽养殖废弃物就近就地进行消纳利用，或者通过与养殖、种植经营组织和个人签订消纳协议进行消纳利用。消纳利用畜禽养殖废弃物，不得超过农业农村主管部门会同生态环境主管部门按照当地土地消纳能力等因素确定并公布的具体消纳配置参数，应当消除可能引起环境污染或者疫病传播的有毒有害物质，并按照有关规定建设储存、输送、浇灌等配套设施设备，保证其正常运行。
> 鼓励和支持采取种植和养殖相结合的方式，就地就近消纳利用畜禽养殖废弃物。鼓励和支持采取粪肥还田、制取沼气、制造有机肥等方法，对畜禽养殖废弃物进行综合利用。
> 利用畜禽养殖粪污进行鱼塘水产养殖的，应当防止畜禽养殖粪污未经处理直接进入鱼塘，并按照鱼塘承载力确定粪污施用量，不得污染鱼塘及周边水域环境。

[第 18 条 · 第二款公布的消纳配置参数上限 · 查看 Lean 形式化](阳江市畜禽养殖污染防治条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公布的消纳配置参数上限。消纳利用不得超过依法确定并公布的配置参数。 -/
def withinPublishedLimit (amount limit : Nat) : Bool :=
  decide (amount ≤ limit)

theorem excessFailsPublishedLimit (amount limit : Nat) (excess : limit < amount) :
    withinPublishedLimit amount limit = false := by
  unfold withinPublishedLimit
  exact decide_eq_false (Nat.not_le_of_lt excess)

example : withinPublishedLimit 10 10 = true := by decide
example : withinPublishedLimit 11 10 = false := by decide
```

</details>

### [阳江市春砂仁保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951)

索引公布日 2026-10-16。

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [阳江市优化营商环境条例](原文/阳江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L11) · [3](阳江市优化营商环境条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 并列五项任务](条文补录1101.lean#L13) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 会同职责核对](条文补录2801.lean#L13) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 14 条 · 办理程度核对](条文补录2501.lean#L26) · [第 15 条 · 并列三项任务](条文补录1101.lean#L26) · [第 16 条 · 推动职责核对](条文补录2801.lean#L26) · [第 17 条 · 加强工作](条文补录1701.lean#L38) · [第 18 条 · 并列两项任务](条文补录1101.lean#L39) · [第 19 条 · 主体许可行为](条文补录901.lean#L12) · [20](阳江市优化营商环境条例.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L16) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L25) · [30](阳江市优化营商环境条例.lean#L43) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L20) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 34 条 · 并列义务](条文补录401.lean#L28) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 36 条 · 追责前提及认定核对](条文补录14401.lean#L11) · [第 37 条 · 何时开始施行](条文补录001.lean#L14) |
| [阳江市公园绿地管理条例](原文/阳江市公园绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 制定编制主体](条文补录2201.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 社会公开](条文补录1201.lean#L13) · [第 6 条 · 规定要求核对](条文补录1401.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 数量上限](条文补录101.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 12 条 · 适应关系核对](条文补录2701.lean#L12) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 15 条 · 免费办理](条文补录1201.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L39) · [17](阳江市公园绿地管理条例.lean#L11) · [第 18 条 · 条件禁止](条文补录401.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 20 条 · 禁止](行为规范001.lean#L47) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [23](阳江市公园绿地管理条例.lean#L32) · [第 24 条 · 条件义务](条文补录401.lean#L67) · [第 25 条 · 义务](行为规范001.lean#L51) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L55) · [第 28 条 · 分项禁止](条文补录301.lean#L14) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 同版引条前件](条文补录10201.lean#L12) · [第 31 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L27) · [第 33 条 · 罚款区间](数值规则.lean#L11) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [阳江市农村生活垃圾管理条例](原文/阳江市农村生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](阳江市农村生活垃圾管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L62) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L70) · [8](阳江市农村生活垃圾管理条例.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L74) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L78) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 直接负责事项](条文补录801.lean#L56) · [第 16 条 · 分项义务](条文补录301.lean#L42) · [17](阳江市农村生活垃圾管理条例.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L86) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [23](阳江市农村生活垃圾管理条例.lean#L74) · [第 24 条 · 任一情形](条文补录001.lean#L41) · [第 25 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L56) |
| [阳江市制定地方性法规条例](原文/阳江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 义务](行为规范001.lean#L93) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L97) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 15 条 · 制定编制主体](条文补录2201.lean#L25) · [第 16 条 · 日数余量](条文补录001.lean#L69) · [第 17 条 · 职责分工事项](条文补录801.lean#L71) · [第 18 条 · 义务](行为规范001.lean#L101) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 21 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L39) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 33 条 · 过半数](条文补录101.lean#L26) · [第 34 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 37 条 · 并列行为核对](条文补录2301.lean#L40) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 39 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 44 条 · 条件义务](条文补录401.lean#L106) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 47 条 · 派员职责核对](条文补录2801.lean#L52) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [50](阳江市制定地方性法规条例.lean#L13) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 52 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 53 条 · 过半数](条文补录101.lean#L39) · [第 54 条 · 可选决策程序](条文补录3101.lean#L68) · [第 55 条 · 可选办理方式](条文补录3101.lean#L82) · [第 56 条 · 可选决策程序](条文补录3101.lean#L96) · [第 57 条 · 推动职责核对](条文补录2801.lean#L65) · [第 58 条 · 各级职责](条文补录701.lean#L14) · [第 59 条 · 报告报送要求](条文补录2401.lean#L37) · [第 60 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 61 条 · 条件义务](条文补录401.lean#L119) · [第 62 条 · 日数余量](条文补录001.lean#L82) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 65 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 66 条 · 日数余量](条文补录001.lean#L95) · [第 67 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 68 条 · 条件义务](条文补录401.lean#L132) · [第 69 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 70 条 · 报告报送要求](条文补录2401.lean#L50) · [第 71 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 72 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 73 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 74 条 · 何时开始施行](条文补录14201.lean#L28) |
| [阳江市城市生活垃圾分类管理条例](原文/阳江市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](阳江市城市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 义务](行为规范001.lean#L116) · [第 9 条 · 及时办理](条文补录1201.lean#L39) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 县级以上职责](条文补录701.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L120) · [第 15 条 · 鼓励事项](条文补录1501.lean#L40) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [17](阳江市城市生活垃圾分类管理条例.lean#L30) · [第 18 条 · 数量上限](条文补录101.lean#L52) · [第 19 条 · 条件义务](条文补录401.lean#L145) · [第 20 条 · 禁止](行为规范001.lean#L124) · [第 21 条 · 禁止](行为规范001.lean#L128) · [第 22 条 · 鼓励事项](条文补录1501.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L132) · [第 24 条 · 义务](行为规范001.lean#L136) · [第 25 条 · 义务](行为规范001.lean#L140) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 27 条 · 社会公开](条文补录1201.lean#L52) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L111) · [第 30 条 · 罚款区间](数值规则.lean#L25) · [第 31 条 · 罚款区间](条文补录001.lean#L124) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 何时开始施行](条文补录001.lean#L137) |
| [阳江市扬尘污染防治条例](原文/阳江市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L65) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L147) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L155) · [第 11 条 · 义务](行为规范001.lean#L159) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L163) · [第 14 条 · 分项义务](条文补录301.lean#L82) · [第 15 条 · 分项义务](条文补录301.lean#L105) · [第 16 条 · 义务](行为规范001.lean#L167) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 18 条 · 办理管理主体](条文补录2201.lean#L38) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [20](阳江市扬尘污染防治条例.lean#L11) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 22 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 24 条 · 清单义务适用](条文补录2001.lean#L41) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 27 条 · 罚款区间](数值规则.lean#L38) · [第 28 条 · 罚款区间](条文补录001.lean#L150) · [第 29 条 · 罚款区间](条文补录001.lean#L163) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L176) · [第 32 条 · 何时开始施行](条文补录001.lean#L193) |
| [阳江市文明行为促进条例](原文/阳江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L124) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L174) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L178) · [11](阳江市文明行为促进条例.lean#L11) · [12](阳江市文明行为促进条例.lean#L33) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L46) · [16](阳江市文明行为促进条例.lean#L57) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 18 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 19 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 22 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 23 条 · 按项核对政策支持](条文补录9301.lean#L80) · [24](阳江市文明行为促进条例.lean#L86) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 26 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 30 条 · 义务](行为规范001.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L186) · [第 32 条 · 办理程度核对](条文补录2501.lean#L52) · [第 33 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 何时开始施行](条文补录001.lean#L206) |
| [阳江市水产养殖尾水污染防治规定](原文/阳江市水产养殖尾水污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L159) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 协助职责核对](条文补录2801.lean#L78) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [8](阳江市水产养殖尾水污染防治规定.lean#L11) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L264) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 提前量](条文补录101.lean#L69) · [第 14 条 · 县级以上职责](条文补录701.lean#L53) · [第 15 条 · 义务](行为规范001.lean#L268) · [第 16 条 · 义务](行为规范001.lean#L272) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 18 条 · 义务](行为规范001.lean#L276) · [第 19 条 · 义务](行为规范001.lean#L280) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 21 条 · 支持事项](条文补录1501.lean#L82) · [第 22 条 · 罚款上限](条文补录101.lean#L81) · [第 23 条 · 同版引条前件](条文补录10201.lean#L30) · [第 24 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L104) · [26](阳江市水产养殖尾水污染防治规定.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L232) |
| [阳江市漠阳江流域水质保护条例](原文/阳江市漠阳江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L176) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [4](阳江市漠阳江流域水质保护条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L287) · [第 6 条 · 义务](行为规范001.lean#L291) · [第 7 条 · 义务](行为规范001.lean#L295) · [第 8 条 · 义务](行为规范001.lean#L299) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 10 条 · 县级以上职责](条文补录701.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L303) · [第 12 条 · 分句条件禁止](条文补录601.lean#L118) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 并列五项任务](条文补录1101.lean#L65) · [第 15 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [17](阳江市漠阳江流域水质保护条例.lean#L75) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 19 条 · 义务](行为规范001.lean#L307) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L311) · [第 22 条 · 义务](行为规范001.lean#L315) · [第 23 条 · 义务](行为规范001.lean#L319) · [24](阳江市漠阳江流域水质保护条例.lean#L29) · [25](阳江市漠阳江流域水质保护条例.lean#L46) · [第 26 条 · 分句条件义务](条文补录601.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L323) · [第 28 条 · 义务](行为规范001.lean#L327) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 30 条 · 义务](行为规范001.lean#L331) · [第 31 条 · 义务](行为规范001.lean#L335) · [第 32 条 · 义务](行为规范001.lean#L339) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L343) · [第 35 条 · 义务](行为规范001.lean#L347) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 37 条 · 义务](行为规范001.lean#L351) · [第 38 条 · 义务](行为规范001.lean#L355) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 40 条 · 义务](行为规范001.lean#L359) · [第 41 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 42 条 · 责令事项核对](条文补录2601.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L245) · [第 44 条 · 罚款区间](数值规则.lean#L51) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 46 条 · 何时开始施行](条文补录001.lean#L258) |
| [阳江市畜禽养殖污染防治条例](原文/阳江市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 4 条 · 并列四项任务](条文补录1101.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L366) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 12 条 · 明示途径核对](条文补录2701.lean#L38) · [13](阳江市畜禽养殖污染防治条例.lean#L11) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 15 条 · 结合特定情况办理](条文补录1801.lean#L51) · [16](阳江市畜禽养殖污染防治条例.lean#L33) · [17](阳江市畜禽养殖污染防治条例.lean#L48) · [18](阳江市畜禽养殖污染防治条例.lean#L74) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 分句条件义务](条文补录601.lean#L157) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 周期办理](条文补录1201.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L370) · [第 26 条 · 义务](行为规范001.lean#L374) · [第 27 条 · 义务](行为规范001.lean#L378) · [第 28 条 · 主体权利行使](条文补录901.lean#L38) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 30 条 · 罚款区间](数值规则.lean#L64) · [第 31 条 · 罚款上限](条文补录101.lean#L92) · [第 32 条 · 任一情形](条文补录001.lean#L271) · [第 33 条 · 罚款区间](条文补录001.lean#L289) · [第 34 条 · 决定审批主体](条文补录2201.lean#L51) · [第 35 条 · 何时开始施行](条文补录001.lean#L304) |
| [阳江市春砂仁保护发展条例](原文/阳江市春砂仁保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 义务](行为规范001.lean#L193) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L197) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 7 条 · 义务](行为规范001.lean#L205) · [第 8 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L209) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L213) · [第 14 条 · 义务](行为规范001.lean#L217) · [第 15 条 · 两项禁止](条文补录601.lean#L105) · [第 16 条 · 义务](行为规范001.lean#L221) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 义务](行为规范001.lean#L225) · [第 19 条 · 义务](行为规范001.lean#L229) · [第 20 条 · 义务](行为规范001.lean#L233) · [第 21 条 · 义务](行为规范001.lean#L237) · [第 22 条 · 义务](行为规范001.lean#L241) · [第 23 条 · 义务](行为规范001.lean#L245) · [第 24 条 · 义务](行为规范001.lean#L249) · [第 25 条 · 义务](行为规范001.lean#L253) · [第 26 条 · 义务](行为规范001.lean#L257) · [第 27 条 · 罚款区间](条文补录001.lean#L219) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 31 条 · 许可条件与依据](条文补录2101.lean#L90) · [32](施行日期.lean#L1) |
| [阳江市石望铸钱遗址保护条例](原文/阳江市石望铸钱遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L385) · [第 7 条 · 条件义务](条文补录401.lean#L171) · [第 8 条 · 协调关系核对](条文补录2701.lean#L51) · [第 9 条 · 禁止行为](条文补录001.lean#L317) · [第 10 条 · 直接负责事项](条文补录801.lean#L176) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 17 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 18 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 19 条 · 罚款区间](数值规则.lean#L77) · [第 20 条 · 何时开始施行](条文补录001.lean#L340) |
