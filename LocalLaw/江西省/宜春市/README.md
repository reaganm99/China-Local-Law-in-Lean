# 宜春市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 434 / 434 个可计条号，其中 423 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宜春市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb)

索引公布日 2026-04-07，施行日 2026-04-07。

> 第十六条　住宅区内按照规划建设的地上停车库以及不属于人民防空工程的地下停车位，开发建设单位依法取得专有部分权属登记后，方能出售、出租，并应当优先满足本住宅区业主需求。

[第 16 条 · 开发建设单位出售或者出租住宅区内按规划建设的地上停车库 · 查看 Lean 形式化](宜春市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发建设单位出售或者出租住宅区内按规划建设的地上停车库。出售、出租前须依法取得专有部分权属登记，并须优先满足本住宅区业主需求。 -/
def compliesWithGroundGarageSaleOrLeaseRequirements
    (registered ownerDemandPrioritized : Bool) : Bool :=
  registered && ownerDemandPrioritized

theorem registrationDoesNotSatisfyOwnerPriority (registered : Bool) :
    compliesWithGroundGarageSaleOrLeaseRequirements registered false = false := by
  simp [compliesWithGroundGarageSaleOrLeaseRequirements]

example : compliesWithGroundGarageSaleOrLeaseRequirements true true = true := rfl
example : compliesWithGroundGarageSaleOrLeaseRequirements false true = false := rfl
```

</details>

> 第五十条　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主一致同意。

[第 50 条 · 业主将住宅改变为经营性用房 · 查看 Lean 形式化](宜春市住宅物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主将住宅改变为经营性用房。除遵守法律、法规及管理规约外，还须经有利害关系的业主一致同意。 -/
def satisfiesResidentialConversionRequirements
    (compliesWithLaw compliesWithCovenant unanimousAffectedOwnerConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithCovenant && unanimousAffectedOwnerConsent

theorem missingUnanimityPrecludesCompliance (compliesWithLaw compliesWithCovenant : Bool) :
    satisfiesResidentialConversionRequirements compliesWithLaw compliesWithCovenant false = false := by
  simp [satisfiesResidentialConversionRequirements]

example : satisfiesResidentialConversionRequirements true true true = true := rfl
example : satisfiesResidentialConversionRequirements true false true = false := rfl
```

</details>

> 第五十三条　住宅区内依法配建的人民防空工程，应当在入口处设置显著标志并明示区域。
> 禁止买卖或者变相买卖住宅区内依法配建的人民防空工程。经人民防空主管部门批准，人民防空工程平时用作停车位的，可以面向本住宅区业主、物业使用人出租。停车位租赁费收取方应当承担人民防空工程的日常维修、养护、管理责任及费用，使其保持正常使用状态。

[第 53 条 · 第53条第二款，交易禁止、停车位出租及费用责任 · 查看 Lean 形式化](宜春市住宅物业管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第53条第二款，交易禁止、停车位出租及费用责任。住宅区内依法配建工程不得买卖或变相买卖；经主管部门批准平时用作停车位的，可向本住宅区业主、物业使用人出租；租赁费收取方承担日常维修、养护、管理责任及费用并保持正常使用状态 -/
def transactionProhibited (residentialSupportingProject sale disguisedSale : Bool) : Bool :=
  residentialSupportingProject && (sale || disguisedSale)

def mayLeaseParking (residentialSupportingProject approved peacetimeParking
    localOwner localPropertyUser : Bool) : Bool :=
  residentialSupportingProject && (approved && (peacetimeParking &&
    (localOwner || localPropertyUser)))

def mustMaintainParkingProject (projectParkingLease collectsRent : Bool) : Bool :=
  projectParkingLease && collectsRent

theorem mayLeaseParking_iff (residentialSupportingProject approved peacetimeParking
    localOwner localPropertyUser : Bool) :
    mayLeaseParking residentialSupportingProject approved peacetimeParking
      localOwner localPropertyUser = true ↔
      residentialSupportingProject = true ∧ approved = true ∧ peacetimeParking = true ∧
        (localOwner = true ∨ localPropertyUser = true) := by
  simp [mayLeaseParking, Bool.and_eq_true, Bool.or_eq_true]

example : transactionProhibited true false true = true := by decide
example : transactionProhibited false true false = false := by decide
example : mayLeaseParking true true true false true = true := by decide
example : mayLeaseParking true false true true false = false := by decide
example : mayLeaseParking true true true false false = false := by decide
example : mustMaintainParkingProject true true = true := by decide
example : mustMaintainParkingProject true false = false := by decide
```

</details>

### [宜春市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a)

2022年10月28日通过，2022年11月25日江西省人大常委会批准，2022年12月7日公布，2023年1月1日施行。

> 第九条（节录）
> （三）按照步行十五分钟便民生活圈、服务半径一千至一千五百米的标准规划建设，新建农贸市场经营面积不少于一千平方米。

[第 9 条 · 第（三）项（节录） · 查看 Lean 形式化](宜春市城区农贸市场管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只核对本项中的经营面积门槛。用有理数记录平方米，可表示不足整平方米的面积。
步行生活圈、服务半径及其他选址条件另行核对。 -/
def MeetsOperatingAreaRequirement (isNew : Bool) (squareMetres : Rat) : Prop :=
  isNew = true → 1000 ≤ squareMetres

theorem new_market_meets_area_requirement (squareMetres : Rat) :
    MeetsOperatingAreaRequirement true squareMetres ↔ 1000 ≤ squareMetres := by
  simp [MeetsOperatingAreaRequirement]

example : MeetsOperatingAreaRequirement true 1000 := by
  rw [new_market_meets_area_requirement]
  decide
example : ¬ MeetsOperatingAreaRequirement true (1999 / 2) := by
  rw [new_market_meets_area_requirement]
  decide +kernel
example : MeetsOperatingAreaRequirement false (1999 / 2) := by
  simp [MeetsOperatingAreaRequirement]
```

</details>

> 第二十二条　农贸市场所在地发生传染病疫情的，农贸市场开办者应当按照传染病防治的有关要求及时关闭市场、封存被污染的食用农产品以及相关设施等措施，配合卫生健康等部门做好密切接触者追踪、流行病学调查和环境卫生消杀等工作。

[第 22 条 · 第22条节选，及时关闭市场 · 查看 Lean 形式化](宜春市城区农贸市场管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第22条节选，及时关闭市场。农贸市场所在地发生传染病疫情时，市场开办者应按传染病防治有关要求及时关闭市场 -/
def mustCloseMarket (localOutbreak marketOperator : Bool) : Bool :=
  localOutbreak && marketOperator

theorem mustCloseMarket_iff (localOutbreak marketOperator : Bool) :
    mustCloseMarket localOutbreak marketOperator = true ↔
      localOutbreak = true ∧ marketOperator = true := by
  cases localOutbreak <;> cases marketOperator <;> decide

example : mustCloseMarket true true = true := by decide
example : mustCloseMarket false true = false := by decide
example : mustCloseMarket true false = false := by decide
```

</details>

### [宜春市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586)

索引公布日 2023-12-15，施行日 2023-12-15。

> 第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与的原则。

[第 3 条 · 市容环卫管理原则 · 查看 Lean 形式化](宜春市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理原则。管理遵循统一领导、分级负责、属地管理和公众参与 -/
def managementPrinciples (unified tiered territorial publicParticipation : Bool) : Bool :=
  unified && tiered && territorial && publicParticipation

theorem publicParticipationRequired (u t l : Bool) : managementPrinciples u t l false = false := by
  cases u <;> cases t <;> cases l <;> decide

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true true false = false := by decide
```

</details>

### [宜春市居民住宅区消防安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11)

索引公布日 2026-04-09，施行日 2026-05-01。

> 第四条　居民住宅区的业主、物业使用人应当履行下列消防安全责任：
> （一）遵守消防法律法规，遵守防火安全公约和管理规约中的消防安全事项；
> （二）爱护消防设施及器材，配合、支持居（村）民委员会和物业服务人做好消防安全管理工作；
> （三）依法安全用火用电用油用气，做好自用房屋、设备和场地的消防安全工作，及时消除火灾隐患；
> （四）遵守住宅装饰、装修有关消防安全规定；
> （五）对未成年人进行消防安全教育；
> （六）法律法规规定的其他消防安全责任。

[第 4 条 · 居民住宅区消防管理协作责任主体 · 查看 Lean 形式化](宜春市居民住宅区消防安全管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区消防管理协作责任主体。居民住宅区业主和物业使用人均须配合、支持有关主体的消防安全管理工作 -/
def residentCooperationDuty (residentialCommunity owner user : Bool) : Bool :=
  residentialCommunity && (owner || user)

theorem propertyUserMustCooperate (owner : Bool) : residentCooperationDuty true owner true = true := by
  cases owner <;> decide

example : residentCooperationDuty true false true = true := by decide
example : residentCooperationDuty false false true = false := by decide
```

</details>

> 第六条　居民住宅区的物业服务人应当履行下列消防安全责任：
> （一）建立消防安全制度，开展消防安全宣传，规范设置消防标识；
> （二）制定灭火和应急疏散预案，定期开展灭火、救生技能训练，每年至少进行一次以消防设施和器材使用、灭火及安全疏散为重点的消防演练；
> （三）每年按照规定对共用消防设施进行检测，定期维护、保养，确保消防设施完好有效；
> （四）每日进行防火巡查，每月至少开展一次防火检查，及时消除火灾隐患；对无法消除的火灾隐患，及时报告消防救援机构和业主委员会；
> （五）及时劝阻、制止违反消防安全法律法规的行为；劝阻、制止无效的，及时向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告；
> （六）法律法规规定的其他消防安全责任。
> 未聘请物业服务人的居民住宅区，乡镇人民政府、街道办事处应当指导居（村）民委员会组织业主、物业使用人参照前款规定做好居民住宅区的消防安全管理。

[第 6 条 · 未聘请物业服务人的管理指导程序 · 查看 Lean 形式化](宜春市居民住宅区消防安全管理若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未聘请物业服务人的管理指导程序。未聘请物业服务人时，乡镇政府和街道办事处负有指导居村委会组织管理的义务 -/
def localGuidanceDuty (residentialCommunity hiredProvider : Bool) : Bool :=
  residentialCommunity && !hiredProvider

theorem guidanceWithoutProvider : localGuidanceDuty true false = true := by decide

example : localGuidanceDuty true false = true := by decide
example : localGuidanceDuty true true = false := by decide
```

</details>

> 第八条　新建居民住宅区，建设单位应当按照消防安全有关规定配置消防设施、器材。
> 既有居民住宅区未配置消防设施、器材的，由县（市、区）人民政府组织有关部门和乡镇人民政府、街道办事处编制改造计划，并组织实施。

[第 8 条 · 既有住宅区改造计划 · 查看 Lean 形式化](宜春市居民住宅区消防安全管理若干规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有住宅区改造计划。既有住宅区未配置消防设施器材时，县级政府组织编制及实施改造计划 -/
def retrofitPlanningDuty (existingCommunity equipped : Bool) : Bool :=
  existingCommunity && !equipped

theorem equippedCommunityDoesNotTriggerPlan (existing : Bool) : retrofitPlanningDuty existing true = false := by
  cases existing <;> decide

example : retrofitPlanningDuty true false = true := by decide
example : retrofitPlanningDuty true true = false := by decide
```

</details>

> 第十一条　任何单位和个人不得在居民住宅区内实施下列行为：
> （一）损坏、挪用或者擅自拆除、停用消防设施、器材；
> （二）埋压、圈占、遮挡消火栓或者占用防火间距；
> （三）擅自关闭消防水源；
> （四）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高作业场地；
> （五）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放易燃可燃物品、杂物；
> （六）将常闭式防火门处于常开状态；
> （七）违反规定停放电动自行车或者为电动自行车充电；
> （八）法律法规规定的其他影响消防安全的行为。

[第 11 条 · 居民住宅区电动自行车停车及充电管理 · 查看 Lean 形式化](宜春市居民住宅区消防安全管理若干规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区电动自行车停车及充电管理。禁止在住宅区违反规定停放或充电 -/
def bikeConductProhibited (residentialCommunity improperParking improperCharging : Bool) : Bool :=
  residentialCommunity && (improperParking || improperCharging)

theorem improperParkingProhibited (charging : Bool) : bikeConductProhibited true true charging = true := by
  cases charging <;> decide

example : bikeConductProhibited true false true = true := by decide
example : bikeConductProhibited true false false = false := by decide
```

</details>

> 第十三条　本规定自2026年5月1日起施行。

[第 13 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [宜春市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c)

索引公布日 2020-12-08，施行日 2021-01-01。

> 第二十二条　鼓励个人无偿献血，无偿捐献人体细胞、人体组织、人体器官、遗体。
> 无偿献血、无偿捐献人体细胞、人体组织、人体器官、遗体的，本人及其亲属依照法律、法规的规定享受优待或者礼遇。

[第 22 条 · 第22条，无偿捐献的鼓励及依法优待或礼遇 · 查看 Lean 形式化](宜春市文明行为促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第22条，无偿捐献的鼓励及依法优待或礼遇。鼓励个人无偿献血或捐献人体细胞、组织、器官、遗体；本人及亲属依照法律、法规享受优待或礼遇 -/
inductive DonationKind where
  | blood | humanCells | humanTissue | humanOrgans | body | other
  deriving DecidableEq

def encouragesDonation (kind : DonationKind) (gratuitous : Bool) : Bool :=
  match kind with
  | .blood | .humanCells | .humanTissue | .humanOrgans | .body => gratuitous
  | .other => false

def donationCourtesy (kind : DonationKind)
    (gratuitous donor relative providedByLaw : Bool) : Bool :=
  encouragesDonation kind gratuitous && ((donor || relative) && providedByLaw)

theorem donationCourtesy_iff (kind : DonationKind)
    (gratuitous donor relative providedByLaw : Bool) :
    donationCourtesy kind gratuitous donor relative providedByLaw = true ↔
      encouragesDonation kind gratuitous = true ∧
        (donor = true ∨ relative = true) ∧ providedByLaw = true := by
  simp [donationCourtesy, Bool.and_eq_true, Bool.or_eq_true]

example : donationCourtesy .blood true false true true = true := by decide
example : donationCourtesy .body true true false true = true := by decide
example : donationCourtesy .humanCells false true false true = false := by decide
example : donationCourtesy .humanTissue true true false false = false := by decide
example : donationCourtesy .humanOrgans true false false true = false := by decide
example : donationCourtesy .other true true false true = false := by decide
```

</details>

> 第三十三条　单位和个人有权通过口头、信函、电子邮件、拨打12345政府服务热线等方式投诉、举报不文明行为，对不履行或者不适当履行文明行为促进工作职责的单位及其工作人员，提出意见和建议。
> 接到投诉、举报和意见建议的部门，应当依法及时调查处理，对举报人、投诉人的身份信息等应当予以保密。

[第 33 条 · 接到不文明行为投诉或者举报的部门 · 查看 Lean 形式化](宜春市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接到不文明行为投诉或者举报的部门。部门应当依法及时调查处理，并对投诉人、举报人的身份信息等予以保密。 -/
def complaintOrReportDuties (receivedComplaint receivedReport : Bool) : Bool × Bool :=
  let duty := receivedComplaint || receivedReport
  (duty, duty)

theorem reportTriggersInvestigationAndConfidentiality (receivedComplaint : Bool) :
    complaintOrReportDuties receivedComplaint true = (true, true) := by
  cases receivedComplaint <;> rfl

example : complaintOrReportDuties true false = (true, true) := rfl
example : complaintOrReportDuties false false = (false, false) := rfl
```

</details>

> 第三十六条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。

[第 36 条 · 违反本条例实施的不文明行为，限不予行政处罚分支 · 查看 Lean 形式化](宜春市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例实施的不文明行为，限不予行政处罚分支。违法行为轻微、及时纠正且未造成危害后果的，不予行政处罚。 -/
def qualifiesForNoPenalty (minor correctedPromptly causedHarm : Bool) : Bool :=
  minor && correctedPromptly && !causedHarm

theorem harmBlocksThisNoPenaltyGround (minor correctedPromptly : Bool) :
    qualifiesForNoPenalty minor correctedPromptly true = false := by
  simp [qualifiesForNoPenalty]

example : qualifiesForNoPenalty true true false = true := rfl
example : qualifiesForNoPenalty true false false = false := rfl
```

</details>

### [宜春市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1)

索引公布日 2025-03-31，施行日 2025-05-01。

> 第三条　爱国卫生工作坚持以人民健康为中心，遵循党委领导、政府主导、部门协作、属地管理、全民参与、预防为主、群防群控、社会监督、共建共享的原则。

[第 3 条 · 爱国卫生工作的治理原则 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生工作的治理原则。部门协作、全民参与及社会监督均为治理原则 -/
def governancePrinciples (cooperation participation oversight : Bool) : Bool :=
  cooperation && participation && oversight

theorem socialOversightRequired (c p : Bool) : governancePrinciples c p false = false := by
  cases c <;> cases p <;> decide

example : governancePrinciples true true true = true := by decide
example : governancePrinciples true true false = false := by decide
```

</details>

> 第十二条　新闻媒体应当开展健康知识宣传，开设健康教育栏目；在发生重大传染病疫情等突发公共卫生事件、自然灾害时，依法及时发布相关信息，正确引导健康防疫舆论导向，配合做好健康教育工作。
> 机场、车站、码头、图书馆、影剧院、宾馆、商场超市、商业街区、广场、公园、旅游景区等公共场所，以及公共交通工具的经营管理单位，应当按照有关规定利用其设置或者管理的广告牌、宣传栏、公共视听载体等设施，开展健康知识宣传。

[第 12 条 · 公共场所及公共交通运营管理方宣传责任 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所及公共交通运营管理方宣传责任。公共场所和公共交通的经营管理单位都应开展健康知识宣传 -/
def publicityDuty (publicVenue publicTransit : Bool) : Bool :=
  publicVenue || publicTransit

theorem transitOperatorHasPublicityDuty (venue : Bool) : publicityDuty venue true = true := by
  cases venue <;> decide

example : publicityDuty false true = true := by decide
example : publicityDuty false false = false := by decide
```

</details>

> 第十五条　发生重大传染病等突发公共卫生事件、自然灾害时，公民应当遵守政府及其有关部门依法采取的预防控制措施，做好个人防护，主动参与群防群控。

[第 15 条 · 自然灾害期间公民遵守依法采取的行政措施 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然灾害期间公民遵守依法采取的行政措施。发生自然灾害时公民应遵守政府及有关部门依法采取的预防控制措施 -/
def disasterComplianceDuty (naturalDisaster lawfulMeasure : Bool) : Bool :=
  naturalDisaster && lawfulMeasure

theorem lawfulMeasureRequired (d : Bool) : disasterComplianceDuty d false = false := by
  cases d <;> decide

example : disasterComplianceDuty true true = true := by decide
example : disasterComplianceDuty true false = false := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府卫生健康主管部门应当组织开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，每年至少开展两次病媒生物杀灭活动，将病媒生物的密度控制在国家规定的标准范围内，防止病媒生物传播疾病的发生和流行。

[第 21 条 · 组织工作主管层级 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织工作主管层级。市、县级人民政府卫生健康主管部门承担组织工作责任 -/
def organizationDuty (cityHealthAuthority countyHealthAuthority : Bool) : Bool :=
  cityHealthAuthority || countyHealthAuthority

theorem countyHealthAuthorityOrganizes (city : Bool) : organizationDuty city true = true := by
  cases city <;> decide

example : organizationDuty false true = true := by decide
example : organizationDuty false false = false := by decide
```

</details>

> 第二十四条　医疗卫生机构、学校、住宅小区、旅游景区、游乐场、宾馆、商场超市、机场、车站、港口、公园等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、禽畜养殖场、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站等易孳生病媒生物的场所，其经营者或者管理者应当经常性开展病媒生物杀灭活动。

[第 24 条 · 场所经营者、管理者责任范围 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所经营者、管理者责任范围。条文所列场所的经营者或者管理者为义务主体 -/
def venueResponsibility (listedVenue operator manager : Bool) : Bool :=
  listedVenue && (operator || manager)

theorem managerHasResponsibility (operator : Bool) : venueResponsibility true operator true = true := by
  cases operator <;> decide

example : venueResponsibility true false true = true := by decide
example : venueResponsibility false false true = false := by decide
```

</details>

> 第二十五条　从事病媒生物预防控制的作业人员应当具备专业知识和技能。
> 病媒生物预防控制应当使用符合国家有关规定的药物、器械，禁止使用违禁或者伪劣药物，保证用药安全合理，减少对人体健康和自然环境的影响。

[第 25 条 · 作业人员资质的一般条件 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作业人员资质的一般条件。作业人员须同时具备专业知识和技能 -/
def workerQualification (knowledge skill : Bool) : Bool :=
  knowledge && skill

theorem professionalSkillRequired (knowledge : Bool) : workerQualification knowledge false = false := by
  cases knowledge <;> decide

example : workerQualification true true = true := by decide
example : workerQualification true false = false := by decide
```

</details>

> 第三十一条　本条例所称病媒生物，指能够将病原体从人或者其他动物传播给人的生物，如鼠、蝇、蚊、蟑螂等。

[第 31 条 · 全文 · 查看 Lean 形式化](宜春市爱国卫生条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。法定病媒生物定义要求将病原体由人或其他动物传播给人。 -/
def vectorDefinition31 (biologicalOrganism sourceHuman sourceOtherAnimal transmitsPathogen targetHuman : Bool) : Bool := biologicalOrganism && (sourceHuman || sourceOtherAnimal) && transmitsPathogen && targetHuman
theorem vectorDefinition31Positive : vectorDefinition31 true false true true true = true := rfl
example : vectorDefinition31 true false true true true = true := rfl
example : vectorDefinition31 true false true true false = false := rfl
```

</details>

### [宜春市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9)

索引公布日 2023-12-15，施行日 2023-12-15。

> 第六条　市、县（市、区）城市管理主管部门是本行政区域内生活垃圾分类管理的主管部门，负责生活垃圾管理工作的督促指导以及生活垃圾分类、投放、收集、运输、处置的监督管理等工作。
> 其他相关部门按照以下职责，协同做好生活垃圾管理工作：
> （一）发展改革主管部门负责生活垃圾分类投放、收集、运输和处置等设施项目的立项审批等工作；
> （二）自然资源主管部门负责将生活垃圾分类设施建设内容纳入相关规划，督促相关新建项目建设开发单位配套建设生活垃圾分类设施，保障生活垃圾分类处理设施的建设用地等工作；
> （三）住房和城乡建设主管部门负责生活垃圾分类收集、处置设备设施的建设，督促物业服务企业开展生活垃圾分类工作，将生活垃圾分类管理纳入物业服务企业的信用管理体系等工作；
> （四）生态环境主管部门负责生活垃圾污染环境防治的监督管理等工作；
> （五）商务主管部门负责可回收物回收利用的监督管理和农贸市场、大型商超生活垃圾减量的推进工作；
> （六）教育主管部门负责中小学校、幼儿园生活垃圾减量分类知识的普及宣传等工作；
> （七）文化广电新闻旅游主管部门负责旅行社、导游等从事旅游行业的单位和个人生活垃圾源头减量和分类的宣传教育工作；
> （八）财政、公安、交通运输、农业农村、水利、应急管理、市场监督管理、科技、机关事务管理等部门按照法律、法规、规章以及本级人民政府确定的职责，做好生活垃圾分类管理的相关工作。

[第 6 条 · 生活垃圾分类属地主管部门 · 查看 Lean 形式化](宜春市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类属地主管部门。市、县级城市管理主管部门负责本行政区域内的生活垃圾分类管理 -/
def classificationAuthority (cityOrCountyUrbanManagement withinJurisdiction : Bool) : Bool :=
  cityOrCountyUrbanManagement && withinJurisdiction

theorem classificationAuthorityIsTerritorial (authority : Bool) : classificationAuthority authority false = false := by
  cases authority <;> decide

example : classificationAuthority true true = true := by decide
example : classificationAuthority true false = false := by decide
```

</details>

> 第十七条　推行净菜上市、洁净农副产品进城，鼓励农贸市场果皮菜叶就地资源化处置。

[第 17 条 · 农贸市场果皮菜叶的就地资源化鼓励 · 查看 Lean 形式化](宜春市生活垃圾分类管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场果皮菜叶的就地资源化鼓励。农贸市场果皮菜叶就地资源化处置属于鼓励事项 -/
def onSiteRecoveryEncouraged (farmersMarket produceScraps onSite : Bool) : Bool :=
  farmersMarket && produceScraps && onSite

theorem encouragementRequiresOnSite (market scraps : Bool) : onSiteRecoveryEncouraged market scraps false = false := by
  cases market <;> cases scraps <;> decide

example : onSiteRecoveryEncouraged true true true = true := by decide
example : onSiteRecoveryEncouraged true true false = false := by decide
```

</details>

> 第十九条　本市生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收和资源化利用的生活垃圾，包括纸类、塑料、玻璃、金属和纺织物等；
> （二）厨余垃圾，是指易腐烂的，含有机质的生活垃圾，包含：废弃的食材、剩菜剩饭、过期食品、瓜皮果核、茶渣等，超市、农贸市场、农产品批发市场废弃的蔬菜瓜果、腐肉、肉碎骨、水产品、畜禽内脏等；
> （三）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、废灯管、废油漆、废日用化学品和过期药品等；
> （四）其他垃圾，是指除去可回收物、厨余垃圾、有害垃圾之外的生活垃圾，包括厕纸、废弃卫生巾、一次性纸尿布、烟蒂和清扫渣土等。
> 鼓励有处置条件的区域和场所在前款规定的生活垃圾分类基础上进行更具体的分类。
> 农村应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器。

[第 19 条 · 农村分类收集容器设置 · 查看 Lean 形式化](宜春市生活垃圾分类管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村分类收集容器设置。农村分类设置厨余和其他垃圾收集容器，按需要集中设置可回收物、有害垃圾收集容器 -/
inductive RuralWasteCategory where
  | recyclable | food | hazardous | other

def ruralBinRequired (category : RuralWasteCategory) (centralCollectionNeeded : Bool) : Bool :=
  match category with
  | .food | .other => true
  | .recyclable | .hazardous => centralCollectionNeeded

theorem baseRuralBinsRequired (needed : Bool) :
    ruralBinRequired .food needed = true ∧ ruralBinRequired .other needed = true :=
  ⟨rfl, rfl⟩

example : ruralBinRequired .hazardous true = true := by decide
example : ruralBinRequired .recyclable false = false := by decide
```

</details>

> 第三十一条　生活垃圾应当采取下列方式进行分类处置：
> （一）可回收物由再生资源回收利用企业或者资源综合利用企业采用循环利用的方式进行处置；
> （二）厨余垃圾由具有经营许可证的处置单位采用生化处置等方式利用或者按规定就近就地自行处置；
> （三）有害垃圾由具有危险废物处置经营许可证的单位进行无害化处置，按照国家污染控制标准要求贮存，采取有效污染防治措施，防止产生二次污染；
> （四）其他垃圾由具有经营许可证的处置单位进行无害化焚烧，超过无害化焚烧能力或者因紧急情况不能焚烧的，可以进行应急卫生填埋。
> 前款规定的就近就地自行处置办法由市人民政府制定。
> 农村生活垃圾中的厨余垃圾，可以由村民自行收集采用沤肥等无害化方式处理；村民无法自行处理的，村民委员会或者乡（镇）人民政府可以根据实际情况，选用符合生态环境保护要求的方式进行处理，减少生活垃圾的外运量。

[第 31 条 · 就近就地自行处置办法制定权 · 查看 Lean 形式化](宜春市生活垃圾分类管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就近就地自行处置办法制定权。就近就地自行处置办法由市人民政府制定 -/
def nearbyDisposalRulemaker (isMunicipalGovernment withinRuleSubject : Bool) : Bool :=
  isMunicipalGovernment && withinRuleSubject

theorem municipalGovernmentMakesNearbyDisposalRules (subject : Bool) : nearbyDisposalRulemaker false subject = false := by
  cases subject <;> decide

example : nearbyDisposalRulemaker true true = true := by decide
example : nearbyDisposalRulemaker false true = false := by decide
```

</details>

> 第四十七条　本条例自2019年1月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](宜春市生活垃圾分类管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文给定施行起点为2019年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterOriginalStart (year month day : Nat) : Bool :=
  decide (20190101 ≤ year * 10000 + month * 100 + day)

theorem originalStartBoundary :
    onOrAfterOriginalStart 2019 1 1 = true ∧ onOrAfterOriginalStart 2018 12 31 = false := by
  decide

example : onOrAfterOriginalStart 2019 1 2 = true := by decide
example : onOrAfterOriginalStart 2018 12 30 = false := by decide
```

</details>

### [宜春市立法条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7)

索引公布日 2018-04-03，施行日 2018-04-03。

> 第四十条　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，对该法规案的审议即行终止。

[第 40 条 · 列入市人大常委会会议审议的法规案 · 查看 Lean 形式化](宜春市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入市人大常委会会议审议的法规案。重大问题较大分歧而搁置满两年，或暂不付表决且两年未再次列入议程，由主任会议报告，审议即行终止。 -/
def terminationRequired (underReview majorDisagreement voteDeferred relisted : Bool)
    (shelvedYears elapsedYears : Nat) : Bool :=
  underReview && ((majorDisagreement && decide (2 ≤ shelvedYears)) ||
    (voteDeferred && decide (2 ≤ elapsedYears) && !relisted))

theorem ShelvedForTwoYearsTriggersTermination :
    terminationRequired true true false false 2 0 = true := by decide

example : terminationRequired true false true false 0 2 = true := by decide
example : terminationRequired true true false false 1 0 = false := by decide
example : terminationRequired true false true true 0 2 = false := by decide
```

</details>

> 第四十四条　省人民代表大会常务委员会不予批准的法规，根据本市实际情况必须制定该法规的，依据本条例规定的程序重新提出、审议通过后，再报请省人民代表大会常务委员会批准。

[第 44 条 · 省人大常委会不予批准后仍须制定的法规 · 查看 Lean 形式化](宜春市立法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大常委会不予批准后仍须制定的法规。本市实际情况要求制定的，依条例程序重新提出并审议通过，再报省人大常委会批准。 -/
def resubmissionRequired (provincialApprovalDenied locallyNecessary
    procedurallyReintroduced adoptedOnReview : Bool) : Bool :=
  provincialApprovalDenied && locallyNecessary && procedurallyReintroduced && adoptedOnReview

theorem ReadoptionEnablesResubmission :
    resubmissionRequired true true true true = true := by decide

example : resubmissionRequired true true true true = true := by decide
example : resubmissionRequired true true true false = false := by decide
example : resubmissionRequired true false true true = false := by decide
```

</details>

> 第五十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 52 条 · 市人大或市人大常委会全体会议表决未通过的法规案 · 查看 Lean 形式化](宜春市立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大或市人大常委会全体会议表决未通过的法规案。提案人认为必须制定时，可以依法重新提出，列入议程由主席团或主任会议决定。市人大未通过的，须提请市人大审议决定。 -/
inductive FailedVoteBody where
  | assembly
  | standingCommittee

def mayReintroduce (failedPlenaryVote proposerDeemsNecessary followsProcedure : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsProcedure

def assemblyReviewRequired (body : FailedVoteBody) (reintroduced : Bool) : Bool :=
  match body with
  | .assembly => reintroduced
  | .standingCommittee => false

def mayEnterAgenda (reintroduced agendaAuthorityAgrees : Bool) : Bool :=
  reintroduced && agendaAuthorityAgrees

theorem AssemblyRejectionReturnsToAssembly :
    assemblyReviewRequired .assembly (mayReintroduce true true true) = true := by decide

example : mayEnterAgenda (mayReintroduce true true true) true = true := by decide
example : mayEnterAgenda (mayReintroduce true true true) false = false := by decide
example : mayReintroduce true false true = false := by decide
```

</details>

### [江西武功山风景名胜区——宜春明月山景区条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c)

索引公布日 2021-10-20，施行日 2022-01-01。

> 第二十二条　禁止对宜春明月山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。
> 宜春明月山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。

[第 22 条 · 对宜春明月山景区内水域实施截流、改向或者其他改变 · 查看 Lean 形式化](江西武功山风景名胜区——宜春明月山景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对宜春明月山景区内水域实施截流、改向或者其他改变。原则上禁止改变景区内水域，法律、行政法规另有规定的除外。 -/
def scenicWatersAlterationProhibited
    (withinScenicArea changesWater statutoryOrAdministrativeException : Bool) : Bool :=
  withinScenicArea && changesWater && !statutoryOrAdministrativeException

theorem alteringScenicWatersProhibitedWithoutException
    {withinScenicArea changesWater : Bool}
    (inArea : withinScenicArea = true) (alteration : changesWater = true) :
    scenicWatersAlterationProhibited withinScenicArea changesWater false = true := by
  simp [scenicWatersAlterationProhibited, inArea, alteration]

example : scenicWatersAlterationProhibited true true false = true := rfl
example : scenicWatersAlterationProhibited true true true = false := rfl
```

</details>

> 第三十五条　宜春明月山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，景区不得向旅游者强行出售通票、联票。

[第 35 条 · 宜春明月山景区统一制式通票和联票的定价 · 查看 Lean 形式化](江西武功山风景名胜区——宜春明月山景区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宜春明月山景区统一制式通票和联票的定价。通票、联票的价格不得高于各单项票价格之和。 -/
def satisfiesPackageTicketPriceCap (packagePrice : Nat) (individualPrices : List Nat) : Prop :=
  packagePrice ≤ individualPrices.sum

theorem priceAboveIndividualSumViolatesCap (packagePrice : Nat) (individualPrices : List Nat)
    (aboveCap : individualPrices.sum < packagePrice) :
    ¬ satisfiesPackageTicketPriceCap packagePrice individualPrices :=
  Nat.not_le_of_lt aboveCap

example : satisfiesPackageTicketPriceCap 10 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide
example : ¬ satisfiesPackageTicketPriceCap 11 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宜春市住宅物业管理条例](原文/宜春市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 分项义务](条文补录301.lean#L36) · [第 7 条 · 分项义务](条文补录301.lean#L62) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 支持事项](条文补录1501.lean#L26) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L14) · [16](宜春市住宅物业管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 日数余量](条文补录001.lean#L31) · [第 23 条 · 按项核对权利行使](条文补录9301.lean#L29) · [第 24 条 · 分项义务](条文补录301.lean#L83) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 日数余量](条文补录001.lean#L50) · [第 27 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 28 条 · 公示公开要求](条文补录2401.lean#L24) · [第 29 条 · 日数余量](条文补录001.lean#L66) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 分项义务](条文补录301.lean#L108) · [第 32 条 · 任一情形](条文补录001.lean#L91) · [第 33 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 34 条 · 逐年办理](条文补录1201.lean#L13) · [第 35 条 · 列举情形之一](条文补录301.lean#L128) · [第 36 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 37 条 · 日数余量](条文补录001.lean#L109) · [第 38 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 40 条 · 分项义务](条文补录301.lean#L149) · [第 41 条 · 禁止行为](条文补录001.lean#L136) · [第 42 条 · 适用语境与履行义务](条文补录14202.lean#L11) · [第 43 条 · 日数余量](条文补录001.lean#L158) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 46 条 · 日数余量](条文补录001.lean#L172) · [第 47 条 · 数量上限](条文补录101.lean#L13) · [第 48 条 · 禁止行为](条文补录001.lean#L192) · [第 49 条 · 条件义务](条文补录401.lean#L28) · [50](宜春市住宅物业管理条例.lean#L27) · [第 51 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L27) · [53](宜春市住宅物业管理条例.lean#L53) · [第 54 条 · 义务](行为规范001.lean#L24) · [第 55 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 57 条 · 罚款区间](条文补录001.lean#L217) · [第 58 条 · 罚款区间](条文补录001.lean#L231) · [第 59 条 · 任一情形](条文补录001.lean#L244) · [第 60 条 · 法律法规转致](条文补录1001.lean#L26) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宜春市城区农贸市场管理条例](原文/宜春市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [9](宜春市城区农贸市场管理条例.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L39) · [第 13 条 · 日数余量](条文补录001.lean#L319) · [第 14 条 · 并列原则核对](条文补录1401.lean#L39) · [第 15 条 · 全部条件](条文补录001.lean#L333) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 数量下限](条文补录101.lean#L25) · [第 18 条 · 分项义务](条文补录301.lean#L175) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 21 条 · 清单义务适用](条文补录2001.lean#L13) · [22](宜春市城区农贸市场管理条例.lean#L46) · [第 23 条 · 提前量](条文补录101.lean#L47) · [第 24 条 · 制定文件](条文补录1601.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 并列两项任务](条文补录1101.lean#L52) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 29 条 · 罚款区间](条文补录001.lean#L349) · [第 30 条 · 罚款区间](条文补录001.lean#L364) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L377) |
| [宜春市城市市容和环境卫生管理条例](原文/宜春市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L198) · [3](宜春市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L214) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 12 条 · 标准规范核对](条文补录1401.lean#L52) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 两项禁止](条文补录601.lean#L53) · [第 16 条 · 义务](行为规范001.lean#L54) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 18 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L30) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 禁止](行为规范001.lean#L62) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 27 条 · 禁止行为](条文补录001.lean#L390) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 分项义务](条文补录301.lean#L235) · [第 30 条 · 规定要求核对](条文补录1401.lean#L65) · [第 31 条 · 及时办理](条文补录1201.lean#L65) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L412) · [第 34 条 · 罚款区间](条文补录001.lean#L427) · [第 35 条 · 罚款区间](数值规则.lean#L39) · [第 36 条 · 罚款上限](条文补录101.lean#L58) · [第 37 条 · 罚款区间](条文补录001.lean#L440) · [第 38 条 · 罚款区间](条文补录001.lean#L458) · [第 39 条 · 罚款区间](条文补录001.lean#L471) · [第 40 条 · 罚款区间](条文补录001.lean#L485) · [第 41 条 · 罚款区间](条文补录001.lean#L498) · [第 42 条 · 罚款区间](条文补录001.lean#L515) · [第 43 条 · 罚款区间](条文补录001.lean#L529) · [第 44 条 · 罚款区间](条文补录001.lean#L546) · [第 45 条 · 罚款区间](条文补录001.lean#L559) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宜春市居民住宅区消防安全管理若干规定](原文/宜春市居民住宅区消防安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11) | 13 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [4](宜春市居民住宅区消防安全管理若干规定.lean#L11) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [6](宜春市居民住宅区消防安全管理若干规定.lean#L31) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [8](宜春市居民住宅区消防安全管理若干规定.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [11](宜春市居民住宅区消防安全管理若干规定.lean#L66) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L104) · [13](施行日期.lean#L1) |
| [宜春市文明行为促进条例](原文/宜春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 禁止行为](条文补录001.lean#L573) · [第 11 条 · 禁止行为](条文补录001.lean#L591) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 13 条 · 禁止行为](条文补录001.lean#L610) · [第 14 条 · 禁止行为](条文补录001.lean#L630) · [第 15 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L649) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [22](宜春市文明行为促进条例.lean#L53) · [第 23 条 · 鼓励事项](条文补录1501.lean#L82) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 26 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 30 条 · 并列两项任务](条文补录1101.lean#L104) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L40) · [33](宜春市文明行为促进条例.lean#L11) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 35 条 · 罚款区间](数值规则.lean#L52) · [36](宜春市文明行为促进条例.lean#L28) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 38 条 · 何时开始施行](条文补录14201.lean#L42) |
| [宜春市爱国卫生条例](原文/宜春市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L288) · [3](宜春市爱国卫生条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 办理管理主体](条文补录2201.lean#L25) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 并列三项任务](条文补录1101.lean#L117) · [第 10 条 · 加强工作](条文补录1701.lean#L64) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L77) · [12](宜春市爱国卫生条例.lean#L25) · [第 13 条 · 开展活动](条文补录1701.lean#L77) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L39) · [15](宜春市爱国卫生条例.lean#L40) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 并列三项任务](条文补录1101.lean#L130) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 并列原则核对](条文补录1401.lean#L91) · [第 20 条 · 适用语境与履行义务](条文补录14202.lean#L28) · [21](宜春市爱国卫生条例.lean#L54) · [第 22 条 · 并列义务](条文补录401.lean#L158) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L90) · [24](宜春市爱国卫生条例.lean#L68) · [25](宜春市爱国卫生条例.lean#L82) · [第 26 条 · 并列两项任务](条文补录1101.lean#L143) · [第 27 条 · 督促职责核对](条文补录2801.lean#L52) · [第 28 条 · 及时办理](条文补录1201.lean#L78) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L130) · [31](宜春市爱国卫生条例.lean#L107) · [第 32 条 · 何时开始施行](条文补录001.lean#L758) |
| [宜春市生活垃圾分类管理条例](原文/宜春市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 决定审批主体](条文补录2201.lean#L38) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L156) · [6](宜春市生活垃圾分类管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 义务](行为规范001.lean#L122) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 结合情形核对](条文补录2701.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 并列两项任务](条文补录1101.lean#L182) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 办理程度核对](条文补录2501.lean#L52) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [17](宜春市生活垃圾分类管理条例.lean#L34) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L91) · [19](宜春市生活垃圾分类管理条例.lean#L48) · [第 20 条 · 义务](行为规范001.lean#L126) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L130) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 决定审批主体](条文补录2201.lean#L51) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 26 条 · 会同办理](条文补录1201.lean#L104) · [第 27 条 · 数量上限](条文补录101.lean#L72) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 及时办理](条文补录1201.lean#L117) · [31](宜春市生活垃圾分类管理条例.lean#L74) · [第 32 条 · 标准规范核对](条文补录1401.lean#L104) · [第 33 条 · 分项义务](条文补录301.lean#L304) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 36 条 · 主体许可行为](条文补录901.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L134) · [第 38 条 · 及时办理](条文补录1201.lean#L130) · [第 39 条 · 可选会同办理环节](条文补录7501.lean#L11) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 42 条 · 罚款区间](条文补录001.lean#L771) · [第 43 条 · 罚款区间](数值规则.lean#L78) · [第 44 条 · 罚款区间](条文补录001.lean#L784) · [第 45 条 · 罚款区间](条文补录001.lean#L802) · [第 46 条 · 法律法规转致](条文补录1001.lean#L156) · [47](宜春市生活垃圾分类管理条例.lean#L94) |
| [宜春市立法条例](原文/宜春市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L141) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 11 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L37) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L65) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 23 条 · 过半数](条文补录101.lean#L91) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 31 条 · 工作日数余量](条文补录001.lean#L816) · [第 32 条 · 条件义务](条文补录401.lean#L197) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 报告报送要求](条文补录2401.lean#L50) · [第 35 条 · 数量下限](条文补录101.lean#L104) · [第 36 条 · 义务](行为规范001.lean#L145) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 38 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 39 条 · 过半数](条文补录101.lean#L115) · [40](宜春市立法条例.lean#L11) · [第 41 条 · 期限余量](数值规则.lean#L91) · [第 42 条 · 条件义务](条文补录401.lean#L210) · [第 43 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [44](宜春市立法条例.lean#L28) · [第 45 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 47 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 48 条 · 过半数](条文补录101.lean#L131) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [第 51 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [52](宜春市立法条例.lean#L44) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 55 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 56 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 57 条 · 条件义务](条文补录401.lean#L223) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 59 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [江西武功山风景名胜区——宜春明月山景区条例](原文/江西武功山风景名胜区——宜春明月山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范001.lean#L152) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L156) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 条件义务](条文补录401.lean#L236) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 会同办理](条文补录1201.lean#L143) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 须事先取得批准](条文补录1301.lean#L117) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 16 条 · 两项禁止](条文补录601.lean#L79) · [第 17 条 · 制定文件](条文补录1601.lean#L142) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 主体权利行使](条文补录901.lean#L38) · [第 20 条 · 适用语境与履行义务](条文补录14202.lean#L45) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [22](江西武功山风景名胜区——宜春明月山景区条例.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L156) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 27 条 · 义务](行为规范001.lean#L160) · [第 28 条 · 明示途径核对](条文补录2701.lean#L51) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 33 条 · 主体许可行为](条文补录901.lean#L51) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [35](江西武功山风景名胜区——宜春明月山景区条例.lean#L30) · [第 36 条 · 义务](行为规范001.lean#L164) · [第 37 条 · 义务](行为规范001.lean#L168) · [第 38 条 · 罚款区间](数值规则.lean#L104) · [第 39 条 · 罚款区间](条文补录001.lean#L831) · [第 40 条 · 罚款区间](条文补录001.lean#L848) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 42 条 · 何时开始施行](条文补录001.lean#L861) |
| [宜春市四方井水库饮用水水源保护条例](原文/宜春市四方井水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 及时办理](条文补录1201.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L39) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L259) · [第 14 条 · 禁止行为](条文补录001.lean#L277) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L47) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 罚款区间](条文补录001.lean#L293) · [第 21 条 · 罚款区间](数值规则.lean#L26) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 何时开始施行](条文补录001.lean#L306) |
| [宜春市温汤地热水资源保护条例](原文/宜春市温汤地热水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 7 条 · 职责分工事项](条文补录801.lean#L86) · [第 8 条 · 义务](行为规范001.lean#L87) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L91) · [第 11 条 · 禁止行为](条文补录001.lean#L668) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 13 条 · 禁止行为](条文补录001.lean#L684) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L95) · [第 17 条 · 分项义务](条文补录301.lean#L269) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L99) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L107) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L111) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 27 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L703) · [第 30 条 · 罚款区间](数值规则.lean#L65) · [第 31 条 · 罚款区间](条文补录001.lean#L718) · [第 32 条 · 罚款区间](条文补录001.lean#L732) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 35 条 · 何时开始施行](条文补录001.lean#L745) |
