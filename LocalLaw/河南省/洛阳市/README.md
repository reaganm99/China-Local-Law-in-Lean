# 洛阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **53 件**。其中 53 件合计 **1,968 条**，0 件条数待核。已开始 53 件，含 1687 条规则和 52 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [洛阳市《文物保护法》实施细则](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59)

索引公布日 2024-04-23，施行日 2024-04-23。

> 第十六条　文物保护单位中属于国家所有的纪念建筑物或古建筑（含附属建筑），未经市文物行政管理部门报上一级文物行政管理部门同意，并报原公布的人民政府批准，不得改变其管理体制和隶属关系。

[第 16 条 · 国有纪念建筑物或古建筑的管理体制和隶属关系变更 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有纪念建筑物或古建筑的管理体制和隶属关系变更。适用对象未经上级文物部门同意或未经原公布政府批准，不得变更 -/
def managementChangeBarred (covered upperConsent originalApproval : Bool) : Prop :=
  covered = true ∧ ¬ (upperConsent = true ∧ originalApproval = true)

theorem changeRequiresBothApprovals (upperConsent originalApproval : Bool)
    (notBarred : ¬ managementChangeBarred true upperConsent originalApproval) :
    upperConsent = true ∧ originalApproval = true := by
  cases upperConsent <;> cases originalApproval <;> simp_all [managementChangeBarred]

example : managementChangeBarred true true false := by unfold managementChangeBarred; decide
example : ¬ managementChangeBarred true true true := by unfold managementChangeBarred; decide
```

</details>

> 第二十二条　一切考古发掘单位，均应及时向市文物行政管理部门提出发掘情况的报告，并应尽快编写发掘学术报告。发掘学术报告编出后，所有出土文物应列出清单，除根据需要经市文物行政管理部门报省文物行政管理部门批准，留下少数标本外，移交市文物行政管理部门指定的单位保管，任何单位和个人不得侵占，未经发掘单位同意，任何人不得发表尚未公开发表的文物资料。

[第 22 条 · 发掘学术报告完成后的出土文物移交 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发掘学术报告完成后的出土文物移交。报告编出后应向市文物部门指定单位移交，按需要经市报省批准留存的少数标本除外 -/
def transferRequired (reportCompleted retentionNeeded fewSpecimens provincialApprovalViaCity : Bool) : Prop :=
  reportCompleted = true ∧
    ¬ (retentionNeeded = true ∧ fewSpecimens = true ∧ provincialApprovalViaCity = true)

theorem unapprovedSpecimensMustBeTransferred (retentionNeeded fewSpecimens : Bool) :
    transferRequired true retentionNeeded fewSpecimens false := by
  simp [transferRequired]

example : transferRequired true true true false := by unfold transferRequired; decide
example : ¬ transferRequired true true true true := by unfold transferRequired; decide
```

</details>

### [洛阳市企业职工民主权利保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9)

索引公布日 2001-08-06。

> 第十四条　企业董事会、监事会召开会议，应当于十日前将会议议题及内容书面通知职工董事、职工监事。职工董事、职工监事应当就会议议题和涉及职工切身利益的事项征询职工和工会的意见。\
> 职工董事、职工监事应当按照大多数职工的意愿履行职务，向职工（代表）大会负责，并定期向职工（代表）大会述职或报告工作。\

[第 14 条 · 企业董事会、监事会召开会议的书面通知 · 查看 Lean 形式化](洛阳市企业职工民主权利保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业董事会、监事会召开会议的书面通知。向职工董事、职工监事提前至少十日书面告知议题及内容。 -/
def TimelyMeetingNotice (leadDays : Nat) (written hasAgenda hasContent : Bool) : Prop :=
  10 ≤ leadDays ∧ written = true ∧ hasAgenda = true ∧ hasContent = true

theorem notice_of_eleven_days (leadDays : Nat) (h : 11 ≤ leadDays) :
    TimelyMeetingNotice leadDays true true true :=
  ⟨Nat.le_trans (by decide : 10 ≤ 11) h, rfl, rfl, rfl⟩

example : TimelyMeetingNotice 10 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 9 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 12 true true false := by
  unfold TimelyMeetingNotice
  decide
```

</details>

> 第十六条　国有、集体及国有、集体控股企业实行厂务公开制度。凡涉及企业经营管理、职工切身利益、企业领导人廉洁自律的重大事项以及绝大多数职工认为应当公开的事项，除法律另有规定和企业的商业秘密外，都应当通过职工（代表）大会、厂务公开栏等形式予以公开，听取职工意见，接受职工监督。\
> 厂务公开的具体范围、内容和程序由职工（代表）大会讨论决定。\

[第 16 条 · 实行厂务公开制度的企业的事项公开义务 · 查看 Lean 形式化](洛阳市企业职工民主权利保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行厂务公开制度的企业的事项公开义务。相关重大事项或绝大多数职工要求公开的事项原则上应公开。法律另有规定或涉及企业商业秘密的事项属于例外。 -/
def FactoryDisclosureRequired
    (coveredEnterprise majorMatter employeeDemand legalException tradeSecret : Bool) : Prop :=
  coveredEnterprise = true ∧ (majorMatter = true ∨ employeeDemand = true) ∧
    legalException = false ∧ tradeSecret = false

theorem trade_secret_excludes_disclosure_duty (coveredEnterprise majorMatter employeeDemand legalException : Bool) :
    ¬ FactoryDisclosureRequired coveredEnterprise majorMatter employeeDemand legalException true := by
  intro required
  cases required.2.2.2

example : FactoryDisclosureRequired true false true false false := by
  unfold FactoryDisclosureRequired
  decide

example : ¬ FactoryDisclosureRequired true true true true false := by
  unfold FactoryDisclosureRequired
  decide
```

</details>

### [洛阳市保护和奖励维护社会治安见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af)

索引公布日 2002-12-23。

> 第十一条　公民因见义勇为误工的，视同出勤。因见义勇为致残的，由单位或户籍所在地的民政部门按照因公（工）伤残待遇对待；致残后完全丧失劳动能力的，由户籍所在地的民政部门按上一年度当地居民人均消费性支出两倍以上的标准向其逐年发放生活费用；生活完全不能自理且家庭无人照顾的，由户籍所在地的民政部门安置供养。\

[第 11 条 · 致残后完全丧失劳动能力时逐年发放生活费用的标准 · 查看 Lean 形式化](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 致残后完全丧失劳动能力时逐年发放生活费用的标准。在见义勇为致残且完全丧失劳动能力的前提下，由户籍所在地民政部门按上一年度当地居民人均消费性支出两倍以上的标准逐年发放生活费用。金额采用同一最小货币单位。 -/
def livingExpenseStandard (disabledByAct lostAllWorkCapacity : Bool)
    (priorYearExpenditure annualPayment : Nat) : Prop :=
  disabledByAct = true ∧ lostAllWorkCapacity = true ∧
    2 * priorYearExpenditure ≤ annualPayment

theorem double_expenditure_meets_standard (expenditure : Nat) :
    livingExpenseStandard true true expenditure (2 * expenditure) := by
  exact ⟨rfl, rfl, Nat.le_refl _⟩

example : livingExpenseStandard true true 12000 24000 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true true 12000 23999 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true false 12000 24000 := by
  unfold livingExpenseStandard
  decide
```

</details>

> 第十六条　见义勇为人员的合法权益依照本条例未得到保护的，本人及其亲属或者所在单位、村（居）民委员会可以向公安、民政、劳动和社会保障等部门提出申诉，有关部门应当自接到申诉之日起十个工作日内向申诉人作出答复。对于拒不履行本条例规定职责的单位，由市、县（市、区）人民政府责令履行，并对责任人视情节作出处理。\

[第 16 条 · 有关部门接到申诉后向申诉人答复的期限 · 查看 Lean 形式化](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门接到申诉后向申诉人答复的期限。自接到申诉之日起计，答复至迟在第十个工作日。以已经依规定接到申诉为前提，工作日序号从一开始。 -/
def timelyComplaintReply (repliedToComplainant : Bool) (workingDay : Nat) : Prop :=
  repliedToComplainant = true ∧ 1 ≤ workingDay ∧ workingDay ≤ 10

theorem reply_on_tenth_working_day : timelyComplaintReply true 10 := by
  unfold timelyComplaintReply
  decide

example : timelyComplaintReply true 1 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply true 11 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply false 10 := by
  unfold timelyComplaintReply
  decide
```

</details>

### [洛阳市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743)

2024年5月8日通过，2024年5月30日河南省人大常委会批准。

> 第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
> 本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
> 备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。

[第 22 条 · 第一款第一句（首次备案期限） · 查看 Lean 形式化](洛阳市停车管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide
```

</details>

### [洛阳市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd)

索引公布日 2020-12-22，施行日 2021-03-01。

> 第十五条　未被确定为历史文化街区，符合下列条件的区域，可以申报传统风貌区：
> （一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
> （二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。

[第 15 条 · 传统风貌区申报资格 · 查看 Lean 形式化](洛阳市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌区申报资格。尚非历史文化街区且建筑集中成片或传统街巷保存较完整，同时应体现地方历史时期地域文化特点 -/
def traditionalAreaApplicationAllowed
    (historicDistrict clusteredBuildings intactLanes reflectsRegionalHistory : Bool) : Prop :=
  historicDistrict = false ∧ (clusteredBuildings = true ∨ intactLanes = true) ∧
    reflectsRegionalHistory = true

theorem intactLanesSupportApplication (clusteredBuildings : Bool) :
    traditionalAreaApplicationAllowed false clusteredBuildings true true := by
  simp [traditionalAreaApplicationAllowed]

example : traditionalAreaApplicationAllowed false false true true := by unfold traditionalAreaApplicationAllowed; decide
example : ¬ traditionalAreaApplicationAllowed false false true false := by unfold traditionalAreaApplicationAllowed; decide
```

</details>

> 第十九条　编制保护规划应当经专家论证，并向社会公示，征求社会公众意见，必要时可以举行听证，公示时间不得少于三十日。
> 保护规划编制部门应当在报送审批的材料中附具专家和公众意见采纳情况及理由；经听证的，还应当附具听证笔录。

[第 19 条 · 保护规划公示和报审材料 · 查看 Lean 形式化](洛阳市历史文化名城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划公示和报审材料。编制须经专家论证、公示至少三十日并征求公众意见，报审材料附具意见采纳情况及理由，经听证还须附笔录 -/
def protectionPlanRequirementsMet (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse hearingHeld transcriptAttached : Bool) : Prop :=
  30 ≤ publicDays ∧ expertReview = true ∧ publicInput = true ∧ soughtOpinionResponse = true ∧
    (hearingHeld = true → transcriptAttached = true)

theorem hearingRequiresTranscript (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse transcriptAttached : Bool)
    (compliant : protectionPlanRequirementsMet publicDays expertReview publicInput
      soughtOpinionResponse true transcriptAttached) : transcriptAttached = true :=
  compliant.2.2.2.2 rfl

example : protectionPlanRequirementsMet 30 true true true true true := by
  simp [protectionPlanRequirementsMet]
example : ¬ protectionPlanRequirementsMet 30 true true true true false := by
  simp [protectionPlanRequirementsMet]
```

</details>

### [洛阳市城市中小学校幼儿园规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20)

国家库快照版本 4028abcc612777930161285ce6971c20。

> 第八条　编制中小学校、幼儿园布局专项规划时，中小学校、幼儿园建设数量及规模，应当符合下列标准：
> （一）每二万人口区域内预留一所三十六个班规模的中学建设用地；
> （二）每一万人口区域内预留一所二十四个班规模的小学建设用地；
> （三）每五千人口区域内预留一所六个班规模的幼儿园建设用地。

[第 8 条 · 三类固定人口区域的预留建设用地 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类固定人口区域的预留建设用地。二万人区域预留三十六班中学用地，一万人区域预留二十四班小学用地，五千人区域预留六班幼儿园用地 -/
inductive PlanningType where
  | middleSchool | primarySchool | kindergarten
  deriving DecidableEq

def reservationStandard : PlanningType → Nat × Nat
  | .middleSchool => (20000, 36)
  | .primarySchool => (10000, 24)
  | .kindergarten => (5000, 6)

def matchesStandard (kind : PlanningType) (population classes : Nat) : Prop :=
  reservationStandard kind = (population, classes)

theorem primarySchoolReservationStandard (classes : Nat) :
    matchesStandard .primarySchool 10000 classes ↔ classes = 24 := by
  simp [matchesStandard, reservationStandard, eq_comm]

example : matchesStandard .kindergarten 5000 6 := by unfold matchesStandard; decide
example : ¬ matchesStandard .middleSchool 20000 24 := by unfold matchesStandard; decide
```

</details>

> 第十条　中小学校、幼儿园布局专项规划，由本级人民政府提请同级人民代表大会常务委员会批准后实施。
> 中小学校、幼儿园布局专项规划经批准后，应当向社会公布。
> 经批准的中小学校、幼儿园布局专项规划，不得擅自修改。确需修改的，应当报原审批机关批准。

[第 10 条 · 布局专项规划的实施、公布与修订 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 布局专项规划的实施、公布与修订。本级政府提请同级人大常委会批准后实施，批准后向社会公布，确需修订的须经原机关批准 -/
def revisionPermitted (revisionNecessary originalAuthorityApproval : Bool) : Prop :=
  revisionNecessary = true ∧ originalAuthorityApproval = true

theorem necessaryRevisionRequiresOriginalApproval (originalAuthorityApproval : Bool) :
    revisionPermitted true originalAuthorityApproval ↔ originalAuthorityApproval = true := by
  simp [revisionPermitted]

example : revisionPermitted true true := by unfold revisionPermitted; decide
example : ¬ revisionPermitted true false := by unfold revisionPermitted; decide
```

</details>

> 第十九条　因城市建设，确需临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当在开工七日前书面通知中小学校、幼儿园，并采取相应的安全措施。

[第 19 条 · 临时开挖或截断校外通行道路的书面通知 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时开挖或截断校外通行道路的书面通知。因城市建设确需临时开挖或截断通行道路的，建设单位应至少提前七日书面通知学校或幼儿园 -/
def roadNoticeCompliant (daysBeforeWork : Nat) (noticeInWriting : Bool) : Prop :=
  7 ≤ daysBeforeWork ∧ noticeInWriting = true

theorem roadNoticeRequiresSevenDays (daysBeforeWork : Nat) (noticeInWriting : Bool)
    (compliant : roadNoticeCompliant daysBeforeWork noticeInWriting) : 7 ≤ daysBeforeWork :=
  compliant.1

example : roadNoticeCompliant 7 true := by unfold roadNoticeCompliant; decide
example : ¬ roadNoticeCompliant 6 true := by unfold roadNoticeCompliant; decide
```

</details>

### [洛阳市夏玉米制种管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee)

国家库快照版本 4028abcc612777930161284b17f709ee。

> 第五条　市、县（市、区）人民政府对符合下列条件之一的，给予表彰和奖励：\
> （一）年制种面积达一万亩以上的；\
> （二）选育的新品种通过审定的；\
> （三）新品种前三年内任何一年制种面积达三千亩以上的。

[第 5 条 · 表彰和奖励条件 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰和奖励条件。年制种面积达到一万亩、新品种通过审定，或新品种前三年任一年制种面积达到三千亩，三项符合其一即可。 -/
def awardEligible (annualArea : Nat) (approved : Bool)
    (firstYear secondYear thirdYear : Nat) : Prop :=
  10000 ≤ annualArea ∨ approved = true ∨
    3000 ≤ firstYear ∨ 3000 ≤ secondYear ∨ 3000 ≤ thirdYear

theorem award_iff_total_area_when_other_criteria_fail
    (annualArea firstYear secondYear thirdYear : Nat)
    (h₁ : firstYear < 3000) (h₂ : secondYear < 3000)
    (h₃ : thirdYear < 3000) :
    awardEligible annualArea false firstYear secondYear thirdYear ↔
      10000 ≤ annualArea := by
  simp [awardEligible, Nat.not_le_of_gt h₁, Nat.not_le_of_gt h₂, Nat.not_le_of_gt h₃]

example : awardEligible 9999 false 2999 3000 2999 := by
  unfold awardEligible
  decide
example : ¬ awardEligible 9999 false 2999 2999 2999 := by
  unfold awardEligible
  decide
```

</details>

> 第十二条　在种子生产隔离区内不得种植其它品种的玉米。\
> 因限制农户或经济组织在种子生产隔离区内种植其他品种的玉米而给其造成损失的，种子生产者应当予以补偿。

[第 12 条 · 隔离区限制种植造成损失的补偿 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隔离区限制种植造成损失的补偿。对农户或经济组织在种子生产隔离区内种植其他品种玉米的限制，如因此造成损失，种子生产者负补偿义务。 -/
def compensationRequired
    (isFarmerOrEconomicOrganization restrictsOtherCornInIsolationZone
      lossCausedByRestriction : Bool) : Prop :=
  isFarmerOrEconomicOrganization = true ∧
    restrictsOtherCornInIsolationZone = true ∧ lossCausedByRestriction = true

theorem no_compensation_without_caused_loss (eligible restricted : Bool) :
    ¬ compensationRequired eligible restricted false := by
  simp [compensationRequired]

example : compensationRequired true true true := by
  unfold compensationRequired
  decide
example : ¬ compensationRequired true false true := by
  unfold compensationRequired
  decide
```

</details>

### [洛阳市矿产资源管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47)

索引公布日 2000-10-18。

> 第八条　勘查项目完成后，自地质勘查报告被批准之日起三十日内，探矿权人应向市地质矿产行政主管部门报送审批意见书。\
> 因故需要撤销勘查项目的，探矿权人应在注销登记之日起三十日内向勘查项目所在地的县（市、区）地质矿产行政主管部门报告。\

[第 8 条 · 勘查行政报送期限和机关 · 查看 Lean 形式化](洛阳市矿产资源管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘查行政报送期限和机关。完成项目的审批意见书报市主管部门；注销项目向所在地县级主管部门报告。 -/
def submissionTimely (triggered correctAuthority : Bool) (elapsedDays : Nat) : Bool :=
  triggered && correctAuthority && decide (elapsedDays ≤ 30)

theorem submissionOnDayThirty (triggered correctAuthority : Bool) :
    submissionTimely triggered correctAuthority 30 = (triggered && correctAuthority) := by
  cases triggered <;> cases correctAuthority <;> decide

example : submissionTimely true true 30 = true := by decide
example : submissionTimely true true 31 = false := by decide
example : submissionTimely true false 20 = false := by decide
```

</details>

> 第二十二条　地质矿产行政主管部门应加强矿产资源补偿费的征收与管理。矿产资源补偿费纳入财政预算，实行专项管理，按规定用于矿产资源勘查支出、矿产资源保护支出和矿产资源补偿费征收部门经费补助，任何单位和个人不得截留、挪用。\
> 县（市、区）地质矿产行政主管部门未履行征收职责的，由市地质矿产行政主管部门责令其限期征收；逾期仍不履行征收职责的，报经省地质矿产行政主管部门批准，由市地质矿产行政主管部门直接予以征收。\

[第 22 条 · 市级主管部门直接征收条件 · 查看 Lean 形式化](洛阳市矿产资源管理办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管部门直接征收条件。县级主管部门未履行，经责令限期仍未履行的，报省主管部门批准后由市主管部门直接征收。 -/
def directCollection (orderedAfterNonperformance overdueStillUnperformed provincialApproval : Bool) : Bool :=
  orderedAfterNonperformance && overdueStillUnperformed && provincialApproval

theorem approvalRequiredForDirectCollection
    (ordered overdue : Bool) : directCollection ordered overdue false = false := by
  cases ordered <;> cases overdue <;> decide

example : directCollection true true true = true := by decide
example : directCollection true false true = false := by decide
```

</details>

### [洛阳市洛阳三彩保护与发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a)

索引公布日 2025-06-13。

> 第三十七条　本条例自2025年10月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [洛阳市《文物保护法》实施细则](原文/洛阳市《文物保护法》实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14403.lean#L11) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14404.lean#L10) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 10 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 阶段禁止](条文补录501.lean#L15) · [第 15 条 · 办理管理主体](条文补录2201.lean#L12) · [16](洛阳市《文物保护法》实施细则.lean#L11) · [第 17 条 · 直接负责事项](条文补录801.lean#L11) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [22](洛阳市《文物保护法》实施细则.lean#L27) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 适用语境与禁止行为](条文补录14406.lean#L11) · [第 25 条 · 办理管理主体](条文补录2201.lean#L25) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 指定主体实际经办的核对](条文补录14404.lean#L27) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 指定主体实际经办的核对](条文补录14404.lean#L44) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 必经手续要求](条文补录3501.lean#L13) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 36 条 · 并列主体的禁止行为](条文补录14405.lean#L11) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 40 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 41 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 45 条 · 任一情形](条文补录001.lean#L14) · [第 48 条 · 任一情形](条文补录001.lean#L30) · [第 54 条 · 条件许可行为](条文补录901.lean#L12) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 办理管理主体](条文补录2201.lean#L38) · [第 57 条 · 施行日](条文补录14402.lean#L14) |
| [洛阳市企业职工民主权利保障条例](原文/洛阳市企业职工民主权利保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14814.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录14803.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14819.lean#L10) · [第 6 条 · 适用语境与履行义务](条文补录14831.lean#L11) · [第 7 条 · 同句分段核对权利与义务](条文补录14822.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录14826.lean#L12) · [第 9 条 · 机构身份与应办事项记录](条文补录14819.lean#L28) · [第 10 条 · 参照依据与可比性记录](条文补录14815.lean#L10) · [第 12 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 13 条 · 适用语境与禁止行为](条文补录14831.lean#L28) · [14](洛阳市企业职工民主权利保障条例.lean#L11) · [第 15 条 · 同句分段核对义务与禁止](条文补录14822.lean#L30) · [16](洛阳市企业职工民主权利保障条例.lean#L36) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14831.lean#L45) · [第 19 条 · 指定主体实际经办的核对](条文补录14818.lean#L10) · [第 20 条 · 主语或事项与履行记录](条文补录14809.lean#L30) · [第 21 条 · 完整前件与应办分支](条文补录14807.lean#L11) · [第 25 条 · 刑事责任分支](条文补录14829.lean#L13) · [第 26 条 · 处分对象及认定核对](条文补录14808.lean#L11) · [第 27 条 · 参照依据与可比性记录](条文补录14815.lean#L26) · [第 28 条 · 施行日](条文补录14201.lean#L56) |
| [洛阳市保护和奖励维护社会治安见义勇为人员条例](原文/洛阳市保护和奖励维护社会治安见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af) | 19 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 3 条 · 完整前件与适用依据分支](条文补录14807.lean#L28) · [第 4 条 · 指定主体实际经办的核对](条文补录14818.lean#L27) · [第 5 条 · 限定方式与履行义务](条文补录14831.lean#L62) · [第 8 条 · 适用语境与选择办理](条文补录14831.lean#L79) · [11](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录14818.lean#L44) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 15 条 · 适用语境与履行义务](条文补录14831.lean#L96) · [16](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L37) · [第 17 条 · 处分对象及认定核对](条文补录14808.lean#L29) · [第 18 条 · 参照依据与可比性记录](条文补录14815.lean#L42) · [第 19 条 · 施行日](条文补录14402.lean#L31) |
| [洛阳市停车管理条例](原文/洛阳市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L251) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 支持事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 义务](行为规范001.lean#L259) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 15 条 · 办理程度核对](条文补录2501.lean#L39) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 18 条 · 标准规范核对](条文补录1401.lean#L52) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 及时办理](条文补录1201.lean#L65) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L42) · [22](洛阳市停车管理条例.lean#L16) · [第 23 条 · 提前量](条文补录101.lean#L109) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L263) · [第 26 条 · 分项义务](条文补录301.lean#L155) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 分项义务](条文补录301.lean#L176) · [第 29 条 · 分项义务](条文补录301.lean#L196) · [第 30 条 · 分项禁止](条文补录301.lean#L216) · [第 31 条 · 条件许可行为](条文补录901.lean#L64) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 36 条 · 义务](行为规范001.lean#L267) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 38 条 · 法律法规转致](条文补录1001.lean#L130) · [第 39 条 · 罚款区间](条文补录001.lean#L266) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L279) · [第 42 条 · 罚款区间](条文补录001.lean#L293) · [第 43 条 · 罚款区间](条文补录001.lean#L306) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 45 条 · 施行日](条文补录001.lean#L319) |
| [洛阳市历史文化名城保护条例](原文/洛阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14830.lean#L11) · [第 3 条 · 完整前件与适用依据分支](条文补录14807.lean#L45) · [第 4 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14818.lean#L61) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 8 条 · 并列主体的权利行使](条文补录14824.lean#L11) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 指定主体实际经办的核对](条文补录14818.lean#L78) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 并列行为核对](条文补录2301.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L296) · [第 14 条 · 计量要求的包含式下限](条文补录14817.lean#L11) · [15](洛阳市历史文化名城保护条例.lean#L11) · [第 17 条 · 直接负责事项](条文补录801.lean#L191) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [19](洛阳市历史文化名城保护条例.lean#L30) · [第 20 条 · 分句条件禁止](条文补录601.lean#L118) · [第 21 条 · 周期办理](条文补录1201.lean#L78) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 30 条 · 完整前件与适用依据分支](条文补录14401.lean#L11) · [第 31 条 · 适用语境与履行义务](条文补录14831.lean#L113) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 33 条 · 义务](行为规范001.lean#L300) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 35 条 · 所列节点之后的承办核对](条文补录10601.lean#L80) · [第 36 条 · 同一义务下的连续要求记录](条文补录14802.lean#L28) · [第 37 条 · 层级履行核对](条文补录4701.lean#L43) · [第 38 条 · 对字限定与同案行为核对](条文补录14805.lean#L11) · [第 39 条 · 鼓励事项](条文补录1501.lean#L166) · [第 40 条 · 完整前件与应办分支](条文补录14807.lean#L62) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 42 条 · 法律法规转致](条文补录1001.lean#L221) · [第 43 条 · 罚款区间](条文补录001.lean#L489) · [第 44 条 · 罚款区间](数值规则.lean#L138) · [第 45 条 · 罚款区间](条文补录001.lean#L502) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 50 条 · 施行日](条文补录001.lean#L515) |
| [洛阳市城市中小学校幼儿园规划建设管理条例](原文/洛阳市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L47) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 机构身份与应办事项记录](条文补录14819.lean#L46) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 指定主体实际经办的核对](条文补录14818.lean#L95) · [第 7 条 · 指定主体实际经办的核对](条文补录14818.lean#L112) · [8](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L11) · [第 9 条 · 同句分段核对义务与义务](条文补录14822.lean#L48) · [10](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L38) · [第 11 条 · 适用语境与履行义务](条文补录14831.lean#L130) · [第 12 条 · 机构身份与应办事项记录](条文补录14819.lean#L64) · [第 13 条 · 指定主体实际经办的核对](条文补录14818.lean#L129) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 前件与履行记录](条文补录14809.lean#L48) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L19) · [19](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L55) · [第 20 条 · 责令事项及前提核对](条文补录14808.lean#L47) · [第 21 条 · 责令事项及前提核对](条文补录14808.lean#L65) · [第 23 条 · 明示承办与办理环节](条文补录14804.lean#L10) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 施行日](条文补录14402.lean#L45) |
| [洛阳市夏玉米制种管理条例](原文/洛阳市夏玉米制种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [5](洛阳市夏玉米制种管理条例.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [12](洛阳市夏玉米制种管理条例.lean#L39) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L281) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 18 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L29) · [第 21 条 · 责令改正主体](条文补录2201.lean#L220) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 23 条 · 施行日](条文补录14201.lean#L210) |
| [洛阳市矿产资源管理办法](原文/洛阳市矿产资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L65) · [第 2 条 · 适用语境与履行义务](条文补录14831.lean#L164) · [第 3 条 · 机构身份与职责记录](条文补录14819.lean#L82) · [第 4 条 · 机构身份与应办事项记录](条文补录14819.lean#L100) · [第 5 条 · 指定主体实际经办的核对](条文补录14818.lean#L146) · [第 6 条 · 义务限定核对·依据或标准](条文补录14825.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L118) · [8](洛阳市矿产资源管理办法.lean#L11) · [第 9 条 · 义务限定核对·依据或标准](条文补录14825.lean#L33) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 12 条 · 义务](行为规范001.lean#L126) · [第 13 条 · 适用语境与履行义务](条文补录14831.lean#L181) · [第 14 条 · 制度运行与推行核对](条文补录14816.lean#L11) · [第 15 条 · 备案报送路径与载明机关](条文补录14812.lean#L10) · [第 16 条 · 正向行为及其限定核对](条文补录14826.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L134) · [第 19 条 · 经准许或通过后的事项时序](条文补录14827.lean#L12) · [第 20 条 · 适用语境与禁止行为](条文补录14831.lean#L198) · [第 21 条 · 指定主体共同办理的核对](条文补录14818.lean#L163) · [22](洛阳市矿产资源管理办法.lean#L28) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14806.lean#L12) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 26 条 · 可选行为记录](条文补录14820.lean#L12) · [第 27 条 · 可选行为记录](条文补录14820.lean#L31) · [第 28 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 29 条 · 完整前件与指定办理分支](条文补录14807.lean#L79) · [第 31 条 · 同句分段核对可选行为与可选行为](条文补录14822.lean#L66) · [第 32 条 · 义务中的两个备选分支](条文补录14821.lean#L12) · [第 33 条 · 刑事责任分支](条文补录14829.lean#L26) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 36 条 · 施行日](条文补录14201.lean#L406) |
| [洛阳市专利促进与保护条例](原文/洛阳市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L152) · [第 7 条 · 义务](行为规范001.lean#L156) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 两项禁止](条文补录601.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L164) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L168) · [第 22 条 · 义务](行为规范001.lean#L172) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 义务](行为规范001.lean#L176) · [第 28 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L180) · [第 31 条 · 义务](行为规范001.lean#L184) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 33 条 · 罚款区间](数值规则.lean#L11) · [第 34 条 · 同版引条前件](条文补录10201.lean#L12) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 施行日](条文补录14201.lean#L14) |
| [洛阳市中小学校学生人身伤害事故预防与处理条例](原文/洛阳市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 原则适用核对](条文补录3801.lean#L12) · [第 7 条 · 组织职责核对](条文补录2801.lean#L13) · [第 8 条 · 分项义务](条文补录301.lean#L46) · [第 9 条 · 分项义务](条文补录301.lean#L66) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 立即办理](条文补录1201.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 期限余量](数值规则.lean#L24) · [第 20 条 · 可选办理方式](条文补录3101.lean#L26) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 任一情形](条文补录001.lean#L47) · [第 29 条 · 事后授权分支核对](条文补录3701.lean#L40) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [洛阳市二里头遗址保护条例](原文/洛阳市二里头遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L191) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 办理管理主体](条文补录2201.lean#L51) · [第 8 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 9 条 · 征求职责核对](条文补录2801.lean#L26) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 禁止行为](条文补录001.lean#L66) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 并列三项任务](条文补录1101.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 罚款区间](数值规则.lean#L39) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 法律法规转致](条文补录1001.lean#L78) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 25 条 · 施行日](条文补录14201.lean#L28) |
| [洛阳市人民代表大会及其常务委员会地方立法程序规定](原文/洛阳市人民代表大会及其常务委员会地方立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L198) · [第 7 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 8 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L31) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 可选行为记录](条文补录9901.lean#L50) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 过半数](条文补录101.lean#L25) · [第 24 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 28 条 · 办理场合与履行记录](条文补录10701.lean#L66) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 报告报送要求](条文补录2401.lean#L11) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 听取职责核对](条文补录2801.lean#L39) · [第 35 条 · 可选行为记录](条文补录9901.lean#L69) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 39 条 · 过半数](条文补录101.lean#L38) · [第 40 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 41 条 · 期限余量](数值规则.lean#L57) · [第 42 条 · 条件义务](条文补录401.lean#L106) · [第 43 条 · 施行日](条文补录14201.lean#L42) |
| [洛阳市伊洛河保护条例](原文/洛阳市伊洛河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L64) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 8 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 义务与禁止](条文补录601.lean#L27) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 义务](行为规范001.lean#L205) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L209) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 义务](行为规范001.lean#L213) · [第 24 条 · 组织开展活动](条文补录1701.lean#L38) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L217) · [第 28 条 · 并列三项任务](条文补录1101.lean#L52) · [第 29 条 · 加强工作](条文补录1701.lean#L64) · [第 30 条 · 组织活动](条文补录1701.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L221) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 义务](行为规范001.lean#L225) · [第 36 条 · 责任转致核对](条文补录3301.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L86) · [第 39 条 · 罚款区间](数值规则.lean#L70) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 施行日](条文补录14201.lean#L70) |
| [洛阳市住宅物业管理条例](原文/洛阳市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 分项义务](条文补录301.lean#L86) · [第 7 条 · 分项义务](条文补录301.lean#L111) · [第 8 条 · 并列行为核对](条文补录2301.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L232) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 11 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 14 条 · 可选行为记录](条文补录9901.lean#L88) · [第 15 条 · 数量下限](条文补录101.lean#L51) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 18 条 · 数量下限](条文补录101.lean#L70) · [第 19 条 · 分项禁止](条文补录301.lean#L133) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 条件许可行为](条文补录901.lean#L38) · [第 22 条 · 任一情形](条文补录001.lean#L99) · [第 23 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L83) · [第 25 条 · 日数余量](条文补录001.lean#L115) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 28 条 · 条件许可行为](条文补录901.lean#L51) · [第 29 条 · 会同办理](条文补录1201.lean#L39) · [第 30 条 · 日数余量](条文补录001.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L240) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 加强工作](条文补录1701.lean#L103) · [第 34 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 37 条 · 数量下限](条文补录101.lean#L90) · [第 38 条 · 条件义务](条文补录401.lean#L145) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 40 条 · 及时办理](条文补录1201.lean#L52) · [第 41 条 · 禁止行为](条文补录001.lean#L142) · [第 42 条 · 禁止行为](条文补录001.lean#L167) · [第 43 条 · 分句条件义务](条文补录601.lean#L66) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 46 条 · 制定文件](条文补录1601.lean#L12) · [第 47 条 · 直接负责事项](条文补录801.lean#L86) · [第 48 条 · 制定编制主体](条文补录2201.lean#L77) · [第 49 条 · 并列原则核对](条文补录1401.lean#L39) · [第 50 条 · 鼓励事项](条文补录1501.lean#L82) · [第 51 条 · 义务](行为规范001.lean#L244) · [第 53 条 · 工作日数余量](条文补录001.lean#L187) · [第 54 条 · 分句条件义务](条文补录601.lean#L79) · [第 55 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 56 条 · 法律法规转致](条文补录1001.lean#L104) · [第 57 条 · 罚款区间](条文补录001.lean#L201) · [第 58 条 · 罚款区间](条文补录001.lean#L214) · [第 59 条 · 罚款区间](条文补录001.lean#L227) · [第 60 条 · 罚款区间](条文补录001.lean#L240) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 62 条 · 施行日](条文补录001.lean#L253) |
| [洛阳市公园和广场管理条例](原文/洛阳市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 规定要求核对](条文补录1401.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L274) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 12 条 · 直接负责事项](条文补录801.lean#L146) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 14 条 · 禁止](行为规范001.lean#L278) · [第 15 条 · 分项义务](条文补录301.lean#L240) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 提前量](条文补录101.lean#L122) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 并列行为核对](条文补录2301.lean#L82) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 24 条 · 分项禁止](条文补录301.lean#L261) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](数值规则.lean#L96) · [第 28 条 · 罚款区间](条文补录001.lean#L332) · [第 29 条 · 罚款区间](条文补录001.lean#L345) · [第 30 条 · 罚款区间](条文补录001.lean#L360) · [第 31 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 33 条 · 施行日](条文补录14201.lean#L84) |
| [洛阳市关林保护条例](原文/洛阳市关林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 8 条 · 禁止行为](条文补录001.lean#L373) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 11 条 · 义务](行为规范001.lean#L289) · [第 12 条 · 主体权利行使](条文补录901.lean#L77) · [第 13 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L91) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 并列三项任务](条文补录1101.lean#L104) · [第 19 条 · 罚款区间](条文补录001.lean#L393) · [第 20 条 · 罚款区间](条文补录001.lean#L409) · [第 21 条 · 罚款区间](数值规则.lean#L109) · [第 22 条 · 罚款区间](条文补录001.lean#L423) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 法律法规转致](条文补录1001.lean#L182) · [第 25 条 · 施行日](条文补录001.lean#L436) |
| [洛阳市养犬管理条例](原文/洛阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域及另有规定](条文补录301.lean#L286) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 主体许可行为](条文补录901.lean#L90) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 分项义务](条文补录301.lean#L305) · [第 13 条 · 全部条件](条文补录001.lean#L449) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 分项义务](条文补录301.lean#L326) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 数量上限](条文补录101.lean#L134) · [第 20 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 21 条 · 并列义务](条文补录401.lean#L210) · [第 22 条 · 任一情形](条文补录001.lean#L468) · [第 23 条 · 罚款区间](数值规则.lean#L122) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 25 条 · 法律法规转致](条文补录1001.lean#L208) · [第 26 条 · 施行日](条文补录14201.lean#L98) |
| [洛阳市县乡公路养护管理条例](原文/洛阳市县乡公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 清单职责适用](条文补录2001.lean#L13) · [第 8 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 清单职责适用](条文补录2001.lean#L41) · [第 10 条 · 清单职责适用](条文补录2001.lean#L55) · [第 11 条 · 办理管理主体](条文补录2201.lean#L90) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L112) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 16 条 · 组织实施主体](条文补录2201.lean#L103) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 20 条 · 组织实施主体](条文补录2201.lean#L116) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 22 条 · 禁止行为](条文补录001.lean#L528) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 责令改正主体](条文补录2201.lean#L129) · [第 25 条 · 限期指令核对](条文补录2601.lean#L26) · [第 26 条 · 责令改正主体](条文补录2201.lean#L142) · [第 28 条 · 罚款区间](数值规则.lean#L151) · [第 29 条 · 罚款区间](条文补录001.lean#L550) · [第 30 条 · 罚款区间](条文补录001.lean#L563) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 32 条 · 施行日](条文补录14201.lean#L112) |
| [洛阳市古树名木保护条例](原文/洛阳市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L223) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 周期办理](条文补录1201.lean#L91) · [第 8 条 · 鼓励事项](条文补录1501.lean#L180) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 并列义务](条文补录401.lean#L236) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 13 条 · 禁止行为](条文补录001.lean#L576) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 条件许可行为](条文补录901.lean#L103) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 罚款区间](数值规则.lean#L164) · [第 24 条 · 罚款区间](条文补录001.lean#L595) · [第 25 条 · 罚款区间](条文补录001.lean#L608) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 27 条 · 施行日](条文补录14201.lean#L126) |
| [洛阳市城乡规划条例](原文/洛阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 各级职责](条文补录701.lean#L53) · [第 4 条 · 听取职责核对](条文补录2801.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 9 条 · 组织活动](条文补录1701.lean#L129) · [第 10 条 · 义务](行为规范001.lean#L307) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 一致关系核对](条文补录2701.lean#L38) · [第 14 条 · 分句条件义务](条文补录601.lean#L157) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 18 条 · 数量下限](条文补录101.lean#L145) · [第 19 条 · 分项义务](条文补录301.lean#L369) · [第 20 条 · 任一情形](条文补录001.lean#L622) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 数量下限](条文补录101.lean#L157) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 26 条 · 分句条件义务](条文补录601.lean#L183) · [第 27 条 · 数量上限](条文补录101.lean#L172) · [第 28 条 · 条件义务](条文补录401.lean#L275) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 31 条 · 数量上限](条文补录101.lean#L183) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 34 条 · 数量上限](条文补录101.lean#L194) · [第 35 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 36 条 · 数量下限](条文补录101.lean#L206) · [第 37 条 · 条件义务](条文补录401.lean#L314) · [第 38 条 · 条件禁止](条文补录401.lean#L327) · [第 39 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 40 条 · 分句条件义务](条文补录601.lean#L196) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 43 条 · 日数余量](条文补录001.lean#L639) · [第 44 条 · 条件义务](条文补录401.lean#L340) · [第 45 条 · 数量上限](条文补录101.lean#L217) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 47 条 · 公示公开要求](条文补录2401.lean#L24) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 49 条 · 周期办理](条文补录1201.lean#L117) · [第 50 条 · 义务与禁止](条文补录601.lean#L209) · [第 51 条 · 义务](行为规范001.lean#L311) · [第 52 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 55 条 · 责任转致核对](条文补录3301.lean#L54) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 58 条 · 倍数罚款](条文补录101.lean#L228) · [第 59 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 60 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 62 条 · 任一情形](条文补录001.lean#L658) · [第 63 条 · 倍数罚款](条文补录101.lean#L246) · [第 64 条 · 罚款区间](条文补录001.lean#L674) · [第 65 条 · 期限余量](数值规则.lean#L177) · [第 66 条 · 数量下限](条文补录101.lean#L260) · [第 67 条 · 责令改正主体](条文补录2201.lean#L155) · [第 68 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 69 条 · 施行日](条文补录14201.lean#L140) |
| [洛阳市城市公共交通条例](原文/洛阳市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 3 条 · 地域和事项](条文补录301.lean#L388) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 6 条 · 职责分工事项](条文补录801.lean#L236) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 10 条 · 分句条件义务](条文补录601.lean#L222) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 条件义务](条文补录401.lean#L353) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L318) · [第 16 条 · 义务](行为规范001.lean#L322) · [第 17 条 · 禁止行为](条文补录001.lean#L687) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 19 条 · 标准规范核对](条文补录1401.lean#L117) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 22 条 · 全部条件](条文补录001.lean#L704) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 24 条 · 禁止](行为规范001.lean#L326) · [第 25 条 · 义务](行为规范001.lean#L330) · [第 26 条 · 提前量](条文补录101.lean#L271) · [第 27 条 · 规定要求核对](条文补录1401.lean#L130) · [第 28 条 · 组织实施主体](条文补录2201.lean#L168) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 30 条 · 义务](行为规范001.lean#L334) · [第 31 条 · 义务](行为规范001.lean#L338) · [第 32 条 · 分项义务](条文补录301.lean#L404) · [第 33 条 · 及时办理](条文补录1201.lean#L130) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L342) · [第 37 条 · 义务](行为规范001.lean#L346) · [第 38 条 · 义务](行为规范001.lean#L350) · [第 39 条 · 义务](行为规范001.lean#L354) · [第 40 条 · 期限余量](数值规则.lean#L191) · [第 41 条 · 义务](行为规范001.lean#L358) · [第 42 条 · 任一情形](条文补录001.lean#L720) · [第 43 条 · 罚款区间](条文补录001.lean#L736) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 47 条 · 施行日](条文补录14201.lean#L154) |
| [洛阳市城市市容和环境卫生管理条例](原文/洛阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 5 条 · 依规办理核对](条文补录3801.lean#L54) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 9 条 · 决定审批主体](条文补录2201.lean#L181) · [第 10 条 · 直接负责事项](条文补录801.lean#L251) · [第 11 条 · 办理管理主体](条文补录2201.lean#L194) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 14 条 · 标准规范核对](条文补录1401.lean#L143) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 18 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 26 条 · 义务](行为规范001.lean#L365) · [第 27 条 · 阶段义务](条文补录501.lean#L106) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 31 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 32 条 · 义务中的两项关联记录](条文补录14813.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L369) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 38 条 · 禁止行为](条文补录001.lean#L749) · [第 39 条 · 条件义务](条文补录401.lean#L379) · [第 40 条 · 法律法规转致](条文补录1001.lean#L273) · [第 41 条 · 罚款区间](条文补录001.lean#L767) · [第 42 条 · 罚款区间](条文补录001.lean#L786) · [第 43 条 · 罚款区间](数值规则.lean#L205) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 46 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 47 条 · 施行日](条文补录14201.lean#L168) |
| [洛阳市城市河渠管理条例](原文/洛阳市城市河渠管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a) | 36 | [第 2 条 · 明确事项核对](条文补录3001.lean#L38) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 7 条 · 办理管理主体](条文补录2201.lean#L207) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 9 条 · 加强工作](条文补录1701.lean#L142) · [第 10 条 · 结合关系核对](条文补录2701.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L376) · [第 12 条 · 规划方案核对](条文补录1401.lean#L169) · [第 13 条 · 明确事项核对](条文补录3001.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 规划方案核对](条文补录1401.lean#L182) · [第 16 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 20 条 · 义务](行为规范001.lean#L380) · [第 21 条 · 加强工作](条文补录1701.lean#L155) · [第 22 条 · 周期办理](条文补录1201.lean#L156) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 分句条件义务](条文补录601.lean#L261) · [第 26 条 · 加强工作](条文补录1701.lean#L168) · [第 27 条 · 禁止行为](条文补录001.lean#L800) · [第 29 条 · 主体权利行使](条文补录901.lean#L116) · [第 30 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 31 条 · 责任转致核对](条文补录3301.lean#L68) · [第 32 条 · 罚款区间](数值规则.lean#L218) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 36 条 · 施行日](条文补录14201.lean#L182) |
| [洛阳市城市绿化条例](原文/洛阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 并列五项任务](条文补录1101.lean#L117) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 条件义务](条文补录401.lean#L418) · [第 10 条 · 义务](行为规范001.lean#L387) · [第 11 条 · 数量下限](条文补录101.lean#L282) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 日数余量](条文补录001.lean#L822) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L391) · [第 21 条 · 义务](行为规范001.lean#L395) · [第 22 条 · 义务](行为规范001.lean#L399) · [第 23 条 · 禁止](行为规范001.lean#L403) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 禁止](行为规范001.lean#L407) · [第 26 条 · 日数余量](条文补录001.lean#L836) · [第 27 条 · 禁止行为](条文补录001.lean#L851) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 30 条 · 加强工作](条文补录1701.lean#L181) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 32 条 · 义务](行为规范001.lean#L411) · [第 33 条 · 期限余量](数值规则.lean#L236) · [第 34 条 · 会同办理](条文补录1201.lean#L182) · [第 35 条 · 法律法规转致](条文补录1001.lean#L299) · [第 36 条 · 罚款区间](条文补录001.lean#L874) · [第 37 条 · 倍数罚款](条文补录101.lean#L301) · [第 38 条 · 倍数罚款](条文补录101.lean#L315) · [第 39 条 · 限期指令核对](条文补录2601.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L887) · [第 41 条 · 任一情形](条文补录001.lean#L900) · [第 42 条 · 任一情形](条文补录001.lean#L916) · [第 43 条 · 任一情形](条文补录001.lean#L932) · [第 44 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 条件许可行为](条文补录901.lean#L129) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 50 条 · 施行日](条文补录14201.lean#L196) |
| [洛阳市城市绿线管理条例](原文/洛阳市城市绿线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 义务](行为规范001.lean#L418) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 期限余量](数值规则.lean#L254) · [第 8 条 · 阶段禁止](条文补录501.lean#L132) · [第 9 条 · 普遍禁止](条文补录701.lean#L92) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L422) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 16 条 · 罚款上限](条文补录101.lean#L329) · [第 17 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 20 条 · 施行日](条文补录001.lean#L949) |
| [洛阳市城市轨道交通条例](原文/洛阳市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L429) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 8 条 · 主语或事项与履行记录](条文补录14809.lean#L66) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 分句条件义务](条文补录601.lean#L287) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L433) · [第 13 条 · 书面方式](条文补录1201.lean#L195) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 分句条件义务](条文补录601.lean#L300) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 19 条 · 并列原则核对](条文补录1401.lean#L195) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 21 条 · 会同办理](条文补录1201.lean#L208) · [第 22 条 · 义务](行为规范001.lean#L437) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 25 条 · 禁止行为](条文补录001.lean#L962) · [第 26 条 · 阶段义务](条文补录501.lean#L145) · [第 27 条 · 条件禁止](条文补录401.lean#L444) · [第 28 条 · 周期办理](条文补录1201.lean#L221) · [第 29 条 · 报请批准或通过与结果记录](条文补录14828.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L441) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L445) · [第 33 条 · 期限余量](数值规则.lean#L268) · [第 34 条 · 义务](行为规范001.lean#L449) · [第 35 条 · 义务](行为规范001.lean#L453) · [第 36 条 · 提前量](条文补录101.lean#L340) · [第 37 条 · 义务与禁止](条文补录601.lean#L313) · [第 38 条 · 分句条件义务](条文补录601.lean#L326) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 40 条 · 义务](行为规范001.lean#L457) · [第 41 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 43 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 45 条 · 阶段义务](条文补录501.lean#L158) · [第 46 条 · 禁止行为](条文补录001.lean#L982) · [第 47 条 · 禁止行为](条文补录001.lean#L1000) · [第 48 条 · 义务](行为规范001.lean#L461) · [第 49 条 · 义务](行为规范001.lean#L465) · [第 50 条 · 立即办理](条文补录1201.lean#L234) · [第 51 条 · 可选决策程序](条文补录3101.lean#L96) · [第 52 条 · 条件义务](条文补录401.lean#L457) · [第 53 条 · 义务](行为规范001.lean#L469) · [第 54 条 · 及时办理](条文补录1201.lean#L247) · [第 56 条 · 责任转致核对](条文补录3301.lean#L96) · [第 58 条 · 罚款区间](条文补录001.lean#L1022) · [第 59 条 · 罚款区间](条文补录001.lean#L1036) · [第 61 条 · 任一情形](条文补录001.lean#L1050) · [第 62 条 · 任一情形](条文补录001.lean#L1066) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 64 条 · 施行日](条文补录001.lean#L1082) |
| [洛阳市大气污染防治条例](原文/洛阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 义务](行为规范001.lean#L476) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 公示公开要求](条文补录2401.lean#L37) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 制定编制主体](条文补录2201.lean#L233) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L480) · [第 11 条 · 制定文件](条文补录1601.lean#L103) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 13 条 · 数量下限](条文补录101.lean#L352) · [第 14 条 · 义务](行为规范001.lean#L484) · [第 15 条 · 义务](行为规范001.lean#L488) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 25 条 · 标准规范核对](条文补录1401.lean#L208) · [第 26 条 · 分句条件义务](条文补录601.lean#L339) · [第 27 条 · 会同办理](条文补录1201.lean#L260) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 30 条 · 分句条件义务](条文补录601.lean#L352) · [第 31 条 · 义务](行为规范001.lean#L492) · [第 32 条 · 并列义务](条文补录401.lean#L470) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 34 条 · 条件义务](条文补录401.lean#L483) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 36 条 · 清单义务适用](条文补录2001.lean#L69) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 38 条 · 两项措施逐项核对](条文补录14823.lean#L12) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 40 条 · 制定文件](条文补录1601.lean#L129) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 42 条 · 责任转致核对](条文补录3301.lean#L110) · [第 43 条 · 罚款区间](数值规则.lean#L281) · [第 44 条 · 罚款区间](条文补录001.lean#L1095) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 46 条 · 施行日](条文补录14201.lean#L224) |
| [洛阳市市政设施管理条例](原文/洛阳市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 先后原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [第 8 条 · 义务](行为规范001.lean#L499) · [第 9 条 · 办理管理主体](条文补录2201.lean#L246) · [第 10 条 · 办理管理主体](条文补录2201.lean#L259) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 16 条 · 及时办理](条文补录1201.lean#L273) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 20 条 · 主语或事项与履行记录](条文补录14809.lean#L84) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 22 条 · 禁止行为](条文补录001.lean#L1108) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 24 条 · 适用语境与禁止行为](条文补录14831.lean#L147) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 28 条 · 条件义务](条文补录401.lean#L496) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 31 条 · 分项义务](条文补录301.lean#L427) · [第 32 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 34 条 · 罚款区间](数值规则.lean#L294) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 36 条 · 罚款上限](条文补录101.lean#L370) · [第 37 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 40 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 41 条 · 施行日](条文补录14201.lean#L238) |
| [洛阳市政府投资项目管理条例](原文/洛阳市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 分项义务](条文补录301.lean#L447) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [第 10 条 · 分句条件义务](条文补录601.lean#L365) · [第 11 条 · 义务](行为规范001.lean#L26) · [第 12 条 · 分项义务](条文补录301.lean#L465) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 17 条 · 编制文件](条文补录1601.lean#L142) · [第 18 条 · 条件义务](条文补录401.lean#L522) · [第 19 条 · 签署事项核对](条文补录3001.lean#L64) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 条件禁止](条文补录401.lean#L535) · [第 24 条 · 并列义务](条文补录401.lean#L548) · [第 25 条 · 义务](行为规范001.lean#L30) · [第 26 条 · 层级履行核对](条文补录4701.lean#L118) · [第 27 条 · 周期办理](条文补录1201.lean#L286) · [第 28 条 · 直接负责事项](条文补录801.lean#L296) · [第 29 条 · 阶段义务](条文补录501.lean#L210) · [第 30 条 · 义务](行为规范001.lean#L34) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 33 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 35 条 · 可选行为及其限定核对](条文补录7601.lean#L284) · [第 36 条 · 施行日](条文补录14201.lean#L252) |
| [洛阳市旅游条例](原文/洛阳市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0) | 48 | [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L506) · [第 12 条 · 规定要求核对](条文补录1401.lean#L221) · [第 14 条 · 义务](行为规范001.lean#L510) · [第 20 条 · 义务](行为规范001.lean#L514) · [第 24 条 · 及时办理](条文补录1201.lean#L299) · [第 28 条 · 两项禁止](条文补录601.lean#L378) · [第 40 条 · 期限余量](数值规则.lean#L314) · [第 41 条 · 义务](行为规范001.lean#L518) · [第 45 条 · 罚款区间](条文补录001.lean#L1128) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 48 条 · 施行日](条文补录14201.lean#L266) |
| [洛阳市村级道路管理养护条例](原文/洛阳市村级道路管理养护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L485) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 并列义务](条文补录401.lean#L561) · [第 6 条 · 分项义务](条文补录301.lean#L501) · [第 7 条 · 分项义务](条文补录301.lean#L520) · [第 8 条 · 分项义务](条文补录301.lean#L542) · [第 9 条 · 分项义务](条文补录301.lean#L562) · [第 10 条 · 分项义务](条文补录301.lean#L582) · [第 11 条 · 义务](行为规范001.lean#L525) · [第 12 条 · 鼓励事项](条文补录1501.lean#L194) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 15 条 · 比例下限](条文补录101.lean#L381) · [第 17 条 · 禁止](行为规范001.lean#L529) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 19 条 · 义务](行为规范001.lean#L533) · [第 20 条 · 禁止行为](条文补录001.lean#L1141) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 22 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 23 条 · 罚款区间](数值规则.lean#L328) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 26 条 · 施行日](条文补录14201.lean#L280) |
| [洛阳市森林公园管理条例](原文/洛阳市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d) | 34 | [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 义务](行为规范001.lean#L41) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 17 条 · 义务](行为规范001.lean#L45) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 义务](行为规范001.lean#L49) · [第 21 条 · 义务](行为规范001.lean#L53) · [第 22 条 · 决定审批主体](条文补录2201.lean#L272) · [第 26 条 · 义务](行为规范001.lean#L57) · [第 27 条 · 禁止](行为规范001.lean#L61) · [第 31 条 · 义务](行为规范001.lean#L65) · [第 34 条 · 施行日](条文补录14201.lean#L294) |
| [洛阳市民宿业促进条例](原文/洛阳市民宿业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 分项义务](条文补录301.lean#L602) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 7 条 · 职责分工事项](条文补录801.lean#L341) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 9 条 · 义务](行为规范001.lean#L540) · [第 10 条 · 并列五项任务](条文补录1101.lean#L130) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 规划方案核对](条文补录1401.lean#L234) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 19 条 · 并列四项任务](条文补录1101.lean#L143) · [第 20 条 · 主体许可行为](条文补录901.lean#L142) · [第 21 条 · 鼓励事项](条文补录1501.lean#L208) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 24 条 · 规定要求核对](条文补录1401.lean#L247) · [第 25 条 · 义务](行为规范001.lean#L544) · [第 26 条 · 分项义务](条文补录301.lean#L622) · [第 27 条 · 听取审议职责核对](条文补录2801.lean#L117) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 30 条 · 法律法规转致](条文补录1001.lean#L351) · [第 31 条 · 施行日](条文补录001.lean#L1162) |
| [洛阳市水资源条例](原文/洛阳市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L551) · [第 7 条 · 义务](行为规范001.lean#L555) · [第 8 条 · 规定要求核对](条文补录1401.lean#L260) · [第 9 条 · 层级履行核对](条文补录4701.lean#L148) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 条件义务](条文补录401.lean#L587) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 15 条 · 并列行为核对](条文补录2301.lean#L152) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 17 条 · 层级履行核对](条文补录4701.lean#L163) · [第 18 条 · 标准规范核对](条文补录1401.lean#L273) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 20 条 · 义务与禁止](条文补录601.lean#L391) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 22 条 · 条件禁令分支核对](条文补录3701.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L559) · [第 24 条 · 义务与禁止](条文补录601.lean#L404) · [第 25 条 · 分句条件义务](条文补录601.lean#L417) · [第 26 条 · 罚款区间](数值规则.lean#L342) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 28 条 · 责任转致核对](条文补录3301.lean#L124) · [第 30 条 · 施行日](条文补录14201.lean#L308) |
| [洛阳市汉魏故城保护条例](原文/洛阳市汉魏故城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 5 条 · 及时办理](条文补录1201.lean#L312) · [第 6 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 7 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L566) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 11 条 · 阶段义务](条文补录501.lean#L223) · [第 12 条 · 禁止行为](条文补录001.lean#L1175) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 14 条 · 义务](行为规范001.lean#L570) · [第 15 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 16 条 · 罚款区间](数值规则.lean#L357) · [第 17 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 18 条 · 施行日](条文补录14201.lean#L322) |
| [洛阳市法制宣传教育条例](原文/洛阳市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L643) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 义务](行为规范001.lean#L72) · [第 12 条 · 义务](行为规范001.lean#L76) · [第 13 条 · 办理程度核对](条文补录2501.lean#L91) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 16 条 · 会同分工核对](条文补录4401.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L236) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 21 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 23 条 · 施行日](条文补录14201.lean#L336) |
| [洛阳市洛浦公园管理条例](原文/洛阳市洛浦公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 4 条 · 义务](行为规范001.lean#L577) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 义务](行为规范001.lean#L581) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 10 条 · 禁止](行为规范001.lean#L585) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 12 条 · 规划方案核对](条文补录1401.lean#L286) · [第 13 条 · 条件义务](条文补录401.lean#L600) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 15 条 · 办理程度核对](条文补录2501.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L613) · [第 18 条 · 适应关系核对](条文补录2701.lean#L142) · [第 19 条 · 并列义务](条文补录401.lean#L626) · [第 20 条 · 分项义务](条文补录301.lean#L659) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 23 条 · 义务](行为规范001.lean#L589) · [第 24 条 · 并列行为核对](条文补录2301.lean#L166) · [第 25 条 · 禁止](行为规范001.lean#L593) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 28 条 · 条件禁止](条文补录401.lean#L639) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 30 条 · 分项禁止](条文补录301.lean#L684) · [第 31 条 · 义务](行为规范001.lean#L597) · [第 32 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 34 条 · 禁止行为](条文补录001.lean#L1196) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 36 条 · 法律法规转致](条文补录1001.lean#L377) · [第 37 条 · 罚款区间](数值规则.lean#L374) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 39 条 · 可选行为及其限定核对](条文补录7601.lean#L348) · [第 40 条 · 施行日](条文补录14201.lean#L350) |
| [洛阳市洛阳三彩保护与发展条例](原文/洛阳市洛阳三彩保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 义务](行为规范001.lean#L604) · [第 6 条 · 直接负责事项](条文补录801.lean#L371) · [第 7 条 · 义务](行为规范001.lean#L608) · [第 8 条 · 鼓励事项](条文补录1501.lean#L222) · [第 9 条 · 义务](行为规范001.lean#L612) · [第 10 条 · 义务](行为规范001.lean#L616) · [第 11 条 · 义务](行为规范001.lean#L620) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 16 条 · 义务](行为规范001.lean#L624) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L628) · [第 19 条 · 义务](行为规范001.lean#L632) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 义务](行为规范001.lean#L636) · [第 23 条 · 义务](行为规范001.lean#L640) · [第 24 条 · 义务](行为规范001.lean#L644) · [第 25 条 · 义务](行为规范001.lean#L648) · [第 26 条 · 义务](行为规范001.lean#L652) · [第 27 条 · 义务](行为规范001.lean#L656) · [第 28 条 · 义务](行为规范001.lean#L660) · [第 29 条 · 义务](行为规范001.lean#L664) · [第 30 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L668) · [第 32 条 · 义务](行为规范001.lean#L672) · [第 33 条 · 义务](行为规范001.lean#L676) · [第 34 条 · 法律法规转致](条文补录1001.lean#L403) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L429) · [37](施行日期.lean#L1) |
| [洛阳市洛阳牡丹保护与发展条例](原文/洛阳市洛阳牡丹保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L683) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L687) · [第 14 条 · 加强工作](条文补录1701.lean#L207) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L325) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 20 条 · 并列三项任务](条文补录1101.lean#L169) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 23 条 · 并列三项任务](条文补录1101.lean#L182) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 26 条 · 义务](行为规范001.lean#L691) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 28 条 · 层级履行核对](条文补录4701.lean#L193) · [第 29 条 · 义务](行为规范001.lean#L695) · [第 30 条 · 鼓励事项](条文补录1501.lean#L236) · [第 31 条 · 义务](行为规范001.lean#L699) · [第 32 条 · 义务](行为规范001.lean#L703) · [第 33 条 · 义务](行为规范001.lean#L707) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 39 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 40 条 · 阶段义务](条文补录501.lean#L249) · [第 42 条 · 义务](行为规范001.lean#L711) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 44 条 · 逐年办理](条文补录1201.lean#L325) · [第 45 条 · 法律法规转致](条文补录1001.lean#L442) · [第 46 条 · 罚款区间](数值规则.lean#L394) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 48 条 · 施行日](条文补录001.lean#L1217) |
| [洛阳市湿地保护条例](原文/洛阳市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 4 条 · 并列原则核对](条文补录1401.lean#L299) · [第 5 条 · 加强工作](条文补录1701.lean#L220) · [第 6 条 · 职责分工事项](条文补录801.lean#L401) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 10 条 · 并列三项任务](条文补录1101.lean#L195) · [第 11 条 · 公示公开要求](条文补录2401.lean#L50) · [第 13 条 · 明确事项核对](条文补录3001.lean#L77) · [第 14 条 · 比例下限](条文补录101.lean#L400) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 17 条 · 普遍禁止](条文补录701.lean#L131) · [第 18 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 19 条 · 普遍禁止](条文补录701.lean#L144) · [第 20 条 · 分项禁止](条文补录301.lean#L707) · [第 21 条 · 并列三项任务](条文补录1101.lean#L208) · [第 22 条 · 可选办理方式](条文补录3101.lean#L110) · [第 23 条 · 须事先取得批准](条文补录1301.lean#L338) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 28 条 · 并列义务](条文补录401.lean#L652) · [第 29 条 · 层级履行核对](条文补录4701.lean#L208) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 32 条 · 组织活动](条文补录1701.lean#L233) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 34 条 · 责任转致核对](条文补录3301.lean#L138) · [第 35 条 · 罚款区间](数值规则.lean#L407) · [第 36 条 · 任一情形](条文补录001.lean#L1230) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 39 条 · 施行日](条文补录14201.lean#L364) |
| [洛阳市燃气管理条例](原文/洛阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L735) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 加强工作](条文补录1701.lean#L246) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 7 条 · 依规办理核对](条文补录3801.lean#L110) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 并列依据核对](条文补录2301.lean#L194) · [第 10 条 · 日数余量](条文补录001.lean#L1245) · [第 11 条 · 会同办理](条文补录1201.lean#L338) · [第 12 条 · 公示公开要求](条文补录2401.lean#L63) · [第 13 条 · 并列原则核对](条文补录1401.lean#L312) · [第 14 条 · 工作日数余量](条文补录001.lean#L1259) · [第 15 条 · 任一情形](条文补录001.lean#L1278) · [第 16 条 · 分项义务](条文补录301.lean#L751) · [第 17 条 · 禁止行为](条文补录001.lean#L1294) · [第 18 条 · 提前量](条文补录101.lean#L417) · [第 19 条 · 分项义务](条文补录301.lean#L772) · [第 20 条 · 分项义务](条文补录301.lean#L797) · [第 21 条 · 义务](行为规范001.lean#L718) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L722) · [第 24 条 · 任一情形](条文补录001.lean#L1314) · [第 25 条 · 义务](行为规范001.lean#L726) · [第 26 条 · 条件许可行为](条文补录901.lean#L168) · [第 27 条 · 期限余量](数值规则.lean#L420) · [第 28 条 · 并列行为核对](条文补录2301.lean#L208) · [第 29 条 · 禁止行为](条文补录001.lean#L1335) · [第 30 条 · 鼓励事项](条文补录1501.lean#L278) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 32 条 · 义务](行为规范001.lean#L730) · [第 33 条 · 义务](行为规范001.lean#L734) · [第 34 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 36 条 · 义务](行为规范001.lean#L738) · [第 37 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 38 条 · 义务](行为规范001.lean#L742) · [第 40 条 · 罚款区间](条文补录001.lean#L1355) · [第 41 条 · 罚款区间](条文补录001.lean#L1368) · [第 42 条 · 罚款区间](条文补录001.lean#L1381) · [第 43 条 · 罚款上限](条文补录101.lean#L435) · [第 44 条 · 罚款区间](条文补录001.lean#L1394) · [第 45 条 · 罚款区间](条文补录001.lean#L1407) · [第 47 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 48 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 49 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 50 条 · 施行日](条文补录14201.lean#L378) |
| [洛阳市环境保护教育条例](原文/洛阳市环境保护教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L138) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 6 条 · 并列义务](条文补录401.lean#L665) · [第 7 条 · 义务](行为规范001.lean#L83) · [第 8 条 · 直接负责事项](条文补录801.lean#L431) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L169) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 16 条 · 义务](行为规范001.lean#L99) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L194) · [第 19 条 · 村居委员会职责](条文补录701.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L107) · [第 22 条 · 义务](行为规范001.lean#L111) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 26 条 · 责任转致核对](条文补录3301.lean#L152) · [第 27 条 · 施行日](条文补录14201.lean#L392) |
| [洛阳市社会团体登记管理办法](原文/洛阳市社会团体登记管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 5 条 · 法律行政法规转致](条文补录1001.lean#L481) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 7 条 · 办理管理主体](条文补录2201.lean#L285) · [第 8 条 · 期限余量](数值规则.lean#L433) · [第 9 条 · 日数余量](条文补录001.lean#L1421) · [第 10 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 分项义务](条文补录301.lean#L818) · [第 13 条 · 分项义务](条文补录301.lean#L836) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 15 条 · 列举情形之一](条文补录301.lean#L856) · [第 17 条 · 任一情形](条文补录001.lean#L1435) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 19 条 · 任一情形](条文补录001.lean#L1451) · [第 20 条 · 倍数罚款](条文补录101.lean#L446) · [第 22 条 · 任一情形](条文补录001.lean#L1466) · [第 23 条 · 完整前件与指定办理分支](条文补录14807.lean#L96) · [第 24 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L165) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 27 条 · 施行日](条文补录14201.lean#L420) |
| [洛阳市科学技术进步条例](原文/洛阳市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L881) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L141) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 9 条 · 并列两项任务](条文补录1101.lean#L221) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 14 条 · 主体许可行为](条文补录901.lean#L181) · [第 15 条 · 并列两项任务](条文补录1101.lean#L234) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 17 条 · 并列五项任务](条文补录1101.lean#L247) · [第 18 条 · 层级履行核对](条文补录4701.lean#L223) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 21 条 · 社会公开](条文补录1201.lean#L351) · [第 22 条 · 制定文件](条文补录1601.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L145) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 25 条 · 支持事项](条文补录1501.lean#L292) · [第 26 条 · 并列三项任务](条文补录1101.lean#L260) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 29 条 · 后续时点下的可选路径记录](条文补录12301.lean#L13) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 34 条 · 并列三项任务](条文补录1101.lean#L273) · [第 35 条 · 可选办理方式](条文补录3101.lean#L124) · [第 36 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 38 条 · 鼓励事项](条文补录1501.lean#L306) · [第 39 条 · 会同办理](条文补录1201.lean#L364) · [第 40 条 · 并列两项任务](条文补录1101.lean#L286) · [第 41 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 46 条 · 施行日](条文补录14201.lean#L434) |
| [洛阳市节约用水条例](原文/洛阳市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L897) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 8 条 · 制定文件](条文补录1601.lean#L272) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 13 条 · 期限余量](数值规则.lean#L447) · [第 14 条 · 条件禁止](条文补录401.lean#L678) · [第 15 条 · 义务](行为规范001.lean#L749) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L753) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 22 条 · 加强工作](条文补录1701.lean#L272) · [第 23 条 · 日数余量](条文补录001.lean#L1482) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 25 条 · 制定文件](条文补录1601.lean#L298) · [第 26 条 · 条件禁止](条文补录401.lean#L691) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 29 条 · 普遍禁止](条文补录701.lean#L170) · [第 30 条 · 义务](行为规范001.lean#L757) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 32 条 · 条件义务](条文补录401.lean#L704) · [第 33 条 · 义务](行为规范001.lean#L761) · [第 34 条 · 义务](行为规范001.lean#L765) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 36 条 · 层级履行核对](条文补录4701.lean#L238) · [第 37 条 · 层级履行核对](条文补录4701.lean#L253) · [第 38 条 · 并列行为核对](条文补录2301.lean#L222) · [第 39 条 · 制定文件](条文补录1601.lean#L311) · [第 40 条 · 层级履行核对](条文补录4701.lean#L268) · [第 41 条 · 法律法规转致](条文补录1001.lean#L520) · [第 42 条 · 罚款区间](条文补录001.lean#L1495) · [第 43 条 · 罚款区间](条文补录001.lean#L1508) · [第 44 条 · 罚款区间](条文补录001.lean#L1522) · [第 45 条 · 罚款区间](条文补录001.lean#L1537) · [第 46 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 48 条 · 施行日](条文补录14201.lean#L448) |
| [洛阳市道路交通安全条例](原文/洛阳市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 层级履行核对](条文补录4701.lean#L283) · [第 4 条 · 可选决策程序](条文补录3101.lean#L138) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 8 条 · 工作日数余量](条文补录001.lean#L1550) · [第 9 条 · 阶段义务](条文补录501.lean#L262) · [第 10 条 · 分句条件义务](条文补录601.lean#L443) · [第 11 条 · 阶段义务](条文补录501.lean#L275) · [第 12 条 · 工作日数余量](条文补录001.lean#L1565) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L364) · [第 14 条 · 标准规范核对](条文补录1401.lean#L338) · [第 15 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 16 条 · 日数余量](条文补录001.lean#L1580) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 18 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 21 条 · 义务](行为规范001.lean#L772) · [第 22 条 · 期限余量](数值规则.lean#L461) · [第 23 条 · 阶段义务](条文补录501.lean#L288) · [第 24 条 · 阶段义务](条文补录501.lean#L301) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 27 条 · 分项义务](条文补录301.lean#L913) · [第 29 条 · 阶段义务](条文补录501.lean#L314) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 31 条 · 条件义务](条文补录401.lean#L717) · [第 32 条 · 并列义务](条文补录401.lean#L730) · [第 33 条 · 义务](行为规范001.lean#L776) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 35 条 · 义务与禁止](条文补录601.lean#L482) · [第 36 条 · 阶段义务](条文补录501.lean#L327) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 38 条 · 分句条件义务](条文补录601.lean#L495) · [第 39 条 · 条件义务](条文补录401.lean#L743) · [第 41 条 · 义务](行为规范001.lean#L780) · [第 42 条 · 义务](行为规范001.lean#L784) · [第 43 条 · 任一情形](条文补录001.lean#L1593) · [第 44 条 · 任一情形](条文补录001.lean#L1616) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 46 条 · 义务](行为规范001.lean#L788) · [第 47 条 · 条件义务](条文补录401.lean#L756) · [第 48 条 · 义务](行为规范001.lean#L792) · [第 50 条 · 罚款区间](条文补录001.lean#L1634) · [第 51 条 · 罚款区间](条文补录001.lean#L1647) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 53 条 · 罚款上限](条文补录101.lean#L466) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 55 条 · 罚款区间](条文补录001.lean#L1660) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 58 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 59 条 · 施行日](条文补录14201.lean#L462) |
| [洛阳市邙山陵墓群保护条例](原文/洛阳市邙山陵墓群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 5 条 · 义务](行为规范001.lean#L799) · [第 6 条 · 义务](行为规范001.lean#L803) · [第 7 条 · 义务](行为规范001.lean#L807) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 11 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 13 条 · 义务](行为规范001.lean#L811) · [第 14 条 · 禁止行为](条文补录001.lean#L1674) · [第 16 条 · 阶段义务](条文补录501.lean#L340) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 18 条 · 阶段义务](条文补录501.lean#L353) · [第 19 条 · 义务](行为规范001.lean#L815) · [第 20 条 · 罚款区间](数值规则.lean#L474) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 22 条 · 施行日](条文补录14201.lean#L476) |
| [洛阳市陆浑水库饮用水水源保护条例](原文/洛阳市陆浑水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 分项义务](条文补录301.lean#L933) · [第 7 条 · 义务](行为规范001.lean#L822) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 权利和义务分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L826) · [第 12 条 · 普遍禁止](条文补录701.lean#L183) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 14 条 · 分项禁止](条文补录301.lean#L953) · [第 15 条 · 分项禁止](条文补录301.lean#L977) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 17 条 · 义务](行为规范001.lean#L830) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 20 条 · 义务](行为规范001.lean#L834) · [第 21 条 · 义务](行为规范001.lean#L838) · [第 22 条 · 义务](行为规范001.lean#L842) · [第 23 条 · 周期办理](条文补录1201.lean#L377) · [第 24 条 · 并列行为核对](条文补录2301.lean#L236) · [第 25 条 · 罚款区间](数值规则.lean#L493) · [第 26 条 · 罚款区间](条文补录001.lean#L1695) · [第 27 条 · 罚款区间](条文补录001.lean#L1708) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 30 条 · 责任转致核对](条文补录3301.lean#L166) · [第 31 条 · 施行日](条文补录14201.lean#L490) |
| [洛阳市隋唐洛阳城遗址保护条例](原文/洛阳市隋唐洛阳城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 及时办理](条文补录1201.lean#L390) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 8 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 9 条 · 义务](行为规范001.lean#L849) · [第 10 条 · 义务](行为规范001.lean#L853) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L508) · [第 13 条 · 禁止行为](条文补录001.lean#L1721) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 15 条 · 阶段义务](条文补录501.lean#L366) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 17 条 · 义务](行为规范001.lean#L857) · [第 18 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 19 条 · 罚款区间](数值规则.lean#L506) · [第 20 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 21 条 · 施行日](条文补录14201.lean#L504) |
| [洛阳市集中供热条例](原文/洛阳市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L83) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 机构身份与职责记录](条文补录14819.lean#L118) · [第 5 条 · 机构身份与应办事项记录](条文补录14819.lean#L136) · [第 8 条 · 机构身份与应办事项记录](条文补录14819.lean#L154) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 10 条 · 主语或事项与履行记录](条文补录14809.lean#L102) · [第 11 条 · 机构身份与应办事项记录](条文补录14819.lean#L172) · [第 13 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 主语或事项与履行记录](条文补录14809.lean#L120) · [第 15 条 · 条件禁止](条文补录401.lean#L769) · [第 16 条 · 正向行为及其限定核对](条文补录14826.lean#L44) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 18 条 · 指定主体实际经办的核对](条文补录14818.lean#L180) · [第 19 条 · 指定主体实际经办的核对](条文补录14818.lean#L197) · [第 20 条 · 适用语境与履行义务](条文补录14831.lean#L215) · [第 21 条 · 两项禁止](条文补录601.lean#L521) · [第 22 条 · 机构身份与应办事项记录](条文补录14819.lean#L190) · [第 24 条 · 同句分段核对禁止与义务](条文补录14822.lean#L84) · [第 25 条 · 同句分段核对义务与禁止](条文补录14822.lean#L102) · [第 26 条 · 义务](行为规范001.lean#L864) · [第 27 条 · 同句分段核对义务与禁止](条文补录14822.lean#L120) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 30 条 · 限定方式与履行义务](条文补录14831.lean#L232) · [第 31 条 · 制定编制主体](条文补录2201.lean#L298) · [第 33 条 · 并列行为核对](条文补录2301.lean#L264) · [第 36 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L155) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 38 条 · 指定事件之后的办理记录](条文补录14811.lean#L10) · [第 39 条 · 并列两项任务](条文补录1101.lean#L299) · [第 40 条 · 义务](行为规范001.lean#L868) · [第 41 条 · 义务](行为规范001.lean#L872) · [第 44 条 · 并列两项任务](条文补录1101.lean#L312) · [第 47 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 50 条 · 责令事项及前提核对](条文补录14808.lean#L83) · [第 51 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 52 条 · 施行日](条文补录001.lean#L1742) |
| [洛阳市集会游行示威若干规定](原文/洛阳市集会游行示威若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 义务](行为规范001.lean#L879) · [第 5 条 · 任一情形](条文补录001.lean#L1755) · [第 6 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 8 条 · 条件义务](条文补录401.lean#L782) · [第 9 条 · 日数余量](条文补录001.lean#L1772) · [第 10 条 · 任一情形](条文补录001.lean#L1786) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [第 13 条 · 期限余量](数值规则.lean#L525) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 15 条 · 禁止](行为规范001.lean#L883) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 18 条 · 任一情形](条文补录001.lean#L1803) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L233) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 24 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 29 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 30 条 · 办理管理主体](条文补录2201.lean#L311) · [第 31 条 · 施行日](条文补录14201.lean#L518) |
| [洛阳市非物质文化遗产保护条例](原文/洛阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L808) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 并列义务](条文补录401.lean#L821) · [第 6 条 · 义务](行为规范001.lean#L890) · [第 7 条 · 条件义务](条文补录401.lean#L834) · [第 8 条 · 层级履行核对](条文补录4701.lean#L298) · [第 9 条 · 并列义务](条文补录401.lean#L847) · [第 10 条 · 加强工作](条文补录1701.lean#L285) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 12 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 14 条 · 会同办理](条文补录1201.lean#L403) · [第 15 条 · 层级履行核对](条文补录4701.lean#L313) · [第 16 条 · 鼓励事项](条文补录1501.lean#L320) · [第 17 条 · 条件禁止](条文补录401.lean#L860) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 20 条 · 义务](行为规范001.lean#L894) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 22 条 · 罚款区间](数值规则.lean#L538) · [第 23 条 · 施行日](条文补录14201.lean#L535) |
| [洛阳市龙门石窟保护管理条例](原文/洛阳市龙门石窟保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582) | 31 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 职责分工事项](条文补录801.lean#L521) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 8 条 · 义务](行为规范001.lean#L901) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L132) · [第 10 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 11 条 · 分句条件义务](条文补录601.lean#L534) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 13 条 · 阶段义务](条文补录501.lean#L379) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 20 条 · 并列行为核对](条文补录2301.lean#L278) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 24 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 27 条 · 罚款区间](条文补录001.lean#L1819) · [第 28 条 · 罚款区间](数值规则.lean#L551) · [第 29 条 · 罚款区间](条文补录001.lean#L1838) · [第 31 条 · 施行日](条文补录14201.lean#L549) |
