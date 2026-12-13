# 益阳市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 416 / 416 个可计条号，其中 405 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [益阳市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929)

索引公布日 2025-06-21，施行日 2025-06-21。

> 第二十三条　市人民代表大会常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和本省的地方性法规相抵触，是否符合本市实际，地方性法规草案的体例、结构、用语是否规范。

[第 23 条 · 市人民代表大会常务委员会会议审议地方性法规案 · 查看 Lean 形式化](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会常务委员会会议审议地方性法规案。会议主要审查草案是否与宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市实际，以及体例、结构、用语是否规范。 -/
structure DraftReview where
  constitutionChecked : Bool
  statutesChecked : Bool
  administrativeRegulationsChecked : Bool
  provincialRegulationsChecked : Bool
  localConditionsChecked : Bool
  formChecked : Bool
  structureChecked : Bool
  wordingChecked : Bool

def coversPrincipalReviewMatters (review : DraftReview) : Bool :=
  review.constitutionChecked && review.statutesChecked &&
    review.administrativeRegulationsChecked && review.provincialRegulationsChecked &&
    review.localConditionsChecked && review.formChecked &&
    review.structureChecked && review.wordingChecked

theorem reviewCoversProvincialRegulations (review : DraftReview)
    (h : coversPrincipalReviewMatters review = true) :
    review.provincialRegulationsChecked = true := by
  simp only [coversPrincipalReviewMatters, Bool.and_eq_true] at h
  exact h.1.1.1.1.2

example : coversPrincipalReviewMatters ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide

example : coversPrincipalReviewMatters ⟨true, true, true, false, true, true, true, true⟩ =
    false := by decide
```

</details>

> 第四十九条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 49 条 · 法规案未获通过后的重新提出及审议机关 · 查看 Lean 形式化](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案未获通过后的重新提出及审议机关。交付全体会议表决未获通过，且提案人认为必须制定时，可按程序重提；原未获市人大通过的应提请市人大审议决定 -/
inductive ReconsideringBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def resubmissionBody (originalBody : ReconsideringBody)
    (rejectedAtPlenary sponsorDeemsNecessary followsProcedure : Bool) :
    Option ReconsideringBody :=
  if rejectedAtPlenary && sponsorDeemsNecessary && followsProcedure then
    some originalBody
  else none

theorem assemblyReconsidersItsRejectedBill :
    resubmissionBody .assembly true true true = some .assembly := by decide

example : resubmissionBody .standingCommittee true true true =
    some .standingCommittee := by decide
example : resubmissionBody .assembly true false true = none := by decide
```

</details>

> 第五十七条　地方性法规不溯及既往，但为了更好地保护公民、法人和其他组织的权益而作的特别规定除外。

[第 57 条 · 地方性法规原则上不溯及既往的例外 · 查看 Lean 形式化](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规原则上不溯及既往的例外。为更好保护有关主体权益而作的特别规定属于该条溯及既往例外 -/
def qualifiesForRetroactivityException
    (specialProvision madeForBetterProtection : Bool) : Bool :=
  specialProvision && madeForBetterProtection

theorem betterProtectionAloneDoesNotTriggerException :
    qualifiesForRetroactivityException false true = false := by decide

example : qualifiesForRetroactivityException true true = true := by decide
example : qualifiesForRetroactivityException true false = false := by decide
```

</details>

### [益阳市农村村民住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d)

索引公布日 2021-11-08，施行日 2022-03-01。

> 第十条　农村村民一户只能拥有一处宅基地。每一户宅基地占地面积使用耕地不超过一百三十平方米，使用荒山荒地不超过二百一十平方米，使用原宅基地等其他土地不超过一百八十平方米。

[第 10 条 · 宅基地数量和面积 · 查看 Lean 形式化](益阳市农村村民住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宅基地数量和面积。每户最多一处宅基地；耕地、荒山荒地及其他土地适用三档面积上限。 -/
inductive LandKind where
  | cultivated | barren | other

def plotAreaLimit : LandKind → Nat
  | .cultivated => 130
  | .barren => 210
  | .other => 180

def withinPlotLimits (plotCount area : Nat) (kind : LandKind) : Bool :=
  decide (plotCount ≤ 1 ∧ area ≤ plotAreaLimit kind)

theorem cultivated_land_boundary :
    withinPlotLimits 1 130 .cultivated = true ∧ withinPlotLimits 1 131 .cultivated = false := by decide

example : withinPlotLimits 1 210 .barren = true := by decide
example : withinPlotLimits 2 180 .other = false := by decide
```

</details>

> 第十二条　允许进城落户的村民依法自愿有偿退出宅基地，鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅。

[第 12 条 · 自愿有偿退出及闲置资源利用 · 查看 Lean 形式化](益阳市农村村民住房建设管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿有偿退出及闲置资源利用。进城落户村民可以依法自愿有偿退出宅基地；鼓励集体经济组织及成员盘活闲置宅基地或闲置住宅。 -/
def qualifiesForUrbanSettlementWithdrawal
    (settledInCity lawful voluntary compensated : Bool) : Bool :=
  settledInCity && lawful && voluntary && compensated

def idleReuseEncouraged (collectiveOrMember idlePlot idleDwelling : Bool) : Bool :=
  collectiveOrMember && (idlePlot || idleDwelling)

theorem withdrawal_requires_voluntariness :
    qualifiesForUrbanSettlementWithdrawal true true false true = false := rfl

example : qualifiesForUrbanSettlementWithdrawal true true true true = true := rfl
example : qualifiesForUrbanSettlementWithdrawal true true true false = false := rfl
example : idleReuseEncouraged true false true = true := rfl
example : idleReuseEncouraged true false false = false := rfl
```

</details>

### [益阳市城市规划区山体水体保护条例](https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f)

索引公布日 2016-12-23，施行日 2017-07-01。

> 第三条　山体水体保护坚持政府主导、科学规划、保护优先、综合治理、公众参与、损害担责的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](益阳市城市规划区山体水体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。保护方案以六项原则为依据。 -/
def mountainWaterPrinciples (governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability : Bool) : Bool :=
  governmentLed && scienceBasedPlanning && protectionFirst && integratedManagement && publicParticipation && damageAccountability

theorem mountainWaterPrinciplesRequiresPublicParticipation (governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability : Bool)
    (h : mountainWaterPrinciples governmentLed scienceBasedPlanning protectionFirst integratedManagement publicParticipation damageAccountability = true) : publicParticipation = true := by
  cases publicParticipation <;> simp_all [mountainWaterPrinciples]

example : mountainWaterPrinciples true true true true true true = true := by decide
example : mountainWaterPrinciples true true true true false true = false := by decide
```

</details>

### [益阳市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d)

索引公布日 2020-10-20，施行日 2020-11-01。

> 第十五条　房屋建筑及其附属设施建设工程施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：
> （一）建筑施工脚手架外侧设置符合标准的密目防尘安全网或者防尘布，拆除脚手架及密目防尘安全网或防尘布时采取喷淋、洒水等防尘措施；
> （二）对楼层、高处平台等进行建筑垃圾清理时，采取喷淋、洒水等防尘措施；楼层内清扫出的建筑垃圾，应当密闭清运，禁止高空抛掷、扬撒。

[第 15 条 · 第二项楼层内清扫出的建筑垃圾 · 查看 Lean 形式化](益阳市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项楼层内清扫出的建筑垃圾。楼层垃圾清理须防尘，清扫出的垃圾须密闭清运且不得高空抛掷、扬撒 -/
def floorWasteMeetsDustRules (dustMeasures sealedTransport highThrow scattering : Bool) : Bool :=
  dustMeasures && sealedTransport && !highThrow && !scattering

theorem floorWasteRequiresSealedTransport (dustMeasures highThrow scattering : Bool) :
    floorWasteMeetsDustRules dustMeasures false highThrow scattering = false := by
  cases dustMeasures <;> rfl

example : floorWasteMeetsDustRules true true false false = true := by decide
example : floorWasteMeetsDustRules true true false true = false := by decide
```

</details>

> 第三十九条　违反本条例规定，建筑施工或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染以及拒不执行重污染天气应急措施的，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。

[第 39 条 · 按日连续处罚的程序条件及起算日 · 查看 Lean 形式化](益阳市扬尘污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按日连续处罚的程序条件及起算日。对本条所列违法情形，已罚款、责令改正且拒不改正时，作出处罚决定的机关可以从次日起按原额连续日罚 -/
def dailyPenaltyTerms (coveredViolation alreadyFined orderedToCorrect refusesCorrection : Bool)
    (orderDay originalFine : Nat) : Option (Nat × Nat) :=
  if coveredViolation && alreadyFined && orderedToCorrect && refusesCorrection then
    some (orderDay + 1, originalFine)
  else none

theorem noDailyPenaltyWithoutRefusal (coveredViolation alreadyFined orderedToCorrect : Bool)
    (orderDay originalFine : Nat) :
    dailyPenaltyTerms coveredViolation alreadyFined orderedToCorrect false orderDay originalFine =
      none := by
  simp [dailyPenaltyTerms]

example : dailyPenaltyTerms true true true true 10 2000 = some (11, 2000) := by decide
example : dailyPenaltyTerms true false true true 10 2000 = none := by decide
```

</details>

### [益阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a)

索引公布日 2021-04-15，施行日 2021-05-01。

> 第十条　禁止下列影响公共环境的不文明行为：
> （一）随地吐痰，随地便溺;
> （二）乱吐口香糖、槟榔渣、甘蔗渣等食物残渣；
> （三）乱倒垃圾，乱扔果皮、纸屑、烟头、包装盒（袋）等废弃物；
> （四）破坏、损毁、占用城市花草树木、公共设施；
> （五）在城市建筑物、设施以及树木上涂写或者张挂、张贴小广告；
> （六）擅自在街道两侧和公共场地搭建建筑物、构筑物或者其他设施；
> （七）在室外或者公共设施上悬挂、摆放有碍市容的物品；
> （八）以刻划、涂污或者其他方式损坏文物古迹、旅游设施；
> （九）在室内公共场所和公共交通工具等禁止吸烟的场所吸烟；
> （十）违反规定燃放烟花爆竹；
> （十一）露天焚烧秸秆、落叶、垃圾等易产生烟尘污染的物质，或者在禁止区域露天烧烤、焚烧祭祀用品；
> （十二）使用音响器材等设备造成噪音污染。

[第 10 条 · 第六项在街道两侧和公共场地擅自搭建 · 查看 Lean 形式化](益阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项在街道两侧和公共场地擅自搭建。以地点、搭建行为和是否擅自为要件界定本项所禁行为 -/
def prohibitedPublicConstruction
    (alongStreet inPublicSpace constructs unauthorized : Bool) : Bool :=
  (alongStreet || inPublicSpace) && constructs && unauthorized

theorem locationLimitsUnauthorizedConstructionRule (constructs unauthorized : Bool) :
    prohibitedPublicConstruction false false constructs unauthorized = false := by rfl

example : prohibitedPublicConstruction false true true true = true := by decide
example : prohibitedPublicConstruction true false true false = false := by decide
```

</details>

> 第十九条　市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：
> （一）文化、广播电视等部门应当加强公共文化服务，规划、引导公共文化产品创作、推广和宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序；
> （二）教育部门应当将文明行为培养纳入教育教学内容，制定文明行为守则，开展文明行为实践活动，加强师德师风建设，提升师生文明素养；
> （三）自然资源和规划、生态环境、住房和城乡建设、农业农村、城市管理和综合执法等部门应当对损害公共环境、公共设施、城乡绿化等不文明行为加强监管，及时劝阻、有效制止并依法查处；
> （四）公安机关交通管理、交通运输管理等部门应当加强道路交通标识标牌、技术监控设施建设和文明出行宣传，及时制止交通不文明行为，查处交通违法行为；
> （五）卫生健康部门应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，优化服务流程，改善医疗服务质量，加强医患沟通，维护公平就医环境；开展健康教育和爱国卫生运动，提高公民健康素养；
> （六）市场监管、商务、旅游等部门应当维护市场秩序，规范行业文明服务，制止不文明经营行为，依法查处欺诈消费者等违法经营行为；
> （七）民政部门应当加强移风易俗工作，推进婚丧礼俗改革和殡葬改革，加强志愿服务指导，倡导文明新风，依法制止和纠正相关不文明行为；
> （八）互联网信息管理等部门应当加强网络生态治理，净化网络环境，推动网络文明建设。

[第 19 条 · 第二项教育部门职责中的三类可分别核验事项 · 查看 Lean 形式化](益阳市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项教育部门职责中的三类可分别核验事项。在教育教学中纳入文明行为培养，制定文明行为守则，并开展实践活动 -/
def educationMeasuresComplete
    (includedInTeaching codeIssued practicalActivities : Bool) : Bool :=
  includedInTeaching && codeIssued && practicalActivities

theorem educationActivitiesCannotReplaceCode (includedInTeaching practicalActivities : Bool) :
    educationMeasuresComplete includedInTeaching false practicalActivities = false := by
  cases includedInTeaching <;> rfl

example : educationMeasuresComplete true true true = true := by decide
example : educationMeasuresComplete true true false = false := by decide
```

</details>

### [益阳市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603)

索引公布日 2025-01-22，施行日 2025-03-01。

> 第四条　市、县（市）人民政府自然资源和规划部门应当依据停车设施专项规划和年度建设计划，将停车设施建设用地纳入土地供应计划，并会同城市管理、公安机关交通管理、住房和城乡建设等部门，根据城市交通发展情况和停车需求，制定建设项目停车设施配建标准，报本级人民政府批准后公布实施。
> 市、县（市）人民政府自然资源和规划部门应当根据城市发展和道路交通变化情况，适时组织对建设项目停车设施配建标准进行评估、调整，并按照前款规定报批和公布。

[第 4 条 · 建设项目停车设施配建标准公布实施程序 · 查看 Lean 形式化](益阳市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目停车设施配建标准公布实施程序。自然资源和规划部门会同有关部门制定标准，经本级人民政府批准后公布实施。 -/
def parkingStandardProcedure (jointlyPrepared approvedBySameLevelGovernment published : Bool) : Bool :=
  jointlyPrepared && approvedBySameLevelGovernment && published

theorem parkingStandardProcedureRequiresApprovedBySameLevelGovernment (jointlyPrepared approvedBySameLevelGovernment published : Bool)
    (h : parkingStandardProcedure jointlyPrepared approvedBySameLevelGovernment published = true) : approvedBySameLevelGovernment = true := by
  cases approvedBySameLevelGovernment <;> simp_all [parkingStandardProcedure]

example : parkingStandardProcedure true true true = true := by decide
example : parkingStandardProcedure true false true = false := by decide
```

</details>

### [益阳市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5)

索引公布日 2022-10-11，施行日 2023-03-01。

> 第三条　生活垃圾分类管理遵循政府主导、全民参与、城乡统筹、因地制宜、示范引领、循序渐进的原则。

[第 3 条 · 分类管理原则 · 查看 Lean 形式化](益阳市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类管理原则。生活垃圾分类管理遵循六项原则。 -/
def wasteManagementPrinciples (governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress : Bool) : Bool :=
  governmentLed && universalParticipation && urbanRuralCoordination && localAdaptation && demonstration && gradualProgress

theorem wasteManagementPrinciplesRequiresUrbanRuralCoordination (governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress : Bool)
    (h : wasteManagementPrinciples governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress = true) : urbanRuralCoordination = true := by
  cases urbanRuralCoordination <;> simp_all [wasteManagementPrinciples]

example : wasteManagementPrinciples true true true true true true = true := by decide
example : wasteManagementPrinciples true true false true true true = false := by decide
```

</details>

> 第九条　单位和个人应当自觉遵守生活垃圾减量与分类的规定，减少生活垃圾产生，进行分类投放，按照"谁产生、谁负责、谁付费"的原则，履行生活垃圾产生者义务，并有权对违反生活垃圾分类管理规定的行为进行劝阻、投诉和举报。

[第 9 条 · 产生者义务 · 查看 Lean 形式化](益阳市生活垃圾分类管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生者义务。单位和个人应当减少生活垃圾产生、分类投放，并依产生者责任原则承担费用。 -/
def generatorObligations (reducesWaste sortsWaste paysAsGenerator : Bool) : Bool :=
  reducesWaste && sortsWaste && paysAsGenerator

theorem generatorObligationsRequiresSortsWaste (reducesWaste sortsWaste paysAsGenerator : Bool)
    (h : generatorObligations reducesWaste sortsWaste paysAsGenerator = true) : sortsWaste = true := by
  cases sortsWaste <;> simp_all [generatorObligations]

example : generatorObligations true true true = true := by decide
example : generatorObligations true false true = false := by decide
```

</details>

> 第十四条　本市生活垃圾分为以下四大基本类型：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括废纸、废塑料、废金属、废玻璃、废织物等；
> （二）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括居民日常生活中产生的废荧光灯管、废温度计、废血压计、电子类危险废物、废药品、废杀虫剂和消毒剂及其容器、废油漆和溶剂及其容器、废矿物油及其容器、废胶片及废相纸、废镍镉电池、废氧化汞电池等；
> （三）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活过程中产生的食材废料、剩菜剩饭等家庭厨余垃圾，餐馆、酒店、食堂和食品生产经营者在食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃油脂等餐厨垃圾，以及农贸市场产生的果蔬菜皮等其他厨余垃圾；
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
> 除上述四大类外，废旧家具、家用电器等大件垃圾应当单独分类。
> 市、县（市、区）人民政府应当结合本地实际情况以及生活垃圾的产生特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定生活垃圾分类指导目录和操作细则，并向社会公布。

[第 14 条 · 分类指导目录和操作细则 · 查看 Lean 形式化](益阳市生活垃圾分类管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类指导目录和操作细则。市、县（市、区）人民政府组织制定分类指导目录和操作细则，并向社会公布。 -/
def classificationGuidance (catalogPrepared rulesPrepared publiclyReleased : Bool) : Bool :=
  catalogPrepared && rulesPrepared && publiclyReleased

theorem classificationGuidanceRequiresPubliclyReleased (catalogPrepared rulesPrepared publiclyReleased : Bool)
    (h : classificationGuidance catalogPrepared rulesPrepared publiclyReleased = true) : publiclyReleased = true := by
  cases publiclyReleased <;> simp_all [classificationGuidance]

example : classificationGuidance true true true = true := by decide
example : classificationGuidance true true false = false := by decide
```

</details>

### [益阳市畜禽水产养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5)

索引公布日 2019-12-02，施行日 2020-07-01。

> 第四条　市、县（市、区）人民政府组织领导本行政区域内畜禽、水产养殖污染防治工作，采取有效措施，加大畜禽、水产养殖污染防治资金投入和政策引导，扶持畜禽、水产养殖污染防治以及养殖废弃物综合利用。
> 乡镇人民政府、街道办事处负责组织实施本辖区内畜禽、水产养殖污染防治以及畜禽、水产养殖废弃物综合利用工作，加强畜禽、水产养殖污染防治的日常监督管理，协助有关部门做好其他相关工作。
> 益阳高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会在职权范围内履行畜禽、水产养殖污染防治职责。

[第 4 条 · 乡镇人民政府和街道办事处职责 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民政府和街道办事处职责。乡镇人民政府、街道办事处组织实施污染防治和废弃物综合利用，加强日常监督管理并协助有关部门。 -/
def localPollutionDuties (organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments : Bool) : Bool :=
  organizesPrevention && organizesWasteUtilization && strengthensDailyOversight && assistsDepartments

theorem localPollutionDutiesRequiresStrengthensDailyOversight (organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments : Bool)
    (h : localPollutionDuties organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments = true) : strengthensDailyOversight = true := by
  cases strengthensDailyOversight <;> simp_all [localPollutionDuties]

example : localPollutionDuties true true true true = true := by decide
example : localPollutionDuties true true false true = false := by decide
```

</details>

> 第十六条　水产养殖者应当建有与养殖规模相匹配的养殖设施，
> 配备与养殖生物总量相适应的电力、增氧设施，在集中连片的池塘养殖区还要建设与养殖尾水排放总量相适应的尾水处理设施，并确保设施正常运行。

[第 16 条 · 集中连片池塘养殖区尾水设施 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中连片池塘养殖区尾水设施。集中连片池塘养殖区须建设与尾水排放总量相适应的处理设施并确保正常运行。 -/
def pondTreatmentRequirement (contiguous suitableTreatment normalOperation : Bool) : Bool :=
  !contiguous || (suitableTreatment && normalOperation)

theorem contiguousPondsRequireOperatingTreatment (suitableTreatment normalOperation : Bool)
    (h : pondTreatmentRequirement true suitableTreatment normalOperation = true) :
    normalOperation = true := by
  cases suitableTreatment <;> cases normalOperation <;> simp_all [pondTreatmentRequirement]

example : pondTreatmentRequirement true true true = true := by decide
example : pondTreatmentRequirement true true false = false := by decide
```

</details>

> 第十八条　禁止向环境直接排放未经处理的畜禽、水产养殖废弃物。
> 禁止通过私设暗管、渗井、渗坑、裂隙、溶洞，或者不正常运行污染防治配套设施等方式排放畜禽、水产养殖废弃物。

[第 18 条 · 禁止未经处理直接排放 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止未经处理直接排放。禁止向环境直接排放未经处理的养殖废弃物。 -/
def untreatedReleaseProhibited (directIntoEnvironment treated : Bool) : Bool :=
  directIntoEnvironment && !treated

theorem treatedReleaseOutsideFirstParagraphBan (directIntoEnvironment : Bool) :
    untreatedReleaseProhibited directIntoEnvironment true = false := by
  cases directIntoEnvironment <;> rfl

example : untreatedReleaseProhibited true false = true := by decide
example : untreatedReleaseProhibited true true = false := by decide
```

</details>

> 第十九条　经营、使用饲料和饲料添加剂、兽药、渔药应当符合国家、省有关规定。禁止经营、使用假冒伪劣的饲料和饲料添加剂、兽药、渔药以及国家规定禁止的药品、其他化合物和生物制剂。

[第 19 条 · 饲料经营、使用的规范要求 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲料经营、使用的规范要求。饲料经营、使用应符合国家和省有关规定，禁止经营和使用假冒伪劣饲料。 -/
def feedRequirements (compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed : Bool) : Bool :=
  compliesWithNationalRules && compliesWithProvincialRules && excludesCounterfeitAndSubstandardFeed

theorem feedRequirementsRequiresExcludesCounterfeitAndSubstandardFeed (compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed : Bool)
    (h : feedRequirements compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed = true) : excludesCounterfeitAndSubstandardFeed = true := by
  cases excludesCounterfeitAndSubstandardFeed <;> simp_all [feedRequirements]

example : feedRequirements true true true = true := by decide
example : feedRequirements true true false = false := by decide
```

</details>

> 第二十三条　水产养殖者应当做好水产养殖生产记录，真实载明养殖种类、密度、苗种来源及生长情况；饲料、鱼药来源及使用情况；水产养殖尾水处理设施运行情况；水质变化；病死的鱼及其他水生生物废弃物无害化处理情况等内容。

[第 23 条 · 水产养殖生产记录的尾水设施运行及水质变化事项 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖生产记录的尾水设施运行及水质变化事项。记录应真实载明尾水处理设施运行情况和水质变化。 -/
def aquacultureRecordEntries (accurateTreatmentOperation accurateWaterQualityChanges : Bool) : Bool :=
  accurateTreatmentOperation && accurateWaterQualityChanges

theorem aquacultureRecordEntriesRequiresAccurateWaterQualityChanges (accurateTreatmentOperation accurateWaterQualityChanges : Bool)
    (h : aquacultureRecordEntries accurateTreatmentOperation accurateWaterQualityChanges = true) : accurateWaterQualityChanges = true := by
  cases accurateWaterQualityChanges <;> simp_all [aquacultureRecordEntries]

example : aquacultureRecordEntries true true = true := by decide
example : aquacultureRecordEntries true false = false := by decide
```

</details>

> 第二十五条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体、鱼和其他水生生物等，应当按照有关法律法规和国务院相关主管部门的规定，进行无害化处理，严禁随意处置。
> 兽药、渔药包装及其他废弃物应当按照法律、法规和城乡环境综合治理的有关要求收集处理，严禁随意丢弃，造成环境污染。

[第 25 条 · 兽药、渔药包装废弃物收集处理 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兽药、渔药包装废弃物收集处理。兽药、渔药包装应按法规和城乡环境综合治理要求收集处理。 -/
def packagingWasteHandled (collectedAsRequired processedAsRequired : Bool) : Bool :=
  collectedAsRequired && processedAsRequired

theorem packagingWasteHandledRequiresProcessedAsRequired (collectedAsRequired processedAsRequired : Bool)
    (h : packagingWasteHandled collectedAsRequired processedAsRequired = true) : processedAsRequired = true := by
  cases processedAsRequired <;> simp_all [packagingWasteHandled]

example : packagingWasteHandled true true = true := by decide
example : packagingWasteHandled true false = false := by decide
```

</details>

> 第二十七条　市、县（市、区）人民政府应当在水产养殖禁养区、限养区水域开展水生生物资源的增殖放流活动，促进水产养殖禁养区、限养区的水环境持续修复和改善。

[第 27 条 · 水环境修复行政职责适用水域 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水环境修复行政职责适用水域。市、县（市、区）人民政府的本条水环境修复职责覆盖水产养殖禁养区和限养区水域。 -/
inductive RestorationWater
  | prohibitedAquaculture
  | restrictedAquaculture
  | other
  deriving DecidableEq

def restorationDutyApplies (water : RestorationWater) : Bool :=
  decide (water = .prohibitedAquaculture ∨ water = .restrictedAquaculture)

theorem restrictedAquacultureWatersCovered :
    restorationDutyApplies .restrictedAquaculture = true := by decide

example : restorationDutyApplies .prohibitedAquaculture = true := by decide
example : restorationDutyApplies .other = false := by decide
```

</details>

> 第四十二条　畜禽养殖规模年出栏生猪不足十头或者折算为同等养殖量的其他畜禽的养殖户，应当根据污染防治规定，通过自行处理或者委托他人处理等方式，采取有效的污染防治措施，防止造成环境污染。

[第 42 条 · 小规模养殖户污染防治措施 · 查看 Lean 形式化](益阳市畜禽水产养殖污染防治条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小规模养殖户污染防治措施。年出栏生猪不足十头或其他畜禽折算为同等养殖量的养殖户，应采取符合法规的有效污染防治措施。计数采用年出栏生猪折算量。 -/
def smallFarmMeasures (annualEquivalentHogs : Nat) (effectiveLawfulMeasures : Bool) : Bool :=
  !decide (annualEquivalentHogs < 10) || effectiveLawfulMeasures

theorem nineEquivalentHogsRequireEffectiveMeasures (effectiveLawfulMeasures : Bool)
    (h : smallFarmMeasures 9 effectiveLawfulMeasures = true) :
    effectiveLawfulMeasures = true := by
  cases effectiveLawfulMeasures <;> simp_all [smallFarmMeasures]

example : smallFarmMeasures 9 true = true := by decide
example : smallFarmMeasures 9 false = false := by decide
example : smallFarmMeasures 10 false = true := by decide
```

</details>

### [益阳市餐饮业油烟污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc)

索引公布日 2024-10-25，施行日 2025-03-01。

> 第八条　房地产开发企业在预售、销售住宅楼和未配套设立专用烟道的商业楼、商住综合楼以及商住综合楼内与居住层相邻的商业楼层时，应当书面告知买受人不得用于开设产生油烟、异味、废气的餐饮业经营项目。
> 本规定第六条第二款规定的禁止场所范围内的业主，在出租或者出借房屋时应当明确告知承租人或者借用人不得用于开设产生油烟、异味、废气的餐饮业经营项目。
> 物业服务人对物业服务区域内违反本规定第六条第二款规定的行为应当劝阻、制止，劝阻、制止无效的及时向乡镇人民政府、街道办事处或者城市管理和综合执法部门等报告并协助处理。

[第 8 条 · 交易告知及物业处置 · 查看 Lean 形式化](益阳市餐饮业油烟污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交易告知及物业处置。开发企业在指定楼层或楼栋售房时书面告知；禁止场所业主出租或出借时明确告知；物业区域内违规劝阻制止无效时及时报告并协助处理。 -/
inductive Premises where
  | residential | commercial | mixedUseBuilding | commercialFloorInMixedUse | other
  deriving DecidableEq

def developerWrittenNoticeRequired
    (preSaleOrSale : Bool) (premises : Premises) (dedicatedFlue adjacentToHousing : Bool) : Bool :=
  preSaleOrSale && (match premises with
    | .residential => true
    | .commercial | .mixedUseBuilding => !dedicatedFlue
    | .commercialFloorInMixedUse => adjacentToHousing
    | .other => false)

def ownerExpressNoticeRequired (inProhibitedPremises rentOrLend : Bool) : Bool :=
  inProhibitedPremises && rentOrLend

def propertyInterventionRequired (violationInServiceArea : Bool) : Bool :=
  violationInServiceArea

def propertyReportAndAssistRequired (violationInServiceArea interventionFailed : Bool) : Bool :=
  propertyInterventionRequired violationInServiceArea && interventionFailed

theorem failed_intervention_requires_reporting_and_assistance :
    propertyReportAndAssistRequired true true = true := rfl

example : propertyReportAndAssistRequired true false = false := rfl
example : developerWrittenNoticeRequired true .commercial false false = true := rfl
example : developerWrittenNoticeRequired true .commercialFloorInMixedUse true false = false := rfl
example : ownerExpressNoticeRequired true true = true := rfl
example : ownerExpressNoticeRequired false true = false := rfl
```

</details>

### [益阳市家政服务若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362)

索引公布日 2025-12-10。

> 第十七条　本规定自2026年2月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [益阳市人民代表大会及其常务委员会制定地方性法规条例](原文/益阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 10 条 · 派员职责核对](条文补录2801.lean#L26) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L38) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [23](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L60) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 报告报送要求](条文补录2401.lean#L11) · [第 29 条 · 数量下限](条文补录101.lean#L51) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 31 条 · 主体许可行为](条文补录901.lean#L12) · [第 32 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 33 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 34 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 35 条 · 过半数](条文补录101.lean#L62) · [第 36 条 · 可选决策程序](条文补录3101.lean#L40) · [第 37 条 · 期限余量](数值规则.lean#L11) · [第 38 条 · 日数余量](条文补录001.lean#L27) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 40 条 · 决定审批主体](条文补录2201.lean#L25) · [第 41 条 · 日数余量](条文补录001.lean#L42) · [第 42 条 · 公示公开要求](条文补录2401.lean#L24) · [第 43 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 44 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 45 条 · 义务](行为规范001.lean#L23) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [第 47 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 48 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [49](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 50 条 · 报告报送要求](条文补录2401.lean#L50) · [第 51 条 · 期间授权分支核对](条文补录3701.lean#L26) · [第 52 条 · 条件义务](条文补录401.lean#L41) · [第 53 条 · 日数余量](条文补录001.lean#L55) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [第 55 条 · 义务](行为规范001.lean#L27) · [第 56 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [57](益阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L35) · [第 58 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [益阳市农村村民住房建设管理条例](原文/益阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 协助职责核对](条文补录2801.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 组织实施主体](条文补录2201.lean#L38) · [第 7 条 · 条件义务](条文补录401.lean#L54) · [第 8 条 · 规划方案核对](条文补录1401.lean#L39) · [第 9 条 · 数量下限](条文补录101.lean#L77) · [10](益阳市农村村民住房建设管理条例.lean#L11) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L26) · [12](益阳市农村村民住房建设管理条例.lean#L33) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 15 条 · 任一情形](条文补录001.lean#L70) · [第 16 条 · 分项义务](条文补录301.lean#L30) · [第 17 条 · 工作日数余量](条文补录001.lean#L88) · [第 18 条 · 工作日数余量](条文补录001.lean#L104) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 20 条 · 期限余量](数值规则.lean#L24) · [第 21 条 · 数量上限](条文补录101.lean#L88) · [第 22 条 · 层级履行核对](条文补录4701.lean#L13) · [第 23 条 · 并列四项任务](条文补录1101.lean#L13) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L34) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 27 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 30 条 · 日数余量](条文补录001.lean#L117) · [第 31 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 32 条 · 限期指令核对](条文补录2601.lean#L12) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 37 条 · 何时开始施行](条文补录14201.lean#L14) |
| [益阳市城市规划区山体水体保护条例](原文/益阳市城市规划区山体水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](益阳市城市规划区山体水体保护条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L41) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 公告发布主体](条文补录2201.lean#L51) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 禁止行为](条文补录001.lean#L130) · [第 18 条 · 禁止行为](条文补录001.lean#L148) · [第 19 条 · 义务](行为规范001.lean#L45) · [第 20 条 · 义务](行为规范001.lean#L49) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 办理管理主体](条文补录2201.lean#L64) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L53) · [第 26 条 · 任一情形](条文补录001.lean#L167) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 28 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) |
| [益阳市扬尘污染防治条例](原文/益阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 直接负责事项](条文补录801.lean#L41) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [15](益阳市扬尘污染防治条例.lean#L11) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 21 条 · 并列行为核对](条文补录2301.lean#L82) · [第 22 条 · 并列行为核对](条文补录2301.lean#L96) · [第 23 条 · 清单义务适用](条文补录2001.lean#L55) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L95) · [第 29 条 · 义务](行为规范001.lean#L99) · [第 30 条 · 立即办理](条文补录1201.lean#L13) · [第 31 条 · 并列三项任务](条文补录1101.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L103) · [第 33 条 · 分句条件义务](条文补录601.lean#L66) · [第 34 条 · 条件义务](条文补录401.lean#L80) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 任一情形](条文补录001.lean#L243) · [第 37 条 · 罚款区间](数值规则.lean#L37) · [第 38 条 · 任一情形](条文补录001.lean#L260) · [39](益阳市扬尘污染防治条例.lean#L28) · [第 40 条 · 组织实施主体](条文补录2201.lean#L77) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 43 条 · 何时开始施行](条文补录001.lean#L278) |
| [益阳市文明行为促进条例](原文/益阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L86) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 首项核对政策支持](条文补录17501.lean#L12) · [10](益阳市文明行为促进条例.lean#L11) · [第 11 条 · 禁止行为](条文补录001.lean#L291) · [第 12 条 · 禁止行为](条文补录001.lean#L312) · [第 13 条 · 义务](行为规范001.lean#L114) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 17 条 · 并列四项任务](条文补录1101.lean#L78) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L51) · [19](益阳市文明行为促进条例.lean#L38) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 22 条 · 鼓励事项](条文补录1501.lean#L54) · [第 23 条 · 如实提供](条文补录1201.lean#L26) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 罚款区间](数值规则.lean#L51) · [第 27 条 · 罚款区间](条文补录001.lean#L331) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L344) · [第 30 条 · 罚款区间](条文补录001.lean#L357) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 35 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 36 条 · 何时开始施行](条文补录001.lean#L370) |
| [益阳市机动车停车管理条例](原文/益阳市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603) | 17 | [第 1 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 3 条 · 分句条件义务](条文补录601.lean#L79) · [4](益阳市机动车停车管理条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L121) · [第 6 条 · 罚款区间](条文补录001.lean#L383) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 条件禁止](条文补录401.lean#L93) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L399) · [第 12 条 · 加强工作](条文补录1701.lean#L38) · [第 13 条 · 列举情形之一](条文补录301.lean#L102) · [第 14 条 · 数量下限](条文补录101.lean#L99) · [第 15 条 · 罚款区间](数值规则.lean#L64) · [第 16 条 · 法律法规转致](条文补录1001.lean#L52) · [第 17 条 · 何时开始施行](条文补录001.lean#L415) |
| [益阳市生活垃圾分类管理条例](原文/益阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [3](益阳市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 组织开展活动](条文补录1701.lean#L51) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [9](益阳市生活垃圾分类管理条例.lean#L26) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [14](益阳市生活垃圾分类管理条例.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L128) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L123) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [第 20 条 · 分项义务](条文补录301.lean#L145) · [第 21 条 · 条件许可行为](条文补录901.lean#L38) · [第 22 条 · 分项义务](条文补录301.lean#L165) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 周期办理](条文补录1201.lean#L39) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 26 条 · 罚款区间](条文补录001.lean#L428) · [第 27 条 · 罚款区间](条文补录001.lean#L442) · [第 28 条 · 罚款区间](数值规则.lean#L83) · [第 29 条 · 责任转致核对](条文补录3301.lean#L82) · [第 30 条 · 何时开始施行](条文补录001.lean#L455) |
| [益阳市畜禽水产养殖污染防治条例](原文/益阳市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L187) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](益阳市畜禽水产养殖污染防治条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L135) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 并列公开核对](条文补录2301.lean#L110) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [16](益阳市畜禽水产养殖污染防治条例.lean#L28) · [第 17 条 · 配套多阶段核对](条文补录5601.lean#L11) · [18](益阳市畜禽水产养殖污染防治条例.lean#L45) · [19](益阳市畜禽水产养殖污染防治条例.lean#L61) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L90) · [23](益阳市畜禽水产养殖污染防治条例.lean#L76) · [第 24 条 · 及时办理](条文补录1201.lean#L52) · [25](益阳市畜禽水产养殖污染防治条例.lean#L91) · [第 26 条 · 可选办理方式](条文补录3101.lean#L54) · [27](益阳市畜禽水产养殖污染防治条例.lean#L107) · [第 28 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 29 条 · 并列三项任务](条文补录1101.lean#L117) · [第 30 条 · 加强工作](条文补录1701.lean#L77) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 34 条 · 罚款区间](条文补录001.lean#L468) · [第 35 条 · 罚款区间](条文补录001.lean#L481) · [第 36 条 · 罚款区间](条文补录001.lean#L494) · [第 37 条 · 罚款区间](条文补录001.lean#L507) · [第 38 条 · 罚款区间](数值规则.lean#L96) · [第 39 条 · 罚款上限](条文补录101.lean#L116) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L96) · [42](益阳市畜禽水产养殖污染防治条例.lean#L127) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 45 条 · 何时开始施行](条文补录001.lean#L520) |
| [益阳市餐饮业油烟污染防治若干规定](原文/益阳市餐饮业油烟污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc) | 12 | [第 1 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 2 条 · 并列四项任务](条文补录1101.lean#L169) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 数量下限](条文补录101.lean#L127) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L153) · [8](益阳市餐饮业油烟污染防治若干规定.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 普遍禁止](条文补录701.lean#L92) · [第 11 条 · 责任转致核对](条文补录3301.lean#L110) · [第 12 条 · 何时开始施行](条文补录001.lean#L546) |
| [益阳市中心城区资江两岸风貌管控若干规定](原文/益阳市中心城区资江两岸风貌管控若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d) | 12 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 2 条 · 义务](行为规范001.lean#L12) · [第 3 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 4 条 · 数量上限](条文补录101.lean#L13) · [第 5 条 · 数量下限](条文补录101.lean#L26) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 规定要求核对](条文补录1401.lean#L13) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 12 条 · 何时开始施行](条文补录001.lean#L14) |
| [益阳市安化黑茶文化遗产保护条例](原文/益阳市安化黑茶文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 11 条 · 鼓励事项](条文补录1501.lean#L12) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 14 条 · 组织活动](条文补录1701.lean#L12) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 20 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 22 条 · 推进职责核对](条文补录2801.lean#L65) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 28 条 · 指定主体实际经办的核对](条文补录14801.lean#L10) |
| [益阳市家政服务若干规定](原文/益阳市家政服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362) | 17 | [第 1 条 · 地域和事项](条文补录301.lean#L52) · [第 2 条 · 直接负责事项](条文补录801.lean#L26) · [第 3 条 · 并列两项任务](条文补录1101.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L60) · [第 5 条 · 罚款区间](条文补录001.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L64) · [第 7 条 · 罚款区间](条文补录001.lean#L199) · [第 8 条 · 禁止行为](条文补录001.lean#L224) · [第 9 条 · 义务](行为规范001.lean#L68) · [第 10 条 · 义务](行为规范001.lean#L72) · [第 11 条 · 义务](行为规范001.lean#L76) · [第 12 条 · 义务](行为规范001.lean#L80) · [第 13 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L84) · [第 16 条 · 责任转致核对](条文补录3301.lean#L40) · [17](施行日期.lean#L1) |
| [益阳市资江保护条例](原文/益阳市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 4 条 · 鼓励事项](条文补录1501.lean#L82) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L142) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 12 条 · 并列三项任务](条文补录1101.lean#L143) · [第 13 条 · 组织活动](条文补录1701.lean#L103) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 组织职责核对](条文补录2801.lean#L91) · [第 16 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 17 条 · 加强工作](条文补录1701.lean#L116) · [第 18 条 · 并列义务](条文补录401.lean#L132) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 23 条 · 加强工作](条文补录1701.lean#L129) · [第 24 条 · 加强工作](条文补录1701.lean#L142) · [第 25 条 · 明示途径核对](条文补录2701.lean#L25) · [第 26 条 · 明示途径核对](条文补录2701.lean#L38) · [第 27 条 · 法律法规转致](条文补录1001.lean#L91) · [第 28 条 · 加强工作](条文补录1701.lean#L155) · [第 29 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 31 条 · 并列两项任务](条文补录1101.lean#L156) · [第 32 条 · 分项义务](条文补录301.lean#L207) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 35 条 · 协同职责核对](条文补录2801.lean#L104) · [第 36 条 · 义务](行为规范001.lean#L146) · [第 37 条 · 加强工作](条文补录1701.lean#L168) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 41 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 42 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 44 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 45 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 47 条 · 责令事项核对](条文补录2601.lean#L40) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 49 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 51 条 · 何时开始施行](条文补录001.lean#L533) |
