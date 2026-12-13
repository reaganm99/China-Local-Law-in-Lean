# 德阳市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 408 / 408 个可计条号，其中 397 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [德阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0)

按索引 2025-04-22 公布版本，2025-04-22 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](德阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [德阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b)

索引公布日 2023-08-02，施行日 2023-09-01。

> 第八条　本市有关国家机关依托智慧城市建设，推动优化营商环境工作数字化、智慧化转型，运用人工智能、大数据、区块链、移动互联网等现代信息技术手段，促进生产要素自由流动、政务服务流程再造、监管执法模式创新、共享协作效率提高。

[第 8 条 · 数字化和智慧化转型 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化和智慧化转型。市有关国家机关依托智慧城市建设，利用现代信息技术推动优化营商环境工作转型，并促进要素流动、流程再造、执法模式创新与共享协作增效。 -/
def rule8 (smartCity modernIT transformation factorMobility serviceRedesign enforcementInnovation collaborationEfficiency : Bool) : Bool :=
  smartCity && modernIT && transformation && factorMobility && serviceRedesign && enforcementInnovation && collaborationEfficiency

theorem transformationIncludesCollaboration : rule8 true true true true true true true = true ∧ rule8 true true true true true true false = false := by decide

example : rule8 true true true true true true true = true := by decide
example : rule8 true true true true true true false = false := by decide
```

</details>

> 第十七条　本市执行国家统一的市场主体登记制度。市场主体登记机关应当会同公安、住房和城乡建设、税务、人力资源和社会保障、政务服务等部门，持续加强企业开办“一件事一次办”协同效能，推行企业开办“零成本·小时办”服务规范，全面推进全程电子化登记，实现企业开办服务标准化、规范化。
> 市和区（市、县）人民政府及其有关部门应当深化住所与经营场所登记改革，推进一照多址、一址多照，切实提高市场主体住所和经营场所登记便利化程度。

[第 17 条 · 企业开办及住所和经营场所登记 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业开办及住所和经营场所登记。市场主体登记执行国家统一制度，各部门协作提升一件事一次办，实行零成本小时办和全程电子化。市和区（市、县）有关机关推进一照多址和一址多照。 -/
def rule17 (nationalSystem coordination zeroCostHour electronic standardized oneLicenseManyAddresses oneAddressManyLicenses : Bool) : Bool :=
  nationalSystem && coordination && zeroCostHour && electronic && standardized && oneLicenseManyAddresses && oneAddressManyLicenses

theorem bothRegistrationReformsRequired : rule17 true true true true true true true = true ∧ rule17 true true true true true true false = false := by decide

example : rule17 true true true true true true true = true := by decide
example : rule17 true true true true true true false = false := by decide
```

</details>

> 第三十七条　市和区（市、县）人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，预留发展空间，引导其健康、规范、有序发展，对市场主体行为不得简单予以禁止或者不予监管。

[第 37 条 · 对新形态的包容审慎监管 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对新形态的包容审慎监管。对新技术、新产业、新业态、新模式按性质特点分类制定和实行监管规则标准，预留发展空间并引导规范发展，禁止简单禁止或不予监管。 -/
def rule37 (classifiedStandards enforcedStandards developmentSpace developmentGuidance simpleBan noOversight : Bool) : Bool :=
  classifiedStandards && enforcedStandards && developmentSpace && developmentGuidance && !simpleBan && !noOversight

theorem simpleBanFailsEvenWithStandards : rule37 true true true true false false = true ∧ rule37 true true true true true false = false := by decide

example : rule37 true true true true false false = true := by decide
example : rule37 true true true true true false = false := by decide
```

</details>

> 第三十九条　本市实行以信用为基础的分级分类监管制度。
> 市和区（市、县）人民政府及其有关部门应当依托公共信用信息评价结果，依法建立信用评价（评级）及信用分级分类监管制度和风险监测预警机制，制定本行业、本领域信用分级分类监管标准，编制监管事项目录清单并实行动态管理，推动健全跨部门协同监管和信用奖惩机制。

[第 39 条 · 信用分级分类监管制度 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用分级分类监管制度。公共信用评价结果支撑依法建立信用评级、分类监管和风险监测预警，形成领域标准和动态清单，推动部门协同及信用奖惩。 -/
def rule39 (publicEvaluation lawfulRating tieredOversight riskWarning sectorStandards dynamicDirectory jointOversight incentivesAndSanctions : Bool) : Bool :=
  publicEvaluation && lawfulRating && tieredOversight && riskWarning && sectorStandards && dynamicDirectory && jointOversight && incentivesAndSanctions

theorem staticDirectoryMissesRequirement : rule39 true true true true true true true true = true ∧ rule39 true true true true true false true true = false := by decide

example : rule39 true true true true true true true true = true := by decide
example : rule39 true true true true true false true true = false := by decide
```

</details>

> 第四十五条　本市与成都市、眉山市、资阳市共同建设统一开放的区域市场环境：
> （一）推进一体化市场主体登记绿色通道常态化运行，实行市场主体异地登记注册；
> （二）推进人力资源协同发展示范区建设，联通人力资源服务平台，推行人才资质互认共享；
> （三）在规定融资引导措施范围内，共同促进区域内市场主体融资便利化，鼓励金融机构加强跨区域合作，创新开发适应同城化发展需求的金融产品；
> （四）加强科技创新合作，促进创新政策协同、创新资源共享、创新成果转化，鼓励市场主体、高等院校、科研院所、社会组织、个人等创新主体加强合作；
> （五）推动数据资源共享专区建设，实现政务服务、公共服务、社会治理、空间地理等领域信息同城化，促进区域协同发展；
> （六）推进跨区域信用信息互联共享、信用报告结果异地互认，建立跨区域守信联合激励和失信联合惩戒机制；
> （七）支持行业协会商会沟通交流互认。

[第 45 条 · 成德眉资区域市场协作 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成德眉资区域市场协作。四市建设统一开放的区域市场，所列方向包括市场主体异地登记、人才资质互认、融资便利、创新协作、数据资源共享、跨域信用协同及行业协会商会交流互认。 -/
def rule45 (remoteRegistration talentRecognition financingWithinGuidance innovation dataSharing creditCooperation associationRecognition : Bool) : Bool :=
  remoteRegistration && talentRecognition && financingWithinGuidance && innovation && dataSharing && creditCooperation && associationRecognition

theorem crossRegionCreditPartOfMarketAgenda : rule45 true true true true true true true = true ∧ rule45 true true true true true false true = false := by decide

example : rule45 true true true true true true true = true := by decide
example : rule45 true true true true true false true = false := by decide
```

</details>

> 第四十六条　本市与成都市、眉山市、资阳市共同建设高效便捷的区域政务环境：
> （一）制定通办事项清单，逐步扩大跨区域通办政务服务事项范围，依托四川省一体化政务服务平台协同完善通办服务专区，推行联网通办和集成服务，实现无差别受理、同标准办理；
> （二）推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认；
> （三）开展政务服务热线协同联动，全天候受理和快速处理反馈市场主体诉求。

[第 46 条 · 成德眉资跨区域政务协作 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成德眉资跨区域政务协作。四市制定通办清单，依托省平台实现无差别受理和同标准办理，推进系统对接和结果互认，并联动热线全天候受理和快速反馈。 -/
def rule46 (serviceList provincialPlatform equalAcceptance sameStandard systemIntegration resultRecognition hotlineCoordination allHours quickFeedback : Bool) : Bool :=
  serviceList && provincialPlatform && equalAcceptance && sameStandard && systemIntegration && resultRecognition && hotlineCoordination && allHours && quickFeedback

theorem hotlineMustBeAvailableAroundClock : rule46 true true true true true true true true true = true ∧ rule46 true true true true true true true false true = false := by decide

example : rule46 true true true true true true true true true = true := by decide
example : rule46 true true true true true true true false true = false := by decide
```

</details>

> 第四十七条　本市与成都市、眉山市、资阳市共同建设公平公正的区域法治环境：
> （一）在制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件过程中，加强沟通协作；
> （二）加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享；
> （三）推进反不正当竞争执法协作、案件移送和信息共享；
> （四）推进跨区域知识产权公共服务平台建设，加强知识产权保护；
> （五）开展优化区域营商环境情况的人大监督、社会监督、媒体监督等工作。

[第 47 条 · 成德眉资区域法治协作 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成德眉资区域法治协作。四市的协作覆盖立法和规范性文件制定沟通、监管执法协调、反不正当竞争案件协作、知识产权公共服务和保护，以及人大、社会与媒体监督。 -/
def rule47 (rulemakingConsultation coordinatedEnforcement unfairCompetitionCooperation ipServicesAndProtection publicOversight : Bool) : Bool :=
  rulemakingConsultation && coordinatedEnforcement && unfairCompetitionCooperation && ipServicesAndProtection && publicOversight

theorem intellectualPropertyCooperationPartOfAgenda : rule47 true true true true true = true ∧ rule47 true true true false true = false := by decide

example : rule47 true true true true true = true := by decide
example : rule47 true true true false true = false := by decide
```

</details>

> 第五十一条　有关单位和个人在优化营商环境探索创新中出现偏差失误或者未能达到预期目标，但未违反法律、法规的强制性规定，符合改革发展方向，且相关人员勤勉尽责、未谋取私利的，可以予以免除或者减轻责任。

[第 51 条 · 探索创新责任免除或减轻 · 查看 Lean 形式化](德阳市优化营商环境条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探索创新责任免除或减轻。探索创新有偏差失误或未达目标，且没有违反法律法规强制性规定、符合改革发展方向、勤勉尽责、未谋取私利的，可以免除或者减轻责任。 -/
def rule51 (mistake unmetGoal violatesMandatoryRules followsReform diligent privateGain : Bool) : Bool :=
  (mistake || unmetGoal) && !violatesMandatoryRules && followsReform && diligent && !privateGain

theorem unmetGoalCanQualifyWithoutMistake : rule51 false true false true true false = true ∧ rule51 false true false true true true = false := by decide

example : rule51 false true false true true false = true := by decide
example : rule51 false true false true true true = false := by decide
```

</details>

### [德阳市华强沟水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二条　本条例适用于德阳市华强沟水库饮用水水源保护区、准保护区的保护、管理活动。
> 本市行政区域内向华强沟水库输水的人民渠（保护区、准保护区除外）的保护、管理活动依照本条例执行。

[第 2 条 · 适用范围 · 查看 Lean 形式化](德阳市华强沟水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。保护或管理活动处于水库饮用水水源保护区、准保护区，或者处于本市行政区域内向水库输水的人民渠时，适用本条例。 -/
def rule2 (protectionOrManagement protectedZone quasiProtectedZone citySupplyCanal : Bool) : Bool :=
  protectionOrManagement && (protectedZone || quasiProtectedZone || citySupplyCanal)

theorem supplyCanalWithinCityIsCovered : rule2 true false false true = true ∧ rule2 true false false false = false := by decide

example : rule2 true false false true = true := by decide
example : rule2 true false false false = false := by decide
```

</details>

### [德阳市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　城市管理遵循以人为本、依法治理、源头治理、权责一致、协调创新、公众参与的原则。

[第 3 条 · 城市管理原则 · 查看 Lean 形式化](德阳市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理原则。城市管理应同时遵循以人为本、依法治理、源头治理、权责一致、协调创新和公众参与原则。 -/
def rule3 (peopleCentered lawful sourceGovernance authorityResponsibility coordinationInnovation publicParticipation : Bool) : Bool :=
  peopleCentered && lawful && sourceGovernance && authorityResponsibility && coordinationInnovation && publicParticipation

theorem publicParticipationRequired : rule3 true true true true true true = true ∧ rule3 true true true true true false = false := by decide

example : rule3 true true true true true true = true := by decide
example : rule3 true true true true true false = false := by decide
```

</details>

> 第十三条　禁止下列影响公共环境卫生的行为：
> （一）随地吐痰、吐口香糖，随地大小便，乱扔果皮、纸屑、烟蒂、饮料罐、塑料袋等垃圾；
> （二）从车辆、建筑物内向外抛掷垃圾和废弃物；
> （三）将废旧家具、家电等废弃物弃置公共区域；
> （四）在城市、县城建成区内饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽，但因教学、科研以及其他特殊需要饲养的除外；
> （五）法律法规规定的其他影响公共环境卫生的行为。

[第 13 条 · 公共环境卫生第一至三项 · 查看 Lean 形式化](德阳市城市管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境卫生第一至三项。随地吐痰、吐口香糖、随地便溺、乱扔垃圾，向车辆或建筑物外抛掷垃圾或废弃物，以及在公共区域弃置废旧家具家电等，分别构成条文列举的禁止行为。 -/
def rule13 (spitOrGum publicExcretion litter throwWasteOut abandonWasteInPublic : Bool) : Bool :=
  spitOrGum || publicExcretion || litter || throwWasteOut || abandonWasteInPublic

theorem publicAbandonmentSuffices : rule13 false false false false true = true ∧ rule13 false false false false false = false := by decide

example : rule13 false false false false true = true := by decide
example : rule13 false false false false false = false := by decide
```

</details>

> 第十五条　饲养犬只应当按照有关规定办理准养证明和防疫证明，不得干扰他人正常生活。
> 禁止携带犬只等宠物乘坐公共交通工具或者进入办公区、学校、医院、影剧院、图书馆、博物馆、商场等公共场所，但盲人、肢体重残人士携带导盲犬、扶助犬的除外。
> 携带犬只等宠物出户应当及时清除宠物排泄物，不得影响公共环境卫生。

[第 15 条 · 第二、三款宠物出行 · 查看 Lean 形式化](德阳市城市管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款宠物出行。宠物进入公共交通工具或所列公共场所时，仅条文明确的导盲犬、扶助犬组合属于例外。携带宠物出户须及时清除排泄物且不得影响公共环境卫生。 -/
def rule15 (restrictedAccess qualifyingAssistancePair wentOut timelyCleanup affectsSanitation : Bool) : Bool :=
  (!restrictedAccess || qualifyingAssistancePair) && (!wentOut || (timelyCleanup && !affectsSanitation))

theorem assistanceExceptionDoesNotRemoveCleanup : rule15 true true true true false = true ∧ rule15 true true true false false = false := by decide

example : rule15 true true true true false = true := by decide
example : rule15 true true true false false = false := by decide
```

</details>

> 第二十一条　任何单位和个人不得在市、县（市、区）人民政府禁止的区域和时段内燃放烟花爆竹、露天烧烤食品。
> 禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
> 建筑施工单位应当采取设置围挡、覆盖、洒水抑尘、冲洗地面等措施，防止扬尘污染。
> 运载垃圾、泥土、砂石、水泥、混凝土、灰浆、煤炭等散装、流体物料的机动车辆，应当采取外层覆盖或者密闭措施，防止泄漏遗撒。
> 宾馆、饭店、餐馆、食堂等排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放，不得将油烟排入下水管网。

[第 21 条 · 第三至五款扬尘、运输和餐饮油烟 · 查看 Lean 形式化](德阳市城市管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三至五款扬尘、运输和餐饮油烟。本模型合并检查被问及的三类主体。施工须采取防尘措施，运输散装或流体物料须覆盖或密闭，排放油烟的餐饮须净化且达标，禁止排入下水管网。 -/
def rule21 (dustControl vehicleCovered vehicleSealed facilityOperating otherPurification emissionCompliant sewerDischarge : Bool) : Bool :=
  dustControl && (vehicleCovered || vehicleSealed) && (facilityOperating || otherPurification) && emissionCompliant && !sewerDischarge

theorem alternativePurificationMayQualify : rule21 true false true false true true false = true ∧ rule21 true false true false true true true = false := by decide

example : rule21 true false true false true true false = true := by decide
example : rule21 true false true false true true true = false := by decide
```

</details>

> 第四十条　违反本条例第十五条第三款，第十七条第二款，第十九条第二款、第三款，第二十条第一项，第二十一条第一款、第二款、第三款、第四款规定的，由城市管理主管部门依照《中华人民共和国生态环境法典》和相关法律法规的规定处理。
> 违反本条例第二十条第四项，第二十三条规定的，由公安机关依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《四川省〈中华人民共和国道路交通安全法〉实施办法》等法律法规的规定处理。
> 违反本条例第十五条第一款、第二款，第十八条第一款规定的，由公安、农业、城市管理、城乡规划、国土资源、水务、交通运输等负有查处职责的机关依照《中华人民共和国治安管理处罚法》《中华人民共和国动物防疫法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《四川省城乡规划条例》《四川省预防控制狂犬病条例》等法律法规的规定处理。

[第 40 条 · 第一款部分事项的移送归口 · 查看 Lean 形式化](德阳市城市管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款部分事项的移送归口。违反第十五条第三款、第十七条第二款、第十九条第二或第三款、第二十条第一项、第二十一条第三或第四款的，由城市管理主管部门处理。本模型限于上述条款。 -/
def rule40 (petWaste article17p2 article19p2 article19p3 article20i1 constructionDust bulkTransport : Bool) : Bool :=
  petWaste || article17p2 || article19p2 || article19p3 || article20i1 || constructionDust || bulkTransport

theorem listedTransportViolationGoesToCityManagement : rule40 false false false false false false true = true ∧ rule40 false false false false false false false = false := by decide

example : rule40 false false false false false false true = true := by decide
example : rule40 false false false false false false false = false := by decide
```

</details>

> 第四十二条　本条例自2018年7月1日起施行。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](德阳市城市管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文规定自2018年7月1日起施行。日期参数为已验证的公历日期，判定仅涉及原文施行起点。 -/
def article42Commenced (year month day : Nat) : Bool :=
  2018 < year || (year = 2018 && (7 < month || (month = 7 && 1 ≤ day)))

theorem commencementBoundary :
    article42Commenced 2018 7 1 = true ∧ article42Commenced 2018 6 30 = false := by decide

example : article42Commenced 2018 7 1 = true := by decide
example : article42Commenced 2018 6 30 = false := by decide
```

</details>

### [德阳市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十二条　经济和信息化、公安、自然资源、生态环境、住房城乡建设、城市管理、交通运输、水利等部门在各自职责范围内对扬尘污染防治实施监督管理，具体办法由市人民政府组织制定。

[第 12 条 · 扬尘防治监督管理的部门分工 · 查看 Lean 形式化](德阳市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘防治监督管理的部门分工。所列部门在各自职责范围内实施监督管理，具体办法由市人民政府组织制定。 -/
def dustOversight (listedDepartment withinRemit : Bool) : Bool :=
  listedDepartment && withinRemit

theorem dustOversight_iff (listedDepartment withinRemit : Bool) :
    dustOversight listedDepartment withinRemit = true ↔ listedDepartment = true ∧ withinRemit = true := by
  simp [dustOversight, Bool.and_eq_true]

example : dustOversight true true = true := by decide
example : dustOversight true false = false := by decide
```

</details>

> 第二十条　机动车应当按照规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记。

[第 20 条 · 排放检验不合格的机动车登记 · 查看 Lean 形式化](德阳市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放检验不合格的机动车登记。机动车应按规定进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记。 -/
def refuseVehicleRegistration (motorVehicle failedInspection : Bool) : Bool :=
  motorVehicle && failedInspection

theorem refuseVehicleRegistration_iff (motorVehicle failedInspection : Bool) :
    refuseVehicleRegistration motorVehicle failedInspection = true ↔ motorVehicle = true ∧ failedInspection = true := by
  simp [refuseVehicleRegistration, Bool.and_eq_true]

example : refuseVehicleRegistration true true = true := by decide
example : refuseVehicleRegistration true false = false := by decide
```

</details>

> 第三十四条　鼓励对秸秆、落叶等进行肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用，推广先进适用技术，建设收储运体系，加大对秸秆还田、收集一体化农业机械的财政补贴力度。
> 任何单位和个人不得在市、县（市、区）人民政府禁止的区域或者时段内燃放烟花爆竹、露天烧烤食品；禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
> 禁止在城区范围、人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害烟尘和恶臭的物质。

[第 34 条 · 政府禁止区域或时段的露天食品烧烤 · 查看 Lean 形式化](德阳市大气污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府禁止区域或时段的露天食品烧烤。任何单位和个人不得在市、县（市、区）人民政府禁止的区域或者时段内露天烧烤食品。 -/
def outdoorFoodBarbecueProhibited (outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod : Bool) : Bool :=
  outdoorFoodBarbecue && (inProhibitedArea || inProhibitedPeriod)

theorem outdoorFoodBarbecueProhibited_iff (outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod : Bool) :
    outdoorFoodBarbecueProhibited outdoorFoodBarbecue inProhibitedArea inProhibitedPeriod = true ↔ outdoorFoodBarbecue = true ∧ (inProhibitedArea = true ∨ inProhibitedPeriod = true) := by
  simp [outdoorFoodBarbecueProhibited, Bool.and_eq_true, Bool.or_eq_true]

example : outdoorFoodBarbecueProhibited true true true = true := by decide
example : outdoorFoodBarbecueProhibited false true true = false := by decide
```

</details>

> 第三十八条　市和区（市、县）人民政府应当依据重污染天气的预警等级及时启动应急预案，按照预警级别可以采取下列应急措施：
> （一）责令有关企业停产或者限产；
> （二）限制部分机动车行驶；
> （三）禁止燃放烟花爆竹；
> （四）停止工地土石方作业、建筑物拆除施工；
> （五）停止露天烧烤；
> （六）停止幼儿园和学校组织的户外活动或者教学活动，停止养老院、福利院组织的户外活动；
> （七）停止组织露天体育比赛活动以及其他露天举办的群体性活动；
> （八）组织开展人工影响天气作业等应急措施；
> （九）增加城市道路机械化清扫和冲洗频次；
> （十）停止使用施工现场部分非道路移动机械；
> （十一）停止在房屋建设、房屋修缮、大型商业建筑装修、防水作业、外立面改造作业和道路画线、道路沥青铺设、管道以及栏杆喷涂作业中使用有机溶剂；
> （十二）停止在汽车维修喷涂作业中使用有机溶剂；
> （十三）法律法规规定的其他应急措施。

[第 38 条 · 重污染天气应急预案启动 · 查看 Lean 形式化](德阳市大气污染防治条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气应急预案启动。市和区（市、县）人民政府应当依据重污染天气的预警等级及时启动应急预案。 -/
def activateWeatherResponse (coveredGovernment heavyPollutionAlertLevelSet : Bool) : Bool :=
  coveredGovernment && heavyPollutionAlertLevelSet

theorem activateWeatherResponse_iff (coveredGovernment heavyPollutionAlertLevelSet : Bool) :
    activateWeatherResponse coveredGovernment heavyPollutionAlertLevelSet = true ↔ coveredGovernment = true ∧ heavyPollutionAlertLevelSet = true := by
  simp [activateWeatherResponse, Bool.and_eq_true]

example : activateWeatherResponse true true = true := by decide
example : activateWeatherResponse true false = false := by decide
```

</details>

> 第四十条　本市应当与成都市、眉山市、资阳市建立下列大气污染联合防治制度机制：
> （一）联席会议制度。定期召开联席会议，落实国家以及四川省大气污染联防联控要求，共同执行会议决定，协调推进区域内大气污染防治相关重点工作；
> （二）大气环境监测机制。完善区域大气环境综合观测网，构建区域大气监测多源大数据综合诊断分析系统以及技术方法体系；
> （三）联合执法工作机制。在秸秆焚烧等领域以及夏季臭氧防控、冬季污染防治攻坚重点时段，开展跨区域联合巡查执法；
> （四）重污染天气联合应对机制。在重污染天气时段以及国家举办重大活动期间，同步实施污染物减排措施；
> （五）大气污染防治资源共享机制。
> 加强科研合作与技术培训，组织开展联合调研和科研工作，推动大气污染防治技术成果共享。

[第 40 条 · 德阳与成都、眉山、资阳的重污染天气联合应对 · 查看 Lean 形式化](德阳市大气污染防治条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 德阳与成都、眉山、资阳的重污染天气联合应对。在重污染天气时段以及国家举办重大活动期间，四市同步实施污染物减排措施。 -/
def coordinateEmissionReduction (underFourCityMechanism heavyPollutionPeriod nationalMajorEvent : Bool) : Bool :=
  underFourCityMechanism && (heavyPollutionPeriod || nationalMajorEvent)

theorem coordinateEmissionReduction_iff (underFourCityMechanism heavyPollutionPeriod nationalMajorEvent : Bool) :
    coordinateEmissionReduction underFourCityMechanism heavyPollutionPeriod nationalMajorEvent = true ↔ underFourCityMechanism = true ∧ (heavyPollutionPeriod = true ∨ nationalMajorEvent = true) := by
  simp [coordinateEmissionReduction, Bool.and_eq_true, Bool.or_eq_true]

example : coordinateEmissionReduction true true true = true := by decide
example : coordinateEmissionReduction false true true = false := by decide
```

</details>

### [德阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二十四条　倡导和鼓励下列行为：
> （一）见义勇为；
> （二）紧急救助；
> （三）志愿服务；
> （四）慈善公益；
> （五）无偿献血，依法捐献造血干细胞、人体器官（组织）、遗体；
> （六）弘扬德孝文化，培育和传承良好家训家风；
> （七）社会互助，拥军优属，关爱特殊群体；
> （八）低碳生活，绿色出行；
> （九）文明节俭办理婚丧祭贺等事宜；
> （十）其他有益于促进社会文明的行为。

[第 24 条 · 条文明列倡导与鼓励的志愿服务和低碳绿色行为 · 查看 Lean 形式化](德阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文明列倡导与鼓励的志愿服务和低碳绿色行为。条文明确将志愿服务、低碳生活和绿色出行列入倡导和鼓励的行为。 -/
inductive SelectedConduct where
  | volunteering
  | lowCarbonLiving
  | greenTravel
  | unrelated
  deriving DecidableEq

def expresslyEncouraged : SelectedConduct → Bool
  | .volunteering | .lowCarbonLiving | .greenTravel => true
  | .unrelated => false

theorem volunteeringEncouraged : expresslyEncouraged .volunteering = true := rfl

example : expresslyEncouraged .greenTravel = true := rfl
example : expresslyEncouraged .unrelated = false := rfl
```

</details>

> 第四十一条　违反本条例实施不文明行为应当受到行政处罚、当事人拒不改正或者多次违反的，有关行政执法部门依法从重处罚。

[第 41 条 · 不文明行为行政处罚的从重条件 · 查看 Lean 形式化](德阳市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为行政处罚的从重条件。违反条例实施的不文明行为应当受到行政处罚，且当事人拒不改正或多次违反的，执法部门依法从重处罚。 -/
def aggravateCivilityPenalty (punishableViolation refusesCorrection repeatedViolation : Bool) : Bool :=
  punishableViolation && (refusesCorrection || repeatedViolation)

theorem aggravateCivilityPenalty_iff (punishableViolation refusesCorrection repeatedViolation : Bool) :
    aggravateCivilityPenalty punishableViolation refusesCorrection repeatedViolation = true ↔ punishableViolation = true ∧ (refusesCorrection = true ∨ repeatedViolation = true) := by
  simp [aggravateCivilityPenalty, Bool.and_eq_true, Bool.or_eq_true]

example : aggravateCivilityPenalty true true true = true := by decide
example : aggravateCivilityPenalty false true true = false := by decide
```

</details>

### [德阳市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第二十五条　建设、设计、施工图审查、施工、监理、工程质量检测、运营维护等单位有违反本条例规定行为的，依照《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国防洪法》和国务院《建设工程质量管理条例》等法律法规的规定追究法律责任，并由住房城乡建设主管部门依照国家规定记入建筑市场信用监管系统。

[第 25 条 · 建筑市场信用监管系统记载 · 查看 Lean 形式化](德阳市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用监管系统记载。条例所列单位有违反条例规定的行为，由住房城乡建设主管部门依国家规定记入建筑市场信用监管系统。 -/
def recordConstructionCreditViolation (coveredEntity violatesOrdinance : Bool) : Bool :=
  coveredEntity && violatesOrdinance

theorem recordConstructionCreditViolation_iff (coveredEntity violatesOrdinance : Bool) :
    recordConstructionCreditViolation coveredEntity violatesOrdinance = true ↔ coveredEntity = true ∧ violatesOrdinance = true := by
  simp [recordConstructionCreditViolation, Bool.and_eq_true]

example : recordConstructionCreditViolation true true = true := by decide
example : recordConstructionCreditViolation true false = false := by decide
```

</details>

> 第二十七条　本条例相关用语的含义：
> （一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、蓄滞、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
> （二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
> 1.透水铺装、绿地屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等蓄滞渗透设施；
> 2.湿塘、蓄水池、雨水罐等集蓄利用设施；
> 3.调节塘、调节池等调节设施；
> 4.植草沟、渗管、渗渠等转输设施；
> 5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。
> （三）非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源。

[第 27 条 · 非常规水资源定义 · 查看 Lean 形式化](德阳市海绵城市建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非常规水资源定义。非常规水资源是指地表水和地下水资源以外、经过处理后可以再生利用的水源。 -/
def unconventionalWater (surface groundwater reusableAfterTreatment : Bool) : Bool :=
  !surface && !groundwater && reusableAfterTreatment

theorem unconventionalWater_iff (surface groundwater reusableAfterTreatment : Bool) :
    unconventionalWater surface groundwater reusableAfterTreatment = true ↔
      surface = false ∧ groundwater = false ∧ reusableAfterTreatment = true := by
  cases surface <;> cases groundwater <;> cases reusableAfterTreatment <;> decide

example : unconventionalWater false false true = true := by decide
example : unconventionalWater false true true = false := by decide
```

</details>

### [德阳市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e)

索引公布日 2024-12-10，施行日 2025-03-01。

> 第四条　本市物业管理纳入社区治理体系，构建党建引领、政府推动、业主自治、多方参与、协商共建、科技支撑的工作格局。
> 建立中国共产党基层组织领导下的居（村）民委员会、业主、业主组织、物业服务人等共同参与的协调运行机制，构建共建共治共享的社区治理体系。

[第 4 条 · 社区治理协调运行机制 · 查看 Lean 形式化](德阳市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区治理协调运行机制。物业管理纳入社区治理体系。协调运行机制由党的基层组织领导，并由居（村）民委员会、业主、业主组织、物业服务人等共同参与。 -/
def rule4 (communityGovernance partyLeadership residentCommittee owners ownerOrganizations propertyService : Bool) : Bool :=
  communityGovernance && partyLeadership && residentCommittee && owners && ownerOrganizations && propertyService

theorem ownersAndOwnerOrganizationsBothParticipate : rule4 true true true true true true = true ∧ rule4 true true true true false true = false := by decide

example : rule4 true true true true true true = true := by decide
example : rule4 true true true true false true = false := by decide
```

</details>

### [德阳市社区治理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d)

索引公布日 2025-10-21，施行日 2025-12-01。

> 第十四条　市、县（市、区）人民政府应当推进社会治安综合治理中心规范化建设，完善社会治安风险防控体系，推动治安防控力量下沉，建设平安和谐社区。
> 发挥社区工作者、人民调解员和志愿者作用，引入社会工作者、法律工作者和心理咨询师等专业力量，预防和化解家庭、邻里、物业等矛盾纠纷。
> 依托12345政务服务便民热线，完善民生呼叫响应机制，推进居民合理诉求和社区治理共性问题及时有效解决。

[第 14 条 · 依托12345热线的民生呼叫响应 · 查看 Lean 形式化](德阳市社区治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依托12345热线的民生呼叫响应。依托12345政务服务便民热线完善民生呼叫响应机制，推进居民合理诉求和社区治理共性问题及时有效解决。 -/
def hotlineResolutionTarget (via12345 reasonableResidentRequest sharedGovernanceProblem : Bool) : Bool :=
  via12345 && (reasonableResidentRequest || sharedGovernanceProblem)

theorem hotlineResolutionTarget_iff (via12345 reasonableResidentRequest sharedGovernanceProblem : Bool) :
    hotlineResolutionTarget via12345 reasonableResidentRequest sharedGovernanceProblem = true ↔ via12345 = true ∧ (reasonableResidentRequest = true ∨ sharedGovernanceProblem = true) := by
  simp [hotlineResolutionTarget, Bool.and_eq_true, Bool.or_eq_true]

example : hotlineResolutionTarget true true true = true := by decide
example : hotlineResolutionTarget false true true = false := by decide
```

</details>

### [德阳市孝文化资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d)

索引公布日 2026-09-28。

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [德阳市人民代表大会及其常务委员会立法条例](原文/德阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 社会公开](条文补录1201.lean#L13) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 听取职责核对](条文补录2801.lean#L13) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 27 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 派员职责核对](条文补录2801.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 并列行为核对](条文补录2301.lean#L68) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L41) · [第 35 条 · 报告报送要求](条文补录2401.lean#L11) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 38 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 43 条 · 条件义务](条文补录401.lean#L54) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 45 条 · 阶段义务](条文补录501.lean#L15) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [47](德阳市人民代表大会及其常务委员会立法条例.lean#L13) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 50 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 53 条 · 可选办理方式](条文补录3101.lean#L54) · [第 54 条 · 可选决策程序](条文补录3101.lean#L68) · [第 55 条 · 日数余量](条文补录001.lean#L14) · [第 56 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 57 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 58 条 · 日数余量](条文补录001.lean#L28) · [第 59 条 · 通知告知要求](条文补录2401.lean#L37) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 及时办理](条文补录1201.lean#L26) · [第 65 条 · 条件义务](条文补录401.lean#L67) · [第 66 条 · 主体许可行为](条文补录901.lean#L25) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 条件义务](条文补录401.lean#L80) · [第 69 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [德阳市优化营商环境条例](原文/德阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [8](德阳市优化营商环境条例.lean#L11) · [第 9 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 10 条 · 可选办理方式](条文补录3101.lean#L82) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [17](德阳市优化营商环境条例.lean#L24) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 22 条 · 并列三项任务](条文补录1101.lean#L39) · [第 23 条 · 义务与禁止](条文补录601.lean#L14) · [第 24 条 · 并列四项任务](条文补录1101.lean#L52) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L32) · [第 29 条 · 加强工作](条文补录1701.lean#L25) · [第 30 条 · 条件许可行为](条文补录901.lean#L38) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 33 条 · 义务](行为规范001.lean#L36) · [第 34 条 · 并列义务](条文补录401.lean#L93) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 36 条 · 条件权利行使](条文补录901.lean#L51) · [37](德阳市优化营商环境条例.lean#L38) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L13) · [39](德阳市优化营商环境条例.lean#L51) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 42 条 · 及时办理](条文补录1201.lean#L39) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L13) · [45](德阳市优化营商环境条例.lean#L65) · [46](德阳市优化营商环境条例.lean#L85) · [47](德阳市优化营商环境条例.lean#L101) · [第 48 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 49 条 · 责任转致核对](条文补录3301.lean#L12) · [第 50 条 · 限期指令核对](条文补录2601.lean#L12) · [51](德阳市优化营商环境条例.lean#L119) · [第 52 条 · 何时开始施行](条文补录001.lean#L43) |
| [德阳市华强沟水库饮用水水源保护条例](原文/德阳市华强沟水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](德阳市华强沟水库饮用水水源保护条例.lean#L11) · [第 3 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 并列两项任务](条文补录1101.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L43) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 9 条 · 分项义务](条文补录301.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L47) · [第 11 条 · 义务](行为规范001.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L55) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 法律法规转致](条文补录1001.lean#L13) · [第 15 条 · 罚款区间](条文补录001.lean#L56) · [第 16 条 · 罚款区间](条文补录001.lean#L69) · [第 17 条 · 罚款区间](数值规则.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L82) · [第 19 条 · 任一情形](条文补录001.lean#L95) · [第 20 条 · 何时开始施行](条文补录14201.lean#L31) |
| [德阳市城市管理条例](原文/德阳市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](德阳市城市管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 规划方案核对](条文补录1401.lean#L13) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [13](德阳市城市管理条例.lean#L24) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [15](德阳市城市管理条例.lean#L42) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 两项禁止](条文补录601.lean#L40) · [第 18 条 · 禁止](行为规范001.lean#L62) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 禁止行为](条文补录001.lean#L115) · [21](德阳市城市管理条例.lean#L57) · [第 22 条 · 鼓励事项](条文补录1501.lean#L12) · [第 23 条 · 禁止行为](条文补录001.lean#L133) · [第 24 条 · 并列四项任务](条文补录1101.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 当时授权分支核对](条文补录3701.lean#L40) · [第 27 条 · 工作日数余量](条文补录001.lean#L151) · [第 28 条 · 义务](行为规范001.lean#L70) · [第 29 条 · 期限余量](数值规则.lean#L24) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L165) · [第 33 条 · 责令事项核对](条文补录2601.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L178) · [第 35 条 · 罚款区间](条文补录001.lean#L193) · [第 36 条 · 罚款区间](条文补录001.lean#L207) · [第 37 条 · 罚款区间](条文补录001.lean#L222) · [第 38 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 39 条 · 罚款区间](条文补录001.lean#L235) · [40](德阳市城市管理条例.lean#L74) · [第 41 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [42](德阳市城市管理条例.lean#L89) |
| [德阳市大气污染防治条例](原文/德阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L48) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 组织实施主体](条文补录2201.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L81) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 11 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [12](德阳市大气污染防治条例.lean#L11) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 14 条 · 直接负责事项](条文补录801.lean#L41) · [第 15 条 · 登记备案要求](条文补录2401.lean#L50) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L85) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [20](德阳市大气污染防治条例.lean#L26) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 义务](行为规范001.lean#L89) · [第 25 条 · 并列行为核对](条文补录2301.lean#L82) · [第 26 条 · 阶段义务](条文补录501.lean#L41) · [第 27 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 33 条 · 及时办理](条文补录1201.lean#L52) · [34](德阳市大气污染防治条例.lean#L41) · [第 35 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 37 条 · 义务与禁止](条文补录601.lean#L79) · [38](德阳市大气污染防治条例.lean#L58) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L52) · [40](德阳市大气污染防治条例.lean#L86) · [第 41 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 43 条 · 责任转致核对](条文补录3301.lean#L26) · [第 44 条 · 罚款区间](数值规则.lean#L38) · [第 45 条 · 罚款区间](条文补录001.lean#L248) · [第 46 条 · 罚款区间](条文补录001.lean#L262) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 48 条 · 何时开始施行](条文补录14402.lean#L14) |
| [德阳市文明行为促进条例](原文/德阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 义务](行为规范001.lean#L107) · [第 10 条 · 义务](行为规范001.lean#L111) · [第 11 条 · 义务](行为规范001.lean#L115) · [第 12 条 · 义务](行为规范001.lean#L119) · [第 13 条 · 义务](行为规范001.lean#L123) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 分项义务](条文补录301.lean#L83) · [第 16 条 · 分项义务](条文补录301.lean#L106) · [第 17 条 · 分项义务](条文补录301.lean#L127) · [第 18 条 · 分项义务](条文补录301.lean#L148) · [第 19 条 · 分项义务](条文补录301.lean#L170) · [第 20 条 · 分项义务](条文补录301.lean#L192) · [第 21 条 · 分项义务](条文补录301.lean#L213) · [第 22 条 · 分项义务](条文补录301.lean#L233) · [第 23 条 · 分项义务](条文补录301.lean#L252) · [24](德阳市文明行为促进条例.lean#L11) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 条件许可行为](条文补录901.lean#L64) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 31 条 · 并列四项任务](条文补录1101.lean#L117) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 33 条 · 义务](行为规范001.lean#L127) · [第 34 条 · 加强工作](条文补录1701.lean#L90) · [第 35 条 · 层级履行核对](条文补录4701.lean#L58) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 37 条 · 鼓励事项](条文补录1501.lean#L40) · [第 38 条 · 鼓励事项](条文补录1501.lean#L54) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 40 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [41](德阳市文明行为促进条例.lean#L42) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 43 条 · 任一情形](条文补录001.lean#L295) · [第 44 条 · 何时开始施行](条文补录14201.lean#L45) |
| [德阳市海绵城市建设管理条例](原文/德阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 8 条 · 义务](行为规范001.lean#L134) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 办理程度核对](条文补录2501.lean#L26) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L142) · [第 22 条 · 义务](行为规范001.lean#L146) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 24 条 · 责任转致核对](条文补录3301.lean#L68) · [25](德阳市海绵城市建设管理条例.lean#L11) · [第 26 条 · 处理依据转引核对](条文补录14401.lean#L11) · [27](德阳市海绵城市建设管理条例.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L313) |
| [德阳市物业管理条例](原文/德阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [4](德阳市物业管理条例.lean#L11) · [第 5 条 · 并列义务](条文补录401.lean#L171) · [第 6 条 · 分项义务](条文补录301.lean#L272) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 分项义务](条文补录301.lean#L296) · [第 9 条 · 义务](行为规范001.lean#L153) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 11 条 · 两项禁止](条文补录601.lean#L131) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 13 条 · 日数余量](条文补录001.lean#L326) · [第 14 条 · 数量下限](条文补录101.lean#L39) · [第 15 条 · 报告报送要求](条文补录2401.lean#L63) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 任一情形](条文补录001.lean#L341) · [第 18 条 · 数量上限](条文补录101.lean#L54) · [第 19 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 期限余量](数值规则.lean#L51) · [第 22 条 · 并列原则核对](条文补录1401.lean#L26) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 24 条 · 数量下限](条文补录101.lean#L67) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 制定编制主体](条文补录2201.lean#L25) · [第 27 条 · 制定文件](条文补录1601.lean#L90) · [第 28 条 · 制定文件](条文补录1601.lean#L103) · [第 29 条 · 罚款区间](条文补录001.lean#L358) · [第 30 条 · 何时开始施行](条文补录001.lean#L373) |
| [德阳市社区治理条例](原文/德阳市社区治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列两项任务](条文补录1101.lean#L130) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 组织活动](条文补录1701.lean#L103) · [第 6 条 · 并列六项任务](条文补录1101.lean#L143) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 8 条 · 并列两项任务](条文补录1101.lean#L156) · [第 9 条 · 并列两项任务](条文补录1101.lean#L169) · [第 10 条 · 并列两项任务](条文补录1101.lean#L182) · [第 11 条 · 协助职责核对](条文补录2801.lean#L65) · [第 12 条 · 并列四项任务](条文补录1101.lean#L195) · [第 13 条 · 并列义务](条文补录401.lean#L184) · [14](德阳市社区治理条例.lean#L11) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 20 条 · 法律法规转致](条文补录1001.lean#L52) · [第 21 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 22 条 · 何时开始施行](条文补录001.lean#L386) |
| [德阳市孝文化资源保护传承条例](原文/德阳市孝文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L96) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 层级职责核对](条文补录4701.lean#L13) · [第 9 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 分项禁止](条文补录301.lean#L64) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 16 条 · 结合情形核对](条文补录2701.lean#L38) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 责任转致核对](条文补录3301.lean#L54) · [第 22 条 · 罚款区间](条文补录001.lean#L280) · [第 23 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [24](施行日期.lean#L1) |
| [德阳市绵竹年画保护条例](原文/德阳市绵竹年画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L160) · [第 9 条 · 数量下限](条文补录101.lean#L80) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 11 条 · 条件义务](条文补录401.lean#L197) · [第 12 条 · 周期办理](条文补录1201.lean#L78) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 17 条 · 义务](行为规范001.lean#L164) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 19 条 · 义务](行为规范001.lean#L168) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 法律法规转致](条文补录1001.lean#L65) · [第 24 条 · 责令事项核对](条文补录2601.lean#L40) · [第 25 条 · 罚款区间](数值规则.lean#L66) · [第 26 条 · 任一情形](条文补录001.lean#L399) · [第 27 条 · 组织实施主体](条文补录2201.lean#L38) · [第 28 条 · 何时开始施行](条文补录14201.lean#L59) |
