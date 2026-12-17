# 松原市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 620 / 620 个可计条号，其中 604 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [松原市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7)

索引公布日 2020-08-12，施行日 2020-10-01。

> 第二十四条　任何单位和个人不得有影响垃圾治理的下列行为：
> （一）在非指定地点堆放、弃置、倾倒垃圾；
> （二）城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋或者跨行政区域倾倒、填埋；
> （三）擅自拆除、迁移、改建、停用、损毁农村生活垃圾收集、转运、处置设施、场所或者改变其用途；
> （四）其他影响垃圾治理的行为。

[第 24 条 · 第一、三项 · 查看 Lean 形式化](松原市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、三项。非指定地点的堆放、弃置或倾倒，以及擅自变更农村生活垃圾设施或场所均触发禁令。 -/
def bannedWasteConduct (designatedSite wastePilingDiscardingOrDumping
    authorization ruralWasteFacilityChange : Bool) : Prop :=
  (designatedSite = false ∧ wastePilingDiscardingOrDumping = true) ∨
    (authorization = false ∧ ruralWasteFacilityChange = true)

theorem designatedSiteDoesNotExcuseUnauthorizedFacilityChange
    (wastePilingDiscardingOrDumping authorization ruralWasteFacilityChange : Bool)
    (unauthorized : authorization = false) (facilityChange : ruralWasteFacilityChange = true) :
    bannedWasteConduct true wastePilingDiscardingOrDumping authorization
      ruralWasteFacilityChange :=
  Or.inr ⟨unauthorized, facilityChange⟩

example : bannedWasteConduct false true true false := by
  unfold bannedWasteConduct
  decide

example : bannedWasteConduct true false false true := by
  unfold bannedWasteConduct
  decide

example : ¬ bannedWasteConduct true true true true := by
  unfold bannedWasteConduct
  decide
```

</details>

### [松原市农村道路交通安全治理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145)

索引公布日 2021-08-09，施行日 2021-09-01。

> 第十七条　农业机械所有人、管理人应当确保农业机械车辆安全技术状况良好，安全警示标志、防护装置等安全设施齐全有效，按照相关规定向农业农村部门申请安全技术检验。

[第 17 条 · 农业机械所有人和管理人的车辆管理 · 查看 Lean 形式化](松原市农村道路交通安全治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械所有人和管理人的车辆管理。所有人和管理人须保持车辆安全技术状况良好，确保警示标志和防护装置等安全设施齐全有效，并按规定申请安全技术检验。 -/
def machineryManagementComplies
    (goodCondition completeEffectiveSafetyFacilities appliedForInspection : Bool) : Bool :=
  goodCondition && completeEffectiveSafetyFacilities && appliedForInspection

theorem inspection_application_remains_required (condition facilities : Bool) :
    machineryManagementComplies condition facilities false = false := by
  simp [machineryManagementComplies]

example : machineryManagementComplies true true true = true := by decide
example : machineryManagementComplies true false true = false := by decide
```

</details>

> 第二十条　市、县（市、区）人民政府交通运输部门应当联合公安交管部门定期组织对临水、急弯陡坡、乡村公路和城乡结合部等风险隐患路段和事故多发点段进行隐患巡查排查。指导乡镇人民政府做好本行政区域农村道路隐患巡查排查工作。

[第 20 条 · 市、县（市、区）交通运输部门的农村道路巡查 · 查看 Lean 形式化](松原市农村道路交通安全治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）交通运输部门的农村道路巡查。交通运输部门须联合公安交管部门定期巡查风险隐患路段和事故多发点段，并指导乡镇政府做好辖区农村道路隐患巡查排查。 -/
def ruralRoadPatrolComplies (jointWithTrafficPolice periodic guidedTownship : Bool) : Bool :=
  jointWithTrafficPolice && periodic && guidedTownship

theorem road_patrol_requires_both_coordination_and_guidance (joint periodic guided : Bool) :
    ruralRoadPatrolComplies joint periodic guided = true →
      joint = true ∧ periodic = true ∧ guided = true := by
  cases joint <;> cases periodic <;> cases guided <;> decide

example : ruralRoadPatrolComplies true true true = true := by decide
example : ruralRoadPatrolComplies true true false = false := by decide
```

</details>

### [松原市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566)

按索引 2018-04-09 公布版本，2018-04-10 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，并向社会通报征求意见情况，但是经主任会议决定不公布的除外。向社会征求意见的时间一般不少于三十日。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](松原市制定地方性法规条例.lean#L13)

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

### [松原市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9)

索引公布日 2023-08-04，施行日 2024-01-01。

> 第八条　城市建成区内不得饲养、繁殖、携带大型犬和烈性犬等本条例禁养犬名录中的犬种。
> 对本条例施行前已经饲养的禁养犬只，养犬人应当自禁养犬名录公布之日起两个月内自行处理。

[第 8 条 · 城市建成区的禁养犬管理 · 查看 Lean 形式化](松原市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区的禁养犬管理。建成区内的禁养名录犬种不得饲养、繁殖或携带。 -/
inductive ListedDogAction where
  | keep | breed | carry | other

def listedDogActionProhibited (builtUp listed : Bool) (action : ListedDogAction) : Bool :=
  builtUp && listed && (match action with
    | .keep | .breed | .carry => true
    | .other => false)

theorem listed_dog_actions_prohibited :
    listedDogActionProhibited true true .keep = true ∧
    listedDogActionProhibited true true .breed = true ∧
    listedDogActionProhibited true true .carry = true := by decide

example : listedDogActionProhibited true true .carry = true := by decide
example : listedDogActionProhibited false true .carry = false := by decide
example : listedDogActionProhibited true false .keep = false := by decide
```

</details>

> 第九条　对犬只实行强制免疫和养犬登记制度。养犬人应当定期携带犬只到动物诊疗机构为犬只注射狂犬疫苗，狂犬病免疫的费用由养犬人承担。未经免疫和登记不得交易、饲养。

[第 9 条 · 免疫及登记门槛和费用归属 · 查看 Lean 形式化](松原市城区养犬管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫及登记门槛和费用归属。交易、饲养均须经免疫和登记，狂犬病免疫费用由养犬人承担。此处登记资格门槛及费用归属 -/
def passesArticle9Gate (immunized registered : Bool) : Bool :=
  immunized && registered

inductive ImmunizationCostBearer where
  | dogKeeper | government | clinic
  deriving DecidableEq

def bearsImmunizationCost (actor : ImmunizationCostBearer) : Bool :=
  decide (actor = .dogKeeper)

theorem registrationAloneInsufficient :
    passesArticle9Gate false true = false := by decide

example : passesArticle9Gate true true = true := by decide
example : passesArticle9Gate true false = false := by decide
example : bearsImmunizationCost .dogKeeper = true := by decide
example : bearsImmunizationCost .clinic = false := by decide
```

</details>

> 第二十三条　城市公园、广场行政管理部门可以在其管理的公园内开设犬只活动公共区域。犬只活动区域应当设立相应的环境卫生设施以及注明区域范围、开放时间、警示事项等内容的告示牌。
> 鼓励有条件的住宅区设立专门的遛犬场所。遛犬场所应当符合关于动物防疫和环境保护的规定，配备必要的设备设施，设置围栏、标识，并保持场地清洁。

[第 23 条 · 管理部门在所管公园内开设的犬只活动公共区域 · 查看 Lean 形式化](松原市城区养犬管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理部门在所管公园内开设的犬只活动公共区域。公园内开设的犬只活动公共区域须设置环境卫生设施及载明范围、开放时间和警示事项的告示牌。 -/
def publicDogAreaComplies (sanitation sign statesBoundary statesHours statesWarnings : Bool) : Bool :=
  sanitation && sign && statesBoundary && statesHours && statesWarnings

theorem public_dog_area_requires_all_notices (sanitation sign boundary hours warnings : Bool) :
    publicDogAreaComplies sanitation sign boundary hours warnings = true →
      sanitation = true ∧ sign = true ∧ boundary = true ∧ hours = true ∧ warnings = true := by
  cases sanitation <;> cases sign <;> cases boundary <;> cases hours <;> cases warnings <;> decide

example : publicDogAreaComplies true true true true true = true := by decide
example : publicDogAreaComplies true true true false true = false := by decide
```

</details>

> 第四十四条　本条例中的禁养犬名录为：藏獒、獒犬、罗威那犬、意大利扭玻利顿犬、法国波尔多獒犬、斗牛獒犬、西班牙獒犬、高加索犬、比利牛斯獒犬、巴西菲勒犬、阿根廷杜高獒犬、丹麦布罗荷马獒、法国狼犬、昆明狼犬、英国斗牛犬、英国老式斗牛犬、美国斗牛犬、土佐犬、牛头梗、德国杜宾犬，上述血统的杂交犬，以及经市公安机关和市畜牧业管理部门联合认定并向社会公布的其它犬种。

[第 44 条 · 禁养犬名录 · 查看 Lean 形式化](松原市城区养犬管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养犬名录。名录涵盖列举犬种、上述血统的杂交犬，以及两部门联合认定并向社会公布的其他犬种 -/
def listedBreeds : List String :=
  ["藏獒", "獒犬", "罗威那犬", "意大利扭玻利顿犬", "法国波尔多獒犬",
   "斗牛獒犬", "西班牙獒犬", "高加索犬", "比利牛斯獒犬", "巴西菲勒犬",
   "阿根廷杜高獒犬", "丹麦布罗荷马獒", "法国狼犬", "昆明狼犬",
   "英国斗牛犬", "英国老式斗牛犬", "美国斗牛犬", "土佐犬", "牛头梗", "德国杜宾犬"]

def inProhibitedBreedList (breed : String) (crossOfListedBreed jointlyRecognized publiclyAnnounced : Bool) :
    Bool :=
  listedBreeds.contains breed || crossOfListedBreed || (jointlyRecognized && publiclyAnnounced)

theorem additionalBreedRequiresPublication (breed : String)
    (unlisted : listedBreeds.contains breed = false) :
    inProhibitedBreedList breed false true false = false := by
  unfold inProhibitedBreedList
  rw [unlisted]
  rfl

example : inProhibitedBreedList "德国杜宾犬" false false false = true := by decide
example : inProhibitedBreedList "其他犬种" true false false = true := by decide
example : inProhibitedBreedList "其他犬种" false true true = true := by decide
example : inProhibitedBreedList "其他犬种" false false true = false := by decide
```

</details>

### [松原市城市供热管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3)

索引公布日 2024-10-09，施行日 2024-10-09。

> 第四十二条　自行退出或者强制退出供热市场的热经营企业，其企业资产的转让由企业自主决定；需兼并、重组的，依法进行。

[第 42 条 · 第四十二条市场退出与企业资产处置 · 查看 Lean 形式化](松原市城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十二条市场退出与企业资产处置。热经营企业自行退出或被强制退出供热市场后，自主决定企业资产的转让。需要兼并或者重组时，须依法进行。 -/
def enterpriseDecidesAssetTransfer (heatOperator voluntaryExit forcedExit : Bool) : Prop :=
  heatOperator = true ∧ (voluntaryExit = true ∨ forcedExit = true)

def restructuringRequirement (heatOperator voluntaryExit forcedExit mergerOrRestructuring lawful : Bool) : Prop :=
  enterpriseDecidesAssetTransfer heatOperator voluntaryExit forcedExit →
    mergerOrRestructuring = true → lawful = true

theorem forcedExitAssetDecision (voluntaryExit : Bool) :
    enterpriseDecidesAssetTransfer true voluntaryExit true ∧
    ¬ restructuringRequirement true voluntaryExit true true false := by
  have decision : enterpriseDecidesAssetTransfer true voluntaryExit true :=
    ⟨rfl, Or.inr rfl⟩
  exact ⟨decision, fun requirement => Bool.noConfusion (requirement decision rfl)⟩

example : enterpriseDecidesAssetTransfer true false true :=
  (forcedExitAssetDecision false).1

example : ¬ enterpriseDecidesAssetTransfer true false false := by
  unfold enterpriseDecidesAssetTransfer
  decide
```

</details>

> 第四十六条　违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的，依据《建设工程质量管理条例》予以处罚。

[第 46 条 · 第四十六条验收不合格后交付使用 · 查看 Lean 形式化](松原市城市供热管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十六条验收不合格后交付使用。本模型限于建设单位对新建建筑配套供热设施验收不合格后仍交付使用的情形，该情形依条文指明的建设工程质量管理规定处罚。 -/
def failsAndDeliversHeatingFacilities (builder newBuildingHeating failedAcceptance delivered : Bool) : Prop :=
  builder = true ∧ newBuildingHeating = true ∧ failedAcceptance = true ∧ delivered = true

theorem failedAcceptanceRequiresDelivery {builder newBuildingHeating failedAcceptance delivered : Bool}
    (covered : failsAndDeliversHeatingFacilities builder newBuildingHeating failedAcceptance delivered) :
    delivered = true :=
  covered.2.2.2

example : failsAndDeliversHeatingFacilities true true true true := ⟨rfl, rfl, rfl, rfl⟩

example : ¬ failsAndDeliversHeatingFacilities true true true false := by
  intro covered
  exact Bool.noConfusion (failedAcceptanceRequiresDelivery covered)
```

</details>

### [松原市城市公园广场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c)

索引公布日 2026-08-05，施行日 2026-08-05。

> 第十九条　公园和广场管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：
> （一）在主要出入口的显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口设置导向标识；
> （二）工作人员经培训上岗，言行举止文明规范，鼓励有条件的公园和广场为游客提供导游讲解服务；
> （三）设置橱窗、展牌等设施，普及宣传科学知识和社会主义核心价值观；
> （四）为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好，按照规定配备医疗急救设备；
> （五）保持公共厕所正常使用和清洁卫生；
> （六）法律法规的其他要求。

[第 19 条 · 第十九条第一项游园信息和导向标识 · 查看 Lean 形式化](松原市城市公园广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第一项游园信息和导向标识。公园和广场管理机构应在主要出入口显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，并在主要路口设置导向标识。 -/
def entranceAndJunctionInformation (map overview visitorRules managerName servicePhone directions : Bool) : Prop :=
  map = true ∧ overview = true ∧ visitorRules = true ∧ managerName = true ∧
    servicePhone = true ∧ directions = true

theorem junctionDirectionsRequired {map overview visitorRules managerName servicePhone : Bool} :
    ¬ entranceAndJunctionInformation map overview visitorRules managerName servicePhone false := by
  intro complete
  exact Bool.noConfusion complete.2.2.2.2.2

example : entranceAndJunctionInformation true true true true true true := by
  unfold entranceAndJunctionInformation
  decide

example : ¬ entranceAndJunctionInformation true true true true true false :=
  junctionDirectionsRequired
```

</details>

> 第二十八条　公园和广场内禁止下列行为：
> （一）随地吐痰、便溺；
> （二）乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等废弃物，乱倒个人产生的生活垃圾；
> （三）攀折树木，在树木上钉栓刻划、晾晒捆绑、倚靠车辆，践踏草坪、采摘花果；
> （四）焚烧枯枝落叶、杂物及其他产生烟尘污染的物质；
> （五）擅自采石、取土；
> （六）翻越围墙、栏杆、绿篱，攀爬建筑、雕塑、假山；
> （七）占卜算命、乞讨卖艺、兜售物品，以及擅自散发广告宣传品、摆摊设点、展销募捐；
> （八）在凳、椅、亭、廊等处躺卧等妨碍他人休憩的行为；
> （九）擅自燃放烟花爆竹、放飞孔明灯；
> （十）采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传；
> （十一）在非指定区域游泳、滑冰、露营、烧烤、营火、垂钓、撒网捕鱼；
> （十二）携带动物进入设有禁止标识的公园，辅助犬等法律法规规定动物除外；
> （十三）不及时清理宠物排泄物，影响环境卫生；
> （十四）种植或者放生不符合生态要求的物种；
> （十五）擅自设置大型户外广告牌；
> （十六）携带易燃易爆物品、管制刀具等危险品；
> （十七）在恶劣天气（大风、高温干旱等）预警期间使用明火，或者在禁火区域使用明火；
> （十八）其他违反法律、法规、社会公序良俗的行为。

[第 28 条 · 第二十八条第十一项指定区域 · 查看 Lean 形式化](松原市城市公园广场管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第十一项指定区域。在公园和广场内，游泳、滑冰、露营、烧烤、营火、垂钓、撒网捕鱼限于各自的指定区域。 -/
def prohibitedByDesignatedAreaRule (inParkOrSquare listedActivity inDesignatedArea : Bool) : Prop :=
  inParkOrSquare = true ∧ listedActivity = true ∧ inDesignatedArea = false

theorem designatedAreaException (inParkOrSquare listedActivity : Bool) :
    ¬ prohibitedByDesignatedAreaRule inParkOrSquare listedActivity true := by
  intro prohibited
  exact Bool.noConfusion prohibited.2.2

example : prohibitedByDesignatedAreaRule true true false := ⟨rfl, rfl, rfl⟩

example : ¬ prohibitedByDesignatedAreaRule true true true :=
  designatedAreaException true true
```

</details>

### [松原市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b)

索引公布日 2021-12-01，施行日 2021-12-01。

> 第五条　市、县（市、区)人民政府及其市容和环境卫生行政主管部门应当加强市容和环境卫生知识及其相关法律法规宣传，增强公民市容和环境卫生意识，提高公民的公共道德水平。

[第 5 条 · 宣传义务 · 查看 Lean 形式化](松原市城市市容和环境卫生管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传义务。市、县（市、区）人民政府及其市容和环境卫生行政主管部门应当宣传市容环境卫生知识与相关法律法规，以增强意识并提高公共道德水平 -/
inductive PublicityActor where
  | municipalGovernment | countyLevelGovernment
  | municipalSanitationDepartment | countyLevelSanitationDepartment | other
  deriving DecidableEq

def requiredPublicityMet (actor : PublicityActor) (knowledge regulations : Bool) : Bool :=
  match actor with
  | .other => true
  | _ => knowledge && regulations

theorem departmentKnowledgeAloneInsufficient :
    requiredPublicityMet .municipalSanitationDepartment true false = false ∧
    requiredPublicityMet .countyLevelSanitationDepartment true false = false := by decide

example : requiredPublicityMet .countyLevelGovernment true true = true := by decide
example : requiredPublicityMet .municipalGovernment false true = false := by decide
```

</details>

> 第二十七条　禁止下列影响环境卫生的行为:
> (一)随地吐痰、便溺;
> (二)乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等;
> (三)乱倒垃圾、污水、粪便,乱弃动物尸体及各类废弃物;
> (四)在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物;
> (五)抛撒、焚烧祭祀物品；
> (六)车内的垃圾、废弃物向公共道路及其他非垃圾收纳场所抛撒、倾倒；
> (七)法律、法规规定的其他影响环境卫生的行为。

[第 27 条 · 第二十七条第六项 · 查看 Lean 形式化](松原市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第六项。禁止把车内垃圾和废弃物抛撒或倾倒至公共道路及其他非垃圾收纳场所 -/
def prohibitedVehicleWasteDisposal
    (fromVehicle isWaste scatteredOrDumped publicRoad nonWasteSite : Bool) : Bool :=
  fromVehicle && isWaste && scatteredOrDumped && (publicRoad || nonWasteSite)

theorem vehicleWasteOnPublicRoadProhibited
    (fromVehicle isWaste scatteredOrDumped nonWasteSite : Bool)
    (hVehicle : fromVehicle = true) (hWaste : isWaste = true)
    (hAction : scatteredOrDumped = true) :
    prohibitedVehicleWasteDisposal fromVehicle isWaste scatteredOrDumped true nonWasteSite = true := by
  simp [prohibitedVehicleWasteDisposal, hVehicle, hWaste, hAction]

example : prohibitedVehicleWasteDisposal true true true false true = true := by decide
example : prohibitedVehicleWasteDisposal true true true false false = false := by decide
```

</details>

### [松原市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297)

索引公布日 2025-12-10，施行日 2025-12-15。

> 第八条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾，不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾。

[第 8 条 · 第八条第一、第二项禁止行为 · 查看 Lean 形式化](松原市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第一、第二项禁止行为。禁止随意倾倒、抛撒或者堆放建筑垃圾，也禁止将建筑垃圾混入生活垃圾 -/
def prohibitedConstructionWasteHandling
    (constructionWaste arbitraryDisposal mixedIntoHouseholdWaste : Bool) : Bool :=
  constructionWaste && (arbitraryDisposal || mixedIntoHouseholdWaste)

theorem constructionWasteMixedIntoHouseholdWasteProhibited
    (constructionWaste arbitraryDisposal mixedIntoHouseholdWaste : Bool)
    (hWaste : constructionWaste = true) (hMixing : mixedIntoHouseholdWaste = true) :
    prohibitedConstructionWasteHandling constructionWaste arbitraryDisposal mixedIntoHouseholdWaste = true := by
  simp [prohibitedConstructionWasteHandling, hWaste, hMixing]

example : prohibitedConstructionWasteHandling true false true = true := by decide
example : prohibitedConstructionWasteHandling true false false = false := by decide
```

</details>

> 第三十条　本条例自2025年12月15日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251215 day

theorem boundary : ¬ started 20251214 ∧ started 20251215 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [松原市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb)

索引公布日 2020-03-27，施行日 2020-05-01。

> 第二十六条　严禁从国家公布的植物重大有害生物疫区调入园林绿化植物，禁止带有危险性病虫害的植物用于城市绿化。
> 对调入城市规划区内用于城市绿化的植物，应当提供有效期内的《植物检疫证书》，并保留一年备查；无法提供《植物检疫证书》的，由所在地植物检疫机构实施行政处罚和补检，发现携带危险性有害生物的，由调入单位或个人实施除害处理，合格后方可使用；无法实施除害处理的，应在指定地点予以销毁。
> 在引进新的用于城市绿化的植物品种之前，所在地人民政府城市绿化主管部门应当进行科学论证，防止危害生态平衡的植物传播蔓延。

[第 26 条 · 第二款检疫证书的提供和留存 · 查看 Lean 形式化](松原市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款检疫证书的提供和留存。调入城市规划区用于城市绿化的植物，应提供有效期内的植物检疫证书并保留一年备查。 -/
def Art26CertificateRequirementsMet (validCertificateProvided retainedOneYear : Bool) : Bool :=
  validCertificateProvided && retainedOneYear

theorem Art26RetentionRequired (validCertificateProvided : Bool) :
    Art26CertificateRequirementsMet validCertificateProvided false = false := by
  simp [Art26CertificateRequirementsMet]

example : Art26CertificateRequirementsMet true true = true := by decide
example : Art26CertificateRequirementsMet true false = false := by decide
```

</details>

> 第二十七条　在进行园林绿化植物病虫害防治时，严禁使用国家明令禁止使用的农药，施药必须遵守有关规定，防止环境污染，保证人畜安全，减少杀伤有益生物。

[第 27 条 · 国家明令禁用农药的禁止性规定 · 查看 Lean 形式化](松原市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家明令禁用农药的禁止性规定。园林绿化植物病虫害防治时，所用农药如为国家明令禁用，即触发本条禁止。 -/
def Art27UseProhibited (inLandscapingPestControl nationallyBanned : Bool) : Bool :=
  inLandscapingPestControl && nationallyBanned

theorem Art27ExpressNationalBanApplies (inLandscapingPestControl nationallyBanned : Bool)
    (hc : inLandscapingPestControl = true) (hb : nationallyBanned = true) :
    Art27UseProhibited inLandscapingPestControl nationallyBanned = true := by
  simp [Art27UseProhibited, hc, hb]

example : Art27UseProhibited true true = true := by decide
example : Art27UseProhibited true false = false := by decide
```

</details>

### [松原市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be)

索引公布日 2022-06-01，施行日 2022-06-01。

> 第二十条　禁止在人口集中地区和其他依法需要特殊保护的区域内露天喷漆，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。

[第 20 条 · 露天喷漆和焚烧禁令 · 查看 Lean 形式化](松原市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 露天喷漆和焚烧禁令。人口集中地区或依法需要特殊保护的区域内，露天喷漆和焚烧法定所列物质分别受禁。 -/
def airPollutionConductBanned (populationConcentrated legallyProtected
    outdoorPainting burningListedMaterial : Bool) : Prop :=
  (populationConcentrated = true ∨ legallyProtected = true) ∧
    (outdoorPainting = true ∨ burningListedMaterial = true)

theorem protectedAreaBansOutdoorPainting (populationConcentrated legallyProtected
    outdoorPainting burningListedMaterial : Bool)
    (protectionApplies : legallyProtected = true) (painting : outdoorPainting = true) :
    airPollutionConductBanned populationConcentrated legallyProtected
      outdoorPainting burningListedMaterial :=
  ⟨Or.inr protectionApplies, Or.inl painting⟩

example : airPollutionConductBanned false true true false := by
  unfold airPollutionConductBanned
  decide

example : ¬ airPollutionConductBanned false false true true := by
  unfold airPollutionConductBanned
  decide
```

</details>

### [松原市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f)

索引公布日 2021-12-01，施行日 2021-12-01。

> 第十条　公民应当文明出行，遵守下列行为规范：
> （一）驾驶机动车应当按照规定使用灯光、喇叭，借道通行或者变更车道应当按照规定让行；
> （二）驾驶机动车行经人行横道应当减速行驶，遇行人正在通过人行横道时应当停车让行；
> （三）驾驶机动车应当主动让行执行紧急任务的警车、消防车、救护车、工程救险车；
> （四）驾驶非机动车应当遵守有关交通安全的规定，按照交通信号灯指示通行，不逆向行驶、抢道行驶；
> （五）车辆应当按照规定有序停放，不占用消防、医疗急救等通道及其他车辆通行通道；
> （六）乘坐公共交通工具，有序上下，主动为老幼病残及孕妇、怀抱婴儿的乘客让座，不抢座、占座，不影响驾驶员安全驾驶；
> （七）乘坐城市轨道交通工具，不携带有严重异味、刺激性气味的物品，不在车内进食（婴儿、病人除外）；
> （八）不从机动车内向外抛撒物品；
> （九）行人通过路口或者横过道路，应当走人行横道或者过街设施，通过有交通信号灯的人行横道按照信号灯指示通行，遇机动车礼让时安全、快速通过，不跨越道路隔离设施；
> （十）其他文明出行的行为。

[第 10 条 · 第二项人行横道停车让行 · 查看 Lean 形式化](松原市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项人行横道停车让行。驾驶机动车行经人行横道且有行人正在通过时，应当停车让行。 -/
def Art10MustStopAndYield (atCrosswalk pedestrianCrossing : Bool) : Bool :=
  atCrosswalk && pedestrianCrossing

theorem Art10StopForCrossingPedestrian (atCrosswalk pedestrianCrossing : Bool)
    (ha : atCrosswalk = true) (hp : pedestrianCrossing = true) :
    Art10MustStopAndYield atCrosswalk pedestrianCrossing = true := by
  simp [Art10MustStopAndYield, ha, hp]

example : Art10MustStopAndYield true true = true := by decide
example : Art10MustStopAndYield true false = false := by decide
```

</details>

> 第十六条　鼓励公民无偿献血、依法捐献造血干细胞或者人体器官（组织）、遗体。
> 无偿献血者及其配偶、直系亲属临床用血依法享有优惠待遇。

[第 16 条 · 第二款临床用血优惠的身份范围 · 查看 Lean 形式化](松原市文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款临床用血优惠的身份范围。无偿献血者的配偶属于本款所列依法享受优惠的人员。 -/
def Art16WithinListedScope (donor spouse linealRelative : Bool) : Bool :=
  donor || spouse || linealRelative

theorem Art16SpouseWithinListedScope (donor linealRelative : Bool) :
    Art16WithinListedScope donor true linealRelative = true := by
  simp [Art16WithinListedScope]

example : Art16WithinListedScope false true false = true := by decide
example : Art16WithinListedScope false false false = false := by decide
```

</details>

> 第二十三条　市、县（市、区）人民政府有关部门应当按照职责做好下列文明行为促进工作：
> （一）文化广电和旅游部门应当加强公共文化服务，弘扬中华优秀传统文化和地域民俗文化，规范旅游经营者、旅游从业人员的经营服务行为，加强文明旅游宣传；
> （二）教育部门应当将文明行为教育及城市历史、城市文化知识纳入教育、教学内容，加强师德师风建设，提升师生文明素养；
> （三）公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为；
> （四）交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平；
> （五）民政部门应当加强志愿服务指导，推进婚俗和殡葬改革，倡导文明新风；
> （六）农业农村部门应当组织推进农村移风易俗，推动文明乡风、淳朴民风、良好家风建设，提升农民精神风貌，提高乡村社会文明程度；
> （七）城市管理、住房与城乡建设、生态环境、自然资源等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止；
> （八）卫生健康部门应当加强文明行医、文明就医宣传，加强医务人员职业道德建设，改善医疗服务，维护公平有序就医环境；
> （九）政务服务和数字化建设部门应当加强诚信宣传，引导公民诚实守信，推进全社会诚信建设；
> （十）市场监管部门应当规范和维护市场秩序，营造重诺守约、公平竞争、文明经营的市场环境；
> （十一）互联网信息管理部门应当完善互联网信息管理和监督机制，加强对网络不文明行为的监测，推动网络文明建设。

[第 23 条 · 第二项教育教学职责 · 查看 Lean 形式化](松原市文明行为促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项教育教学职责。教育部门应将文明行为教育、城市历史和城市文化知识纳入教育教学内容。 -/
def Art23RequiredTopicsIncluded (civilConduct localHistory localCulture : Bool) : Bool :=
  civilConduct && localHistory && localCulture

theorem Art23AllThreeTopicsRequired (civilConduct localHistory localCulture : Bool)
    (h : Art23RequiredTopicsIncluded civilConduct localHistory localCulture = true) :
    civilConduct = true ∧ localHistory = true ∧ localCulture = true := by
  cases civilConduct <;> cases localHistory <;> cases localCulture <;>
    simp_all [Art23RequiredTopicsIncluded]

example : Art23RequiredTopicsIncluded true true true = true := by decide
example : Art23RequiredTopicsIncluded true true false = false := by decide
```

</details>

> 第三十一条　不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的，由公安机关依法处理。

[第 31 条 · 公安机关依法处理的触发条件 · 查看 Lean 形式化](松原市文明行为促进条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关依法处理的触发条件。不文明行为实施人阻碍执法人员依法执行职务的，由公安机关依法处理。 -/
def Art31PublicSecurityHandles (uncivilActor mistreatsPersuader obstructsLawfulDuty : Bool) : Bool :=
  uncivilActor && (mistreatsPersuader || obstructsLawfulDuty)

theorem Art31ObstructionTriggersHandling (mistreatsPersuader : Bool) :
    Art31PublicSecurityHandles true mistreatsPersuader true = true := by
  simp [Art31PublicSecurityHandles]

example : Art31PublicSecurityHandles true false true = true := by decide
example : Art31PublicSecurityHandles true false false = false := by decide
```

</details>

### [松原市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef)

索引公布日 2023-12-11，施行日 2024-01-01。

> 第十条　海绵城市建设要全域谋划、系统施策、因地制宜、有序实施。结合气候、地质条件、场地条件、规划目标，兼顾科学严谨和灵活多样的原则，选取海绵城市设施，增强雨水就地消纳和滞蓄能力，重点解决城市内涝、雨水收集利用、合流制溢流污染等问题。

[第 10 条 · 设施选取 · 查看 Lean 形式化](松原市海绵城市建设管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施选取。建设应全域谋划、系统施策、因地制宜、有序实施；选取设施结合气候、地质、场地和规划目标，兼顾科学严谨及灵活多样，以增强雨水就地消纳和滞蓄能力，重点解决内涝、雨水利用、合流制溢流污染等问题 -/
structure FacilitySelection where
  climate : Bool
  geology : Bool
  siteConditions : Bool
  planningGoals : Bool
  scientificRigor : Bool
  flexibilityAndVariety : Bool

def selectionConditionsMet (selection : FacilitySelection) : Bool :=
  selection.climate && selection.geology && selection.siteConditions &&
    selection.planningGoals && selection.scientificRigor && selection.flexibilityAndVariety

theorem siteConditionsRequired (selection : FacilitySelection)
    (absent : selection.siteConditions = false) :
    selectionConditionsMet selection = false := by
  simp [selectionConditionsMet, absent]

example : selectionConditionsMet ⟨true, true, true, true, true, true⟩ = true := by decide
example : selectionConditionsMet ⟨true, true, true, true, true, false⟩ = false := by decide
```

</details>

> 第二十四条　禁止对市政道路、市政园林绿地、市政排水设施中的海绵城市设施实施下列危害行为：
> （一）向海绵城市设施倾倒厨余垃圾、渣土、施工泥浆、粪便等易堵塞物；
> （二）向海绵城市设施排放、倾倒危险废物；
> （三）损毁、穿凿或者擅自拆卸、移动、占压海绵城市设施；
> （四）其他危害海绵城市设施的行为。

[第 24 条 · 三类市政设施中的海绵城市设施 · 查看 Lean 形式化](松原市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类市政设施中的海绵城市设施。在市政道路、市政园林绿地和市政排水设施中，禁止损毁、穿凿海绵城市设施，禁止擅自拆卸、移动或占压。 -/
inductive SpongeLocation where
  | municipalRoad | municipalGreenSpace | municipalDrainage | other

inductive SpongeFacilityAction where
  | damage | pierce | dismantle | move | occupy

def spongeFacilityActionProhibited
    (location : SpongeLocation) (action : SpongeFacilityAction) (unauthorized : Bool) : Bool :=
  match location with
  | .other => false
  | .municipalRoad | .municipalGreenSpace | .municipalDrainage =>
    match action with
    | .damage | .pierce => true
    | .dismantle | .move | .occupy => unauthorized

theorem listed_sponge_actions_distinguish_authorization (unauthorized : Bool) :
    spongeFacilityActionProhibited .municipalRoad .damage unauthorized = true ∧
    spongeFacilityActionProhibited .municipalGreenSpace .pierce unauthorized = true ∧
    spongeFacilityActionProhibited .municipalDrainage .move unauthorized = unauthorized :=
  ⟨rfl, rfl, rfl⟩

example : spongeFacilityActionProhibited .municipalDrainage .occupy true = true := rfl
example : spongeFacilityActionProhibited .municipalRoad .dismantle false = false := rfl
```

</details>

> 第三十三条　违反本条例规定，建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查、运营维护等单位的违法行为，依照国家规定记入本市建筑市场信用监管系统。

[第 33 条 · 建筑市场信用记录 · 查看 Lean 形式化](松原市海绵城市建设管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用记录。建设、勘察、设计、施工、监理、质量检测、施工图审查、运营维护等建设项目单位的违法行为依国家规定记入本市建筑市场信用监管系统 -/
inductive ProjectUnit where
  | developer | survey | design | construction | supervision
  | qualityInspection | drawingReview | operationsMaintenance
  | otherCoveredUnit | outsideScope
  deriving DecidableEq

def requiresLocalCreditEntry (unit : ProjectUnit)
    (violatesOrdinance entryUnderNationalRules : Bool) : Bool :=
  decide (unit ≠ .outsideScope) && violatesOrdinance && entryUnderNationalRules

theorem noOrdinanceViolationNoEntry (unit : ProjectUnit) (national : Bool) :
    requiresLocalCreditEntry unit false national = false := by
  simp [requiresLocalCreditEntry]

example : requiresLocalCreditEntry .drawingReview true true = true := by decide
example : requiresLocalCreditEntry .design true false = false := by decide
example : requiresLocalCreditEntry .outsideScope true true = false := by decide
```

</details>

### [松原市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3)

索引公布日 2022-05-12，施行日 2022-06-01。

> 第十一条　市、县（市、区）爱卫会办公室（以下简称爱卫办）是爱卫会常设办事机构，在政府或本级卫生健康部门设置，具体承担同级爱卫会日常工作。机关、团体、企事业单位和其他组织的爱国卫生组织或者人员，负责本单位的爱国卫生工作。乡镇人民政府、街道办事处设立爱国卫生组织，负责本辖区的爱国卫生工作。

[第 11 条 · 市、县（市、区）爱卫会办公室的设置 · 查看 Lean 形式化](松原市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）爱卫会办公室的设置。爱卫办可以设置在政府或本级卫生健康部门，并承担同级爱卫会日常工作。 -/
inductive HealthCampaignOfficeHost where
  | government | sameLevelHealthDepartment | other

def healthCampaignOfficeComplies (host : HealthCampaignOfficeHost) (sameLevelDailyWork : Bool) : Bool :=
  match host with
  | .government | .sameLevelHealthDepartment => sameLevelDailyWork
  | .other => false

theorem office_requires_same_level_daily_work (host : HealthCampaignOfficeHost) :
    healthCampaignOfficeComplies host false = false := by cases host <;> rfl

example : healthCampaignOfficeComplies .sameLevelHealthDepartment true = true := rfl
example : healthCampaignOfficeComplies .other true = false := rfl
```

</details>

> 第十五条　在发生传染病疫情、突发公共卫生事件和重大自然灾害时，爱卫会应当积极组织动员群众参与爱国卫生工作，落实群防群治措施。

[第 15 条 · 事件触发的组织动员义务 · 查看 Lean 形式化](松原市爱国卫生条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事件触发的组织动员义务。传染病疫情、突发公共卫生事件或重大自然灾害发生时，爱卫会应当组织动员群众参与爱国卫生工作并落实群防群治措施 -/
def committeeDutyMet (epidemic publicHealthEmergency majorDisaster mobilized
    collectiveMeasuresImplemented : Bool) : Bool :=
  !(epidemic || publicHealthEmergency || majorDisaster) ||
    (mobilized && collectiveMeasuresImplemented)

theorem majorDisasterTriggersBothDuties (mobilized collectiveMeasuresImplemented : Bool) :
    committeeDutyMet false false true mobilized collectiveMeasuresImplemented =
      (mobilized && collectiveMeasuresImplemented) := by
  rfl

example : committeeDutyMet false true false true true = true := by decide
example : committeeDutyMet true false false true false = false := by decide
example : committeeDutyMet false false true false true = false := by decide
```

</details>

> 第三十九条　市、县（市、区）爱卫会成员单位有下列情形之一的，予以通报批评，责令限期改正；情节严重的，应当依法建议有关部门对该单位、单位负责人或直接责任人追责：
> (一)不履行爱国卫生职责和义务的；
> (二)对监督、检查中发现的问题不予以整改的；
> (三)违反本条例的其他行为的。
> 有关部门对市、县（市、区）爱卫会提出的处理建议，应当及时办理并反馈办理结果。

[第 39 条 · 市、县（市、区）爱卫会成员单位责任 · 查看 Lean 形式化](松原市爱国卫生条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）爱卫会成员单位责任。成员单位未履责、未整改或存在其他条例违规时，予以通报批评并责令限期改正。情节严重时另依法提出追责建议。 -/
def healthCampaignResponses
    (member failedDuty failedRectification otherViolation serious : Bool) :
    Bool × Bool × Bool :=
  let violation := member && (failedDuty || failedRectification || otherViolation)
  (violation, violation, violation && serious)

theorem serious_violation_triggers_all_responses (a b c : Bool)
    (violation : (a || b || c) = true) :
    healthCampaignResponses true a b c true = (true, true, true) := by
  simp [healthCampaignResponses, violation]

example : healthCampaignResponses true false true false true = (true, true, true) := by decide
example : healthCampaignResponses true true false false false = (true, true, false) := by decide
example : healthCampaignResponses false true true true true = (false, false, false) := by decide
```

</details>

### [松原市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40)

索引公布日 2025-08-04，施行日 2025-09-01。

> 第三十四条　本条例中下列用语的含义：
> （一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。
> 工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物管理按照国家和本市有关规定执行。
> （二）再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃等；
> （三）可回收物，是指适宜回收和资源化利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
> （四）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括废药品、废杀虫剂、废油漆、废矿物油、消毒剂、溶剂及其包装物，废胶片、废像纸、废荧光灯管、废含汞温度计和血压计、废铅蓄电池、废镍镉电池和氧化汞电池以及电子类危险废物等；
> （五）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括食品加工、饮食服务、集体供餐等产生的食物残余物、废弃食用油脂等餐厨垃圾，居民日常生活产生的食材废料、剩菜剩饭等家庭厨余垃圾，以及农贸市场、农产品批发市场产生的蔬菜瓜果皮等其他厨余垃圾；
> （六）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾之外的其他生活垃圾，包括脏污衣物、旧毛巾、污染的餐巾纸、卫生间废纸、破碎陶瓷碗、笔、胶带、烟蒂、厨余垃圾袋、带有塑料内衬的纸张纸盒等；
> （七）大件垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的，重量超过5公斤或者体积超过0.2立方米或者长度超过1米，且整体性强、需要拆解处理的废旧家具及其他生活废弃物。

[第 34 条 · 第三十四条第七项 · 查看 Lean 形式化](松原市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条第七项。日常生活或其服务活动产生的生活废弃物，须整体性强、需要拆解，且重量逾5公斤、体积逾0.2立方米或长度逾1米三者至少具一，才归入大件垃圾 -/
def bulkyWaste (fromDailyLifeOrServices cohesive needsDismantling : Prop)
    (weightGrams volumeCubicCentimetres lengthMillimetres : Rat) : Prop :=
  fromDailyLifeOrServices ∧ cohesive ∧ needsDismantling ∧
    (5000 < weightGrams ∨ 200000 < volumeCubicCentimetres ∨ 1000 < lengthMillimetres)

theorem bulkyWasteOfLengthOverOneMetre (fromDailyLifeOrServices cohesive needsDismantling : Prop)
    (weightGrams volumeCubicCentimetres lengthMillimetres : Rat)
    (hOrigin : fromDailyLifeOrServices) (hCohesion : cohesive) (hDismantling : needsDismantling)
    (hLength : 1000 < lengthMillimetres) :
    bulkyWaste fromDailyLifeOrServices cohesive needsDismantling
      weightGrams volumeCubicCentimetres lengthMillimetres :=
  ⟨hOrigin, hCohesion, hDismantling, Or.inr (Or.inr hLength)⟩

example : bulkyWaste True True True 4900 199000 1001 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste True True True 5000 200000 1000 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste True True False 6000 300000 1200 := by unfold bulkyWaste; decide
```

</details>

### [松原市网络文明建设条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c)

索引公布日 2023-07-31，施行日 2023-08-01。

> 第七条　互联网新闻信息服务单位和政务新媒体主办单位要建立健全值班值守制度，加强日常监测，确保信息更新及时、内容准确权威，发现违法和不良信息应当第一时间处置。

[第 7 条 · 第七条值班与日常信息管理 · 查看 Lean 形式化](松原市网络文明建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条值班与日常信息管理。互联网新闻信息服务单位和政务新媒体主办单位须建立健全值班值守制度，加强日常监测，及时更新并保证信息准确权威。 -/
def routineInformationDuties (newsService governmentMedia dutySystem monitoring timely accurateAuthoritative : Bool) : Prop :=
  (newsService = true ∨ governmentMedia = true) →
    dutySystem = true ∧ monitoring = true ∧ timely = true ∧ accurateAuthoritative = true

theorem monitoringRequired {newsService governmentMedia dutySystem timely accurateAuthoritative : Bool}
    (covered : newsService = true ∨ governmentMedia = true) :
    ¬ routineInformationDuties newsService governmentMedia dutySystem false timely accurateAuthoritative := by
  intro compliant
  exact Bool.noConfusion (compliant covered).2.1

example : routineInformationDuties true false true true true true := by
  unfold routineInformationDuties
  decide

example : ¬ routineInformationDuties false true true false true true :=
  monitoringRequired (Or.inr rfl)
```

</details>

### [松原市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037)

索引公布日 2018-09-21，施行日 2019-01-01。

> 第十一条　饮用水水源环境保护规划应当包括：饮用水水源基础情况调查和环境状况评价，饮用水水源污染负荷控制，饮用水水源环境保护工程规划和饮用水水源保护区的核定与补充划分等。
> 饮用水水源安全保障规划应当包括：饮用水水源安全状况调查评价、水源建设、水源保护、水源涵养以及监控设施和应急措施等。

[第 11 条 · 第十一条饮用水水源环境保护规划 · 查看 Lean 形式化](松原市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条饮用水水源环境保护规划。核验条文明列的基础调查和环境评价、污染负荷控制、保护工程规划、保护区核定与补充划分四类内容。 -/
def listedEnvironmentalPlanContents (baselineAssessment loadControl worksPlan zoneDelineation : Bool) : Prop :=
  baselineAssessment = true ∧ loadControl = true ∧ worksPlan = true ∧ zoneDelineation = true

theorem zoneDelineationRequired {baselineAssessment loadControl worksPlan : Bool} :
    ¬ listedEnvironmentalPlanContents baselineAssessment loadControl worksPlan false := by
  intro complete
  exact Bool.noConfusion complete.2.2.2

example : listedEnvironmentalPlanContents true true true true := by
  unfold listedEnvironmentalPlanContents
  decide

example : ¬ listedEnvironmentalPlanContents true true true false :=
  zoneDelineationRequired
```

</details>

> 第二十二条　禁止任何单位和个人擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离防护网等设施。

[第 22 条 · 第二十二条保护区设施 · 查看 Lean 形式化](松原市饮用水水源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条保护区设施。适用于属于饮用水水源保护区的地理界标、警示标志、隔离防护网等设施，禁止擅自改变或者破坏。 -/
def prohibitedFacilityInterference (coveredFacility withoutAuthorization changed damaged : Bool) : Prop :=
  coveredFacility = true ∧ withoutAuthorization = true ∧ (changed = true ∨ damaged = true)

theorem unauthorizedDamageProhibited (changed : Bool) :
    prohibitedFacilityInterference true true changed true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : prohibitedFacilityInterference true true false true :=
  unauthorizedDamageProhibited false

example : ¬ prohibitedFacilityInterference true false true false := by
  unfold prohibitedFacilityInterference
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [松原市农村人居环境治理条例](原文/松原市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 11 条 · 会同办理](条文补录1201.lean#L26) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 21 条 · 分项义务](条文补录301.lean#L31) · [第 22 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 23 条 · 义务](行为规范001.lean#L12) · [24](松原市农村人居环境治理条例.lean#L11) · [第 25 条 · 依规办理核对](条文补录3801.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 分项禁止](条文补录301.lean#L51) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 29 条 · 直接负责事项](条文补录801.lean#L26) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 32 条 · 直接负责事项](条文补录801.lean#L41) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 34 条 · 标准规范核对](条文补录1401.lean#L26) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 37 条 · 及时办理](条文补录1201.lean#L39) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 39 条 · 鼓励事项](条文补录1501.lean#L12) · [第 40 条 · 列举前两项禁止核对](条文补录6101.lean#L28) · [第 41 条 · 并列四项任务](条文补录1101.lean#L52) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 43 条 · 直接负责事项](条文补录801.lean#L56) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 45 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 46 条 · 罚款上限](条文补录101.lean#L13) · [第 47 条 · 倍数罚款](条文补录101.lean#L27) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 50 条 · 何时开始施行](条文补录14201.lean#L14) |
| [松原市农村道路交通安全治理条例](原文/松原市农村道路交通安全治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145) | 29 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 并列五项任务](条文补录1101.lean#L65) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 9 条 · 会同机构与办理环节](条文补录14802.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L19) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 组织开展活动](条文补录1701.lean#L25) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [17](松原市农村道路交通安全治理条例.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L78) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [20](松原市农村道路交通安全治理条例.lean#L27) · [第 21 条 · 周期办理](条文补录1201.lean#L52) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 并列义务](条文补录401.lean#L41) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 29 条 · 何时开始施行](条文补录001.lean#L14) |
| [松原市制定地方性法规条例](原文/松原市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L26) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 过半数](条文补录101.lean#L41) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 29 条 · 条件许可行为](条文补录901.lean#L12) · [第 30 条 · 可选行为记录](条文补录9901.lean#L12) · [第 31 条 · 报告报送要求](条文补录2401.lean#L11) · [32](松原市制定地方性法规条例.lean#L13) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 34 条 · 条件义务](条文补录401.lean#L93) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L54) · [第 38 条 · 可选决策程序](条文补录3101.lean#L26) · [第 39 条 · 可选办理方式](条文补录3101.lean#L40) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 42 条 · 分句条件义务](条文补录601.lean#L14) · [第 43 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 44 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 45 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 47 条 · 决定审批主体](条文补录2201.lean#L12) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 49 条 · 过半数](条文补录101.lean#L68) · [第 50 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 51 条 · 条件许可行为](条文补录901.lean#L25) · [第 52 条 · 条件义务](条文补录401.lean#L106) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 54 条 · 条件义务](条文补录401.lean#L119) · [第 55 条 · 条件义务](条文补录401.lean#L132) · [第 56 条 · 报告报送要求](条文补录2401.lean#L24) · [第 57 条 · 义务](行为规范001.lean#L30) · [第 58 条 · 何时开始施行](条文补录001.lean#L27) |
| [松原市城区养犬管理条例](原文/松原市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 7 条 · 并列义务](条文补录401.lean#L145) · [8](松原市城区养犬管理条例.lean#L11) · [9](松原市城区养犬管理条例.lean#L61) · [第 10 条 · 日数余量](条文补录001.lean#L40) · [第 11 条 · 全部条件](条文补录001.lean#L57) · [第 12 条 · 分项义务](条文补录301.lean#L70) · [第 13 条 · 工作日数余量](条文补录001.lean#L75) · [第 14 条 · 日数余量](条文补录001.lean#L89) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 日数余量](条文补录001.lean#L103) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 分项义务](条文补录301.lean#L90) · [第 20 条 · 禁止行为](条文补录001.lean#L117) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L27) · [23](松原市城区养犬管理条例.lean#L34) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 条件许可行为](条文补录901.lean#L38) · [第 26 条 · 普遍禁止](条文补录701.lean#L14) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 层级履行核对](条文补录4701.lean#L43) · [第 30 条 · 鼓励事项](条文补录1501.lean#L40) · [第 31 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 33 条 · 罚款区间](条文补录001.lean#L138) · [第 34 条 · 罚款区间](条文补录001.lean#L151) · [第 35 条 · 罚款区间](条文补录001.lean#L164) · [第 36 条 · 罚款区间](条文补录001.lean#L177) · [第 37 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 38 条 · 罚款区间](条文补录001.lean#L190) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L203) · [第 41 条 · 罚款区间](条文补录001.lean#L216) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 43 条 · 任一情形](条文补录001.lean#L229) · [44](松原市城区养犬管理条例.lean#L84) · [第 45 条 · 何时开始施行](条文补录001.lean#L245) |
| [松原市城市供热管理条例](原文/松原市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L37) · [第 7 条 · 义务](行为规范001.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L45) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 条件禁止](条文补录401.lean#L197) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 并列义务](条文补录401.lean#L210) · [第 14 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 条件禁止](条文补录401.lean#L223) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 分项义务](条文补录301.lean#L111) · [第 21 条 · 禁止行为](条文补录001.lean#L258) · [第 22 条 · 条件义务](条文补录401.lean#L249) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 26 条 · 阶段禁止](条文补录501.lean#L67) · [第 27 条 · 条件义务](条文补录401.lean#L262) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 30 条 · 任一情形](条文补录001.lean#L279) · [第 31 条 · 条件义务](条文补录401.lean#L275) · [第 32 条 · 禁止行为](条文补录001.lean#L295) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 36 条 · 阶段义务](条文补录501.lean#L80) · [第 37 条 · 立即办理](条文补录1201.lean#L65) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 40 条 · 制定编制主体](条文补录2201.lean#L25) · [第 41 条 · 义务](行为规范001.lean#L49) · [42](松原市城市供热管理条例.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L53) · [第 44 条 · 罚款区间](条文补录001.lean#L315) · [第 45 条 · 罚款区间](条文补录001.lean#L328) · [46](松原市城市供热管理条例.lean#L37) · [第 47 条 · 罚款区间](条文补录001.lean#L341) · [第 48 条 · 罚款区间](条文补录001.lean#L354) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 50 条 · 倍数罚款](条文补录101.lean#L82) · [第 51 条 · 罚款区间](条文补录001.lean#L367) · [第 52 条 · 罚款区间](条文补录001.lean#L386) · [第 53 条 · 罚款区间](条文补录001.lean#L399) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 55 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 56 条 · 何时开始施行](条文补录14201.lean#L28) |
| [松原市城市公园广场管理条例](原文/松原市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 义务](行为规范001.lean#L60) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 普遍禁止](条文补录701.lean#L27) · [第 10 条 · 办理程度核对](条文补录2501.lean#L26) · [第 11 条 · 协调关系核对](条文补录2701.lean#L51) · [第 12 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 并列时效核对](条文补录2301.lean#L12) · [第 17 条 · 规定要求核对](条文补录1401.lean#L52) · [第 18 条 · 分项义务](条文补录301.lean#L135) · [19](松原市城市公园广场管理条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L64) · [第 21 条 · 分项义务](条文补录301.lean#L155) · [第 22 条 · 义务](行为规范001.lean#L68) · [第 23 条 · 义务](行为规范001.lean#L72) · [第 24 条 · 分项义务](条文补录301.lean#L175) · [第 25 条 · 条件义务](条文补录401.lean#L288) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [28](松原市城市公园广场管理条例.lean#L38) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 30 条 · 罚款区间](数值规则.lean#L40) · [第 31 条 · 罚款区间](条文补录001.lean#L417) · [第 32 条 · 任一情形](条文补录001.lean#L437) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 34 条 · 何时开始施行](条文补录14201.lean#L45) |
| [松原市城市市容和环境卫生管理条例](原文/松原市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [5](松原市城市市容和环境卫生管理条例.lean#L47) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 并列义务](条文补录401.lean#L301) · [第 17 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 21 条 · 标准规范核对](条文补录1401.lean#L65) · [第 22 条 · 组织职责核对](条文补录2801.lean#L26) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 24 条 · 依规办理核对](条文补录3801.lean#L54) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 26 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [27](松原市城市市容和环境卫生管理条例.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 罚款区间](条文补录001.lean#L454) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 31 条 · 罚款区间](条文补录001.lean#L467) · [第 32 条 · 罚款区间](条文补录001.lean#L481) · [第 33 条 · 罚款区间](数值规则.lean#L53) · [第 34 条 · 罚款区间](条文补录001.lean#L496) · [第 35 条 · 罚款区间](条文补录001.lean#L509) · [第 36 条 · 何时开始施行](条文补录001.lean#L526) |
| [松原市城市建筑垃圾管理条例](原文/松原市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域边界与适用事项比对](条文补录14803.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 工作日数余量](条文补录001.lean#L539) · [8](松原市城市建筑垃圾管理条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 10 条 · 义务](行为规范001.lean#L83) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 分项义务](条文补录301.lean#L194) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L87) · [第 15 条 · 条件义务](条文补录401.lean#L314) · [第 16 条 · 分项义务](条文补录301.lean#L215) · [第 17 条 · 鼓励事项](条文补录1501.lean#L68) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L91) · [第 20 条 · 分项义务](条文补录301.lean#L240) · [第 21 条 · 罚款区间](条文补录001.lean#L556) · [第 22 条 · 罚款区间](条文补录001.lean#L570) · [第 23 条 · 罚款区间](条文补录001.lean#L586) · [第 24 条 · 罚款区间](条文补录001.lean#L599) · [第 25 条 · 罚款区间](条文补录001.lean#L612) · [第 26 条 · 义务](行为规范001.lean#L95) · [第 27 条 · 任一情形](条文补录001.lean#L625) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [30](施行日期.lean#L1) |
| [松原市城市绿化条例](原文/松原市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 8 条 · 周期办理](条文补录1201.lean#L130) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 办理依据核对](条文补录3801.lean#L68) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 并列两项任务](条文补录1101.lean#L91) · [第 14 条 · 分项义务](条文补录301.lean#L262) · [第 15 条 · 禁止](行为规范001.lean#L102) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 17 条 · 阶段义务](条文补录501.lean#L106) · [第 18 条 · 办理管理主体](条文补录2201.lean#L38) · [第 19 条 · 分项义务](条文补录301.lean#L285) · [第 20 条 · 禁止](行为规范001.lean#L106) · [第 21 条 · 禁止](行为规范001.lean#L110) · [第 22 条 · 禁止](行为规范001.lean#L114) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 24 条 · 条件义务](条文补录401.lean#L327) · [第 25 条 · 禁止行为](条文补录001.lean#L640) · [26](松原市城市绿化条例.lean#L11) · [27](松原市城市绿化条例.lean#L28) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 30 条 · 倍数罚款](条文补录101.lean#L96) · [第 31 条 · 罚款上限](条文补录101.lean#L110) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 33 条 · 罚款区间](数值规则.lean#L66) · [第 34 条 · 罚款区间](条文补录001.lean#L661) · [第 35 条 · 罚款上限](条文补录101.lean#L121) · [第 36 条 · 任一情形](条文补录001.lean#L676) · [第 37 条 · 何时开始施行](条文补录001.lean#L695) |
| [松原市大气污染防治条例](原文/松原市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L121) · [第 5 条 · 并列义务](条文补录401.lean#L340) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L133) · [第 9 条 · 分句条件禁止](条文补录601.lean#L53) · [第 10 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 并列义务](条文补录401.lean#L353) · [第 12 条 · 义务](行为规范001.lean#L141) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L145) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [20](松原市大气污染防治条例.lean#L11) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 26 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 27 条 · 罚款区间](数值规则.lean#L79) · [第 28 条 · 罚款区间](条文补录001.lean#L708) · [第 29 条 · 罚款区间](条文补录001.lean#L721) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 32 条 · 何时开始施行](条文补录14201.lean#L62) |
| [松原市文明行为促进条例](原文/松原市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L152) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L60) · [10](松原市文明行为促进条例.lean#L11) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 12 条 · 义务](行为规范001.lean#L156) · [第 13 条 · 义务](行为规范001.lean#L160) · [第 14 条 · 明确事项核对](条文补录3001.lean#L25) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [16](松原市文明行为促进条例.lean#L37) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 19 条 · 鼓励事项](条文补录1501.lean#L82) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L164) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L116) · [23](松原市文明行为促进条例.lean#L53) · [第 24 条 · 清单义务适用](条文补录2001.lean#L41) · [第 25 条 · 会同办理](条文补录1201.lean#L156) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 鼓励职责核对](条文补录2801.lean#L39) · [第 28 条 · 开展活动](条文补录1701.lean#L103) · [第 29 条 · 并列义务](条文补录401.lean#L366) · [第 30 条 · 罚款区间](数值规则.lean#L92) · [31](松原市文明行为促进条例.lean#L81) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 33 条 · 何时开始施行](条文补录001.lean#L736) |
| [松原市海绵城市建设管理条例](原文/松原市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L66) · [10](松原市海绵城市建设管理条例.lean#L54) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [第 14 条 · 组织职责核对](条文补录2801.lean#L52) · [第 15 条 · 义务与禁止](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L171) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 20 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 21 条 · 办理管理主体](条文补录2201.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L175) · [第 23 条 · 依法履行事项核对](条文补录5501.lean#L12) · [24](松原市海绵城市建设管理条例.lean#L11) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 27 条 · 鼓励支持职责核对](条文补录2801.lean#L65) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 29 条 · 职责分工事项](条文补录801.lean#L146) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 31 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [33](松原市海绵城市建设管理条例.lean#L79) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 责任转致核对](条文补录3301.lean#L54) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 38 条 · 何时开始施行](条文补录001.lean#L749) |
| [松原市爱国卫生条例](原文/松原市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3) | 46 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L66) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 8 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [11](松原市爱国卫生条例.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [15](松原市爱国卫生条例.lean#L64) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 18 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 22 条 · 加强工作](条文补录1701.lean#L116) · [第 23 条 · 层级履行核对](条文补录4701.lean#L88) · [第 24 条 · 层级履行核对](条文补录4701.lean#L103) · [第 25 条 · 加强工作](条文补录1701.lean#L129) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 30 条 · 周期办理](条文补录1201.lean#L169) · [第 31 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 32 条 · 及时办理](条文补录1201.lean#L182) · [第 33 条 · 阶段义务](条文补录501.lean#L119) · [第 34 条 · 义务](行为规范001.lean#L182) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 36 条 · 可选行为记录](条文补录9901.lean#L31) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 38 条 · 条件禁止](条文补录401.lean#L379) · [39](松原市爱国卫生条例.lean#L30) · [第 40 条 · 罚款区间](条文补录001.lean#L762) · [第 41 条 · 罚款区间](条文补录001.lean#L775) · [第 42 条 · 罚款区间](数值规则.lean#L110) · [第 43 条 · 法律法规转致](条文补录1001.lean#L39) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 46 条 · 何时开始施行](条文补录001.lean#L791) |
| [松原市生活垃圾分类管理条例](原文/松原市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 并列三项任务](条文补录1101.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L189) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 9 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 会同办理](条文补录1201.lean#L195) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 13 条 · 义务](行为规范001.lean#L193) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 15 条 · 分句条件义务](条文补录601.lean#L105) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 17 条 · 分项义务](条文补录301.lean#L339) · [第 18 条 · 办理管理主体](条文补录2201.lean#L64) · [第 19 条 · 层级履行核对](条文补录4701.lean#L118) · [第 20 条 · 分项义务](条文补录301.lean#L360) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 23 条 · 条件义务](条文补录401.lean#L392) · [第 24 条 · 分项义务](条文补录301.lean#L381) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 26 条 · 如实提供](条文补录1201.lean#L221) · [第 27 条 · 并列义务](条文补录401.lean#L405) · [第 28 条 · 义务](行为规范001.lean#L197) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 30 条 · 社会公开](条文补录1201.lean#L234) · [第 31 条 · 罚款区间](数值规则.lean#L123) · [第 32 条 · 罚款区间](条文补录001.lean#L804) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L68) · [34](松原市生活垃圾分类管理条例.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L817) |
| [松原市网络文明建设条例](原文/松原市网络文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c) | 15 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 4 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 5 条 · 禁止行为](条文补录001.lean#L830) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [7](松原市网络文明建设条例.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 11 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 12 条 · 罚款区间](数值规则.lean#L136) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 15 条 · 何时开始施行](条文补录001.lean#L852) |
| [松原市饮用水水源保护条例](原文/松原市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L403) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L96) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 8 条 · 并列两项任务](条文补录1101.lean#L117) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 组织活动](条文补录1701.lean#L155) · [11](松原市饮用水水源保护条例.lean#L11) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 制定编制主体](条文补录2201.lean#L77) · [第 15 条 · 组织实施主体](条文补录2201.lean#L90) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 并列两项任务](条文补录1101.lean#L130) · [第 18 条 · 层级履行核对](条文补录4701.lean#L133) · [第 19 条 · 及时办理](条文补录1201.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L204) · [第 21 条 · 分项义务](条文补录301.lean#L419) · [22](松原市饮用水水源保护条例.lean#L32) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 24 条 · 分句条件义务](条文补录601.lean#L118) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 27 条 · 禁止](行为规范001.lean#L208) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 32 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 33 条 · 组织开展活动](条文补录1701.lean#L168) · [第 34 条 · 分句条件义务](条文补录601.lean#L131) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 37 条 · 加强工作](条文补录1701.lean#L181) · [第 38 条 · 加强工作](条文补录1701.lean#L194) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 41 条 · 逐年办理](条文补录1201.lean#L260) · [第 42 条 · 罚款区间](数值规则.lean#L149) · [第 43 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 44 条 · 罚款区间](条文补录001.lean#L865) · [第 45 条 · 任一情形](条文补录001.lean#L884) · [第 46 条 · 何时开始施行](条文补录001.lean#L907) |
| [松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释](原文/松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef45a89e32daa) | 待核 | [原文第 25 行](原文/松原市人民代表大会常务委员会关于《松原市爱国卫生条例》第十八条的解释.md?plain=1#L25) · [节选 · 适用禁止吸烟的释义](条文节选.lean#L8) |
