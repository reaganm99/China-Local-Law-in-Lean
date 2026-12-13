# 赤峰市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 564 / 564 个可计条号，其中 549 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [赤峰市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22)

按索引 2024-06-12 公布版本，2024-06-12 施行。

> 第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](赤峰市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [赤峰市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0)

索引公布日 2025-08-07，施行日 2025-09-01。

> 第二十九条　市、旗县区人民政府及其有关部门应当创新人才引进、培养和使用机制，对市场主体需求的高层次人才在医疗社保、住房安居、配偶安置、子女入学等方面提供便利。优化市场主体用工服务，支持市场主体采用灵活用工等方式，引导有需求的市场主体开展共享用工合作。

[第 29 条 · 人才便利及共享用工引导 · 查看 Lean 形式化](赤峰市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才便利及共享用工引导。市场主体需求的高层次人才对应便利，存在共享用工需求的市场主体对应合作引导。 -/
def talentConvenience (marketDemand highLevel : Bool) : Bool :=
  marketDemand && highLevel

def sharedEmploymentGuidance (marketEntity sharedEmploymentNeed : Bool) : Bool :=
  marketEntity && sharedEmploymentNeed

theorem sharedEmploymentIndependent (highLevel : Bool) :
    talentConvenience false highLevel = false ∧ sharedEmploymentGuidance true true = true := by
  simp [talentConvenience, sharedEmploymentGuidance]

example : talentConvenience true true = true := by decide
example : talentConvenience true false = false := by decide
example : sharedEmploymentGuidance true false = false := by decide
```

</details>

> 第三十九条　人民法院应当畅通涉企诉讼绿色通道，深化繁简分流机制改革，强化民事、行政、刑事程序衔接，依托人民法院在线服务平台，推进全流程网上办案，为市场主体提供智能、便捷和公正的诉讼服务。

[第 39 条 · 涉企诉讼服务工作要求 · 查看 Lean 形式化](赤峰市优化营商环境条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉企诉讼服务工作要求。法院应畅通绿色通道、深化繁简分流改革、强化三类程序衔接并依托在线服务平台推进全流程网上办案。 -/
def enterpriseLitigationMeasures (greenChannel caseDiversion procedureCoordination
    courtPlatform fullProcessOnline : Bool) : Bool :=
  greenChannel && caseDiversion && procedureCoordination && courtPlatform && fullProcessOnline

theorem coordinationRequired (greenChannel caseDiversion courtPlatform fullProcessOnline : Bool) :
    enterpriseLitigationMeasures greenChannel caseDiversion false courtPlatform fullProcessOnline = false := by
  simp [enterpriseLitigationMeasures]

example : enterpriseLitigationMeasures true true true true true = true := by decide
example : enterpriseLitigationMeasures true true true false true = false := by decide
```

</details>

### [赤峰市促进小米产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb)

索引公布日 2024-08-06，施行日 2024-09-01。

> 第三十二条　市、旗县区人民政府农牧和市场监督管理等部门负责小米质量安全的监督管理工作，明确种植、收储、加工、销售等管理职责，加强协调配合和执法衔接，及时共享监督管理信息，并按照职责权限向社会发布。

[第 32 条 · 监督管理信息共享及发布 · 查看 Lean 形式化](赤峰市促进小米产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理信息共享及发布。承担监管工作的部门及时共享监管信息，并按职责权限发布 -/
def informationSharing (responsibleOffice oversightInformation : Bool) : Bool :=
  responsibleOffice && oversightInformation

def publicRelease (responsibleOffice oversightInformation authorized : Bool) : Bool :=
  informationSharing responsibleOffice oversightInformation && authorized

theorem publicRelease_iff (d i a : Bool) :
    publicRelease d i a = true ↔ d = true ∧ i = true ∧ a = true := by
  cases d <;> cases i <;> cases a <;> decide

example : publicRelease true true true = true := rfl
example : informationSharing true true = true ∧ publicRelease true true false = false :=
  ⟨rfl, rfl⟩
```

</details>

> 第三十九条　违反本条例第三十六条第三款规定，冒用地理标志或者销售冒用地理标志的小米的，由市、旗县区人民政府市场监督管理等部门按照职责依据有关法律、法规的规定给予处罚。

[第 39 条 · 冒用地理标志的处罚职责 · 查看 Lean 形式化](赤峰市促进小米产业发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冒用地理标志的处罚职责。冒用地理标志或销售冒用地理标志的小米，由有职责的市、旗县区相关部门依法处罚 -/
def markPenalty (competentLocalOffice legalBasis misuse saleWithMisusedMark : Bool) : Bool :=
  competentLocalOffice && legalBasis && (misuse || saleWithMisusedMark)

theorem markPenalty_iff (c b m s : Bool) :
    markPenalty c b m s = true ↔ c = true ∧ b = true ∧ (m = true ∨ s = true) := by
  cases c <;> cases b <;> cases m <;> cases s <;> decide

example : markPenalty true true false true = true := rfl
example : markPenalty true true true false = true := rfl
example : markPenalty true true false false = false := rfl
example : markPenalty false true true false = false := rfl
```

</details>

### [赤峰市农村牧区人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十六条　农村牧区生活垃圾清理分类实行责任人制度，责任人负责责任区域内垃圾的清理和分类：
> （一）农牧民住所以及院落周围，居住者或者使用者为责任人；
> （二）嘎查村范围内的道路、河道、沟渠、地头、林地等公共区域，嘎查村民委员会或者居民委员会为责任人；
> （三）集市、农贸市场，管理者为责任人；
> （四）商店、旅游、餐饮、娱乐等经营场所，经营者为责任人；
> （五）公园、广场、公共绿地等公共场所，管理者为责任人；
> （六）单位办公和生产场所，单位为责任人；
> （七）施工现场，施工单位为责任人。
> 依照前款规定不能确定责任人的，由苏木乡镇人民政府或者街道办事处予以确定。

[第 16 条 · 集市和农贸市场责任及兜底 · 查看 Lean 形式化](赤峰市农村牧区人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集市和农贸市场责任及兜底。对集市和农贸市场由管理者负责，按列举规则无法确定时由苏木乡镇人民政府或街道办事处确定 -/
inductive MarketResponsibility where
  | manager (id : Nat)
  | designate
  deriving DecidableEq

def marketResponsibility (manager : Option Nat) : MarketResponsibility :=
  match manager with
  | some id => .manager id
  | none => .designate

theorem marketResponsibilityFallback (manager : Option Nat) :
    marketResponsibility manager = .designate ↔ manager = none := by
  cases manager <;> simp [marketResponsibility]

example : marketResponsibility none = .designate := by rfl
example : marketResponsibility (some 1) ≠ .designate := by unfold marketResponsibility; decide
```

</details>

> 第十七条　农村牧区生活垃圾按照下列要求分类投放、分类收集、分类处置：
> （一）堆肥垃圾应当投放到设在庭院内的户用堆肥池，或者投放到村组集中堆肥池，用于堆肥还田；
> （二）燃料垃圾应当定点存放，用作生活燃料；
> （三）填坑垃圾应当运到村组指定地点，用于铺路垫坑；
> （四）可回收垃圾可以自行售卖，或者投放到对应垃圾收集容器，由保洁员收集，由相关企业回收利用；
> （五）有害垃圾应当妥善存放，由所在地苏木乡镇人民政府或者街道办事处委托专业单位单独收运到相关危险废物处理场所处置。
> 鼓励通过积分兑奖、星级评定等形式，促进村民、驻村单位等开展生活垃圾分类减量。

[第 17 条 · 可回收垃圾投放与处置 · 查看 Lean 形式化](赤峰市农村牧区人居环境治理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可回收垃圾投放与处置。可回收垃圾可以自行售卖，或投放到对应容器并由保洁员收集、相关企业回收利用 -/
def recyclableRoute (sold correctContainer collected recycled : Bool) : Bool :=
  sold || (correctContainer && collected && recycled)

theorem containerNeedsCollectionAndRecycling (collected recycled : Bool) :
    recyclableRoute false true collected recycled = (collected && recycled) := by
  rfl

example : recyclableRoute true false false false = true := by decide
example : recyclableRoute false true true false = false := by decide
```

</details>

### [赤峰市地下水保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十四条　在再生水或者地表水输配管网覆盖范围内，除食品、制药等对水质有特殊要求的企业外，工业生产应当使用再生水或者地表水，禁止使用地下水。

[第 14 条 · 工业生产用水的地下水禁用条件 · 查看 Lean 形式化](赤峰市地下水保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业生产用水的地下水禁用条件。输配管网覆盖范围内的工业生产禁止使用地下水，有特殊水质要求的企业除外。 -/
def industrialGroundwaterBan (industrial reclaimedNetwork surfaceNetwork specialQuality : Bool) : Prop :=
  industrial = true ∧ (reclaimedNetwork = true ∨ surfaceNetwork = true) ∧ specialQuality = false

theorem special_water_quality_excludes_groundwater_ban (industrial reclaimed surface : Bool) :
    ¬ industrialGroundwaterBan industrial reclaimed surface true := by
  intro h
  exact Bool.noConfusion h.2.2

example : industrialGroundwaterBan true false true false := by unfold industrialGroundwaterBan; decide
example : ¬ industrialGroundwaterBan true false false false := by unfold industrialGroundwaterBan; decide
```

</details>

> 第十九条　实行区域地下水取用水总量控制和水位控制制度。以旗县区为单位，年度地下水取用水总量达到或者超过控制指标的，或者地下水水位达到或者低于该行政区域控制水位的，相应削减该行政区域下一年度取用地下水指标，并严格控制旧井更新。
> 本条例所称旧井更新是指取水井干涸或者水量过小以及井壁坍塌等原因造成该井不能使用，在以原井位为中心，半径六十米范围内新打井。

[第 19 条 · 旗县区地下水控制指标的触发条件 · 查看 Lean 形式化](赤峰市地下水保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旗县区地下水控制指标的触发条件。年度取用水总量达到或超过控制指标，或者水位达到或低于控制水位，须削减下一年度取用指标并严格控制旧井更新。 -/
def controlsTriggered (annualVolume volumeLimit : Nat) (waterLevel controlLevel : Int) : Prop :=
  volumeLimit ≤ annualVolume ∨ waterLevel ≤ controlLevel

theorem level_at_control_threshold_triggers_measures (annualVolume volumeLimit : Nat)
    (controlLevel : Int) :
    controlsTriggered annualVolume volumeLimit controlLevel controlLevel :=
  Or.inr (Int.le_refl _)

example : controlsTriggered 9 10 (-5) (-5) := by unfold controlsTriggered; decide
example : controlsTriggered 10 10 (-4) (-5) := by unfold controlsTriggered; decide
example : ¬ controlsTriggered 9 10 (-4) (-5) := by unfold controlsTriggered; decide
```

</details>

### [赤峰市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十二条　市政基础设施工程施工，除采取本条例第十一条规定的措施外，还应当采取下列扬尘污染防治措施：
> （一）采取分段开挖、分段回填方式施工；
> （二）路面切割、破碎和挖掘等作业，采取洒水、喷淋等措施；
> （三）已回填的沟槽，采取夯实、洒水、覆盖等措施；清扫施工现场，采取洒水措施；
> （四）道路或者绿地内管线敷设工程完工后，在三日内恢复原貌；绿地暂不能恢复原貌的，采取覆盖措施；
> （五）法律、法规规定的其他污染防治措施。

[第 12 条 · 第十二条第四项的管线敷设工程 · 查看 Lean 形式化](赤峰市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第四项的管线敷设工程。道路内工程完工后三日内恢复原貌，绿地暂不能恢复原貌时采取覆盖措施。 -/
inductive PipelineLocation where
  | road
  | greenSpace (temporarilyUnableToRestore : Bool)

def pipelineSiteMeasures (location : PipelineLocation) (restorationDay : Option Nat)
    (covered : Bool) : Prop :=
  match location with
  | .greenSpace true => covered = true
  | _ =>
    match restorationDay with
    | some days => days ≤ 3
    | none => False

theorem lateRoadRestorationFails {days : Nat} {covered : Bool} (h : 3 < days) :
    ¬ pipelineSiteMeasures .road (some days) covered :=
  Nat.not_le_of_lt h

example : pipelineSiteMeasures .road (some 3) false := by
  unfold pipelineSiteMeasures
  decide

example : pipelineSiteMeasures (.greenSpace true) none true := by
  unfold pipelineSiteMeasures
  decide

example : ¬ pipelineSiteMeasures (.greenSpace true) none false := by
  unfold pipelineSiteMeasures
  decide
```

</details>

> 第十八条　工业企业除采取本条例第十五条、第十六条规定的措施外，还应当采取下列扬尘污染防治措施：
> （一）厂区内运输道路应当硬化。钢铁、煤炭、水泥、焦化、有色金属冶炼、火电等厂区内运输装卸量较大且易产生扬尘污染的企业，应当使用机械化吸尘式清扫设施，定时对厂区进行清扫、保洁；
> （二）用地范围内裸露土地应当采取覆盖或者绿化措施；
> （三）法律、法规规定的其他污染防治措施。

[第 18 条 · 第十八条第一项、第二项的工业企业厂区措施 · 查看 Lean 形式化](赤峰市扬尘污染防治条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条第一项、第二项的工业企业厂区措施。厂区运输道路须硬化。运输装卸量较大且易产生扬尘污染时须采用机械化吸尘式设施定时清扫保洁。裸露土地须覆盖或绿化。 -/
def industrialSiteMeasures
    (hardened heavyVolume dusty vacuum regularlyCleaned exposed covered greened : Bool) : Prop :=
  hardened = true ∧
  ((heavyVolume = true ∧ dusty = true) → vacuum = true ∧ regularlyCleaned = true) ∧
  (exposed = true → covered = true ∨ greened = true)

theorem highVolumeDustyRequiresCleaning
    {hardened vacuum regularlyCleaned exposed covered greened : Bool}
    (h : industrialSiteMeasures hardened true true vacuum regularlyCleaned exposed covered greened) :
    vacuum = true ∧ regularlyCleaned = true :=
  h.2.1 ⟨rfl, rfl⟩

example : industrialSiteMeasures true true true true true true false true := by
  unfold industrialSiteMeasures
  decide

example : ¬ industrialSiteMeasures true true true true false false false false := by
  unfold industrialSiteMeasures
  decide

example : ¬ industrialSiteMeasures true false true false false true false false := by
  unfold industrialSiteMeasures
  decide
```

</details>

### [赤峰市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8)

索引公布日 2022-10-26，施行日 2022-11-01。

> 第十九条　在城市建成区饲养犬只，遵守下列行为规范：
> （一）按照规定办理养犬登记，注射疫苗；
> （二）携犬只出行应当拴束链绳，由具有完全民事行为能力的人牵领，有效控制，主动避让，不放任、驱使犬只恐吓、伤害他人；
> （三）携犬只出行应当携带清洁用具，及时清除犬只粪便；
> （四）不携犬只（导盲犬、搜救犬等工作犬除外）乘坐公共汽车等公共交通工具，携犬只乘坐客运出租汽车，须征得驾驶人同意；
> （五）不虐待、遗弃犬只；
> （六）其他在城市建成区饲养犬只的文明行为规范。

[第 19 条 · 第四项携犬乘车 · 查看 Lean 形式化](赤峰市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项携犬乘车。城市建成区养犬行为规范中，普通公共交通限工作犬例外，携犬乘坐客运出租汽车须征得驾驶人同意 -/
inductive DogRide where
  | publicBus
  | passengerTaxi

def dogRideAllowed (ride : DogRide) (workingDog driverConsent : Bool) : Bool :=
  match ride with
  | .publicBus => workingDog
  | .passengerTaxi => driverConsent

theorem workingDogTaxiNeedsConsent (driverConsent : Bool) :
    dogRideAllowed .publicBus true driverConsent = true ∧
    dogRideAllowed .passengerTaxi true driverConsent = driverConsent := by
  exact ⟨rfl, rfl⟩

example : dogRideAllowed .publicBus true false = true := by decide
example : dogRideAllowed .publicBus false true = false := by decide
example : dogRideAllowed .passengerTaxi true false = false := by decide
```

</details>

> 第三十八条　任何组织和个人都有权对不文明行为进行投诉举报；对不文明行为采用拍照、录音、录像等形式所做的合法记录，可以提交行政执法部门作为执法的参考。
> 市、旗县区精神文明建设委员会和人民政府应当建立统一的投诉举报平台和投诉举报制度，有关部门接到投诉举报应当及时调查处理，将处理结果告知投诉、举报人，并为投诉、举报人保密。

[第 38 条 · 第二款有关部门收到投诉举报后的义务 · 查看 Lean 形式化](赤峰市文明行为促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款有关部门收到投诉举报后的义务。有关部门接到投诉举报后，须及时调查处理、告知举报人处理结果并为其保密 -/
def reportHandlingMet (received timelyHandling informed confidential : Bool) : Bool :=
  !received || (timelyHandling && informed && confidential)

theorem reportHandlingRequiresConfidentiality (confidential : Bool) :
    reportHandlingMet true true true confidential = confidential := rfl

example : reportHandlingMet true true true true = true := by decide
example : reportHandlingMet true true true false = false := by decide
example : reportHandlingMet true true false true = false := by decide
```

</details>

### [赤峰市旅游市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686)

索引公布日 2026-06-04，施行日 2026-07-01。

> 第二十三条　利用公共资源建设的景区应当按照规定对残疾人、老年人、未成年人、军人、全日制在校学生等实行门票及相关服务费用减免。鼓励其他景区对上述群体实行门票及相关服务费用减免。实行门票及相关服务费用减免的景区，应当明示上述群体享受优惠的条件和其他相关信息。
> 旅游经营者应当为残疾人、老年人、未成年人等群体提供必要的便利服务，旅游经营场所应当规范设置无障碍设施，并应当定期维护，保障正常使用。

[第 23 条 · 景区费用减免及明示 · 查看 Lean 形式化](赤峰市旅游市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区费用减免及明示。公共资源建设景区按规定减免，其他景区实行减免时也应明示优惠条件等信息。 -/
def feeReductionDutiesMet (publicResourceSite reductionApplied noticeGiven : Bool) : Bool :=
  (!publicResourceSite || reductionApplied) && (!reductionApplied || noticeGiven)

theorem noticeDoesNotReplacePublicSiteReduction (noticeGiven : Bool) :
    feeReductionDutiesMet true false noticeGiven = false := by
  cases noticeGiven <;> decide

example : feeReductionDutiesMet true true true = true := by decide
example : feeReductionDutiesMet false true false = false := by decide
example : feeReductionDutiesMet false false false = true := by decide
```

</details>

> 第三十二条　市、旗县区人民政府文化和旅游主管部门应当依托国家旅游监管服务平台，完善信息化监管体系，强化旅游团队信息填报和电子合同归集，推广电子行程单管理，推动旅游市场数智化转型升级，提升旅游市场信息化、智能化监管水平。

[第 32 条 · 旅游信息化监管措施 · 查看 Lean 形式化](赤峰市旅游市场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游信息化监管措施。主管部门依托国家平台强化团队信息填报、电子合同归集并推广电子行程单管理。 -/
def coreDigitalMeasuresMet (nationalPlatform groupReports contractCollection itineraryPromotion : Bool) : Bool :=
  nationalPlatform && groupReports && contractCollection && itineraryPromotion

theorem electronicItineraryPromotionStillRequired (itineraryPromotion : Bool) :
    coreDigitalMeasuresMet true true true itineraryPromotion = itineraryPromotion := by
  cases itineraryPromotion <;> decide

example : coreDigitalMeasuresMet true true true true = true := by decide
example : coreDigitalMeasuresMet true true false true = false := by decide
```

</details>

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [赤峰市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a)

索引公布日 2023-06-09，施行日 2023-08-01。

> 第三条　本条例所称电动车包括电动自行车、电动摩托车和低速电动车。
> 电动自行车是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
> 电动摩托车是指以车载蓄电池作为驱动装置的摩托车，包括轻便摩托车和普通摩托车。
> 低速电动车是指行驶速度低、续驶里程短，用于载客或者载货的三轮、四轮电动机动车（包括老年代步车等）。

[第 3 条 · 低速电动车定义 · 查看 Lean 形式化](赤峰市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低速电动车定义。低速、短续驶里程、三轮或四轮电动机动车及载客或载货用途构成适用条件 -/
def Article3LowSpeedEV
    (wheels : Nat) (electricMotorVehicle lowSpeed shortRange passengers cargo : Bool) : Prop :=
  (wheels = 3 ∨ wheels = 4) ∧ electricMotorVehicle = true ∧
    lowSpeed = true ∧ shortRange = true ∧ (passengers = true ∨ cargo = true)

theorem fourWheelCargoVehicleQualifies :
    Article3LowSpeedEV 4 true true true false true := by
  unfold Article3LowSpeedEV
  decide

example : Article3LowSpeedEV 3 true true true true false := by
  unfold Article3LowSpeedEV
  decide

example : ¬ Article3LowSpeedEV 2 true true true false true := by
  unfold Article3LowSpeedEV
  decide
```

</details>

> 第二十八条　违反本条例第十三条规定，驾驶逾期未登记的电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门责令登记，处警告或者50元罚款；驾驶临时通行号牌有效期满的电动车或者驾驶本条例施行之后不予登记的电动车上道路行驶的，由市、旗县区人民政府公安机关交通管理部门处200元罚款。

[第 28 条 · 驾驶两类特定电动车上道路行驶的二百元罚款 · 查看 Lean 形式化](赤峰市电动车管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶两类特定电动车上道路行驶的二百元罚款。道路行驶条件与临时通行号牌届满或条例施行后不予登记两种情形之一必须同时成立 -/
def Article28TwoHundredYuanFine (onRoad temporaryPlateExpired refusedAfterEffective : Bool) :
    Option Nat :=
  if onRoad && (temporaryPlateExpired || refusedAfterEffective) then some 200 else none

theorem refusedRegistrationOnRoadFine (expired : Bool) :
    Article28TwoHundredYuanFine true expired true = some 200 := by
  cases expired <;> rfl

example : Article28TwoHundredYuanFine true true false = some 200 := rfl

example : Article28TwoHundredYuanFine false true true = none := rfl

example : Article28TwoHundredYuanFine true false false = none := rfl
```

</details>

### [赤峰市禁牧休牧和草畜平衡条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三条　本条例所称禁牧是指在确定的区域实行一年以上禁止放牧的生态保护措施；休牧是指在草畜平衡区实行季节性禁止放牧的生态保护措施；草畜平衡是指天然草原牧草产量与放牧的牲畜数量所需牧草量保持动态平衡。

[第 3 条 · 禁牧定义 · 查看 Lean 形式化](赤峰市禁牧休牧和草畜平衡条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧定义。在确定区域禁止放牧至少一年并作为生态保护措施，属于禁牧 -/
def qualifiesAsGrazingBan
    (areaDesignated prohibitsGrazing ecologicalProtection : Bool)
    (durationAtLeastOneYear : Bool) : Bool :=
  areaDesignated && prohibitsGrazing && ecologicalProtection && durationAtLeastOneYear

theorem grazingBanRequiresDesignatedArea :
    qualifiesAsGrazingBan false true true true = false := rfl

example : qualifiesAsGrazingBan true true true true = true := rfl
example : qualifiesAsGrazingBan true true true false = false := rfl
```

</details>

> 第二十三条　市、旗县区人民政府林业草原主管部门及其监督管理机构、苏木乡镇人民政府工作人员及其他国家机关工作人员在禁牧休牧和草畜平衡管理中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 23 条 · 禁牧休牧和草畜平衡管理中的处分及刑事责任 · 查看 Lean 形式化](赤峰市禁牧休牧和草畜平衡条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧休牧和草畜平衡管理中的处分及刑事责任。对相关失职违法行为的直接责任人员依法给予处分，构成犯罪的依法追究刑事责任 -/
def disciplinaryGround (inGrazingManagement coveredOfficial directlyResponsible
    neglectsDuty abusesPower practicesFavoritism : Bool) : Bool :=
  inGrazingManagement && coveredOfficial && directlyResponsible &&
    (neglectsDuty || abusesPower || practicesFavoritism)

def criminalGround (disciplinaryConditions constitutesCrime : Bool) : Bool :=
  disciplinaryConditions && constitutesCrime

theorem criminalLiabilityRequiresCrime (disciplinaryConditions : Bool) :
    criminalGround disciplinaryConditions false = false := by
  cases disciplinaryConditions <;> rfl

example : criminalGround (disciplinaryGround true true true false true false) true = true := rfl
example : disciplinaryGround true true false true false false = false := rfl
example : criminalGround (disciplinaryGround true true true false true false) false = false := rfl
```

</details>

### [赤峰市红山文化遗址群保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd)

索引公布日 2022-10-26，施行日 2022-10-26。

> 第二十三条　红山文化遗址群出土文物经过研究、修复、登记造册，妥善保管，经文物行政部门批准后，由红山文化遗址博物馆收藏，除需要特殊保护的文物外，应当免费向公众展示。

[第 23 条 · 出土文物的博物馆收藏和免费展示 · 查看 Lean 形式化](赤峰市红山文化遗址群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出土文物的博物馆收藏和免费展示。经过研究、修复、登记造册、妥善保管并获文物行政部门批准的出土文物，由博物馆收藏；无需特殊保护的应免费展示。 -/
def collectionConditions
    (studied restored registered safeguarded approved : Bool) : Prop :=
  studied = true ∧ restored = true ∧ registered = true ∧
    safeguarded = true ∧ approved = true

def freeDisplayRequired
    (studied restored registered safeguarded approved specialProtection : Bool) : Prop :=
  collectionConditions studied restored registered safeguarded approved ∧
    specialProtection = false

theorem eligibleOrdinaryArtifactRequiresDisplay
    (studied restored registered safeguarded approved specialProtection : Bool)
    (eligible : collectionConditions studied restored registered safeguarded approved)
    (ordinary : specialProtection = false) :
    freeDisplayRequired studied restored registered safeguarded approved specialProtection :=
  ⟨eligible, ordinary⟩

example : freeDisplayRequired true true true true true false := by unfold freeDisplayRequired collectionConditions; decide
example : ¬ freeDisplayRequired true true true true true true := by unfold freeDisplayRequired collectionConditions; decide
example : ¬ collectionConditions true true true true false := by unfold collectionConditions; decide
```

</details>

> 第二十六条　在红山文化遗址群保护范围和建设控制地带内拍摄电影、电视剧（片）、广告等活动，应当确保文物和环境安全，依照国家和自治区有关规定需要取得相关部门批准文件的，同时将批准文件交市及红山区文物行政主管部门和红山文化遗址群保护管理机构备案。

[第 26 条 · 保护范围和建设控制地带内拍摄批准文件的备案 · 查看 Lean 形式化](赤峰市红山文化遗址群保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围和建设控制地带内拍摄批准文件的备案。对于区域内依法需要批准文件的拍摄活动，应向市、红山区文物行政主管部门及遗址保护管理机构三方备案，同时确保文物和环境安全。 -/
def filmingCompliant
    (heritageSafe environmentSafe needsApproval hasApproval cityFiled districtFiled managerFiled : Bool) :
    Prop :=
  heritageSafe = true ∧ environmentSafe = true ∧
    (needsApproval = true →
      hasApproval = true ∧ cityFiled = true ∧ districtFiled = true ∧ managerFiled = true)

theorem missingCityFilingFails (heritageSafe environmentSafe hasApproval districtFiled managerFiled : Bool) :
    ¬ filmingCompliant heritageSafe environmentSafe true hasApproval false districtFiled managerFiled := by
  intro compliant
  cases (compliant.2.2 rfl).2.1

example : filmingCompliant true true true true true true true := by unfold filmingCompliant; decide
example : ¬ filmingCompliant true true true true false true true := by unfold filmingCompliant; decide
example : filmingCompliant true true false false false false false := by unfold filmingCompliant; decide
```

</details>

### [赤峰市辽代都城州城帝陵遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b)

索引公布日 2019-12-25，施行日 2020-01-01。

> 第十二条　辽上京遗址、辽中京遗址、祖陵及祖州城、庆陵及庆州城、怀陵及奉陵邑的保护范围以自治区人民政府划定的为准，建设控制地带以自治区人民政府文物主管部门会同城乡规划主管部门划定的为准。
> 饶州故城址、武安州遗址、高州城址的保护范围和建设控制地带在保护规划批准公布以前，以市人民政府公布的为准。

[第 12 条 · 遗址保护范围和建设控制地带的划定依据 · 查看 Lean 形式化](赤峰市辽代都城州城帝陵遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围和建设控制地带的划定依据。区分自治区划定的五组遗址和保护规划批准公布前依市政府公布的三处遗址。 -/
inductive SiteGroup where
  | regional | municipalInterim

inductive BoundaryKind where
  | protectionArea | constructionControlZone

inductive BoundaryBasis where
  | regionalGovernment | regionalHeritageAndPlanning | municipalPublication
  deriving DecidableEq

def boundaryBasis (planApprovedAndPublished : Bool) :
    SiteGroup → BoundaryKind → Option BoundaryBasis
  | .regional, .protectionArea => some .regionalGovernment
  | .regional, .constructionControlZone => some .regionalHeritageAndPlanning
  | .municipalInterim, _ => if planApprovedAndPublished then none else some .municipalPublication

theorem interimMunicipalBoundaries (kind : BoundaryKind) :
    boundaryBasis false .municipalInterim kind = some .municipalPublication := rfl

example : boundaryBasis false .regional .constructionControlZone =
    some .regionalHeritageAndPlanning := rfl
example : boundaryBasis true .municipalInterim .protectionArea ≠
    some .municipalPublication := by decide
```

</details>

> 第十四条　辽代都城州城帝陵遗址保护范围内的村庄和与遗址保护无关的单位应当有计划地搬迁，禁止新建、改建、扩建居民住宅和其他与遗址保护无关的建筑；危害遗址本体安全或者破坏遗址历史风貌的现有建筑物构筑物应当依法逐步进行改造、迁移或者拆除。
> 辽中京遗址的建设控制地带外应当划出一定区域，进行统一规划和建设，用于减少遗址保护范围内生产、生活对遗址本体的危害和破坏。

[第 14 条 · 保护范围内建筑工程禁令 · 查看 Lean 形式化](赤峰市辽代都城州城帝陵遗址保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建筑工程禁令。在遗址保护范围内，禁止居民住宅或其他与遗址保护无关建筑的新建、改建或扩建。 -/
inductive BuildingKind where
  | residence | otherUnrelated | otherProtectionRelated

inductive BuildingWork where
  | newConstruction | alteration | extension | routineMaintenance

def barredBuildingWork (inProtectionArea : Bool) (kind : BuildingKind)
    (work : BuildingWork) : Bool :=
  inProtectionArea &&
    (match kind with
    | .residence | .otherUnrelated => true
    | .otherProtectionRelated => false) &&
    (match work with
    | .newConstruction | .alteration | .extension => true
    | .routineMaintenance => false)

theorem residentialWorksProhibited :
    barredBuildingWork true .residence .newConstruction = true ∧
      barredBuildingWork true .residence .alteration = true ∧
      barredBuildingWork true .residence .extension = true := by decide

example : barredBuildingWork true .otherUnrelated .extension = true := rfl
example : barredBuildingWork false .residence .alteration = false := rfl
```

</details>

### [赤峰市野外防火条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第四条　市、旗县区、苏木乡镇人民政府和街道办事处是野外防火的责任主体，应当建立健全野外防火责任制，划分责任区，落实责任人，并将野外防火工作纳入目标管理考核范围。

[第 4 条 · 责任主体及其行政管理职责 · 查看 Lean 形式化](赤峰市野外防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任主体及其行政管理职责。市、旗县区、苏木乡镇人民政府和街道办事处均须健全责任制、划分责任区、落实责任人并纳入目标管理考核。 -/
inductive ResponsibilityAuthority where
  | cityGovernment | bannerCountyDistrictGovernment | sumuTownshipGovernment
  | subdistrictOffice | other

def administrativeDutiesFulfilled :
    ResponsibilityAuthority → Bool → Bool → Bool → Bool → Bool
  | .other, _, _, _, _ => false
  | _, system, areas, officers, assessment => system && areas && officers && assessment

theorem responsibilityDutiesConditions (authority : ResponsibilityAuthority)
    (system areas officers assessment : Bool) :
    administrativeDutiesFulfilled authority system areas officers assessment = true ↔
      authority ≠ .other ∧
        (system = true ∧ areas = true ∧ officers = true ∧ assessment = true) := by
  cases authority <;> simp [administrativeDutiesFulfilled, and_assoc]

example : administrativeDutiesFulfilled .cityGovernment true true true true = true := rfl
example : administrativeDutiesFulfilled .subdistrictOffice true true true false = false := rfl
example : administrativeDutiesFulfilled .other true true true true = false := rfl
```

</details>

> 第六条　苏木乡镇人民政府、街道办事处应当加强对本辖区野外防火的监督管理，组织开展野外防火知识培训和火灾扑救演练，指导嘎查村民委员会、居民委员会开展群众性防火工作。

[第 6 条 · 辖区监督管理和基层委员会指导职责 · 查看 Lean 形式化](赤峰市野外防火条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区监督管理和基层委员会指导职责。核对苏木乡镇人民政府和街道办事处是否对本辖区履行监督管理职责并指导嘎查村民委员会和居民委员会。 -/
inductive LocalOffice where
  | sumuTownshipGovernment | subdistrictOffice | other

inductive AdministrativeTask where
  | supervise | guideVillageCommittee | guideResidentsCommittee | assessTargets

def hasLocalDuty (withinJurisdiction : Bool) : LocalOffice → AdministrativeTask → Bool
  | .other, _ | _, .assessTargets => false
  | _, _ => withinJurisdiction

theorem localOversightAndGuidance (office : LocalOffice) (withinJurisdiction : Bool) :
    (hasLocalDuty withinJurisdiction office .supervise = true ∧
      hasLocalDuty withinJurisdiction office .guideVillageCommittee = true ∧
      hasLocalDuty withinJurisdiction office .guideResidentsCommittee = true) ↔
      office ≠ .other ∧ withinJurisdiction = true := by
  cases office <;> simp [hasLocalDuty]

example : hasLocalDuty true .subdistrictOffice .guideResidentsCommittee = true := rfl
example : hasLocalDuty false .sumuTownshipGovernment .supervise = false := rfl
example : hasLocalDuty true .other .guideVillageCommittee = false := rfl
```

</details>

### [赤峰市长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d)

索引公布日 2025-04-09，施行日 2025-06-01。

> 第三十一条　市、长城所在地旗县区人民政府应当在保护长城的前提下，选择适宜的长城点段开展国防教育、爱国主义教育和铸牢中华民族共同体意识教育。
> 按照长城保护规划要求，依法将符合条件的长城点段辟为参观游览区，推动长城保护与旅游业融合发展。

[第 31 条 · 辟为参观游览区的条件 · 查看 Lean 形式化](赤峰市长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辟为参观游览区的条件。依照保护规划要求，依法选用符合条件的长城点段 -/
def tourismDesignationConditions (planConforming eligible lawful : Bool) : Bool :=
  planConforming && eligible && lawful

theorem tourismDesignationRequiresPlan (eligible lawful : Bool) :
    tourismDesignationConditions false eligible lawful = false := by
  simp [tourismDesignationConditions]

example : tourismDesignationConditions true true true = true := by decide
example : tourismDesignationConditions true false true = false := by decide
```

</details>

> 第三十二条　违反本条例规定的行为，《中华人民共和国文物保护法》、国务院《长城保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 32 条 · 违反本条例时具体处罚规定的衔接 · 查看 Lean 形式化](赤峰市长城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例时具体处罚规定的衔接。违反本条例且有关法律法规已对该行为作出具体处罚规定时，从其规定 -/
def referToExternalPenalty (localViolation : Bool) (specificProvisions : List Bool) : Bool :=
  localViolation && specificProvisions.any id

theorem specificProvisionTriggersReferral (otherProvisions : List Bool) :
    referToExternalPenalty true (true :: otherProvisions) = true := by
  simp [referToExternalPenalty, List.any]

example : referToExternalPenalty true [false, true] = true := by decide
example : referToExternalPenalty true [false, false] = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [赤峰市人民代表大会及其常务委员会立法条例](原文/赤峰市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 5 条 · 清单义务适用](条文补录2001.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 登记备案要求](条文补录2401.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 决定审批主体](条文补录2201.lean#L25) · [第 26 条 · 派员职责核对](条文补录2801.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 阶段义务](条文补录501.lean#L28) · [第 32 条 · 报告报送要求](条文补录2401.lean#L24) · [33](赤峰市人民代表大会及其常务委员会立法条例.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 可选决策程序](条文补录3101.lean#L68) · [第 40 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 43 条 · 登记备案要求](条文补录2401.lean#L37) · [第 44 条 · 任一情形](条文补录001.lean#L14) · [第 45 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 46 条 · 决定审批主体](条文补录2201.lean#L38) · [第 47 条 · 过半数](条文补录101.lean#L42) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 并列行为核对](条文补录2301.lean#L12) · [第 50 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 52 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 53 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 54 条 · 义务](行为规范001.lean#L24) · [第 55 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 57 条 · 条件义务](条文补录401.lean#L28) · [第 58 条 · 主体许可行为](条文补录901.lean#L12) · [第 59 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 60 条 · 义务](行为规范001.lean#L28) · [第 61 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 62 条 · 加强工作](条文补录1701.lean#L12) · [第 63 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 64 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [赤峰市优化营商环境条例](原文/赤峰市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 11 条 · 并列四项任务](条文补录1101.lean#L13) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 义务](行为规范001.lean#L35) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 16 条 · 并列六项任务](条文补录1101.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 并列四项任务](条文补录1101.lean#L39) · [第 23 条 · 并列两项任务](条文补录1101.lean#L52) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L47) · [第 26 条 · 义务](行为规范001.lean#L51) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 28 条 · 统筹职责核对](条文补录2801.lean#L52) · [29](赤峰市优化营商环境条例.lean#L11) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 31 条 · 并列五项任务](条文补录1101.lean#L65) · [第 32 条 · 加强工作](条文补录1701.lean#L38) · [第 33 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 35 条 · 分句条件义务](条文补录601.lean#L53) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 37 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L55) · [39](赤峰市优化营商环境条例.lean#L30) · [第 40 条 · 分句条件义务](条文补录601.lean#L66) · [第 41 条 · 义务](行为规范001.lean#L59) · [第 42 条 · 并列两项任务](条文补录1101.lean#L78) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 何时开始施行](条文补录001.lean#L30) |
| [赤峰市促进小米产业发展条例](原文/赤峰市促进小米产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L66) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 并列两项任务](条文补录1101.lean#L104) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 并列四项任务](条文补录1101.lean#L117) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 引导职责核对](条文补录2801.lean#L65) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 并列两项任务](条文补录1101.lean#L143) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 21 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 22 条 · 主体许可行为](条文补录901.lean#L25) · [第 23 条 · 并列三项任务](条文补录1101.lean#L156) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 并列三项任务](条文补录1101.lean#L169) · [第 27 条 · 制定文件](条文补录1601.lean#L116) · [第 28 条 · 并列三项任务](条文补录1101.lean#L182) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 30 条 · 加强工作](条文补录1701.lean#L51) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [32](赤峰市促进小米产业发展条例.lean#L11) · [第 33 条 · 并列义务](条文补录401.lean#L54) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 如实提供](条文补录1201.lean#L13) · [第 36 条 · 义务](行为规范001.lean#L70) · [第 37 条 · 并列四项任务](条文补录1101.lean#L208) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L11) · [39](赤峰市促进小米产业发展条例.lean#L30) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L43) |
| [赤峰市农村牧区人居环境治理条例](原文/赤峰市农村牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 各级职责](条文补录701.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L77) · [第 8 条 · 组织职责核对](条文补录2801.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L81) · [第 10 条 · 义务](行为规范001.lean#L85) · [第 11 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 12 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [16](赤峰市农村牧区人居环境治理条例.lean#L11) · [17](赤峰市农村牧区人居环境治理条例.lean#L41) · [第 18 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 20 条 · 周期办理](条文补录1201.lean#L26) · [第 21 条 · 分项禁止](条文补录301.lean#L47) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 23 条 · 标准规范核对](条文补录1401.lean#L26) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 25 条 · 分项禁止](条文补录301.lean#L67) · [第 26 条 · 义务](行为规范001.lean#L89) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 29 条 · 引导职责核对](条文补录2801.lean#L117) · [第 30 条 · 并列两项任务](条文补录1101.lean#L221) · [第 31 条 · 及时办理](条文补录1201.lean#L39) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 33 条 · 分项禁止](条文补录301.lean#L86) · [第 34 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 39 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 41 条 · 罚款区间](数值规则.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L56) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 44 条 · 何时开始施行](条文补录14201.lean#L28) |
| [赤峰市地下水保护条例](原文/赤峰市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L104) · [第 3 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 及时办理](条文补录1201.lean#L65) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 10 条 · 任一情形](条文补录001.lean#L69) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [14](赤峰市地下水保护条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 16 条 · 条件禁令分支核对](条文补录3701.lean#L54) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 18 条 · 组织实施主体](条文补录2201.lean#L51) · [19](赤峰市地下水保护条例.lean#L27) · [第 20 条 · 主语或事项与履行记录](条文补录14202.lean#L12) · [第 21 条 · 数量上限](条文补录101.lean#L55) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 24 条 · 并列两项任务](条文补录1101.lean#L234) · [第 25 条 · 会同职责核对](条文补录2801.lean#L130) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 罚款区间](条文补录001.lean#L91) · [第 31 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 32 条 · 何时开始施行](条文补录14201.lean#L42) |
| [赤峰市扬尘污染防治条例](原文/赤峰市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 义务](行为规范001.lean#L107) · [第 7 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [12](赤峰市扬尘污染防治条例.lean#L11) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [18](赤峰市扬尘污染防治条例.lean#L50) · [第 19 条 · 清单义务适用](条文补录2001.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L111) · [第 21 条 · 清单义务适用](条文补录2001.lean#L83) · [第 22 条 · 分句条件义务](条文补录601.lean#L118) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 24 条 · 依规办理核对](条文补录3801.lean#L12) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 27 条 · 义务](行为规范001.lean#L115) · [第 28 条 · 并列四项任务](条文补录1101.lean#L247) · [第 29 条 · 义务与禁止](条文补录601.lean#L131) · [第 30 条 · 并列公开核对](条文补录2301.lean#L40) · [第 31 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 32 条 · 工作日数余量](条文补录001.lean#L159) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 34 条 · 罚款区间](数值规则.lean#L50) · [第 35 条 · 罚款区间](条文补录001.lean#L173) · [第 36 条 · 条件许可行为](条文补录901.lean#L64) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 38 条 · 何时开始施行](条文补录14201.lean#L70) |
| [赤峰市文明行为促进条例](原文/赤峰市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 5 条 · 清单义务适用](条文补录2001.lean#L97) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 义务](行为规范001.lean#L130) · [第 13 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [19](赤峰市文明行为促进条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 23 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 28 条 · 并列两项任务](条文补录1101.lean#L273) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 32 条 · 义务和选项分句分别核对](条文补录14804.lean#L12) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 34 条 · 推进职责核对](条文补录2801.lean#L143) · [第 35 条 · 指导职责核对](条文补录2801.lean#L156) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L194) · [38](赤峰市文明行为促进条例.lean#L40) · [第 39 条 · 并列义务](条文补录401.lean#L119) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 41 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 42 条 · 罚款区间](数值规则.lean#L63) · [第 43 条 · 罚款区间](条文补录001.lean#L186) · [第 44 条 · 何时开始施行](条文补录14201.lean#L84) |
| [赤峰市旅游市场管理条例](原文/赤峰市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L137) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 9 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 10 条 · 任一情形](条文补录001.lean#L199) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 公示公开要求](条文补录2401.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L141) · [第 14 条 · 指导职责核对](条文补录2801.lean#L169) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 须事先办理手续](条文补录1301.lean#L39) · [第 20 条 · 会同办理](条文补录1201.lean#L78) · [第 21 条 · 分句条件义务](条文补录601.lean#L183) · [第 22 条 · 义务](行为规范001.lean#L145) · [23](赤峰市旅游市场管理条例.lean#L11) · [第 24 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 25 条 · 并列四项任务](条文补录1101.lean#L286) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 27 条 · 并列四项任务](条文补录1101.lean#L299) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [32](赤峰市旅游市场管理条例.lean#L28) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 34 条 · 罚款区间](条文补录001.lean#L219) · [第 35 条 · 责令事项核对](条文补录2601.lean#L12) · [第 36 条 · 罚款区间](条文补录001.lean#L232) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [38](施行日期.lean#L1) |
| [赤峰市电动车管理条例](原文/赤峰市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [3](赤峰市电动车管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 并列四项任务](条文补录1101.lean#L312) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L142) · [第 8 条 · 普遍禁止](条文补录701.lean#L40) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 11 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 13 条 · 期限余量](数值规则.lean#L76) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [第 15 条 · 任一情形](条文补录001.lean#L245) · [第 16 条 · 义务](行为规范001.lean#L152) · [第 17 条 · 年满周岁](条文补录101.lean#L77) · [第 18 条 · 分项义务](条文补录301.lean#L243) · [第 19 条 · 分项义务](条文补录301.lean#L260) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 分句条件义务](条文补录601.lean#L196) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 25 条 · 罚款区间](条文补录001.lean#L261) · [第 26 条 · 罚款区间](条文补录001.lean#L274) · [第 27 条 · 罚款区间](条文补录001.lean#L289) · [28](赤峰市电动车管理条例.lean#L37) · [第 29 条 · 罚款区间](条文补录001.lean#L302) · [第 30 条 · 罚款区间](条文补录001.lean#L315) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 32 条 · 何时开始施行](条文补录001.lean#L329) |
| [赤峰市禁牧休牧和草畜平衡条例](原文/赤峰市禁牧休牧和草畜平衡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [3](赤峰市禁牧休牧和草畜平衡条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 5 条 · 各级职责](条文补录701.lean#L53) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 10 条 · 并列分句核对义务与可选行为](条文补录16501.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 禁止行为](条文补录001.lean#L342) · [第 13 条 · 并列四项任务](条文补录1101.lean#L325) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L163) · [第 17 条 · 并列义务](条文补录401.lean#L145) · [第 18 条 · 并列两项任务](条文补录1101.lean#L338) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 21 条 · 倍数罚款](条文补录101.lean#L88) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [23](赤峰市禁牧休牧和草畜平衡条例.lean#L27) · [第 24 条 · 何时开始施行](条文补录14201.lean#L98) |
| [赤峰市红山文化遗址群保护条例](原文/赤峰市红山文化遗址群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 分句条件义务](条文补录601.lean#L222) · [第 12 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 编制文件](条文补录1601.lean#L233) · [第 16 条 · 符合要求核对](条文补录3801.lean#L26) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 18 条 · 禁止行为](条文补录001.lean#L359) · [第 19 条 · 义务](行为规范001.lean#L170) · [第 20 条 · 明示主体的整句履行义务](条文补录15001.lean#L11) · [第 21 条 · 立即办理](条文补录1201.lean#L104) · [第 22 条 · 并列原则核对](条文补录1401.lean#L65) · [23](赤峰市红山文化遗址群保护条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L174) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [26](赤峰市红山文化遗址群保护条例.lean#L37) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 28 条 · 罚款上限](条文补录101.lean#L103) · [第 29 条 · 罚款区间](数值规则.lean#L93) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 31 条 · 何时开始施行](条文补录14201.lean#L112) |
| [赤峰市辽代都城州城帝陵遗址保护条例](原文/赤峰市辽代都城州城帝陵遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 义务](行为规范001.lean#L181) · [第 5 条 · 义务](行为规范001.lean#L185) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 7 条 · 并列两项任务](条文补录1101.lean#L351) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [12](赤峰市辽代都城州城帝陵遗址保护条例.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L383) · [14](赤峰市辽代都城州城帝陵遗址保护条例.lean#L41) · [第 15 条 · 引导职责核对](条文补录2801.lean#L182) · [第 16 条 · 征求职责核对](条文补录2801.lean#L195) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 并列行为核对](条文补录2301.lean#L82) · [第 20 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 21 条 · 加强工作](条文补录1701.lean#L155) · [第 22 条 · 会同办理](条文补录1201.lean#L130) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L189) · [第 26 条 · 可选行为记录](条文补录9901.lean#L69) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 28 条 · 罚款上限](条文补录101.lean#L114) · [第 29 条 · 罚款区间](数值规则.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L405) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 何时开始施行](条文补录14201.lean#L126) |
| [赤峰市野外防火条例](原文/赤峰市野外防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 义务](行为规范001.lean#L196) · [4](赤峰市野外防火条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](赤峰市野外防火条例.lean#L36) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 9 条 · 禁止行为](条文补录001.lean#L418) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 11 条 · 加强工作](条文补录1701.lean#L168) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 13 条 · 及时办理](条文补录1201.lean#L156) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 首项明确行为的选择办理](条文补录18401.lean#L62) · [第 17 条 · 义务与禁止](条文补录601.lean#L248) · [第 18 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 19 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 20 条 · 罚款区间](数值规则.lean#L119) · [第 21 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 22 条 · 何时开始施行](条文补录14201.lean#L140) |
| [赤峰市长城保护条例](原文/赤峰市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 配合职责核对](条文补录2801.lean#L208) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 7 条 · 明示途径核对](条文补录2701.lean#L25) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 组织及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 11 条 · 并列义务](条文补录401.lean#L158) · [第 12 条 · 可选行为及其限定核对](条文补录7601.lean#L140) · [第 13 条 · 义务](行为规范001.lean#L203) · [第 14 条 · 义务](行为规范001.lean#L207) · [第 15 条 · 条件许可行为](条文补录901.lean#L77) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 征求职责核对](条文补录2801.lean#L221) · [第 19 条 · 及时办理](条文补录1201.lean#L182) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 加强工作](条文补录1701.lean#L181) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L64) · [31](赤峰市长城保护条例.lean#L11) · [32](赤峰市长城保护条例.lean#L27) · [第 33 条 · 罚款区间](数值规则.lean#L132) · [第 34 条 · 罚款区间](条文补录001.lean#L438) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 37 条 · 何时开始施行](条文补录001.lean#L451) |
| [赤峰市城镇供热条例](原文/赤峰市城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L121) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 分句条件义务](条文补录601.lean#L79) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 条件禁止](条文补录401.lean#L80) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 办理管理主体](条文补录2201.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 主体许可行为](条文补录901.lean#L38) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 分项禁止](条文补录301.lean#L137) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 办理管理主体](条文补录2201.lean#L77) · [第 24 条 · 条件义务](条文补录401.lean#L93) · [第 25 条 · 阶段禁止](条文补录501.lean#L93) · [第 26 条 · 任一情形](条文补录001.lean#L104) · [第 27 条 · 分项禁止](条文补录301.lean#L156) · [第 28 条 · 义务](行为规范001.lean#L100) · [第 29 条 · 条件许可行为](条文补录901.lean#L51) · [第 30 条 · 规定要求核对](条文补录1401.lean#L39) · [第 31 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L120) · [第 35 条 · 罚款区间](条文补录001.lean#L133) · [第 36 条 · 罚款区间](数值规则.lean#L37) · [第 37 条 · 罚款上限](条文补录101.lean#L66) · [第 38 条 · 罚款区间](条文补录001.lean#L146) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 40 条 · 何时开始施行](条文补录14201.lean#L56) |
