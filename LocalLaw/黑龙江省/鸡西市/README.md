# 鸡西市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 297 / 297 个可计条号，其中 288 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鸡西市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第七条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。

[第 7 条 · 协同制定地方性法规 · 查看 Lean 形式化](鸡西市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协同制定地方性法规。协同制定基于区域协调发展需要，协同方为有关设区的市人大及其常委会，实施区域须为本行政区域或有关区域。 -/
inductive ImplementationArea where
  | local | related | other
  deriving DecidableEq

def coordinatedEnactment (coordinationNeeded eligiblePartner : Bool)
    (area : ImplementationArea) : Prop :=
  coordinationNeeded = true ∧ eligiblePartner = true ∧
    (area = .local ∨ area = .related)

theorem coordinatedEnactmentRestrictsImplementationArea (need partner : Bool) :
    ¬ coordinatedEnactment need partner .other := by
  intro h
  rcases h.2.2 with h | h <;> contradiction

example : coordinatedEnactment true true .related := by
  unfold coordinatedEnactment
  decide
example : ¬ coordinatedEnactment true false .local := by
  unfold coordinatedEnactment
  decide
```

</details>

> 第六十七条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。

[第 67 条 · 未获通过的法规案重新提出 · 查看 Lean 形式化](鸡西市人民代表大会及其常务委员会立法条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的法规案重新提出。法规案经全体会议表决未获通过，提案人认为必须制定时，可以按规定程序重新提出。 -/
def mayResubmit (failedPlenaryVote deemedNecessary followsProcedure : Bool) : Prop :=
  failedPlenaryVote = true ∧ deemedNecessary = true ∧ followsProcedure = true

theorem resubmissionRequiresPrescribedProcedure (failed necessary procedure : Bool)
    (h : mayResubmit failed necessary procedure) : procedure = true :=
  h.2.2

example : mayResubmit true true true := by
  unfold mayResubmit
  decide
example : ¬ mayResubmit true false true := by
  unfold mayResubmit
  decide
```

</details>

### [鸡西市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d)

索引公布日 2024-08-28，施行日 2024-10-01。

> 第二条　本市行政区域内养犬个人或者单位（以下统称养犬人）的养犬行为以及相关管理活动适用本条例。
> 军用、警用和动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，依照有关规定执行。

[第 2 条 · 适用范围及特定用途犬只例外 · 查看 Lean 形式化](鸡西市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围及特定用途犬只例外。区分本市一般养犬活动和依照有关规定管理的特定用途犬只。 -/
def ordinaryCoverage (withinCity specialPurpose : Bool) : Prop :=
  withinCity = true ∧ specialPurpose = false

theorem specialPurposeUsesSeparateRules (withinCity : Bool) :
    ¬ ordinaryCoverage withinCity true := by
  intro h
  exact Bool.noConfusion h.2

example : ordinaryCoverage true false := by
  unfold ordinaryCoverage
  decide
example : ¬ ordinaryCoverage false false := by
  unfold ordinaryCoverage
  decide
```

</details>

> 第二十七条　市、县（市、区）人民政府应当支持公安机关按照实际需要，通过组织建设、购买服务或者其他方式，提供犬只收容留检场所，并向社会公布地址及联系方式。犬只收容留检场所应当符合规划、环保、动物防疫等要求，制定专门工作规范。
> 犬只收容留检场所应当收容下列犬只：
> （一）走失犬只；
> （二）无主犬只；
> （三）养犬人送交的犬只；
> （四）暂扣、没收的犬只。

[第 27 条 · 第二款前三级收容来源 · 查看 Lean 形式化](鸡西市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款前三级收容来源。分别记录走失、无主和由养犬人送交这三种收容事由。 -/
def listedIntakeGround (lost ownerless ownerSurrendered : Bool) : Prop :=
  lost = true ∨ ownerless = true ∨ ownerSurrendered = true

theorem ownerSurrenderRequiresIntake (lost ownerless : Bool) :
    listedIntakeGround lost ownerless true :=
  Or.inr (Or.inr rfl)

example : listedIntakeGround true false false := by
  unfold listedIntakeGround
  decide
example : ¬ listedIntakeGround false false false := by
  unfold listedIntakeGround
  decide
```

</details>

> 第三十一条　违反下列规定，由农业农村部门依据有关法律、法规规定予以处罚：
> （一）违反本条例第二十三条第一项，未取得动物诊疗许可证从事犬只诊疗活动的；
> （二）违反本条例第二十五条第一款规定，发现犬只感染或者疑似感染狂犬病等疫病未报告的；擅自转移、出售犬只的。

[第 31 条 · 第三十一条第一项动物诊疗许可及处罚机关 · 查看 Lean 形式化](鸡西市养犬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条第一项动物诊疗许可及处罚机关。从事犬只诊疗活动且未取得动物诊疗许可证的，由农业农村部门依据有关法律、法规规定予以处罚。 -/
inductive Art31Authority where
  | agricultureAndRuralAffairs
  deriving DecidableEq

def art31FirstGroundAuthority (treatsDogs holdsAnimalTreatmentLicense : Bool) :
    Option Art31Authority :=
  if treatsDogs && !holdsAnimalTreatmentLicense then
    some .agricultureAndRuralAffairs
  else none

theorem art31_license_excludes_first_ground (treatsDogs : Bool) :
    art31FirstGroundAuthority treatsDogs true = none := by
  simp [art31FirstGroundAuthority]

example : art31FirstGroundAuthority true false = some .agricultureAndRuralAffairs := rfl
example : art31FirstGroundAuthority false false = none := rfl
```

</details>

> 第三十七条　本条例自2024年10月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [鸡西市城市二次供水管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b)

索引公布日 2025-10-09，施行日 2025-12-01。

> 第十条　城市新建、改建、扩建工程项目需要增加城市公共供水，并需要接入已有城市二次供水泵站的，按照建筑面积和实际用水量合理确定城市二次供水泵站改扩建工程量。

[第 10 条 · 已有泵站的改扩建工程量 · 查看 Lean 形式化](鸡西市城市二次供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有泵站的改扩建工程量。新改扩建项目同时需要增加公共供水和接入已有泵站时，以建筑面积和实际用水量合理确定工程量 -/
def pumpExpansionAssessment (newOrAlteredOrExpanded additionalSupply existingStationConnection : Bool)
    (buildingArea actualWaterUse : Nat) : Option (Nat × Nat) :=
  if newOrAlteredOrExpanded && additionalSupply && existingStationConnection
  then some (buildingArea, actualWaterUse)
  else none
theorem existingConnectionRequired (area water : Nat) :
    pumpExpansionAssessment true true false area water = none := by rfl
example : pumpExpansionAssessment true true true 800 30 = some (800, 30) := by decide
example : pumpExpansionAssessment true false true 800 30 = none := by decide
```

</details>

> 第十三条　城市二次供水工程设计和施工应当符合国家和地方二次供水设施卫生标准、二次供水工程技术规程，并符合下列规定：
> （一）应当独立设置、封闭管理，不得与消防、非饮用水等设施混用；
> （二）应当设置防倒流污染、饮用水消毒等安全供水设施；
> （三）储水设施符合内壁光洁、不渗漏、加盖加锁、防冻保暖、防潮防涝等要求；
> （四）法律、法规规定的其他要求。

[第 13 条 · 一般合规与设施分设要求 · 查看 Lean 形式化](鸡西市城市二次供水管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般合规与设施分设要求。工程设计和施工应符合相应标准规程，设施独立设置、封闭管理且不得混用 -/
def secondarySupplySeparation (standards followedTechnicalRules independent closed shared otherLegalRequirements : Bool) :
    Bool :=
  standards && followedTechnicalRules && independent && closed && !shared && otherLegalRequirements
theorem sharedFacilitiesFail (standards rules independent closed other : Bool) :
    secondarySupplySeparation standards rules independent closed true other = false := by
  simp [secondarySupplySeparation]
example : secondarySupplySeparation true true true true false true = true := by decide
example : secondarySupplySeparation true true false true false true = false := by decide
```

</details>

> 第十八条　城市二次供水运行管理单位应当严格执行安全操作、卫生管理、治安保卫、优质服务等有关法规、标准规范和安全规程，并遵守下列规定：
> （一）配备专（兼）职卫生管理人员，加强日常管理，提供优质服务；
> （二）避开用水高峰期蓄水；
> （三）对城市二次供水设施实施封闭式管理；
> （四）落实人防技防措施，制定突发事件应急处置预案并定期组织演练；
> （五）按规定定期对水池（箱）等各类储水设备进行清洗消毒；
> （六）建立城市二次供水设施运行维护管理档案和卫生管理档案，对运行情况、故障处理、清洗消毒、检验检测、更新改造等逐一记录归档备案；
> （七）直接从事供、管水人员应当经过卫生知识培训及体检合格后方可上岗工作，并每年进行一次健康检查；
> （八）及时修复、更新锈蚀、损坏、老化的二次供水设施及部件；
> （九）凡患有可能影响生活饮用水卫生的疾病的人员和病原携带者，不得直接从事城市二次供水相关工作；
> （十）法律、法规规定的其他要求。

[第 18 条 · 日常管理、档案及人员管理要件 · 查看 Lean 形式化](鸡西市城市二次供水管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常管理、档案及人员管理要件。落实人员配备、服务、蓄水时段、管理、演练、档案、上岗和设施更新要求 -/
inductive SupplyRecord where
  | operation | faults | scheduledSanitation | inspection | renovation
deriving DecidableEq
def requiredSupplyRecords (operationsArchive hygieneArchive : Bool) (filed : List SupplyRecord) : Bool :=
  operationsArchive && hygieneArchive &&
    ([.operation, .faults, .scheduledSanitation, .inspection, .renovation] : List SupplyRecord).all
      (fun entry => filed.contains entry)
def routineSupplyManagement (hygieneStaff dailyManagement qualityService filledOffPeak
    closedManagement contingencyPlan periodicDrills repairedOrRenewed : Bool) : Bool :=
  hygieneStaff && dailyManagement && qualityService && filledOffPeak && closedManagement &&
    contingencyPlan && periodicDrills && repairedOrRenewed
def directSupplyWork (hygieneTraining medicallyCleared annualCheck excludedByHealthRule : Bool) : Bool :=
  hygieneTraining && medicallyCleared && annualCheck && !excludedByHealthRule
theorem directWorkRequiresMedicalClearance (training annual excluded : Bool) :
    directSupplyWork training false annual excluded = false := by
  simp [directSupplyWork]
example : directSupplyWork true true true false = true := by decide
example : directSupplyWork true true false false = false := by decide
example : requiredSupplyRecords true true [.operation, .faults, .scheduledSanitation, .inspection] = false := by decide
```

</details>

> 第二十八条　本条例相关用语的含义如下：
> （一）城市供水单位是指采取由水源集中取水，经统一净化处理和消毒后，由输水管网送至用户的供水方式的单位。其职责是向用户供应符合国家相关标准的生活、生产用水。
> （二）城市二次供水运行管理单位是指城市供水单位、二次供水设施产权单位、二次供水设施使用单位、物业及其他对城市二次供水设施进行维修维护的运行管理单位。

[第 28 条 · 单位分类与供水职责 · 查看 Lean 形式化](鸡西市城市二次供水管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位分类与供水职责。界定城市供水单位和二次供水运行管理单位，前者须供应符合国家相关标准的生活、生产用水 -/
inductive SupplyOperatorKind where
  | citySupplier | facilityOwner | facilityUser | propertyService | other
def municipalSupplyModel (centralIntake uniformTreatment distributedThroughNetwork : Bool) : Bool :=
  centralIntake && uniformTreatment && distributedThroughNetwork
def municipalSupplyDuty (lifeWaterMeetsStandard productionWaterMeetsStandard : Bool) : Bool :=
  lifeWaterMeetsStandard && productionWaterMeetsStandard
def secondarySupplyOperator (kind : SupplyOperatorKind) (operatesAndMaintains : Bool) : Bool :=
  match kind with
  | .citySupplier | .facilityOwner | .facilityUser | .propertyService => true
  | .other => operatesAndMaintains
theorem maintenanceOperatorIncluded : secondarySupplyOperator .other true = true := by rfl
example : secondarySupplyOperator .facilityOwner true = true := by decide
example : secondarySupplyOperator .other false = false := by decide
example : municipalSupplyDuty true false = false := by decide
```

</details>

### [鸡西市城市公园管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5)

索引公布日 2019-10-23，施行日 2020-01-01。

> 第十三条　任何单位和个人不得擅自占用、挖掘公园绿地，不得擅自砍伐、移植和非正常修剪公园树木。因城市建设确需临时占用、挖掘公园绿地或者砍伐、移植和非正常修剪公园树木的，须经城市园林绿化行政主管部门同意，并按照相关规定办理手续。\

[第 13 条 · 城市建设确需实施条列公园绿地或树木作业 · 查看 Lean 形式化](鸡西市城市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建设确需实施条列公园绿地或树木作业。主管部门同意与办理相关手续均为条件 -/
def parkWorksProcedureSatisfied (consent paperwork : Bool) : Bool :=
  consent && paperwork

theorem parkWorksFailWithoutConsent (paperwork : Bool) :
    parkWorksProcedureSatisfied false paperwork = false := by
  rfl

example : parkWorksProcedureSatisfied true true = true := rfl
example : parkWorksProcedureSatisfied true false = false := rfl
```

</details>

> 第二十三条　在公园开展广场舞、乐器演奏、播放歌曲、唱歌等文化娱乐活动，应当在公园管理单位规定的区域和时段进行，所产生的社会生活噪声不得违反相关规定。
> 广场舞等健身活动倡导使用无声播放设备。

[第 23 条 · 公园文化娱乐活动 · 查看 Lean 形式化](鸡西市城市公园管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园文化娱乐活动。活动须在规定区域与时段进行，噪声须符合相关规定 -/
def parkEntertainmentCompliant (inDesignatedArea inDesignatedHours noiseCompliant : Bool) : Bool :=
  inDesignatedArea && inDesignatedHours && noiseCompliant

theorem parkEntertainmentFailsOutsideHours (inDesignatedArea noiseCompliant : Bool) :
    parkEntertainmentCompliant inDesignatedArea false noiseCompliant = false := by
  cases inDesignatedArea <;> rfl

example : parkEntertainmentCompliant true true true = true := rfl
example : parkEntertainmentCompliant true true false = false := rfl
```

</details>

### [鸡西市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1)

索引公布日 2025-10-09，施行日 2025-12-01。

> 第十二条　责任人应当履行市容环境卫生管理责任，保证责任区符合下列要求：
> （一）保持市容整洁，无乱摆摊、乱堆放、乱停放、乱张贴、乱涂画、乱开挖、乱搭建、乱吊挂、违规架设管线、违法设置广告等情形；
> （二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
> （三）设置环境卫生设施，并保持安全、整洁、完好；
> （四）法律、法规规定的其他市容环境卫生要求。

[第 12 条 · 第十二条第三项，责任区环境卫生设施 · 查看 Lean 形式化](鸡西市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第三项，责任区环境卫生设施。责任人应设置环境卫生设施并保持安全、整洁、完好 -/
def sanitationFacilitiesCompliant (provided safe clean intact : Bool) : Bool :=
  provided && safe && clean && intact

theorem sanitationFacilitiesFailWhenMissing (safe clean intact : Bool) :
    sanitationFacilitiesCompliant false safe clean intact = false := by
  rfl

example : sanitationFacilitiesCompliant true true true true = true := rfl
example : sanitationFacilitiesCompliant true true true false = false := rfl
```

</details>

> 第三十一条　举行各类庆典活动燃放烟花爆竹的，活动组织者应当即时清除燃放废弃物。

[第 31 条 · 燃放废弃物的即时清除义务 · 查看 Lean 形式化](鸡西市城市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放废弃物的即时清除义务。举行庆典活动并燃放烟花爆竹时，组织者须即时清除废弃物 -/
def organizerImmediateCleanupRequired (celebration fireworksUsed : Bool) : Bool :=
  celebration && fireworksUsed

theorem celebrationCleanupDependsOnFireworks (fireworksUsed : Bool) :
    organizerImmediateCleanupRequired true fireworksUsed = fireworksUsed := by
  rfl

example : organizerImmediateCleanupRequired true true = true := rfl
example : organizerImmediateCleanupRequired true false = false := rfl
```

</details>

### [鸡西市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379)

索引公布日 2026-09-28，施行日 2026-11-01。

> 第九条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
> 禁止焚烧、抛撒的区域由市、县（市、区）人民政府根据实际情况依法合理划定，并向社会公布；根据社会发展情况作出调整。

[第 9 条 · 依法划定的禁止区域内祭祀用品行为 · 查看 Lean 形式化](鸡西市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法划定的禁止区域内祭祀用品行为。禁止区域内焚烧或抛撒祭祀用品均属本条禁止行为 -/
def ceremonialActProhibited (inProhibitedArea burning scattering : Bool) : Bool :=
  inProhibitedArea && (burning || scattering)

theorem scatteringProhibitedInDesignatedArea (burning : Bool) :
    ceremonialActProhibited true burning true = true := by
  cases burning <;> rfl

example : ceremonialActProhibited true true false = true := rfl
example : ceremonialActProhibited false true true = false := rfl
```

</details>

### [鸡西市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc)

索引公布日 2023-06-29，施行日 2023-08-01。

> 第十条　[市、]{.mark}县（市、区）人民政府及有关部门应当科学规划、合理布局，逐步完善下列公共设施的建设和管理：
> [（一）公共交通场站、道路、桥梁、交通标志标线、交通监控系统、非机动车道、人行横道、过街天桥、地下通道等交通设施；]{.mark}
> [（二）公共厕所、垃圾分类、雨污分流和污水收集处理系统等环卫设施；]{.mark}
> [（三）图书馆、文化馆、博物馆、纪念馆、体育馆、科技馆、影剧院、阅报栏等公共文化设施；]{.mark}
> [（四）盲道、坡道、电梯、无障碍停车位、无障碍卫生间等公共场所无障碍设施及引导标识；]{.mark}
> [（五）公园、广场、居民区等场所的休闲健身娱乐设施；]{.mark}
> [（六）住宅小区、街道、楼宇、门牌等地名标识设施；]{.mark}
> [（七）文明宣传教育景观、实践场所和宣传设施；]{.mark}
> [（八）绿化照明、停车泊位、充电桩、紧急避难场所等其他与文明行为促进工作相关的设施。]{.mark}
> [机场、火车站、汽车站、高速公路服务区、政务大厅、银行、医疗机构、大型商场、公园、景区景点等公共场所，应当设置禁止吸烟、垃圾投放等明显提示标识；有条件的可以配备公共饮水设备、爱心座椅、母婴室、老花镜、急救药品等便民设施和物品。]{.mark}

[第 10 条 · 第一款公共设施建设管理及第二款公共场所提示标识 · 查看 Lean 形式化](鸡西市文明行为促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公共设施建设管理及第二款公共场所提示标识。市、县（市、区）人民政府及有关部门对所列设施履行科学规划、合理布局和逐步完善建设管理的职责；适用公共场所须同时有明显的禁烟及垃圾投放提示。 -/
inductive Art10Facility where
  | transport | sanitation | culture | accessibility | leisure
  | addressSign | civicEducation | other (civicPromotionRelated : Bool)

def art10Covered : Art10Facility → Bool
  | .other related => related
  | _ => true

def art10PlanningDuty (cityOrCountyGovernmentOrRelevantDepartment : Bool)
    (facility : Art10Facility) : Bool :=
  cityOrCountyGovernmentOrRelevantDepartment && art10Covered facility

def art10SignsSatisfied (coveredPublicPlace clearNoSmoking clearWasteDisposal : Bool) :
    Bool :=
  !coveredPublicPlace || (clearNoSmoking && clearWasteDisposal)

theorem art10_other_facilities_require_relation (responsible related : Bool) :
    art10PlanningDuty responsible (.other related) = (responsible && related) := rfl

example : art10PlanningDuty true .accessibility = true := rfl
example : art10PlanningDuty true (.other false) = false := rfl
example : art10SignsSatisfied true true true = true := rfl
example : art10SignsSatisfied true true false = false := rfl
```

</details>

> 第十一条　[国家机关及其工作人员在依法履职过程中应当文明执法、文明办事、文明服务。]{.mark}
> [窗口服务单位应当加强文明行为引导工作，窗口服务单位工作人员应当在文明行为促进工作中发挥引领示范作用，提高服务质量，树立文明形象。]{.mark}
> [有关部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传教育、公共秩序维护和不文明行为制止、纠正等工作。]{.mark}

[第 11 条 · 第三款 · 查看 Lean 形式化](鸡西市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。按有关部门、受聘岗位及协助事项限定本款授权。 -/
inductive VolunteerRole where
  | assistant | supervisor | other
  deriving DecidableEq
inductive SupportTask where
  | education | publicOrder | stopUncivil | correctUncivil | other
  deriving DecidableEq

def hiringCovered (relevantDepartment : Bool) (role : VolunteerRole)
    (task : SupportTask) : Prop :=
  relevantDepartment = true ∧
    (role = .assistant ∨ role = .supervisor) ∧
    (task = .education ∨ task = .publicOrder ∨ task = .stopUncivil ∨ task = .correctUncivil)

theorem supervisorHiringRequiresRelevantDepartment (agency : Bool)
    (h : hiringCovered agency .supervisor .publicOrder) : agency = true :=
  h.1

example : hiringCovered true .supervisor .publicOrder := by
  unfold hiringCovered
  decide
example : ¬ hiringCovered true .supervisor .other := by
  unfold hiringCovered
  decide
```

</details>

> 第十二条　[市、县（市、区）人民政府及有关部门应当加强文明行为宣传教育，普及文明行为规范，引导全社会增强文明意识。]{.mark}
> [广播、电视、报刊、网络新媒体以及户外广告设施管理单位应当通过刊播公益广告、开设专题栏目等方式，宣传文明行为规范，传播文明行为先进事迹，营造促进文明行为的社会舆论氛围。]{.mark}
> [青少年活动中心、爱国主义教育基地、国防教育基地等公共文化设施管理单位，应当根据各自功能特点开展德育教育和文明行为宣传引导活动，促进公民文明素质的提升和文明习惯的养成。]{.mark}

[第 12 条 · 第十二条三个主体各自的宣传教育职责 · 查看 Lean 形式化](鸡西市文明行为促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条三个主体各自的宣传教育职责。政府及有关部门负宣传教育、规范普及和意识引导职责；列明媒体及户外广告设施管理单位通过公益广告、专题栏目等方式宣传规范、传播先进事迹；有关公共文化设施管理单位依功能开展德育和文明行为宣传引导。 -/
inductive Art12Actor where
  | governmentOrRelevantDepartment | mediaOrOutdoorAdManager
  | publicCulturalFacilityManager | other

structure Art12Effort where
  strengthensCivicEducation : Bool := false
  popularizesStandards : Bool := false
  promotesPublicAwareness : Bool := false
  usesOutreachChannels : Bool := false
  publicizesStandards : Bool := false
  sharesExemplaryDeeds : Bool := false
  supportsCivicPublicOpinion : Bool := false
  fitsFacilityFunction : Bool := false
  conductsMoralEducation : Bool := false
  conductsCivicOutreach : Bool := false

def art12DutySatisfied (actor : Art12Actor) (effort : Art12Effort) : Bool :=
  match actor with
  | .governmentOrRelevantDepartment =>
      effort.strengthensCivicEducation && effort.popularizesStandards &&
        effort.promotesPublicAwareness
  | .mediaOrOutdoorAdManager =>
      effort.usesOutreachChannels && effort.publicizesStandards &&
        effort.sharesExemplaryDeeds && effort.supportsCivicPublicOpinion
  | .publicCulturalFacilityManager =>
      effort.fitsFacilityFunction && effort.conductsMoralEducation &&
        effort.conductsCivicOutreach
  | .other => true

theorem art12_cultural_program_requires_function_fit (effort : Art12Effort)
    (h : effort.fitsFacilityFunction = false) :
    art12DutySatisfied .publicCulturalFacilityManager effort = false := by
  simp [art12DutySatisfied, h]

example : art12DutySatisfied .publicCulturalFacilityManager
    { fitsFacilityFunction := true, conductsMoralEducation := true,
      conductsCivicOutreach := true } = true := rfl
example : art12DutySatisfied .publicCulturalFacilityManager
    { fitsFacilityFunction := true, conductsMoralEducation := true } = false := rfl
```

</details>

### [鸡西市煤矸石污染环境防治和综合利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8)

索引公布日 2026-09-28，施行日 2026-11-01。

> 第七条　关停矿井煤矸石或者废弃煤矸石的防治管理，由产生煤矸石的单位负责；产生煤矸石的单位发生变更的，由变更后的单位负责；所有权转移的，由转移后的单位或者个人负责；无法确认所有权人的，由煤矸石所在地县（市、区）人民政府负责，但是不得免除所有权人的污染防治义务。

[第 7 条 · 关停矿井煤矸石及废弃煤矸石的防治管理 · 查看 Lean 形式化](鸡西市煤矸石污染环境防治和综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 关停矿井煤矸石及废弃煤矸石的防治管理。所有权人无法确认时由所在地县级人民政府负责管理，所有权人的污染防治义务继续存在 -/
inductive GangueKind where
  | closedMine
  | abandoned
  | other
  deriving DecidableEq

def municipalFallback (kind : GangueKind) (ownerIdentifiable : Bool) : Bool :=
  (kind == .closedMine || kind == .abandoned) && !ownerIdentifiable

def ownerDutyRetained (kind : GangueKind) : Bool :=
  kind == .closedMine || kind == .abandoned

theorem localGovernmentFallbackPreservesOwnerDuty (kind : GangueKind)
    (ownerIdentifiable : Bool)
    (hkind : kind = .closedMine ∨ kind = .abandoned)
    (howner : ownerIdentifiable = false) :
    municipalFallback kind ownerIdentifiable = true ∧ ownerDutyRetained kind = true := by
  subst ownerIdentifiable
  rcases hkind with rfl | rfl <;> decide

example : municipalFallback .abandoned false = true ∧
    ownerDutyRetained .abandoned = true := by decide

example : municipalFallback .closedMine true = false := by decide

example : municipalFallback .other false = false := by decide
```

</details>

> 第二十七条　有关行政主管部门工作人员违反本条例规定，未依法履行监管职责，由有关机关对直接负责的主管人员和其他直接责任人员依法处分。

[第 27 条 · 行政主管部门未依法履行监管职责的处分 · 查看 Lean 形式化](鸡西市煤矸石污染环境防治和综合利用条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政主管部门未依法履行监管职责的处分。有关机关对直接负责的主管人员和其他直接责任人员依法处分 -/
inductive StaffRole where
  | directlyResponsibleSupervisor
  | otherDirectlyResponsiblePerson
  | other
  deriving DecidableEq

def disciplineTriggered (violatedRegulation failedRegulatoryDuty : Bool)
    (role : StaffRole) : Bool :=
  violatedRegulation && failedRegulatoryDuty &&
    (role == .directlyResponsibleSupervisor || role == .otherDirectlyResponsiblePerson)

theorem disciplineCoversBothDirectlyResponsibleRoles
    (violatedRegulation failedRegulatoryDuty : Bool)
    (violation : violatedRegulation = true) (failure : failedRegulatoryDuty = true) :
    disciplineTriggered violatedRegulation failedRegulatoryDuty .directlyResponsibleSupervisor = true ∧
    disciplineTriggered violatedRegulation failedRegulatoryDuty .otherDirectlyResponsiblePerson = true := by
  subst violatedRegulation
  subst failedRegulatoryDuty
  decide

example : disciplineTriggered true true .otherDirectlyResponsiblePerson = true := by decide

example : disciplineTriggered true true .other = false := by decide

example : disciplineTriggered false true .directlyResponsibleSupervisor = false := by decide
```

</details>

### [鸡西市防御雷电灾害管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef)

索引公布日 2021-11-01，施行日 2022-01-01。

> 第三条　防御雷电灾害工作，实行安全第一、预防为主、防治结合、政府主导、部门联动、多方参与的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](鸡西市防御雷电灾害管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。六项原则并列 -/
def preventionPrinciples (safetyFirst preventionFirst combined governmentLead coordination participation : Bool) : Bool :=
  safetyFirst && preventionFirst && combined && governmentLead && coordination && participation
theorem coordinationRequired (s p c g d m : Bool)
    (h : preventionPrinciples s p c g d m = true) : d = true := by
  cases d <;> simp_all [preventionPrinciples]
example : preventionPrinciples true true true true true true = true := by decide
example : preventionPrinciples true true true true false true = false := by decide
```

</details>

> 第十条　市、县（市）气象主管机构依法负责下列工程、场所雷电防护装置的设计审核和竣工验收：
> （一）油库、气库、弹药库、化学品仓库和烟花爆竹、石化等易燃易爆建设工程和场所；
> （二）雷电易发区内的矿区、旅游景点或者投入使用的建
> （构）筑物、设施等需要单独安装雷电防护装置的场所；
> （三）雷电风险高且没有防雷标准规范、需要进行特殊论 证的大型项目。
> 雷电防护装置未经设计审核或者设计审核不合格的，不得施工；未经竣工验收或者竣工验收不合格的，不得交付使用。
> 房屋建筑工程和市政基础设施工程雷电防护装置的设计审核、竣工验收由住建部门监管。公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程的防雷管理，由各专业部门负责。

[第 10 条 · 主管分工与程序前置 · 查看 Lean 形式化](鸡西市防御雷电灾害管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管分工与程序前置。按项目分类分工，分阶段要求通过审核和验收 -/
inductive ProjectClass where
  | listedHazardousSite | separatelyProtectedLightningProneSite | unusualLargeHighRiskProject
  | buildingOrMunicipalInfrastructure | specializedEngineering
deriving DecidableEq
inductive ResponsibleOffice where
  | meteorology | housingConstruction | specialist
deriving DecidableEq
def responsibleOffice : ProjectClass → ResponsibleOffice
  | .listedHazardousSite | .separatelyProtectedLightningProneSite | .unusualLargeHighRiskProject => .meteorology
  | .buildingOrMunicipalInfrastructure => .housingConstruction
  | .specializedEngineering => .specialist
inductive ReviewOutcome where
  | pending | failed | passed
deriving DecidableEq
def meteorologicalPrerequisites (category : ProjectClass) (design completion : ReviewOutcome)
    (construction delivery : Bool) : Prop :=
  responsibleOffice category = .meteorology →
    (construction = true → design = .passed) ∧ (delivery = true → completion = .passed)
theorem reviewDoesNotReplaceAcceptance (category : ProjectClass) (h : responsibleOffice category = .meteorology) :
    ¬ meteorologicalPrerequisites category .passed .pending true true := by
  intro compliant
  cases (compliant h).2 rfl
example : meteorologicalPrerequisites .listedHazardousSite .passed .passed true true :=
  fun _ => ⟨fun _ => rfl, fun _ => rfl⟩
example : ¬ meteorologicalPrerequisites .unusualLargeHighRiskProject .passed .failed true true := by
  intro compliant
  cases (compliant rfl).2 rfl
```

</details>

> 第十四条　任何单位违反本条例规定，受到行政处罚的，相关信息按照规定纳入公共信用信息系统，根据国家有关规定向社会公布。

[第 14 条 · 行政处罚信息 · 查看 Lean 形式化](鸡西市防御雷电灾害管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚信息。单位因违反本条例受行政处罚时按规定纳入信用系统，依国家有关规定公开 -/
def creditObligations (unitViolated adminPenalty inclusionRule nationalPublicationRule : Bool) :
    Bool × Bool :=
  let trigger := unitViolated && adminPenalty
  (trigger && inclusionRule, trigger && nationalPublicationRule)
theorem publicityRequiresNationalRule (violation penalty inclusion : Bool) :
    (creditObligations violation penalty inclusion false).2 = false := by
  simp [creditObligations]
example : creditObligations true true true true = (true, true) := by decide
example : creditObligations true false true true = (false, false) := by decide
```

</details>

> 第十五条　违反本条例规定，有下列情形之一的，由气象主管机构责令改正，国家、省有关法律、法规和规章规定给予行政处罚的，按照有关规定予以处罚；给他人造成损失的，依法承担赔偿责任：
> （一）擅自向社会发布雷电灾害预报预警信息的；
> （二）应当安装雷电防护装置而拒不安装的；
> （三）依法应由气象主管机构负责设计审核的雷电防护装
> 置未经设计审核或者设计审核不合格施工的；
> （四）依法应由气象主管机构负责竣工验收的雷电防护装
> 置未经竣工验收或者竣工验收不合格交付使用的；
> （五）使用不符合要求的雷电防护装置或者产品的；
> （六）未按照要求对雷电防护装置进行检测或者经检测不 合格又拒不整改的；
> （七）在雷电防护装置检测活动中弄虚作假的。

[第 15 条 · 责令改正、处罚与赔偿 · 查看 Lean 形式化](鸡西市防御雷电灾害管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正、处罚与赔偿。任一列举情形触发气象主管机构责令改正，处罚另依国家或省规定，造成他人损失时依法赔偿 -/
def enforcementTrigger (unauthorizedWarning refusedInstallation unreviewedConstruction
    unacceptedDelivery noncompliantProduct missedTestOrRefusedRemedy falseTesting : Bool) : Bool :=
  unauthorizedWarning || refusedInstallation || unreviewedConstruction || unacceptedDelivery ||
    noncompliantProduct || missedTestOrRefusedRemedy || falseTesting
def enforcementConsequences (listedViolation penaltyProvided othersLoss : Bool) : Bool × Bool × Bool :=
  (listedViolation, listedViolation && penaltyProvided, listedViolation && othersLoss)
theorem correctionIndependentOfPenalty (loss : Bool) :
    enforcementConsequences true false loss = (true, false, loss) := by
  simp [enforcementConsequences]
example : enforcementConsequences (enforcementTrigger false false false false false false true)
    true true = (true, true, true) := by decide
example : enforcementConsequences (enforcementTrigger false false false false false false false)
    true true = (false, false, false) := by decide
```

</details>

> 第十七条　本条例中下列用语的含义：
> （一）雷电灾害是指由于直击雷、雷电感应、雷电波侵入、雷击电磁脉冲等造成的人员伤亡、财产损失。
> （二）雷电防护装置是指接闪器、引下线、接地装置、电涌保护器及其连接导体等构成的，用以防御雷电灾害的设施或者系统。

[第 17 条 · 用语定义的因果和用途要件 · 查看 Lean 形式化](鸡西市防御雷电灾害管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用语定义的因果和用途要件。雷电造成伤亡或财产损失构成雷电灾害，符合装置构成的设施或系统还须有防御用途 -/
def lightningDisaster (lightningCause casualties propertyLoss : Bool) : Bool :=
  lightningCause && (casualties || propertyLoss)
def lightningProtectionSystem (facilityOrSystem specifiedComponents protectivePurpose : Bool) : Bool :=
  facilityOrSystem && specifiedComponents && protectivePurpose
theorem propertyLossSuffices : lightningDisaster true false true = true := by decide
example : lightningProtectionSystem true true true = true := by decide
example : lightningProtectionSystem true true false = false := by decide
example : lightningDisaster false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [鸡西市人民代表大会及其常务委员会立法条例](原文/鸡西市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [7](鸡西市人民代表大会及其常务委员会立法条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 15 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 任一情形](条文补录001.lean#L14) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L13) · [第 27 条 · 决定审批主体](条文补录2201.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 31 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 决定审批主体](条文补录2201.lean#L25) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 36 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 37 条 · 义务](行为规范001.lean#L16) · [第 38 条 · 并列行为核对](条文补录2301.lean#L26) · [第 39 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 42 条 · 阶段义务](条文补录501.lean#L15) · [第 43 条 · 派员职责核对](条文补录2801.lean#L26) · [第 44 条 · 条件许可行为](条文补录901.lean#L12) · [第 45 条 · 分句条件义务](条文补录601.lean#L40) · [第 46 条 · 数量下限](条文补录101.lean#L27) · [第 47 条 · 条件义务](条文补录401.lean#L15) · [第 48 条 · 过半数](条文补录101.lean#L39) · [第 49 条 · 可选决策程序](条文补录3101.lean#L82) · [第 50 条 · 分项义务](条文补录301.lean#L14) · [第 51 条 · 阶段义务](条文补录501.lean#L28) · [第 52 条 · 登记备案要求](条文补录2401.lean#L11) · [第 53 条 · 及时办理](条文补录1201.lean#L26) · [第 54 条 · 分句条件义务](条文补录601.lean#L53) · [第 55 条 · 直接负责事项](条文补录801.lean#L11) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 57 条 · 可选行为记录](条文补录9901.lean#L12) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 59 条 · 及时办理](条文补录1201.lean#L39) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 条件许可行为](条文补录901.lean#L25) · [第 62 条 · 决定审批主体](条文补录2201.lean#L38) · [第 63 条 · 过半数](条文补录101.lean#L56) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 65 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 66 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [67](鸡西市人民代表大会及其常务委员会立法条例.lean#L37) · [第 68 条 · 报告报送要求](条文补录2401.lean#L24) · [第 69 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 70 条 · 期限余量](数值规则.lean#L11) · [第 71 条 · 何时开始施行](条文补录14201.lean#L14) |
| [鸡西市养犬管理条例](原文/鸡西市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](鸡西市养犬管理条例.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 明示途径核对](条文补录2701.lean#L12) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 工作日数余量](条文补录001.lean#L33) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L46) · [第 13 条 · 全部条件](条文补录001.lean#L61) · [第 14 条 · 全部条件](条文补录001.lean#L78) · [第 15 条 · 工作日数余量](条文补录001.lean#L99) · [第 16 条 · 日数余量](条文补录001.lean#L112) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 分项义务](条文补录301.lean#L35) · [第 21 条 · 分项义务](条文补录301.lean#L56) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 23 条 · 分项义务](条文补录301.lean#L79) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 立即办理](条文补录1201.lean#L52) · [27](鸡西市养犬管理条例.lean#L32) · [第 28 条 · 工作日数余量](条文补录001.lean#L129) · [第 29 条 · 罚款区间](条文补录001.lean#L144) · [第 30 条 · 罚款区间](条文补录001.lean#L167) · [31](鸡西市养犬管理条例.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L184) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L11) · [37](施行日期.lean#L1) |
| [鸡西市城市二次供水管理条例](原文/鸡西市城市二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L11) · [10](鸡西市城市二次供水管理条例.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [13](鸡西市城市二次供水管理条例.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 社会公开](条文补录1201.lean#L65) · [18](鸡西市城市二次供水管理条例.lean#L44) · [第 19 条 · 义务](行为规范001.lean#L30) · [第 20 条 · 条件义务](条文补录401.lean#L67) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 23 条 · 罚款区间](条文补录001.lean#L197) · [第 24 条 · 罚款区间](条文补录001.lean#L210) · [第 25 条 · 任一情形](条文补录001.lean#L230) · [第 26 条 · 罚款区间](数值规则.lean#L26) · [第 27 条 · 依法办理主体核对](条文补录5501.lean#L12) · [28](鸡西市城市二次供水管理条例.lean#L79) · [第 29 条 · 何时开始施行](条文补录14201.lean#L28) |
| [鸡西市城市公园管理条例](原文/鸡西市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 公告发布主体](条文补录2201.lean#L51) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L80) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L37) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 分项义务](条文补录301.lean#L102) · [13](鸡西市城市公园管理条例.lean#L11) · [第 14 条 · 加强工作](条文补录1701.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L45) · [第 17 条 · 义务](行为规范001.lean#L49) · [第 18 条 · 义务](行为规范001.lean#L53) · [第 19 条 · 义务](行为规范001.lean#L57) · [第 20 条 · 规定要求核对](条文补录1401.lean#L13) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L61) · [23](鸡西市城市公园管理条例.lean#L26) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 25 条 · 分项禁止](条文补录301.lean#L123) · [第 26 条 · 义务](行为规范001.lean#L65) · [第 27 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L69) · [第 29 条 · 立即办理](条文补录1201.lean#L78) · [第 30 条 · 条件义务](条文补录401.lean#L106) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 33 条 · 罚款区间](数值规则.lean#L39) · [第 34 条 · 罚款区间](条文补录001.lean#L245) · [第 35 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 36 条 · 何时开始施行](条文补录001.lean#L259) |
| [鸡西市城市市容和环境卫生管理条例](原文/鸡西市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [12](鸡西市城市市容和环境卫生管理条例.lean#L11) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 分项义务](条文补录301.lean#L154) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 分项义务](条文补录301.lean#L174) · [第 18 条 · 并列义务](条文补录401.lean#L132) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 禁止](行为规范001.lean#L76) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 分项禁止](条文补录301.lean#L194) · [第 26 条 · 并列三项任务](条文补录1101.lean#L13) · [第 27 条 · 禁止行为](条文补录001.lean#L272) · [第 28 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [31](鸡西市城市市容和环境卫生管理条例.lean#L30) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 34 条 · 数量下限](条文补录101.lean#L69) · [第 35 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 36 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 37 条 · 及时办理](条文补录1201.lean#L117) · [第 38 条 · 并列义务](条文补录401.lean#L171) · [第 39 条 · 分项义务](条文补录301.lean#L215) · [第 40 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 41 条 · 罚款区间](条文补录001.lean#L292) · [第 42 条 · 罚款区间](数值规则.lean#L52) · [第 43 条 · 法律法规转致](条文补录1001.lean#L39) · [第 44 条 · 何时开始施行](条文补录14201.lean#L42) |
| [鸡西市文明祭祀条例](原文/鸡西市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [9](鸡西市文明祭祀条例.lean#L11) · [第 10 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 11 条 · 罚款区间](数值规则.lean#L67) · [第 12 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 16 条 · 何时开始施行](条文补录14201.lean#L56) |
| [鸡西市文明行为促进条例](原文/鸡西市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc) | 17 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L234) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 6 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L83) · [第 8 条 · 主体权利行使](条文补录901.lean#L51) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [10](鸡西市文明行为促进条例.lean#L52) · [11](鸡西市文明行为促进条例.lean#L11) · [12](鸡西市文明行为促进条例.lean#L90) · [第 13 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 17 条 · 何时开始施行](条文补录001.lean#L309) |
| [鸡西市煤矸石污染环境防治和综合利用条例](原文/鸡西市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 分项义务](条文补录301.lean#L251) · [7](鸡西市煤矸石污染环境防治和综合利用条例.lean#L11) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 10 条 · 义务](行为规范001.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 12 条 · 数量上限](条文补录101.lean#L83) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 14 条 · 如实提供](条文补录1201.lean#L130) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 义务](行为规范001.lean#L98) · [第 18 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L102) · [第 21 条 · 支持事项](条文补录1501.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 鼓励事项](条文补录1501.lean#L26) · [第 24 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 25 条 · 罚款区间](条文补录001.lean#L322) · [第 26 条 · 罚款区间](数值规则.lean#L81) · [27](鸡西市煤矸石污染环境防治和综合利用条例.lean#L43) · [第 28 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L70) |
| [鸡西市防御雷电灾害管理条例](原文/鸡西市防御雷电灾害管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L269) · [3](鸡西市防御雷电灾害管理条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [10](鸡西市防御雷电灾害管理条例.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 逐年办理](条文补录1201.lean#L143) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [14](鸡西市防御雷电灾害管理条例.lean#L63) · [15](鸡西市防御雷电灾害管理条例.lean#L78) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [17](鸡西市防御雷电灾害管理条例.lean#L106) · [第 18 条 · 何时开始施行](条文补录001.lean#L341) |
