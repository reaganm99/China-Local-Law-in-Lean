# 汉中市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 549 / 549 个可计条号，其中 536 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [汉中市住宅小区物业服务监督条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e)

索引公布日 2025-06-09，施行日 2025-09-01。

> 第四条　住宅小区物业服务监督遵循党建引领、政府主导、社会参与、尊重自治、协同治理、依法监管的原则。

[第 4 条 · 物业服务监督原则 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务监督原则。同时纳入党建引领、政府主导、社会参与、尊重自治、协同治理和依法监管 -/
def propertyOversightPrinciples (party government participation autonomy coordination lawful : Bool) : Bool :=
  party && government && participation && autonomy && coordination && lawful
theorem propertyOversightPrinciplesRejectsMissingLawful (party government participation autonomy coordination : Bool) :
    propertyOversightPrinciples party government participation autonomy coordination false = false := by
  simp [propertyOversightPrinciples]
example : propertyOversightPrinciples true true true true true true = true := by decide
example : propertyOversightPrinciples true true true true true false = false := by decide
```

</details>

> 第九条　市、县（区）人民政府有关部门应当按照各自职责，做好住宅小区物业服务区域内的相关监督管理工作：
> （一）发展和改革部门会同住房和城乡建设部门、市场监督管理部门负责实行政府指导价的物业服务收费政策的制定；
> （二）公安机关负责监督检查治安管理等相关工作；
> （三）应急管理部门负责消防和其他应急救援工作，消防救援机构负责具体实施；
> （四）卫生健康部门负责突发公共卫生事件的预防和应对处置；
> （五）自然资源部门负责对违反规划建筑的认定；
> （六）生态环境部门负责监督检查污染环境的行为，防治噪声污染、光污染等环境污染；
> （七）城市管理综合执法部门负责依法查处违规搭建，损坏绿地，任意涂写刻画、贴挂广告等影响城市市容环境的行为；
> （八）市场监督管理部门负责监督检查价格公示、违规收费、特种设备安全、市场计量等行为；
> （九）国防动员部门负责查处破坏、侵占人民防空工程设施的行为，监督检查使用单位履行人民防空工程设施维护管理责任；
> （十）水、电、气、暖、通信等公共服务监管部门负责做好相关监督检查工作；
> （十一）其他有关部门按照各自职责，做好物业服务区域内的相关监督管理工作。

[第 9 条 · 第一项政府指导价政策制定 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项政府指导价政策制定。发展改革部门会同住房城乡建设和市场监督管理部门制定政策 -/
def guidedChargePolicy (development housing market : Bool) : Bool :=
  development && housing && market
theorem guidedChargePolicyRejectsMissingMarket (development housing : Bool) :
    guidedChargePolicy development housing false = false := by
  simp [guidedChargePolicy]
example : guidedChargePolicy true true true = true := by decide
example : guidedChargePolicy true true false = false := by decide
```

</details>

> 第二十一条　物业服务人应当建立和保存与业主权益相关的下列物业服务档案和资料：
> （一）小区共有部分经营管理档案；
> （二）小区监控系统、电梯、水泵、消防设施等共有部分、共用设施设备档案及其管理、运行、维修、养护记录；
> （三）水箱清洗记录及水箱水质检测报告；
> （四）住宅装饰装修相关资料；
> （五）业主名册及联系方式；
> （六）签订的供水、供电、垃圾清运等书面协议；
> （七）物业服务活动中形成的与业主权益相关的其他资料。

[第 21 条 · 第三项水箱相关档案 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项水箱相关档案。物业服务人建立并保存水箱清洗记录及水质检测报告 -/
def waterTankRecords (cleaning qualityReport : Bool) : Bool :=
  cleaning && qualityReport
theorem waterTankRecordsRejectsMissingQualityreport (cleaning : Bool) :
    waterTankRecords cleaning false = false := by
  simp [waterTankRecords]
example : waterTankRecords true true = true := by decide
example : waterTankRecords true false = false := by decide
```

</details>

> 第二十九条　发生下列危及人身财产、房屋使用安全等紧急情况，需要立即对物业服务区域内共有部分、共用设施设备进行维修和更新、改造的，依照应急使用维修资金的有关规定办理。
> （一）电梯故障；
> （二）消防设施故障；
> （三）屋顶、外墙渗漏；
> （四）二次供水水泵运行中断；
> （五）排水设施堵塞、爆裂；
> （六）楼体外立面存在脱落危险；
> （七）其他危及人身财产、房屋使用安全的紧急情况。
> 维修资金应急使用办法由市人民政府另行规定。

[第 29 条 · 第三项紧急维修 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项紧急维修。共有屋顶或外墙渗漏且危及安全并须立即维修时依应急使用维修资金的规定办理 -/
def leakEmergencyFunding (commonRoofOrWallLeak safetyThreat immediateWork : Bool) : Bool :=
  commonRoofOrWallLeak && safetyThreat && immediateWork
theorem leakWithoutUrgency (commonRoofOrWallLeak safetyThreat : Bool) :
    leakEmergencyFunding commonRoofOrWallLeak safetyThreat false = false := by
  simp [leakEmergencyFunding]
example : leakEmergencyFunding true true true = true := by decide
example : leakEmergencyFunding true true false = false := by decide
```

</details>

> 第三十四条　物业管理区域内照明、景观、消防、安防、电梯等归属业主共有公共配套设施设备的用水、用电费用以及电梯维护保养和年检费用计入物业服务费成本，不得单独收取。

[第 34 条 · 共有电梯保养及年检费 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有电梯保养及年检费。列入物业服务费成本且不得单独收取 -/
inductive ElevatorCharge34 where
  | maintenance | annualInspection | unrelated
def elevatorCostTreatment : ElevatorCharge34 → Option (Bool × Bool)
  | .maintenance | .annualInspection => some (true, false)
  | .unrelated => none
theorem maintenanceIncluded : elevatorCostTreatment .maintenance = some (true, false) := rfl
example : elevatorCostTreatment .annualInspection = some (true, false) := rfl
example : elevatorCostTreatment .unrelated = none := rfl
```

</details>

> 第三十六条　物业服务费根据房屋的建筑面积按月计收，物业服务合同对计收时间另有约定的除外。
> （一）已办理不动产权属证书的房屋，按照权属证书记载的建筑面积计算；
> （二）已出售但尚未取得不动产权属证书的房屋，按买卖合同记载的建筑面积计算。不动产权属证书办理后，次月起按照不动产权属证书记载的建筑面积计算。
> 纳入物业管理范围已竣工但尚未出售，或者因建设单位原因未按时交付给物业买受人的房屋，物业服务费由建设单位全额交纳。符合交付条件的房屋，物业服务费从交付次日起由业主按月交纳。

[第 36 条 · 已出售房屋计费建筑面积 · 查看 Lean 形式化](汉中市住宅小区物业服务监督条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已出售房屋计费建筑面积。未取得证书按买卖合同记载面积，办理证书后次月起按证书记载面积 -/
def soldHomeBillingArea (contractArea : Nat) (certificate : Option (Nat × Nat))
    (billingMonth : Nat) : Nat :=
  match certificate with
  | none => contractArea
  | some (issuedMonth, recordedArea) =>
    if issuedMonth < billingMonth then recordedArea else contractArea
theorem certificateMonthUsesContract (contractArea recordedArea month : Nat) :
    soldHomeBillingArea contractArea (some (month, recordedArea)) month = contractArea := by
  simp [soldHomeBillingArea]
example : soldHomeBillingArea 96 (some (5, 94)) 6 = 94 := by decide
example : soldHomeBillingArea 96 (some (5, 94)) 5 = 96 := by decide
```

</details>

### [汉中市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed)

索引公布日 2021-08-02，施行日 2021-10-01。

> 第二十四条　发现狂犬病染疫犬只或者疑似染疫犬只，应当依照《中华人民共和国动物防疫法》的有关规定报告和控制。

[第 24 条 · 第二十四条报告义务及触发条件 · 查看 Lean 形式化](汉中市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条报告义务及触发条件。发现者发现属于外部已判定的染疫或疑似染疫类别的犬只，应依《中华人民共和国动物防疫法》有关规定报告。 -/
def article24ReportRequired (discovered confirmed suspected : Bool) : Bool :=
  discovered && (confirmed || suspected)

theorem article24_report_required_iff (discovered confirmed suspected : Bool) :
    article24ReportRequired discovered confirmed suspected = true ↔
      discovered = true ∧ (confirmed = true ∨ suspected = true) := by
  cases discovered <;> cases confirmed <;> cases suspected <;> decide

example : article24ReportRequired true true false = true := by decide
example : article24ReportRequired true false true = true := by decide
example : article24ReportRequired false true false = false := by decide
example : article24ReportRequired true false false = false := by decide
```

</details>

### [汉中市农村供水用水条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　本条例所称农村供水，是指向城市建成区以外的镇人民政府、街道办事处、村庄供应生活生产用水（不包括灌溉用水）的活动。
> 农村供水工程包括集中式供水工程和分散式供水工程。

[第 3 条 · 农村供水定义 · 查看 Lean 形式化](汉中市农村供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村供水定义。城市建成区以外向规定对象供应生活或生产用水，且排除灌溉用水。 -/
def ruralWaterSupply (outsideBuiltArea eligibleRecipient domesticOrProduction irrigation : Bool) : Bool :=
  outsideBuiltArea && eligibleRecipient && domesticOrProduction && !irrigation

theorem eligibleDomesticSupplyQualifies : ruralWaterSupply true true true false = true := by decide

example : ruralWaterSupply true true true false = true := eligibleDomesticSupplyQualifies
example : ruralWaterSupply true true true true = false := by decide
```

</details>

> 第九条　农村供水工程建设以政府投资为主，鼓励社会资本和受益群众投资、投劳、捐资建设农村供水工程。农村集中式供水工程入户设施，由用水户筹资建设、维护管理。

[第 9 条 · 集中供水工程入户设施 · 查看 Lean 形式化](汉中市农村供水用水条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中供水工程入户设施。农村集中式供水工程入户设施由用水户筹资建设、维护管理。 -/
def householdFacilityUserDuty (ruralCentralized householdFacility : Bool) : Bool :=
  ruralCentralized && householdFacility

theorem centralizedHouseholdFacilityUserDuty : householdFacilityUserDuty true true = true := by decide

example : householdFacilityUserDuty true true = true := centralizedHouseholdFacilityUserDuty
example : householdFacilityUserDuty true false = false := by decide
```

</details>

> 第十七条　市、县（区）人民政府水行政主管部门应当按照国家和省、市有关规定，划定农村供水工程保护范围。
> 在农村供水工程保护范围内，禁止下列活动：
> （一）修建建筑物、构筑物；
> （二）开沟挖渠、挖沙取土、采石、爆破；
> （三）打桩、顶进作业；
> （四）其他影响供水工程运行和危害供水工程安全的活动。

[第 17 条 · 保护范围划定职责 · 查看 Lean 形式化](汉中市农村供水用水条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围划定职责。市、县（区）人民政府水行政主管部门依法划定农村供水工程保护范围。 -/
def delineationResponsibility (cityAuthority countyAuthority ruralSupplyProject : Bool) : Bool :=
  (cityAuthority || countyAuthority) && ruralSupplyProject

theorem countyWaterAuthorityDelineates : delineationResponsibility false true true = true := by decide

example : delineationResponsibility false true true = true := countyWaterAuthorityDelineates
example : delineationResponsibility false false true = false := by decide
```

</details>

> 第三十八条　本条例中下列用语的含义：
> （一）集中式供水工程，是指从水源集中取水，经必要的净化消毒后，通过配水管网输送到用户或集中供水点的供水工程，供水人口大于等于100人；
> （二）分散式供水工程，是指使用和采用简易设施及工具直接从水源取水，或者供水人口100人以下的供水工程。

[第 38 条 · 集中式工程人口条件 · 查看 Lean 形式化](汉中市农村供水用水条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式工程人口条件。集中式供水工程的供水人口门槛为至少一百人。 -/
def centralSupplyPopulationThreshold (population : Nat) : Bool :=
  decide (100 ≤ population)

theorem hundredMeetsPopulationThreshold : centralSupplyPopulationThreshold 100 = true := by decide

example : centralSupplyPopulationThreshold 100 = true := hundredMeetsPopulationThreshold
example : centralSupplyPopulationThreshold 99 = false := by decide
```

</details>

### [汉中市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89)

按索引 2024-05-30 公布版本，2024-05-30 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汉中市地方立法条例.lean#L13)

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

### [汉中市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第四十五条　市、县（区）人民政府应当依据重污染天气的预警等级，及时启动应对预案，根据应对需要可以采取相应措施，并引导公众做好卫生防护：
> （一）责令有关企业停产或者限产；
> （二）限制部分机动车行驶和非道路移动机械使用；
> （三）禁止燃放烟花爆竹；
> （四）停止工地土石方作业和建筑物拆除施工；
> （五）停止露天烧烤；
> （六）停止幼儿园和学校组织的户外活动；
> （七）组织开展人工影响天气作业；
> （八）国家和省规定的其他应对措施。

[第 45 条 · 重污染天气预案及部分应对措施 · 查看 Lean 形式化](汉中市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预案及部分应对措施。市、县（区）人民政府依据重污染天气预警等级及时启动预案，并引导公众做好卫生防护。应对需要可以支持暂停土石方及建筑物拆除施工、露天烧烤和幼儿园及学校组织的户外活动。 -/
def article45ResponseCompliant
    (heavyPollutionWarning planStartedTimelyByLevel publicGuidanceGiven
      responseNeedsSuspensions constructionSuspended barbecueSuspended
      schoolOutdoorActivitiesSuspended : Bool) : Bool :=
  (!heavyPollutionWarning || (planStartedTimelyByLevel && publicGuidanceGiven)) &&
    (!(constructionSuspended || barbecueSuspended || schoolOutdoorActivitiesSuspended) ||
      responseNeedsSuspensions)

theorem warningRequiresPlanAndGuidanceWithoutSuspensions
    (planStartedTimelyByLevel publicGuidanceGiven responseNeedsSuspensions : Bool) :
    article45ResponseCompliant true planStartedTimelyByLevel publicGuidanceGiven
      responseNeedsSuspensions false false false =
      (planStartedTimelyByLevel && publicGuidanceGiven) := by
  cases planStartedTimelyByLevel <;> cases publicGuidanceGiven <;> rfl

example : article45ResponseCompliant true true true true false true false = true := by
  decide

example : article45ResponseCompliant true true true false false true false = false := by
  decide

example : article45ResponseCompliant true false true false false false false = false := by
  decide
```

</details>

### [汉中市张骞墓保护条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　张骞墓的保护与管理应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，正确处理文物保护与当地社会经济发展、人民群众生产生活的关系。

[第 3 条 · 保护管理方针 · 查看 Lean 形式化](汉中市张骞墓保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护管理方针。保护与管理贯彻保护为主、抢救第一、合理利用和加强管理的方针。 -/
def tombManagementPrinciples (prioritizesProtection rescueFirst reasonableUse strongerManagement : Bool) : Bool :=
  prioritizesProtection && rescueFirst && reasonableUse && strongerManagement

theorem fourManagementPrinciplesSatisfied : tombManagementPrinciples true true true true = true := by decide

example : tombManagementPrinciples true true true true = true := fourManagementPrinciplesSatisfied
example : tombManagementPrinciples true false true true = false := by decide
```

</details>

> 第九条　张骞墓的保护对象包括：
> （一）张骞墓本体；
> （二）附属文物：
> （1）石兽两尊；
> （2）汉博望侯张公骞墓碑；
> （3）汉博望侯墓碑记碑；
> （4）后裔碑；
> （5）增修汉博望侯张公墓道碑记碑。
> （三）张骞墓保护管理机构收藏、保管、登记的文物藏品和重要资料；
> （四）张骞墓保护范围内的古树名木及其生存的生态环境；
> （五）保护范围和建设控制地带内与张骞墓有关的其他具有历史、艺术、科学价值的文物。

[第 9 条 · 第四项古树名木及生存环境 · 查看 Lean 形式化](汉中市张骞墓保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项古树名木及生存环境。保护范围内的古树名木及其生存的生态环境属于保护对象。 -/
def treeRelatedProtection (withinArea ancientOrNotableTree associatedHabitat : Bool) : Bool :=
  withinArea && (ancientOrNotableTree || associatedHabitat)

theorem ancientTreeWithinAreaProtected : treeRelatedProtection true true false = true := by decide

example : treeRelatedProtection true true false = true := ancientTreeWithinAreaProtected
example : treeRelatedProtection false true false = false := by decide
```

</details>

> 第十条　除法律法规另有规定外，张骞墓保护范围内禁止下列行为：
> （一）在文物及其保护设施上张贴、涂写、刻划、攀登、踩踏；
> （二）排放污水、挖沙取土取石、修建坟墓、倾倒垃圾和其他可能损害文物安全的行为；
> （三）存放易燃、易爆等危险物品；
> （四）设置户外广告设施，修建人造景点和其他与张骞墓保护无关的工程。

[第 10 条 · 第四项户外广告设施 · 查看 Lean 形式化](汉中市张骞墓保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项户外广告设施。除法律法规另有规定外，保护范围内禁止设置户外广告设施。 -/
def outdoorAdvertisementProhibited (insideProtectionArea installsAdvertising statutoryException : Bool) : Bool :=
  insideProtectionArea && installsAdvertising && !statutoryException

theorem advertisingInAreaProhibitedByDefault : outdoorAdvertisementProhibited true true false = true := by decide

example : outdoorAdvertisementProhibited true true false = true := advertisingInAreaProhibitedByDefault
example : outdoorAdvertisementProhibited true true true = false := by decide
```

</details>

> 第十一条　在张骞墓保护范围内，不得进行与文物保护无关的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行下列工程或者作业的，应当制定文物保护工程方案，依照法定程序和权限报请批准，并保证张骞墓保护对象的安全。
> （一）新建、改建、扩建张骞墓保护设施的；
> （二）实施修缮、保养文物工程的；
> （三）铺设通信、供电、供水、供气、排污管线的；
> （四）设置防火、防雷、防盗设施和修建防洪工程的；
> （五）实施环境整治工程的；
> （六）其他有关张骞墓保护的建设工程。

[第 11 条 · 特殊工程报批程序 · 查看 Lean 形式化](汉中市张骞墓保护条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊工程报批程序。在保护范围内因特殊情况需要实施列举工程时，应制定文物保护工程方案、依法报批并保证保护对象安全。 -/
def specialProjectProcedureSatisfied (protectionPlan lawfulApproval protectsObjects : Bool) : Bool :=
  protectionPlan && lawfulApproval && protectsObjects

theorem planWithoutApprovalInsufficient : specialProjectProcedureSatisfied true false true = false := by decide

example : specialProjectProcedureSatisfied true false true = false := planWithoutApprovalInsufficient
example : specialProjectProcedureSatisfied true true true = true := by decide
```

</details>

> 第十四条　张骞墓保护范围内的古树名木应当造册登记，按照保护规划进行抚育管理和保护，禁止砍伐、损毁、擅自移植以及法律法规规定的其他损害行为，禁止破坏古树名木及其生存的生态环境。

[第 14 条 · 古树名木造册登记 · 查看 Lean 形式化](汉中市张骞墓保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木造册登记。保护范围内的古树名木应当造册登记。 -/
def treeRegistrationRequired (inProtectionArea ancientOrNotable : Bool) : Bool :=
  inProtectionArea && ancientOrNotable

theorem protectedAncientTreeRequiresRegistration : treeRegistrationRequired true true = true := by decide

example : treeRegistrationRequired true true = true := protectedAncientTreeRequiresRegistration
example : treeRegistrationRequired false true = false := by decide
```

</details>

### [汉中市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf)

索引公布日 2023-12-29，施行日 2024-03-01。

> 第二条　本市行政区域内停车场的规划、建设、使用，以及停车管理、停车服务适用本条例。
> 公共交通、道路客货运输车辆、危险化学品运输车辆等停车场的规划、建设、管理，适用国家和本省、市其他有关规定。

[第 2 条 · 普通停车场适用范围 · 查看 Lean 形式化](汉中市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通停车场适用范围。本市行政区域内普通停车场的规划、建设、使用及停车管理、服务适用本条例，专用类别按相关规定处理。 -/
def ordinaryParkingScope (inCity listedActivity specialCategory : Bool) : Bool :=
  inCity && listedActivity && !specialCategory

theorem localOrdinaryParkingInScope : ordinaryParkingScope true true false = true := by decide

example : ordinaryParkingScope true true false = true := localOrdinaryParkingInScope
example : ordinaryParkingScope true true true = false := by decide
```

</details>

> 第九条　加强文明停车宣传教育，倡导规范停车，鼓励开展维护停车秩序等志愿活动。

[第 9 条 · 文明停车志愿活动 · 查看 Lean 形式化](汉中市机动车停车场管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明停车志愿活动。鼓励开展维护停车秩序等志愿活动。 -/
def encouragedParkingActivity (voluntary maintainsOrder : Bool) : Bool :=
  voluntary && maintainsOrder

theorem voluntaryOrderMaintenanceEncouraged : encouragedParkingActivity true true = true := by decide

example : encouragedParkingActivity true true = true := voluntaryOrderMaintenanceEncouraged
example : encouragedParkingActivity false true = false := by decide
```

</details>

> 第十七条　城市道路规划红线外与建筑物外缘之间的开放式场地可以按照相关规定设置停车场，属于城市公共空间的，由城市管理部门会同公安机关交通管理、自然资源、消防救援等部门统一施划管理。

[第 17 条 · 城市公共空间停车场施划 · 查看 Lean 形式化](汉中市机动车停车场管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共空间停车场施划。位于城市道路规划红线外与建筑物外缘之间的开放式场地，属于城市公共空间时由城市管理部门会同有关部门统一施划管理。 -/
def jointParkingDelineation (betweenBoundaries openSite publicSpace : Bool) : Bool :=
  betweenBoundaries && openSite && publicSpace

theorem publicOpenSiteJointlyDelineated : jointParkingDelineation true true true = true := by decide

example : jointParkingDelineation true true true = true := publicOpenSiteJointlyDelineated
example : jointParkingDelineation true true false = false := by decide
```

</details>

> 第四十一条　违反本条例第三十一条、第三十三条关于机动车停放、临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
> 驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门按照有关法律、法规进行处罚。

[第 41 条 · 妨碍通行时处罚 · 查看 Lean 形式化](汉中市机动车停车场管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍通行时处罚。违反指定停放规定，驾驶人不在现场或拒绝立即驶离，并妨碍通行的，由公安机关交通管理部门依法处罚。 -/
def parkingPenaltyConditions (violation present refusesDeparture obstructsPassage : Bool) : Bool :=
  violation && (!present || refusesDeparture) && obstructsPassage

theorem absentDriverObstructionMeetsConditions : parkingPenaltyConditions true false false true = true := by decide

example : parkingPenaltyConditions true false false true = true := absentDriverObstructionMeetsConditions
example : parkingPenaltyConditions true false false false = false := by decide
```

</details>

### [汉中市汉江水质保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三条　汉江流域水质保护坚持生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与、损害担责的原则。

[第 3 条 · 汉江流域水质保护原则 · 查看 Lean 形式化](汉中市汉江水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉江流域水质保护原则。同时纳入生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与和损害担责 -/
def hanWaterPrinciples (ecology green prevention integrated regional publicParticipation accountability : Bool) : Bool :=
  ecology && green && prevention && integrated && regional && publicParticipation && accountability
theorem hanWaterPrinciplesRejectsMissingAccountability (ecology green prevention integrated regional publicParticipation : Bool) :
    hanWaterPrinciples ecology green prevention integrated regional publicParticipation false = false := by
  simp [hanWaterPrinciples]
example : hanWaterPrinciples true true true true true true true = true := by decide
example : hanWaterPrinciples true true true true true true false = false := by decide
```

</details>

> 第七条　汉江流域实行河湖长制，分级分段组织领导水资源保护、水污染防治、水域岸线管理、水环境治理等工作。

[第 7 条 · 河湖长制组织方式 · 查看 Lean 形式化](汉中市汉江水质保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长制组织方式。组织领导水资源保护、水污染防治、水域岸线管理和水环境治理时实行分级分段 -/
def riverChiefOrganization (graded segmented : Bool) : Bool :=
  graded && segmented
theorem riverChiefOrganizationRejectsMissingSegmented (graded : Bool) :
    riverChiefOrganization graded false = false := by
  simp [riverChiefOrganization]
example : riverChiefOrganization true true = true := by decide
example : riverChiefOrganization true false = false := by decide
```

</details>

> 第四十条　本市人民政府与安康市人民政府协商确定跨界区域河道汛期漂浮物联动打捞方案，明确清理责任、清理时间、范围、费用承担等事项。

[第 40 条 · 跨界汛期漂浮物联动打捞方案 · 查看 Lean 形式化](汉中市汉江水质保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨界汛期漂浮物联动打捞方案。由两市政府协商确定并明确清理责任、时间、范围和费用承担 -/
def jointSalvagePlan (agreed duties time range costs : Bool) : Bool :=
  agreed && duties && time && range && costs
theorem jointSalvagePlanRejectsMissingCosts (agreed duties time range : Bool) :
    jointSalvagePlan agreed duties time range false = false := by
  simp [jointSalvagePlan]
example : jointSalvagePlan true true true true true = true := by decide
example : jointSalvagePlan true true true true false = false := by decide
```

</details>

### [汉中市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03)

索引公布日 2022-11-14，施行日 2023-03-01。

> 第一条　为了规范电动车管理，维护道路交通秩序，预防和减少交通事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》《陕西省实施\<中华人民共和国道路交通安全法\>办法》等法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](汉中市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将预防和减少交通事故列入立法目的。 -/
def servesAccidentPreventionGoal (preventsAccidents reducesAccidents : Bool) : Bool :=
  preventsAccidents || reducesAccidents

theorem preventionServesGoal : servesAccidentPreventionGoal true false = true := by decide

example : servesAccidentPreventionGoal true false = true := preventionServesGoal
example : servesAccidentPreventionGoal false false = false := by decide
```

</details>

> 第十四条　驾驶电动自行车、非国标电动自行车（互联网租赁电动自行车除外）上路行驶，应当携带行驶证；驾驶其他电动车上道路行驶，应当携带行驶证、驾驶证。

[第 14 条 · 其他电动车上路证件 · 查看 Lean 形式化](汉中市电动车管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他电动车上路证件。驾驶其他电动车上道路须同时携带行驶证和驾驶证。 -/
def otherVehicleDocuments (vehiclePermit driverLicense : Bool) : Bool :=
  vehiclePermit && driverLicense

theorem vehiclePermitAloneInsufficient : otherVehicleDocuments true false = false := by decide

example : otherVehicleDocuments true false = false := vehiclePermitAloneInsufficient
example : otherVehicleDocuments true true = true := by decide
```

</details>

> 第十五条　驾驶电动车上道路行驶时，应当遵守下列道路通行规定：
> （一）在指定位置悬挂号牌并保持清晰、完整，不得故意遮挡、污损，不得转借、涂改，不得伪造、变造或者使用其他电动车的号牌、行驶证;
> （二）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
> （三）遵守通行路段、通行时间的管理规定；
> （四）保持制动器、后视镜、夜间照明灯、反光装置等安全设施性能状况良好；
> （五）转弯时让直行车辆和行人优先通行；
> （六）转弯时，应当开启转向灯，没有转向灯的，应当在确保安全的前提下转弯；遇有雾、霾、雨等低能见度或者夜间行驶，应当开启照明装置；
> （七）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；
> （八）电动自行车、非国标电动自行车应当在非机动车道行驶，在没有划设非机动车道的道路上应当靠车行道的右侧行驶。电动三轮车、电动四轮车应当在最右侧机动车道行驶；
> （九）因非机动车道被占用无法在本车道内行驶的电动自行车,可以在受阻的路段借用相邻的机动车道行驶，并在驶过被占用路段后迅速驶回非机动车道；
> （十）电动自行车、非国标电动自行车在非机动车道内行驶时速不得超过十五公里，其他电动车按限速标志、标线行驶；
> （十一）法律、法规关于机动车、非机动车道路通行的其他规定。

[第 15 条 · 第十项非机动车道电动自行车限速 · 查看 Lean 形式化](汉中市电动车管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十项非机动车道电动自行车限速。电动自行车和非国标电动自行车在非机动车道内时速不得超过十五公里。 -/
def cycleLaneSpeedAllowed (kmPerHour : Nat) : Bool :=
  decide (kmPerHour ≤ 15)

theorem fifteenPermitted : cycleLaneSpeedAllowed 15 = true := by decide

example : cycleLaneSpeedAllowed 15 = true := fifteenPermitted
example : cycleLaneSpeedAllowed 16 = false := by decide
```

</details>

> 第十六条　驾驶电动车禁止下列行为：
> （一）逆向行驶;
> （二）从事载客营运；
> （三）手中持物、单手扶持行驶或者使用电子设备等影响安全驾驶的行为；
> （四）醉酒驾驶电动自行车，饮酒后驾驶其他电动车；
> （五）服用国家管制的精神药品或者麻醉药品后驾驶电动车；
> （六）驾驶拼装、改装的或者加装影响行驶安全装置的电动车；
> （七）驾驶时扶身并行或者互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全行为；
> （八）法律、法规禁止的其他行为。

[第 16 条 · 第一项和第二项 · 查看 Lean 形式化](汉中市电动车管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第二项。禁止逆向行驶或从事载客营运。 -/
def listedDrivingProhibition (wrongWay passengerBusiness : Bool) : Bool :=
  wrongWay || passengerBusiness

theorem passengerBusinessProhibited : listedDrivingProhibition false true = true := by decide

example : listedDrivingProhibition false true = true := passengerBusinessProhibited
example : listedDrivingProhibition false false = false := by decide
```

</details>

> 第二十条　电动车停放、充电时，不得有下列行为：
> （一）在民用建筑的公共门厅、疏散通道、楼梯间、安全出口等公共区域停放或者充电；
> （二）违反消防安全规定在居家、宿舍、办公楼内等非集中充电的室内场所为电动车充电;
> （三）违反用电安全要求，私拉电线和插座充电；
> （四）圈占、遮挡消火栓或者占用防火间距；
> （五）占用、堵塞、封闭消防通道、疏散通道、安全出口、消防车通道等专用通道；
> （六）其他违反消防安全规定的行为。
> 违反前款规定的，由公安机关或者消防救援机构按照各自职责依法予以查处。

[第 20 条 · 查处机关 · 查看 Lean 形式化](汉中市电动车管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查处机关。公安机关和消防救援机构按各自职责查处违反本条的行为。 -/
def parkingChargingEnforcement (police fireRescue withinDuties violation : Bool) : Bool :=
  (police || fireRescue) && withinDuties && violation

theorem policeWithinDutiesEnforces : parkingChargingEnforcement true false true true = true := by decide

example : parkingChargingEnforcement true false true true = true := policeWithinDutiesEnforces
example : parkingChargingEnforcement true false false true = false := by decide
```

</details>

### [汉中市陕南民歌保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89)

索引公布日 2024-12-05，施行日 2025-03-01。

> 第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。

[第 4 条 · 陕南民歌保护传承发展原则 · 查看 Lean 形式化](汉中市陕南民歌保护传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陕南民歌保护传承发展原则。同时纳入党的领导、政府主导、社会参与、区域协作和依法保障 -/
def folkSongPrinciples (party government participation regional lawful : Bool) : Bool :=
  party && government && participation && regional && lawful
theorem folkSongPrinciplesRejectsMissingLawful (party government participation regional : Bool) :
    folkSongPrinciples party government participation regional false = false := by
  simp [folkSongPrinciples]
example : folkSongPrinciples true true true true true = true := by decide
example : folkSongPrinciples true true true true false = false := by decide
```

</details>

> 第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。

[第 18 条 · 参与方式与税收优惠 · 查看 Lean 形式化](汉中市陕南民歌保护传承发展条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与方式与税收优惠。符合适用税收法律条件的捐赠、捐助、资助、赞助及产品或服务支持适用税收优惠 -/
inductive FolkSongSupport where
  | donation | equipment | projectFunding | eventSponsorship | productsOrServices | other
def folkSongTaxBenefit (support : FolkSongSupport) (taxConditionsMet : Bool) : Option Bool :=
  match support with
  | .donation | .equipment | .projectFunding | .eventSponsorship | .productsOrServices =>
    some taxConditionsMet
  | .other => none
theorem sponsorshipRequiresTaxConditions :
    folkSongTaxBenefit .eventSponsorship false = some false := rfl
example : folkSongTaxBenefit .productsOrServices true = some true := rfl
example : folkSongTaxBenefit .donation false = some false := rfl
```

</details>

### [汉中市青木川历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57)

索引公布日 2026-01-20，施行日 2026-05-01。

> 第五条　公民、法人和其它组织对违反本条例的行为，有权投诉和举报。相关部门接到投诉和举报后，应按规定进行处理并反馈处理结果。

[第 5 条 · 部门接到投诉举报后的义务 · 查看 Lean 形式化](汉中市青木川历史文化名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门接到投诉举报后的义务。相关部门接到投诉或者举报后须按规定处理并反馈处理结果 -/
def complaintResponse (handledAsRequired resultCommunicated : Bool) : Bool :=
  handledAsRequired && resultCommunicated
theorem complaintResponseRejectsMissingResultcommunicated (handledAsRequired : Bool) :
    complaintResponse handledAsRequired false = false := by
  simp [complaintResponse]
example : complaintResponse true true = true := by decide
example : complaintResponse true false = false := by decide
```

</details>

> 第十条　在青木川名镇环境协调区保护范围内，禁止下列活动：
> （一）开山、采石、开矿等破坏传统格局和历史风貌的活动；
> （二）占用或者破坏保护规划确定保留的园林绿地、河湖水系、道路桥梁、古树名木、古井泉水及其他历史环境要素等；
> （三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等。

[第 10 条 · 环境协调区第二项保护对象 · 查看 Lean 形式化](汉中市青木川历史文化名镇保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境协调区第二项保护对象。禁止占用或破坏保护规划确定保留的历史环境要素 -/
def environmentFeatureProhibited
    (coordinationZone retainedInPlan occupied damaged : Bool) : Bool :=
  coordinationZone && retainedInPlan && (occupied || damaged)
theorem unlistedFeatureOutsideClause (zone occupied damaged : Bool) :
    environmentFeatureProhibited zone false occupied damaged = false := by
  simp [environmentFeatureProhibited]
example : environmentFeatureProhibited true true true false = true := by decide
example : environmentFeatureProhibited false true true false = false := by decide
```

</details>

> 第十一条　在青木川名镇建设控制地带保护范围内，禁止下列活动：
> （一）本条例第十条所列的行为；
> （二）在历史建筑上刻划、涂污；
> （三）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
> （四）拆卸、转让、损毁历史建筑的构件；
> （五）擅自对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质；
> （六）修建损害传统格局和历史风貌的建筑物、构筑物或其他设施；
> （七）随意更改老地名，擅自设置、拆除、移动、涂改、遮挡、损毁地名标志；
> （八）未经批准在建筑物屋顶或者外立面擅自使用反光材料，或安装使用影响名镇历史风貌的太阳能、水箱、水塔、烟囱、卷闸门（窗）、幕墙、遮阳棚、通信和电力设备等设施；
> （九）在街巷道路两侧安装和设置不符合规划要求的户外广告设施、店铺招牌；
> （十）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出噪声的方法进行广告宣传；

[第 11 条 · 建设控制地带第九项广告及招牌 · 查看 Lean 形式化](汉中市青木川历史文化名镇保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带第九项广告及招牌。禁止在街巷道路两侧设置不符合规划要求的户外广告设施或店铺招牌 -/
def roadsideSignProhibited
    (controlZone besideStreet advertisingOrShopSign compliesWithPlan : Bool) : Bool :=
  controlZone && besideStreet && advertisingOrShopSign && !compliesWithPlan
theorem plannedSignsOutsideClause (zone besideStreet sign : Bool) :
    roadsideSignProhibited zone besideStreet sign true = false := by
  simp [roadsideSignProhibited]
example : roadsideSignProhibited true true true false = true := by decide
example : roadsideSignProhibited true true true true = false := by decide
```

</details>

> 第二十八条　本条例自2026年5月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [汉中市住宅小区物业服务监督条例](原文/汉中市住宅小区物业服务监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](汉中市住宅小区物业服务监督条例.lean#L11) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 条件许可行为](条文补录901.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L30) · [9](汉中市住宅小区物业服务监督条例.lean#L24) · [第 10 条 · 分项义务](条文补录301.lean#L53) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L31) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 14 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 分项义务](条文补录301.lean#L72) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 及时办理](条文补录1201.lean#L13) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L12) · [21](汉中市住宅小区物业服务监督条例.lean#L48) · [第 22 条 · 并列义务](条文补录401.lean#L15) · [第 23 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 义务](行为规范001.lean#L35) · [第 28 条 · 条件与规范方向核对](条文补录14801.lean#L11) · [29](汉中市住宅小区物业服务监督条例.lean#L68) · [第 30 条 · 分项禁止](条文补录301.lean#L92) · [第 31 条 · 并列原则核对](条文补录1401.lean#L13) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 制定编制主体](条文补录2201.lean#L12) · [34](汉中市住宅小区物业服务监督条例.lean#L89) · [第 35 条 · 及时办理](条文补录1201.lean#L26) · [36](汉中市住宅小区物业服务监督条例.lean#L103) · [第 37 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 38 条 · 决定审批主体](条文补录2201.lean#L25) · [第 39 条 · 阶段义务](条文补录501.lean#L15) · [第 40 条 · 会同办理](条文补录1201.lean#L39) · [第 41 条 · 义务](行为规范001.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L43) · [第 43 条 · 鼓励事项](条文补录1501.lean#L12) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 48 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 50 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 51 条 · 层级权限核对](条文补录4701.lean#L13) · [第 52 条 · 罚款区间](条文补录001.lean#L14) · [第 53 条 · 限期指令核对](条文补录2601.lean#L12) · [第 54 条 · 罚款区间](条文补录001.lean#L27) · [第 55 条 · 罚款区间](条文补录001.lean#L40) · [第 56 条 · 罚款上限](条文补录101.lean#L13) · [第 57 条 · 罚款区间](条文补录001.lean#L53) · [第 58 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 59 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 60 条 · 何时开始施行](条文补录001.lean#L66) |
| [汉中市养犬管理条例](原文/汉中市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 主体许可行为](条文补录901.lean#L25) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 罚款区间](条文补录001.lean#L79) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 罚款区间](条文补录001.lean#L95) · [第 10 条 · 罚款区间](数值规则.lean#L38) · [第 11 条 · 罚款区间](条文补录001.lean#L111) · [第 12 条 · 全部条件](条文补录001.lean#L126) · [第 13 条 · 全部条件](条文补录001.lean#L143) · [第 14 条 · 罚款区间](条文补录001.lean#L160) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 罚款区间](条文补录001.lean#L176) · [第 18 条 · 罚款区间](条文补录001.lean#L195) · [第 19 条 · 罚款区间](条文补录001.lean#L217) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [24](汉中市养犬管理条例.lean#L11) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 何时开始施行](条文补录14201.lean#L14) |
| [汉中市农村供水用水条例](原文/汉中市农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](汉中市农村供水用水条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 结合关系核对](条文补录2701.lean#L25) · [9](汉中市农村供水用水条例.lean#L25) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [17](汉中市农村供水用水条例.lean#L38) · [第 18 条 · 禁止](行为规范001.lean#L50) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 20 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 23 条 · 普遍禁止](条文补录701.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L54) · [第 25 条 · 全部条件](条文补录001.lean#L236) · [第 26 条 · 分项义务](条文补录301.lean#L112) · [第 27 条 · 分项义务](条文补录301.lean#L134) · [第 28 条 · 期限余量](数值规则.lean#L54) · [第 29 条 · 提前量](条文补录101.lean#L24) · [第 30 条 · 义务](行为规范001.lean#L58) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 32 条 · 立即办理](条文补录1201.lean#L52) · [第 33 条 · 罚款区间](条文补录001.lean#L256) · [第 34 条 · 罚款区间](条文补录001.lean#L269) · [第 35 条 · 罚款区间](条文补录001.lean#L286) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 法律法规转致](条文补录1001.lean#L39) · [38](汉中市农村供水用水条例.lean#L56) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [汉中市地方立法条例](原文/汉中市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89) | 82 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 14 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L39) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 报告报送要求](条文补录2401.lean#L11) · [第 19 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L35) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 派员职责核对](条文补录2801.lean#L52) · [第 29 条 · 可选办理方式](条文补录3101.lean#L54) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L12) · [34](汉中市地方立法条例.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 36 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 38 条 · 过半数](条文补录101.lean#L48) · [第 39 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 40 条 · 可选办理方式](条文补录3101.lean#L68) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 43 条 · 决定审批主体](条文补录2201.lean#L38) · [第 44 条 · 过半数](条文补录101.lean#L63) · [第 45 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 46 条 · 条件义务](条文补录401.lean#L93) · [第 47 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 48 条 · 及时办理](条文补录1201.lean#L65) · [第 49 条 · 及时办理](条文补录1201.lean#L78) · [第 50 条 · 制定编制主体](条文补录2201.lean#L51) · [第 51 条 · 阶段义务](条文补录501.lean#L41) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 55 条 · 数量下限](条文补录101.lean#L76) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 59 条 · 条件义务](条文补录401.lean#L106) · [第 60 条 · 义务](行为规范001.lean#L65) · [第 61 条 · 阶段义务](条文补录501.lean#L54) · [第 62 条 · 义务](行为规范001.lean#L69) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 65 条 · 义务](行为规范001.lean#L73) · [第 66 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 69 条 · 及时办理](条文补录1201.lean#L91) · [第 70 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 71 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 72 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 73 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 74 条 · 过半数](条文补录101.lean#L88) · [第 75 条 · 任一情形](条文补录001.lean#L304) · [第 76 条 · 日数余量](条文补录001.lean#L321) · [第 77 条 · 日数余量](条文补录001.lean#L334) · [第 78 条 · 条件与行为同案核对](条文补录14802.lean#L11) · [第 79 条 · 条件许可行为](条文补录901.lean#L38) · [第 80 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 81 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 82 条 · 何时开始施行](条文补录14201.lean#L42) |
| [汉中市大气污染防治条例](原文/汉中市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 4 条 · 社会公开](条文补录1201.lean#L104) · [第 5 条 · 及时办理](条文补录1201.lean#L117) · [第 6 条 · 逐年办理](条文补录1201.lean#L130) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 11 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L80) · [第 14 条 · 及时办理](条文补录1201.lean#L143) · [第 15 条 · 义务](行为规范001.lean#L84) · [第 16 条 · 义务](行为规范001.lean#L88) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 19 条 · 明示途径核对](条文补录2701.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L92) · [第 21 条 · 分句条件义务](条文补录601.lean#L53) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 明示途径核对](条文补录2701.lean#L90) · [第 26 条 · 条件义务](条文补录401.lean#L119) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 28 条 · 数量下限](条文补录101.lean#L101) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 条件禁止](条文补录401.lean#L145) · [第 33 条 · 分句条件义务](条文补录601.lean#L79) · [第 34 条 · 条件义务](条文补录401.lean#L158) · [第 35 条 · 义务](行为规范001.lean#L96) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 41 条 · 并列三项任务](条文补录1101.lean#L52) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 44 条 · 条件义务](条文补录401.lean#L171) · [45](汉中市大气污染防治条例.lean#L11) · [第 46 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 47 条 · 并列义务](条文补录401.lean#L184) · [第 48 条 · 罚款区间](条文补录001.lean#L347) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 50 条 · 罚款区间](条文补录001.lean#L361) · [第 51 条 · 罚款区间](条文补录001.lean#L377) · [第 52 条 · 罚款区间](条文补录001.lean#L391) · [第 53 条 · 罚款区间](条文补录001.lean#L412) · [第 54 条 · 罚款区间](条文补录001.lean#L429) · [第 55 条 · 罚款区间](数值规则.lean#L68) · [第 56 条 · 罚款区间](条文补录001.lean#L451) · [第 57 条 · 罚款区间](条文补录001.lean#L465) · [第 58 条 · 罚款区间](条文补录001.lean#L480) · [第 59 条 · 罚款区间](条文补录001.lean#L495) · [第 60 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 61 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 63 条 · 何时开始施行](条文补录14201.lean#L59) |
| [汉中市张骞墓保护条例](原文/汉中市张骞墓保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](汉中市张骞墓保护条例.lean#L11) · [第 4 条 · 鼓励事项](条文补录1501.lean#L54) · [第 5 条 · 义务](行为规范001.lean#L103) · [第 6 条 · 清单职责适用](条文补录2001.lean#L13) · [第 7 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L116) · [9](汉中市张骞墓保护条例.lean#L24) · [10](汉中市张骞墓保护条例.lean#L47) · [11](汉中市张骞墓保护条例.lean#L64) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [14](汉中市张骞墓保护条例.lean#L83) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L107) · [第 17 条 · 义务](行为规范001.lean#L111) · [第 18 条 · 义务](行为规范001.lean#L115) · [第 19 条 · 义务](行为规范001.lean#L119) · [第 20 条 · 制定文件](条文补录1601.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L123) · [第 22 条 · 加强工作](条文补录1701.lean#L38) · [第 23 条 · 义务](行为规范001.lean#L127) · [第 24 条 · 罚款区间](条文补录001.lean#L508) · [第 25 条 · 罚款区间](数值规则.lean#L81) · [第 26 条 · 罚款区间](条文补录001.lean#L521) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 何时开始施行](条文补录14201.lean#L73) |
| [汉中市机动车停车场管理条例](原文/汉中市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [2](汉中市机动车停车场管理条例.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 并列四项任务](条文补录1101.lean#L78) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [9](汉中市机动车停车场管理条例.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L134) · [第 11 条 · 义务](行为规范001.lean#L138) · [第 12 条 · 依规办理核对](条文补录3801.lean#L26) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 15 条 · 鼓励事项](条文补录1501.lean#L110) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L103) · [17](汉中市机动车停车场管理条例.lean#L38) · [第 18 条 · 条件许可行为](条文补录901.lean#L51) · [第 19 条 · 义务](行为规范001.lean#L142) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 23 条 · 期限余量](数值规则.lean#L94) · [第 24 条 · 分项义务](条文补录301.lean#L188) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L124) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 分项义务](条文补录301.lean#L210) · [第 30 条 · 分项禁止](条文补录301.lean#L232) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 32 条 · 普遍禁止](条文补录701.lean#L53) · [第 33 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 36 条 · 禁止](行为规范001.lean#L146) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 38 条 · 罚款区间](条文补录001.lean#L534) · [第 39 条 · 条件许可行为](条文补录901.lean#L64) · [第 40 条 · 罚款区间](条文补录001.lean#L547) · [41](汉中市机动车停车场管理条例.lean#L51) · [第 42 条 · 罚款区间](条文补录001.lean#L564) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L579) |
| [汉中市汉江水质保护条例](原文/汉中市汉江水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [3](汉中市汉江水质保护条例.lean#L11) · [第 4 条 · 标准规范核对](条文补录1401.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L129) · [7](汉中市汉江水质保护条例.lean#L24) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L51) · [第 12 条 · 并列义务](条文补录401.lean#L210) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 并列义务](条文补录401.lean#L223) · [第 17 条 · 层级履行核对](条文补录4701.lean#L28) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 24 条 · 条件禁止](条文补录401.lean#L249) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 26 条 · 义务](行为规范001.lean#L157) · [第 27 条 · 编制文件](条文补录1601.lean#L168) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 30 条 · 及时办理](条文补录1201.lean#L169) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 并列三项任务](条文补录1101.lean#L91) · [第 36 条 · 并列五项任务](条文补录1101.lean#L104) · [第 37 条 · 禁止行为](条文补录001.lean#L592) · [第 38 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 39 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [40](汉中市汉江水质保护条例.lean#L37) · [第 41 条 · 鼓励事项](条文补录1501.lean#L152) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 43 条 · 罚款区间](条文补录001.lean#L615) · [第 44 条 · 罚款区间](条文补录001.lean#L628) · [第 45 条 · 罚款区间](条文补录001.lean#L641) · [第 46 条 · 罚款区间](数值规则.lean#L112) · [第 47 条 · 罚款区间](条文补录001.lean#L655) · [第 48 条 · 罚款区间](条文补录001.lean#L668) · [第 49 条 · 罚款区间](条文补录001.lean#L682) · [第 50 条 · 罚款区间](条文补录001.lean#L697) · [第 51 条 · 罚款区间](条文补录001.lean#L711) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 53 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 54 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 55 条 · 何时开始施行](条文补录14201.lean#L101) |
| [汉中市电动车管理条例](原文/汉中市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03) | 27 | [1](汉中市电动车管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 标准规范核对](条文补录1401.lean#L39) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 7 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 8 条 · 鼓励事项](条文补录1501.lean#L166) · [第 9 条 · 普遍禁止](条文补录701.lean#L66) · [第 10 条 · 主体许可行为](条文补录901.lean#L90) · [第 11 条 · 期限余量](数值规则.lean#L125) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 年满周岁](条文补录101.lean#L112) · [14](汉中市电动车管理条例.lean#L24) · [15](汉中市电动车管理条例.lean#L37) · [16](汉中市电动车管理条例.lean#L61) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 18 条 · 年满周岁](条文补录101.lean#L123) · [第 19 条 · 提前量](条文补录101.lean#L139) · [20](汉中市电动车管理条例.lean#L82) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L164) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 罚款区间](条文补录001.lean#L729) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 27 条 · 何时开始施行](条文补录001.lean#L750) |
| [汉中市陕南民歌保护传承发展条例](原文/汉中市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L148) · [4](汉中市陕南民歌保护传承发展条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 9 条 · 义务](行为规范001.lean#L171) · [第 10 条 · 鼓励事项](条文补录1501.lean#L194) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 12 条 · 并列两项任务](条文补录1101.lean#L117) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 15 条 · 分项义务](条文补录301.lean#L269) · [第 16 条 · 加强工作](条文补录1701.lean#L103) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L91) · [18](汉中市陕南民歌保护传承发展条例.lean#L24) · [第 19 条 · 组织活动](条文补录1701.lean#L116) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 21 条 · 主体许可行为](条文补录901.lean#L103) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 28 条 · 何时开始施行](条文补录001.lean#L763) |
| [汉中市青木川历史文化名镇保护条例](原文/汉中市青木川历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L289) · [5](汉中市青木川历史文化名镇保护条例.lean#L11) · [第 6 条 · 日数余量](条文补录001.lean#L776) · [第 7 条 · 普遍禁止](条文补录701.lean#L79) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [10](汉中市青木川历史文化名镇保护条例.lean#L24) · [11](汉中市青木川历史文化名镇保护条例.lean#L41) · [第 12 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 13 条 · 前件与履行记录](条文补录10701.lean#L67) · [第 14 条 · 组织开展活动](条文补录1701.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L178) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L182) · [第 18 条 · 义务](行为规范001.lean#L186) · [第 19 条 · 制定文件](条文补录1601.lean#L207) · [第 20 条 · 义务](行为规范001.lean#L190) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 24 条 · 罚款区间](条文补录001.lean#L791) · [第 25 条 · 罚款区间](条文补录001.lean#L804) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [28](施行日期.lean#L1) |
| [汉中市文明行为促进条例](原文/汉中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L172) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 18 条 · 各级职责](条文补录701.lean#L40) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 并列四项任务](条文补录1101.lean#L65) · [第 21 条 · 鼓励事项](条文补录1501.lean#L82) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 23 条 · 义务](行为规范001.lean#L12) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 25 条 · 制定文件](条文补录1601.lean#L103) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L16) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 32 条 · 义务](行为规范001.lean#L20) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 34 条 · 何时开始施行](条文补录14201.lean#L87) |
| [汉中藤编保护发展条例](原文/汉中藤编保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 办理管理主体](条文补录2201.lean#L64) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 分句条件义务](条文补录601.lean#L92) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 10 条 · 分项义务](条文补录301.lean#L314) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 分项义务](条文补录301.lean#L337) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 19 条 · 义务](行为规范001.lean#L197) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 加强工作](条文补录1701.lean#L155) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 27 条 · 义务](行为规范001.lean#L201) · [第 28 条 · 义务](行为规范001.lean#L205) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 32 条 · 机构身份与可选事项记录](条文补录13401.lean#L28) · [第 33 条 · 何时开始施行](条文补录001.lean#L817) |
