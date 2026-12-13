# 吉林市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **42 件**。其中 42 件合计 **1,640 条**，0 件条数待核。已开始 42 件，含 1368 条规则和 31 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吉林市中小学校校园校舍管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e)

索引公布日 2017-08-18，施行日 2017-10-01。

> 第十七条　任何部门、单位和个人不得擅自将校园校舍出卖、转让、抵押、兑换、出租等，确需改变使用性质或转变产权关系的，须经市、县（市）教育行政部门同意，报经本级人民政府批准，方可办理有关手续。

[第 17 条 · 确需改变使用性质或产权的手续 · 查看 Lean 形式化](吉林市中小学校校园校舍管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需改变使用性质或产权的手续。确需改变校园校舍使用性质或转变产权关系时，办理手续前须取得教育行政部门同意和本级政府批准 -/
def CampusChangeProcedureReady (useChangeNeeded ownershipChangeNeeded educationConsent
    governmentApproval : Bool) : Prop :=
  (useChangeNeeded = true ∨ ownershipChangeNeeded = true) ∧
    educationConsent = true ∧ governmentApproval = true

theorem campusChangeRequiresBothApprovals
    (useChangeNeeded ownershipChangeNeeded educationConsent governmentApproval : Bool)
    (ready : CampusChangeProcedureReady useChangeNeeded ownershipChangeNeeded educationConsent
      governmentApproval) :
    educationConsent = true ∧ governmentApproval = true :=
  ready.2

example : CampusChangeProcedureReady false true true true := by
  simp [CampusChangeProcedureReady]
example : ¬ CampusChangeProcedureReady true false true false := by
  simp [CampusChangeProcedureReady]
```

</details>

### [吉林市人民代表大会专门委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470)

索引公布日 2023-08-08，施行日 2023-08-08。

> 第十九条　专门委员会实行例会制。专门委员会会议，一般每季度举行一次。必要时，可随时召集。
> 专门委员会二分之一以上的组成人员提议召开专门委员会会议，主任委员应当召集。

[第 19 条 · 第二款 · 查看 Lean 形式化](吉林市人民代表大会专门委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。达到组成人员二分之一的成员提议召开会议时，主任委员应当召集 -/
def CommitteeMembersTriggerMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 2 * proposers

theorem oddCommitteeFloorHalfFallsShort (half : Nat) :
    ¬ CommitteeMembersTriggerMeeting (2 * half + 1) half := by
  unfold CommitteeMembersTriggerMeeting
  omega

example : CommitteeMembersTriggerMeeting 6 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : ¬ CommitteeMembersTriggerMeeting 7 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : CommitteeMembersTriggerMeeting 7 4 := by
  unfold CommitteeMembersTriggerMeeting
  decide
```

</details>

### [吉林市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2)

索引公布日 2019-04-10，施行日 2019-04-10。

> 第十条　市人民代表大会举行会议时，市人民代表大会代表应当出席，因病或者其他特殊原因不能出席的，必须向代表团召集人请假，并由代表团书面报告大会秘书处。
> 未经批准两次不出席会议的，其代表资格终止。

[第 10 条 · 未经批准缺席会议 · 查看 Lean 形式化](吉林市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经批准缺席会议。市人大代表未经批准两次不出席会议，其代表资格终止。 -/
def mandateEndsForUnapprovedAbsence (unapprovedAbsences : Nat) : Bool :=
  decide (2 ≤ unapprovedAbsences)

theorem mandateEndsAtTwoUnapprovedAbsences (unapprovedAbsences : Nat)
    (threshold : 2 ≤ unapprovedAbsences) :
    mandateEndsForUnapprovedAbsence unapprovedAbsences = true := by
  simp [mandateEndsForUnapprovedAbsence, threshold]

example : mandateEndsForUnapprovedAbsence 2 = true := by decide
example : mandateEndsForUnapprovedAbsence 1 = false := by decide
```

</details>

> 第三十二条　主席团、各政党组织、人民团体或者代表联合提名的全部候选人名单，应提交代表团酝酿协商，如果提名的候选人人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，主席团确定正式候选人名单。

[第 32 条 · 超过差额数的候选人预选 · 查看 Lean 形式化](吉林市人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超过差额数的候选人预选。提名人数超过选举办法规定的差额数时，由主席团提交代表酝酿讨论后进行预选。 -/
def candidatePreselectionRequired (nominationCount prescribedCount : Nat) : Bool :=
  decide (prescribedCount < nominationCount)

theorem candidatePreselectionRequiresStrictExcess (nominationCount prescribedCount : Nat)
    (withinCount : nominationCount ≤ prescribedCount) :
    candidatePreselectionRequired nominationCount prescribedCount = false := by
  simp [candidatePreselectionRequired, Nat.not_lt.mpr withinCount]

example : candidatePreselectionRequired 6 5 = true := by decide
example : candidatePreselectionRequired 5 5 = false := by decide
```

</details>

### [吉林市人民防空工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十一条　结合民用建筑修建防空地下室的，必须列入该建设项目计划，所需资金应纳入建设项目的总投资计划。

[第 11 条 · 建设项目计划与总投资计划 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目计划与总投资计划。结合民用建筑修建防空地下室时，建设事项和所需资金分别纳入项目计划和总投资计划。 -/
def planningRequirementsSatisfied
    (builtWithCivilBuilding includedInProjectPlan includedInTotalInvestmentPlan : Bool) : Bool :=
  !builtWithCivilBuilding || (includedInProjectPlan && includedInTotalInvestmentPlan)

theorem projectPlanAloneInsufficient :
    planningRequirementsSatisfied true true false = false := rfl

example : planningRequirementsSatisfied true true true = true := rfl
example : planningRequirementsSatisfied true false true = false := rfl
example : planningRequirementsSatisfied false false false = true := rfl
```

</details>

> 第二十七条　使用公用人防工程设施的，须经人防主管部门批准，签订使用合同。使用单位人防工程设施的，须经人防主管部门审查同意。
> 未经人防主管部门批准，任何单位和个人不得转让和转租公用人防工程设施。

[第 27 条 · 设施使用手续 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施使用手续。公用设施使用须经主管部门批准并签订合同，单位设施使用须经主管部门审查同意。 -/
inductive FacilityOwnership where
  | publicFacility | unitFacility

def useProceduresSatisfied (ownership : FacilityOwnership)
    (approved reviewedAndAgreed contractSigned : Bool) : Bool :=
  match ownership with
  | .publicFacility => approved && contractSigned
  | .unitFacility => reviewedAndAgreed

theorem publicUseApprovalRequiresContract (reviewedAndAgreed : Bool) :
    useProceduresSatisfied .publicFacility true reviewedAndAgreed false = false := rfl

example : useProceduresSatisfied .publicFacility true false true = true := rfl
example : useProceduresSatisfied .publicFacility false true true = false := rfl
example : useProceduresSatisfied .unitFacility false true false = true := rfl
example : useProceduresSatisfied .unitFacility true false true = false := rfl
```

</details>

> 第三十三条　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，依照有关法律规定予以强制执行。

[第 33 条 · 处罚决定救济及强制执行条件 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚决定救济及强制执行条件。当事人不服处罚决定可依法申请复议或提起诉讼；逾期未申请复议、未提起诉讼且未履行决定时依法强制执行。 -/
def defaultEnforcementConditions
    (deadlineExpired requestedReconsideration broughtLitigation complied : Bool) : Bool :=
  deadlineExpired && !requestedReconsideration && !broughtLitigation && !complied

theorem reconsiderationPrecludesDefaultEnforcement
    (deadlineExpired broughtLitigation complied : Bool) :
    defaultEnforcementConditions deadlineExpired true broughtLitigation complied = false := by
  simp [defaultEnforcementConditions]

example : defaultEnforcementConditions true false false false = true := rfl
example : defaultEnforcementConditions true false true false = false := rfl
example : defaultEnforcementConditions false false false false = false := rfl
example : defaultEnforcementConditions true false false true = false := rfl
```

</details>

### [吉林市国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十四条　市、县级人民政府作出房屋征收决定后，三日内在吉林市住房和城乡建设局网站和房屋征收范围内公告。公告应当载明下列事项：
> （一）征收的目的和依据；
> （二）征收的地点和范围；
> （三）征收补偿方案；
> （四）房屋征收实施单位名称；
> （五）行政复议、行政诉讼权利；
> （六）其他应当公告的事项；

[第 14 条 · 征收决定作出后的公告时限、渠道与事项 · 查看 Lean 形式化](吉林市国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收决定作出后的公告时限、渠道与事项。三日内在指定网站和征收范围内公告，并载明法定事项。 -/
def completeNotice (days : Nat) (onWebsite inArea purposeAndBasis locationAndScope
    compensationPlan implementationUnit reviewAndLitigation otherRequiredItems : Bool) : Prop :=
  days ≤ 3 ∧ onWebsite = true ∧ inArea = true ∧ purposeAndBasis = true ∧
    locationAndScope = true ∧ compensationPlan = true ∧ implementationUnit = true ∧
    reviewAndLitigation = true ∧ otherRequiredItems = true

theorem notice_has_both_channels {days : Nat} {website area purpose location plan unit rights other : Bool}
    (h : completeNotice days website area purpose location plan unit rights other) :
    website = true ∧ area = true := ⟨h.2.1, h.2.2.1⟩

example : completeNotice 3 true true true true true true true true := by
  unfold completeNotice
  decide
example : ¬ completeNotice 3 true false true true true true true true := by
  unfold completeNotice
  decide
```

</details>

> 第三十条　新建用于产权调换的住宅房屋，设计户型的套内建筑面积，一室不得低于四十平方米，二室不得低于五十四平方米，三室不得低于六十九平方米。

[第 30 条 · 新建产权调换住宅的一室、二室、三室设计户型 · 查看 Lean 形式化](吉林市国有土地上房屋征收与补偿条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建产权调换住宅的一室、二室、三室设计户型。按户型确定套内建筑面积的最低值。 -/
inductive Layout where
  | oneRoom | twoRoom | threeRoom

def minimumArea : Layout → Nat
  | .oneRoom => 40
  | .twoRoom => 54
  | .threeRoom => 69

def meetsArea (layout : Layout) (squareMeters : Rat) : Prop :=
  (minimumArea layout : Rat) ≤ squareMeters

theorem two_room_minimum (area : Rat) : meetsArea .twoRoom area ↔ 54 ≤ area := by
  rfl

example : meetsArea .threeRoom 69 := by unfold meetsArea minimumArea; decide
example : ¬ meetsArea .twoRoom 53 := by unfold meetsArea minimumArea; decide
```

</details>

### [吉林市国民经济和社会发展计划审批监督条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce)

国家库快照版本 4028abcc612777930161282e6aea71ce。

> 第十四条　在市人民代表大会会议期间，市人民代表大会代表可以就国民经济和社会发展计划及计划执行中的有关问题提出询问，受询问的市人民政府及有关部门须在会议期间给予说明；代表十人以上联名，可以就计划及计划执行中的有关问题提出书面质询案，受质询的市人民政府及有关部门必须在会议期间给予答复。

[第 14 条 · 大会会议期间的书面质询 · 查看 Lean 形式化](吉林市国民经济和社会发展计划审批监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会会议期间的书面质询。关于计划或其执行的问题，由十名以上代表联名提出书面质询案时，受质询机关须在会议期间答复。 -/
def meetingReplyRequired (duringMeeting planRelated written : Bool) (signatories : Nat) : Bool :=
  duringMeeting && planRelated && written && decide (10 ≤ signatories)

theorem writtenInterpellationRequiresMeetingReply (signatories : Nat) (h : 10 ≤ signatories) :
    meetingReplyRequired true true true signatories = true := by
  simp [meetingReplyRequired, h]

example : meetingReplyRequired true true true 10 = true := by decide
example : meetingReplyRequired true true true 9 = false := by decide
example : meetingReplyRequired false true true 12 = false := by decide
```

</details>

> 第二十一条　市人民政府在年度国民经济和社会发展计划执行过程中，有下列情况之一的，应当按照法定程序提出调整：
> (一)主要计划指标需要调整的；
> (二)关系本市国民经济全局的重点建设项目，需要推迟或者取消的；
> (三)使用地方财力新安排重大建设项目的；
> (四)需要新增加指令性计划指标或者关系本市国民经济全局的重点建设项目的；
> (五)其他重大事项需要调整的。

[第 21 条 · 年度计划执行过程中的调整 · 查看 Lean 形式化](吉林市国民经济和社会发展计划审批监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划执行过程中的调整。五类调整事由任一出现，市人民政府应依法提出调整。第二项和第四项中的重点项目均以关系全市国民经济全局为前提。 -/
def annualAdjustmentRequired (duringExecution mainIndicatorChange postponeOrCancelCitywideKeyProject
    newMajorProjectUsingLocalFunds newMandatoryIndicator newCitywideKeyProject otherMajorChange : Bool) : Bool :=
  duringExecution && (mainIndicatorChange || postponeOrCancelCitywideKeyProject ||
    newMajorProjectUsingLocalFunds || newMandatoryIndicator || newCitywideKeyProject || otherMajorChange)

theorem addingCitywideKeyProjectTriggersAdjustment :
    annualAdjustmentRequired true false false false false true false = true := by decide

example : annualAdjustmentRequired true false false true false false false = true := by decide
example : annualAdjustmentRequired true false false false false false false = false := by decide
example : annualAdjustmentRequired false true false false false false false = false := by decide
```

</details>

### [吉林市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第四条　本市城市建成区内允许饲养小型犬，限制饲养中型犬，禁止饲养烈性犬、大型犬。
> 饲养导盲犬、扶助犬、工作犬除外。

[第 4 条 · 城市建成区养犬分类及例外 · 查看 Lean 形式化](吉林市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区养犬分类及例外。城市建成区内一般禁止饲养烈性犬、大型犬，但导盲犬、扶助犬、工作犬除外 -/
def UrbanDogKeepingProhibited (builtUpArea fierce large guide assistance working : Bool) : Prop :=
  builtUpArea = true ∧ (fierce = true ∨ large = true) ∧
    guide = false ∧ assistance = false ∧ working = false

theorem serviceDogExemptFromArticleFourBan
    (builtUpArea fierce large guide assistance working : Bool)
    (exempt : guide = true ∨ assistance = true ∨ working = true) :
    ¬ UrbanDogKeepingProhibited builtUpArea fierce large guide assistance working := by
  intro prohibited
  rcases prohibited with ⟨_, _, notGuide, notAssistance, notWorking⟩
  rcases exempt with guideDog | assistanceDog | workingDog
  · simp [guideDog] at notGuide
  · simp [assistanceDog] at notAssistance
  · simp [workingDog] at notWorking

example : UrbanDogKeepingProhibited true false true false false false := by
  simp [UrbanDogKeepingProhibited]
example : ¬ UrbanDogKeepingProhibited true false true true false false := by
  simp [UrbanDogKeepingProhibited]
```

</details>

### [吉林市城市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b)

索引公布日 2009-12-01。

> 第十八条　房屋所有权有争议、已列入拆迁范围、经鉴定为危险房屋或者存在安全隐患的，县（市）区房屋安全行政主管部门不得受理房屋结构拆改申请。

[第 18 条 · 县（市）区主管部门受理房屋结构拆改申请的排除情形 · 查看 Lean 形式化](吉林市城市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）区主管部门受理房屋结构拆改申请的排除情形。存在权属争议、列入拆迁范围、鉴定为危房或存在隐患时，不得受理。 -/
def acceptanceBarred (ownershipDisputed slatedForDemolition assessedDangerous hasHazard : Bool) : Bool :=
  ownershipDisputed || slatedForDemolition || assessedDangerous || hasHazard

theorem hazard_bars_acceptance : acceptanceBarred false false false true = true := rfl

example : acceptanceBarred false true false false = true := rfl
example : acceptanceBarred false false false false = false := rfl
```

</details>

> 第二十五条　教育、卫生、体育、文化、交通、商贸服务、洗浴、室内公共游泳场馆等公共场所房屋拆改的，达到房屋拆改竣工验收报告确定的可以继续正常使用年限后，进行房屋安全鉴定。
> 超过设计使用年限的公共场所，每年进行一次房屋安全鉴定。

[第 25 条 · 公共场所房屋拆改后的鉴定和超过设计使用年限后的年度鉴定 · 查看 Lean 形式化](吉林市城市房屋安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所房屋拆改后的鉴定和超过设计使用年限后的年度鉴定。拆改后达到验收报告确定年限时应鉴定，超过设计使用年限的公共场所每年鉴定一次。 -/
def assessmentDuties (publicVenue altered reportTermReached designLifeExceeded : Bool) : Bool × Bool :=
  (publicVenue && altered && reportTermReached, publicVenue && designLifeExceeded)

theorem annual_regardless_of_alteration (altered reached : Bool) :
    (assessmentDuties true altered reached true).2 = true := rfl

example : assessmentDuties true true true true = (true, true) := rfl
example : assessmentDuties true true false false = (false, false) := rfl
```

</details>

### [吉林市城镇国有土地有偿使用条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第二十五条　国有土地租赁，可采取招标、拍卖或者协议的方式。
> 采取协议租赁国有土地的租金，不得低于租赁底价和政府公布的基准地价折算的最低租金标准。

[第 25 条 · 协议租赁国有土地的租金下限 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协议租赁国有土地的租金下限。协议租金同时受租赁底价和按政府公布基准地价折算的最低租金标准约束。 -/
def agreedRentMeetsFloors (rent leaseFloor convertedFloor : Nat) : Prop :=
  leaseFloor ≤ rent ∧ convertedFloor ≤ rent

theorem rent_meets_maximum_floor (rent leaseFloor convertedFloor : Nat) :
    agreedRentMeetsFloors rent leaseFloor convertedFloor ↔ max leaseFloor convertedFloor ≤ rent := by
  exact Nat.max_le.symm

example : agreedRentMeetsFloors 120 100 120 := by unfold agreedRentMeetsFloors; decide
example : ¬ agreedRentMeetsFloors 110 100 120 := by unfold agreedRentMeetsFloors; decide
```

</details>

> 第二十九条　因社会公共利益的需要，政府依照法律程序提前收回承租土地使用权的，应在收回前由自然资源主管部门以书面形式通知土地使用者，同时在租赁地块范围内进行公告，并对土地使用者给予相应补偿。

[第 29 条 · 政府为公共利益依法提前收回承租土地使用权时的手续 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府为公共利益依法提前收回承租土地使用权时的手续。自然资源主管部门须在收回前书面通知土地使用者，同时在地块内公告，并给予补偿。 -/
def recoveryProcedure (writtenNoticeBeforeRecovery simultaneousPostingInParcel compensation : Bool) : Prop :=
  writtenNoticeBeforeRecovery = true ∧ simultaneousPostingInParcel = true ∧ compensation = true

theorem recovery_requires_notice_and_posting {notice posting compensation : Bool}
    (h : recoveryProcedure notice posting compensation) : notice = true ∧ posting = true :=
  ⟨h.1, h.2.1⟩

example : recoveryProcedure true true true := by unfold recoveryProcedure; decide
example : ¬ recoveryProcedure true false true := by unfold recoveryProcedure; decide
```

</details>

### [吉林市工业节约能源条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第十一条　市、县（市）区人民政府应当每年向本级人民代表大会或者其常务委员会报告工业节能目标完成情况。
> 县（市）区人民政府和开发区管委会应当每年向市人民政府报告工业节能目标完成情况。
> 市、县（市）区和开发区工业节能主管部门应当每季度向本级人民政府或者开发区管委会报告工业节能目标完成情况。

[第 11 条 · 工业节能目标完成情况报告 · 查看 Lean 形式化](吉林市工业节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业节能目标完成情况报告。市政府、县（市）区政府每年向本级人大或其常委会报告，县（市）区政府和开发区管委会还每年向市政府报告，主管部门每季度向本级政府或管委会报告。 -/
inductive ReportingBody where
  | cityGovernment | countyGovernment | developmentCommittee | energyDepartment
  deriving DecidableEq

inductive ReportRecipient where
  | localCongressOrStandingCommittee | cityGovernment | localGovernmentOrCommittee
  deriving DecidableEq

def reportDue (body : ReportingBody) (recipient : ReportRecipient)
    (quarterly : Bool) : Bool :=
  match body, recipient with
  | .cityGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .cityGovernment
  | .developmentCommittee, .cityGovernment => !quarterly
  | .energyDepartment, .localGovernmentOrCommittee => quarterly
  | _, _ => false

theorem countyReportsAnnual (quarterly : Bool) :
    reportDue .countyGovernment .localCongressOrStandingCommittee quarterly = !quarterly ∧
    reportDue .countyGovernment .cityGovernment quarterly = !quarterly := by
  exact ⟨rfl, rfl⟩

example : reportDue .energyDepartment .localGovernmentOrCommittee true = true := by decide
example : reportDue .developmentCommittee .localCongressOrStandingCommittee false = false := by decide
```

</details>

> 第二十条　工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。

[第 20 条 · 工业用能单位自行制定的内部节能标准 · 查看 Lean 形式化](吉林市工业节约能源条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业用能单位自行制定的内部节能标准。工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。 -/
def internalStandardMayApply (stricterThanNational filedWithMunicipalMarketRegulator : Bool) : Bool :=
  stricterThanNational && filedWithMunicipalMarketRegulator

theorem internalStandardRequiresFiling (stricter : Bool) :
    internalStandardMayApply stricter false = false := by
  cases stricter <;> decide

example : internalStandardMayApply true true = true := by decide
example : internalStandardMayApply false true = false := by decide
```

</details>

### [吉林市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十一条　市政设施新建、改建、扩建及维修、养护工程的设计与施工，必须执行国家的技术标准、规范和操作规程，并按照国家规定，实行招投标制度、质量保修制度和工程监理制度。
> 承担市政工程设计、施工、监理的单位必须具备相应资质。

[第 11 条 · 市政设施工程设计施工与有关单位资质 · 查看 Lean 形式化](吉林市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施工程设计施工与有关单位资质。设计施工执行国家技术要求和相关制度，设计、施工和监理单位均具备相应资质。 -/
def meetsEngineeringRequirements (technicalRules bidding warranty supervision
    designerQualified contractorQualified supervisorQualified : Bool) : Bool :=
  technicalRules && bidding && warranty && supervision &&
    designerQualified && contractorQualified && supervisorQualified

theorem missing_contractor_qualification (technicalRules bidding warranty supervision designer supervisor : Bool) :
    meetsEngineeringRequirements technicalRules bidding warranty supervision designer false supervisor = false := by
  simp [meetsEngineeringRequirements]

example : meetsEngineeringRequirements true true true true true true true = true := rfl
example : meetsEngineeringRequirements true true false true true true true = false := rfl
```

</details>

> 第十二条　城市道路、桥涵、排水等市政设施的建设，实行施工许可制度。凡进行建设的，必须经市市政设施行政主管部门批准并核发市政设施施工许可证后，方可开工。

[第 12 条 · 市政设施建设的开工许可条件 · 查看 Lean 形式化](吉林市市政设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施建设的开工许可条件。开工前经市市政设施行政主管部门批准并取得市政设施施工许可证。 -/
def mayStartConstruction (approvedByMunicipalAgency permitIssuedBeforeStart : Bool) : Bool :=
  approvedByMunicipalAgency && permitIssuedBeforeStart

theorem approval_without_permit_insufficient (approved : Bool) :
    mayStartConstruction approved false = false := by simp [mayStartConstruction]

example : mayStartConstruction true true = true := rfl
example : mayStartConstruction false true = false := rfl
```

</details>

### [吉林市房屋权属登记条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447)

国家库快照版本 4028abcc61277793016127c3684e0447。

> 第四十四条　人民法院预查封法律规定范围内、尚未进行权属登记的房屋，登记机关应当办理预查封登记。
> 人民法院办理房屋预查封登记，除法律文书外，还应当依法向登记机关提供准确的预查封房屋的有关资料。

[第 44 条 · 房屋预查封登记 · 查看 Lean 形式化](吉林市房屋权属登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋预查封登记。人民法院预查封法定范围内、尚未登记权属的房屋，登记机关应办理预查封登记。 -/
def advanceSeizureRegistrationRequired (courtAdvanceSeized inLegalScope registered : Bool) :
    Bool :=
  courtAdvanceSeized && inLegalScope && !registered

theorem existingTitleExcludesAdvanceSeizureRegistration (courtAdvanceSeized inLegalScope : Bool) :
    advanceSeizureRegistrationRequired courtAdvanceSeized inLegalScope true = false := by
  simp [advanceSeizureRegistrationRequired]

example : advanceSeizureRegistrationRequired true true false = true := rfl
example : advanceSeizureRegistrationRequired true true true = false := rfl
```

</details>

### [吉林市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b)

索引公布日 2020-08-07，施行日 2020-08-07。

> 第十二条　市精神文明建设工作机构可以根据文明行为促进工作需要，确定其他需要重点治理的不文明行为，经本级精神文明建设委员会讨论通过后向社会公布；根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施；根据文明行为促进工作的实际，可以对重点治理的不文明行为以适当形式予以曝光。
> 推进与保障

[第 12 条 · 重点治理行为公布与方案实施 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理行为公布与方案实施。市精神文明建设工作机构公布根据工作需要确定的其他重点治理行为，须经本级委员会讨论通过；实施根据本区域现状和目标提出的工作方案，须经本级委员会同意。 -/
def mayPublishPriorityConduct (promotionNeeds committeePassed : Bool) : Prop :=
  promotionNeeds = true ∧ committeePassed = true

def mayImplementPriorityPlan (basedOnLocalConditionsAndGoals committeeAgreed : Bool) : Prop :=
  basedOnLocalConditionsAndGoals = true ∧ committeeAgreed = true

theorem publication_requires_committee_passage {needs passed : Bool}
    (h : mayPublishPriorityConduct needs passed) : passed = true := h.2

example : mayPublishPriorityConduct true true := by unfold mayPublishPriorityConduct; decide
example : ¬ mayPublishPriorityConduct true false := by unfold mayPublishPriorityConduct; decide
example : mayImplementPriorityPlan true true := by unfold mayImplementPriorityPlan; decide
example : ¬ mayImplementPriorityPlan true false := by unfold mayImplementPriorityPlan; decide
```

</details>

> 第十五条　市、县（市）区人民政府及有关部门应当制定关爱道德模范、身边好人、优秀志愿者等文明行为先进人物的政策，对生活有困难的文明行为先进人物给予帮扶；对因实施文明行为遇到纠纷的先进人物提供必要的法律援助或司法救助。
> 鼓励用人单位在同等条件下优先录用或者聘用文明行为先进人物。

[第 15 条 · 先进人物帮扶与法律援助或司法救助 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先进人物帮扶与法律援助或司法救助。困难帮扶以先进人物生活困难为条件，救助义务以先进人物因实施文明行为遇到纠纷为条件。 -/
def livelihoodSupportRequired (recognized hardship : Bool) : Prop :=
  recognized = true ∧ hardship = true

def legalSupportRequired (recognized disputeFromCivilConduct : Bool) : Prop :=
  recognized = true ∧ disputeFromCivilConduct = true

theorem civil_conduct_dispute_triggers_assistance : legalSupportRequired true true :=
  ⟨rfl, rfl⟩

example : livelihoodSupportRequired true true := by unfold livelihoodSupportRequired; decide
example : ¬ livelihoodSupportRequired true false := by unfold livelihoodSupportRequired; decide
example : legalSupportRequired true true := by unfold legalSupportRequired; decide
example : ¬ legalSupportRequired true false := by unfold legalSupportRequired; decide
```

</details>

> 第十九条　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以依法将单位或者个人不文明行为纳入信用记录，必要时可以向其上级主管部门或者所在单位通报。

[第 19 条 · 信用记录与必要时通报 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用记录与必要时通报。行政执法部门依法纳入信用记录须具备违反条例、情节恶劣和社会影响较大等条件；如需通报，还须有必要性，通报对象为上级主管部门或所在单位。 -/
def creditEntryEligible (violation egregious majorImpact lawful : Bool) : Prop :=
  violation = true ∧ egregious = true ∧ majorImpact = true ∧ lawful = true

def notificationEligible (violation egregious majorImpact lawful necessary : Bool) : Prop :=
  creditEntryEligible violation egregious majorImpact lawful ∧ necessary = true

theorem notification_requires_necessity {violation egregious majorImpact lawful necessary : Bool}
    (h : notificationEligible violation egregious majorImpact lawful necessary) :
    necessary = true := h.2

example : creditEntryEligible true true true true := by unfold creditEntryEligible; decide
example : ¬ creditEntryEligible true true false true := by unfold creditEntryEligible; decide
example : notificationEligible true true true true true := by
  unfold notificationEligible creditEntryEligible
  decide
example : ¬ notificationEligible true true true true false := by
  unfold notificationEligible creditEntryEligible
  decide
```

</details>

### [吉林市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5)

索引公布日 2007-01-31，施行日 2007-04-01。

> 第四十九条　旅游经营者对旅游活动中可能危及旅游者人身和财产安全的情况，应当事先向旅游者做出真实说明和明确警示。

[第 49 条 · 旅游经营者在可能危及旅游者人身或财产安全的活动中的事前告知 · 查看 Lean 形式化](吉林市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游经营者在可能危及旅游者人身或财产安全的活动中的事前告知。可能危及人身或财产安全时，经营者须事先真实说明并明确警示。 -/
def article49Notice (personalRisk propertyRisk truthfulEarly clearEarly : Bool) : Bool :=
  !(personalRisk || propertyRisk) || (truthfulEarly && clearEarly)

theorem article49_warning_met (personalRisk propertyRisk truthfulEarly clearEarly : Bool)
    (risk : personalRisk = true ∨ propertyRisk = true)
    (explanation : truthfulEarly = true) (warning : clearEarly = true) :
    article49Notice personalRisk propertyRisk truthfulEarly clearEarly = true := by
  rcases risk with h | h <;> simp [article49Notice, h, explanation, warning]

example : article49Notice false true true true = true := by decide
example : article49Notice true false true false = false := by decide
```

</details>

> 第五十一条　旅游景区、景点管理机构对具有一定危险性的区域或者项目应当设立明显的提示或者警示标志，并设置必要的安全保护设施。

[第 51 条 · 旅游景区、景点管理机构对具有一定危险性的区域或项目的管理 · 查看 Lean 形式化](吉林市旅游条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区、景点管理机构对具有一定危险性的区域或项目的管理。具有一定危险性的区域或项目须有明显提示或警示标志，并有必要的安全保护设施。 -/
def article51Measures (dangerousArea dangerousActivity visibleNotice visibleWarning
    facilities : Bool) : Bool :=
  !(dangerousArea || dangerousActivity) || ((visibleNotice || visibleWarning) && facilities)

theorem article51_requires_facilities
    (dangerousArea dangerousActivity visibleNotice visibleWarning facilities : Bool)
    (risk : dangerousArea = true ∨ dangerousActivity = true)
    (missing : facilities = false) :
    article51Measures dangerousArea dangerousActivity visibleNotice visibleWarning facilities = false := by
  rcases risk with h | h <;> simp [article51Measures, h, missing]

example : article51Measures true false false true true = true := by decide
example : article51Measures false true true false false = false := by decide
```

</details>

### [吉林市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第九条　骨灰可寄存在骨灰堂或者纪念堂内，也可葬在公共墓地。
> 在公共墓地以外埋葬骨灰的，必须在指定地点深埋，不准立碑、留坟头。
> 严禁将骨灰装入棺椁乱埋乱葬。

[第 9 条 · 公共墓地以外的骨灰埋葬 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共墓地以外的骨灰埋葬。地点是否指定及是否深埋按事实输入，并检查立碑、坟头和将骨灰装入棺椁乱埋乱葬。 -/
def ashesBurialOutside (designated deep marker mound disorderlyCoffinBurial : Bool) :
    Bool :=
  designated && deep && !marker && !mound && !disorderlyCoffinBurial

theorem outsideBurialRequirements (d b m u c : Bool) :
    ashesBurialOutside d b m u c = true ↔
      d = true ∧ b = true ∧ m = false ∧ u = false ∧ c = false := by
  cases d <;> cases b <;> cases m <;> cases u <;> cases c <;> decide

example : ashesBurialOutside true true false false false = true := by decide
example : ashesBurialOutside true true true false false = false := by decide
```

</details>

> 第十二条　信教群众为办丧事举行的宗教仪式，必须在政府批准的宗教活动场所或殡仪场所内进行。

[第 12 条 · 信教群众为办丧事举行宗教仪式的场所 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信教群众为办丧事举行宗教仪式的场所。政府批准的宗教活动场所或殡仪场所，两个选项满足其一即可。 -/
def funeralRiteLocation (religious governmentApproved funeralVenue : Bool) : Bool :=
  (religious && governmentApproved) || funeralVenue

theorem funeralRiteLocationRequirements (r a v : Bool) :
    funeralRiteLocation r a v = true ↔
      (r = true ∧ a = true) ∨ v = true := by
  cases r <;> cases a <;> cases v <;> decide

example : funeralRiteLocation false false true = true := by decide
example : funeralRiteLocation true false false = false := by decide
```

</details>

> 第十六条　建设墓地须经民政部门审查同意并按有关规定办理审批手续后，方可建设，任何单位和个人不得擅自建造、出租、转让、买卖墓地和墓穴。
> 墓地应当利用荒山瘠地，不得占用耕地、林地。
> 农村乡镇应逐步建立公益性骨灰堂。

[第 16 条 · 建设墓地的审查、审批及用地 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设墓地的审查、审批及用地。民政审查同意、按有关规定办理审批是外部事实，另检查荒山瘠地及禁占地类。 -/
def cemeteryConstruction (civilAffairsApproved otherApprovals barren cultivated forest : Bool)
    : Bool :=
  civilAffairsApproved && otherApprovals && barren && !cultivated && !forest

theorem cemeteryConstructionRequirements (c a b f w : Bool) :
    cemeteryConstruction c a b f w = true ↔
      c = true ∧ a = true ∧ b = true ∧ f = false ∧ w = false := by
  cases c <;> cases a <;> cases b <;> cases f <;> cases w <;> decide

example : cemeteryConstruction true true true false false = true := by decide
example : cemeteryConstruction true false true false false = false := by decide
example : cemeteryConstruction true true true false true = false := by decide
```

</details>

> 第十七条　禁止在下列地区建造坟墓：
> （一）耕地、林地；
> （二）城市公园、风景名胜区和文物保护区；
> （三）水库及河流堤坝附近和水源保护区；
> （四）铁路、公路主干线两侧。
> 前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移或者深埋，不留坟头。
> 禁止恢复、建立宗族墓地或者返迁、重建已经迁移、平复的坟墓。

[第 17 条 · 禁止区域内现有坟墓的处置 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域内现有坟墓的处置。国家保护及历史、艺术、科学价值的判定作为外部事实，期限由外部输入。 -/
def existingGraveTreatment (restricted nationallyProtected qualifyingValue
    movedOnTime deeplyBuriedOnTime mound : Bool) : Bool :=
  !restricted || (nationallyProtected && qualifyingValue) ||
    ((movedOnTime || deeplyBuriedOnTime) && !mound)

theorem restrictedGraveRemediation (p v m b u : Bool) (h : (p && v) = false) :
    existingGraveTreatment true p v m b u = true ↔
      (m = true ∨ b = true) ∧ u = false := by
  simp [existingGraveTreatment, h]

example : existingGraveTreatment true true true false false true = true := by decide
example : existingGraveTreatment true false true false true false = true := by decide
example : existingGraveTreatment true false true false true true = false := by decide
```

</details>

> 第十八条　在公墓中安葬骨灰的单人墓穴或者双人合葬墓穴，占地面积不得超过一平方米。

[第 18 条 · 公墓内单人或双人合葬骨灰墓穴 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓内单人或双人合葬骨灰墓穴。面积采用有理数，单位为平方米。 -/
def cemeteryPlotArea (publicCemetery ashes single doubleJoint : Bool) (area : Rat) : Prop :=
  (publicCemetery = true ∧ ashes = true ∧ (single = true ∨ doubleJoint = true)) →
    area ≤ 1

theorem cemeteryPlotAreaLimit (single doubleJoint : Bool) (area : Rat)
    (kind : single = true ∨ doubleJoint = true) :
    cemeteryPlotArea true true single doubleJoint area ↔ area ≤ 1 := by
  constructor
  · intro h
    exact h ⟨rfl, rfl, kind⟩
  · intro h _
    exact h

example : cemeteryPlotArea true true false true 1 := by unfold cemeteryPlotArea; decide
example : ¬ cemeteryPlotArea true true true false (11 / 10) := by unfold cemeteryPlotArea; decide +kernel
```

</details>

### [吉林市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2)

索引公布日 2020-03-27，施行日 2020-05-01。

> 第十五条　跨县（市）、区的河道和界河，未经有关各方达成协议或者上级河道主管部门批准,禁止单方修建排水、阻水、引水、蓄水工程及河道整治工程。
> 现已给对岸或上、下游造成危害的前款所指工程，由原建设单位采取补救措施，不能采取补救措施的，应限期拆除。

[第 15 条 · 第一款所列工程在跨县（市）、区河道或界河上的单方修建 · 查看 Lean 形式化](吉林市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列工程在跨县（市）、区河道或界河上的单方修建。单方修建此类工程须有各方协议或上级河道主管部门批准。 -/
def article15Prohibited (crossCountyOrDistrict boundaryRiver unilateral agreement approval : Bool) : Bool :=
  (crossCountyOrDistrict || boundaryRiver) && unilateral && !(agreement || approval)

theorem article15_agreement_or_approval (crossCountyOrDistrict boundaryRiver agreement approval : Bool)
    (authorized : agreement = true ∨ approval = true) :
    article15Prohibited crossCountyOrDistrict boundaryRiver true agreement approval = false := by
  rcases authorized with h | h <;> simp [article15Prohibited, h]

example : article15Prohibited false true true false false = true := by decide
example : article15Prohibited true false true false true = false := by decide
```

</details>

> 第三十条　禁止在河道管理范围内进行下列活动：
> (一)修筑围堤、阻水渠道和阻水道路等建筑物；
> (二)修建厂房、仓库等工业和民用建筑物（堤防管理房除外）；
> (三)种植高杆农作物和树木(护堤护岸林除外)；
> (四)设置拦河渔具；
> (五)弃置和倾倒矿渣、石渣、砂石、淤泥、煤灰、残土、垃圾等废物。

[第 30 条 · 河道管理范围内修建厂房、仓库等工业和民用建筑物的第二项禁令 · 查看 Lean 形式化](吉林市河道管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内修建厂房、仓库等工业和民用建筑物的第二项禁令。河道管理范围内禁止修建此类建筑物，堤防管理房除外。 -/
def article30BuildingProhibited (inManagedArea industrialOrCivil managementBuilding : Bool) : Bool :=
  inManagedArea && industrialOrCivil && !managementBuilding

theorem article30_management_building_exception (inManagedArea industrialOrCivil managementBuilding : Bool)
    (exception : managementBuilding = true) :
    article30BuildingProhibited inManagedArea industrialOrCivil managementBuilding = false := by
  simp [article30BuildingProhibited, exception]

example : article30BuildingProhibited true true false = true := by decide
example : article30BuildingProhibited true true true = false := by decide
```

</details>

### [吉林市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1)

索引公布日 2024-08-15，施行日 2024-08-15。

> 第二十四条　居民饲养宠物应当遵守法律、法规、规章相关规定进行检疫、免疫。宠物在道路和其他公共场所排泄的粪便，饲养人应当立即清除，不得影响环境卫生。
> 携带犬、猫等动物外出的，应当由成年人用束犬链（绳）等牵领或者装入笼内，主动避让行人。

[第 24 条 · 宠物排泄物清除 · 查看 Lean 形式化](吉林市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宠物排泄物清除。宠物在道路或其他公共场所排泄粪便时，饲养人应立即清除。 -/
def keeperImmediateCleanupRequired (onRoad inOtherPublicPlace petDefecated : Bool) : Bool :=
  (onRoad || inOtherPublicPlace) && petDefecated

theorem keeperCleanupAtEitherPublicLocation (onRoad inOtherPublicPlace : Bool)
    (location : onRoad = true ∨ inOtherPublicPlace = true) :
    keeperImmediateCleanupRequired onRoad inOtherPublicPlace true = true := by
  rcases location with road | other
  · simp [keeperImmediateCleanupRequired, road]
  · simp [keeperImmediateCleanupRequired, other]

example : keeperImmediateCleanupRequired false true true = true := rfl
example : keeperImmediateCleanupRequired false false true = false := rfl
```

</details>

### [吉林市物业管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e)

国家库快照版本 4028abcc6127779301612824c167670e。

> 第十六条　业主大会会议决定事项可以采用集体讨论，也可以采用书面征求意见的方式，并实行投票表决；但是，应当有物业管理区域内专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加。
> 住宅物业的业主（物业买受人）投票权按套计算，每套住宅计一票。
> 非住宅物业的业主（物业买受人）投票权按建筑面积计算，100平方米以下（含本数）的有一票投票权，每超过100平方米再计一票。

[第 16 条 · 业主大会参加门槛 · 查看 Lean 形式化](吉林市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会参加门槛。参加会议的业主所代表的专有部分面积和业主人数须分别超过各自总数的一半。 -/
def ownersMeetingParticipation (area totalArea owners totalOwners : Nat) : Bool :=
  decide (totalArea < 2 * area) && decide (totalOwners < 2 * owners)

theorem ownersMeetingRejectsEitherShortfall (area totalArea owners totalOwners : Nat)
    (shortfall : 2 * area ≤ totalArea ∨ 2 * owners ≤ totalOwners) :
    ownersMeetingParticipation area totalArea owners totalOwners = false := by
  rcases shortfall with areaShort | ownerShort
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr areaShort]
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr ownerShort]

example : ownersMeetingParticipation 51 100 11 20 = true := by decide
example : ownersMeetingParticipation 51 100 10 20 = false := by decide
```

</details>

> 第二十九条　物业服务企业应当按照物业服务合同约定提供服务，违反物业服务合同，有下列行为之一的，由业主申请，经市、县（市）物业行政主管部门审查核实后，扣减物业服务保证金，并依法对受侵害的业主给予补偿。
> （一）未返还向业主收取的服务期限以外的物业服务费的；
> （二）未按合同约定的标准提供服务的；
> （三）擅自撤出物业服务项目的；
> （四）违反规定向业主收取不应该收取的费用的；
> （五）损害物业管理区域内共用部位、共用设施设备的。

[第 29 条 · 物业服务保证金扣减 · 查看 Lean 形式化](吉林市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务保证金扣减。物业服务企业违反合同并出现所列行为之一的，须有业主申请及主管部门核实，方触发扣减。 -/
def listedPropertyConduct (feeNotReturned serviceBelowStandard unauthorizedExit
    improperCharge commonPropertyDamage : Bool) : Bool :=
  feeNotReturned || serviceBelowStandard || unauthorizedExit ||
    improperCharge || commonPropertyDamage

def propertyGuaranteeDeduction (contractBreach listedConduct ownerApplied verified : Bool) :
    Bool :=
  contractBreach && listedConduct && ownerApplied && verified

theorem guaranteeDeductionForAnyListedConduct (feeNotReturned serviceBelowStandard
    unauthorizedExit improperCharge commonPropertyDamage : Bool) :
    propertyGuaranteeDeduction true
      (listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
        improperCharge commonPropertyDamage) true true =
    listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
      improperCharge commonPropertyDamage := by
  simp [propertyGuaranteeDeduction]

example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) true true = true := rfl
example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) false true = false := rfl
```

</details>

> 第七十七条　使用物业专项维修资金时，由物业服务企业或业主委员会提出使用计划，并制定维修、更新改造方案，经业主委员会和专有部分占建筑物总面积2/3以上的业主且占总人数2/3以上的业主同意，并报市、县（市）物业行政主管部门备案后方可使用。

[第 77 条 · 物业专项维修资金使用 · 查看 Lean 形式化](吉林市物业管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业专项维修资金使用。方案由物业服务企业或业主委员会提出，获委员会同意、两项业主表决均达到三分之二并完成备案。 -/
def specialMaintenanceFundsUse (planAndSchemeByAuthorizedParty committeeAgreed filed : Bool)
    (area totalArea owners totalOwners : Nat) : Bool :=
  planAndSchemeByAuthorizedParty && committeeAgreed && decide (2 * totalArea ≤ 3 * area) &&
    decide (2 * totalOwners ≤ 3 * owners) && filed

theorem maintenanceFundsAtOrAboveBothThresholds (area totalArea owners totalOwners : Nat)
    (areaAgrees : 2 * totalArea ≤ 3 * area) (ownersAgree : 2 * totalOwners ≤ 3 * owners) :
    specialMaintenanceFundsUse true true true area totalArea owners totalOwners = true := by
  simp [specialMaintenanceFundsUse, areaAgrees, ownersAgree]

example : specialMaintenanceFundsUse true true true 200 300 20 30 = true := by decide
example : specialMaintenanceFundsUse true true false 200 300 20 30 = false := by decide
```

</details>

### [吉林市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2)

2025年11月18日通过，2026年3月24日吉林省人大常委会批准，2026年3月27日公布。

> 第十二条　电梯销售单位销售的电梯和电梯部件，应当符合安全技术规范及相关标准的要求；其设计文件、产品质量合格证明、安装及使用维护保养说明等相关技术资料和文件应当齐全。

[第 12 条 · 全文 · 查看 Lean 形式化](吉林市电梯安全管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsSaleRequirements (safetyStandardsMet documentsComplete : Bool) : Prop :=
  safetyStandardsMet = true ∧ documentsComplete = true

theorem incomplete_documents_preclude_compliance (safetyStandardsMet : Bool) :
    ¬ meetsSaleRequirements safetyStandardsMet false := by
  intro meets
  cases meets.2

example : meetsSaleRequirements true true := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements true false := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements false true := by unfold meetsSaleRequirements; decide
```

</details>

### [吉林市防洪条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7)

索引公布日 2023-08-08，施行日 2023-08-08。

> 第二十条　县级以上人民政府应依据有关规定，筹集防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设等所需资金和安排劳务。
> 水利建设基金、小型农田水利补助费应优先安排防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设所需资金。
> 对投资较大、本级财政无力安排的防洪工程项目，在采取临时应急度汛措施的同时，按其立项程序逐级请批，列入水利建设计划。

[第 20 条 · 第三款 · 查看 Lean 形式化](吉林市防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。投资较大且本级财政无力安排时，防洪工程应采取临时应急度汛措施、依立项程序逐级请批并列入水利建设计划 -/
def FloodProjectResponseRequired (largeInvestment localFundingAvailable : Bool) : Prop :=
  largeInvestment = true ∧ localFundingAvailable = false

def FloodProjectResponseComplete (temporaryMeasures approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true

def FloodProjectMeetsResponseRule (largeInvestment localFundingAvailable temporaryMeasures
    approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  FloodProjectResponseRequired largeInvestment localFundingAvailable →
    FloodProjectResponseComplete temporaryMeasures approvalRequestedByLevel includedInPlan

theorem largeUnfundedFloodProjectRequiresAllMeasures
    (largeInvestment localFundingAvailable temporaryMeasures approvalRequestedByLevel includedInPlan : Bool)
    (large : largeInvestment = true) (unfunded : localFundingAvailable = false)
    (complies : FloodProjectMeetsResponseRule largeInvestment localFundingAvailable temporaryMeasures
      approvalRequestedByLevel includedInPlan) :
    temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true :=
  complies ⟨large, unfunded⟩

example : FloodProjectMeetsResponseRule true false true true true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : ¬ FloodProjectMeetsResponseRule true false true false true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : FloodProjectMeetsResponseRule true true false false false := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired]
```

</details>

### [吉林市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325)

索引公布日 2026-08-04。

> 第三十一条　本条例自2026年8月15日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [吉林市中小学校校园校舍管理条例](原文/吉林市中小学校校园校舍管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14819.lean#L11) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 11 条 · 决定审批主体](条文补录2201.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 16 条 · 禁止](行为规范001.lean#L12) · [17](吉林市中小学校校园校舍管理条例.lean#L11) · [第 19 条 · 义务履行逐份记录核对](条文补录14817.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 禁止](行为规范001.lean#L16) · [第 24 条 · 禁止](行为规范001.lean#L20) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 施行日](条文补录14203.lean#L14) |
| [吉林市人民代表大会专门委员会工作条例](原文/吉林市人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L25) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 禁止](行为规范001.lean#L27) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 18 条 · 报告报送要求](条文补录2401.lean#L11) · [19](吉林市人民代表大会专门委员会工作条例.lean#L11) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 过半数](条文补录101.lean#L29) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 并列行为核对](条文补录2301.lean#L12) · [第 26 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 27 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 28 条 · 施行日](条文补录14203.lean#L31) |
| [吉林市人民代表大会议事规则](原文/吉林市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 过半数](条文补录101.lean#L45) · [第 4 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L34) · [第 9 条 · 比例下限](条文补录101.lean#L58) · [10](吉林市人民代表大会议事规则.lean#L11) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 过半数](条文补录101.lean#L71) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 16 条 · 清单职权适用](条文补录2001.lean#L13) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 分句条件义务](条文补录601.lean#L27) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 组织实施主体](条文补录2201.lean#L51) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 29 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 30 条 · 转引依据与办理记录](条文补录14204.lean#L10) · [第 31 条 · 主体许可行为](条文补录901.lean#L25) · [32](吉林市人民代表大会议事规则.lean#L28) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 36 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 37 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 41 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 42 条 · 主体许可行为](条文补录901.lean#L38) · [第 44 条 · 义务](行为规范001.lean#L38) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 47 条 · 通知告知要求](条文补录2401.lean#L24) · [第 48 条 · 条件权利行使](条文补录901.lean#L64) · [第 49 条 · 数量上限](条文补录101.lean#L85) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 52 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 54 条 · 过半数](条文补录101.lean#L98) · [第 55 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 57 条 · 施行日](条文补录14203.lean#L48) |
| [吉林市人民防空工程设施管理条例](原文/吉林市人民防空工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2) | 37 | [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 组织实施主体](条文补录2201.lean#L64) · [11](吉林市人民防空工程设施管理条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 14 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 办理管理主体](条文补录2201.lean#L77) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 19 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 22 条 · 两项禁止](条文补录601.lean#L40) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 26 条 · 办理管理主体](条文补录2201.lean#L90) · [27](吉林市人民防空工程设施管理条例.lean#L27) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [33](吉林市人民防空工程设施管理条例.lean#L50) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 施行日](条文补录14203.lean#L65) |
| [吉林市国有土地上房屋征收与补偿条例](原文/吉林市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 5 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 8 条 · 条件禁止](条文补录401.lean#L67) · [第 9 条 · 日数余量](条文补录001.lean#L135) · [第 10 条 · 制定编制主体](条文补录2201.lean#L103) · [第 11 条 · 任一情形](条文补录001.lean#L149) · [第 12 条 · 分项义务](条文补录301.lean#L91) · [第 13 条 · 义务](行为规范001.lean#L181) · [14](吉林市国有土地上房屋征收与补偿条例.lean#L11) · [第 15 条 · 数量上限](条文补录101.lean#L172) · [第 16 条 · 日数余量](条文补录001.lean#L165) · [第 17 条 · 提前量](条文补录101.lean#L190) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L185) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L189) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 日数余量](条文补录001.lean#L179) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 28 条 · 完整前件与禁止分支](条文补录13201.lean#L28) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [30](吉林市国有土地上房屋征收与补偿条例.lean#L39) · [第 31 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 36 条 · 分句条件禁止](条文补录601.lean#L92) · [第 37 条 · 比例上限](条文补录101.lean#L202) · [第 38 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 41 条 · 日数余量](条文补录001.lean#L194) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 47 条 · 数量上限](条文补录101.lean#L215) · [第 48 条 · 条件许可行为](条文补录901.lean#L77) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 52 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 55 条 · 日数余量](条文补录001.lean#L208) · [第 56 条 · 条件义务](条文补录401.lean#L93) · [第 57 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 58 条 · 条件义务](条文补录401.lean#L106) · [第 59 条 · 附件内容核对](条文补录3001.lean#L25) · [第 60 条 · 义务](行为规范001.lean#L193) · [第 61 条 · 主体许可行为](条文补录901.lean#L90) · [第 62 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 63 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 68 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 69 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 71 条 · 主体许可行为](条文补录901.lean#L103) · [第 72 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 73 条 · 施行日](条文补录14203.lean#L93) |
| [吉林市国民经济和社会发展计划审批监督条例](原文/吉林市国民经济和社会发展计划审批监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 7 条 · 义务](行为规范001.lean#L45) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 组织实施主体](条文补录2201.lean#L116) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [14](吉林市国民经济和社会发展计划审批监督条例.lean#L11) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 17 条 · 听取职责核对](条文补录2801.lean#L26) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 义务](行为规范001.lean#L53) · [21](吉林市国民经济和社会发展计划审批监督条例.lean#L27) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 24 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 27 条 · 施行日](条文补录14203.lean#L107) |
| [吉林市城区养犬管理条例](原文/吉林市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [4](吉林市城区养犬管理条例.lean#L11) · [第 6 条 · 数量上限](条文补录101.lean#L266) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 11 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 主体许可行为](条文补录901.lean#L168) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 18 条 · 制定编制主体](条文补录2201.lean#L155) · [第 19 条 · 罚款区间](数值规则.lean#L78) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 22 条 · 本法规术语与完整定义的双向比对](条文补录14806.lean#L12) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 24 条 · 施行日](条文补录14203.lean#L152) |
| [吉林市城市房屋安全管理条例](原文/吉林市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 11 条 · 阶段义务](条文补录501.lean#L145) · [第 13 条 · 义务](行为规范001.lean#L272) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 17 条 · 期限余量](数值规则.lean#L113) · [18](吉林市城市房屋安全管理条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 条件义务](条文补录401.lean#L301) · [第 21 条 · 条件义务](条文补录401.lean#L314) · [第 22 条 · 义务](行为规范001.lean#L276) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 条件义务](条文补录401.lean#L327) · [25](吉林市城市房屋安全管理条例.lean#L24) · [第 26 条 · 条件义务](条文补录401.lean#L340) · [第 27 条 · 及时办理](条文补录1201.lean#L78) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 29 条 · 工作日数余量](条文补录001.lean#L460) · [第 30 条 · 立即办理](条文补录1201.lean#L91) · [第 31 条 · 阶段义务](条文补录501.lean#L171) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 35 条 · 立即办理](条文补录1201.lean#L117) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 39 条 · 日数余量](条文补录001.lean#L473) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 加强工作](条文补录1701.lean#L51) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 49 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 51 条 · 施行日](条文补录14203.lean#L183) |
| [吉林市城镇国有土地有偿使用条例](原文/吉林市城镇国有土地有偿使用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 10 条 · 通过字限定与同案行为核对](条文补录8101.lean#L86) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 12 条 · 条件义务](条文补录401.lean#L353) · [第 13 条 · 日数余量](条文补录001.lean#L486) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 15 条 · 日数余量](条文补录001.lean#L504) · [第 16 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 20 条 · 日数余量](条文补录001.lean#L521) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L155) · [第 22 条 · 制定编制主体](条文补录2201.lean#L194) · [第 23 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [25](吉林市城镇国有土地有偿使用条例.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L284) · [29](吉林市城镇国有土地有偿使用条例.lean#L27) · [第 30 条 · 同一记录可选事项核对](条文补录6701.lean#L171) · [第 32 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 34 条 · 日数余量](条文补录001.lean#L534) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 39 条 · 日数余量](条文补录001.lean#L551) · [第 41 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 42 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 43 条 · 日数余量](条文补录001.lean#L567) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 46 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 47 条 · 全部条件](条文补录001.lean#L583) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 49 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 51 条 · 比例上限](条文补录101.lean#L296) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 56 条 · 罚款区间](条文补录001.lean#L600) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 60 条 · 罚款区间](数值规则.lean#L135) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L410) |
| [吉林市工业节约能源条例](原文/吉林市工业节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14818.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录14812.lean#L13) · [第 5 条 · 机构身份与职责记录](条文补录14810.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L60) · [第 8 条 · 机构身份与应办事项记录](条文补录14810.lean#L28) · [第 9 条 · 机构身份与应办事项记录](条文补录14810.lean#L46) · [第 10 条 · 同句分段核对义务与义务](条文补录14811.lean#L12) · [11](吉林市工业节约能源条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 适用语境与履行义务](条文补录14819.lean#L28) · [第 15 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [第 16 条 · 办理管理主体](条文补录14803.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L72) · [第 18 条 · 义务](行为规范001.lean#L76) · [第 19 条 · 义务履行逐份记录核对](条文补录14817.lean#L30) · [20](吉林市工业节约能源条例.lean#L44) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 制度运行与推行核对](条文补录14808.lean#L26) · [第 23 条 · 机构身份与禁止事项记录](条文补录14810.lean#L64) · [第 24 条 · 两项措施逐项核对](条文补录14814.lean#L12) · [第 25 条 · 适用语境与履行义务](条文补录14819.lean#L45) · [第 27 条 · 义务](行为规范001.lean#L84) · [第 30 条 · 条件许可行为](条文补录14813.lean#L12) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 32 条 · 处分对象及认定核对](条文补录14802.lean#L29) · [第 33 条 · 指定主体实际经办的核对](条文补录14809.lean#L10) · [第 34 条 · 施行日](条文补录14203.lean#L197) |
| [吉林市市政设施管理条例](原文/吉林市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 征求职责核对](条文补录2801.lean#L91) · [第 10 条 · 协调关系核对](条文补录2701.lean#L38) · [11](吉林市市政设施管理条例.lean#L11) · [12](吉林市市政设施管理条例.lean#L29) · [第 13 条 · 条件禁止](条文补录401.lean#L366) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 19 条 · 阶段义务](条文补录501.lean#L184) · [第 20 条 · 阶段义务](条文补录501.lean#L197) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 23 条 · 数量上限](条文补录101.lean#L309) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 26 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 30 条 · 禁止行为](条文补录001.lean#L673) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 分句条件义务](条文补录601.lean#L209) · [第 36 条 · 禁止行为](条文补录001.lean#L692) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 38 条 · 并列原则核对](条文补录1401.lean#L26) · [第 39 条 · 条件义务](条文补录401.lean#L379) · [第 40 条 · 条件义务](条文补录401.lean#L392) · [第 41 条 · 全部条件](条文补录001.lean#L713) · [第 42 条 · 条件义务](条文补录401.lean#L405) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 44 条 · 禁止行为](条文补录001.lean#L731) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 46 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 47 条 · 义务](行为规范001.lean#L309) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 50 条 · 义务](行为规范001.lean#L313) · [第 51 条 · 及时办理](条文补录1201.lean#L156) · [第 52 条 · 禁止行为](条文补录001.lean#L748) · [第 53 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 54 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 55 条 · 禁止](行为规范001.lean#L317) · [第 56 条 · 禁止](行为规范001.lean#L321) · [第 57 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 58 条 · 列举禁令的行为命中](条文补录12801.lean#L63) · [第 59 条 · 赔偿和致损归属核对](条文补录14802.lean#L47) · [第 60 条 · 阶段义务](条文补录501.lean#L223) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 62 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 63 条 · 条件许可行为](条文补录901.lean#L220) · [第 64 条 · 制定编制主体](条文补录2201.lean#L233) · [第 65 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 67 条 · 施行日](条文补录14203.lean#L211) |
| [吉林市房屋权属登记条例](原文/吉林市房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 3 条 · 地域和事项](条文补录301.lean#L201) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 6 条 · 义务](行为规范001.lean#L328) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 条件义务](条文补录401.lean#L418) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 12 条 · 报告报送要求](条文补录2401.lean#L63) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 报告报送要求](条文补录2401.lean#L76) · [第 15 条 · 条件义务](条文补录401.lean#L444) · [第 16 条 · 数量上限](条文补录101.lean#L324) · [第 17 条 · 工作日数余量](条文补录001.lean#L768) · [第 18 条 · 择一事由和适用性核对](条文补录7901.lean#L80) · [第 19 条 · 列举情形之一](条文补录301.lean#L217) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L332) · [第 22 条 · 期限余量](数值规则.lean#L148) · [第 23 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 24 条 · 依规办理核对](条文补录3801.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L457) · [第 27 条 · 法律法规转致](条文补录1001.lean#L156) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 29 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 30 条 · 任一情形](条文补录001.lean#L789) · [第 31 条 · 清单义务适用](条文补录2001.lean#L41) · [第 32 条 · 日数余量](条文补录001.lean#L806) · [第 33 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 35 条 · 分句条件义务](条文补录601.lean#L248) · [第 36 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 37 条 · 列举情形之一](条文补录301.lean#L236) · [第 38 条 · 完整前件与指定办理分支](条文补录14202.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L470) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 41 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 43 条 · 数量上限](条文补录101.lean#L335) · [44](吉林市房屋权属登记条例.lean#L11) · [第 45 条 · 条件义务](条文补录401.lean#L483) · [第 46 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 47 条 · 义务](行为规范001.lean#L336) · [第 48 条 · 条件义务](条文补录401.lean#L496) · [第 50 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 52 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 53 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 56 条 · 施行日](条文补录14203.lean#L225) |
| [吉林市文明行为促进条例](原文/吉林市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 6 条 · 义务履行逐份记录核对](条文补录14817.lean#L48) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [12](吉林市文明行为促进条例.lean#L11) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 阶段义务](条文补录501.lean#L236) · [15](吉林市文明行为促进条例.lean#L31) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 17 条 · 办理程度核对](条文补录2501.lean#L91) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [19](吉林市文明行为促进条例.lean#L51) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 21 条 · 施行日](条文补录14203.lean#L239) |
| [吉林市旅游条例](原文/吉林市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 3 条 · 地域和事项](条文补录301.lean#L257) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L343) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 9 条 · 分句条件义务](条文补录601.lean#L261) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L347) · [第 12 条 · 办理程度核对](条文补录2501.lean#L104) · [第 13 条 · 支持事项](条文补录1501.lean#L26) · [第 14 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 规划方案核对](条文补录1401.lean#L39) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 28 条 · 义务](行为规范001.lean#L351) · [第 29 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L355) · [第 31 条 · 依规办理核对](条文补录3801.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L522) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 35 条 · 禁止](行为规范001.lean#L359) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 39 条 · 登记备案要求](条文补录2401.lean#L89) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 42 条 · 依规办理核对](条文补录3801.lean#L54) · [第 43 条 · 阶段义务](条文补录501.lean#L249) · [第 44 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 45 条 · 分项义务](条文补录301.lean#L273) · [第 48 条 · 义务](行为规范001.lean#L363) · [49](吉林市旅游条例.lean#L11) · [第 50 条 · 义务](行为规范001.lean#L367) · [51](吉林市旅游条例.lean#L28) · [第 52 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 53 条 · 并列行为核对](条文补录2301.lean#L54) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 55 条 · 义务](行为规范001.lean#L371) · [第 56 条 · 义务](行为规范001.lean#L375) · [第 57 条 · 日数余量](条文补录001.lean#L833) · [第 58 条 · 期限余量](数值规则.lean#L177) · [第 59 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 61 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L490) |
| [吉林市殡葬管理条例](原文/吉林市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L600) · [第 7 条 · 同句分段核对义务与禁止](条文补录14811.lean#L30) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [9](吉林市殡葬管理条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L221) · [12](吉林市殡葬管理条例.lean#L30) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 14 条 · 办理程度核对](条文补录2501.lean#L143) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [16](吉林市殡葬管理条例.lean#L46) · [17](吉林市殡葬管理条例.lean#L66) · [18](吉林市殡葬管理条例.lean#L91) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 23 条 · 条件许可行为](条文补录901.lean#L285) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 27 条 · 施行日](条文补录14203.lean#L270) |
| [吉林市河道管理条例](原文/吉林市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L309) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 条件禁止](条文补录401.lean#L678) · [第 11 条 · 条件义务](条文补录401.lean#L691) · [第 12 条 · 符合要求核对](条文补录3801.lean#L96) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [15](吉林市河道管理条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 周期办理](条文补录1201.lean#L221) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 19 条 · 并列公开核对](条文补录2301.lean#L110) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L312) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 25 条 · 会同办理](条文补录1201.lean#L234) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 29 条 · 普遍禁止](条文补录701.lean#L92) · [30](吉林市河道管理条例.lean#L28) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 35 条 · 阶段义务](条文补录501.lean#L314) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L351) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 40 条 · 施行日](条文补录001.lean#L918) |
| [吉林市爱国卫生工作条例](原文/吉林市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1) | 39 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 5 条 · 义务](行为规范001.lean#L434) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 13 条 · 并列四项任务](条文补录1101.lean#L78) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 15 条 · 并列义务](条文补录401.lean#L717) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 并列义务](条文补录401.lean#L730) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 21 条 · 分项义务](条文补录301.lean#L325) · [第 22 条 · 分项义务](条文补录301.lean#L351) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L60) · [24](吉林市爱国卫生工作条例.lean#L11) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 32 条 · 并列行为核对](条文补录2301.lean#L138) · [第 33 条 · 可选办理方式](条文补录3101.lean#L208) · [第 34 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 36 条 · 周期办理](条文补录1201.lean#L247) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L209) · [第 38 条 · 罚款区间](数值规则.lean#L287) · [第 39 条 · 施行日](条文补录001.lean#L973) |
| [吉林市物业管理条例](原文/吉林市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 阶段义务](条文补录501.lean#L327) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 10 条 · 适用语境与履行义务](条文补录14819.lean#L62) · [第 11 条 · 转引依据与办理记录](条文补录14204.lean#L26) · [第 12 条 · 及时办理](条文补录1201.lean#L260) · [第 13 条 · 阶段义务](条文补录501.lean#L340) · [第 14 条 · 日数余量](条文补录001.lean#L986) · [第 15 条 · 办理管理主体](条文补录2201.lean#L311) · [16](吉林市物业管理条例.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 19 条 · 可选行为记录](条文补录9901.lean#L88) · [第 20 条 · 清单职责适用](条文补录2001.lean#L83) · [第 21 条 · 期限余量](数值规则.lean#L303) · [第 22 条 · 义务](行为规范001.lean#L441) · [第 23 条 · 义务](行为规范001.lean#L445) · [第 24 条 · 可选行为记录](条文补录9901.lean#L107) · [第 25 条 · 可选程序对象核对](条文补录14816.lean#L12) · [第 26 条 · 日数余量](条文补录001.lean#L1000) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 28 条 · 义务](行为规范001.lean#L449) · [29](吉林市物业管理条例.lean#L31) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 31 条 · 逐项权利行使核对](条文补录7901.lean#L96) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L165) · [第 33 条 · 说明与告知内容核对](条文补录3001.lean#L64) · [第 34 条 · 批准或同意等前提](条文补录501.lean#L353) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 36 条 · 义务](行为规范001.lean#L453) · [第 37 条 · 条件义务](条文补录401.lean#L743) · [第 38 条 · 日数余量](条文补录001.lean#L1015) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 41 条 · 向字限定与同案行为核对](条文补录8101.lean#L131) · [第 42 条 · 日数余量](条文补录001.lean#L1038) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 44 条 · 日数余量](条文补录001.lean#L1056) · [第 45 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 46 条 · 义务和义务分句分别核对](条文补录14820.lean#L12) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 48 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 49 条 · 提前量](条文补录101.lean#L427) · [第 50 条 · 清单义务适用](条文补录2001.lean#L97) · [第 51 条 · 并列行为核对](条文补录2301.lean#L152) · [第 52 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 53 条 · 条件义务](条文补录401.lean#L756) · [第 54 条 · 条件义务](条文补录401.lean#L769) · [第 55 条 · 分句条件义务](条文补录601.lean#L352) · [第 56 条 · 会同办理](条文补录1201.lean#L273) · [第 57 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 58 条 · 同句分段核对义务与禁止](条文补录14811.lean#L48) · [第 59 条 · 义务](行为规范001.lean#L457) · [第 60 条 · 办理场合下的义务记录](条文补录12301.lean#L64) · [第 61 条 · 列举禁令的行为命中](条文补录12801.lean#L114) · [第 62 条 · 阶段禁止](条文补录501.lean#L366) · [第 63 条 · 禁止行为](条文补录001.lean#L1074) · [第 64 条 · 办理管理主体](条文补录2201.lean#L324) · [第 65 条 · 义务与禁止](条文补录601.lean#L365) · [第 66 条 · 办理管理主体](条文补录2201.lean#L337) · [第 67 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 69 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 70 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 72 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 73 条 · 并列行为核对](条文补录2301.lean#L166) · [第 75 条 · 并列两项任务](条文补录1101.lean#L91) · [第 76 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L27) · [77](吉林市物业管理条例.lean#L64) · [第 78 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 80 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 81 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L216) · [第 82 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 83 条 · 条件许可行为](条文补录901.lean#L324) · [第 85 条 · 罚款上限](条文补录101.lean#L439) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 89 条 · 义务](行为规范001.lean#L461) · [第 90 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 91 条 · 施行日](条文补录14203.lean#L315) |
| [吉林市电梯安全管理条例](原文/吉林市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L390) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 并列行为核对](条文补录2301.lean#L180) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 加强工作](条文补录1701.lean#L116) · [第 9 条 · 条件义务](条文补录401.lean#L782) · [第 10 条 · 义务与禁止](条文补录601.lean#L378) · [第 11 条 · 并列行为核对](条文补录2301.lean#L194) · [12](吉林市电梯安全管理条例.lean#L15) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 14 条 · 分项义务](条文补录301.lean#L406) · [第 15 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L468) · [第 17 条 · 分项禁止](条文补录301.lean#L431) · [第 18 条 · 分项义务](条文补录301.lean#L455) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 20 条 · 立即办理](条文补录1201.lean#L286) · [第 21 条 · 义务](行为规范001.lean#L472) · [第 22 条 · 列举情形之一](条文补录301.lean#L480) · [第 23 条 · 条件许可行为](条文补录901.lean#L337) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 25 条 · 并列行为核对](条文补录2301.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L476) · [第 27 条 · 义务](行为规范001.lean#L480) · [第 28 条 · 义务](行为规范001.lean#L484) · [第 29 条 · 条件义务](条文补录401.lean#L795) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 31 条 · 义务](行为规范001.lean#L488) · [第 32 条 · 权利行使对象核对](条文补录2901.lean#L68) · [第 33 条 · 罚款区间](条文补录001.lean#L1092) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 35 条 · 施行日](条文补录001.lean#L1112) |
| [吉林市防洪条例](原文/吉林市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L531) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 5 条 · 转引依据与办理记录](条文补录14807.lean#L10) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 10 条 · 办理管理主体](条文补录2201.lean#L376) · [第 11 条 · 并列行为核对](条文补录2301.lean#L250) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 13 条 · 备案报送路径与载明机关](条文补录14805.lean#L10) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 16 条 · 禁止](行为规范001.lean#L510) · [第 17 条 · 制定编制主体](条文补录2201.lean#L389) · [20](吉林市防洪条例.lean#L11) · [第 22 条 · 罚款区间](数值规则.lean#L321) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) |
| [吉林市住宅物业管理条例](原文/吉林市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 日数余量](条文补录001.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L158) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 9 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 12 条 · 数量下限](条文补录101.lean#L113) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 14 条 · 数量下限](条文补录101.lean#L125) · [第 15 条 · 列举情形之一](条文补录301.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L166) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L27) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 21 条 · 日数余量](条文补录001.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L53) · [第 23 条 · 数量下限](条文补录101.lean#L137) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L170) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 提前量](条文补录101.lean#L148) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 阶段禁止](条文补录501.lean#L41) · [第 32 条 · 指导职责核对](条文补录2801.lean#L13) · [第 33 条 · 层级履行核对](条文补录4701.lean#L13) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L174) · [第 36 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 期限余量](数值规则.lean#L11) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L25) |
| [吉林市住房公积金管理条例](原文/吉林市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 普遍禁止](条文补录701.lean#L14) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 7 条 · 义务与禁止](条文补录601.lean#L79) · [第 8 条 · 周期办理](条文补录1201.lean#L39) · [第 9 条 · 权利和权利分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 日数余量](条文补录001.lean#L67) · [第 11 条 · 日数余量](条文补录001.lean#L80) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 15 条 · 工作日数余量](条文补录001.lean#L95) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 18 条 · 日数余量](条文补录001.lean#L109) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 21 条 · 数量上限](条文补录101.lean#L161) · [第 22 条 · 列举情形之一](条文补录301.lean#L67) · [第 23 条 · 工作日数余量](条文补录001.lean#L122) · [第 24 条 · 普遍禁止](条文补录701.lean#L27) · [第 25 条 · 期限余量](数值规则.lean#L25) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 31 条 · 施行日](条文补录14203.lean#L79) |
| [吉林市地方立法条例](原文/吉林市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L31) · [第 4 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L200) · [第 7 条 · 义务](行为规范001.lean#L204) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 条件许可行为](条文补录901.lean#L116) · [第 18 条 · 派员职责核对](条文补录2801.lean#L39) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 过半数](条文补录101.lean#L227) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L129) · [第 26 条 · 条件义务](条文补录401.lean#L119) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L142) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 条件义务](条文补录401.lean#L132) · [第 33 条 · 数量下限](条文补录101.lean#L240) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 35 条 · 报告报送要求](条文补录2401.lean#L37) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 41 条 · 过半数](条文补录101.lean#L251) · [第 42 条 · 可选办理方式](条文补录3101.lean#L138) · [第 43 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 45 条 · 义务](行为规范001.lean#L208) · [第 46 条 · 决定审批主体](条文补录2201.lean#L129) · [第 47 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 48 条 · 期限余量](数值规则.lean#L52) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 53 条 · 日数余量](条文补录001.lean#L222) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 55 条 · 主体权利行使](条文补录901.lean#L155) · [第 56 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 办理程度核对](条文补录2501.lean#L13) · [第 61 条 · 报告报送要求](条文补录2401.lean#L50) · [第 62 条 · 条件义务](条文补录401.lean#L145) · [第 63 条 · 职责分工事项](条文补录801.lean#L71) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 67 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 68 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 69 条 · 施行日](条文补录14203.lean#L121) |
| [吉林市城区供热管理条例](原文/吉林市城区供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L215) · [第 7 条 · 义务](行为规范001.lean#L219) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L223) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 并列义务](条文补录401.lean#L171) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 条件禁止](条文补录401.lean#L184) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 21 条 · 期限余量](数值规则.lean#L65) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 义务](行为规范001.lean#L227) · [第 24 条 · 阶段禁止](条文补录501.lean#L93) · [第 25 条 · 分项义务](条文补录301.lean#L119) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L231) · [第 28 条 · 条件义务](条文补录401.lean#L210) · [第 29 条 · 办理管理主体](条文补录2201.lean#L142) · [第 30 条 · 日数余量](条文补录001.lean#L236) · [第 31 条 · 禁止](行为规范001.lean#L235) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L223) · [第 36 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 37 条 · 任一情形](条文补录001.lean#L249) · [第 38 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 39 条 · 配合职责核对](条文补录2801.lean#L78) · [第 40 条 · 禁止行为](条文补录001.lean#L266) · [第 42 条 · 义务](行为规范001.lean#L239) · [第 44 条 · 周期办理](条文补录1201.lean#L52) · [第 45 条 · 阶段义务](条文补录501.lean#L106) · [第 46 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 47 条 · 条件义务](条文补录401.lean#L236) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 50 条 · 制定文件](条文补录1601.lean#L38) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 52 条 · 及时办理](条文补录1201.lean#L65) · [第 53 条 · 组织活动](条文补录1701.lean#L25) · [第 54 条 · 罚款区间](条文补录001.lean#L286) · [第 56 条 · 任一情形](条文补录001.lean#L299) · [第 57 条 · 任一情形](条文补录001.lean#L319) · [第 58 条 · 罚款区间](条文补录001.lean#L334) · [第 59 条 · 罚款区间](条文补录001.lean#L352) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 64 条 · 施行日](条文补录14203.lean#L138) |
| [吉林市城市园林绿化条例](原文/吉林市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 义务](行为规范001.lean#L246) · [第 5 条 · 组织实施主体](条文补录2201.lean#L168) · [第 6 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L44) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 10 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L250) · [第 13 条 · 直接负责事项](条文补录801.lean#L101) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 15 条 · 禁止](行为规范001.lean#L254) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 18 条 · 禁止行为](条文补录001.lean#L371) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 22 条 · 条件许可行为](条文补录901.lean#L181) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L314) |
| [吉林市城市客运出租汽车管理条例](原文/吉林市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 8 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 9 条 · 全部条件](条文补录001.lean#L389) · [第 10 条 · 全部条件](条文补录001.lean#L408) · [第 11 条 · 分项义务](条文补录301.lean#L144) · [第 12 条 · 日数余量](条文补录001.lean#L425) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 条件禁止](条文补录401.lean#L275) · [第 16 条 · 义务](行为规范001.lean#L261) · [第 17 条 · 义务](行为规范001.lean#L265) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 19 条 · 分项义务](条文补录301.lean#L164) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 21 条 · 任一情形](条文补录001.lean#L443) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 24 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L132) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L63) · [第 29 条 · 制定编制主体](条文补录2201.lean#L181) · [第 30 条 · 条件许可行为](条文补录901.lean#L194) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 期限余量](数值规则.lean#L99) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 追责前提及认定核对](条文补录14802.lean#L11) · [第 35 条 · 条件许可行为](条文补录901.lean#L207) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 38 条 · 施行日](条文补录14203.lean#L166) |
| [吉林市工业遗产保护与利用条例](原文/吉林市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L290) · [第 9 条 · 制定编制主体](条文补录2201.lean#L207) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 11 条 · 义务](行为规范001.lean#L294) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L298) · [第 14 条 · 工作日数余量](条文补录001.lean#L613) · [第 15 条 · 义务](行为规范001.lean#L302) · [第 16 条 · 公告发布主体](条文补录2201.lean#L220) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 18 条 · 层级权限核对](条文补录4701.lean#L58) · [第 19 条 · 工作日数余量](条文补录001.lean#L627) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 政策表述与事项](条文补录14815.lean#L13) · [第 27 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 28 条 · 禁止行为](条文补录001.lean#L640) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L658) · [31](施行日期.lean#L1) |
| [吉林市文明祭祀管理条例](原文/吉林市文明祭祀管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 5 条 · 开展活动](条文补录1701.lean#L77) · [第 6 条 · 层级履行核对](条文补录4701.lean#L73) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 8 条 · 条件义务](条文补录401.lean#L509) · [第 9 条 · 罚款区间](数值规则.lean#L161) · [第 10 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 12 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 14 条 · 施行日](条文补录001.lean#L820) |
| [吉林市无偿献血条例](原文/吉林市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7) | 24 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L95) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 15 条 · 义务](行为规范001.lean#L99) · [第 19 条 · 义务](行为规范001.lean#L103) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 24 条 · 施行日](条文补录14203.lean#L256) |
| [吉林市无规定动物疫病区建设管理条例](原文/吉林市无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b) | 40 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 义务](行为规范001.lean#L118) · [第 17 条 · 条件义务](条文补录401.lean#L535) · [第 20 条 · 义务](行为规范001.lean#L122) · [第 21 条 · 条件义务](条文补录401.lean#L548) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 27 条 · 义务](行为规范001.lean#L126) · [第 29 条 · 条件义务](条文补录401.lean#L561) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 35 条 · 罚款上限](条文补录101.lean#L347) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L522) |
| [吉林市档案管理条例](原文/吉林市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 并列依据核对](条文补录2301.lean#L68) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L382) · [第 12 条 · 义务](行为规范001.lean#L386) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 14 条 · 任一情形](条文补录001.lean#L851) · [第 15 条 · 任一情形](条文补录001.lean#L869) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [第 18 条 · 义务](行为规范001.lean#L390) · [第 19 条 · 主体许可行为](条文补录901.lean#L233) · [第 20 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 22 条 · 期限余量](数值规则.lean#L190) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L130) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 可选办理方式](条文补录3101.lean#L180) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 主体许可行为](条文补录901.lean#L246) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 31 条 · 罚款区间](条文补录001.lean#L888) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 34 条 · 条件许可行为](条文补录901.lean#L259) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L538) |
| [吉林市森林资源管理条例](原文/吉林市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 制定编制主体](条文补录2201.lean#L246) · [第 7 条 · 适用语境与禁止行为](条文补录13801.lean#L147) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 9 条 · 前置时点下的禁令记录](条文补录12301.lean#L47) · [第 10 条 · 分句条件禁止](条文补录601.lean#L287) · [第 11 条 · 数量上限](条文补录101.lean#L364) · [第 12 条 · 条件义务](条文补录401.lean#L574) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 17 条 · 组织实施主体](条文补录2201.lean#L259) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 19 条 · 直接负责事项](条文补录801.lean#L221) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 条件义务](条文补录401.lean#L587) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 23 条 · 比例下限](条文补录101.lean#L382) · [第 24 条 · 禁止](行为规范001.lean#L133) · [第 25 条 · 普遍禁止](条文补录701.lean#L53) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 28 条 · 协助职责核对](条文补录2801.lean#L104) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 32 条 · 公示公开要求](条文补录2401.lean#L102) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 36 条 · 条件许可行为](条文补录901.lean#L272) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L570) |
| [吉林市民办教育促进条例](原文/吉林市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L293) · [第 4 条 · 直接负责事项](条文补录801.lean#L251) · [第 5 条 · 义务](行为规范001.lean#L397) · [第 6 条 · 登记备案要求](条文补录2401.lean#L115) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L262) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 可选行为记录](条文补录9901.lean#L50) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 12 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 14 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L401) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 18 条 · 可选行为记录](条文补录9901.lean#L69) · [第 20 条 · 办理管理主体](条文补录2201.lean#L272) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 26 条 · 并列义务](条文补录401.lean#L613) · [第 27 条 · 期限余量](数值规则.lean#L211) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 并列行为核对](条文补录2301.lean#L96) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 33 条 · 支持事项](条文补录1501.lean#L110) · [第 34 条 · 阶段义务](条文补录501.lean#L275) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 37 条 · 条件许可行为](条文补录901.lean#L298) · [第 38 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 41 条 · 施行日](条文补录14401.lean#L14) |
| [吉林市气象灾害防御条例](原文/吉林市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 及时办理](条文补录1201.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 周期办理](条文补录1201.lean#L195) · [第 6 条 · 分句条件义务](条文补录601.lean#L300) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L408) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 义务](行为规范001.lean#L412) · [第 12 条 · 并列两项任务](条文补录1101.lean#L65) · [第 13 条 · 阶段义务](条文补录501.lean#L288) · [第 14 条 · 及时办理](条文补录1201.lean#L208) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L416) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 18 条 · 数量下限](条文补录101.lean#L395) · [第 19 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L156) · [第 23 条 · 全部条件](条文补录001.lean#L901) · [第 24 条 · 分句条件禁止](条文补录601.lean#L313) · [第 25 条 · 并列义务](条文补录401.lean#L639) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 29 条 · 义务](行为规范001.lean#L420) · [第 30 条 · 条件禁止](条文补录401.lean#L652) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 34 条 · 普遍禁止](条文补录701.lean#L66) · [第 35 条 · 期限余量](数值规则.lean#L226) · [第 37 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 40 条 · 施行日](条文补录14203.lean#L287) |
| [吉林市水土保持条例](原文/吉林市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1) | 31 | [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 12 条 · 必经手续要求](条文补录3501.lean#L55) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 16 条 · 条件义务](条文补录401.lean#L665) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 19 条 · 编制文件](条文补录1601.lean#L103) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 21 条 · 必经手续要求](条文补录3501.lean#L69) · [第 22 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 办理管理主体](条文补录2201.lean#L285) · [第 25 条 · 阶段义务](条文补录501.lean#L301) · [第 26 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 27 条 · 罚款区间](数值规则.lean#L239) · [第 28 条 · 条件许可行为](条文补录901.lean#L311) · [第 29 条 · 禁止](行为规范001.lean#L427) |
| [吉林市清真食品管理条例](原文/吉林市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 支持职责核对](条文补录2801.lean#L117) · [第 6 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 10 条 · 罚款区间](条文补录001.lean#L931) · [第 11 条 · 罚款区间](数值规则.lean#L260) · [第 12 条 · 罚款区间](条文补录001.lean#L944) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L682) |
| [吉林市烟草专卖管理若干规定](原文/吉林市烟草专卖管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 4 条 · 职责分工事项](条文补录801.lean#L296) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 6 条 · 直接负责事项](条文补录801.lean#L311) · [第 7 条 · 期限余量](数值规则.lean#L273) · [第 8 条 · 符合要求核对](条文补录3801.lean#L124) · [第 9 条 · 普遍禁止](条文补录701.lean#L105) · [第 11 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 14 条 · 倍数罚款](条文补录101.lean#L407) · [第 15 条 · 任一情形](条文补录001.lean#L957) · [第 16 条 · 办理管理主体](条文补录2201.lean#L298) · [第 17 条 · 施行日](条文补录14203.lean#L301) |
| [吉林市科学技术协会条例](原文/吉林市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 5 条 · 并列义务](条文补录401.lean#L808) · [第 6 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 8 条 · 义务](行为规范001.lean#L140) · [第 9 条 · 组织职责核对](条文补录2801.lean#L130) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 12 条 · 义务](行为规范001.lean#L144) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 16 条 · 选项和义务分句分别核对](条文补录10301.lean#L92) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 23 条 · 施行日](条文补录14203.lean#L329) |
| [吉林市科学技术进步条例](原文/吉林市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L499) · [第 3 条 · 并列义务](条文补录401.lean#L821) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 6 条 · 并列行为核对](条文补录2301.lean#L236) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 9 条 · 层级履行核对](条文补录4701.lean#L118) · [第 10 条 · 鼓励职责核对](条文补录2801.lean#L143) · [第 11 条 · 鼓励支持职责核对](条文补录2801.lean#L156) · [第 12 条 · 支持事项](条文补录1501.lean#L166) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L168) · [第 15 条 · 鼓励支持职责核对](条文补录2801.lean#L169) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 组织职责核对](条文补录2801.lean#L182) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L195) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 21 条 · 并列三项任务](条文补录1101.lean#L130) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 鼓励职责核对](条文补录2801.lean#L208) · [第 25 条 · 并列两项任务](条文补录1101.lean#L156) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 主体许可行为](条文补录901.lean#L350) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 30 条 · 并列两项任务](条文补录1101.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L151) · [第 32 条 · 比例下限](条文补录101.lean#L456) · [第 33 条 · 鼓励职责核对](条文补录2801.lean#L221) · [第 34 条 · 条件义务](条文补录401.lean#L834) · [第 35 条 · 加强工作](条文补录1701.lean#L129) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 38 条 · 主体许可行为](条文补录901.lean#L363) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 43 条 · 数量下限](条文补录101.lean#L470) · [第 44 条 · 条件许可行为](条文补录901.lean#L376) · [第 45 条 · 条件许可行为](条文补录901.lean#L389) · [第 47 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 49 条 · 层级履行核对](条文补录4701.lean#L133) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 53 条 · 施行日](条文补录14203.lean#L346) |
| [吉林市绿化管理条例](原文/吉林市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 地域和事项](条文补录301.lean#L515) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 5 条 · 办理管理主体](条文补录2201.lean#L350) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 9 条 · 义务](行为规范001.lean#L495) · [第 10 条 · 阶段禁止](条文补录501.lean#L379) · [第 12 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 13 条 · 组织实施主体](条文补录2201.lean#L363) · [第 14 条 · 义务](行为规范001.lean#L499) · [第 15 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 17 条 · 义务履行逐份记录核对](条文补录14817.lean#L66) · [第 19 条 · 直接负责事项](条文补录801.lean#L386) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 22 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L402) · [第 25 条 · 禁止行为](条文补录001.lean#L1125) · [第 26 条 · 禁止](行为规范001.lean#L503) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L176) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 33 条 · 处分对象及认定核对](条文补录13701.lean#L245) · [第 34 条 · 条件许可行为](条文补录901.lean#L415) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L746) |
| [吉林市餐厨垃圾管理条例](原文/吉林市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 制定编制主体](条文补录2201.lean#L402) · [第 6 条 · 义务](行为规范001.lean#L517) · [第 7 条 · 及时办理](条文补录1201.lean#L312) · [第 8 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 9 条 · 义务](行为规范001.lean#L521) · [第 10 条 · 分项义务](条文补录301.lean#L547) · [第 11 条 · 全部条件](条文补录001.lean#L1144) · [第 12 条 · 分项义务](条文补录301.lean#L567) · [第 13 条 · 全部条件](条文补录001.lean#L1163) · [第 14 条 · 分项义务](条文补录301.lean#L586) · [第 15 条 · 禁止](行为规范001.lean#L525) · [第 16 条 · 分项禁止](条文补录301.lean#L606) · [第 17 条 · 如实提供](条文补录1201.lean#L325) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 19 条 · 义务](行为规范001.lean#L529) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 22 条 · 义务](行为规范001.lean#L533) · [第 23 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 24 条 · 责令事项核对](条文补录2601.lean#L12) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 30 条 · 施行日](条文补录14203.lean#L360) |
| [吉林市高危体育经营活动管理条例](原文/吉林市高危体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 3 条 · 地域和事项](条文补录301.lean#L626) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 全部条件](条文补录001.lean#L1182) · [第 6 条 · 期限余量](数值规则.lean#L338) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 10 条 · 分项义务](条文补录301.lean#L642) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 12 条 · 罚款区间](条文补录001.lean#L1200) · [第 14 条 · 条件许可行为](条文补录901.lean#L428) · [第 15 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 17 条 · 施行日](条文补录14203.lean#L374) |
