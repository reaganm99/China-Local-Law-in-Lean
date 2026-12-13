# 白城市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 545 / 545 个可计条号，其中 528 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [白城市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f)

索引公布日 2024-04-03，施行日 2024-05-01。

> 第十六条　村（居）民委员会可以召集村（居）民会议，将下列事项纳入村规民约、居民公约：
> （一）门前责任区管理的行为规范；
> （二）保持自家庭院、房前屋后清洁卫生的行为规范；
> （三）垃圾、废弃物处理和综合利用的行为规范；
> （四）污水治理的行为规范；
> （五）畜禽粪污处置和综合利用的行为规范；
> （六）公共空间秩序和环境卫生保护的行为规范；
> （七）爱护农村人居环境治理基础设施的行为规范；
> （八）其他与农村人居环境治理有关需要纳入的事项。

[第 16 条 · 第一、二、六、七项列举的村规民约及居民公约事项 · 查看 Lean 形式化](白城市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二、六、七项列举的村规民约及居民公约事项。村（居）民委员会可以召集村（居）民会议，将列举事项纳入相应公约。 -/
inductive ConventionTopic where
  | frontage | householdCleanliness | publicSpace | infrastructure | other

def listedConventionTopic : ConventionTopic → Bool
  | .frontage | .householdCleanliness | .publicSpace | .infrastructure => true
  | .other => false

theorem listedFrontAreaAndInfrastructure (topic : ConventionTopic)
    (h : topic = .frontage ∨ topic = .infrastructure) :
    listedConventionTopic topic = true := by
  rcases h with rfl | rfl <;> rfl

example : listedConventionTopic .publicSpace = true := rfl
example : listedConventionTopic .other = false := rfl
```

</details>

> 第三十七条　农作物秸秆应当妥善处理，有效利用，不得乱堆乱放和在禁止焚烧区域露天焚烧。

[第 37 条 · 秸秆乱堆乱放和禁烧区域露天焚烧两项禁止行为 · 查看 Lean 形式化](白城市农村人居环境治理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秸秆乱堆乱放和禁烧区域露天焚烧两项禁止行为。乱堆乱放独立构成触发条件，露天焚烧还要求处于禁止焚烧区域。 -/
def prohibitedStrawHandling (disorderlyPiling prohibitedArea openBurning : Bool) : Bool :=
  disorderlyPiling || (prohibitedArea && openBurning)

theorem openBurningInProhibitedArea (disorderlyPiling prohibitedArea openBurning : Bool)
    (area : prohibitedArea = true) (burn : openBurning = true) :
    prohibitedStrawHandling disorderlyPiling prohibitedArea openBurning = true := by
  subst prohibitedArea
  subst openBurning
  cases disorderlyPiling <;> rfl

example : prohibitedStrawHandling true false false = true := rfl
example : prohibitedStrawHandling false false true = false := rfl
```

</details>

### [白城市农村道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第十二条　市、县（市、区）人民政府农业农村部门应当加强与公安机关交通管理部门联合执法力度，在日常监管、年度检验中核查拖拉机运输机组的反光标识设置情况。未粘贴反光标识的不予注册登记，不予通过检验。

[第 12 条 · 拖拉机运输机组的注册登记和检验 · 查看 Lean 形式化](白城市农村道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖拉机运输机组的注册登记和检验。未粘贴反光标识的，办理注册登记或检验均应不予通过。 -/
def refuseUnmarkedTractor (registration inspection marked : Bool) : Bool :=
  (registration || inspection) && !marked

theorem unmarked_tractor_registration_or_inspection (registration inspection : Bool) :
    refuseUnmarkedTractor registration inspection false = true ↔
      registration = true ∨ inspection = true := by
  cases registration <;> cases inspection <;> decide

example : refuseUnmarkedTractor false true false = true := by decide
example : refuseUnmarkedTractor true false true = false := by decide
```

</details>

> 第十四条　县（市、区）人民政府交通运输部门应当会同公安机关交通管理部门完善农村公路交通安全设施，以农村公路急弯陡坡、临水、平交路口、桥梁隧道、穿村过镇等路段为重点，开展安全隐患排查和治理。交通事故易发的农村公路平交路口、穿村过镇路段等地点应当设置醒目的安全警示标志，必要时设置车辆减速装置等设施。

[第 14 条 · 事故易发的农村公路有关地点 · 查看 Lean 形式化](白城市农村道路交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故易发的农村公路有关地点。事故易发地点应设置醒目警示标志，必要时再设置车辆减速装置等设施。 -/
def roadSiteDuties (accidentProne speedControlNecessary : Bool) : Bool × Bool :=
  (accidentProne, accidentProne && speedControlNecessary)

theorem rural_road_warning_and_speed_control (speedControlNecessary : Bool) :
    roadSiteDuties true speedControlNecessary = (true, speedControlNecessary) := by
  cases speedControlNecessary <;> rfl

example : roadSiteDuties true true = (true, true) := by decide
example : roadSiteDuties true false = (true, false) := by decide
```

</details>

### [白城市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78)

索引公布日 2025-04-02，施行日 2025-07-01。

> 第十一条　农贸市场开办者应当履行下列食品安全管理责任：
> （一）建立场内经营者档案并及时更新，严格督促场内经营者履行食品安全主体责任。发现违反食品安全情形的，及时制止，并报告市场监督管理部门。
> （二）加强食品质量安全风险防控，开展日常安全监督检查。对食用农产品，查验进货凭证、产品质量合格凭证或承诺达标合格证。对动物产品，严格遵守区域隔离规定，依法建立并落实清洗消毒和无害化处理制度。发现未附有检疫证明和检疫标志的食用动物产品进入市场销售，及时向市场监督管理部门报告。
> （三）法律、法规和规章规定的其他食品安全管理责任。

[第 11 条 · 第一项及第二项前段 · 查看 Lean 形式化](白城市农贸市场管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项及第二项前段。开办者须建立和及时更新场内经营者档案，严格督促经营者履责，发现违法情形时及时制止并报告。开办者须加强食品质量安全风险防控并开展日常安全监督检查，对食用农产品查验规定的凭证 -/
def foodSafetyManagement (kept updated supervised violation stopped reported : Bool) : Bool :=
  kept && updated && supervised && (!violation || (stopped && reported))

theorem missingFoodSafetyReportFails (kept updated supervised stopped : Bool) :
    foodSafetyManagement kept updated supervised true stopped false = false := by
  simp [foodSafetyManagement]

example : foodSafetyManagement true true true true true true = true := by decide
example : foodSafetyManagement true true true true true false = false := by decide

def routineFoodOversight (riskPrevention dailyChecks edibleProduce checkedRequiredDocuments : Bool) :
    Bool :=
  riskPrevention && dailyChecks && (!edibleProduce || checkedRequiredDocuments)

example : routineFoodOversight true true true true = true := by decide
example : routineFoodOversight true true true false = false := by decide
```

</details>

> 第十二条　农贸市场开办者应当履行下列公共安全管理责任：
> （一）建立并落实消防安全管理制度，按照标准配置消防设施、器材，设置消防安全标志，定期组织消防安全检查，确保疏散通道、安全出口、消防车通道畅通以及消防设施正常运行。
> （二）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，并在农贸市场内公布。
> （三）按照规定安装符合标准的视频安防监控设备，定期检验维修，保持设备正常运行。
> （四）法律、法规和规章规定的其他公共安全管理责任。

[第 12 条 · 第二项 · 查看 Lean 形式化](白城市农贸市场管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。开办者须定期排查治理生产安全事故隐患，如实记录并在场内公布排查治理情况 -/
def hazardReviewComplies (periodicReviewAndRemediation truthfulRecord postedInMarket : Bool) :
    Bool :=
  periodicReviewAndRemediation && truthfulRecord && postedInMarket

theorem unpublishedHazardReviewFails (review truthful : Bool) :
    hazardReviewComplies review truthful false = false := by
  simp [hazardReviewComplies]

example : hazardReviewComplies true true true = true := by decide
example : hazardReviewComplies true false true = false := by decide
```

</details>

> 第十五条　农贸市场开办者应当履行下列公共卫生管理责任：
> （一）落实传染病疫情、动物疫病防控管理要求，完善防范、消除病媒生物的制度和措施，做好农贸市场防疫消毒和病媒生物防控工作。
> （二）发现传染病、动植物疫病的，及时向医疗机构、有关专业机构或者部门报告，依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展调查、消杀等工作。
> （三）在农贸市场张贴禁止吸烟、禁止随地吐痰标识，对相关行为进行劝阻。
> （四）法律、法规和规章规定的其他公共卫生管理责任。

[第 15 条 · 第三项 · 查看 Lean 形式化](白城市农贸市场管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。开办者须在市场张贴禁烟、禁止随地吐痰标识，对相关行为进行劝阻 -/
def marketConductManagement
    (noSmokingSign noSpittingSign smoking spitting discouragedSmoking discouragedSpitting : Bool) :
    Bool :=
  noSmokingSign && noSpittingSign && (!smoking || discouragedSmoking) &&
    (!spitting || discouragedSpitting)

theorem undiscouragedConductFails (spitting discouragedSpitting : Bool) :
    marketConductManagement true true true spitting false discouragedSpitting = false := by
  simp [marketConductManagement]

example : marketConductManagement true true true false true false = true := by decide
example : marketConductManagement true true false true false false = false := by decide
```

</details>

> 第十六条　场内经营者应当遵守下列规定：
> （一）在指定的地点或者区域亮证亮照经营。
> （二）使用合格计量器具，明码标价。
> （三）经营直接入口食品及熟食制品的，规范使用防尘、防蝇、消毒等设施器具，从业人员应当办理健康证并规范着装。
> （四）不得超出店（摊）范围、占道经营，不得擅自悬挂、张贴广告，及时清理经营所产生的垃圾、杂物、积水等。
> （五）法律、法规和规章规定的其他责任。

[第 16 条 · 场内经营亮证亮照及明码标价 · 查看 Lean 形式化](白城市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内经营亮证亮照及明码标价。场内经营者须在指定地点或区域亮证亮照，使用合格计量器具并明码标价。 -/
def StallDisplayCompliance (designatedPlace credentials qualifiedMeasures prices : Prop) : Prop :=
  designatedPlace ∧ credentials ∧ qualifiedMeasures ∧ prices
theorem stallDisplayRequired (designatedPlace credentials qualifiedMeasures prices : Prop)
    (h : StallDisplayCompliance designatedPlace credentials qualifiedMeasures prices) :
    prices := h.2.2.2
example : StallDisplayCompliance True True True True := ⟨trivial, trivial, trivial, trivial⟩
example : ¬ StallDisplayCompliance True True True False := stallDisplayRequired True True True False
```

</details>

### [白城市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a)

索引公布日 2025-04-01，施行日 2025-08-01。

> 第八条　任何单位和个人有权劝阻、监督、举报违反本条例的行为。
> 城市管理、公安、农业农村（畜牧）等养犬管理部门应当公布受理举报的电话、信箱、电子邮箱等，接到举报后应当登记并及时处理，在十个工作日内将处理情况告知举报人。
> 受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。

[第 8 条 · 养犬管理举报受理程序 · 查看 Lean 形式化](白城市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理举报受理程序。接到举报后登记、及时处理，十个工作日内向举报人告知处理情况，受理部门对举报人信息保密。 -/
def DogReportProcedure (registered timelyHandled confidential : Prop) (replyWorkdays : Nat) : Prop :=
  registered ∧ timelyHandled ∧ confidential ∧ replyWorkdays ≤ 10
theorem reportReplyWithinTenDays (registered timelyHandled confidential : Prop) (replyWorkdays : Nat)
    (h : DogReportProcedure registered timelyHandled confidential replyWorkdays) :
    replyWorkdays ≤ 10 := h.2.2.2
example : DogReportProcedure True True True 10 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ DogReportProcedure True True True 11 := fun h => (by decide : ¬ 11 ≤ 10) h.2.2.2
```

</details>

> 第二十条　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：
> （一）机关办公、医疗保健、教育培训、金融机构等场所；
> （二）图书馆、博物馆、体育场馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院等场所；
> （三）饭店、宾馆、超市、农贸市场等场所；
> （四）除出租车以外的公共交通工具，候车（机）室；
> （五）设有犬只禁入标识的城市公园、广场等场所。
> 盲人携带导盲犬和肢体重度残疾人携带辅助犬不受本条限制。

[第 20 条 · 携犬进入列明场所的禁入及例外 · 查看 Lean 形式化](白城市城区养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬进入列明场所的禁入及例外。列明场所原则上禁入，但专门服务区域及依法携带导盲犬、辅助犬的情形除外。 -/
def DogEntryProhibited (listedPlace serviceArea guideDogCase assistanceDogCase : Prop) : Prop :=
  listedPlace ∧ ¬ serviceArea ∧ ¬ guideDogCase ∧ ¬ assistanceDogCase
theorem dogServiceAreaExempt (listedPlace serviceArea guideDogCase assistanceDogCase : Prop)
    (service : serviceArea) : ¬ DogEntryProhibited listedPlace serviceArea guideDogCase assistanceDogCase :=
  fun restricted => restricted.2.1 service
example : DogEntryProhibited True False False False :=
  ⟨trivial, id, id, id⟩
example : ¬ DogEntryProhibited True True False False :=
  dogServiceAreaExempt True True False False trivial
example : ¬ DogEntryProhibited True False True False := fun h => h.2.2.1 trivial
```

</details>

> 第三十一条　违反本条例第十四条第二款规定，伪造、变造或者使用伪造、变造的犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌的，由公安机关依法查处。

[第 31 条 · 全条 · 查看 Lean 形式化](白城市城区养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。伪造、变造或使用伪造、变造的三类指定凭证，由公安机关依法查处 -/
inductive DogDocument where
  | rabiesCertificate | registration | smartTag | other

inductive DocumentConduct where
  | forge | alter | useForged | useAltered | other

def policeHandlesDogDocument (document : DogDocument) (conduct : DocumentConduct) : Bool :=
  match document, conduct with
  | .other, _ | _, .other => false
  | _, _ => true

theorem alteredDogTagUseTriggersPoliceHandling :
    policeHandlesDogDocument .smartTag .useAltered = true := by decide

example : policeHandlesDogDocument .registration .forge = true := by decide
example : policeHandlesDogDocument .rabiesCertificate .other = false := by decide
```

</details>

### [白城市城四家子城址保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9)

索引公布日 2021-12-02，施行日 2022-03-01。

> 第十五条　在城址的保护范围内，不得从事下列活动：
> （一）存放或者排放危害文物安全的易燃易爆或腐蚀性物品；
> （二）建造坟墓以及焚烧丧葬、祭祀用品；
> （三）擅自从事取土、挖沙、采石或修筑沟渠等活动；
> （四）攀爬城墙，在城墙上驾驶交通工具，在城墙上堆放柴草、杂物或者垃圾等废弃物；
> （五）垦荒、规模化养殖、开垦水田、深耕等；
> （六）擅自从事挖窑、打井等挖掘或钻探作业；
> （七）法律、法规禁止的其他行为。

[第 15 条 · 第十五条第四项 · 查看 Lean 形式化](白城市城四家子城址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第四项。在城址保护范围内禁止攀爬城墙、在城墙上驾驶交通工具或堆放废弃物。 -/
def wallConductProhibited (inProtectedArea climbsWall drivesOnWall pilesWasteOnWall : Bool) : Bool :=
  inProtectedArea && (climbsWall || drivesOnWall || pilesWasteOnWall)

theorem wallConductWithinProtectedArea (climbsWall drivesOnWall pilesWasteOnWall : Bool) :
    wallConductProhibited true climbsWall drivesOnWall pilesWasteOnWall = true ↔
      climbsWall = true ∨ drivesOnWall = true ∨ pilesWasteOnWall = true := by
  cases climbsWall <;> cases drivesOnWall <;> cases pilesWasteOnWall <;>
    simp [wallConductProhibited]

example : wallConductProhibited true false true false = true := by decide
example : wallConductProhibited false true false true = false := by decide
```

</details>

> 第十七条　对危害城址本体安全或者破坏城址历史风貌的现有建筑物、构筑物，应当依法及时调查处理，必要时，对该建筑物、构筑物予以拆迁。

[第 17 条 · 第十七条既有建筑物和构筑物 · 查看 Lean 形式化](白城市城四家子城址保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条既有建筑物和构筑物。既有建筑物或构筑物危害城址本体安全或破坏历史风貌的，应当依法及时调查处理。必要时予以拆迁。 -/
def siteStructureHandling (existingStructure endangersSite harmsHistoricAppearance necessary : Bool) :
    Bool × Bool :=
  let investigate := existingStructure && (endangersSite || harmsHistoricAppearance)
  (investigate, investigate && necessary)

theorem historicAppearanceDamageRequiresHandling (endangersSite necessary : Bool) :
    siteStructureHandling true endangersSite true necessary = (true, necessary) := by
  simp [siteStructureHandling]

example : siteStructureHandling true true false true = (true, true) := by decide
example : siteStructureHandling true false false true = (false, false) := by decide
example : siteStructureHandling true false true false = (true, false) := by decide
```

</details>

### [白城市城市公园管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed)

索引公布日 2025-12-12，施行日 2026-01-01。

> 第二十条　车辆不得进入未设有相应专用车道的城市公园，下列车辆除外：
> （一）老、幼、病、残者专用的非机动车；
> （二）公园专用车辆；
> （三）公园内施工、养护等作业车辆；
> （四）执行任务的公安、消防、救护、抢险等特种车辆。
> 进入公园的车辆，应当按照规定的速度和路线行驶，并在指定地点停放。执行紧急任务的特种车辆除外。

[第 20 条 · 城市公园车辆进入及入园后行驶、停放规则 · 查看 Lean 形式化](白城市城市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公园车辆进入及入园后行驶、停放规则。无相应专用车道时，四类车辆可以适用入园例外。进入公园后，执行紧急任务的特种车辆适用行驶及停放例外。 -/
inductive ParkVehicle where
  | personalNonMotorized | parkService | parkWork | specialOnTask | specialOnUrgentTask | other

def parkEntryAllowed (dedicatedLane : Bool) : ParkVehicle → Bool
  | .other => dedicatedLane
  | _ => true

def parkDrivingAndParkingCompliant (vehicle : ParkVehicle)
    (prescribedSpeed prescribedRoute designatedParking : Bool) : Bool :=
  match vehicle with
  | .specialOnUrgentTask => true
  | _ => prescribedSpeed && prescribedRoute && designatedParking

theorem parkWorkVehicleMustFollowDrivingAndParkingRules
    (dedicatedLane speed route parking : Bool)
    (h : parkDrivingAndParkingCompliant .parkWork speed route parking = true) :
    parkEntryAllowed dedicatedLane .parkWork = true ∧
    speed = true ∧ route = true ∧ parking = true := by
  cases speed <;> cases route <;> cases parking <;>
    simp_all [parkEntryAllowed, parkDrivingAndParkingCompliant]

example : parkEntryAllowed false .other = false := rfl
example : parkDrivingAndParkingCompliant .specialOnUrgentTask false false false = true := rfl
example : parkDrivingAndParkingCompliant .specialOnTask true false true = false := rfl
```

</details>

### [白城市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f)

索引公布日 2021-12-01，施行日 2022-03-01。

> 第十八条　户外广告和牌匾标识的管理，应当达到下列标准和要求：
> （1） 设置符合有关规划和技术规范；
> （二）使用的文字、商标、图案内容符合有关法律、法规规定，保持准确、规范、工整、美观；
> （三）无擅自涂写、刻画、张贴的广告宣传品；
> （四）陈旧、损坏的广告设施及时更新、修复，超过审批时限的及时拆除。

[第 18 条 · 第四项的户外广告设施维护和拆除 · 查看 Lean 形式化](白城市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的户外广告设施维护和拆除。陈旧、损坏触发更新修复要求，超审批时限独立触发拆除要求。 -/
def advertisingDuties (old damaged expired : Bool) : Bool × Bool :=
  (old || damaged, expired)

theorem outdoor_advertising_damaged_expired (old : Bool) :
    advertisingDuties old true true = (true, true) := by
  cases old <;> rfl

example : advertisingDuties false true true = (true, true) := by decide
example : advertisingDuties true false false = (true, false) := by decide
```

</details>

> 第三十七条　对正在建设的违法建筑物、构筑物和设施，有关执法部门应当责令违法建设当事人停止建设，限期自行拆除；对不停止建设或者逾期不拆除的，依法查封施工现场，并对违法建设部分依法立即拆除。

[第 37 条 · 正在建设的违法建筑物、构筑物和设施 · 查看 Lean 形式化](白城市城市管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正在建设的违法建筑物、构筑物和设施。先责令停建并限期自行拆除，不停建或逾期不拆均触发依法查封施工现场并依法立即拆除违法部分。 -/
def escalationRequired (inScope stillBuilding overdueUndemolished : Bool) : Bool :=
  inScope && (stillBuilding || overdueUndemolished)

theorem unlawful_construction_enforcement_trigger
    (stillBuilding overdueUndemolished : Bool) :
    escalationRequired true stillBuilding overdueUndemolished = true ↔
      stillBuilding = true ∨ overdueUndemolished = true := by
  cases stillBuilding <;> cases overdueUndemolished <;> decide

example : escalationRequired true false true = true := by decide
example : escalationRequired true false false = false := by decide
```

</details>

### [白城市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505)

索引公布日 2026-10-12，施行日 2026-10-12。

> 第十三条　城市绿化应选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，优先选用抗性强的乡土树种，均衡配置乔木、亚乔木、灌木、地被植物及花卉，推广使用下沉式绿地，注重植物群落的多样性、合理性。
> 城市绿化行政主管部门应组织有关机构和专家，编制适合本市生长的树种名录，引进植物品种应当防止有害植物入侵。

[第 13 条 · 树种名录编制 · 查看 Lean 形式化](白城市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树种名录编制。城市绿化行政主管部门组织有关机构和专家编制树种名录。 -/
def catalogPreparationComplete (institutions experts : Bool) : Bool :=
  institutions && experts

theorem catalogRequiresBothParticipants (institutions experts : Bool)
    (complete : catalogPreparationComplete institutions experts = true) :
    institutions = true ∧ experts = true := by
  cases institutions <;> cases experts <;> simp_all [catalogPreparationComplete]

example : catalogPreparationComplete true true = true := by decide
example : catalogPreparationComplete true false = false := by decide
```

</details>

> 第十七条　城市绿化管理责任按下列规定划分：
> （一）公共绿地、道路绿化中的树木和绿地，由城市绿化行政主管部门的所属机构或者委托的相关单位负责；
> （二）居住区绿地，实行物业管理的，由业主委托的物业服务企业负责；未实行物业管理的，由街道办事处、乡镇人民政府负责，或者由城市绿化行政主管部门根据实际情况确定的单位负责；
> （三）单位附属绿地由该单位负责；
> （四）铁路、公路、河流、水库等用地范围内的绿地，由有关单位负责；
> （五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
> （六）苗圃、草圃等生产绿地，由经营者负责；
> （七）权属不明的绿地和树木，由所在市、县（市、区）人民政府确定的责任单位负责。

[第 17 条 · 绿化管理责任中的工程保留绿地 · 查看 Lean 形式化](白城市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化管理责任中的工程保留绿地。建设工程范围内保留的绿地，在建设期间由建设单位负责。 -/
def constructionUnitResponsible (retainedWithinProject duringConstruction : Bool) : Bool :=
  retainedWithinProject && duringConstruction

theorem constructionUnitResponsibleForRetainedGreenSpace (duringConstruction : Bool) :
    constructionUnitResponsible true duringConstruction = true ↔ duringConstruction = true := by
  simp [constructionUnitResponsible]

example : constructionUnitResponsible true true = true := by decide
example : constructionUnitResponsible true false = false := by decide
```

</details>

> 第二十六条　禁止使用未经检疫或者检疫不合格的植物进行城市绿化。
> 城市绿化行政主管部门和植物检疫机构应当按照有关法律规定，做好绿化植物的检疫和有害生物防治工作。建立有害生物疫情监测预报网络，制定有害生物灾害事件应急预案，健全有害生物预警预防控制体系。

[第 26 条 · 城市绿化用植物的检疫状态 · 查看 Lean 形式化](白城市城市绿化条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化用植物的检疫状态。未经检疫或检疫不合格，均触发条文规定的使用禁令。 -/
def quarantineUseBan (inspected passed : Bool) : Bool :=
  !inspected || !passed

theorem failedQuarantineBarsUse (inspected : Bool) :
    quarantineUseBan inspected false = true := by
  simp [quarantineUseBan]

example : quarantineUseBan false true = true := by decide
example : quarantineUseBan true true = false := by decide
```

</details>

> 第三十五条　阻碍或者妨碍城市绿化行政主管部门和其他部门工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》规定予以处罚。

[第 35 条 · 阻碍或者妨碍依法执行职务的处理机关 · 查看 Lean 形式化](白城市城市绿化条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍或者妨碍依法执行职务的处理机关。阻碍或妨碍有关部门工作人员依法执行职务的，由公安机关依照所引法律规定予以处罚。 -/
def policeHandlingApplies (lawfulDuty obstructs interferes : Bool) : Bool :=
  lawfulDuty && (obstructs || interferes)

theorem eitherInterferenceTriggersPoliceHandling (obstructs interferes : Bool) :
    policeHandlingApplies true obstructs interferes = true ↔
      obstructs = true ∨ interferes = true := by
  simp [policeHandlingApplies, Bool.or_eq_true]

example : policeHandlingApplies true false true = true := by decide
example : policeHandlingApplies false true true = false := by decide
```

</details>

> 第三十七条　本条例所称城市绿地是指城市建设用地范围内用于城市绿化的土地，包括公园绿地、广场用地、防护绿地和附属绿地。

[第 37 条 · 城市绿地的定义要件 · 查看 Lean 形式化](白城市城市绿化条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地的定义要件。城市绿地位于城市建设用地范围内并用于城市绿化。 -/
def isUrbanGreenSpace (withinUrbanConstructionLand usedForUrbanGreening : Bool) : Bool :=
  withinUrbanConstructionLand && usedForUrbanGreening

theorem urbanGreenSpaceRequiresLandBoundary (withinUrbanConstructionLand usedForUrbanGreening : Bool)
    (greenSpace : isUrbanGreenSpace withinUrbanConstructionLand usedForUrbanGreening = true) :
    withinUrbanConstructionLand = true := by
  cases withinUrbanConstructionLand <;> simp_all [isUrbanGreenSpace]

example : isUrbanGreenSpace true true = true := by decide
example : isUrbanGreenSpace false true = false := by decide
```

</details>

### [白城市大安嫩江湾旅游区管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b)

索引公布日 2025-04-03，施行日 2025-06-01。

> 第十七条　除抢险、救护和执法等车辆执行任务外，旅游区内禁止其他车辆进入。确需进入旅游区的车辆，应当经旅游区管理机构同意。
> 在旅游高峰期，公安机关交通管理部门应当根据游览需要和客流量，适时对旅游区周边机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会发布公告。

[第 17 条 · 第一款旅游区车辆进入规则 · 查看 Lean 形式化](白城市大安嫩江湾旅游区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款旅游区车辆进入规则。执行抢险、救护、执法等任务的车辆适用例外，其他车辆确需进入的，应取得旅游区管理机构同意。 -/
def touristVehicleEntry (onExceptedTask necessaryEntry consent : Bool) : Bool :=
  onExceptedTask || (necessaryEntry && consent)

theorem entryWithoutConsentRequiresTaskException
    (onExceptedTask necessaryEntry consent : Bool) (h : consent = false)
    (allowed : touristVehicleEntry onExceptedTask necessaryEntry consent = true) :
    onExceptedTask = true := by
  cases onExceptedTask <;> cases necessaryEntry <;> simp_all [touristVehicleEntry]

example : touristVehicleEntry true false false = true := rfl
example : touristVehicleEntry false true true = true := rfl
example : touristVehicleEntry false true false = false := rfl
```

</details>

### [白城市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4)

索引公布日 2026-03-27，施行日 2026-05-01。

> 第十二条　居家养老服务用房应当方便老年人出入和活动，老年人居室和休息室不应设置在地下室、半地下室。

[第 12 条 · 老年人居室和休息室的楼层设置 · 查看 Lean 形式化](白城市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年人居室和休息室的楼层设置。居室和休息室均不应设在地下室或半地下室。 -/
inductive CareRoomPurpose where
  | olderAdultLiving | olderAdultRest | other

inductive CareRoomFloor where
  | basement | semiBasement | other

def restrictedCareRoomPlacement : CareRoomPurpose → CareRoomFloor → Bool
  | .olderAdultLiving, .basement | .olderAdultLiving, .semiBasement
  | .olderAdultRest, .basement | .olderAdultRest, .semiBasement => true
  | _, _ => false

theorem olderAdultRoomsSubjectToFloorRestriction
    (purpose : CareRoomPurpose) (floor : CareRoomFloor)
    (hPurpose : purpose = .olderAdultLiving ∨ purpose = .olderAdultRest)
    (hFloor : floor = .basement ∨ floor = .semiBasement) :
    restrictedCareRoomPlacement purpose floor = true := by
  rcases hPurpose with rfl | rfl <;> rcases hFloor with rfl | rfl <;> rfl

example : restrictedCareRoomPlacement .olderAdultRest .semiBasement = true := rfl
example : restrictedCareRoomPlacement .olderAdultLiving .other = false := rfl
```

</details>

> 第三十六条　本条例自2026年5月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [白城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b)

索引公布日 2026-10-12，施行日 2026-10-12。

> 第三十条　对妨碍、阻挠市容和环境卫生行政执法人员执行公务的，由公安机关依法查处。

[第 30 条 · 第三十条查处机关 · 查看 Lean 形式化](白城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十条查处机关。妨碍或阻挠市容和环境卫生行政执法人员执行公务的，由公安机关依法查处。 -/
def publicSecurityHandlesInterference (coveredOfficer performingOfficialDuties impedes obstructs : Bool) :
    Bool :=
  coveredOfficer && performingOfficialDuties && (impedes || obstructs)

theorem publicSecurityHandlesInterferenceWithOfficialDuties
    (coveredOfficer performingOfficialDuties impedes obstructs : Bool) :
    publicSecurityHandlesInterference coveredOfficer performingOfficialDuties impedes obstructs = true ↔
      coveredOfficer = true ∧ performingOfficialDuties = true ∧ (impedes = true ∨ obstructs = true) := by
  simp [publicSecurityHandlesInterference, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : publicSecurityHandlesInterference true true false true = true := by decide
example : publicSecurityHandlesInterference true false true true = false := by decide
```

</details>

### [白城市市政设施保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b)

索引公布日 2019-04-25，施行日 2019-04-25。

> 第十六条　需要挖掘城市道路的，应当在每年12月31日前，将下一年度道路挖掘计划报市政设施行政主管部门，由市政设施行政主管部门统一安排施工作业时间，能够结合施工的，应当交叉合并施工。
> 逾期未报送计划，因特殊情况确需挖掘的，经市政设施行政主管部门同意，可补报计划。

[第 16 条 · 道路挖掘计划逾期补报 · 查看 Lean 形式化](白城市市政设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路挖掘计划逾期补报。逾期未报且因特殊情况确需挖掘的，经市政设施主管部门同意可补报。 -/
def LatePlanAllowed (specialNeed approved : Prop) : Prop :=
  specialNeed ∧ approved
theorem latePlanAllowed_iff (specialNeed approved : Prop) :
    LatePlanAllowed specialNeed approved ↔ specialNeed ∧ approved := Iff.rfl
example : LatePlanAllowed True True := ⟨trivial, trivial⟩
example : ¬ LatePlanAllowed True False := fun h => h.2
```

</details>

> 第十七条　因紧急抢修地下管线，未能事先办理道路挖掘审批手续的，应先立即通知市政设施行政主管部门和公安机关交通管理部门，并在开挖道路一个工作日内补办手续。

[第 17 条 · 紧急抢修挖掘道路补办 · 查看 Lean 形式化](白城市市政设施保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急抢修挖掘道路补办。紧急抢修地下管线无法事先审批的，须立即通知两个指定部门，并在开挖后一个工作日内补办。 -/
def EmergencyProcedure (municipalNotified trafficNotified : Prop) (workdays : Nat) : Prop :=
  municipalNotified ∧ trafficNotified ∧ workdays ≤ 1
theorem emergencyProcedure_iff (municipalNotified trafficNotified : Prop) (workdays : Nat) :
    EmergencyProcedure municipalNotified trafficNotified workdays ↔
      municipalNotified ∧ trafficNotified ∧ workdays ≤ 1 := Iff.rfl
example : EmergencyProcedure True True 1 := ⟨trivial, trivial, by decide⟩
example : ¬ EmergencyProcedure True True 2 := fun h => (by decide : ¬ 2 ≤ 1) h.2.2
example : ¬ EmergencyProcedure True False 0 := fun h => h.2.1
```

</details>

> 第二十条　在城市桥涵及其设施管理范围内，禁止下列行为：
> （一）从事本条例第十条第（二）项至第（九）项所列的行为；
> （二）擅自占用桥涵或者改变桥涵结构；
> （三）利用桥涵从事牵拉、吊装等作业；
> （四）堆放、储存腐蚀性物品、易燃易爆物品或者其它危险物品；
> （五）其他损害、侵占城市桥涵及其设施的行为。

[第 20 条 · 第一至三项及第五项 · 查看 Lean 形式化](白城市市政设施保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项及第五项。城市桥涵及其设施管理范围内禁止第十条第二至九项所列行为、擅自占用桥涵或改变结构、利用桥涵作业及其他损害或侵占行为 -/
inductive BridgeConduct where
  | unauthorizedAccessOrRamp
  | unauthorizedStructureOrFacility
  | unauthorizedRoadOccupationForProductionOrBusiness
  | brakeTestOnUndesignatedRoad
  | cargoScrapesOrPollutesRoadOrHeavyObjectStrikesRoad
  | mixConstructionMaterialsOnRoad
  | dumpBurnSpillPileOrDryItems
  | dischargeWastewaterExtractSoilOrSetRoadblock
  | washRepairOrMaintainVehiclesOnLanesOrSidewalk
  | unauthorizedBridgeOccupationOrAlteration
  | useBridgeForPullingLiftingOrSimilarWork
  | otherDamageOrEncroachment
  | outsideListedConduct

def bridgeConductProhibited (withinArea : Bool) (conduct : BridgeConduct) : Bool :=
  withinArea && match conduct with
  | .outsideListedConduct => false
  | _ => true

theorem bridgeConductNeedsArea (conduct : BridgeConduct) :
    bridgeConductProhibited false conduct = false := by
  simp [bridgeConductProhibited]

example : bridgeConductProhibited true .unauthorizedAccessOrRamp = true := by decide
example : bridgeConductProhibited true .useBridgeForPullingLiftingOrSimilarWork = true := by decide
example : bridgeConductProhibited false .unauthorizedAccessOrRamp = false := by decide
example : bridgeConductProhibited true .outsideListedConduct = false := by decide
```

</details>

### [白城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600)

索引公布日 2020-03-26，施行日 2020-03-26。

> 第三十条　市、县（市、区）人民政府应当根据法律法规规定划定禁止吸烟场所，经营者或者管理者应当在区域内设置明显禁止吸烟标志。

[第 30 条 · 禁烟场所标志设置 · 查看 Lean 形式化](白城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所标志设置。政府按法律法规划定禁烟场所，经营者或管理者在区域内设置明显禁烟标志。 -/
def NoSmokingSignRequired (designatedArea operator manager : Prop) : Prop :=
  designatedArea ∧ (operator ∨ manager)
theorem signRequiredOfManager (designatedArea operator manager : Prop)
    (area : designatedArea) (managed : manager) :
    NoSmokingSignRequired designatedArea operator manager :=
  ⟨area, Or.inr managed⟩
example : NoSmokingSignRequired True True False := ⟨trivial, Or.inl trivial⟩
example : ¬ NoSmokingSignRequired False True True := fun h => h.1
```

</details>

### [白城市草原生态保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第二十二条　市、县（市、区）人民政府应当制定草原防火扑火预案，依法加强草原防火工作。
> 市、县（市、区）人民政府每年应当发布草原防火期通告，划定草原防火区。
> 发生草原火灾时，当地人民政府应当立即组织相关部门和人员进行扑救，并查明火灾原因和损失情况，及时处理。

[第 22 条 · 市、县（市、区）人民政府每年发布通告并划区 · 查看 Lean 形式化](白城市草原生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府每年发布通告并划区。年度义务要求发布草原防火期通告和划定草原防火区。 -/
def annualFireAdministrationComplete (noticePublished zoneDesignated : Bool) : Bool :=
  noticePublished && zoneDesignated

theorem annual_fire_notice_and_zone (noticePublished zoneDesignated : Bool) :
    annualFireAdministrationComplete noticePublished zoneDesignated = true ↔
      noticePublished = true ∧ zoneDesignated = true := by
  cases noticePublished <;> cases zoneDesignated <;> decide

example : annualFireAdministrationComplete true true = true := by decide
example : annualFireAdministrationComplete true false = false := by decide
```

</details>

### [白城市门前责任区管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce)

索引公布日 2023-08-07，施行日 2023-09-01。

> 第五条　市、县（市、区）人民政府，各开发区（园区）管委会负责本辖区门前责任区管理相关工作的组织领导。各县（市、区）、开发区（园区）城市管理主管部门做好辖区门前责任区管理工作，定期对责任人落实门前责任区管理情况监督检查。

[第 5 条 · 第五条定期监督检查 · 查看 Lean 形式化](白城市门前责任区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条定期监督检查。县（市、区）和开发区（园区）城市管理主管部门须定期监督检查本辖区责任人落实门前责任区管理的情况。 -/
inductive FrontageBody where
  | municipalGovernment
  | countyGovernment
  | parkCommittee
  | countyCityManagement
  | parkCityManagement

def regularlyChecksFrontageImplementation (body : FrontageBody) (inJurisdiction responsiblePerson : Bool) :
    Bool :=
  match body with
  | .countyCityManagement | .parkCityManagement => inJurisdiction && responsiblePerson
  | _ => false

theorem localCityManagementChecksImplementation (body : FrontageBody) (responsiblePerson : Bool) :
    regularlyChecksFrontageImplementation body true responsiblePerson = true ↔
      (body = .countyCityManagement ∨ body = .parkCityManagement) ∧ responsiblePerson = true := by
  cases body <;> simp [regularlyChecksFrontageImplementation]

example : regularlyChecksFrontageImplementation .parkCityManagement true true = true := by decide
example : regularlyChecksFrontageImplementation .countyCityManagement false true = false := by decide
example : regularlyChecksFrontageImplementation .parkCommittee true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [白城市农村人居环境治理条例](原文/白城市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 会同办理](条文补录1201.lean#L39) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 15 条 · 明确事项核对](条文补录3001.lean#L12) · [16](白城市农村人居环境治理条例.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 18 条 · 并列三项任务](条文补录1101.lean#L78) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 22 条 · 条件权利行使](条文补录901.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 禁止行为](条文补录001.lean#L27) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 引导职责核对](条文补录2801.lean#L13) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 30 条 · 禁止行为](条文补录001.lean#L47) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 32 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 33 条 · 周期办理](条文补录1201.lean#L52) · [第 34 条 · 分项义务](条文补录301.lean#L47) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 36 条 · 鼓励事项](条文补录1501.lean#L40) · [37](白城市农村人居环境治理条例.lean#L39) · [第 38 条 · 并列四项任务](条文补录1101.lean#L91) · [第 39 条 · 禁止行为](条文补录001.lean#L63) · [第 40 条 · 鼓励事项](条文补录1501.lean#L54) · [第 41 条 · 规定要求核对](条文补录1401.lean#L13) · [第 42 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 43 条 · 法律法规转致](条文补录1001.lean#L26) · [第 44 条 · 罚款区间](条文补录001.lean#L81) · [第 45 条 · 罚款区间](条文补录001.lean#L94) · [第 46 条 · 罚款区间](数值规则.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L107) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 50 条 · 何时开始施行](条文补录001.lean#L120) |
| [白城市农村道路交通安全管理条例](原文/白城市农村道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 并列四项任务](条文补录1101.lean#L104) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [12](白城市农村道路交通安全管理条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [14](白城市农村道路交通安全管理条例.lean#L27) · [第 15 条 · 分句条件义务](条文补录601.lean#L27) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L12) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 期限余量](数值规则.lean#L24) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 何时开始施行](条文补录001.lean#L133) |
| [白城市农贸市场管理条例](原文/白城市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L23) · [第 8 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [11](白城市农贸市场管理条例.lean#L39) · [12](白城市农贸市场管理条例.lean#L64) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [15](白城市农贸市场管理条例.lean#L84) · [16](白城市农贸市场管理条例.lean#L11) · [第 17 条 · 数量下限](条文补录101.lean#L13) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 21 条 · 罚款区间](数值规则.lean#L39) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 何时开始施行](条文补录001.lean#L146) |
| [白城市城区养犬管理条例](原文/白城市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 及时办理](条文补录1201.lean#L78) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [8](白城市城区养犬管理条例.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 11 条 · 日数余量](条文补录001.lean#L185) · [第 12 条 · 登记备案要求](条文补录2401.lean#L11) · [第 13 条 · 期限余量](数值规则.lean#L65) · [第 14 条 · 日数余量](条文补录001.lean#L202) · [第 15 条 · 登记备案要求](条文补录2401.lean#L24) · [第 16 条 · 任一情形](条文补录001.lean#L218) · [第 17 条 · 日数余量](条文补录001.lean#L235) · [第 18 条 · 分项义务](条文补录301.lean#L123) · [第 19 条 · 分项禁止](条文补录301.lean#L145) · [20](白城市城区养犬管理条例.lean#L26) · [第 21 条 · 立即办理](条文补录1201.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L41) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L248) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 27 条 · 明示途径核对](条文补录2701.lean#L38) · [第 28 条 · 分项义务](条文补录301.lean#L167) · [第 29 条 · 明示应办分句的履行与缺失](条文补录31001.lean#L9) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [31](白城市城区养犬管理条例.lean#L58) · [第 32 条 · 罚款区间](条文补录001.lean#L263) · [第 33 条 · 罚款区间](条文补录001.lean#L276) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 何时开始施行](条文补录001.lean#L291) |
| [白城市城四家子城址保护条例](原文/白城市城四家子城址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L48) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L52) · [第 8 条 · 并列义务](条文补录401.lean#L41) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 禁止](行为规范001.lean#L56) · [15](白城市城四家子城址保护条例.lean#L11) · [第 16 条 · 清单禁止适用](条文补录2001.lean#L55) · [17](白城市城四家子城址保护条例.lean#L35) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 并列义务](条文补录401.lean#L67) · [第 20 条 · 会同办理](条文补录1201.lean#L130) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L60) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L117) · [第 26 条 · 罚款上限](条文补录101.lean#L29) · [第 27 条 · 罚款区间](数值规则.lean#L78) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 30 条 · 何时开始施行](条文补录001.lean#L304) |
| [白城市城市公园管理条例](原文/白城市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制定编制主体](条文补录2201.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L67) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 并列义务](条文补录401.lean#L80) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 规定要求核对](条文补录1401.lean#L52) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 17 条 · 禁止行为](条文补录001.lean#L317) · [第 18 条 · 义务](行为规范001.lean#L71) · [第 19 条 · 义务](行为规范001.lean#L75) · [20](白城市城市公园管理条例.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L91) · [第 22 条 · 责令事项核对](条文补录2601.lean#L40) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 24 条 · 何时开始施行](条文补录001.lean#L340) |
| [白城市城市管理条例](原文/白城市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 8 条 · 加强工作](条文补录1701.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L82) · [第 10 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 清单义务适用](条文补录2001.lean#L69) · [第 14 条 · 清单义务适用](条文补录2001.lean#L83) · [第 15 条 · 清单义务适用](条文补录2001.lean#L97) · [第 16 条 · 清单义务适用](条文补录2001.lean#L111) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [18](白城市城市管理条例.lean#L11) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 20 条 · 清单义务适用](条文补录2001.lean#L125) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L156) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L86) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L90) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 28 条 · 办理程度核对](条文补录2501.lean#L39) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L94) · [第 31 条 · 事后授权分支核对](条文补录3701.lean#L40) · [第 32 条 · 期限余量](数值规则.lean#L104) · [第 33 条 · 数量下限](条文补录101.lean#L40) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 35 条 · 法律法规转致](条文补录1001.lean#L143) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L65) · [37](白城市城市管理条例.lean#L30) · [第 38 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 39 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 42 条 · 何时开始施行](条文补录001.lean#L353) |
| [白城市城市绿化条例](原文/白城市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 组织活动](条文补录1701.lean#L51) · [第 10 条 · 条件义务](条文补录401.lean#L132) · [第 11 条 · 规定要求核对](条文补录1401.lean#L65) · [第 12 条 · 鼓励事项](条文补录1501.lean#L96) · [13](白城市城市绿化条例.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L110) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 16 条 · 工作日数余量](条文补录001.lean#L366) · [17](白城市城市绿化条例.lean#L28) · [第 18 条 · 义务](行为规范001.lean#L101) · [第 19 条 · 会同职责核对](条文补录2801.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 条件义务](条文补录401.lean#L158) · [第 25 条 · 禁止行为](条文补录001.lean#L380) · [26](白城市城市绿化条例.lean#L50) · [第 27 条 · 责令事项核对](条文补录2601.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L402) · [第 29 条 · 罚款区间](条文补录001.lean#L416) · [第 30 条 · 罚款区间](条文补录001.lean#L429) · [第 31 条 · 罚款区间](条文补录001.lean#L442) · [第 32 条 · 倍数罚款](条文补录101.lean#L51) · [第 33 条 · 罚款区间](条文补录001.lean#L455) · [第 34 条 · 罚款区间](数值规则.lean#L117) · [35](白城市城市绿化条例.lean#L66) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L40) · [37](白城市城市绿化条例.lean#L82) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 39 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [白城市大安嫩江湾旅游区管理条例](原文/白城市大安嫩江湾旅游区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L108) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 10 条 · 条件义务](条文补录401.lean#L171) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L112) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [第 14 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 16 条 · 分项禁止](条文补录301.lean#L187) · [17](白城市大安嫩江湾旅游区管理条例.lean#L11) · [第 18 条 · 法律法规转致](条文补录1001.lean#L156) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 20 条 · 何时开始施行](条文补录001.lean#L474) |
| [白城市居家养老服务条例](原文/白城市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 6 条 · 分项义务](条文补录301.lean#L223) · [第 7 条 · 分项义务](条文补录301.lean#L244) · [第 8 条 · 村居委员会职责](条文补录701.lean#L53) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L78) · [12](白城市居家养老服务条例.lean#L11) · [第 13 条 · 办理程度核对](条文补录2501.lean#L65) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 推进职责核对](条文补录2801.lean#L39) · [第 18 条 · 鼓励事项](条文补录1501.lean#L124) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 22 条 · 鼓励事项](条文补录1501.lean#L138) · [第 23 条 · 规定要求核对](条文补录1401.lean#L78) · [第 24 条 · 鼓励事项](条文补录1501.lean#L152) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 27 条 · 层级履行核对](条文补录4701.lean#L88) · [第 28 条 · 鼓励事项](条文补录1501.lean#L166) · [第 29 条 · 义务](行为规范001.lean#L123) · [第 30 条 · 义务](行为规范001.lean#L127) · [第 31 条 · 义务](行为规范001.lean#L131) · [第 32 条 · 义务](行为规范001.lean#L135) · [第 33 条 · 法律法规转致](条文补录1001.lean#L182) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [36](施行日期.lean#L1) |
| [白城市市容和环境卫生管理条例](原文/白城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L267) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 层级履行核对](条文补录4701.lean#L103) · [第 9 条 · 罚款区间](条文补录001.lean#L487) · [第 10 条 · 罚款区间](条文补录001.lean#L501) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 罚款区间](条文补录001.lean#L515) · [第 13 条 · 罚款区间](条文补录001.lean#L530) · [第 14 条 · 罚款区间](条文补录001.lean#L544) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 罚款区间](条文补录001.lean#L560) · [第 17 条 · 罚款区间](条文补录001.lean#L579) · [第 18 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 20 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 罚款区间](数值规则.lean#L130) · [第 23 条 · 层级职责核对](条文补录4701.lean#L118) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 26 条 · 罚款区间](条文补录001.lean#L595) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 28 条 · 义务](行为规范001.lean#L142) · [第 29 条 · 义务](行为规范001.lean#L146) · [30](白城市市容和环境卫生管理条例.lean#L11) · [第 31 条 · 法律法规转致](条文补录1001.lean#L195) · [第 32 条 · 何时开始施行](条文补录14201.lean#L28) |
| [白城市市政设施保护条例](原文/白城市市政设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L153) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 10 条 · 分项禁止](条文补录301.lean#L299) · [第 11 条 · 禁止行为](条文补录001.lean#L609) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 分句条件禁止](条文补录601.lean#L144) · [第 14 条 · 决定审批主体](条文补录2201.lean#L25) · [第 15 条 · 条件禁止](条文补录401.lean#L210) · [16](白城市市政设施保护条例.lean#L11) · [17](白城市市政设施保护条例.lean#L24) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 19 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [20](白城市市政设施保护条例.lean#L48) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 25 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 26 条 · 禁止行为](条文补录001.lean#L627) · [第 27 条 · 条件义务](条文补录401.lean#L236) · [第 28 条 · 工作日数余量](条文补录001.lean#L649) · [第 29 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 30 条 · 禁止行为](条文补录001.lean#L663) · [第 31 条 · 及时办理](条文补录1201.lean#L182) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 33 条 · 罚款区间](条文补录001.lean#L687) · [第 34 条 · 罚款区间](数值规则.lean#L144) · [第 35 条 · 罚款区间](条文补录001.lean#L702) · [第 36 条 · 罚款区间](条文补录001.lean#L715) · [第 37 条 · 罚款区间](条文补录001.lean#L728) · [第 38 条 · 罚款区间](条文补录001.lean#L742) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 40 条 · 条件许可行为](条文补录901.lean#L25) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L42) |
| [白城市文明行为促进条例](原文/白城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L329) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 义务](行为规范001.lean#L168) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 23 条 · 可选行为记录](条文补录9901.lean#L31) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 27 条 · 并列行为核对](条文补录2301.lean#L82) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 29 条 · 明示途径核对](条文补录2701.lean#L51) · [30](白城市文明行为促进条例.lean#L11) · [第 31 条 · 主体权利行使](条文补录901.lean#L38) · [第 32 条 · 可选行为记录](条文补录9901.lean#L50) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 34 条 · 并列义务](条文补录401.lean#L249) · [第 35 条 · 义务](行为规范001.lean#L172) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 38 条 · 明示途径核对](条文补录2701.lean#L64) · [第 39 条 · 并列五项任务](条文补录1101.lean#L169) · [第 40 条 · 义务](行为规范001.lean#L176) · [第 41 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 42 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 43 条 · 任一情形](条文补录001.lean#L755) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 45 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 46 条 · 何时开始施行](条文补录14201.lean#L59) |
| [白城市草原生态保护条例](原文/白城市草原生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L345) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 8 条 · 会同办理](条文补录1201.lean#L221) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 12 条 · 义务与禁止](条文补录601.lean#L170) · [第 13 条 · 加强工作](条文补录1701.lean#L77) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 办理管理主体](条文补录2201.lean#L38) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 21 条 · 禁止行为](条文补录001.lean#L771) · [22](白城市草原生态保护条例.lean#L11) · [第 23 条 · 数量上限](条文补录101.lean#L65) · [第 24 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 28 条 · 责令事项核对](条文补录2601.lean#L68) · [第 29 条 · 赔偿和致损归属核对](条文补录13701.lean#L47) · [第 30 条 · 法律法规转致](条文补录1001.lean#L234) · [第 31 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L796) |
| [白城市门前责任区管理条例](原文/白城市门前责任区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [5](白城市门前责任区管理条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 8 条 · 条件义务](条文补录401.lean#L275) · [第 9 条 · 并列义务](条文补录401.lean#L288) · [第 10 条 · 主体权利行使](条文补录901.lean#L51) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 罚款区间](数值规则.lean#L157) · [第 14 条 · 责任转致核对](条文补录3301.lean#L54) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 17 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [第 18 条 · 何时开始施行](条文补录001.lean#L809) |
| [白城市乡村旅游促进条例](原文/白城市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 支持事项](条文补录1501.lean#L12) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 并列三项任务](条文补录1101.lean#L13) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 21 条 · 并列六项任务](条文补录1101.lean#L39) · [第 22 条 · 加强工作](条文补录1701.lean#L12) · [第 23 条 · 并列四项任务](条文补录1101.lean#L52) · [第 24 条 · 责任转致核对](条文补录3301.lean#L12) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 何时开始施行](条文补录001.lean#L14) |
| [白城市反餐饮浪费条例](原文/白城市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L82) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 义务](行为规范001.lean#L30) · [第 6 条 · 并列三项任务](条文补录1101.lean#L130) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 分项义务](条文补录301.lean#L98) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L34) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L53) · [第 16 条 · 及时办理](条文补录1201.lean#L65) · [第 17 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 18 条 · 责令事项核对](条文补录2601.lean#L12) · [第 19 条 · 罚款区间](数值规则.lean#L52) · [第 20 条 · 责令事项核对](条文补录2601.lean#L26) · [第 21 条 · 罚款区间](条文补录001.lean#L159) · [第 22 条 · 法律法规转致](条文补录1001.lean#L78) · [第 23 条 · 何时开始施行](条文补录001.lean#L172) |
