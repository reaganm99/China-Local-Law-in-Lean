# 中山市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 594 / 594 个可计条号，其中 579 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中山市中山特色菜产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第三条　本条例所称中山特色菜，是指具有以下特征之一的菜品、小吃，包括但不限于红烧石岐乳鸽、小榄炸鱼球、沙溪扣肉、三乡濑粉、中山荔枝柴烧鹅、中山金吒等：
> （一）以中山特色食材为主要原材料的；
> （二）采用中山技艺加工制作的，工艺流程相对完整；
> （三）体现中山地域饮食文化或者历史渊源的；
> （四）具有本地特色并经行业认定或者市民广泛认同的。

[第 3 条 · 特色菜四项特征 · 查看 Lean 形式化](中山市中山特色菜产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色菜四项特征。以已属于菜品或小吃为前提，分别记录主要原料、制作技艺及工艺完整度、文化或历史渊源，以及本地特色与认同。 -/
def zhongshanDishTraits (mainIngredient technique complete cultural historical
    localTrait industryRecognition publicRecognition : Bool) : Bool :=
  mainIngredient || (technique && complete) || cultural || historical ||
    (localTrait && (industryRecognition || publicRecognition))

theorem completeZhongshanTechniqueQualifies :
    zhongshanDishTraits false true true false false false false false = true := by decide

example : zhongshanDishTraits false false false false false true false true = true := by
  decide
example : zhongshanDishTraits false true false false false false false true = false := by
  decide
```

</details>

> 第四条　本条例所称中山特色食材，是指在本市具有较大生产规模或者较高市场认可度，或者已获得地理标志保护以及符合地理标志条件的农产品及加工品，包括但不限于石岐鸽、沙栏鸡、黄圃腊味、神湾菠萝、三角生鱼、中山脆肉鲩、中山麻鸭等。

[第 4 条 · 特色食材的定义条件 · 查看 Lean 形式化](中山市中山特色菜产业发展促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色食材的定义条件。以农产品及其加工品资格为前提，记录本地生产规模、市场认可度、地理标志保护及符合地理标志条件四个入口。 -/
def zhongshanIngredient (agriculturalProductOrProcessed localScale marketRecognition
    giProtected giEligible : Bool) : Bool :=
  agriculturalProductOrProcessed && (localScale || marketRecognition || giProtected || giEligible)

theorem geographicIndicationEligibilityQualifies :
    zhongshanIngredient true false false false true = true := by decide

example : zhongshanIngredient true false true false false = true := by decide
example : zhongshanIngredient false true true true true = false := by decide
```

</details>

> 第二十九条　本条例自2026年5月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [中山市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第十九条　市人民政府应当加强众创空间、项目孵化器、加速器、公共实验室、新型研发机构、留学人员创业园、海外人才离岸创新创业服务平台等载体建设，为人才创新创业提供平台，畅通人才创新创业渠道。

[第 19 条 · 市人民政府的创新创业载体建设 · 查看 Lean 形式化](中山市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府的创新创业载体建设。择取众创空间、项目孵化器、公共实验室三类载体，核验市人民政府是否均落实加强建设的要求。 -/
def platformDutiesMet (makerSpace incubator publicLab : Bool) : Bool :=
  makerSpace && incubator && publicLab

theorem allThreePlatformDutiesMet :
    platformDutiesMet true true true = true := by decide

example : platformDutiesMet true true true = true := by decide
example : platformDutiesMet true false true = false := by decide
```

</details>

> 第二十八条　注重柔性引才用才，破除户籍、地域、身份、学历、人事关系等制约。企业、社会组织、高等院校、科研院所、卫生医疗机构、社会服务机构、技术研发和公共服务平台等单位和机构，可以通过顾问指导、项目合作、短期兼职等柔性方式引进人才，符合条件的，可以按照规定给予财政资金补贴。

[第 28 条 · 柔性引进人才的财政资金补贴条件 · 查看 Lean 形式化](中山市人才发展促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柔性引进人才的财政资金补贴条件。能够按照规定给予补贴，以柔性引进人才并符合规定条件为前提。 -/
def mayReceiveFlexibleRecruitmentSubsidy
    (flexibleRecruitment meetsSubsidyRequirements : Bool) : Bool :=
  flexibleRecruitment && meetsSubsidyRequirements

theorem eligibleFlexibleRecruitmentMayReceiveSubsidy :
    mayReceiveFlexibleRecruitmentSubsidy true true = true := by decide

example : mayReceiveFlexibleRecruitmentSubsidy true true = true := by decide
example : mayReceiveFlexibleRecruitmentSubsidy true false = false := by decide
```

</details>

### [中山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第十五条　市人民政府及其有关部门应当建立完善优惠政策免于申报的工作机制，通过信息共享、大数据分析等方式，对符合条件的市场主体实行优惠政策免予申报、直接享受；依照法律法规规章和国家、省有关规定，确需市场主体提出申请的优惠政策，应当简化申报手续，推行全程网上办理，实现一次申报、快速兑现。

[第 15 条 · 符合条件主体的申报路径 · 查看 Lean 形式化](中山市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件主体的申报路径。符合优惠条件且无依法确需申请的情形时，免予申报直接享受 -/
def directBenefit (eligible applicationRequiredByRule : Bool) : Prop :=
  eligible = true ∧ applicationRequiredByRule = false

theorem directBenefitExcludedByApplication (eligible : Bool) :
    ¬ directBenefit eligible true := by
  intro h
  cases h.2

example : directBenefit true false := by
  unfold directBenefit
  decide
example : ¬ directBenefit false false := by
  unfold directBenefit
  decide
```

</details>

> 第四十二条　行政执法部门依托一体化在线监管平台，加强行政执法数据汇聚和信息共享，通过智能化的监管手段，建立跨部门、跨地区、跨层级的监管数据申请、推送、反馈机制，实现多方联动、协同监管、风险研判和预测预警。

[第 42 条 · 中山市行政执法部门的监管协同职责 · 查看 Lean 形式化](中山市优化营商环境条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中山市行政执法部门的监管协同职责。依托一体化在线监管平台加强执法数据汇聚与信息共享，并建立跨部门、跨地区、跨层级的监管数据申请、推送和反馈机制。 -/
def meetsRegulatoryCoordinationDuties
    (usesIntegratedPlatform aggregatesData sharesInformation crossDepartment crossRegion crossLevel
      supportsRequest supportsPush supportsFeedback : Bool) : Bool :=
  usesIntegratedPlatform && aggregatesData && sharesInformation &&
    crossDepartment && crossRegion && crossLevel && supportsRequest && supportsPush && supportsFeedback

theorem missingFeedbackFailsMechanismRequirement
    (platform aggregation sharing departments regions levels request push : Bool) :
    meetsRegulatoryCoordinationDuties platform aggregation sharing departments regions levels request push false =
      false := by
  simp [meetsRegulatoryCoordinationDuties]

example : meetsRegulatoryCoordinationDuties true true true true true true true true true = true := by decide
example : meetsRegulatoryCoordinationDuties true true true true false true true true true = false := by decide
```

</details>

> 第五十二条　制定、修改与市场主体生产经营活动密切相关的政府规章、行政规范性文件和其他政策措施，应当进行公平竞争审查，经公平竞争审查认为具有排除、限制竞争效果且不符合例外规定的，不予出台或者调整至符合相关要求后出台；未经公平竞争审查的，不得出台。

[第 52 条 · 所涉政策措施的出台审查门槛 · 查看 Lean 形式化](中山市优化营商环境条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所涉政策措施的出台审查门槛。须先审查，有排除或限制竞争效果且不符合例外规定时，现稿不得出台 -/
def passesCompetitionReviewGate (reviewed restrictsCompetition meetsException : Bool) : Prop :=
  reviewed = true ∧ (restrictsCompetition = false ∨ meetsException = true)

theorem restrictiveDraftRequiresException (reviewed exception : Bool)
    (h : passesCompetitionReviewGate reviewed true exception) : exception = true := by
  rcases h.2 with impossible | allowed
  · cases impossible
  · exact allowed

example : passesCompetitionReviewGate true true true := by
  unfold passesCompetitionReviewGate
  decide
example : ¬ passesCompetitionReviewGate true true false := by
  unfold passesCompetitionReviewGate
  decide
example : ¬ passesCompetitionReviewGate false false false := by
  unfold passesCompetitionReviewGate
  decide
```

</details>

### [中山市供水用水条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88)

索引公布日 2016-12-07。

> 第二十二条　住宅二次供水设施移交的范围包括居民家庭水表前与二次供水相关的全部设施、结构设备竣工图、地下管网竣工图、设备的安装使用维护资料以及相关产品的有效证件。

[第 22 条 · 住宅二次供水设施移交中的实物范围 · 查看 Lean 形式化](中山市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅二次供水设施移交中的实物范围。居民家庭水表前且与二次供水相关的设施属于移交范围。 -/
def facilityInTransferScope (beforeHouseholdMeter servesSecondarySupply : Bool) : Bool :=
  beforeHouseholdMeter && servesSecondarySupply

theorem upstreamSecondarySupplyFacilityTransferred :
    facilityInTransferScope true true = true := by decide

example : facilityInTransferScope true true = true := by decide
example : facilityInTransferScope false true = false := by decide
```

</details>

### [中山市停车场条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb)

索引公布日 2019-08-01，施行日 2020-01-01。

> 第二条　本条例适用于本市行政区域内停车场的规划、建设、管理及其相关活动，道路旅客运输车辆、道路货物运输车辆的停车场除外。

[第 2 条 · 中山市行政区域内停车场活动 · 查看 Lean 形式化](中山市停车场条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中山市行政区域内停车场活动。规划、建设、管理及相关活动适用条例，道路旅客运输车辆及道路货物运输车辆的停车场除外。 -/
def parkingRulesApply (inCity coveredActivity passengerTransport freightTransport : Bool) : Bool :=
  inCity && coveredActivity && !passengerTransport && !freightTransport

theorem roadTransportParkingExcluded (passengerTransport freightTransport : Bool)
    (exception : passengerTransport = true ∨ freightTransport = true) :
    parkingRulesApply true true passengerTransport freightTransport = false := by
  rcases exception with h | h
  · simp [parkingRulesApply, h]
  · simp [parkingRulesApply, h]

example : parkingRulesApply true true false false = true := by decide
example : parkingRulesApply true true false true = false := by decide
```

</details>

> 第九条　新建、改建、扩建下列建筑、场所的，应当配建、增建与停车需求相适应的停车场：
> （一）火车站、港口、航空港和公路客运、货运枢纽、轨道交通站场；
> （二）学校、幼儿园、体育（场）馆、影（剧）院、图书馆、医院和会展场所；
> （三）风景名胜区、公园及其他旅游景点；
> （四）其他公共建筑和大（中）型建筑。

[第 9 条 · 所列场所的配建义务 · 查看 Lean 形式化](中山市停车场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列场所的配建义务。新建、改建或扩建所列场所时，须配建或增建与停车需求相适应的停车场 -/
def additionalParkingRequired (isNew isRebuilt isExpanded isListed : Bool) : Prop :=
  (isNew = true ∨ isRebuilt = true ∨ isExpanded = true) ∧ isListed = true

theorem additionalParkingRequired_iff (isNew isRebuilt isExpanded isListed : Bool) :
    additionalParkingRequired isNew isRebuilt isExpanded isListed ↔
      (isNew = true ∨ isRebuilt = true ∨ isExpanded = true) ∧ isListed = true :=
  Iff.rfl

example : additionalParkingRequired false true false true := by
  unfold additionalParkingRequired
  decide
example : ¬ additionalParkingRequired false true false false := by
  unfold additionalParkingRequired
  decide
```

</details>

> 第二十八条　消防车、救护车、应急抢险车、军警车辆、残疾人本人驾驶的专用车辆以及法律、法规规定应当免收停放服务费的车辆使用道路临时停车泊位的，免于支付道路临时停车泊位使用费。
> 政府投资建设的停车场对残疾人本人驾驶的专用车辆免收停放服务费。

[第 28 条 · 道路临时停车泊位及政府投资建设的停车场 · 查看 Lean 形式化](中山市停车场条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时停车泊位及政府投资建设的停车场。道路临时停车泊位对条文列明的各类车辆免收使用费。政府投资建设的停车场对残疾人本人驾驶的专用车辆免收停放服务费。 -/
inductive ParkingFacility where
  | temporaryRoadSpace | governmentFundedLot | other
  deriving DecidableEq

def parkingFeeExempt (facility : ParkingFacility)
    (fireEngine ambulance rescueVehicle militaryPolice disabilityVehicle otherwiseExempt : Bool) : Bool :=
  match facility with
  | .temporaryRoadSpace =>
    fireEngine || ambulance || rescueVehicle || militaryPolice || disabilityVehicle || otherwiseExempt
  | .governmentFundedLot => disabilityVehicle
  | .other => false

theorem qualifyingDisabilityVehicleExemptAtBoth
    (fireEngine ambulance rescueVehicle militaryPolice otherwiseExempt : Bool) :
    parkingFeeExempt .temporaryRoadSpace fireEngine ambulance rescueVehicle militaryPolice true otherwiseExempt = true ∧
    parkingFeeExempt .governmentFundedLot fireEngine ambulance rescueVehicle militaryPolice true otherwiseExempt = true := by
  simp [parkingFeeExempt]

example : parkingFeeExempt .temporaryRoadSpace false false false false false true = true := by decide
example : parkingFeeExempt .governmentFundedLot false true false false false false = false := by decide
```

</details>

> 第三十四条　违反本条例第十三条第一项至第五项或者第十五条第二款规定，不符合停车场设置规范的，由市公安机关交通管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
> 违反本条例第十三条第六项、第七项规定，未配建或者加装电动汽车充电基础设施的，或者未设置并标明无障碍停车泊位以及配备无障碍设施的，由市城市管理综合执法主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。

[第 34 条 · 两款罚款的期限和数额 · 查看 Lean 形式化](中山市停车场条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款罚款的期限和数额。所涉违规经责令限期改正且逾期未改正时，两款罚款区间均为五千元至三万元，含两端 -/
def parkingFineWithinRule
    (coveredViolation correctionOrdered deadlinePassed corrected : Bool) (yuan : Nat) : Prop :=
  coveredViolation = true ∧ correctionOrdered = true ∧ deadlinePassed = true ∧
    corrected = false ∧ 5000 ≤ yuan ∧ yuan ≤ 30000

theorem fineRequiresDeadline (v o d c : Bool) (yuan : Nat)
    (h : parkingFineWithinRule v o d c yuan) : d = true ∧ c = false :=
  ⟨h.2.2.1, h.2.2.2.1⟩

example : parkingFineWithinRule true true true false 30000 := by
  unfold parkingFineWithinRule
  decide
example : ¬ parkingFineWithinRule true true true false 30001 := by
  unfold parkingFineWithinRule
  decide
example : ¬ parkingFineWithinRule true true false false 5000 := by
  unfold parkingFineWithinRule
  decide
```

</details>

### [中山市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc)

按索引 2024-08-02 公布版本，2024-08-02 施行。

> 第四十七条　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 市人民代表大会常务委员会工作机构应当将法规草案发送相关领域的市人民代表大会代表，有关机关、组织和专家征求意见。
> 列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况经整理后，可以根据需要印发市人民代表大会常务委员会会议作为审议参阅资料。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](中山市制定地方性法规条例.lean#L13)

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

> 第六十三条　列入市人民代表大会常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。

[第 63 条 · 列入市人大常委会会议议程的地方性法规解释案 · 查看 Lean 形式化](中山市制定地方性法规条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入市人大常委会会议议程的地方性法规解释案。常委会法制工作机构在会议上说明解释草案，由分组会议审议草案。 -/
def satisfiesInterpretationAgendaProcedure
    (onAgenda legalBodyExplainedAtMeeting groupDeliberated : Bool) : Bool :=
  !onAgenda || (legalBodyExplainedAtMeeting && groupDeliberated)

theorem scheduledDraftRequiresGroupDeliberation (legalBodyExplainedAtMeeting : Bool) :
    satisfiesInterpretationAgendaProcedure true legalBodyExplainedAtMeeting false = false := by
  simp [satisfiesInterpretationAgendaProcedure]

example : satisfiesInterpretationAgendaProcedure true true true = true := by decide
example : satisfiesInterpretationAgendaProcedure true false true = false := by decide
```

</details>

### [中山市前山河流域协同保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第一条　前山河流经中山市和珠海市，为了加强前山河流域的跨区域协同保护，保护水资源，防治水污染，改善水生态，保障水安全，促进生态文明建设和经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的跨区域协同保护对象 · 查看 Lean 形式化](中山市前山河流域协同保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的跨区域协同保护对象。规定以前山河流经中山市和珠海市为背景，旨在加强该流域的跨区域协同保护。 -/
inductive QianshanCity where
  | zhongshan | zhuhai
  deriving DecidableEq

def qianshanCrossCityPair (first second : QianshanCity) : Bool :=
  (decide (first = .zhongshan) && decide (second = .zhuhai)) ||
  (decide (first = .zhuhai) && decide (second = .zhongshan))

theorem qianshanPairEitherOrder (first second : QianshanCity) :
    qianshanCrossCityPair first second = qianshanCrossCityPair second first := by
  cases first <;> cases second <;> decide

example : qianshanCrossCityPair .zhongshan .zhuhai = true := by decide
example : qianshanCrossCityPair .zhongshan .zhongshan = false := by decide
```

</details>

### [中山市固体废物污染防治区域协同规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef)

索引公布日 2025-12-05，施行日 2026-01-01。

> 第六条　市生态环境、发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水务、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与珠海市、江门市对口部门的工作协同。

[第 6 条 · 市生态环境主管部门的跨市工作协同对象 · 查看 Lean 形式化](中山市固体废物污染防治区域协同规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市生态环境主管部门的跨市工作协同对象。市生态环境主管部门加强与珠海市、江门市对口部门的工作协同。 -/
def coordinationTarget (city : String) (counterpart : Bool) : Bool :=
  (city == "珠海市" || city == "江门市") && counterpart

theorem jiangmenCounterpartIsCovered :
    coordinationTarget "江门市" true = true := by decide

example : coordinationTarget "珠海市" true = true := by decide
example : coordinationTarget "珠海市" false = false := by decide
```

</details>

### [中山市工业固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内工业固体废物污染的防治及其监督管理。
> 工业固体废物污染海洋的防治和放射性工业固体废物污染的防治不适用本条例。
> 法律、法规对工业固体废物管理另有规定的，从其规定。

[第 2 条 · 本市行政区域内污染防治与监督管理的适用范围 · 查看 Lean 形式化](中山市工业固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内污染防治与监督管理的适用范围。以已属工业固体废物的事项为前提，海洋污染、放射性污染和法律法规另有规定的对应管理事项排除在本模型的本条例通常适用路径之外。 -/
def ordinaryWasteScope (inCity marine radioactive separateRule : Bool) : Bool :=
  inCity && !marine && !radioactive && !separateRule

theorem marinePollutionOutsideOrdinaryScope (inCity radioactive separateRule : Bool) :
    ordinaryWasteScope inCity true radioactive separateRule = false := by
  cases inCity <;> cases radioactive <;> cases separateRule <;> decide

example : ordinaryWasteScope true false false false = true := by decide
example : ordinaryWasteScope true false false true = false := by decide
```

</details>

> 第十三条　运输工业固体废物，应当采取防扬散、防流失、防渗漏等措施防止污染环境。
> 运输工业危险废物的单位，除按照法律法规规定报送相关信息外，应当将运输轨迹实时数据传输至市固体废物信息管理平台。
> 运输一般工业污泥的单位或者其他经营者，应当安装车辆卫星定位设备，并将运输轨迹实时数据传输至市固体废物信息管理平台。

[第 13 条 · 运输信息报送 · 查看 Lean 形式化](中山市工业固体废物污染环境防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输信息报送。工业危险废物运输单位和一般工业污泥运输经营者均应上传实时运输轨迹。模型单独记录轨迹传输这一要求。 -/
def requiresTrajectoryTransmission (hazardousWasteCarrier ordinarySludgeCarrier : Bool) :
    Bool :=
  hazardousWasteCarrier || ordinarySludgeCarrier

theorem eitherTransportCategoryRequiresTransmission (hazard sludge : Bool)
    (category : hazard = true ∨ sludge = true) :
    requiresTrajectoryTransmission hazard sludge = true := by
  cases category with
  | inl h => subst hazard; cases sludge <;> decide
  | inr h => subst sludge; cases hazard <;> decide

example : requiresTrajectoryTransmission false true = true := by decide
example : requiresTrajectoryTransmission false false = false := by decide
```

</details>

> 第十六条　小微企业、工业集聚区、环保共性产业园工业危险废物集中收集点的经营单位，应当申请取得危险废物经营许可证，按照危险废物经营许可证规定开展收集、贮存等经营活动，并对经营活动全过程采取相应的污染防治措施。

[第 16 条 · 集中收集点经营单位的许可要求 · 查看 Lean 形式化](中山市工业固体废物污染环境防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中收集点经营单位的许可要求。在已确认属于条文所列集中收集点经营单位时，将申请取得危险废物经营许可证作为许可环节的要求。 -/
def centralizedOperatorPermitCheck (listedOperator permitObtained : Bool) : Bool :=
  !listedOperator || permitObtained

theorem unlicensedListedOperatorFailsPermitCheck :
    centralizedOperatorPermitCheck true false = false := by decide

example : centralizedOperatorPermitCheck true true = true := by decide
example : centralizedOperatorPermitCheck true false ≠ true := by decide
```

</details>

> 第三十二条　本条例下列用语的含义：
> （一）工业固体废物，是指在工业生产活动中产生的固体废物；
> （二）工业危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物；
> （三）一般工业固体废物，是指不属于工业危险废物的工业固体废物；
> （四）一般工业污泥，指污水处理设施处理工业废水过程中产生的不属于危险废物的半固态或固态物质；
> （五）环保共性产业园，是指将同一产业或同一地区企业生产加工或设计等的某一个或某几个特定产污环节聚集，或提供集中式环境污染治理设施配套服务，实现集中生产、集中设计、集中治污、集中供热等，同时配套产业链上下游企业，形成产业聚集发展的产业生态圈；
> （六）重点场所，是指重点单位的工业危险废物或者一般工业污泥贮存仓库、产生工业固体废物的重点环节设施处，以及收集、贮存、利用、处置工业固体废物单位的工业固体废物贮存仓库、产生和利用处置工业固体废物的重点环节设施、地磅处、出入厂处。

[第 32 条 · 第（一）（二）（三）项分类定义 · 查看 Lean 形式化](中山市工业固体废物污染环境防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）（二）（三）项分类定义。考虑工业生产产生的固体废物，依据危险废物名录或国家规定的鉴别结果区分工业危险废物与一般工业固体废物。 -/
def ordinaryIndustrialWaste (industrialSolid listed identifiedHazardous : Bool) : Bool :=
  industrialSolid && !(listed || identifiedHazardous)

theorem listedIndustrialWasteIsNotOrdinary (identifiedHazardous : Bool) :
    ordinaryIndustrialWaste true true identifiedHazardous = false := by cases identifiedHazardous <;> decide

example : ordinaryIndustrialWaste true false false = true := by decide
example : ordinaryIndustrialWaste true false true = false := by decide
```

</details>

### [中山市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88)

索引公布日 2020-08-10，施行日 2020-10-01。

> 第三十一条　清疏沟渠、下水道的，作业单位应当用容器装载清理物，当天运送至指定地点，作业完成应当将现场冲洗干净。

[第 31 条 · 沟渠和下水道清疏的作业要求 · 查看 Lean 形式化](中山市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沟渠和下水道清疏的作业要求。清理物须用容器装载并于当天运至指定地点，完工后须冲洗现场 -/
def dredgingRequirementsMet
    (loadedInContainer deliveredSameDay deliveredToDesignatedSite siteRinsed : Bool) : Prop :=
  loadedInContainer = true ∧ deliveredSameDay = true ∧
    deliveredToDesignatedSite = true ∧ siteRinsed = true

theorem dredgingRequiresSameDayDelivery (loaded sameDay designated rinsed : Bool)
    (h : dredgingRequirementsMet loaded sameDay designated rinsed) :
    sameDay = true ∧ designated = true :=
  ⟨h.2.1, h.2.2.1⟩

example : dredgingRequirementsMet true true true true := by
  unfold dredgingRequirementsMet
  decide
example : ¬ dredgingRequirementsMet true false true true := by
  unfold dredgingRequirementsMet
  decide
```

</details>

> 第四十二条　火炬开发区管理委员会、翠亨新区管理委员会比照镇人民政府、街道办事处的有关规定执行本条例。

[第 42 条 · 两处开发区或新区管理委员会 · 查看 Lean 形式化](中山市市容和环境卫生管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两处开发区或新区管理委员会。火炬开发区管理委员会和翠亨新区管理委员会比照镇人民政府、街道办事处的有关规定执行。 -/
inductive MunicipalBody where
  | torchDevelopmentZoneCommittee | cuihengNewAreaCommittee | other
  deriving DecidableEq

def mustApplyByAnalogy (body : MunicipalBody) (correspondingRule : Bool) : Bool :=
  match body with
  | .torchDevelopmentZoneCommittee | .cuihengNewAreaCommittee => correspondingRule
  | .other => false

theorem bothCommitteesApplyCorrespondingRules (correspondingRule : Bool)
    (h : correspondingRule = true) :
    mustApplyByAnalogy .torchDevelopmentZoneCommittee correspondingRule = true ∧
    mustApplyByAnalogy .cuihengNewAreaCommittee correspondingRule = true := by
  simp [mustApplyByAnalogy, h]

example : mustApplyByAnalogy .cuihengNewAreaCommittee true = true := by decide
example : mustApplyByAnalogy .torchDevelopmentZoneCommittee false = false := by decide
example : mustApplyByAnalogy .other true = false := by decide
```

</details>

### [中山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4)

索引公布日 2022-04-06，施行日 2022-05-01。

> 第三十九条　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：
> （一）违反本条例规定，拒不配合行政执法工作；
> （二）以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人；
> （三）违反本条例规定，情节严重、影响恶劣的其他情形。
> 对于前款规定的情形，有关行政执法部门可以依法通报行为人所在单位或者村民委员会、居民委员会。

[第 39 条 · 第二款通报权限的第一款第一项分支 · 查看 Lean 形式化](中山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款通报权限的第一款第一项分支。有关行政执法部门对违反本条例而拒不配合执法的情形，可以依法通报行为人所在单位或村民委员会、居民委员会 -/
inductive NoticeRecipient where
  | workplace
  | villageCommittee
  | residentsCommittee
  | other
  deriving DecidableEq

def noncooperationNoticeAllowed
    (ordinanceViolated refusedCooperation lawfulNotice : Bool) (recipient : NoticeRecipient) : Prop :=
  ordinanceViolated = true ∧ refusedCooperation = true ∧ lawfulNotice = true ∧
    (recipient = .workplace ∨ recipient = .villageCommittee ∨ recipient = .residentsCommittee)

theorem noncooperationNoticeRequiresViolation (v refused lawful : Bool) (r : NoticeRecipient)
    (h : noncooperationNoticeAllowed v refused lawful r) : v = true ∧ refused = true :=
  ⟨h.1, h.2.1⟩

example : noncooperationNoticeAllowed true true true .villageCommittee := by
  unfold noncooperationNoticeAllowed
  decide
example : ¬ noncooperationNoticeAllowed true true true .other := by
  unfold noncooperationNoticeAllowed
  decide
example : ¬ noncooperationNoticeAllowed true false true .workplace := by
  unfold noncooperationNoticeAllowed
  decide
```

</details>

### [中山市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3)

索引公布日 2025-04-11，施行日 2025-05-01。

> 第二十五条　火炬开发区管委会、翠亨新区管委会比照镇人民政府、街道办事处的有关规定执行本条例。

[第 25 条 · 两个管委会比照执行条例 · 查看 Lean 形式化](中山市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两个管委会比照执行条例。火炬开发区管委会、翠亨新区管委会比照镇政府和街道办事处的有关规定执行。 -/
def appliesByReference (authority : String) : Bool :=
  authority == "火炬开发区管委会" || authority == "翠亨新区管委会"

theorem cuihengCommitteeAppliesByReference :
    appliesByReference "翠亨新区管委会" = true := by decide

example : appliesByReference "火炬开发区管委会" = true := by decide
example : appliesByReference "市人民政府" = false := by decide
```

</details>

### [中山市电力设施保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63)

索引公布日 2017-10-17，施行日 2018-01-01。

> 第四条　市电力主管部门负责本市辖区内电力设施保护工作的统筹、协调和监督，依法查处危害电力设施安全的违法行为，指导、监督电力企业、有关单位及个人做好电力设施保护工作，确保电力安全有序供应。
> 市电力主管部门可以组织有关单位协助开展电力设施保护工作，或者委托符合法定条件的单位实施行政执法，并对其执法工作进行监督和指导。
> 市公安、城管执法、发展改革、城乡规划、国土、建设、公路、农业、林业、海事、航道等部门应按照各自的职能分工，在其职责范围内做好电力设施保护和安全管理的相关工作。

[第 4 条 · 行政执法委托的受托单位资格 · 查看 Lean 形式化](中山市电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法委托的受托单位资格。市电力主管部门可以委托符合法定条件的单位实施行政执法，并对执法工作进行监督和指导。模型记录受托单位资格与监督指导。 -/
def delegatedPowerEnforcementCheck (eligible supervised guided : Bool) : Bool :=
  eligible && supervised && guided

theorem oversightDoesNotReplaceEligibility (supervised guided : Bool) :
    delegatedPowerEnforcementCheck false supervised guided = false := by cases supervised <;> cases guided <;> decide

example : delegatedPowerEnforcementCheck true true true = true := by decide
example : delegatedPowerEnforcementCheck true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中山市中山特色菜产业发展促进条例](原文/中山市中山特色菜产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](中山市中山特色菜产业发展促进条例.lean#L11) · [4](中山市中山特色菜产业发展促进条例.lean#L33) · [第 5 条 · 义务](行为规范001.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L55) · [第 8 条 · 义务](行为规范001.lean#L59) · [第 9 条 · 义务](行为规范001.lean#L63) · [第 10 条 · 义务](行为规范001.lean#L67) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L75) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L83) · [第 17 条 · 义务](行为规范001.lean#L87) · [第 18 条 · 支持事项](条文补录1501.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L91) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L99) · [第 26 条 · 义务](行为规范001.lean#L103) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [29](施行日期.lean#L1) |
| [中山市人才发展促进条例](原文/中山市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0) | 57 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L110) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L114) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L118) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L126) · [第 14 条 · 义务](行为规范001.lean#L130) · [第 15 条 · 义务](行为规范001.lean#L134) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L138) · [19](中山市人才发展促进条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L142) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L146) · [第 23 条 · 义务](行为规范001.lean#L150) · [第 24 条 · 义务](行为规范001.lean#L154) · [第 25 条 · 义务](行为规范001.lean#L158) · [第 26 条 · 可选办理方式](条文补录3101.lean#L12) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [28](中山市人才发展促进条例.lean#L25) · [第 29 条 · 主体许可行为](条文补录901.lean#L12) · [第 30 条 · 促进职责核对](条文补录2801.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L162) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 33 条 · 义务](行为规范001.lean#L166) · [第 34 条 · 义务](行为规范001.lean#L170) · [第 35 条 · 主体许可行为](条文补录901.lean#L25) · [第 36 条 · 制定编制主体](条文补录2201.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L174) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 可选办理方式](条文补录3101.lean#L26) · [第 41 条 · 可选行为记录](条文补录9901.lean#L12) · [第 42 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 43 条 · 可选办理方式](条文补录3101.lean#L40) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 义务](行为规范001.lean#L178) · [第 46 条 · 义务](行为规范001.lean#L182) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 48 条 · 支持职责核对](条文补录2801.lean#L26) · [第 49 条 · 义务](行为规范001.lean#L186) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 52 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 53 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 54 条 · 义务](行为规范001.lean#L190) · [第 55 条 · 义务](行为规范001.lean#L194) · [第 56 条 · 如实提供](条文补录1201.lean#L13) · [第 57 条 · 何时开始施行](条文补录001.lean#L14) |
| [中山市优化营商环境条例](原文/中山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L201) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L205) · [第 6 条 · 义务](行为规范001.lean#L209) · [第 7 条 · 适用语境与选择办理](条文补录14403.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L213) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L217) · [第 11 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L221) · [第 13 条 · 义务](行为规范001.lean#L225) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [15](中山市优化营商环境条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L229) · [第 17 条 · 义务](行为规范001.lean#L233) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L237) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L241) · [第 22 条 · 义务](行为规范001.lean#L245) · [第 23 条 · 义务](行为规范001.lean#L249) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 25 条 · 周期办理](条文补录1201.lean#L26) · [第 26 条 · 并列义务](条文补录401.lean#L15) · [第 27 条 · 义务](行为规范001.lean#L253) · [第 28 条 · 义务](行为规范001.lean#L257) · [第 29 条 · 义务](行为规范001.lean#L261) · [第 30 条 · 义务](行为规范001.lean#L265) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 32 条 · 并列两项任务](条文补录1101.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L269) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L273) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 义务](行为规范001.lean#L277) · [第 38 条 · 支持职责核对](条文补录2801.lean#L52) · [第 39 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 40 条 · 义务与禁止](条文补录601.lean#L14) · [第 41 条 · 并列两项任务](条文补录1101.lean#L65) · [42](中山市优化营商环境条例.lean#L65) · [第 43 条 · 义务](行为规范001.lean#L281) · [第 44 条 · 义务](行为规范001.lean#L285) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 46 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 48 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 49 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 50 条 · 义务](行为规范001.lean#L289) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [52](中山市优化营商环境条例.lean#L31) · [第 53 条 · 数量下限](条文补录101.lean#L13) · [第 54 条 · 分句条件义务](条文补录601.lean#L27) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 56 条 · 法律法规转致](条文补录1001.lean#L13) · [第 57 条 · 何时开始施行](条文补录001.lean#L27) |
| [中山市供水用水条例](原文/中山市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L296) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 禁止行为](条文补录001.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L300) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [22](中山市供水用水条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L304) · [第 24 条 · 义务](行为规范001.lean#L308) · [第 25 条 · 义务](行为规范001.lean#L312) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 协助职责核对](条文补录2801.lean#L65) · [第 28 条 · 义务](行为规范001.lean#L316) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 工作日数余量](条文补录001.lean#L58) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 32 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 33 条 · 工作日数余量](条文补录001.lean#L72) · [第 34 条 · 条件义务](条文补录401.lean#L54) · [第 35 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 36 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 37 条 · 义务](行为规范001.lean#L320) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 39 条 · 罚款区间](条文补录001.lean#L86) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 任一情形](条文补录001.lean#L100) · [第 42 条 · 任一情形](条文补录001.lean#L115) · [第 43 条 · 罚款区间](条文补录001.lean#L131) · [第 44 条 · 罚款区间](条文补录001.lean#L145) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L14) |
| [中山市停车场条例](原文/中山市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](中山市停车场条例.lean#L70) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L327) · [第 7 条 · 义务](行为规范001.lean#L331) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [9](中山市停车场条例.lean#L11) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 主体许可行为](条文补录901.lean#L51) · [第 15 条 · 数量下限](条文补录101.lean#L24) · [第 16 条 · 可选行为记录](条文补录9901.lean#L31) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 20 条 · 任一情形](条文补录001.lean#L158) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 22 条 · 会同办理](条文补录1201.lean#L39) · [第 23 条 · 主体许可行为](条文补录901.lean#L64) · [第 24 条 · 期限余量](数值规则.lean#L24) · [第 25 条 · 数量下限](条文补录101.lean#L36) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 27 条 · 条件禁止](条文补录401.lean#L67) · [28](中山市停车场条例.lean#L88) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 分项义务](条文补录301.lean#L68) · [第 31 条 · 分项义务](条文补录301.lean#L88) · [第 32 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 33 条 · 条件许可行为](条文补录901.lean#L77) · [34](中山市停车场条例.lean#L35) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L176) · [第 37 条 · 罚款区间](条文补录001.lean#L189) · [第 38 条 · 罚款区间](条文补录001.lean#L204) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 40 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 42 条 · 何时开始施行](条文补录27401.lean#L14) |
| [中山市制定地方性法规条例](原文/中山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 会同职责核对](条文补录2801.lean#L91) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L338) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 职责分工事项](条文补录801.lean#L86) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L342) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 17 条 · 按项核对地方立法事项](条文补录9301.lean#L80) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 21 条 · 并列行为核对](条文补录2301.lean#L54) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L104) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 30 条 · 过半数](条文补录101.lean#L53) · [第 31 条 · 按项核对地方立法事项](条文补录9301.lean#L97) · [第 32 条 · 条件许可行为](条文补录901.lean#L90) · [第 33 条 · 条件义务](条文补录401.lean#L93) · [第 34 条 · 并列行为核对](条文补录2301.lean#L68) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 36 条 · 阶段义务](条文补录501.lean#L67) · [第 37 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 39 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 42 条 · 条件义务](条文补录401.lean#L106) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 45 条 · 派员职责核对](条文补录2801.lean#L117) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [47](中山市制定地方性法规条例.lean#L13) · [第 48 条 · 报告报送要求](条文补录2401.lean#L11) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 51 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 52 条 · 过半数](条文补录101.lean#L66) · [第 53 条 · 可选决策程序](条文补录3101.lean#L138) · [第 54 条 · 可选办理方式](条文补录3101.lean#L152) · [第 55 条 · 可选决策程序](条文补录3101.lean#L166) · [第 56 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 57 条 · 日数余量](条文补录001.lean#L217) · [第 58 条 · 条件义务](条文补录401.lean#L119) · [第 59 条 · 日数余量](条文补录001.lean#L231) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 61 条 · 主体许可行为](条文补录901.lean#L103) · [第 62 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [63](中山市制定地方性法规条例.lean#L46) · [第 64 条 · 过半数](条文补录101.lean#L79) · [第 65 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 66 条 · 日数余量](条文补录001.lean#L244) · [第 67 条 · 条件义务](条文补录401.lean#L132) · [第 68 条 · 报告报送要求](条文补录2401.lean#L37) · [第 69 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 70 条 · 何时开始施行](条文补录14201.lean#L28) |
| [中山市前山河流域协同保护规定](原文/中山市前山河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16) | 20 | [1](中山市前山河流域协同保护规定.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L349) · [第 5 条 · 办理管理主体](条文补录2201.lean#L25) · [第 6 条 · 阶段义务](条文补录501.lean#L80) · [第 7 条 · 书面方式](条文补录1201.lean#L52) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L353) · [第 10 条 · 义务](行为规范001.lean#L357) · [第 11 条 · 义务](行为规范001.lean#L361) · [第 12 条 · 义务](行为规范001.lean#L365) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 义务](行为规范001.lean#L369) · [第 15 条 · 义务](行为规范001.lean#L373) · [第 16 条 · 及时办理](条文补录1201.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L377) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 20 条 · 何时开始施行](条文补录001.lean#L257) |
| [中山市固体废物污染防治区域协同规定](原文/中山市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L384) · [第 5 条 · 办理管理主体](条文补录2201.lean#L38) · [6](中山市固体废物污染防治区域协同规定.lean#L11) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L388) · [第 10 条 · 义务](行为规范001.lean#L392) · [第 11 条 · 义务](行为规范001.lean#L396) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 13 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 14 条 · 义务](行为规范001.lean#L400) · [第 15 条 · 义务](行为规范001.lean#L404) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L270) |
| [中山市工业固体废物污染环境防治条例](原文/中山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](中山市工业固体废物污染环境防治条例.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L411) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 制定文件](条文补录1601.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 可选办理方式](条文补录3101.lean#L180) · [第 8 条 · 制定文件](条文补录1601.lean#L64) · [第 9 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L415) · [第 12 条 · 工作日数余量](条文补录001.lean#L283) · [13](中山市工业固体废物污染环境防治条例.lean#L28) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 15 条 · 主体许可行为](条文补录901.lean#L116) · [16](中山市工业固体废物污染环境防治条例.lean#L49) · [第 17 条 · 立即办理](条文补录1201.lean#L78) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 19 条 · 办理管理主体](条文补录2201.lean#L51) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 主体许可行为](条文补录901.lean#L129) · [第 22 条 · 主体许可行为](条文补录901.lean#L142) · [第 23 条 · 主体许可行为](条文补录901.lean#L155) · [第 24 条 · 法律行政法规转致](条文补录1001.lean#L39) · [第 25 条 · 罚款区间](条文补录001.lean#L298) · [第 26 条 · 罚款区间](数值规则.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L311) · [第 28 条 · 罚款区间](条文补录001.lean#L324) · [第 29 条 · 罚款区间](条文补录001.lean#L337) · [第 30 条 · 罚款区间](条文补录001.lean#L350) · [第 31 条 · 主体许可行为](条文补录901.lean#L168) · [32](中山市工业固体废物污染环境防治条例.lean#L63) · [第 33 条 · 何时开始施行](条文补录14201.lean#L42) |
| [中山市市容和环境卫生管理条例](原文/中山市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L111) · [第 3 条 · 义务](行为规范001.lean#L422) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 6 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 10 条 · 决定审批主体](条文补录2201.lean#L64) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 15 条 · 规定要求核对](条文补录1401.lean#L52) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L426) · [第 19 条 · 标准规范核对](条文补录1401.lean#L65) · [第 20 条 · 分项义务](条文补录301.lean#L127) · [第 21 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 23 条 · 日数余量](条文补录001.lean#L363) · [第 24 条 · 日数余量](条文补录001.lean#L379) · [第 25 条 · 数量下限](条文补录101.lean#L93) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 禁止行为](条文补录001.lean#L398) · [31](中山市市容和环境卫生管理条例.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L418) · [第 33 条 · 罚款区间](条文补录001.lean#L431) · [第 34 条 · 罚款区间](条文补录001.lean#L444) · [第 35 条 · 罚款区间](数值规则.lean#L53) · [第 36 条 · 罚款区间](条文补录001.lean#L460) · [第 37 条 · 罚款区间](条文补录001.lean#L474) · [第 38 条 · 罚款区间](条文补录001.lean#L489) · [第 39 条 · 罚款区间](条文补录001.lean#L503) · [第 40 条 · 罚款区间](条文补录001.lean#L516) · [第 41 条 · 罚款区间](条文补录001.lean#L530) · [42](中山市市容和环境卫生管理条例.lean#L43) · [第 43 条 · 何时开始施行](条文补录14401.lean#L14) |
| [中山市文明行为促进条例](原文/中山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 村居委员会职责](条文补录701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 11 条 · 分项义务](条文补录301.lean#L187) · [第 12 条 · 分项义务](条文补录301.lean#L210) · [第 13 条 · 分项义务](条文补录301.lean#L233) · [第 14 条 · 分项义务](条文补录301.lean#L258) · [第 15 条 · 分项义务](条文补录301.lean#L281) · [第 16 条 · 分项义务](条文补录301.lean#L302) · [第 17 条 · 分项义务](条文补录301.lean#L322) · [第 18 条 · 分项义务](条文补录301.lean#L343) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 条件许可行为](条文补录901.lean#L194) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 28 条 · 义务](行为规范001.lean#L24) · [第 29 条 · 义务](行为规范001.lean#L28) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 31 条 · 义务](行为规范001.lean#L32) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 33 条 · 义务](行为规范001.lean#L36) · [第 34 条 · 鼓励事项](条文补录1501.lean#L82) · [第 35 条 · 义务](行为规范001.lean#L40) · [第 36 条 · 义务](行为规范001.lean#L44) · [第 37 条 · 条件许可行为](条文补录901.lean#L207) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [39](中山市文明行为促进条例.lean#L11) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 41 条 · 何时开始施行](条文补录27401.lean#L28) |
| [中山市海绵城市建设管理条例](原文/中山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L380) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L487) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L491) · [第 10 条 · 办理程度核对](条文补录2501.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L495) · [第 12 条 · 义务](行为规范001.lean#L499) · [第 13 条 · 义务与禁止](条文补录601.lean#L118) · [第 14 条 · 义务](行为规范001.lean#L503) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L507) · [第 18 条 · 义务](行为规范001.lean#L511) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 20 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 21 条 · 禁止](行为规范001.lean#L515) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 24 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [25](中山市海绵城市建设管理条例.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L628) |
| [中山市电力设施保护条例](原文/中山市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L397) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [4](中山市电力设施保护条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L522) · [第 6 条 · 义务](行为规范001.lean#L526) · [第 7 条 · 义务](行为规范001.lean#L530) · [第 8 条 · 分句条件义务](条文补录601.lean#L144) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 10 条 · 立即办理](条文补录1201.lean#L117) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 分项禁止](条文补录301.lean#L414) · [第 13 条 · 提前量](条文补录101.lean#L106) · [第 14 条 · 条件禁止](条文补录401.lean#L249) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 16 条 · 期限余量](数值规则.lean#L92) · [第 17 条 · 日数余量](条文补录001.lean#L641) · [第 18 条 · 义务](行为规范001.lean#L534) · [第 19 条 · 罚款区间](条文补录001.lean#L659) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 22 条 · 罚款区间](条文补录001.lean#L672) · [第 23 条 · 罚款区间](条文补录001.lean#L685) · [第 24 条 · 何时开始施行](条文补录001.lean#L698) |
| [中山市排水管理条例](原文/中山市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L433) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 义务](行为规范001.lean#L437) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 义务](行为规范001.lean#L441) · [第 12 条 · 规划方案核对](条文补录1401.lean#L78) · [第 13 条 · 义务](行为规范001.lean#L445) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 17 条 · 条件义务](条文补录401.lean#L158) · [第 18 条 · 条件义务](条文补录401.lean#L171) · [第 19 条 · 制定文件](条文补录1601.lean#L90) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 21 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 阶段义务](条文补录501.lean#L106) · [第 23 条 · 条件义务](条文补录401.lean#L184) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 并列时效核对](条文补录2301.lean#L82) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L197) · [第 28 条 · 制定编制主体](条文补录2201.lean#L77) · [第 29 条 · 主体许可行为](条文补录901.lean#L181) · [第 30 条 · 分项义务](条文补录301.lean#L148) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 32 条 · 并列三项任务](条文补录1101.lean#L104) · [第 33 条 · 义务](行为规范001.lean#L449) · [第 34 条 · 条件义务](条文补录401.lean#L210) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 37 条 · 罚款区间](数值规则.lean#L66) · [第 38 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [中山市水环境保护条例](原文/中山市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L364) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 12 条 · 条件禁止](条文补录401.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L456) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 分句条件禁止](条文补录601.lean#L105) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 明示途径核对](条文补录2701.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L460) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 鼓励事项](条文补录1501.lean#L96) · [第 22 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 23 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 24 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 25 条 · 义务](行为规范001.lean#L464) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 27 条 · 公告发布主体](条文补录2201.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L468) · [第 29 条 · 会同办理](条文补录1201.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L472) · [第 31 条 · 义务](行为规范001.lean#L476) · [第 32 条 · 并列行为核对](条文补录2301.lean#L96) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 34 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 37 条 · 义务](行为规范001.lean#L480) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L547) · [第 40 条 · 罚款区间](条文补录001.lean#L560) · [第 41 条 · 罚款区间](条文补录001.lean#L573) · [第 42 条 · 罚款区间](条文补录001.lean#L587) · [第 43 条 · 罚款区间](条文补录001.lean#L601) · [第 44 条 · 罚款区间](数值规则.lean#L79) · [第 45 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 46 条 · 责令事项核对](条文补录2601.lean#L26) · [第 47 条 · 罚款区间](条文补录001.lean#L615) · [第 48 条 · 何时开始施行](条文补录14201.lean#L70) |
| [中山市慈善万人行促进条例](原文/中山市慈善万人行促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f91e366203aa) | 待核 | [原文第 25 行](原文/中山市慈善万人行促进条例.md?plain=1#L25) · [节选 · 慈善万人行适用范围](条文节选.lean#L8) |
