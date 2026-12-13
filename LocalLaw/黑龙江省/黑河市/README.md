# 黑河市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 395 / 395 个可计条号，其中 386 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [黑河市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第二十八条　提交的法规草案，不符合本条例第二十七条规定的，由有关专门委员会要求起草单位在5日内补充相关资料。未按要求补充的，将该法规草案退回起草单位。

[第 28 条 · 法规草案补充材料与退回 · 查看 Lean 形式化](黑河市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规草案补充材料与退回。草案不符合第二十七条规定时，有关专门委员会要求起草单位在五日内补充，未按要求补充的退回草案 -/
def draftRequiresReturn (supplementRequested : Bool) (completionDay : Option Nat) : Bool :=
  supplementRequested &&
    match completionDay with
    | none => true
    | some elapsedDays => decide (5 < elapsedDays)

theorem lateSupplementRequiresReturn (elapsedDays : Nat) (late : 5 < elapsedDays) :
    draftRequiresReturn true (some elapsedDays) = true := by
  simp [draftRequiresReturn, late]

example : draftRequiresReturn true (some 5) = false := by decide
example : draftRequiresReturn true (some 6) = true := by decide
example : draftRequiresReturn true none = true := by decide
example : draftRequiresReturn false none = false := by decide
```

</details>

> 第七十三条　提请市人民代表大会及其常务委员会表决未获得通过或者搁置的法规案，如果提案人仍认为应当制定该地方性法规，可以按照本条例规定的程序重新提出。

[第 73 条 · 提交市人民代表大会或者其常务委员会后未获表决通过或被搁置的法规案 · 查看 Lean 形式化](黑河市人民代表大会及其常务委员会立法条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交市人民代表大会或者其常务委员会后未获表决通过或被搁置的法规案。提案人仍认为应当制定该地方性法规的，可以按照本条例规定的程序重新提出。 -/
inductive MunicipalBillDisposition where
  | failedVote
  | setAside
  | other
  deriving DecidableEq

def MayResubmitMunicipalBill (submittedToMunicipalLegislature : Prop)
    (disposition : MunicipalBillDisposition) (proposerStillSupportsEnactment
      followsPrescribedProcedure : Prop) : Prop :=
  submittedToMunicipalLegislature ∧
    (disposition = .failedVote ∨ disposition = .setAside) ∧
    proposerStillSupportsEnactment ∧ followsPrescribedProcedure

theorem resubmission_for_eligible_disposition
    (submitted proposerStillSupportsEnactment followsPrescribedProcedure : Prop)
    (disposition : MunicipalBillDisposition)
    (eligible : disposition = .failedVote ∨ disposition = .setAside) :
    MayResubmitMunicipalBill submitted disposition proposerStillSupportsEnactment
        followsPrescribedProcedure ↔
      submitted ∧ proposerStillSupportsEnactment ∧ followsPrescribedProcedure := by
  constructor
  · rintro ⟨submission, _, support, procedure⟩
    exact ⟨submission, support, procedure⟩
  · rintro ⟨submission, support, procedure⟩
    exact ⟨submission, eligible, support, procedure⟩

example : MayResubmitMunicipalBill True .failedVote True True := by
  unfold MayResubmitMunicipalBill
  decide

example : MayResubmitMunicipalBill True .setAside True True := by
  unfold MayResubmitMunicipalBill
  decide

example : ¬ MayResubmitMunicipalBill True .setAside False True := by
  unfold MayResubmitMunicipalBill
  decide

example : ¬ MayResubmitMunicipalBill True .failedVote True False := by
  unfold MayResubmitMunicipalBill
  decide

example : ¬ MayResubmitMunicipalBill True .other True True := by
  unfold MayResubmitMunicipalBill
  decide
```

</details>

### [黑河市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043)

索引公布日 2025-08-01，施行日 2025-08-01。

> 第三十三条　常务委员会办公室应当在常务委员会举行会议的七日前，将专项工作报告、调研报告及时送交常务委员会组成人员。
> 临时召集的常务委员会会议不适用前款规定。

[第 33 条 · 报告送交期限 · 查看 Lean 形式化](黑河市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告送交期限。常规常委会会议的专项工作报告和调研报告应在会议七日前送交常委会组成人员，临时召集的会议不适用此期限 -/
def reportDeliveryTimingSatisfied (speciallyConvoked : Bool) (daysBeforeMeeting : Nat) : Bool :=
  speciallyConvoked || decide (7 ≤ daysBeforeMeeting)

theorem shorterLeadTimeRequiresSpecialMeeting
    (speciallyConvoked : Bool) (daysBeforeMeeting : Nat) (tooLate : daysBeforeMeeting < 7) :
    reportDeliveryTimingSatisfied speciallyConvoked daysBeforeMeeting = speciallyConvoked := by
  simp [reportDeliveryTimingSatisfied, Nat.not_le_of_gt tooLate]

example : reportDeliveryTimingSatisfied false 7 = true := by decide
example : reportDeliveryTimingSatisfied false 6 = false := by decide
example : reportDeliveryTimingSatisfied true 6 = true := by decide
```

</details>

> 第四十四条　质询案由主任会议决定交由有关的专门委员会审议或者提请常务委员会会议审议。

[第 44 条 · 质询案审议的决定主体与审议途径 · 查看 Lean 形式化](黑河市人民代表大会常务委员会议事规则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案审议的决定主体与审议途径。主任会议决定将质询案交由有关的专门委员会审议，或者提请常务委员会会议审议。 -/
inductive InterpellationReviewRoute where
  | relevantSpecialCommittee
  | standingCommitteeSession
  | other
  deriving DecidableEq

def ValidInterpellationReview (decidedByDirectorsMeeting : Prop)
    (route : InterpellationReviewRoute) : Prop :=
  decidedByDirectorsMeeting ∧
    (route = .relevantSpecialCommittee ∨ route = .standingCommitteeSession)

theorem review_arrangement_iff (decidedByDirectorsMeeting : Prop)
    (route : InterpellationReviewRoute) :
    ValidInterpellationReview decidedByDirectorsMeeting route ↔
      (decidedByDirectorsMeeting ∧ route = .relevantSpecialCommittee) ∨
      (decidedByDirectorsMeeting ∧ route = .standingCommitteeSession) := by
  constructor
  · rintro ⟨decision, related | session⟩
    · exact Or.inl ⟨decision, related⟩
    · exact Or.inr ⟨decision, session⟩
  · rintro (⟨decision, related⟩ | ⟨decision, session⟩)
    · exact ⟨decision, Or.inl related⟩
    · exact ⟨decision, Or.inr session⟩

example : ValidInterpellationReview True .relevantSpecialCommittee := by
  unfold ValidInterpellationReview
  decide

example : ValidInterpellationReview True .standingCommitteeSession := by
  unfold ValidInterpellationReview
  decide

example : ¬ ValidInterpellationReview False .standingCommitteeSession := by
  unfold ValidInterpellationReview
  decide

example : ¬ ValidInterpellationReview True .other := by
  unfold ValidInterpellationReview
  decide
```

</details>

### [黑河市反餐饮浪费条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f)

索引公布日 2022-11-11，施行日 2022-11-11。

> 第二十五条　违反本条例规定，机关、事业单位、人民团体、国有企业及其工作人员公务接待、会议、培训、出差等公务活动用餐中未执行标准，造成餐饮浪费的，由有权机关对相关责任人员依法追究责任。

[第 25 条 · 公务活动用餐责任 · 查看 Lean 形式化](黑河市反餐饮浪费条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务活动用餐责任。在列明的主体公务活动用餐中，未执行标准并造成浪费时，有权机关依法追究相关责任人员责任 -/
def OfficialMealAccountabilityTrigger (coveredOfficialMeal failedStandards causedWaste : Bool) : Prop :=
  coveredOfficialMeal = true ∧ failedStandards = true ∧ causedWaste = true

theorem standardsComplianceOrNoWastePrecludesArticle25Trigger
    (meal failedStandards causedWaste : Bool)
    (missingCondition : failedStandards = false ∨ causedWaste = false) :
    ¬ OfficialMealAccountabilityTrigger meal failedStandards causedWaste := by
  rintro ⟨_, failed, waste⟩
  rcases missingCondition with standardsOk | noWaste
  · simp [standardsOk] at failed
  · simp [noWaste] at waste

example : OfficialMealAccountabilityTrigger true true true := by
  unfold OfficialMealAccountabilityTrigger
  decide

example : ¬ OfficialMealAccountabilityTrigger true true false := by
  unfold OfficialMealAccountabilityTrigger
  decide
```

</details>

### [黑河市城市供热用热办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第十四条　有供热设施的阁楼、地下室、半地下室、地下车库，顶板下表面与地面的净高在一点二米（不含一点二米）以下的，不计算供热面积；净高在一点二米以上，二点一米（不含二点一米）以下的，按照供热面积的二分之一计算；净高在二点一米以上的，全部计入供热面积。

[第 14 条 · 装有供热设施的指定空间供热面积 · 查看 Lean 形式化](黑河市城市供热用热办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装有供热设施的指定空间供热面积。对有供热设施的阁楼、地下室、半地下室和地下车库，按净高划分不计、半计与全计三个档次 -/
inductive HeatingAreaShare where
  | none
  | half
  | full
  deriving DecidableEq

-- 净高以毫米为单位。
def heatingAreaShare (heightMillimeters : Nat) : HeatingAreaShare :=
  if heightMillimeters < 1200 then .none
  else if heightMillimeters < 2100 then .half
  else .full

theorem fullAreaAtOrAboveUpperHeight (heightMillimeters : Nat)
    (reachesUpperHeight : 2100 ≤ heightMillimeters) :
    heatingAreaShare heightMillimeters = .full := by
  have reachesLowerHeight : 1200 ≤ heightMillimeters :=
    Nat.le_trans (by decide) reachesUpperHeight
  simp [heatingAreaShare, Nat.not_lt_of_ge reachesLowerHeight, Nat.not_lt_of_ge reachesUpperHeight]

example : heatingAreaShare 1199 = .none := by decide
example : heatingAreaShare 1200 = .half := by decide
example : heatingAreaShare 2099 = .half := by decide
example : heatingAreaShare 2100 = .full := by decide
```

</details>

### [黑河市寒区试车产业服务条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第十七条　因恶劣天气影响交通安全需要封闭道路的，公安机关交通管理部门、住房和城乡建设部门应当积极采取措施，为试验车辆进出试车场地提供保障和便利。

[第 17 条 · 恶劣天气下试车通行保障 · 查看 Lean 形式化](黑河市寒区试车产业服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恶劣天气下试车通行保障。因恶劣天气影响交通安全而需要封闭道路时，交管和住建部门均须采取措施保障试验车辆进出试车场地 -/
def TrialAccessCompliant (weatherRequiresClosure trafficPoliceActs housingDepartmentActs : Bool) : Prop :=
  weatherRequiresClosure = true → trafficPoliceActs = true ∧ housingDepartmentActs = true

theorem weatherClosureRequiresBothDepartments (police housing : Bool)
    (compliant : TrialAccessCompliant true police housing) :
    police = true ∧ housing = true :=
  compliant rfl

example : TrialAccessCompliant true true true := by
  unfold TrialAccessCompliant
  decide

example : ¬ TrialAccessCompliant true true false := by
  unfold TrialAccessCompliant
  decide
```

</details>

### [黑河市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad)

索引公布日 2017-10-17，施行日 2018-01-01。

> 第二十六条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散体、流体物料的车辆，应当采取密闭措施，按照规定的路线、时间行驶，运输过程中不得遗撒、泄漏污染道路，不得沿途倾倒。

[第 26 条 · 散体与流体物料运输 · 查看 Lean 形式化](黑河市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散体与流体物料运输。运输车辆须密闭并按规定路线、时间行驶，避免遗撒、泄漏污染道路和沿途倾倒 -/
def MaterialTransportCompliant (coveredCargo sealed prescribedRoute prescribedTime
    spillOrLeakPollutesRoad dumpsEnRoute : Bool) : Prop :=
  coveredCargo = true →
    sealed = true ∧ prescribedRoute = true ∧ prescribedTime = true ∧
      spillOrLeakPollutesRoad = false ∧ dumpsEnRoute = false

theorem coveredTransportRequiresSealingRouteAndTime (sealed route time pollution dumping : Bool)
    (compliant : MaterialTransportCompliant true sealed route time pollution dumping) :
    sealed = true ∧ route = true ∧ time = true := by
  obtain ⟨sealedOk, routeOk, timeOk, _, _⟩ := compliant rfl
  exact ⟨sealedOk, routeOk, timeOk⟩

example : MaterialTransportCompliant true true true true false false := by
  unfold MaterialTransportCompliant
  decide

example : ¬ MaterialTransportCompliant true true true false false false := by
  unfold MaterialTransportCompliant
  decide
```

</details>

> 第五十四条　居民装饰装修房屋产生的垃圾，应当袋装收集，按照居民委员会或者物业服务单位指定的地点堆放，由居民或者其委托的居民委员会、物业服务单位在七日内清运到市容环境卫生主管部门指定的消纳场所。

[第 54 条 · 居民装修垃圾收集及清运 · 查看 Lean 形式化](黑河市市容和环境卫生管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民装修垃圾收集及清运。居民装修垃圾须袋装并堆放在居委会或物业指定地点，居民或其委托的居委会、物业须在七日内清运至主管部门指定消纳场所 -/
def RenovationWasteCompliant (bagged designatedPile authorizedHauler designatedFacility : Bool)
    (elapsedDays : Nat) : Prop :=
  bagged = true ∧ designatedPile = true ∧ authorizedHauler = true ∧
    designatedFacility = true ∧ elapsedDays ≤ 7

theorem lateRenovationWasteRemovalFails (bagged pile hauler facility : Bool) (days : Nat)
    (late : 7 < days) : ¬ RenovationWasteCompliant bagged pile hauler facility days := by
  intro compliant
  exact (Nat.not_le_of_lt late) compliant.2.2.2.2

example : RenovationWasteCompliant true true true true 7 := by
  unfold RenovationWasteCompliant
  decide

example : ¬ RenovationWasteCompliant true true true true 8 := by
  unfold RenovationWasteCompliant
  decide
```

</details>

### [黑河市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb)

索引公布日 2020-08-25，施行日 2020-10-01。

> 第三十一条　市、县（市、区）精神文明建设指导委员会办公室应当会同有关部门以及新闻媒体设立不文明行为曝光平台，对社会反响强烈、群众反映集中的不文明行为，对拒不执行行政处罚决定、社会影响恶劣的不文明行为，依法予以曝光。

[第 31 条 · 不文明行为依法曝光的情形 · 查看 Lean 形式化](黑河市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为依法曝光的情形。分别以社会反响强烈且群众反映集中，或拒不执行行政处罚决定且社会影响恶劣，作为对不文明行为依法曝光的情形 -/
def meetsListedExposureCriteria
    (strongPublicReaction concentratedPublicReports refusesAdministrativePenalty severePublicImpact : Bool) :
    Bool :=
  (strongPublicReaction && concentratedPublicReports) ||
    (refusesAdministrativePenalty && severePublicImpact)

theorem exposureWithoutConcentratedPublicReports
    (strongPublicReaction refusesAdministrativePenalty severePublicImpact : Bool) :
    meetsListedExposureCriteria strongPublicReaction false refusesAdministrativePenalty
      severePublicImpact = (refusesAdministrativePenalty && severePublicImpact) := by
  simp [meetsListedExposureCriteria]

example : meetsListedExposureCriteria true true false false = true := by decide
example : meetsListedExposureCriteria false false true true = true := by decide
example : meetsListedExposureCriteria true false true false = false := by decide
```

</details>

### [黑河市网格化管理服务条例](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda)

索引公布日 2023-05-09，施行日 2023-06-01。

> 第十四条　网格管理服务工作主要包括下列事项：
> （一）宣传党的方针政策、法律法规以及居民公约、村规民约，弘扬社会主义核心价值观，倡导社会文明风尚；
> （二）采集、录入网格内人、地、物、事、组织等基础数据、动态信息；
> （三）通过走访巡查等方式，了解收集社情民意，反映群众诉求；
> （四）排查、上报网格内各类矛盾纠纷，并协助有关部门和组织做好矛盾预防和化解工作；
> （五）配合有关部门做好网格内社会治安防控、公共安全隐患排查，协助开展反间谍、反邪教等安全防范，协助开展公共卫生、自然灾害等突发事件预防处置；
> （六）排查走访网格内弱势群体和特殊人群，并协同有关部门和组织开展心理疏导、救助和帮扶；
> （七）为网格内居(村)民提供劳动就业、社会保险、社会救助、社会福利、卫生健康等事项的咨询、引导等服务；
> （八）通过网格管理服务信息系统数据，分析研判本辖区社会治理态势，为党委政府决策提供参考；
> （九）协助开展网格内民族团结进步、平安建设和文明实践创建等活动；
> （十）其他管理服务事项。

[第 14 条 · 网格管理服务的普通行政事项 · 查看 Lean 形式化](黑河市网格化管理服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格管理服务的普通行政事项。列举宣传倡导、基础信息维护、反映民意、纠纷协调、救助帮扶、就业社保等咨询、治理决策参考、民族团结和文明实践协助。按事项内容分类，保留其他管理服务事项的开放性 -/
inductive GridServiceActivity where
  | publicizePoliciesLawsAndCommunityRules
  | maintainGridBasicAndDynamicInformation
  | gatherCommunityViews
  | relayResidentsRequests
  | reportDisputes
  | assistDisputeResolution
  | coordinateReliefAndSupport
  | adviseOnEmploymentSocialInsuranceReliefOrWelfare
  | analyzeGovernanceForDecisionSupport
  | assistEthnicUnityOrCivilPractice
  | otherGridManagementOrService
  | independentlyIssuePlanningPermit
  deriving DecidableEq

def gridServiceArticle14Item : GridServiceActivity → Option Nat
  | .publicizePoliciesLawsAndCommunityRules => some 1
  | .maintainGridBasicAndDynamicInformation => some 2
  | .gatherCommunityViews | .relayResidentsRequests => some 3
  | .reportDisputes | .assistDisputeResolution => some 4
  | .coordinateReliefAndSupport => some 6
  | .adviseOnEmploymentSocialInsuranceReliefOrWelfare => some 7
  | .analyzeGovernanceForDecisionSupport => some 8
  | .assistEthnicUnityOrCivilPractice => some 9
  | .otherGridManagementOrService => some 10
  | .independentlyIssuePlanningPermit => none

theorem publicFeedbackAndDisputeReportingHaveDistinctItems :
    gridServiceArticle14Item .relayResidentsRequests = some 3 ∧
    gridServiceArticle14Item .reportDisputes = some 4 ∧
    gridServiceArticle14Item .relayResidentsRequests ≠
      gridServiceArticle14Item .reportDisputes := by
  decide

example : gridServiceArticle14Item .adviseOnEmploymentSocialInsuranceReliefOrWelfare =
    some 7 := by
  rfl

example : gridServiceArticle14Item .independentlyIssuePlanningPermit ≠ some 10 := by
  decide
```

</details>

> 第三十四条　本条例自2023年6月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230601 day

theorem boundary : ¬ started 20230531 ∧ started 20230601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [黑河市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第二十一条　市人民政府、以地表水为单一水源供水的县（市）人民政府，应当建设应急水源或者备用水源，有条件的地区可以开展区域联网供水，保障公众饮用水应急供应。

[第 21 条 · 应急或备用水源建设 · 查看 Lean 形式化](黑河市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急或备用水源建设。市政府均承担建设义务，县（市）政府在地表水是单一供水水源时承担该义务 -/
def SourceConstructionCompliant (isCityGovernment isCountyOrCountyCity surfaceWaterOnly
    buildsEmergencySource buildsBackupSource : Bool) : Prop :=
  (isCityGovernment = true ∨ (isCountyOrCountyCity = true ∧ surfaceWaterOnly = true)) →
    buildsEmergencySource = true ∨ buildsBackupSource = true

theorem countyRequiresEmergencyOrBackupSource (emergency backup : Bool)
    (compliant : SourceConstructionCompliant false true true emergency backup) :
    emergency = true ∨ backup = true :=
  compliant (Or.inr ⟨rfl, rfl⟩)

example : SourceConstructionCompliant false true true false true := by
  unfold SourceConstructionCompliant
  decide

example : ¬ SourceConstructionCompliant false true true false false := by
  unfold SourceConstructionCompliant
  decide

example : SourceConstructionCompliant false true false false false := by
  unfold SourceConstructionCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黑河市人民代表大会及其常务委员会立法条例](原文/黑河市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 8 条 · 明示预算列入核对](条文补录14202.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 可选决策程序](条文补录3101.lean#L12) · [第 14 条 · 主体权利行使](条文补录901.lean#L25) · [第 15 条 · 直接负责事项](条文补录801.lean#L11) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 办理程度核对](条文补录2501.lean#L13) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 及时办理](条文补录1201.lean#L13) · [第 22 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [28](黑河市人民代表大会及其常务委员会立法条例.lean#L11) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 32 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 派员职责核对](条文补录2801.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 38 条 · 过半数](条文补录101.lean#L13) · [第 39 条 · 决定审批主体](条文补录2201.lean#L12) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 41 条 · 决定审批主体](条文补录2201.lean#L25) · [第 42 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 43 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 46 条 · 可选行为记录](条文补录9901.lean#L12) · [第 47 条 · 主体许可行为](条文补录901.lean#L38) · [第 48 条 · 派员职责核对](条文补录2801.lean#L26) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 50 条 · 条件许可行为](条文补录901.lean#L51) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 52 条 · 数量下限](条文补录101.lean#L27) · [第 53 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 54 条 · 过半数](条文补录101.lean#L39) · [第 55 条 · 可选决策程序](条文补录3101.lean#L68) · [第 56 条 · 可选办理方式](条文补录3101.lean#L82) · [第 57 条 · 可选决策程序](条文补录3101.lean#L96) · [第 58 条 · 日数余量](条文补录001.lean#L14) · [第 59 条 · 公告发布主体](条文补录2201.lean#L38) · [第 60 条 · 义务](行为规范001.lean#L16) · [第 61 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 63 条 · 条件许可行为](条文补录901.lean#L64) · [第 64 条 · 办理管理主体](条文补录2201.lean#L51) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 66 条 · 工作日数余量](条文补录001.lean#L29) · [第 67 条 · 期限余量](数值规则.lean#L11) · [第 68 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 69 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 70 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 71 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 72 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [73](黑河市人民代表大会及其常务委员会立法条例.lean#L41) · [第 74 条 · 条件义务](条文补录401.lean#L54) · [第 75 条 · 条件义务](条文补录401.lean#L67) · [第 76 条 · 主体许可行为](条文补录901.lean#L77) · [第 77 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 78 条 · 数量下限](条文补录101.lean#L52) · [第 79 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 80 条 · 何时开始施行](条文补录14203.lean#L14) |
| [黑河市人民代表大会常务委员会议事规则](原文/黑河市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L26) · [第 6 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 7 条 · 过半数](条文补录101.lean#L63) · [第 8 条 · 决定审批主体](条文补录2201.lean#L64) · [第 9 条 · 可选行为记录](条文补录9901.lean#L31) · [第 10 条 · 及时办理](条文补录1201.lean#L26) · [第 11 条 · 可选决策程序](条文补录3101.lean#L124) · [第 12 条 · 条件许可行为](条文补录901.lean#L90) · [第 13 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 20 条 · 可选办理方式](条文补录3101.lean#L138) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 22 条 · 期间授权分支核对](条文补录3701.lean#L40) · [第 23 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 25 条 · 可选行为记录](条文补录9901.lean#L50) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 暂缓表决记录](条文补录9901.lean#L69) · [第 28 条 · 主体许可行为](条文补录901.lean#L103) · [第 29 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 31 条 · 分句条件义务](条文补录601.lean#L40) · [第 32 条 · 期限余量](数值规则.lean#L25) · [33](黑河市人民代表大会常务委员会议事规则.lean#L11) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 36 条 · 日数余量](条文补录001.lean#L42) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 40 条 · 条件义务](条文补录401.lean#L93) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 42 条 · 可选行为记录](条文补录9901.lean#L88) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L51) · [44](黑河市人民代表大会常务委员会议事规则.lean#L39) · [第 45 条 · 条件义务](条文补录401.lean#L106) · [第 46 条 · 说明与告知内容核对](条文补录3001.lean#L64) · [第 47 条 · 报告报送要求](条文补录2401.lean#L11) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 50 条 · 过半数](条文补录101.lean#L77) · [第 51 条 · 可选行为记录](条文补录9901.lean#L107) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 54 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 55 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 56 条 · 法律法规转致](条文补录1001.lean#L13) · [第 57 条 · 何时开始施行](条文补录14203.lean#L31) |
| [黑河市反餐饮浪费条例](原文/黑河市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 13 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 15 条 · 加强工作](条文补录1701.lean#L25) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L27) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 鼓励事项](条文补录1501.lean#L26) · [第 23 条 · 并列义务](条文补录401.lean#L132) · [第 24 条 · 责任转致核对](条文补录3301.lean#L12) · [25](黑河市反餐饮浪费条例.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L57) · [第 27 条 · 罚款区间](数值规则.lean#L38) · [第 28 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 何时开始施行](条文补录14203.lean#L48) |
| [黑河市城市供热用热办法](原文/黑河市城市供热用热办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 可选决策程序](条文补录3101.lean#L194) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 符合要求核对](条文补录3801.lean#L12) · [第 7 条 · 条件禁止](条文补录401.lean#L145) · [第 8 条 · 条件义务](条文补录401.lean#L158) · [第 9 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 10 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 触发事实下的可选路径记录](条文补录14204.lean#L13) · [14](黑河市城市供热用热办法.lean#L11) · [第 15 条 · 数量下限](条文补录101.lean#L91) · [第 16 条 · 条件义务](条文补录401.lean#L184) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 义务](行为规范001.lean#L38) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 义务](行为规范001.lean#L42) · [第 21 条 · 罚款区间](数值规则.lean#L51) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 可选行为记录](条文补录9901.lean#L126) · [第 24 条 · 何时开始施行](条文补录14203.lean#L65) |
| [黑河市寒区试车产业服务条例](原文/黑河市寒区试车产业服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 11 条 · 规划方案核对](条文补录1401.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L53) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [17](黑河市寒区试车产业服务条例.lean#L11) · [第 18 条 · 并列义务](条文补录401.lean#L223) · [第 19 条 · 义务](行为规范001.lean#L57) · [第 20 条 · 公示公开要求](条文补录2401.lean#L24) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L61) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 禁止](行为规范001.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L69) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 条件义务](条文补录401.lean#L236) · [第 28 条 · 并列两项任务](条文补录1101.lean#L26) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 任一情形](条文补录001.lean#L73) · [第 31 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 33 条 · 何时开始施行](条文补录14203.lean#L82) |
| [黑河市市容和环境卫生管理条例](原文/黑河市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 并列三项任务](条文补录1101.lean#L39) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L77) · [第 10 条 · 条件权利行使](条文补录901.lean#L116) · [第 11 条 · 义务](行为规范001.lean#L76) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 必经手续要求](条文补录3501.lean#L13) · [第 14 条 · 禁止](行为规范001.lean#L80) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L262) · [第 18 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 禁止](行为规范001.lean#L84) · [第 20 条 · 禁止](行为规范001.lean#L88) · [第 21 条 · 禁止](行为规范001.lean#L92) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 义务与禁止](条文补录601.lean#L66) · [26](黑河市市容和环境卫生管理条例.lean#L11) · [第 27 条 · 并列义务](条文补录401.lean#L288) · [第 28 条 · 分句条件义务](条文补录601.lean#L79) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 期限余量](数值规则.lean#L66) · [第 31 条 · 必经手续要求](条文补录3501.lean#L27) · [第 32 条 · 义务](行为规范001.lean#L96) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 35 条 · 分项义务](条文补录301.lean#L68) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 37 条 · 条件禁止](条文补录401.lean#L314) · [第 38 条 · 及时办理](条文补录1201.lean#L52) · [第 39 条 · 标准规范核对](条文补录1401.lean#L39) · [第 40 条 · 条件义务](条文补录401.lean#L327) · [第 41 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 44 条 · 层级履行核对](条文补录4701.lean#L28) · [第 45 条 · 引导职责核对](条文补录2801.lean#L65) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 47 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 48 条 · 禁止行为](条文补录001.lean#L91) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 50 条 · 层级履行核对](条文补录4701.lean#L43) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 53 条 · 擅自行为限制](条文补录1301.lean#L130) · [54](黑河市市容和环境卫生管理条例.lean#L36) · [第 55 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 57 条 · 义务](行为规范001.lean#L100) · [第 58 条 · 罚款区间](条文补录001.lean#L114) · [第 59 条 · 罚款区间](条文补录001.lean#L127) · [第 60 条 · 罚款区间](条文补录001.lean#L144) · [第 61 条 · 罚款区间](条文补录001.lean#L161) · [第 62 条 · 罚款区间](条文补录001.lean#L182) · [第 63 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 64 条 · 义务](行为规范001.lean#L104) · [第 65 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 66 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 67 条 · 何时开始施行](条文补录001.lean#L196) |
| [黑河市文明行为促进条例](原文/黑河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 义务](行为规范001.lean#L115) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L123) · [第 12 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L127) · [第 21 条 · 义务](行为规范001.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L135) · [第 23 条 · 义务](行为规范001.lean#L139) · [第 24 条 · 数量上限](条文补录101.lean#L105) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 26 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 28 条 · 并列三项任务](条文补录1101.lean#L52) · [第 29 条 · 并列三项任务](条文补录1101.lean#L65) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L78) · [31](黑河市文明行为促进条例.lean#L11) · [第 32 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L92) · [第 34 条 · 社会公开](条文补录1201.lean#L78) · [第 35 条 · 罚款区间](数值规则.lean#L80) · [第 36 条 · 法律法规转致](条文补录1001.lean#L26) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 40 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 41 条 · 何时开始施行](条文补录001.lean#L209) |
| [黑河市网格化管理服务条例](原文/黑河市网格化管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L106) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L78) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 8 条 · 登记备案要求](条文补录2401.lean#L37) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 义务](行为规范001.lean#L146) · [第 13 条 · 制定编制主体](条文补录2201.lean#L90) · [14](黑河市网格化管理服务条例.lean#L11) · [第 15 条 · 会同办理](条文补录1201.lean#L91) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 18 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L150) · [第 20 条 · 促进职责核对](条文补录2801.lean#L91) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 23 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 24 条 · 并列三项任务](条文补录1101.lean#L91) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [34](施行日期.lean#L1) |
| [黑河市饮用水水源保护条例](原文/黑河市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 组织职责核对](条文补录2801.lean#L130) · [第 6 条 · 并列三项任务](条文补录1101.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L157) · [第 8 条 · 及时办理](条文补录1201.lean#L104) · [第 9 条 · 明确事项核对](条文补录3001.lean#L77) · [第 10 条 · 标准规范核对](条文补录1401.lean#L52) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 禁止行为](条文补录001.lean#L222) · [第 13 条 · 禁止行为](条文补录001.lean#L242) · [第 14 条 · 禁止行为](条文补录001.lean#L265) · [第 15 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L54) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L129) · [21](黑河市饮用水水源保护条例.lean#L11) · [第 22 条 · 立即办理](条文补录1201.lean#L117) · [第 23 条 · 罚款区间](数值规则.lean#L103) · [第 24 条 · 罚款区间](条文补录001.lean#L282) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 28 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 29 条 · 何时开始施行](条文补录14203.lean#L96) |
