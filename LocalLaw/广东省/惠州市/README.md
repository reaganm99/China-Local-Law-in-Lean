# 惠州市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 384 / 384 个可计条号，其中 372 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [惠州市供电设施管理和供电服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6)

索引公布日 2025-01-22，施行日 2025-04-01。

> 第八条　电力行政主管部门、发展改革、工业和信息化、自然资源、住房和城乡建设等部门与供电企业共享工程建设项目等信息。供电企业提前获取用电需求，前置开展电网管廊建设、网架完善、线路迁改、开关房（站）布点、临电及永电接入点配置等工作，提高核心区域和重要用户的相关线路、变电站建设标准，加快配电网改造和智慧升级，满足新型电力系统建设和分布式新能源接网需求。

[第 8 条 · 工程建设项目信息共享 · 查看 Lean 形式化](惠州市供电设施管理和供电服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程建设项目信息共享。电力行政等所列部门应与供电企业共享工程建设项目信息。 -/
def constructionProjectSharingRequired (isConstructionProjectInformation isListedDepartment : Bool) : Bool :=
  isConstructionProjectInformation && isListedDepartment

theorem constructionProjectSharingRequired_requires_isConstructionProjectInformation (isListedDepartment : Bool) : constructionProjectSharingRequired false isListedDepartment = false := rfl

example : constructionProjectSharingRequired true true = true := rfl
example : constructionProjectSharingRequired true false = false := rfl
```

</details>

> 第十三条　禁止破坏、擅自拆卸供电设施的器材、标志，或者损坏其建筑物、构筑物。
> 禁止实施下列危害架空电力线路设施或者可能危及其安全的行为：
> （一）擅自攀登架空电力线路的杆塔等设施，或者在其杆塔上架设线路、张贴广告、悬挂广告牌及其他物品；
> （二）在杆塔、拉线基础外缘的规定范围内取土、堆土、打桩、钻探、开挖或者倾倒酸、碱、盐及其他有害化学物质；
> （三）在架空电力线路导线两侧各三百米的区域内施放风筝、气球、孔明灯等空中飘浮物体或者进行未经依法批准的飞行、滑翔活动；
> （四）在架空电力线路保护区内烧窑、烧荒、烧田埂、烧稻草和燃放烟花爆竹等可能危及供电设施安全的野外用火；
> （五）在架空电力线路保护区内种植树木、竹子等高杆植物或者搭建棚屋、铁皮屋等建筑物、构筑物可能危及供电设施安全的；
> （六）在架空电力线路保护区内堆放谷物、草料、垃圾、矿渣、帆布、塑料薄膜以及其他易燃物、易爆物、易飘挂物或者使用钓竿、钓线等可能危及供电设施安全的物品；
> （七）法律、法规规定的其他行为。

[第 13 条 · 擅自拆卸供电设施标志 · 查看 Lean 形式化](惠州市供电设施管理和供电服务条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自拆卸供电设施标志。未经授权拆卸供电设施标志属于首款禁止行为。 -/
def signRemovalProhibited (isUnauthorized removesPowerFacilitySign : Bool) : Bool :=
  isUnauthorized && removesPowerFacilitySign

theorem signRemovalProhibited_requires_isUnauthorized (removesPowerFacilitySign : Bool) : signRemovalProhibited false removesPowerFacilitySign = false := rfl

example : signRemovalProhibited true true = true := rfl
example : signRemovalProhibited true false = false := rfl
```

</details>

> 第二十二条　供电企业和用户对供电设施、受电设施的运行维护管理范围按照产权归属确定，供用电合同另有约定的除外。产权归属不明并且双方无约定的，按照国家有关规定执行。
> 供电企业发现受电设施存在用电安全隐患的，应当书面通知或者指导用户采取有效措施消除隐患。用户应当按照国家有关规定消除隐患。用户拒不消除隐患，严重威胁电力系统安全运行或者人身安全的，供电企业可以依法对该用户中止供电。隐患消除后，供电企业应当及时恢复供电。
> 专用变压器用户、住宅小区以及户外公共场所用电设备管理人应当建立安全管理制度和操作规程，依法配备具有相应资质的电工。

[第 22 条 · 运行维护管理范围的国家规定兜底 · 查看 Lean 形式化](惠州市供电设施管理和供电服务条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运行维护管理范围的国家规定兜底。产权归属不明且双方无约定时，运行维护管理范围按国家有关规定执行。 -/
def usesNationalMaintenanceRules (ownershipUnknown noAgreement : Bool) : Bool :=
  ownershipUnknown && noAgreement

theorem usesNationalMaintenanceRules_requires_ownershipUnknown (noAgreement : Bool) : usesNationalMaintenanceRules false noAgreement = false := rfl

example : usesNationalMaintenanceRules true true = true := rfl
example : usesNationalMaintenanceRules true false = false := rfl
```

</details>

> 第二十七条　违反本条例第十九条第二款规定，商品交易市场、商业综合体、商业办公用房、产业园区等既有用户提高电价标准或者在电费中加收额外费用的，由市场监督管理部门给予警告，责令返还违法收取的费用，可以并处违法收取费用五倍以下的罚款。

[第 27 条 · 可并处罚款的最高额 · 查看 Lean 形式化](惠州市供电设施管理和供电服务条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可并处罚款的最高额。市场监督管理部门可并处违法收取费用五倍以下的罚款。 -/
def optionalFineWithinCap (unlawfullyCollected proposedFine : Nat) : Bool :=
  decide (proposedFine ≤ 5 * unlawfullyCollected)

theorem optionalFineCapped (unlawfullyCollected : Nat) :
    optionalFineWithinCap unlawfullyCollected (5 * unlawfullyCollected) = true := by
  simp [optionalFineWithinCap]

example : optionalFineWithinCap 1000 5000 = true := by decide
example : optionalFineWithinCap 1000 5001 = false := by decide
```

</details>

### [惠州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863)

索引公布日 2024-04-25，施行日 2024-10-01。

> 第八条　任何单位和个人有权劝阻或者通过12345政务服务便民热线、网络政务服务平台和养犬管理服务系统等途径报告或者投诉违反本条例的行为。
> 城乡管理和综合执法、公安、农业农村等部门应当依法处理报告或者投诉，并将处理情况及时告知报告人、投诉人。

[第 8 条 · 第二款，报告投诉的办理与反馈 · 查看 Lean 形式化](惠州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，报告投诉的办理与反馈。报告或投诉触发依法处理和及时告知义务。 -/
def ComplaintResponse (report complaint lawfulHandling timelyNotice : Prop) : Prop :=
  (report ∨ complaint) → lawfulHandling ∧ timelyNotice

theorem complaint_requires_handling_and_notice {r c h n : Prop}
    (rule : ComplaintResponse r c h n) (hc : c) : h ∧ n :=
  rule (Or.inr hc)

example : ComplaintResponse False True True True := by
  unfold ComplaintResponse
  decide

example : ¬ ComplaintResponse True False True False := by
  unfold ComplaintResponse
  decide
```

</details>

> 第九条　市城乡管理和综合执法部门建设具备养犬登记、信息公开、报告投诉、普法宣传、知识普及、信息记录等功能的养犬管理服务系统，提升养犬管理服务的智能化水平。
> 城乡管理和综合执法、公安、农业农村、市场监督管理等部门和乡镇人民政府、街道办事处应当通过养犬管理服务系统共享养犬登记、免疫、监管、行政处罚等信息。

[第 9 条 · 第一款，养犬管理服务系统功能 · 查看 Lean 形式化](惠州市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，养犬管理服务系统功能。系统应具备登记、公开、报告投诉、普法宣传、知识普及和信息记录功能。 -/
def ServiceSystemFunctions (registration disclosure complaints legalOutreach
    education records : Prop) : Prop :=
  registration ∧ disclosure ∧ complaints ∧ legalOutreach ∧ education ∧ records

theorem service_system_has_channel_and_disclosure {r d c l e i : Prop}
    (h : ServiceSystemFunctions r d c l e i) : c ∧ d :=
  ⟨h.2.2.1, h.2.1⟩

example : ServiceSystemFunctions True True True True True True := by
  unfold ServiceSystemFunctions
  decide

example : ¬ ServiceSystemFunctions True False True True True True := by
  unfold ServiceSystemFunctions
  decide
```

</details>

> 第二十二条　违反本条例第十条第二款规定，饲养犬只产生噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习的，由公安部门按照《中华人民共和国治安管理处罚法》的规定处理。
> 违反本条例第十条第三款规定，遗弃犬只的，由城乡管理和综合执法部门责令改正，处五百元以上一千元以下罚款。
> 违反本条例第十条第四款规定，虐待犬只的，由城乡管理和综合执法部门责令改正，处五百元以上一千元以下罚款。

[第 22 条 · 第二、三款，遗弃或虐待犬只的处理 · 查看 Lean 形式化](惠州市养犬管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款，遗弃或虐待犬只的处理。对应违法触发改正命令和五百元至一千元的罚款，含两端。 -/
def DogTreatmentPenalty (abandoned abused correctionOrdered : Prop) (fine : Nat) : Prop :=
  (abandoned ∨ abused) → correctionOrdered ∧ 500 ≤ fine ∧ fine ≤ 1000

theorem abandonment_fine_within_bounds {a b c : Prop} {fine : Nat}
    (rule : DogTreatmentPenalty a b c fine) (ha : a) : 500 ≤ fine ∧ fine ≤ 1000 :=
  (rule (Or.inl ha)).2

example : DogTreatmentPenalty True False True 500 := by
  unfold DogTreatmentPenalty
  decide

example : ¬ DogTreatmentPenalty False True True 1001 := by
  unfold DogTreatmentPenalty
  decide
```

</details>

### [惠州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b)

按索引 2024-08-12 公布版本，2024-08-12 施行。

> 第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](惠州市制定地方性法规条例.lean#L13)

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

### [惠州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第七条　建（构）筑物拆除施工时，除应当符合本条例第五条第二、三、六、七、八、九项的规定外，施工单位还应当在作业过程中采取洒水、喷雾等防尘措施，洒水、喷雾可能危及施工安全的除外。轻度以上污染天气预警期间，中心城区范围内停止房屋拆除、爆破作业。

[第 7 条 · 第一句，拆除施工的防尘措施 · 查看 Lean 形式化](惠州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句，拆除施工的防尘措施。抽象第五条指定各项为前置要求，对作业防尘义务保留危及施工安全的例外。 -/
def DemolitionDustControl (specifiedRequirements safetyRisk dustControl : Prop) : Prop :=
  specifiedRequirements ∧ (¬ safetyRisk → dustControl)

theorem dust_safety_exception_preserves_other_requirements {r s d : Prop}
    (h : DemolitionDustControl r s d) : r :=
  h.1

example : DemolitionDustControl True True False := by
  unfold DemolitionDustControl
  decide

example : ¬ DemolitionDustControl True False False := by
  unfold DemolitionDustControl
  decide
```

</details>

> 第八条　运输砂石、渣土、垃圾、土方、煤炭、灰浆等散装、流体物料的车辆应当密闭运输或者采取其他有效措施防止物料遗撒造成扬尘污染，配备接入本地网络监测系统的卫星定位装置，并按照规定的路线、区域和通行时间行驶。

[第 8 条 · 散装及流体物料运输车辆的通行要求 · 查看 Lean 形式化](惠州市扬尘污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装及流体物料运输车辆的通行要求。密闭或其他有效防遗撒措施任选其一，规定路线、区域和通行时间须同时满足。 -/
def MaterialTransportCompliance (sealed otherEffective route area travelTime : Prop) : Prop :=
  (sealed ∨ otherEffective) ∧ route ∧ area ∧ travelTime

theorem alternative_containment_preserves_time_requirement {s e r a t : Prop}
    (h : MaterialTransportCompliance s e r a t) : t :=
  h.2.2.2

example : MaterialTransportCompliance False True True True True := by
  unfold MaterialTransportCompliance
  decide

example : ¬ MaterialTransportCompliance True False True True False := by
  unfold MaterialTransportCompliance
  decide
```

</details>

> 第十条　道路保洁推行高压清洗、洗扫一体等机械化低尘清扫作业方式；在干燥气候及污染天气等条件下，应当增加洒水、喷雾次数。

[第 10 条 · 特殊天气下道路保洁措施 · 查看 Lean 形式化](惠州市扬尘污染防治条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊天气下道路保洁措施。干燥气候或污染天气触发增加洒水和喷雾次数的要求。 -/
def RoadDustCleaning (dry polluted moreWatering moreMisting : Prop) : Prop :=
  (dry ∨ polluted) → moreWatering ∧ moreMisting

theorem pollution_weather_requires_more_spraying {d p w m : Prop}
    (rule : RoadDustCleaning d p w m) (hp : p) : w ∧ m :=
  rule (Or.inr hp)

example : RoadDustCleaning False True True True := by
  unfold RoadDustCleaning
  decide

example : ¬ RoadDustCleaning True False True False := by
  unfold RoadDustCleaning
  decide
```

</details>

> 第二十二条　违反本条例规定，建设工程施工、建（构）筑物拆除、易产生扬尘污染的企业、贮存易产生扬尘的物料以及物料堆场未按照要求采取扬尘污染防治措施，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。

[第 22 条 · 扬尘违法按日连续处罚的条件、首日和基准 · 查看 Lean 形式化](惠州市扬尘污染防治条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘违法按日连续处罚的条件、首日和基准。抽象列明的扬尘违法行为，核查已罚款、已责令改正和拒不改正，首日为责令改正次日，每日按原罚款额。 -/
def DailyDustPenalty (coveredViolation previouslyFined ordered refused : Prop)
    (orderDay firstDay originalFine dailyFine : Nat) : Prop :=
  coveredViolation ∧ previouslyFined ∧ ordered ∧ refused ∧
    firstDay = orderDay + 1 ∧ dailyFine = originalFine

theorem daily_penalty_start_and_amount {v f o r : Prop} {day start original daily : Nat}
    (h : DailyDustPenalty v f o r day start original daily) :
    start = day + 1 ∧ daily = original :=
  h.2.2.2.2

example : DailyDustPenalty True True True True 4 5 800 800 := by
  unfold DailyDustPenalty
  decide

example : ¬ DailyDustPenalty True True True True 4 4 800 800 := by
  unfold DailyDustPenalty
  decide
```

</details>

### [惠州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61)

索引公布日 2022-10-12，施行日 2022-10-20。

> 第三条　文明行为促进工作应当与惠州经济社会发展相适应、与“惠民之州”城市形象相契合，坚持法治和德治相结合、治理和倡导相结合、自律和他律相结合，构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制，推动城市文明共建、共治、共享。

[第 3 条 · 文明行为促进工作机制 · 查看 Lean 形式化](惠州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作机制。分别检查统一领导、组织实施、部门履责和社会参与。 -/
def CoordinationMechanism (party government departments society : Prop) : Prop :=
  party ∧ government ∧ departments ∧ society

theorem coordination_mechanism_of_roles {p g d s : Prop}
    (hp : p) (hg : g) (hd : d) (hs : s) : CoordinationMechanism p g d s :=
  ⟨hp, hg, hd, hs⟩

example : CoordinationMechanism True True True True := by
  unfold CoordinationMechanism
  decide

example : ¬ CoordinationMechanism True True True False := by
  unfold CoordinationMechanism
  decide
```

</details>

> 第十六条　在行政执法和公共服务方面，自觉遵守下列文明行为规范：
> （一）行政执法部门制定文明执法规范，加强执法人员培训和管理，提升执法人员文明执法能力和水平；行政执法人员工作时间着装规范、仪容整洁、言行文明，执法时主动出示证件，杜绝暴力执法；
> （二）政务服务单位制定文明服务规范，公开服务承诺，公示办事流程和指南，推广网上预约、网上办理等信息化、大数据技术应用，为老年人、残障人士等特殊群体提供便利服务，建立高效的政务服务和投诉处理机制；
> （三）供水、供电、供气、金融、通信、交通、旅游、物业、网络电商交易平台等经营者和从业人员遵守行业规范，文明服务，诚信履约，保障消费者合法权益；
> （四）其他行政执法和公共服务文明行为规范。

[第 16 条 · 第一项行政执法部门职责、第二项政务服务单位及第三项经营者和从业人员文明服务义务 · 查看 Lean 形式化](惠州市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项行政执法部门职责、第二项政务服务单位及第三项经营者和从业人员文明服务义务。执法部门制定规范、加强培训管理并提升能力水平；政务服务单位承担规范制定、承诺及流程公开、信息化推广、便利服务及机制建设职责；所列行业经营者和从业人员须遵守行业规范、文明服务、诚信履约并保障消费者合法权益。 -/
def enforcementDepartmentStandards (standards training management capability : Bool) : Bool :=
  standards && training && management && capability

def publicServiceStandards (standards promises procedures digitalServices accessibility
    efficientServiceAndComplaintHandling : Bool) : Bool :=
  standards && promises && procedures && digitalServices && accessibility &&
    efficientServiceAndComplaintHandling

def industryServiceStandards (industryRules courteousService faithfulPerformance
    consumerProtection : Bool) : Bool :=
  industryRules && courteousService && faithfulPerformance && consumerProtection

theorem publicServiceRequiresPublishedProcedures
    (standards promises digitalServices accessibility mechanisms : Bool) :
    publicServiceStandards standards promises false digitalServices accessibility mechanisms =
      false := by
  cases standards <;> cases promises <;> rfl

example : enforcementDepartmentStandards true true true true = true := by decide
example : enforcementDepartmentStandards true false true true = false := by decide
example : publicServiceStandards true true true true true true = true := by decide
example : publicServiceStandards true true false true true true = false := by decide
example : industryServiceStandards true true true true = true := by decide
example : industryServiceStandards true true true false = false := by decide
```

</details>

### [惠州市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0)

索引公布日 2025-12-16，施行日 2026-03-01。

> 第十五条　发布暴雨黄色预警信号时，预警范围内的区域进入暴雨灾害戒备状态，并采取如下措施：
> （一）有暴雨灾害防御任务的部门和单位，乡镇人民政府、街道办事处，应当关注暴雨发展变化情况，协同做好排水防涝、隐患排查等防御准备工作。
> （二）托育机构、幼儿园、特殊教育学校、中小学校、中等职业学校以及校外培训机构，应当关注暴雨发展变化情况，采取适当措施，保障幼儿和学生安全。

[第 15 条 · 黄色预警发布后，范围内教育及托育机构的响应 · 查看 Lean 形式化](惠州市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄色预警发布后，范围内教育及托育机构的响应。以已发布黄色预警、位于预警范围内且属于所列机构为触发条件，须关注暴雨变化并采取适当保护措施。 -/
def YellowWarningInstitutionResponse (issued inside listed monitor protect : Prop) : Prop :=
  (issued ∧ inside ∧ listed) → monitor ∧ protect

theorem yellow_warning_requires_institution_response {i a l m p : Prop}
    (rule : YellowWarningInstitutionResponse i a l m p)
    (hi : i) (ha : a) (hl : l) : m ∧ p :=
  rule ⟨hi, ha, hl⟩

example : YellowWarningInstitutionResponse True False True False False := by
  unfold YellowWarningInstitutionResponse
  decide

example : ¬ YellowWarningInstitutionResponse True True True True False := by
  unfold YellowWarningInstitutionResponse
  decide
```

</details>

> 第二十二条　本条例自2026年3月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [惠州市罗浮山风景名胜区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1)

索引公布日 2018-04-09，施行日 2018-05-01。

> 第四条　罗浮山风景名胜区管理机构负责风景名胜区的保护、利用和统一管理工作，履行下列职责：
> （一）宣传贯彻有关法律、法规和政策；
> （二）组织实施风景名胜区规划；
> （三）保护风景名胜资源及其生态环境，组织合理开发利用风景名胜资源；
> （四）建设、维护和管理风景名胜区基础设施和公共服务设施，改善游览服务条件；
> （五）管理或者协同有关主管部门监督管理风景名胜区内的开发建设、环境保护、林业林政、园林绿化、环境卫生、文物和水资源保护、安全生产、交通、旅游、民族宗教事务、食品药品安全等工作;
> （六）向市人民政府和博罗县人民政府提交风景名胜区规划实施和资源保护等情况的年度报告；
> （七）法律、法规规定的和市人民政府、博罗县人民政府依法赋予的其他职责。
> 罗浮山风景名胜区内的单位和个人，应当服从风景名胜区管理机构对风景名胜区的统一管理。

[第 4 条 · 第六项年度报告的提交对象 · 查看 Lean 形式化](惠州市罗浮山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项年度报告的提交对象。管理机构向市人民政府和博罗县人民政府提交年度报告。 -/
def annualReportSubmitted (cityReceived countyReceived : Bool) : Bool :=
  cityReceived && countyReceived

theorem annualReportSubmitted_requires_cityReceived (countyReceived : Bool) : annualReportSubmitted false countyReceived = false := rfl

example : annualReportSubmitted true true = true := rfl
example : annualReportSubmitted true false = false := rfl
```

</details>

> 第八条　罗浮山风景名胜区总体规划应当彰显罗浮山作为岭南名山、道教圣地、天然氧吧和养生胜地的特性，突出奇峰、古观、瀑布、飞云、洞天特色，体现罗浮山集风景审美价值、历史文化价值、保健养生价值和生物多样性保护价值于一山的内涵。

[第 8 条 · 总体规划的价值展示要求中的两项 · 查看 Lean 形式化](惠州市罗浮山风景名胜区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总体规划的价值展示要求中的两项。总体规划须同时体现风景审美价值及历史文化价值。 -/
def planReflectsScenicAndCulturalValue (scenicValueReflected culturalValueReflected : Bool) : Bool :=
  scenicValueReflected && culturalValueReflected

theorem planReflectsScenicAndCulturalValue_requires_scenicValueReflected (culturalValueReflected : Bool) : planReflectsScenicAndCulturalValue false culturalValueReflected = false := rfl

example : planReflectsScenicAndCulturalValue true true = true := rfl
example : planReflectsScenicAndCulturalValue true false = false := rfl
```

</details>

> 第十六条　博罗县人民政府应当建立风景名胜资源保护名录，将下列保护对象纳入保护名录，建立保护档案，制定保护措施，并向社会公布：
> （一）飞云顶、玉女峰、双髻峰、飞龙泉、水帘洞、黄龙瀑布、双石楼等自然景观；
> （二）冲虚古观、九天观、酥醪观、摩崖石刻、稚川丹灶、洗药池等文物古迹；
> （三）东江纵队司令部旧址等革命遗址遗迹；
> （四）罗汉松、土沉香、金桂、人面子等古树名木；
> （五）云豹、蟒蛇、白鹇、大灵猫、小灵猫等野生动物；
> （六）金毛狗、桫椤、水蕨、苏铁、水松、罗浮路蕨、罗浮瓶蕨、罗浮山麟盖蕨等濒危植物、国家重点保护植物、罗浮山特有植物；
> （七）巴戟天、沉香、何首乌、甜茶、走马胎、五指毛桃、两面针、过江龙、七叶一枝花、金钥匙等野生中草药植物；
> （八）法律、法规规定的和市人民政府、博罗县人民政府确定的其他保护对象。
> 属于历史文化名城保护对象的罗浮山风景名胜资源，应当同时纳入市人民政府建立的历史文化名城信息管理系统。

[第 16 条 · 历史文化名城保护对象的信息登记 · 查看 Lean 形式化](惠州市罗浮山风景名胜区条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城保护对象的信息登记。罗浮山风景名胜资源属于历史文化名城保护对象的，还应纳入市人民政府建立的相关信息管理系统。 -/
def requiresCityHeritageRegistration (isScenicResource isHistoricCityProtectedObject : Bool) : Bool :=
  isScenicResource && isHistoricCityProtectedObject

theorem requiresCityHeritageRegistration_requires_isScenicResource (isHistoricCityProtectedObject : Bool) : requiresCityHeritageRegistration false isHistoricCityProtectedObject = false := rfl

example : requiresCityHeritageRegistration true true = true := rfl
example : requiresCityHeritageRegistration true false = false := rfl
```

</details>

> 第十八条　禁止在罗浮山风景名胜区内从事下列活动：
> （一）开山、采石、开矿、开荒、挖砂、取土、围垦、填塘、修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）违反风景名胜区规划，在风景名胜区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物；
> （四）在景物、设施、林木上刻划、涂污；
> （五）乱扔垃圾；
> （六）在森林防火区和风景名胜区管理机构划定的禁火区内燃香、野炊、燃放孔明灯、烧纸、点烛、吸烟；
> （七）攀折林木花草；
> （八）打猎、捕捉野生动物；
> （九）放生、引种干扰当地居民正常生产生活、危害他人生命财产安全或者危害生态系统的动、植物；
> （十）向水体排放、倾倒未经处理或者处理后未达标的污水和其他污染物；
> （十一）占道和在主要景点摆卖，擅自设置和张贴广告；
> （十二）法律、法规禁止的其他行为。

[第 18 条 · 第五项乱扔垃圾禁令 · 查看 Lean 形式化](惠州市罗浮山风景名胜区条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项乱扔垃圾禁令。在罗浮山风景名胜区内禁止乱扔垃圾。 -/
def litteringProhibited (inScenicArea isLittering : Bool) : Bool :=
  inScenicArea && isLittering

theorem litteringProhibited_requires_inScenicArea (isLittering : Bool) : litteringProhibited false isLittering = false := rfl

example : litteringProhibited true true = true := rfl
example : litteringProhibited true false = false := rfl
```

</details>

### [惠州市西枝江水系水质保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8)

索引公布日 2026-10-09，施行日 2026-10-09。

> 第四条　西枝江流域县级以上人民政府生态环境主管部门对本行政区域的水质保护工作实行统一监督管理。
> 发展改革、水利、林业、农业农村、自然资源、住房城乡建设、城乡管理、公用事业、卫生健康、公安、民政、市政园林、港务、海事等其他负有生态环境监督管理职责的部门在各自职责范围内，做好水质保护工作。

[第 4 条 · 统一监督管理的机关和地域 · 查看 Lean 形式化](惠州市西枝江水系水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一监督管理的机关和地域。西枝江流域县级以上人民政府生态环境主管部门统一监督管理本行政区域内水质保护工作。 -/
def isUnifiedWaterQualitySupervisor (withinOwnJurisdiction isCountyOrHigherEcologyDepartmentInBasin : Bool) : Bool :=
  withinOwnJurisdiction && isCountyOrHigherEcologyDepartmentInBasin

theorem isUnifiedWaterQualitySupervisor_requires_withinOwnJurisdiction (isCountyOrHigherEcologyDepartmentInBasin : Bool) : isUnifiedWaterQualitySupervisor false isCountyOrHigherEcologyDepartmentInBasin = false := rfl

example : isUnifiedWaterQualitySupervisor true true = true := rfl
example : isUnifiedWaterQualitySupervisor true false = false := rfl
```

</details>

> 第六条　建立西枝江流域生态保护补偿制度，促进生态环境保护与保障和改善民生、增强基本公共服务能力相协调。

[第 6 条 · 生态保护补偿制度的协调目标 · 查看 Lean 形式化](惠州市西枝江水系水质保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护补偿制度的协调目标。制度协调生态环境保护与民生保障改善及基本公共服务能力增强。 -/
def compensationAddressesSocialGoals (addressesLivelihoods addressesBasicPublicServices : Bool) : Bool :=
  addressesLivelihoods && addressesBasicPublicServices

theorem compensationAddressesSocialGoals_requires_addressesLivelihoods (addressesBasicPublicServices : Bool) : compensationAddressesSocialGoals false addressesBasicPublicServices = false := rfl

example : compensationAddressesSocialGoals true true = true := rfl
example : compensationAddressesSocialGoals true false = false := rfl
```

</details>

> 第十九条　禁止在西枝江流域使用高毒、高残留农药，各级人民政府及其农村农业等有关部门和机构应当指导农业生产者科学使用化肥、农药、农用薄膜和饲料添加剂，开展农作物病虫害绿色防控和统防统治。

[第 19 条 · 农业生产者的用肥指导 · 查看 Lean 形式化](惠州市西枝江水系水质保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业生产者的用肥指导。流域各级人民政府及农业等有关部门和机构应当指导农业生产者科学使用化肥。 -/
def requiresFertilizerUseGuidance (inBasin isGovernmentOrRelevantAgency : Bool) : Bool :=
  inBasin && isGovernmentOrRelevantAgency

theorem requiresFertilizerUseGuidance_requires_inBasin (isGovernmentOrRelevantAgency : Bool) : requiresFertilizerUseGuidance false isGovernmentOrRelevantAgency = false := rfl

example : requiresFertilizerUseGuidance true true = true := rfl
example : requiresFertilizerUseGuidance true false = false := rfl
```

</details>

> 第二十八条　违反本条例第二十条规定，有下列行为之一的，由县级以上人民政府生态环境主管部门按照以下规定处罚：
> （一）在禁养区建设畜禽养殖场的，责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
> （二）畜禽养殖场未配套建设污染防治设施或者污染防治设施未正常运行的，责令停止生产或者使用，处五万元以上十万元以下罚款。

[第 28 条 · 罚款共同区间 · 查看 Lean 形式化](惠州市西枝江水系水质保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款共同区间。两项规定在各自罚款条件成就时均适用五万元以上十万元以下的区间。 -/
def fineWithinRange (yuan : Nat) : Bool :=
  decide (50000 ≤ yuan ∧ yuan ≤ 100000)

theorem fineIncludesLowerBound : fineWithinRange 50000 = true := by decide

example : fineWithinRange 100000 = true := by decide
example : fineWithinRange 100001 = false := by decide
example : fineWithinRange 49999 = false := by decide
```

</details>

### [惠州市野外用火管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365)

索引公布日 2023-08-18，施行日 2023-10-01。

> 第五条　乡镇人民政府、街道办事处应当加强野外用火的日常监督管理，制定并落实本辖区野外用火管理措施，及时排查野外火灾隐患并落实整改。
> 乡镇人民政府、街道办事处应当指导、支持和帮助村民委员会、居民委员会开展群众性的防火工作。村民委员会、居民委员会应当组织制定防火安全公约，进行野外用火安全检查。

[第 5 条 · 对村民委员会、居民委员会的工作支持 · 查看 Lean 形式化](惠州市野外用火管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对村民委员会、居民委员会的工作支持。乡镇人民政府、街道办事处应当指导、支持和帮助相关委员会开展群众性防火工作。 -/
def requiresCommunityPreventionSupport (isVillageOrResidentsCommittee isTownshipOrSubdistrict : Bool) : Bool :=
  isVillageOrResidentsCommittee && isTownshipOrSubdistrict

theorem requiresCommunityPreventionSupport_requires_isVillageOrResidentsCommittee (isTownshipOrSubdistrict : Bool) : requiresCommunityPreventionSupport false isTownshipOrSubdistrict = false := rfl

example : requiresCommunityPreventionSupport true true = true := rfl
example : requiresCommunityPreventionSupport true false = false := rfl
```

</details>

> 第十一条　依照第十条规定开展野外用火的，用火单位或者个人应当指定专人负责，事先采取防火隔离措施，组织扑救人员，在三级以下森林火险和二级风以下天气条件用火；用火结束后，检查清理火场，确保火种彻底熄灭，严防失火。

[第 11 条 · 结束后的责任主体和检查清理义务 · 查看 Lean 形式化](惠州市野外用火管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 结束后的责任主体和检查清理义务。依第十条用火结束后，用火单位或个人应检查并清理火场。 -/
def postUseInspectionRequired (useFinished usedFireUnderArticleTen : Bool) : Bool :=
  useFinished && usedFireUnderArticleTen

theorem postUseInspectionRequired_requires_useFinished (usedFireUnderArticleTen : Bool) : postUseInspectionRequired false usedFireUnderArticleTen = false := rfl

example : postUseInspectionRequired true true = true := rfl
example : postUseInspectionRequired true false = false := rfl
```

</details>

### [惠州西湖风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a)

索引公布日 2019-10-30，施行日 2020-03-01。

> 第十三条　惠州西湖风景名胜区管理机构应当建立风景名胜资源保护名录，将下列保护对象纳入保护名录，会同有关主管部门建立保护档案，制定保护措施，并向社会公布：
> （一）泗洲塔、王朝云墓、陈炯明墓、丰湖书院匾联石刻、留丹亭、百花洲落霞古榭、拱北桥、飞鹅岭东征遗址、黄埔军校东征阵亡烈士纪念碑、东江人民革命烈士纪念碑、丰山抗日军事机要庋藏室、元妙观等文物古迹；
> （二）故乡园、三江园等纪念性景园；
> （三）菩提树、细叶榕、牛蹄豆、朴树、秋枫、木棉等古树名木；
> （四）白鹭、灰鹭等野生动物；
> （五）市人民政府确定的其他保护对象。

[第 13 条 · 保护对象名录及管理措施 · 查看 Lean 形式化](惠州西湖风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护对象名录及管理措施。列举的保护对象及市政府确定的其他对象应纳入名录，管理机构还须会同有关主管部门建立档案、制定措施并向社会公布。 -/
def protectionCatalogComplies (listed archived measures published : Bool) : Bool :=
  listed && archived && measures && published

theorem public_notice_required (listed archived measures : Bool) :
    protectionCatalogComplies listed archived measures false = false := by
  simp [protectionCatalogComplies]

example : protectionCatalogComplies true true true true = true := by decide
example : protectionCatalogComplies true true true false = false := by decide
```

</details>

> 第十四条　禁止在惠州西湖风景名胜区内从事下列活动：
> （一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）砍伐古树名木；
> （四）在禁火区内吸烟、生火、燃放孔明灯；
> （五）放生、游泳、垂钓、非法捕捞水生动植物；
> （六）在景物或者设施上刻划、涂污；
> （七）乱扔垃圾，攀折树、竹、花、草；
> （八）法律、法规禁止的其他行为。

[第 14 条 · 景区内乱扔垃圾及刻划涂污禁令 · 查看 Lean 形式化](惠州西湖风景名胜区保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内乱扔垃圾及刻划涂污禁令。风景名胜区内禁止乱扔垃圾，亦禁止在景物或者设施上刻划、涂污。 -/
def listedConductForbidden (inScenicArea littering markingOrStaining : Bool) : Bool :=
  inScenicArea && (littering || markingOrStaining)

theorem littering_in_area_forbidden (markingOrStaining : Bool) :
    listedConductForbidden true true markingOrStaining = true := by
  simp [listedConductForbidden]

example : listedConductForbidden true false true = true := by decide
example : listedConductForbidden false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [惠州市供电设施管理和供电服务条例](原文/惠州市供电设施管理和供电服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 周期办理](条文补录1201.lean#L13) · [第 6 条 · 规划方案核对](条文补录1401.lean#L13) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L12) · [8](惠州市供电设施管理和供电服务条例.lean#L11) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 12 条 · 标准规范核对](条文补录1401.lean#L26) · [13](惠州市供电设施管理和供电服务条例.lean#L24) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 义务](行为规范001.lean#L20) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L24) · [22](惠州市供电设施管理和供电服务条例.lean#L45) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 罚款区间](条文补录001.lean#L14) · [第 26 条 · 同版引款前件](条文补录10201.lean#L12) · [27](惠州市供电设施管理和供电服务条例.lean#L60) · [第 28 条 · 何时开始施行](条文补录001.lean#L27) |
| [惠州市养犬管理条例](原文/惠州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 明确事项核对](条文补录3001.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 组织开展活动](条文补录1701.lean#L12) · [8](惠州市养犬管理条例.lean#L11) · [9](惠州市养犬管理条例.lean#L32) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 工作日数余量](条文补录001.lean#L40) · [第 12 条 · 并列义务](条文补录401.lean#L28) · [第 13 条 · 日数余量](条文补录001.lean#L55) · [第 14 条 · 期限余量](数值规则.lean#L29) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 分项义务](条文补录301.lean#L30) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 工作日数余量](条文补录001.lean#L68) · [第 21 条 · 分项义务](条文补录301.lean#L55) · [22](惠州市养犬管理条例.lean#L54) · [第 23 条 · 罚款区间](条文补录001.lean#L86) · [第 24 条 · 罚款区间](条文补录001.lean#L99) · [第 25 条 · 罚款区间](条文补录001.lean#L112) · [第 26 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L125) · [第 28 条 · 罚款区间](条文补录001.lean#L139) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 列举情形之一](条文补录301.lean#L76) · [第 31 条 · 何时开始施行](条文补录001.lean#L152) |
| [惠州市制定地方性法规条例](原文/惠州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 条件义务](条文补录401.lean#L54) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 18 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 32 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 33 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L26) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [38](惠州市制定地方性法规条例.lean#L13) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 41 条 · 过半数](条文补录101.lean#L26) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 日数余量](条文补录001.lean#L165) · [第 44 条 · 条件义务](条文补录401.lean#L80) · [第 45 条 · 日数余量](条文补录001.lean#L179) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 48 条 · 日数余量](条文补录001.lean#L192) · [第 49 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 51 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 53 条 · 何时开始施行](条文补录14201.lean#L14) |
| [惠州市扬尘污染防治条例](原文/惠州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 村居委员会职责](条文补录701.lean#L66) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 6 条 · 清单义务适用](条文补录2001.lean#L27) · [7](惠州市扬尘污染防治条例.lean#L11) · [8](惠州市扬尘污染防治条例.lean#L31) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L53) · [10](惠州市扬尘污染防治条例.lean#L51) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 清单义务适用](条文补录2001.lean#L41) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L84) · [第 17 条 · 罚款区间](条文补录001.lean#L554) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 罚款区间](条文补录001.lean#L567) · [第 20 条 · 罚款区间](数值规则.lean#L70) · [第 21 条 · 罚款区间](条文补录001.lean#L580) · [22](惠州市扬尘污染防治条例.lean#L71) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 何时开始施行](条文补录14401.lean#L14) |
| [惠州市文明行为促进条例](原文/惠州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [3](惠州市文明行为促进条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 7 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 9 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [16](惠州市文明行为促进条例.lean#L41) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 18 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 21 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L593) |
| [惠州市暴雨灾害预警与响应条例](原文/惠州市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L151) · [第 3 条 · 层级职责核对](条文补录4701.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 编制文件](条文补录1601.lean#L12) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 9 条 · 各级职责](条文补录701.lean#L92) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 加强工作](条文补录1701.lean#L25) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [15](惠州市暴雨灾害预警与响应条例.lean#L11) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 17 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L52) · [22](施行日期.lean#L1) |
| [惠州市罗浮山风景名胜区条例](原文/惠州市罗浮山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 公告发布主体](条文补录2201.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L91) · [4](惠州市罗浮山风景名胜区条例.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 事前履责分支核对](条文补录3701.lean#L54) · [8](惠州市罗浮山风景名胜区条例.lean#L32) · [第 9 条 · 条件禁止](条文补录401.lean#L119) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L95) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L99) · [第 15 条 · 义务](行为规范001.lean#L103) · [16](惠州市罗浮山风景名胜区条例.lean#L45) · [第 17 条 · 义务](行为规范001.lean#L107) · [18](惠州市罗浮山风景名胜区条例.lean#L67) · [第 19 条 · 工作日数余量](条文补录001.lean#L606) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 加强工作](条文补录1701.lean#L38) · [第 23 条 · 组织职责核对](条文补录2801.lean#L39) · [第 24 条 · 并列两项任务](条文补录1101.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L115) · [第 26 条 · 义务](行为规范001.lean#L119) · [第 27 条 · 规定要求核对](条文补录1401.lean#L65) · [第 28 条 · 义务](行为规范001.lean#L123) · [第 29 条 · 义务](行为规范001.lean#L127) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 32 条 · 义务](行为规范001.lean#L131) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 35 条 · 罚款区间](数值规则.lean#L83) · [第 36 条 · 罚款区间](条文补录001.lean#L620) · [第 37 条 · 罚款区间](条文补录001.lean#L637) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 罚款区间](条文补录001.lean#L651) · [第 40 条 · 罚款区间](条文补录001.lean#L664) · [第 41 条 · 罚款区间](条文补录001.lean#L677) · [第 42 条 · 罚款区间](条文补录001.lean#L691) · [第 43 条 · 何时开始施行](条文补录001.lean#L704) |
| [惠州市西枝江水系水质保护条例](原文/惠州市西枝江水系水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L167) · [第 3 条 · 义务](行为规范001.lean#L138) · [4](惠州市西枝江水系水质保护条例.lean#L11) · [第 5 条 · 逐年办理](条文补录1201.lean#L52) · [6](惠州市西枝江水系水质保护条例.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L142) · [第 8 条 · 工作日数余量](条文补录001.lean#L717) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 义务](行为规范001.lean#L146) · [第 11 条 · 义务](行为规范001.lean#L150) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 13 条 · 工作日数余量](条文补录001.lean#L731) · [第 14 条 · 可选办理方式](条文补录3101.lean#L82) · [第 15 条 · 义务](行为规范001.lean#L154) · [第 16 条 · 义务](行为规范001.lean#L158) · [第 17 条 · 主体许可行为](条文补录901.lean#L38) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [19](惠州市西枝江水系水质保护条例.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L162) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 22 条 · 义务](行为规范001.lean#L166) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 25 条 · 罚款区间](条文补录001.lean#L745) · [第 26 条 · 罚款区间](数值规则.lean#L96) · [第 27 条 · 罚款区间](条文补录001.lean#L758) · [28](惠州市西枝江水系水质保护条例.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L771) · [第 30 条 · 罚款区间](条文补录001.lean#L784) · [第 31 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 32 条 · 何时开始施行](条文补录14201.lean#L59) |
| [惠州市野外用火管理条例](原文/惠州市野外用火管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365) | 16 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L183) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [5](惠州市野外用火管理条例.lean#L11) · [第 6 条 · 开展活动](条文补录1701.lean#L51) · [第 7 条 · 及时办理](条文补录1201.lean#L65) · [第 8 条 · 分项禁止](条文补录301.lean#L200) · [第 9 条 · 禁止行为](条文补录001.lean#L797) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L12) · [11](惠州市野外用火管理条例.lean#L25) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 13 条 · 罚款区间](条文补录001.lean#L813) · [第 14 条 · 罚款区间](条文补录001.lean#L826) · [第 15 条 · 罚款区间](数值规则.lean#L109) · [第 16 条 · 何时开始施行](条文补录001.lean#L840) |
| [惠州西湖风景名胜区保护条例](原文/惠州西湖风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L173) · [第 4 条 · 分项义务](条文补录301.lean#L223) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 报告报送要求](条文补录2401.lean#L37) · [第 9 条 · 并列原则核对](条文补录1401.lean#L78) · [第 10 条 · 规划方案核对](条文补录1401.lean#L91) · [第 11 条 · 数量上限](条文补录101.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L177) · [13](惠州西湖风景名胜区保护条例.lean#L11) · [14](惠州西湖风景名胜区保护条例.lean#L31) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L181) · [第 18 条 · 义务](行为规范001.lean#L185) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L189) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L193) · [第 23 条 · 义务](行为规范001.lean#L197) · [第 24 条 · 义务](行为规范001.lean#L201) · [第 25 条 · 义务](行为规范001.lean#L205) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 27 条 · 罚款区间](数值规则.lean#L122) · [第 28 条 · 罚款区间](条文补录001.lean#L853) · [第 29 条 · 罚款区间](条文补录001.lean#L866) · [第 30 条 · 罚款区间](条文补录001.lean#L879) · [第 31 条 · 罚款区间](条文补录001.lean#L893) · [第 32 条 · 罚款区间](条文补录001.lean#L906) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L919) |
| [惠州市历史文化名城保护条例](原文/惠州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L42) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L50) · [第 10 条 · 义务](行为规范001.lean#L54) · [第 11 条 · 公示公开要求](条文补录2401.lean#L24) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 13 条 · 数量上限](条文补录101.lean#L40) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L95) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L43) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L58) · [第 27 条 · 分句条件义务](条文补录601.lean#L40) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 普遍禁止](条文补录701.lean#L40) · [第 30 条 · 县级以上职责](条文补录701.lean#L53) · [第 31 条 · 义务](行为规范001.lean#L62) · [第 32 条 · 义务](行为规范001.lean#L66) · [第 33 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 任一情形](条文补录001.lean#L206) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L227) · [第 38 条 · 罚款区间](条文补录001.lean#L244) · [第 39 条 · 罚款区间](条文补录001.lean#L257) · [第 40 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 41 条 · 何时开始施行](条文补录14201.lean#L31) |
| [惠州市市容和环境卫生管理条例](原文/惠州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 适用范围的明文例外](条文补录11501.lean#L12) · [第 3 条 · 并列行为核对](条文补录2301.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 主体许可行为](条文补录901.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L73) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 罚款区间](条文补录001.lean#L270) · [第 11 条 · 罚款区间](条文补录001.lean#L287) · [第 12 条 · 罚款区间](条文补录001.lean#L300) · [第 13 条 · 罚款区间](条文补录001.lean#L315) · [第 14 条 · 罚款区间](条文补录001.lean#L330) · [第 15 条 · 罚款区间](条文补录001.lean#L345) · [第 16 条 · 罚款区间](条文补录001.lean#L358) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 罚款区间](条文补录001.lean#L372) · [第 19 条 · 罚款区间](条文补录001.lean#L385) · [第 20 条 · 罚款区间](条文补录001.lean#L398) · [第 21 条 · 罚款区间](条文补录001.lean#L412) · [第 22 条 · 罚款区间](条文补录001.lean#L426) · [第 23 条 · 罚款区间](条文补录001.lean#L441) · [第 24 条 · 罚款区间](条文补录001.lean#L455) · [第 25 条 · 罚款区间](条文补录001.lean#L468) · [第 26 条 · 罚款区间](条文补录001.lean#L481) · [第 27 条 · 罚款区间](条文补录001.lean#L500) · [第 28 条 · 罚款区间](条文补录001.lean#L513) · [第 29 条 · 罚款区间](条文补录001.lean#L526) · [第 30 条 · 罚款区间](数值规则.lean#L57) · [第 31 条 · 罚款区间](条文补录001.lean#L540) · [第 32 条 · 何时开始施行](条文补录14201.lean#L45) |
