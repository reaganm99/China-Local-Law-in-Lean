# 南昌市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **70 件**。其中 67 件合计 **2,796 条**，3 件条数待核。已开始 67 件，含 1801 条规则和 57 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南昌市中心城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8)

索引公布日 2021-10-13，施行日 2022-01-01。

> 第三十条　农贸市场开办者不得对场内经营者实行歧视性待遇或者通过设置不合理的限制性条件等形式，破坏市场经营秩序。

[第 30 条 · 场内经营秩序 · 查看 Lean 形式化](南昌市中心城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内经营秩序。不得歧视场内经营者，也不得通过不合理的限制性条件破坏经营秩序。 -/
def marketOrderCompliant (discriminatory unreasonableRestriction disruptsOrder : Bool) : Bool :=
  !discriminatory && !(unreasonableRestriction && disruptsOrder)

theorem discriminatoryTreatmentFails (restriction disruption : Bool) :
    marketOrderCompliant true restriction disruption = false := by
  rfl

example : marketOrderCompliant false false true = true := by decide
example : marketOrderCompliant false true true = false := by decide
```

</details>

> 第三十一条　农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品和非法捕捞的渔获物。

[第 31 条 · 场内商品销售限制 · 查看 Lean 形式化](南昌市中心城区农贸市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内商品销售限制。农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品或非法捕捞的渔获物。 -/
def marketSaleProhibited (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool) : Prop :=
  inMarket = true ∧ (prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true)

theorem eitherCategoryTriggersMarketBan (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool)
    (inside : inMarket = true)
    (prohibited : prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true) :
    marketSaleProhibited inMarket prohibitedWildlifeGoods unlawfullyCaughtFish :=
  ⟨inside, prohibited⟩

example : marketSaleProhibited true false true := by unfold marketSaleProhibited; decide
example : ¬ marketSaleProhibited false true true := by unfold marketSaleProhibited; decide
```

</details>

### [南昌市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a)

国家库快照版本 4028abcc612777930161287ab3f4373a。

> 第五条　市人民代表大会会议有三分之二以上的代表出席，始得举行。

[第 5 条 · 会议出席门槛 · 查看 Lean 形式化](南昌市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席门槛。出席代表人数达到全体代表人数的三分之二时即满足本条出席门槛。 -/
def meetsMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem exactQuorumMeetsThreshold (present total : Nat)
    (boundary : 3 * present = 2 * total) :
    meetsMeetingQuorum present total := by
  unfold meetsMeetingQuorum
  exact Nat.le_of_eq boundary.symm

example : meetsMeetingQuorum 20 30 := by unfold meetsMeetingQuorum; decide
example : ¬ meetsMeetingQuorum 19 30 := by unfold meetsMeetingQuorum; decide
```

</details>

> 第七条　市人民代表大会常务委员会在市人民代表大会会议举行的15日前，应当将开会日期、地点和建议会议审议的主要事项通知代表，并予以公布。如会议议程草案中列有审议地方性法规草案的，应当将地方性法规草案及其说明同时发给代表。
> 临时召集的市人民代表大会会议不适用前款有关通知和公布时间的规定。

[第 7 条 · 会议通知和公布期限 · 查看 Lean 形式化](南昌市人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通知和公布期限。常规会议的通知及公布至少提前十五日；临时召集不适用该时限。 -/
def meetsMeetingNoticeTiming (temporary : Bool) (noticeDays publicationDays : Nat) : Prop :=
  temporary = true ∨ (15 ≤ noticeDays ∧ 15 ≤ publicationDays)

theorem shortNoticeRequiresTemporaryMeeting (temporary : Bool) (noticeDays publicationDays : Nat)
    (shortNotice : noticeDays < 15)
    (compliant : meetsMeetingNoticeTiming temporary noticeDays publicationDays) :
    temporary = true := by
  rcases compliant with temporaryMeeting | ⟨enoughNotice, _⟩
  · exact temporaryMeeting
  · exact False.elim (Nat.not_le_of_gt shortNotice enoughNotice)

example : meetsMeetingNoticeTiming true 3 4 := by unfold meetsMeetingNoticeTiming; decide
example : ¬ meetsMeetingNoticeTiming false 15 14 := by unfold meetsMeetingNoticeTiming; decide
```

</details>

### [南昌市人民防空设施管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82)

国家库快照版本 4028abcc612777930161281a854b5b82。

> 第五条　市人民防空主管部门负责全市人民防空设施监督管理工作；县、区人民防空主管部门按照职责分工负责本辖区人民防空设施监督管理工作。
> 有关行政管理部门在各自的职责范围内负责有关的人民防空设施监督管理工作。 

[第 5 条 · 一般行政监督职责 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般行政监督职责。市级主管部门负责全市监督管理，县区主管部门依分工负责本辖区监督管理，有关行政管理部门依各自职责负责。 -/
inductive OversightAuthority where
  | municipal | district | other

def hasOversightResponsibility (authority : OversightAuthority)
    (inLocalArea assignedDuty withinDepartmentDuties : Bool) : Bool :=
  match authority with
  | .municipal => true
  | .district => inLocalArea && assignedDuty
  | .other => withinDepartmentDuties

theorem districtRequiresBothConditions (inLocalArea assignedDuty withinDepartmentDuties : Bool) :
    hasOversightResponsibility .district inLocalArea assignedDuty withinDepartmentDuties = true ↔
      inLocalArea = true ∧ assignedDuty = true := by
  cases inLocalArea <;> cases assignedDuty <;> simp [hasOversightResponsibility]

example : hasOversightResponsibility .district true true false = true := by decide
example : hasOversightResponsibility .district false true true = false := by decide
```

</details>

> 第十九条　人民防空主管部门工作人员玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。
> 

[第 19 条 · 工作人员责任 · 查看 Lean 形式化](南昌市人民防空设施管理规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员责任。适用本条的职务违法行为构成犯罪时依法追究刑事责任，否则依法给予行政处分。 -/
inductive StaffConsequence where
  | criminalLiability | administrativeDiscipline
  deriving DecidableEq

def staffConsequence (listedMisconduct constitutesCrime : Bool) : Option StaffConsequence :=
  if listedMisconduct then
    some (if constitutesCrime then .criminalLiability else .administrativeDiscipline)
  else none

theorem noncriminalListedMisconductReceivesDiscipline
    (listedMisconduct constitutesCrime : Bool) :
    staffConsequence listedMisconduct constitutesCrime = some .administrativeDiscipline ↔
      listedMisconduct = true ∧ constitutesCrime = false := by
  cases listedMisconduct <;> cases constitutesCrime <;> decide

example : staffConsequence true false = some .administrativeDiscipline := by decide
example : staffConsequence true true = some .criminalLiability := by decide
```

</details>

### [南昌市优化投资环境条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e)

国家库快照版本 4028abcc612777930161281b5f2b5c7e。

> 第十七条　行政机关及其工作人员不得为企业指定中介服务机构和商业保险机构，不得要求企业在指定的媒体发布广告。
> 行政机关组织企业参加的各类评比活动，不得收取任何费用。
> 行政机关组织企业参加各类培训班、学习班等需收取费用的，应当按照价格主管部门依法核定的标准收费，并报同级人民政府法制机构备案。
> 

[第 17 条 · 企业评比活动与培训收费 · 查看 Lean 形式化](南昌市优化投资环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业评比活动与培训收费。行政机关组织企业参评不得收费；组织企业参加培训等确需收费时，应符合核定标准并备案。 -/
inductive EnterpriseEvent where
  | evaluation
  | training

def eventFeeCompliant (event : EnterpriseEvent) (charges meetsRate filed : Bool) : Bool :=
  match event with
  | .evaluation => !charges
  | .training => !charges || (meetsRate && filed)

theorem evaluationChargeIsForbidden (meetsRate filed : Bool) :
    eventFeeCompliant .evaluation true meetsRate filed = false := by
  rfl

example : eventFeeCompliant .training true true true = true := by decide
example : eventFeeCompliant .training true true false = false := by decide
```

</details>

> 第三十二条　因举报实施的行政检查，行政执法人员应当持有本部门负责人签发的检查批准文书，并在检查结束后5日内报同级人民政府法制机构备案。
> 

[第 32 条 · 因举报实施检查的批准文书和备案 · 查看 Lean 形式化](南昌市优化投资环境条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因举报实施检查的批准文书和备案。因举报实施检查时，执法人员须持有本部门负责人签发的批准文书，并于检查结束后五日内备案。 -/
def complaintInspectionCompliant (signedApproval : Bool) (filingDays : Nat) : Prop :=
  signedApproval = true ∧ filingDays ≤ 5

theorem timelyFilingDoesNotReplaceApproval (filingDays : Nat)
    (compliant : complaintInspectionCompliant false filingDays) : False := by
  exact Bool.noConfusion compliant.1

example : complaintInspectionCompliant true 5 := by unfold complaintInspectionCompliant; decide
example : ¬ complaintInspectionCompliant true 6 := by unfold complaintInspectionCompliant; decide
```

</details>

### [南昌市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4)

国家库快照版本 4028abcc6127779301612818df2759a4。

> 第九条　单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
> 公安机关等部门应当公布举报、投诉电话，接到举报、投诉后应当登记并及时处理。

[第 9 条 · 违法养犬举报、投诉受理 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬举报、投诉受理。公安机关等部门应公开举报、投诉电话，收到举报或投诉后还应登记并及时处理。 -/
def complaintHandlingCompliant (phonePublic received recorded handledTimely : Bool) : Bool :=
  phonePublic && (!received || (recorded && handledTimely))

theorem receivedComplaintRequiresRecord (phonePublic handledTimely : Bool) :
    complaintHandlingCompliant phonePublic true false handledTimely = false := by
  cases phonePublic <;> rfl

example : complaintHandlingCompliant true false false false = true := by decide
example : complaintHandlingCompliant true true true false = false := by decide
```

</details>

> 第三十二条　公园管理单位可以在公园内开设犬只活动的公共区域，该区域应当设立相应的环卫设施以及注明区域范围、开放时间、警示事项等内容的告示牌。

[第 32 条 · 公园内开设犬只活动公共区域 · 查看 Lean 形式化](南昌市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园内开设犬只活动公共区域。开设犬只活动公共区域的公园须设置环卫设施及告示牌，告示牌须注明区域范围、开放时间和警示事项。 -/
def dogActivityAreaCompliant
    (opened hasSanitation hasSign postsBoundaries postsHours postsWarnings : Bool) : Bool :=
  !opened || (hasSanitation && hasSign && postsBoundaries && postsHours && postsWarnings)

theorem openedAreaRequiresPostedHours
    (hasSanitation hasSign postsBoundaries postsWarnings : Bool) :
    dogActivityAreaCompliant true hasSanitation hasSign postsBoundaries false postsWarnings = false := by
  simp [dogActivityAreaCompliant]

example : dogActivityAreaCompliant true true true true true true = true := by decide
example : dogActivityAreaCompliant true true false true true true = false := by decide
```

</details>

### [南昌市森林公园管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74)

国家库快照版本 4028abcc612777930161281a796d5b74。

> 第五条　森林公园的森林应当纳入公益林保护范围，森林资源培育和保护经费应当纳入同级财政预算。
> 

[第 5 条 · 森林公园公益林与预算 · 查看 Lean 形式化](南昌市森林公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园公益林与预算。森林纳入公益林保护范围，资源培育和保护经费纳入同级财政预算。 -/
def forestProtectionCompliant (inPublicForestScope inSameLevelBudget : Bool) : Prop :=
  inPublicForestScope = true ∧ inSameLevelBudget = true

theorem publicForestAndBudgetRequired (inPublicForestScope inSameLevelBudget : Bool)
    (compliant : forestProtectionCompliant inPublicForestScope inSameLevelBudget) :
    inPublicForestScope = true ∧ inSameLevelBudget = true :=
  compliant

example : forestProtectionCompliant true true := by unfold forestProtectionCompliant; decide
example : ¬ forestProtectionCompliant true false := by unfold forestProtectionCompliant; decide
```

</details>

> 第十八条　森林公园的门票和服务收费标准，按照价格行政管理部门的规定执行。
> 森林公园经营机构应当从旅游经营收入中提取不低于10%的比例用于森林资源的培育和保护。
> 

[第 18 条 · 森林公园经营收入提取 · 查看 Lean 形式化](南昌市森林公园管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园经营收入提取。门票和服务收费按价格主管部门规定执行，森林资源培育和保护经费提取不得低于旅游经营收入的百分之十。 -/
def parkRevenueCompliant (chargesCompliant : Bool) (income earmarked : Nat) : Prop :=
  chargesCompliant = true ∧ income ≤ 10 * earmarked

theorem exactTenthSatisfiesRevenueRequirement (earmarked : Nat) :
    parkRevenueCompliant true (10 * earmarked) earmarked :=
  ⟨rfl, Nat.le_refl _⟩

example : parkRevenueCompliant true 1000 100 := by unfold parkRevenueCompliant; decide
example : ¬ parkRevenueCompliant true 1000 99 := by unfold parkRevenueCompliant; decide
```

</details>

### [南昌市滕王阁名胜区保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d)

国家库快照版本 4028abcc6127779301612876b022349d。

> 第五条　景区、控制发展区的详细规划，由市滕王阁管理部门根据市城市总体规划和历史文化名城规划的要求编制，经市规划部门审核，报市人民政府审查批准。
> 经批准的景区、控制发展区的详细规划，任何单位和个人不得擅自改变；确需改变的，必须按照前款规定程序报经批准。
> 市人民政府应当将景区、控制发展区详细规划的编制和实施情况向市人民代表大会常务委员会报告。

[第 5 条 · 改变已批准的景区或控制发展区详细规划 · 查看 Lean 形式化](南昌市滕王阁名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改变已批准的景区或控制发展区详细规划。确需改变的须按原规定程序报经批准。 -/
def planChangeCompliant (necessary preparedUnderRequiredPlans planningReview cityApproval : Bool) : Bool :=
  necessary && preparedUnderRequiredPlans && planningReview && cityApproval

theorem planChangeRequiresPlanningReview (necessary prepared cityApproval : Bool) :
    planChangeCompliant necessary prepared false cityApproval = false := by
  simp [planChangeCompliant]

example : planChangeCompliant true true true true = true := by decide
example : planChangeCompliant true true true false = false := by decide
```

</details>

> 第七条　景区建设和维护资金的来源：
> （一）政府专项拨款；
> （二）门票收入；
> （三）社会捐赠；
> （四）其他收入。
> 景区建设和维护资金应当专户储存，专款专用，不得挪作他用。

[第 7 条 · 景区建设和维护资金的保管与使用 · 查看 Lean 形式化](南昌市滕王阁名胜区保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区建设和维护资金的保管与使用。资金须专户储存并专款专用。 -/
def scenicFundsCompliant (dedicatedAccount dedicatedUse : Bool) : Bool :=
  dedicatedAccount && dedicatedUse

theorem dedicatedAccountDoesNotAllowDiversion :
    scenicFundsCompliant true false = false := by decide

example : scenicFundsCompliant true true = true := by decide
example : scenicFundsCompliant false true = false := by decide
```

</details>

### [南昌市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076)

2024年12月30日通过，2025年3月26日江西省人大常委会批准。

> 第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
> 电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。

[第 31 条 · 第一款第一句及第二款第二分句 · 查看 Lean 形式化](南昌市电梯安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide
```

</details>

### [南昌市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef)

索引公布日 2026-04-03。

> 第五十五条　本条例自2026年7月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [南昌市中心城区农贸市场管理条例](原文/南昌市中心城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录14204.lean#L10) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L321) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L325) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 14 条 · 条件禁止](条文补录401.lean#L15) · [第 15 条 · 并列两项任务](条文补录1101.lean#L39) · [第 16 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 数量下限](条文补录101.lean#L13) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 25 条 · 数量下限](条文补录101.lean#L28) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 27 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 29 条 · 主体权利行使](条文补录901.lean#L12) · [30](南昌市中心城区农贸市场管理条例.lean#L11) · [31](南昌市中心城区农贸市场管理条例.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L329) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 36 条 · 义务](行为规范001.lean#L333) · [第 37 条 · 分句条件义务](条文补录601.lean#L14) · [第 38 条 · 提前量](条文补录101.lean#L44) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 41 条 · 层级履行核对](条文补录4701.lean#L13) · [第 42 条 · 层级履行核对](条文补录4701.lean#L28) · [第 46 条 · 层级履行核对](条文补录4701.lean#L43) · [第 47 条 · 义务](行为规范001.lean#L337) · [第 48 条 · 义务](行为规范001.lean#L341) · [第 49 条 · 会同办理](条文补录1201.lean#L13) · [第 50 条 · 并列两项任务](条文补录1101.lean#L52) · [第 51 条 · 会同办理](条文补录1201.lean#L26) · [第 52 条 · 并列义务](条文补录401.lean#L28) · [第 53 条 · 法律法规转致](条文补录1001.lean#L13) · [第 54 条 · 罚款区间](数值规则.lean#L11) · [第 55 条 · 罚款区间](条文补录001.lean#L28) · [第 56 条 · 罚款区间](条文补录001.lean#L46) · [第 57 条 · 任一情形](条文补录001.lean#L59) · [第 58 条 · 罚款区间](条文补录001.lean#L74) · [第 59 条 · 罚款区间](条文补录001.lean#L87) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 61 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 62 条 · 施行日](条文补录14202.lean#L14) |
| [南昌市人民代表大会议事规则](原文/南昌市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a) | 70 | [5](南昌市人民代表大会议事规则.lean#L11) · [7](南昌市人民代表大会议事规则.lean#L28) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 指定事件之后的办理记录](条文补录14203.lean#L10) · [第 43 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 58 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 62 条 · 条件义务](条文补录401.lean#L41) · [第 63 条 · 义务](行为规范001.lean#L12) · [第 70 条 · 施行日](条文补录14202.lean#L45) |
| [南昌市人民防空设施管理规定](原文/南昌市人民防空设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82) | 20 | [5](南昌市人民防空设施管理规定.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 义务](行为规范001.lean#L23) · [19](南昌市人民防空设施管理规定.lean#L35) · [第 20 条 · 施行日](条文补录14202.lean#L62) |
| [南昌市优化投资环境条例](原文/南昌市优化投资环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e) | 75 | [第 7 条 · 义务](行为规范001.lean#L30) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 义务](行为规范001.lean#L38) · [17](南昌市优化投资环境条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L42) · [第 19 条 · 义务](行为规范001.lean#L46) · [第 21 条 · 义务](行为规范001.lean#L50) · [第 22 条 · 分句条件义务](条文补录601.lean#L53) · [第 29 条 · 限定方式与履行义务](条文补录14206.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L54) · [32](南昌市优化投资环境条例.lean#L35) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L58) · [第 42 条 · 制定编制主体](条文补录2201.lean#L77) · [第 47 条 · 义务](行为规范001.lean#L62) · [第 49 条 · 义务](行为规范001.lean#L66) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 55 条 · 义务](行为规范001.lean#L70) · [第 56 条 · 义务](行为规范001.lean#L74) · [第 58 条 · 义务](行为规范001.lean#L78) · [第 59 条 · 条件许可行为](条文补录901.lean#L77) · [第 75 条 · 施行日](条文补录14202.lean#L76) |
| [南昌市养犬管理条例](原文/南昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14205.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 义务](行为规范001.lean#L479) · [第 7 条 · 明示途径核对](条文补录2701.lean#L25) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [9](南昌市养犬管理条例.lean#L11) · [第 10 条 · 公告发布主体](条文补录2201.lean#L103) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 周期办理](条文补录1201.lean#L65) · [第 15 条 · 全部条件](条文补录001.lean#L472) · [第 16 条 · 日数余量](条文补录001.lean#L487) · [第 17 条 · 全部条件](条文补录001.lean#L503) · [第 18 条 · 日数余量](条文补录001.lean#L520) · [第 19 条 · 工作日数余量](条文补录001.lean#L537) · [第 20 条 · 义务](行为规范001.lean#L483) · [第 22 条 · 日数余量](条文补录001.lean#L551) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 义务](行为规范001.lean#L487) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 29 条 · 分项义务](条文补录301.lean#L108) · [第 30 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 31 条 · 层级权限核对](条文补录4701.lean#L103) · [32](南昌市养犬管理条例.lean#L27) · [第 33 条 · 未满周岁](条文补录101.lean#L123) · [第 34 条 · 立即办理](条文补录1201.lean#L78) · [第 35 条 · 立即办理](条文补录1201.lean#L91) · [第 36 条 · 义务](行为规范001.lean#L491) · [第 37 条 · 分句条件义务](条文补录601.lean#L92) · [第 38 条 · 期限余量](数值规则.lean#L92) · [第 39 条 · 条件许可行为](条文补录901.lean#L129) · [第 40 条 · 义务](行为规范001.lean#L495) · [第 41 条 · 义务与禁止](条文补录601.lean#L105) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 45 条 · 罚款上限](条文补录101.lean#L143) · [第 46 条 · 罚款区间](条文补录001.lean#L569) · [第 47 条 · 日数余量](条文补录001.lean#L591) · [第 49 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 50 条 · 责令事项核对](条文补录2601.lean#L26) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 54 条 · 施行日](条文补录14202.lean#L146) |
| [南昌市森林公园管理条例](原文/南昌市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74) | 27 | [5](南昌市森林公园管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L181) · [第 9 条 · 义务](行为规范001.lean#L185) · [第 12 条 · 义务](行为规范001.lean#L189) · [第 13 条 · 义务](行为规范001.lean#L193) · [第 14 条 · 义务](行为规范001.lean#L197) · [第 17 条 · 义务](行为规范001.lean#L201) · [18](南昌市森林公园管理条例.lean#L28) · [第 27 条 · 施行日](条文补录14202.lean#L486) |
| [南昌市滕王阁名胜区保护条例](原文/南昌市滕王阁名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d) | 24 | [5](南昌市滕王阁名胜区保护条例.lean#L11) · [7](南昌市滕王阁名胜区保护条例.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L223) · [第 11 条 · 义务](行为规范001.lean#L227) · [第 14 条 · 征求职责核对](条文补录2801.lean#L351) · [第 16 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 24 条 · 施行日](条文补录14202.lean#L542) |
| [南昌市电梯安全管理条例](原文/南昌市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L16) · [第 8 条 · 鼓励事项](条文补录1501.lean#L334) · [第 9 条 · 条件义务](条文补录401.lean#L691) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 义务](行为规范002.lean#L24) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L208) · [第 14 条 · 义务](行为规范002.lean#L28) · [第 15 条 · 日数余量](条文补录001.lean#L2357) · [第 16 条 · 清单义务适用](条文补录2001.lean#L139) · [第 17 条 · 义务](行为规范002.lean#L32) · [第 18 条 · 并列原则核对](条文补录1401.lean#L403) · [第 19 条 · 义务](行为规范002.lean#L36) · [第 20 条 · 分项禁止](条文补录301.lean#L594) · [第 21 条 · 工作日数余量](条文补录001.lean#L2371) · [第 22 条 · 分项义务](条文补录301.lean#L623) · [第 23 条 · 鼓励事项](条文补录1501.lean#L348) · [第 24 条 · 义务](行为规范002.lean#L40) · [第 25 条 · 分项义务](条文补录301.lean#L644) · [第 26 条 · 任一情形](条文补录001.lean#L2384) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 30 条 · 义务](行为规范002.lean#L44) · [31](南昌市电梯安全管理条例.lean#L16) · [第 32 条 · 日数余量](条文补录001.lean#L2401) · [第 33 条 · 分项义务](条文补录301.lean#L667) · [第 34 条 · 并列两项任务](条文补录1101.lean#L533) · [第 36 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 37 条 · 立即办理](条文补录1201.lean#L494) · [第 38 条 · 义务](行为规范002.lean#L48) · [第 39 条 · 条件许可行为](条文补录901.lean#L233) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 41 条 · 罚款区间](条文补录001.lean#L2414) · [第 42 条 · 罚款区间](条文补录001.lean#L2427) · [第 43 条 · 罚款区间](条文补录001.lean#L2440) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 47 条 · 施行日](条文补录001.lean#L2453) |
| [南昌市人民代表大会常务委员会规范性文件备案审查规定](原文/南昌市人民代表大会常务委员会规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 日数余量](条文补录001.lean#L100) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L348) · [第 8 条 · 工作日数余量](条文补录001.lean#L115) · [第 9 条 · 工作日数余量](条文补录001.lean#L130) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 列举情形之一](条文补录301.lean#L14) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L148) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 任一情形](条文补录001.lean#L162) · [第 16 条 · 工作日数余量](条文补录001.lean#L180) · [第 17 条 · 义务](行为规范001.lean#L352) · [第 18 条 · 义务](行为规范001.lean#L356) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L360) · [第 21 条 · 义务](行为规范001.lean#L364) · [第 22 条 · 施行日](条文补录001.lean#L193) |
| [南昌市人民代表大会常务委员会议事规则](原文/南昌市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498) | 48 | [第 3 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 4 条 · 过半数](条文补录101.lean#L56) · [第 5 条 · 决定审批主体](条文补录2201.lean#L25) · [第 6 条 · 并列行为核对](条文补录2301.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 条件许可行为](条文补录901.lean#L25) · [第 10 条 · 主体许可行为](条文补录901.lean#L38) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 主体许可行为](条文补录901.lean#L51) · [第 13 条 · 可选委托记录](条文补录9901.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 决定审批主体](条文补录2201.lean#L38) · [第 22 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 25 条 · 办理场合与履行记录](条文补录10701.lean#L48) · [第 26 条 · 并列行为核对](条文补录2301.lean#L40) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 29 条 · 报告报送要求](条文补录2401.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L206) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 34 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 分句条件义务](条文补录601.lean#L40) · [第 36 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 38 条 · 联名路径比例下限](条文补录11001.lean#L13) · [第 39 条 · 主体许可行为](条文补录901.lean#L64) · [第 40 条 · 义务](行为规范001.lean#L371) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 43 条 · 决定审批主体](条文补录2201.lean#L51) · [第 44 条 · 决定审批主体](条文补录2201.lean#L64) · [第 46 条 · 过半数](条文补录101.lean#L70) · [第 47 条 · 期限余量](数值规则.lean#L37) · [第 48 条 · 施行日](条文补录14202.lean#L28) |
| [南昌市低碳发展促进条例](原文/南昌市低碳发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L378) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L382) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L386) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L390) · [第 14 条 · 义务](行为规范001.lean#L394) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L398) · [第 17 条 · 并列义务](条文补录401.lean#L54) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L402) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 结合情形核对](条文补录2701.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L406) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L410) · [第 27 条 · 义务](行为规范001.lean#L414) · [第 28 条 · 比例下限](条文补录101.lean#L84) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 鼓励事项](条文补录1501.lean#L40) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 34 条 · 义务](行为规范001.lean#L418) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L422) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 41 条 · 层级履行核对](条文补录4701.lean#L58) · [第 42 条 · 层级履行核对](条文补录4701.lean#L73) · [第 43 条 · 层级履行核对](条文补录4701.lean#L88) · [第 44 条 · 主体许可行为](条文补录901.lean#L90) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 47 条 · 鼓励事项](条文补录1501.lean#L54) · [第 48 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L426) · [第 50 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 53 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 54 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 55 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L221) · [第 58 条 · 罚款区间](数值规则.lean#L51) · [第 59 条 · 罚款区间](条文补录001.lean#L234) · [第 61 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 62 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 63 条 · 施行日](条文补录14202.lean#L90) |
| [南昌市住房公积金管理条例](原文/南昌市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 公示公开要求](条文补录2401.lean#L24) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L433) · [第 8 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 10 条 · 日数余量](条文补录001.lean#L247) · [第 11 条 · 日数余量](条文补录001.lean#L262) · [第 12 条 · 并列公开核对](条文补录2301.lean#L54) · [第 13 条 · 期限余量](数值规则.lean#L64) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 日数余量](条文补录001.lean#L276) · [第 16 条 · 日数余量](条文补录001.lean#L291) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 19 条 · 登记备案要求](条文补录2401.lean#L37) · [第 20 条 · 逐年办理](条文补录1201.lean#L39) · [第 21 条 · 任一情形](条文补录001.lean#L305) · [第 22 条 · 列举情形之一](条文补录301.lean#L68) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L321) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 全部条件](条文补录001.lean#L336) · [第 27 条 · 全部条件](条文补录001.lean#L355) · [第 28 条 · 工作日数余量](条文补录001.lean#L371) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L437) · [第 33 条 · 义务](行为规范001.lean#L441) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 36 条 · 可选行为记录](条文补录9901.lean#L50) · [第 37 条 · 条件许可行为](条文补录901.lean#L116) · [第 38 条 · 日数余量](条文补录001.lean#L386) · [第 40 条 · 日数余量](条文补录001.lean#L401) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 45 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 46 条 · 施行日](条文补录14202.lean#L104) |
| [南昌市促进发展新型墙体材料条例](原文/南昌市促进发展新型墙体材料条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L85) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 并列两项任务](条文补录1101.lean#L78) · [第 14 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 20 条 · 施行日](条文补录14202.lean#L118) |
| [南昌市公园条例](原文/南昌市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 公告发布主体](条文补录2201.lean#L90) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L448) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L452) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 13 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 14 条 · 禁止](行为规范001.lean#L456) · [第 15 条 · 加强工作](条文补录1701.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L460) · [第 17 条 · 义务](行为规范001.lean#L464) · [第 18 条 · 义务](行为规范001.lean#L468) · [第 19 条 · 义务](行为规范001.lean#L472) · [第 20 条 · 并列依据核对](条文补录2301.lean#L68) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 提前量](条文补录101.lean#L97) · [第 23 条 · 比例下限](条文补录101.lean#L109) · [第 25 条 · 禁止行为](条文补录001.lean#L415) · [第 27 条 · 任一情形](条文补录001.lean#L439) · [第 28 条 · 罚款区间](条文补录001.lean#L455) · [第 29 条 · 罚款区间](数值规则.lean#L77) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 33 条 · 施行日](条文补录14202.lean#L132) |
| [南昌市军山湖保护条例](原文/南昌市军山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7) | 39 | [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L502) · [第 6 条 · 义务](行为规范001.lean#L506) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L510) · [第 11 条 · 义务](行为规范001.lean#L514) · [第 12 条 · 规划方案核对](条文补录1401.lean#L52) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 17 条 · 指导职责核对](条文补录2801.lean#L26) · [第 18 条 · 禁止行为](条文补录001.lean#L604) · [第 19 条 · 禁止行为](条文补录001.lean#L623) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L518) · [第 25 条 · 鼓励事项](条文补录1501.lean#L96) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 罚款区间](数值规则.lean#L105) · [第 32 条 · 责令事项核对](条文补录2601.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L644) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L12) |
| [南昌市制定地方性法规条例](原文/南昌市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 39 条 · 条件义务](条文补录401.lean#L67) · [第 41 条 · 听取职责核对](条文补录2801.lean#L52) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 67 条 · 义务](行为规范001.lean#L96) |
| [南昌市历史文化名城保护条例](原文/南昌市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 6 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L110) · [第 9 条 · 加强工作](条文补录1701.lean#L51) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 13 条 · 按项核对择一事由](条文补录9301.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L525) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L529) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 清单义务适用](条文补录2001.lean#L27) · [第 22 条 · 并列时效核对](条文补录2301.lean#L82) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 29 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 30 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L93) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 34 条 · 普遍禁止](条文补录701.lean#L53) · [第 35 条 · 阶段义务](条文补录501.lean#L67) · [第 36 条 · 规划方案核对](条文补录1401.lean#L78) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 39 条 · 法律法规转致](条文补录1001.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L657) · [第 41 条 · 罚款区间](数值规则.lean#L118) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 44 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 45 条 · 施行日](条文补录001.lean#L671) |
| [南昌市国有企业法定代表人任期经济责任审计条例](原文/南昌市国有企业法定代表人任期经济责任审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36) | 32 | [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 12 条 · 义务](行为规范001.lean#L103) |
| [南昌市国民经济和社会发展计划审查监督条例](原文/南昌市国民经济和社会发展计划审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 7 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L110) · [第 9 条 · 听取职责核对](条文补录2801.lean#L78) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L114) · [第 12 条 · 层级履行核对](条文补录4701.lean#L118) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 14 条 · 义务](行为规范001.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L122) · [第 16 条 · 组织实施主体](条文补录2201.lean#L116) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 18 条 · 报告报送要求](条文补录2401.lean#L50) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 21 条 · 义务](行为规范001.lean#L126) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 23 条 · 施行日](条文补录14202.lean#L160) |
| [南昌市城乡建设档案管理条例](原文/南昌市城乡建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3) | 27 | [第 8 条 · 并列义务](条文补录401.lean#L106) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 24 条 · 罚款区间](数值规则.lean#L131) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L12) |
| [南昌市城乡规划管理规定](原文/南昌市城乡规划管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 规定要求核对](条文补录1401.lean#L91) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 各级职责](条文补录701.lean#L66) · [第 5 条 · 分句条件义务](条文补录601.lean#L144) · [第 6 条 · 义务](行为规范001.lean#L536) · [第 7 条 · 义务](行为规范001.lean#L540) · [第 8 条 · 规划方案核对](条文补录1401.lean#L117) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 符合要求核对](条文补录3801.lean#L40) · [第 11 条 · 工作日数余量](条文补录001.lean#L684) · [第 12 条 · 工作日数余量](条文补录001.lean#L698) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 期限余量](数值规则.lean#L144) · [第 15 条 · 条件禁止](条文补录401.lean#L145) · [第 16 条 · 数量下限](条文补录101.lean#L154) · [第 17 条 · 公告发布主体](条文补录2201.lean#L129) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 日数余量](条文补录001.lean#L712) · [第 20 条 · 工作日数余量](条文补录001.lean#L726) · [第 21 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 23 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 26 条 · 数量上限](条文补录101.lean#L172) · [第 27 条 · 条件义务](条文补录401.lean#L158) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 29 条 · 工作日数余量](条文补录001.lean#L744) · [第 30 条 · 工作日数余量](条文补录001.lean#L758) · [第 31 条 · 加强工作](条文补录1701.lean#L64) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 33 条 · 义务与禁止](条文补录601.lean#L196) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 条件义务](条文补录401.lean#L171) · [第 36 条 · 分句条件义务](条文补录601.lean#L209) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 39 条 · 责令事项核对](条文补录2601.lean#L54) · [第 40 条 · 责令事项核对](条文补录2601.lean#L68) · [第 41 条 · 数量下限](条文补录101.lean#L185) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L782) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 45 条 · 组织实施主体](条文补录2201.lean#L142) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 施行日](条文补录14202.lean#L174) |
| [南昌市城市中小学校用地保护规定](原文/南昌市城市中小学校用地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 5 条 · 义务](行为规范001.lean#L547) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 8 条 · 禁止](行为规范001.lean#L551) · [第 9 条 · 普遍禁止](条文补录701.lean#L79) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 13 条 · 任一情形](条文补录001.lean#L795) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 17 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 18 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 20 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [第 21 条 · 施行日](条文补录14202.lean#L188) |
| [南昌市城市供水和节约用水管理条例](原文/南昌市城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 职责分工事项](条文补录801.lean#L131) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 开展活动](条文补录1701.lean#L77) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 义务](行为规范001.lean#L558) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 义务](行为规范001.lean#L562) · [第 12 条 · 条件禁止](条文补录401.lean#L197) · [第 13 条 · 分句条件禁止](条文补录601.lean#L235) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 办理管理主体](条文补录2201.lean#L155) · [第 16 条 · 分句条件义务](条文补录601.lean#L248) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 20 条 · 禁止](行为规范001.lean#L566) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 22 条 · 义务](行为规范001.lean#L570) · [第 23 条 · 义务](行为规范001.lean#L574) · [第 24 条 · 条件义务](条文补录401.lean#L210) · [第 25 条 · 义务](行为规范001.lean#L578) · [第 26 条 · 义务](行为规范001.lean#L582) · [第 27 条 · 组织实施主体](条文补录2201.lean#L168) · [第 28 条 · 期限余量](数值规则.lean#L158) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 31 条 · 日数余量](条文补录001.lean#L811) · [第 32 条 · 禁止行为](条文补录001.lean#L825) · [第 33 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 义务](行为规范001.lean#L586) · [第 37 条 · 义务](行为规范001.lean#L590) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L594) · [第 40 条 · 条件义务](条文补录401.lean#L223) · [第 41 条 · 条件义务](条文补录401.lean#L236) · [第 42 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 43 条 · 工作日数余量](条文补录001.lean#L843) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 45 条 · 条件义务](条文补录401.lean#L249) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 47 条 · 并列两项任务](条文补录1101.lean#L104) · [第 48 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 49 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 51 条 · 罚款区间](条文补录001.lean#L861) · [第 52 条 · 罚款区间](条文补录001.lean#L874) · [第 53 条 · 罚款区间](条文补录001.lean#L890) · [第 54 条 · 任一情形](条文补录001.lean#L909) · [第 55 条 · 罚款区间](条文补录001.lean#L930) · [第 56 条 · 罚款区间](条文补录001.lean#L943) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 59 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 60 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 61 条 · 施行日](条文补录14202.lean#L205) |
| [南昌市城市公共汽车电车客运管理条例](原文/南昌市城市公共汽车电车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749) | 46 | [第 6 条 · 义务](行为规范001.lean#L601) · [第 7 条 · 义务](行为规范001.lean#L605) · [第 9 条 · 阶段义务](条文补录501.lean#L132) · [第 13 条 · 义务](行为规范001.lean#L609) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 33 条 · 义务](行为规范001.lean#L613) · [第 34 条 · 禁止](行为规范001.lean#L617) · [第 37 条 · 罚款区间](数值规则.lean#L174) · [第 39 条 · 罚款区间](条文补录001.lean#L959) · [第 40 条 · 罚款区间](条文补录001.lean#L975) |
| [南昌市城市出租汽车管理条例](原文/南昌市城市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9) | 47 | [第 5 条 · 会同办理](条文补录1201.lean#L130) · [第 12 条 · 须事先取得批准](条文补录1301.lean#L273) · [第 30 条 · 义务](行为规范001.lean#L133) · [第 40 条 · 条件义务](条文补录401.lean#L262) |
| [南昌市城市地下管线管理条例](原文/南昌市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 权利行使逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 10 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 并列义务](条文补录401.lean#L288) · [第 14 条 · 条件义务](条文补录401.lean#L301) · [第 15 条 · 分句条件义务](条文补录601.lean#L274) · [第 16 条 · 义务](行为规范001.lean#L624) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 18 条 · 阶段义务](条文补录501.lean#L145) · [第 19 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 条件义务](条文补录401.lean#L314) · [第 22 条 · 条件禁止](条文补录401.lean#L327) · [第 23 条 · 并列行为核对](条文补录2301.lean#L124) · [第 24 条 · 条件义务](条文补录401.lean#L340) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 29 条 · 并列两项任务](条文补录1101.lean#L117) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 31 条 · 义务](行为规范001.lean#L628) · [第 33 条 · 义务](行为规范001.lean#L632) · [第 34 条 · 义务](行为规范001.lean#L636) · [第 36 条 · 条件义务](条文补录401.lean#L353) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 38 条 · 禁止](行为规范001.lean#L640) · [第 39 条 · 义务](行为规范001.lean#L644) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 41 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 42 条 · 鼓励事项](条文补录1501.lean#L124) · [第 43 条 · 义务](行为规范001.lean#L648) · [第 44 条 · 阶段义务](条文补录501.lean#L158) · [第 45 条 · 配合职责核对](条文补录2801.lean#L104) · [第 46 条 · 条件义务](条文补录401.lean#L366) · [第 47 条 · 日数余量](条文补录001.lean#L992) · [第 48 条 · 义务](行为规范001.lean#L652) · [第 49 条 · 规定要求核对](条文补录1401.lean#L169) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 51 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 52 条 · 限期指令核对](条文补录2601.lean#L82) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) · [55](施行日期.lean#L1) |
| [南昌市城市市容和环境卫生管理条例](原文/南昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 5 条 · 义务](行为规范001.lean#L659) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L663) · [第 8 条 · 义务与禁止](条文补录601.lean#L300) · [第 9 条 · 标准规范核对](条文补录1401.lean#L182) · [第 10 条 · 条件义务](条文补录401.lean#L379) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 12 条 · 禁止](行为规范001.lean#L667) · [第 13 条 · 禁止](行为规范001.lean#L671) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 16 条 · 分句条件义务](条文补录601.lean#L313) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 18 条 · 依规办理核对](条文补录3801.lean#L82) · [第 20 条 · 期限余量](数值规则.lean#L187) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 23 条 · 组织实施主体](条文补录2201.lean#L181) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 27 条 · 分项禁止](条文补录301.lean#L147) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 29 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 30 条 · 标准规范核对](条文补录1401.lean#L195) · [第 31 条 · 参加职责核对](条文补录2801.lean#L117) · [第 32 条 · 义务](行为规范001.lean#L675) · [第 33 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 35 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 36 条 · 日数余量](条文补录001.lean#L1005) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 38 条 · 罚款区间](条文补录001.lean#L1018) · [第 39 条 · 任一情形](条文补录001.lean#L1031) · [第 40 条 · 任一情形](条文补录001.lean#L1048) · [第 41 条 · 任一情形](条文补录001.lean#L1064) · [第 42 条 · 罚款区间](条文补录001.lean#L1084) · [第 43 条 · 倍数罚款](条文补录101.lean#L197) · [第 44 条 · 罚款区间](条文补录001.lean#L1098) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 50 条 · 施行日](条文补录14202.lean#L219) |
| [南昌市城市建筑垃圾管理条例](原文/南昌市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 4 条 · 义务](行为规范001.lean#L682) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 12 条 · 鼓励事项](条文补录1501.lean#L138) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 14 条 · 期限余量](数值规则.lean#L200) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 18 条 · 分项义务](条文补录301.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L686) · [第 20 条 · 立即办理](条文补录1201.lean#L156) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L690) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 25 条 · 分项义务](条文补录301.lean#L189) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L338) · [第 29 条 · 组织活动](条文补录1701.lean#L116) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L694) · [第 32 条 · 义务](行为规范001.lean#L698) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 34 条 · 罚款区间](条文补录001.lean#L1111) · [第 35 条 · 罚款区间](条文补录001.lean#L1124) · [第 37 条 · 任一情形](条文补录001.lean#L1137) · [第 38 条 · 罚款区间](条文补录001.lean#L1154) · [第 39 条 · 罚款区间](条文补录001.lean#L1167) · [第 40 条 · 责令事项核对](条文补录2601.lean#L96) · [第 41 条 · 罚款区间](条文补录001.lean#L1180) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 45 条 · 施行日](条文补录14202.lean#L233) |
| [南昌市城市房屋租赁管理条例](原文/南昌市城市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 任一情形](条文补录001.lean#L1193) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 日数余量](条文补录001.lean#L1210) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 10 条 · 期限余量](数值规则.lean#L215) · [第 11 条 · 日数余量](条文补录001.lean#L1229) · [第 12 条 · 罚款区间](条文补录001.lean#L1242) · [第 13 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 15 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 16 条 · 施行日](条文补录14202.lean#L247) |
| [南昌市城市水土保持条例](原文/南昌市城市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61) | 32 | [第 10 条 · 并列两项任务](条文补录1101.lean#L130) · [第 14 条 · 期限余量](数值规则.lean#L228) · [第 22 条 · 义务](行为规范001.lean#L705) · [第 25 条 · 义务](行为规范001.lean#L709) · [第 32 条 · 施行日](条文补录14202.lean#L264) |
| [南昌市城市管理条例](原文/南昌市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 7 条 · 主体许可行为](条文补录901.lean#L142) · [第 8 条 · 职责分工事项](条文补录801.lean#L191) · [第 9 条 · 清单义务适用](条文补录2001.lean#L55) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L716) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 17 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 20 条 · 规定要求核对](条文补录1401.lean#L221) · [第 21 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L720) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 24 条 · 分句条件义务](条文补录601.lean#L339) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 26 条 · 标准规范核对](条文补录1401.lean#L234) · [第 27 条 · 义务与禁止](条文补录601.lean#L352) · [第 28 条 · 义务](行为规范001.lean#L724) · [第 29 条 · 分句条件义务](条文补录601.lean#L365) · [第 30 条 · 分句条件禁止](条文补录601.lean#L378) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L377) · [第 35 条 · 制定编制主体](条文补录2201.lean#L194) · [第 36 条 · 加强工作](条文补录1701.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L728) · [第 38 条 · 并列两项任务](条文补录1101.lean#L143) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 40 条 · 条件下的义务与禁止](条文补录601.lean#L391) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 44 条 · 并列五项任务](条文补录1101.lean#L156) · [第 45 条 · 层级履行核对](条文补录4701.lean#L148) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 48 条 · 组织职责核对](条文补录2801.lean#L130) · [第 49 条 · 及时办理](条文补录1201.lean#L169) · [第 50 条 · 义务](行为规范001.lean#L732) · [第 51 条 · 期限余量](数值规则.lean#L243) · [第 52 条 · 义务](行为规范001.lean#L736) · [第 53 条 · 义务](行为规范001.lean#L740) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 55 条 · 制定编制主体](条文补录2201.lean#L207) · [第 56 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 57 条 · 罚款区间](条文补录001.lean#L1255) · [第 58 条 · 罚款区间](条文补录001.lean#L1268) · [第 59 条 · 罚款区间](条文补录001.lean#L1281) · [第 60 条 · 罚款区间](条文补录001.lean#L1294) · [第 61 条 · 罚款区间](条文补录001.lean#L1307) · [第 62 条 · 任一情形](条文补录001.lean#L1320) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 65 条 · 任一情形](条文补录001.lean#L1335) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 67 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 68 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 69 条 · 施行日](条文补录14202.lean#L278) |
| [南昌市城市绿化管理规定](原文/南昌市城市绿化管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66) | 47 | [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 义务](行为规范001.lean#L747) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 24 条 · 义务](行为规范001.lean#L751) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 35 条 · 禁止](行为规范001.lean#L755) · [第 39 条 · 义务](行为规范001.lean#L759) · [第 41 条 · 罚款区间](数值规则.lean#L258) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 47 条 · 施行日](条文补录14202.lean#L292) |
| [南昌市城市道路管理条例](原文/南昌市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L766) · [第 8 条 · 并列行为核对](条文补录2301.lean#L138) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 10 条 · 日数余量](条文补录001.lean#L1351) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 13 条 · 分句条件义务](条文补录601.lean#L417) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 15 条 · 选项和禁令分句分别核对](条文补录10301.lean#L76) · [第 16 条 · 办理管理主体](条文补录2201.lean#L220) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 18 条 · 办理程度核对](条文补录2501.lean#L104) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L429) · [第 20 条 · 阶段义务](条文补录501.lean#L171) · [第 22 条 · 制定文件](条文补录1601.lean#L129) · [第 23 条 · 义务](行为规范001.lean#L770) · [第 25 条 · 分句条件义务](条文补录601.lean#L430) · [第 26 条 · 工作日数余量](条文补录001.lean#L1364) · [第 27 条 · 提前量](条文补录101.lean#L212) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 29 条 · 两项禁止](条文补录601.lean#L443) · [第 31 条 · 日数余量](条文补录001.lean#L1377) · [第 33 条 · 工作日数余量](条文补录001.lean#L1390) · [第 35 条 · 标准规范核对](条文补录1401.lean#L247) · [第 36 条 · 条件义务](条文补录401.lean#L392) · [第 38 条 · 立即办理](条文补录1201.lean#L182) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 40 条 · 工作日数余量](条文补录001.lean#L1404) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 43 条 · 立即办理](条文补录1201.lean#L208) · [第 44 条 · 任一情形](条文补录001.lean#L1418) · [第 46 条 · 罚款区间](条文补录001.lean#L1434) · [第 47 条 · 罚款区间](条文补录001.lean#L1451) · [第 48 条 · 罚款区间](条文补录001.lean#L1467) · [第 49 条 · 罚款区间](条文补录001.lean#L1484) · [第 50 条 · 罚款区间](数值规则.lean#L278) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 56 条 · 施行日](条文补录14202.lean#L309) |
| [南昌市城市防洪条例](原文/南昌市城市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e) | 58 | [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L777) · [第 17 条 · 如实提供](条文补录1201.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L781) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L455) · [第 24 条 · 义务](行为规范001.lean#L785) · [第 25 条 · 禁止](行为规范001.lean#L789) · [第 31 条 · 义务](行为规范001.lean#L793) · [第 45 条 · 禁止](行为规范001.lean#L797) · [第 50 条 · 罚款区间](数值规则.lean#L291) · [第 53 条 · 条件许可行为](条文补录901.lean#L155) · [第 58 条 · 施行日](条文补录14202.lean#L323) |
| [南昌市娱乐场所治安管理条例](原文/南昌市娱乐场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea) | 31 | [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L804) · [第 8 条 · 义务](行为规范001.lean#L808) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L96) · [第 14 条 · 义务](行为规范001.lean#L812) · [第 15 条 · 数量下限](条文补录101.lean#L224) · [第 16 条 · 义务](行为规范001.lean#L816) · [第 17 条 · 禁止行为](条文补录001.lean#L1497) · [第 19 条 · 期限余量](数值规则.lean#L304) · [第 21 条 · 义务](行为规范001.lean#L820) · [第 22 条 · 日数余量](条文补录001.lean#L1522) · [第 23 条 · 并列义务](条文补录401.lean#L405) · [第 24 条 · 禁止](行为规范001.lean#L824) · [第 27 条 · 罚款区间](条文补录001.lean#L1537) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) |
| [南昌市安全生产条例](原文/南昌市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f) | 45 | [第 5 条 · 义务](行为规范001.lean#L831) · [第 6 条 · 义务](行为规范001.lean#L835) · [第 14 条 · 义务](行为规范001.lean#L839) · [第 17 条 · 义务](行为规范001.lean#L843) · [第 33 条 · 义务](行为规范001.lean#L847) · [第 34 条 · 义务](行为规范001.lean#L851) · [第 38 条 · 罚款区间](数值规则.lean#L328) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 45 条 · 施行日](条文补录14202.lean#L340) |
| [南昌市实施《中华人民共和国集会游行示威法》若干规定](原文/南昌市实施《中华人民共和国集会游行示威法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e) | 23 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L29) · [第 2 条 · 规定要求核对](条文补录1401.lean#L260) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 6 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [第 10 条 · 立即办理](条文补录1201.lean#L234) · [第 11 条 · 分句条件义务](条文补录601.lean#L456) · [第 12 条 · 任一情形](条文补录001.lean#L1550) · [第 13 条 · 期限余量](数值规则.lean#L341) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L41) · [第 18 条 · 禁止行为](条文补录001.lean#L1567) · [第 19 条 · 并列行为核对](条文补录2301.lean#L152) · [第 22 条 · 办理管理主体](条文补录2201.lean#L233) · [第 23 条 · 施行日](条文补录14202.lean#L354) |
| [南昌市居家养老服务条例](原文/南昌市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L210) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 5 条 · 分项义务](条文补录301.lean#L226) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 分项义务](条文补录301.lean#L249) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 12 条 · 依规办理核对](条文补录3801.lean#L110) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 14 条 · 义务](行为规范001.lean#L858) · [第 15 条 · 义务](行为规范001.lean#L862) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 标准规范核对](条文补录1401.lean#L273) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 数量下限](条文补录101.lean#L236) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 义务](行为规范001.lean#L866) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 30 条 · 鼓励事项](条文补录1501.lean#L152) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 35 条 · 义务](行为规范001.lean#L870) · [第 36 条 · 并列义务](条文补录401.lean#L431) · [第 37 条 · 会同职责核对](条文补录2801.lean#L156) · [第 38 条 · 层级履行核对](条文补录4701.lean#L163) · [第 39 条 · 义务](行为规范001.lean#L874) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 42 条 · 法律法规转致](条文补录1001.lean#L208) · [第 43 条 · 罚款区间](数值规则.lean#L355) · [第 44 条 · 罚款区间](条文补录001.lean#L1588) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 48 条 · 施行日](条文补录001.lean#L1601) |
| [南昌市工业园区环境保护管理条例](原文/南昌市工业园区环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列三项任务](条文补录1101.lean#L169) · [第 4 条 · 清单义务适用](条文补录2001.lean#L83) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 并列原则核对](条文补录1401.lean#L286) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 9 条 · 条件禁止](条文补录401.lean#L444) · [第 10 条 · 分句条件义务](条文补录601.lean#L482) · [第 11 条 · 并列行为核对](条文补录2301.lean#L166) · [第 12 条 · 义务](行为规范001.lean#L881) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 17 条 · 义务](行为规范001.lean#L885) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 20 条 · 制定文件](条文补录1601.lean#L155) · [第 21 条 · 周期办理](条文补录1201.lean#L247) · [第 22 条 · 配合职责核对](条文补录2801.lean#L169) · [第 23 条 · 任一情形](条文补录001.lean#L1614) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 26 条 · 施行日](条文补录14202.lean#L371) |
| [南昌市工业节约能源监察条例](原文/南昌市工业节约能源监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L268) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 义务](行为规范001.lean#L892) · [第 5 条 · 分句条件义务](条文补录601.lean#L495) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 7 条 · 义务](行为规范001.lean#L896) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 9 条 · 提前量](条文补录101.lean#L256) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 11 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 13 条 · 分句条件义务](条文补录601.lean#L508) · [第 16 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 17 条 · 并列义务](条文补录401.lean#L457) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 义务](行为规范001.lean#L900) · [第 21 条 · 并列义务](条文补录401.lean#L483) · [第 22 条 · 期限余量](数值规则.lean#L368) · [第 23 条 · 义务](行为规范001.lean#L904) · [第 24 条 · 同句分段核对权利与可选行为](条文补录13001.lean#L66) · [第 25 条 · 法律法规转致](条文补录1001.lean#L234) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 27 条 · 罚款区间](条文补录001.lean#L1631) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 30 条 · 主体许可行为](条文补录901.lean#L168) · [第 31 条 · 施行日](条文补录14202.lean#L385) |
| [南昌市工会劳动法律监督条例](原文/南昌市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L285) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L911) · [第 8 条 · 义务](行为规范001.lean#L915) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 11 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 12 条 · 可选行为记录](条文补录9901.lean#L69) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 17 条 · 数量上限](条文补录101.lean#L269) · [第 18 条 · 义务](行为规范001.lean#L919) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 20 条 · 期限余量](数值规则.lean#L381) · [第 21 条 · 条件许可行为](条文补录901.lean#L181) · [第 22 条 · 工作日数余量](条文补录001.lean#L1644) · [第 23 条 · 日数余量](条文补录001.lean#L1659) · [第 24 条 · 日数余量](条文补录001.lean#L1673) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 30 条 · 分句条件义务](条文补录601.lean#L521) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 32 条 · 制定编制主体](条文补录2201.lean#L246) · [第 33 条 · 施行日](条文补录14202.lean#L399) |
| [南昌市市政工程设施管理条例](原文/南昌市市政工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 7 条 · 义务](行为规范001.lean#L140) · [第 10 条 · 并列行为核对](条文补录2301.lean#L180) · [第 13 条 · 及时办理](条文补录1201.lean#L260) · [第 32 条 · 符合要求核对](条文补录3801.lean#L124) · [第 35 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 41 条 · 罚款上限](条文补录101.lean#L280) · [第 48 条 · 施行日](条文补录14202.lean#L413) |
| [南昌市建筑市场管理规定](原文/南昌市建筑市场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 义务](行为规范001.lean#L926) · [第 6 条 · 并列义务](条文补录401.lean#L496) · [第 7 条 · 禁止行为](条文补录001.lean#L1687) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 11 条 · 禁止行为](条文补录001.lean#L1704) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 13 条 · 分句条件义务](条文补录601.lean#L547) · [第 14 条 · 分句条件义务](条文补录601.lean#L560) · [第 15 条 · 义务](行为规范001.lean#L930) · [第 16 条 · 义务](行为规范001.lean#L934) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 18 条 · 及时办理](条文补录1201.lean#L273) · [第 19 条 · 条件禁止](条文补录401.lean#L509) · [第 20 条 · 并列行为核对](条文补录2301.lean#L194) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 22 条 · 期限余量](数值规则.lean#L395) · [第 23 条 · 办理程度核对](条文补录2501.lean#L156) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 25 条 · 条件下的两项禁止](条文补录601.lean#L586) · [第 26 条 · 分句条件义务](条文补录601.lean#L599) · [第 27 条 · 并列行为核对](条文补录2301.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L938) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 法律法规转致](条文补录1001.lean#L260) · [第 31 条 · 罚款区间](条文补录001.lean#L1723) · [第 32 条 · 罚款区间](条文补录001.lean#L1739) · [第 33 条 · 任一情形](条文补录001.lean#L1752) · [第 34 条 · 罚款区间](条文补录001.lean#L1767) · [第 35 条 · 罚款区间](条文补录001.lean#L1780) · [第 36 条 · 罚款区间](条文补录001.lean#L1793) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 38 条 · 罚款区间](条文补录001.lean#L1806) · [第 40 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 41 条 · 施行日](条文补录14202.lean#L427) |
| [南昌市房屋使用安全管理条例](原文/南昌市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 并列义务](条文补录401.lean#L522) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 层级履行核对](条文补录4701.lean#L178) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 10 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 13 条 · 分句条件义务](条文补录601.lean#L612) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 15 条 · 分句条件禁止](条文补录601.lean#L625) · [第 16 条 · 义务](行为规范001.lean#L945) · [第 18 条 · 分句条件义务](条文补录601.lean#L638) · [第 20 条 · 工作日数余量](条文补录001.lean#L1819) · [第 21 条 · 分句条件义务](条文补录601.lean#L651) · [第 22 条 · 义务](行为规范001.lean#L949) · [第 23 条 · 条件义务](条文补录401.lean#L535) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 26 条 · 义务](行为规范001.lean#L953) · [第 27 条 · 义务](行为规范001.lean#L957) · [第 28 条 · 立即办理](条文补录1201.lean#L286) · [第 29 条 · 期限余量](数值规则.lean#L408) · [第 30 条 · 加强工作](条文补录1701.lean#L168) · [第 31 条 · 并列义务](条文补录401.lean#L548) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 33 条 · 组织职责核对](条文补录2801.lean#L182) · [第 34 条 · 组织职责核对](条文补录2801.lean#L195) · [第 35 条 · 义务](行为规范001.lean#L961) · [第 39 条 · 督促职责核对](条文补录2801.lean#L208) · [第 40 条 · 禁止](行为规范001.lean#L965) · [第 41 条 · 罚款区间](条文补录001.lean#L1834) · [第 42 条 · 罚款区间](条文补录001.lean#L1847) · [第 43 条 · 罚款区间](条文补录001.lean#L1860) · [第 44 条 · 罚款区间](条文补录001.lean#L1873) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 46 条 · 罚款区间](条文补录001.lean#L1886) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 50 条 · 施行日](条文补录001.lean#L1899) |
| [南昌市拥军优属条例](原文/南昌市拥军优属条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d) | 40 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L972) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L976) · [第 7 条 · 义务](行为规范001.lean#L980) · [第 8 条 · 义务](行为规范001.lean#L984) · [第 9 条 · 义务](行为规范001.lean#L988) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L992) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 21 条 · 义务](行为规范001.lean#L996) · [第 22 条 · 鼓励事项](条文补录1501.lean#L166) · [第 24 条 · 并列义务](条文补录401.lean#L561) · [第 25 条 · 阶段义务](条文补录501.lean#L197) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 33 条 · 义务](行为规范001.lean#L1000) · [第 34 条 · 按时办理](条文补录1201.lean#L299) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 37 条 · 任一情形](条文补录001.lean#L1912) · [第 38 条 · 罚款区间](数值规则.lean#L423) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L299) |
| [南昌市散装水泥应用管理条例](原文/南昌市散装水泥应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 职责分工事项](条文补录801.lean#L341) · [第 4 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 7 条 · 条件义务](条文补录401.lean#L574) · [第 8 条 · 任一情形](条文补录001.lean#L1930) · [第 9 条 · 社会公开](条文补录1201.lean#L312) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 12 条 · 规定要求核对](条文补录1401.lean#L312) · [第 13 条 · 阶段禁止](条文补录501.lean#L210) · [第 14 条 · 清单义务适用](条文补录2001.lean#L111) · [第 15 条 · 义务](行为规范001.lean#L1007) · [第 16 条 · 义务](行为规范001.lean#L1011) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 18 条 · 阶段义务](条文补录501.lean#L223) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 20 条 · 适用语境与选择办理](条文补录13801.lean#L181) · [第 21 条 · 期限余量](数值规则.lean#L436) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 24 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 25 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 27 条 · 限期指令核对](条文补录2601.lean#L110) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 31 条 · 施行日](条文补录14202.lean#L441) |
| [南昌市数字经济促进条例](原文/南昌市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 义务](行为规范001.lean#L1018) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L1022) · [第 11 条 · 推动职责核对](条文补录2801.lean#L247) · [第 12 条 · 义务](行为规范001.lean#L1026) · [第 13 条 · 义务](行为规范001.lean#L1030) · [第 14 条 · 并列三项任务](条文补录1101.lean#L195) · [第 15 条 · 义务](行为规范001.lean#L1034) · [第 16 条 · 义务](行为规范001.lean#L1038) · [第 17 条 · 支持职责核对](条文补录2801.lean#L260) · [第 18 条 · 义务](行为规范001.lean#L1042) · [第 19 条 · 并列六项任务](条文补录1101.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L1046) · [第 21 条 · 并列四项任务](条文补录1101.lean#L221) · [第 22 条 · 义务](行为规范001.lean#L1050) · [第 23 条 · 义务](行为规范001.lean#L1054) · [第 24 条 · 义务](行为规范001.lean#L1058) · [第 25 条 · 义务](行为规范001.lean#L1062) · [第 26 条 · 并列两项任务](条文补录1101.lean#L234) · [第 27 条 · 鼓励职责核对](条文补录2801.lean#L273) · [第 28 条 · 义务](行为规范001.lean#L1066) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 30 条 · 义务](行为规范001.lean#L1070) · [第 31 条 · 并列五项任务](条文补录1101.lean#L247) · [第 32 条 · 义务](行为规范001.lean#L1074) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 34 条 · 并列两项任务](条文补录1101.lean#L260) · [第 35 条 · 义务](行为规范001.lean#L1078) · [第 36 条 · 并列三项任务](条文补录1101.lean#L273) · [第 37 条 · 并列四项任务](条文补录1101.lean#L286) · [第 38 条 · 推动职责核对](条文补录2801.lean#L286) · [第 39 条 · 并列三项任务](条文补录1101.lean#L299) · [第 40 条 · 鼓励事项](条文补录1501.lean#L180) · [第 41 条 · 并列三项任务](条文补录1101.lean#L312) · [第 42 条 · 并列六项任务](条文补录1101.lean#L325) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 44 条 · 义务](行为规范001.lean#L1082) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 46 条 · 义务](行为规范001.lean#L1086) · [第 48 条 · 义务](行为规范001.lean#L1090) · [第 49 条 · 义务](行为规范001.lean#L1094) · [第 51 条 · 层级履行核对](条文补录4701.lean#L193) · [第 52 条 · 统筹职责核对](条文补录2801.lean#L299) · [第 53 条 · 层级履行核对](条文补录4701.lean#L208) · [第 54 条 · 并列五项任务](条文补录1101.lean#L338) · [第 55 条 · 并列两项任务](条文补录1101.lean#L351) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 58 条 · 并列三项任务](条文补录1101.lean#L364) · [第 59 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 60 条 · 加强工作](条文补录1701.lean#L194) · [第 61 条 · 支持事项](条文补录1501.lean#L194) · [第 62 条 · 并列五项任务](条文补录1101.lean#L377) · [第 63 条 · 并列三项任务](条文补录1101.lean#L390) · [第 64 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 66 条 · 层级履行核对](条文补录4701.lean#L223) · [第 67 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 69 条 · 施行日](条文补录001.lean#L1949) |
| [南昌市文明行为促进条例](原文/南昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L336) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 9 条 · 义务](行为规范001.lean#L147) · [第 10 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 13 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L159) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 20 条 · 鼓励事项](条文补录1501.lean#L208) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 条件许可行为](条文补录901.lean#L194) · [第 25 条 · 鼓励事项](条文补录1501.lean#L236) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 30 条 · 层级履行核对](条文补录4701.lean#L238) · [第 31 条 · 鼓励事项](条文补录1501.lean#L250) · [第 32 条 · 并列义务](条文补录401.lean#L587) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 38 条 · 条件义务](条文补录401.lean#L600) · [第 39 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 46 条 · 施行日](条文补录14202.lean#L458) |
| [南昌市机动车和非道路移动机械排放污染防治若干规定](原文/南昌市机动车和非道路移动机械排放污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 3 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 主体许可行为](条文补录901.lean#L207) · [第 6 条 · 义务](行为规范001.lean#L170) · [第 7 条 · 条件义务](条文补录401.lean#L613) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L174) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 法律法规转致](条文补录1001.lean#L351) · [第 15 条 · 限期指令核对](条文补录2601.lean#L124) · [第 16 条 · 限期指令核对](条文补录2601.lean#L138) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 18 条 · 施行日](条文补录14202.lean#L472) |
| [南昌市殡葬管理条例](原文/南昌市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb) | 51 | [第 4 条 · 义务](行为规范001.lean#L208) · [第 7 条 · 各级职责](条文补录701.lean#L118) · [第 14 条 · 数量上限](条文补录101.lean#L299) · [第 29 条 · 义务](行为规范001.lean#L212) · [第 34 条 · 义务](行为规范001.lean#L216) · [第 51 条 · 施行日](条文补录14202.lean#L500) |
| [南昌市水资源条例](原文/南昌市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 3 条 · 层级履行核对](条文补录4701.lean#L253) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 免费办理](条文补录1201.lean#L364) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 8 条 · 义务](行为规范001.lean#L1101) · [第 9 条 · 编制文件](条文补录1601.lean#L246) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 12 条 · 分句条件义务](条文补录601.lean#L677) · [第 13 条 · 义务](行为规范001.lean#L1105) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 15 条 · 义务](行为规范001.lean#L1109) · [第 16 条 · 义务](行为规范001.lean#L1113) · [第 17 条 · 层级履行核对](条文补录4701.lean#L268) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 19 条 · 义务](行为规范001.lean#L1117) · [第 20 条 · 并列五项任务](条文补录1101.lean#L403) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 22 条 · 加强工作](条文补录1701.lean#L207) · [第 23 条 · 加强工作](条文补录1701.lean#L220) · [第 24 条 · 义务](行为规范001.lean#L1121) · [第 25 条 · 义务](行为规范001.lean#L1125) · [第 26 条 · 并列义务](条文补录401.lean#L626) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 31 条 · 并列三项任务](条文补录1101.lean#L416) · [第 32 条 · 加强工作](条文补录1701.lean#L233) · [第 33 条 · 并列四项任务](条文补录1101.lean#L429) · [第 34 条 · 并列两项任务](条文补录1101.lean#L442) · [第 35 条 · 义务](行为规范001.lean#L1129) · [第 36 条 · 义务](行为规范001.lean#L1133) · [第 37 条 · 义务](行为规范001.lean#L1137) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 39 条 · 法律法规转致](条文补录1001.lean#L377) · [第 40 条 · 罚款区间](条文补录001.lean#L1962) · [第 41 条 · 罚款区间](条文补录001.lean#L1977) · [第 42 条 · 罚款区间](数值规则.lean#L451) · [第 43 条 · 罚款区间](条文补录001.lean#L1990) · [第 44 条 · 罚款区间](条文补录001.lean#L2003) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 46 条 · 施行日](条文补录14202.lean#L514) |
| [南昌市消防条例](原文/南昌市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 10 条 · 编制文件](条文补录1601.lean#L285) · [第 11 条 · 规定要求核对](条文补录1401.lean#L325) · [第 13 条 · 分句条件义务](条文补录601.lean#L703) · [第 14 条 · 普遍禁止](条文补录701.lean#L157) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 18 条 · 标准规范核对](条文补录1401.lean#L338) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 20 条 · 分项义务](条文补录301.lean#L390) · [第 23 条 · 义务](行为规范001.lean#L1144) · [第 24 条 · 规划方案核对](条文补录1401.lean#L351) · [第 25 条 · 周期办理](条文补录1201.lean#L377) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 28 条 · 分句条件义务](条文补录601.lean#L716) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 32 条 · 各级职责](条文补录701.lean#L170) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 34 条 · 义务](行为规范001.lean#L1148) · [第 35 条 · 免费办理](条文补录1201.lean#L390) · [第 36 条 · 义务](行为规范001.lean#L1152) · [第 37 条 · 并列义务](条文补录401.lean#L639) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 39 条 · 义务](行为规范001.lean#L1156) · [第 40 条 · 办理管理主体](条文补录2201.lean#L259) · [第 42 条 · 组织职责核对](条文补录2801.lean#L325) · [第 43 条 · 组织职责核对](条文补录2801.lean#L338) · [第 45 条 · 提前量](条文补录101.lean#L312) · [第 46 条 · 法律法规转致](条文补录1001.lean#L403) · [第 47 条 · 罚款区间](条文补录001.lean#L2018) · [第 48 条 · 罚款区间](条文补录001.lean#L2031) · [第 49 条 · 罚款区间](条文补录001.lean#L2044) · [第 50 条 · 罚款区间](条文补录001.lean#L2059) · [第 51 条 · 罚款区间](数值规则.lean#L464) · [第 52 条 · 罚款区间](条文补录001.lean#L2074) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L416) |
| [南昌市涉及国家安全事项建设项目管理条例](原文/南昌市涉及国家安全事项建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 地域和事项](条文补录301.lean#L410) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L1163) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 7 条 · 阶段义务](条文补录501.lean#L236) · [第 9 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 10 条 · 分句条件义务](条文补录601.lean#L742) · [第 12 条 · 工作日数余量](条文补录001.lean#L2087) · [第 14 条 · 分句条件义务](条文补录601.lean#L755) · [第 16 条 · 日数余量](条文补录001.lean#L2104) · [第 17 条 · 并列行为核对](条文补录2301.lean#L222) · [第 18 条 · 义务](行为规范001.lean#L1167) · [第 20 条 · 罚款区间](条文补录001.lean#L2117) · [第 21 条 · 罚款区间](条文补录001.lean#L2130) · [第 22 条 · 罚款区间](条文补录001.lean#L2143) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 24 条 · 期限余量](数值规则.lean#L477) · [第 25 条 · 施行日](条文补录14202.lean#L528) |
| [南昌市燃气管理条例](原文/南昌市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 并列三项任务](条文补录1101.lean#L455) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 并列原则核对](条文补录1401.lean#L364) · [第 6 条 · 加强工作](条文补录1701.lean#L246) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 8 条 · 阶段义务](条文补录501.lean#L249) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 期限余量](数值规则.lean#L490) · [第 12 条 · 义务](行为规范001.lean#L1174) · [第 13 条 · 日数余量](条文补录001.lean#L2156) · [第 14 条 · 条件禁止](条文补录401.lean#L652) · [第 15 条 · 数量上限](条文补录101.lean#L324) · [第 16 条 · 数量下限](条文补录101.lean#L337) · [第 17 条 · 分项义务](条文补录301.lean#L442) · [第 18 条 · 分项义务](条文补录301.lean#L461) · [第 19 条 · 分项义务](条文补录301.lean#L479) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 21 条 · 日数余量](条文补录001.lean#L2176) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 25 条 · 按时办理](条文补录1201.lean#L403) · [第 26 条 · 分项义务](条文补录301.lean#L498) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 29 条 · 办理管理主体](条文补录2201.lean#L272) · [第 30 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 32 条 · 周期办理](条文补录1201.lean#L416) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 34 条 · 义务](行为规范001.lean#L1178) · [第 35 条 · 义务](行为规范001.lean#L1182) · [第 36 条 · 数量下限](条文补录101.lean#L355) · [第 38 条 · 阶段义务](条文补录501.lean#L262) · [第 39 条 · 禁止行为](条文补录001.lean#L2189) · [第 40 条 · 会同办理](条文补录1201.lean#L429) · [第 41 条 · 鼓励事项](条文补录1501.lean#L278) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L768) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 45 条 · 直接负责事项](条文补录801.lean#L401) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 47 条 · 逐项权限核对](条文补录4301.lean#L60) · [第 48 条 · 及时办理](条文补录1201.lean#L442) · [第 49 条 · 义务](行为规范001.lean#L1186) · [第 50 条 · 法律法规转致](条文补录1001.lean#L442) · [第 51 条 · 罚款区间](条文补录001.lean#L2207) · [第 52 条 · 罚款区间](条文补录001.lean#L2220) · [第 53 条 · 限期指令核对](条文补录2601.lean#L152) · [第 54 条 · 罚款区间](条文补录001.lean#L2233) · [第 55 条 · 罚款区间](条文补录001.lean#L2248) · [第 56 条 · 罚款区间](条文补录001.lean#L2261) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 60 条 · 施行日](条文补录14202.lean#L559) |
| [南昌市爱国卫生工作条例](原文/南昌市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L517) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 6 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 10 条 · 明确事项核对](条文补录3001.lean#L38) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 13 条 · 并列两项任务](条文补录1101.lean#L468) · [第 14 条 · 义务](行为规范001.lean#L234) · [第 18 条 · 组织开展活动](条文补录1701.lean#L259) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 21 条 · 并列五项任务](条文补录1101.lean#L481) · [第 22 条 · 义务](行为规范001.lean#L238) · [第 26 条 · 并列两项任务](条文补录1101.lean#L494) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 28 条 · 分句条件义务](条文补录601.lean#L794) · [第 29 条 · 鼓励事项](条文补录1501.lean#L292) · [第 30 条 · 并列两项任务](条文补录1101.lean#L507) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 并列公开核对](条文补录2301.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L242) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 35 条 · 及时办理](条文补录1201.lean#L455) · [第 36 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L102) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 40 条 · 施行日](条文补录14202.lean#L576) |
| [南昌市电动自行车管理条例](原文/南昌市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L534) · [第 3 条 · 并列原则核对](条文补录1401.lean#L377) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 并列两项任务](条文补录1101.lean#L520) · [第 7 条 · 义务](行为规范001.lean#L1193) · [第 8 条 · 社会公开](条文补录1201.lean#L468) · [第 9 条 · 社会公开](条文补录1201.lean#L481) · [第 10 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 11 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L46) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 14 条 · 期限余量](数值规则.lean#L504) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 16 条 · 并列义务](条文补录401.lean#L665) · [第 17 条 · 日数余量](条文补录001.lean#L2280) · [第 18 条 · 日数余量](条文补录001.lean#L2296) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 20 条 · 义务](行为规范001.lean#L1197) · [第 21 条 · 日数余量](条文补录001.lean#L2309) · [第 22 条 · 年满周岁](条文补录101.lean#L373) · [第 24 条 · 分项义务](条文补录301.lean#L551) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 26 条 · 禁止行为](条文补录001.lean#L2323) · [第 27 条 · 两项禁止](条文补录601.lean#L807) · [第 28 条 · 并列行为核对](条文补录2301.lean#L250) · [第 29 条 · 条件义务](条文补录401.lean#L678) · [第 30 条 · 阶段义务](条文补录501.lean#L275) · [第 31 条 · 分项禁止](条文补录301.lean#L574) · [第 32 条 · 标准规范核对](条文补录1401.lean#L390) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 35 条 · 限定方式与履行义务](条文补录13801.lean#L232) · [第 36 条 · 义务](行为规范001.lean#L1201) · [第 37 条 · 鼓励事项](条文补录1501.lean#L320) · [第 38 条 · 法律法规转致](条文补录1001.lean#L494) · [第 46 条 · 条件许可行为](条文补录901.lean#L220) · [第 47 条 · 阶段义务](条文补录501.lean#L288) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 49 条 · 施行日](条文补录001.lean#L2344) |
| [南昌市禁止燃放烟花爆竹规定](原文/南昌市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c) | 18 | [第 4 条 · 分句条件义务](条文补录601.lean#L820) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 10 条 · 义务](行为规范002.lean#L55) · [第 11 条 · 分句条件义务](条文补录601.lean#L846) · [第 12 条 · 罚款区间](条文补录001.lean#L2466) · [第 14 条 · 罚款区间](数值规则.lean#L521) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L533) |
| [南昌市科学技术投入条例](原文/南昌市科学技术投入条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 5 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 7 条 · 加强工作](条文补录1701.lean#L285) · [第 8 条 · 直接负责事项](条文补录801.lean#L446) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 11 条 · 义务](行为规范001.lean#L249) · [第 12 条 · 比例下限](条文补录101.lean#L384) · [第 14 条 · 义务](行为规范001.lean#L253) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 17 条 · 鼓励事项](条文补录1501.lean#L362) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L348) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 25 条 · 义务](行为规范001.lean#L257) · [第 26 条 · 报告报送要求](条文补录2401.lean#L63) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 周期办理](条文补录1201.lean#L520) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 35 条 · 施行日](条文补录14202.lean#L590) |
| [南昌市粉煤灰综合利用管理条例](原文/南昌市粉煤灰综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 7 条 · 义务](行为规范002.lean#L62) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 11 条 · 条件禁止](条文补录401.lean#L704) · [第 12 条 · 条件义务](条文补录401.lean#L717) · [第 13 条 · 可选行为记录](条文补录9901.lean#L88) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 17 条 · 并列义务](条文补录401.lean#L730) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 19 条 · 义务](行为规范002.lean#L66) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 21 条 · 普遍禁止](条文补录701.lean#L235) · [第 22 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 24 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 25 条 · 罚款区间](数值规则.lean#L534) · [第 26 条 · 条件许可行为](条文补录901.lean#L246) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 28 条 · 施行日](条文补录14202.lean#L604) |
| [南昌市职业教育条例](原文/南昌市职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 5 条 · 并列三项任务](条文补录1101.lean#L546) · [第 6 条 · 直接负责事项](条文补录801.lean#L461) · [第 7 条 · 义务](行为规范002.lean#L73) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 9 条 · 鼓励事项](条文补录1501.lean#L376) · [第 10 条 · 分句条件禁止](条文补录601.lean#L859) · [第 11 条 · 条件义务](条文补录401.lean#L743) · [第 12 条 · 层级履行核对](条文补录4701.lean#L283) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L637) · [第 15 条 · 鼓励事项](条文补录1501.lean#L390) · [第 16 条 · 禁止行为](条文补录001.lean#L2479) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L155) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L312) · [第 22 条 · 并列行为核对](条文补录2301.lean#L264) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 26 条 · 加强工作](条文补录1701.lean#L298) · [第 27 条 · 义务](行为规范002.lean#L77) · [第 28 条 · 义务](行为规范002.lean#L81) · [第 29 条 · 义务](行为规范002.lean#L85) · [第 30 条 · 义务](行为规范002.lean#L89) · [第 31 条 · 未满周岁](条文补录101.lean#L401) · [第 32 条 · 义务](行为规范002.lean#L93) · [第 33 条 · 普遍禁止](条文补录701.lean#L248) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 35 条 · 鼓励事项](条文补录1501.lean#L404) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 37 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 40 条 · 鼓励事项](条文补录1501.lean#L418) · [第 41 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 43 条 · 罚款区间](数值规则.lean#L554) · [第 44 条 · 责令事项核对](条文补录2601.lean#L166) · [第 45 条 · 罚款区间](条文补录001.lean#L2497) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 47 条 · 施行日](条文补录14202.lean#L621) |
| [南昌市荣誉市民条例](原文/南昌市荣誉市民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec) | 16 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接负责事项](条文补录801.lean#L476) · [第 4 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 5 条 · 阶段义务](条文补录501.lean#L301) · [第 6 条 · 数量下限](条文补录101.lean#L413) · [第 7 条 · 义务](行为规范001.lean#L264) · [第 8 条 · 分句条件义务](条文补录601.lean#L872) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 11 条 · 义务](行为规范001.lean#L268) · [第 12 条 · 列举情形之一](条文补录301.lean#L687) · [第 13 条 · 条件义务](条文补录401.lean#L756) · [第 14 条 · 组织实施主体](条文补录2201.lean#L285) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 16 条 · 施行日](条文补录14202.lean#L635) |
| [南昌市见义勇为人员奖励和保护条例](原文/南昌市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79) | 36 | [第 10 条 · 期限余量](数值规则.lean#L567) · [第 36 条 · 施行日](条文补录14202.lean#L649) |
| [南昌市轨道交通条例](原文/南昌市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L708) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 义务](行为规范002.lean#L100) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 7 条 · 鼓励事项](条文补录1501.lean#L432) · [第 8 条 · 并列两项任务](条文补录1101.lean#L559) · [第 9 条 · 义务](行为规范002.lean#L104) · [第 10 条 · 阶段义务](条文补录501.lean#L314) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 义务](行为规范002.lean#L108) · [第 13 条 · 义务](行为规范002.lean#L112) · [第 14 条 · 条件义务](条文补录401.lean#L769) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 17 条 · 规定要求核对](条文补录1401.lean#L429) · [第 18 条 · 并列义务](条文补录401.lean#L782) · [第 20 条 · 条件义务](条文补录401.lean#L795) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 24 条 · 义务](行为规范002.lean#L116) · [第 25 条 · 义务](行为规范002.lean#L120) · [第 28 条 · 义务](行为规范002.lean#L124) · [第 29 条 · 义务](行为规范002.lean#L128) · [第 30 条 · 义务](行为规范002.lean#L132) · [第 32 条 · 条件义务](条文补录401.lean#L821) · [第 33 条 · 分句条件义务](条文补录601.lean#L885) · [第 34 条 · 分项禁止](条文补录301.lean#L725) · [第 35 条 · 义务](行为规范002.lean#L136) · [第 36 条 · 并列行为核对](条文补录2301.lean#L278) · [第 37 条 · 期限余量](数值规则.lean#L580) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 40 条 · 义务](行为规范002.lean#L140) · [第 41 条 · 前一环节结束后的事项时序](条文补录11201.lean#L67) · [第 42 条 · 工作日数余量](条文补录001.lean#L2510) · [第 43 条 · 分句条件义务](条文补录601.lean#L898) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 45 条 · 禁止行为](条文补录001.lean#L2530) · [第 46 条 · 义务](行为规范002.lean#L144) · [第 47 条 · 义务](行为规范002.lean#L148) · [第 48 条 · 义务](行为规范002.lean#L152) · [第 49 条 · 条件义务](条文补录401.lean#L834) · [第 51 条 · 及时办理](条文补录1201.lean#L533) · [第 53 条 · 罚款上限](条文补录101.lean#L425) · [第 54 条 · 罚款区间](条文补录001.lean#L2548) · [第 56 条 · 罚款区间](条文补录001.lean#L2567) · [第 57 条 · 罚款区间](条文补录002.lean#L14) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 60 条 · 施行日](条文补录14202.lean#L663) |
| [南昌市青山湖保护条例](原文/南昌市青山湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 5 条 · 义务](行为规范002.lean#L159) · [第 6 条 · 义务](行为规范002.lean#L163) · [第 8 条 · 普遍禁止](条文补录701.lean#L261) · [第 20 条 · 罚款区间](数值规则.lean#L594) · [第 27 条 · 施行日](条文补录14202.lean#L677) |
| [南昌市饮用水水源保护条例](原文/南昌市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L756) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 4 条 · 并列两项任务](条文补录1101.lean#L572) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 6 条 · 直接负责事项](条文补录801.lean#L506) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 11 条 · 公示公开要求](条文补录2401.lean#L76) · [第 12 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 13 条 · 层级履行核对](条文补录4701.lean#L298) · [第 14 条 · 鼓励事项](条文补录1501.lean#L446) · [第 15 条 · 层级履行核对](条文补录4701.lean#L313) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 17 条 · 义务](行为规范002.lean#L170) · [第 18 条 · 制定编制主体](条文补录2201.lean#L298) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 20 条 · 期限余量](数值规则.lean#L612) · [第 21 条 · 协调关系核对](条文补录2701.lean#L103) · [第 22 条 · 禁止行为](条文补录002.lean#L27) · [第 23 条 · 分项禁止](条文补录301.lean#L773) · [第 24 条 · 分项禁止](条文补录301.lean#L796) · [第 25 条 · 规定要求核对](条文补录1401.lean#L442) · [第 26 条 · 办理程度核对](条文补录2501.lean#L208) · [第 27 条 · 阶段义务](条文补录501.lean#L327) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 30 条 · 义务](行为规范002.lean#L174) · [第 31 条 · 并列五项任务](条文补录1101.lean#L585) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 33 条 · 义务](行为规范002.lean#L178) · [第 34 条 · 义务](行为规范002.lean#L182) · [第 35 条 · 并列四项任务](条文补录1101.lean#L598) · [第 36 条 · 义务](行为规范002.lean#L186) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 38 条 · 条件义务](条文补录401.lean#L847) · [第 39 条 · 阶段义务](条文补录501.lean#L340) · [第 40 条 · 罚款区间](条文补录002.lean#L45) · [第 41 条 · 罚款区间](条文补录002.lean#L59) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 44 条 · 施行日](条文补录002.lean#L73) |
| [南昌经济技术开发区条例](原文/南昌经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96) | 27 | [第 4 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L275) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L279) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 24 条 · 义务](行为规范001.lean#L287) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 27 条 · 施行日](条文补录14202.lean#L694) |
| [南昌高新技术产业开发区条例](原文/南昌高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d) | 57 | [第 8 条 · 义务](行为规范001.lean#L294) · [第 10 条 · 义务](行为规范001.lean#L298) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 30 条 · 义务](行为规范001.lean#L302) · [第 33 条 · 许可条件与方式](条文补录2101.lean#L168) · [第 42 条 · 义务](行为规范001.lean#L306) · [第 45 条 · 义务](行为规范001.lean#L310) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 47 条 · 义务](行为规范001.lean#L314) · [第 51 条 · 规划方案核对](条文补录1401.lean#L455) · [第 57 条 · 施行日](条文补录14202.lean#L708) |
| [南昌市公益林保护条例](原文/南昌市公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beacd5d01) | 待核 | — |
| [南昌市城市湖泊保护条例](原文/南昌市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a1d7036ef) | 待核 | — |
| [南昌市防雷减灾条例](原文/南昌市防雷减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452ca76a310bc) | 待核 | — |
