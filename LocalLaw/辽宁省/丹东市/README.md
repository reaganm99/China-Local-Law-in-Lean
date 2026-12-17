# 丹东市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 637 / 637 个可计条号，其中 624 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [丹东市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16)

索引公布日 2024-08-12，施行日 2024-08-12。

> 第二十七条　常务委员会决定提请市人民代表大会审议的地方性法规案，一般在会议举行的二十日前将法规草案及有关资料发给市人民代表大会代表，并可以适时组织代表研读讨论，征求代表的意见。

[第 27 条 · 提请审议条款的通常送达程序 · 查看 Lean 形式化](丹东市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请审议条款的通常送达程序。草案和有关资料通常应在会议二十日前发给代表 -/
def ordinaryDispatch (daysBefore : Nat) (draft materials : Bool) : Bool :=
  decide (20 ≤ daysBefore) && draft && materials

theorem ordinaryDispatchRequiresTwentyDays (days : Nat) (draft materials : Bool)
    (h : ordinaryDispatch days draft materials = true) : 20 ≤ days := by
  simp [ordinaryDispatch, Bool.and_eq_true] at h
  exact h.1.1

example : ordinaryDispatch 20 true true = true := by decide
example : ordinaryDispatch 19 true true = false := by decide
example : ordinaryDispatch 20 true false = false := by decide
```

</details>

> 第六十二条　列入常务委员会会议议程的地方性法规解释草案，由法制委员会在全体会议上作地方性法规解释的说明，由分组会议对地方性法规解释草案进行审议。

[第 62 条 · 法规解释草案议程和审议 · 查看 Lean 形式化](丹东市人民代表大会及其常务委员会立法条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释草案议程和审议。列入常委会议程时，法制委员会在全体会议作说明，分组会议审议。 -/
def interpretationProcedure (onStandingCommitteeAgenda legalCommitteeExplainsAtPlenary
    groupMeetingsDeliberate : Bool) : Bool :=
  !onStandingCommitteeAgenda || (legalCommitteeExplainsAtPlenary && groupMeetingsDeliberate)
theorem interpretationProcedureIff (legalCommitteeExplainsAtPlenary groupMeetingsDeliberate : Bool) :
    interpretationProcedure true legalCommitteeExplainsAtPlenary groupMeetingsDeliberate = true ↔
    legalCommitteeExplainsAtPlenary = true ∧ groupMeetingsDeliberate = true := by
  simp [interpretationProcedure, Bool.and_eq_true]
example : interpretationProcedure true true true = true := by decide
example : interpretationProcedure true false true = false := by decide
```

</details>

> 第六十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 69 条 · 表决未通过后的重新提出与审议机关 · 查看 Lean 形式化](丹东市人民代表大会及其常务委员会立法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过后的重新提出与审议机关。提案人认为必须制定且依程序重提时可重提，代表大会未通过的案须提请代表大会审议决定 -/
inductive PriorVote where
  | assemblyRejected | committeeRejected | other
  deriving DecidableEq

inductive ReintroductionRoute where
  | submitToAssembly | agendaDecision
  deriving DecidableEq

def reintroductionRoute (vote : PriorVote) (necessary procedureFollowed : Bool) :
    Option ReintroductionRoute :=
  if necessary && procedureFollowed then
    match vote with
    | .assemblyRejected => some .submitToAssembly
    | .committeeRejected => some .agendaDecision
    | .other => none
  else none

theorem assemblyReintroductionRoute (necessary procedureFollowed : Bool)
    (h : (necessary && procedureFollowed) = true) :
    reintroductionRoute .assemblyRejected necessary procedureFollowed = some .submitToAssembly := by
  simpa [reintroductionRoute, Bool.and_eq_true] using h

example : reintroductionRoute .committeeRejected true true = some .agendaDecision := by decide
example : reintroductionRoute .assemblyRejected true false = none := by decide
```

</details>

### [丹东市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第四十四条　候选人的提名应当以书面形式提出，提名人应当如实介绍所提名的候选人的情况，并对代表提出的问题作必要的说明。

[第 44 条 · 候选人提名形式及提名人说明义务 · 查看 Lean 形式化](丹东市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选人提名形式及提名人说明义务。须书面提名、如实介绍，并就需要说明的代表提问作必要说明 -/
def nominationProcedure (written truthful questionsNeedExplanation explained : Bool) : Bool :=
  written && truthful && (!questionsNeedExplanation || explained)

theorem questionsRequireExplanation (written truthful explained : Bool)
    (h : nominationProcedure written truthful true explained = true) : explained = true := by
  simp [nominationProcedure, Bool.and_eq_true] at h
  exact h.2

example : nominationProcedure true true false false = true := by decide
example : nominationProcedure true true true false = false := by decide
```

</details>

> 第四十八条　市人民代表大会选举的具体办法，由主席团提出，交由各代表团讨论，大会全体会议通过。

[第 48 条 · 大会选举具体办法的办理步骤 · 查看 Lean 形式化](丹东市人民代表大会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会选举具体办法的办理步骤。主席团提出后交各代表团讨论，再由大会全体会议通过 -/
def electionMethodProcedure (proposalStep discussionStep adoptionStep : Nat) : Bool :=
  decide (proposalStep < discussionStep ∧ discussionStep < adoptionStep)

theorem discussionPrecedesAdoption (proposal discussion adoption : Nat)
    (h : electionMethodProcedure proposal discussion adoption = true) :
    discussion < adoption := by
  simp [electionMethodProcedure] at h
  exact h.2

example : electionMethodProcedure 1 2 3 = true := by decide
example : electionMethodProcedure 1 3 2 = false := by decide
```

</details>

> 第六十六条　市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，本市选举的省人民代表大会的代表，通过的市人民代表大会专门委员会组成人员，以市人民代表大会公告予以公布。

[第 66 条 · 选举或通过结果公布 · 查看 Lean 形式化](丹东市人民代表大会议事规则.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举或通过结果公布。本条所列经市人大选举产生的人员，以及通过的专委会组成人员均以市人大公告公布。 -/
inductive CongressResult where
  | standingCommitteeChair | standingCommitteeViceChair | standingCommitteeSecretaryGeneral
  | standingCommitteeMember | mayor | deputyMayor | supervisoryCommissionDirector
  | intermediateCourtPresident | chiefProcurator | provincialDeputy | specialistCommitteeMember | other
def cityCongressAnnouncementRequired (result : CongressResult) (elected approved : Bool) : Bool :=
  match result with
  | .specialistCommitteeMember => approved
  | .other => false
  | _ => elected

theorem specialCommitteeAnnouncementIff (elected approved : Bool) :
    cityCongressAnnouncementRequired .specialistCommitteeMember elected approved = true ↔ approved = true := by rfl
example : cityCongressAnnouncementRequired .provincialDeputy true false = true := by decide
example : cityCongressAnnouncementRequired .chiefProcurator false true = false := by decide
```

</details>

### [丹东市养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c)

索引公布日 2025-04-14，施行日 2025-06-01。

> 第二十八条　政府投资设立的养老机构应当坚持公益属性，充分发挥兜底保障作用，优先为经济困难的失能、高龄、计划生育特殊家庭等老年人提供无偿或者低收费托养服务，剩余床位可以向社会开放，收益用于支持兜底保障对象的养老服务。

[第 28 条 · 向社会开放的床位 · 查看 Lean 形式化](丹东市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向社会开放的床位。政府投资设立的养老机构可以向社会开放剩余床位 -/
def publicOpeningUnderArt28 (governmentEstablished : Bool) (spareBeds : Nat) : Bool :=
  governmentEstablished && decide (0 < spareBeds)

theorem noOpeningWithoutSpareBeds (governmentEstablished : Bool) :
    publicOpeningUnderArt28 governmentEstablished 0 = false := by
  simp [publicOpeningUnderArt28]

example : publicOpeningUnderArt28 true 1 = true := by decide
example : publicOpeningUnderArt28 true 0 = false := by decide
example : publicOpeningUnderArt28 false 2 = false := by decide
```

</details>

> 第五十六条　高等学校和职业技术学校（含技工院校）毕业生，进入养老服务机构从事养老服务工作的，达到一定年限，按照有关规定给予入职补助。

[第 56 条 · 入职补助的明示条件 · 查看 Lean 形式化](丹东市养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入职补助的明示条件。按规定确认毕业院校类型、实际养老服务工作和年限，并保留有关规定的适用条件 -/
def meetsEntrySubsidyConditions (higherSchool vocationalSchool worksInElderCare
    meetsApplicableRules : Bool) (tenure requiredTenure : Nat) : Bool :=
  (higherSchool || vocationalSchool) && worksInElderCare &&
    decide (requiredTenure ≤ tenure) && meetsApplicableRules

theorem noSubsidyBeforeRequiredTenure (higherSchool vocationalSchool worksInElderCare
    meetsApplicableRules : Bool) (tenure requiredTenure : Nat)
    (h : tenure < requiredTenure) :
    meetsEntrySubsidyConditions higherSchool vocationalSchool worksInElderCare
      meetsApplicableRules tenure requiredTenure = false := by
  simp [meetsEntrySubsidyConditions, Nat.not_le.mpr h]

example : meetsEntrySubsidyConditions false true true true 3 3 = true := by decide
example : meetsEntrySubsidyConditions true false true true 2 3 = false := by decide
example : meetsEntrySubsidyConditions true false false true 4 3 = false := by decide
```

</details>

> 第六十条　养老机构内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评定等方面，执行与医疗机构同类专业技术人员相同的政策。

[第 60 条 · 内设医疗机构专业人员政策 · 查看 Lean 形式化](丹东市养老服务条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内设医疗机构专业人员政策。养老机构内设医疗机构的卫生专业技术人员按医疗机构同类人员政策执行。 -/
inductive ProfessionalPolicyMatter where
  | practiceQualification | registrationAssessment | positionEvaluation | similarProfessionalMatter | unrelated
  deriving DecidableEq
def eldercareSameProfessionalPolicy (embeddedMedicalUnit healthProfessional : Bool)
    (matter : ProfessionalPolicyMatter) : Bool :=
  embeddedMedicalUnit && healthProfessional && (matter != .unrelated)
theorem eldercareSameProfessionalPolicyIff (embeddedMedicalUnit healthProfessional : Bool) :
    eldercareSameProfessionalPolicy embeddedMedicalUnit healthProfessional .registrationAssessment = true ↔
    embeddedMedicalUnit = true ∧ healthProfessional = true := by
  simp [eldercareSameProfessionalPolicy, Bool.and_eq_true]
example : eldercareSameProfessionalPolicy true true .practiceQualification = true := by decide
example : eldercareSameProfessionalPolicy true false .positionEvaluation = false := by decide
```

</details>

### [丹东市农村垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8)

索引公布日 2020-04-20，施行日 2020-05-01。

> 第十二条　人口稀少、居住分散或者地处偏远的乡（镇）、村，经所在地县（市）区人民政府批准，可以根据实际情况，合理确定农村垃圾的收集、运输和处置方式。

[第 12 条 · 偏远或人口分布条件下的收运处置方式 · 查看 Lean 形式化](丹东市农村垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 偏远或人口分布条件下的收运处置方式。三项地域事实具备其一且获得所在地县级人民政府批准时适用 -/
def mayDetermineLocalWasteArrangement
    (sparse scattered remote countyApproved : Bool) : Bool :=
  (sparse || scattered || remote) && countyApproved

theorem noLocalWasteArrangementWithoutApproval (sparse scattered remote : Bool) :
    mayDetermineLocalWasteArrangement sparse scattered remote false = false := by
  simp [mayDetermineLocalWasteArrangement]

example : mayDetermineLocalWasteArrangement false false true true = true := by decide
example : mayDetermineLocalWasteArrangement true true true false = false := by decide
example : mayDetermineLocalWasteArrangement false false false true = false := by decide
```

</details>

> 第十四条　实行农村垃圾清扫、投放责任人制度。
> 责任人的确定适用以下规定：
> （一）村民的宅基地、承包地、自留地、林地及其他由村民个人经营使用的土地，该村民为责任人；
> （二）行政村（社区）范围内的道路、沟塘等公共区域，村（居）民委员会为责任人；
> （三）集镇、农贸市场，管理单位为责任人；
> （四）旅游、餐饮、娱乐等经营场所，经营单位为责任人；
> （五）公园、广场、公共绿地等公共场所，管理单位为责任人；
> （六）机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人；
> （七）施工现场，施工单位为责任人。
> 不能确定责任人的，由所在地乡（镇）人民政府、街道办事处确定。

[第 14 条 · 清扫投放责任人认定 · 查看 Lean 形式化](丹东市农村垃圾管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清扫投放责任人认定。能确定时按场所类别登记责任人角色，无法确定时交所在地乡镇政府或街道办事处确定 -/
inductive WasteSite where
  | villagePrivateLand | villagePublicArea | marketOrTown | business
  | publicVenue | organisationPremises | constructionSite
  deriving DecidableEq

inductive WasteResponsibleRole where
  | individualVillager | villageOrResidentsCommittee | managingUnit | operator
  | premisesOrganisation | constructionUnit | designatedByTownshipOrSubdistrict
  deriving DecidableEq

def determineWasteResponsibleRole (site : Option WasteSite) : WasteResponsibleRole :=
  match site with
  | none => .designatedByTownshipOrSubdistrict
  | some .villagePrivateLand => .individualVillager
  | some .villagePublicArea => .villageOrResidentsCommittee
  | some .marketOrTown | some .publicVenue => .managingUnit
  | some .business => .operator
  | some .organisationPremises => .premisesOrganisation
  | some .constructionSite => .constructionUnit

theorem unresolvedSiteNeedsLocalDesignation (site : Option WasteSite)
    (h : site = none) :
    determineWasteResponsibleRole site = .designatedByTownshipOrSubdistrict := by
  cases h
  rfl

example : determineWasteResponsibleRole (some .constructionSite) = .constructionUnit := by decide
example : determineWasteResponsibleRole (some .marketOrTown) ≠ .operator := by decide
```

</details>

> 第三十二条　违反本条例第二十一条规定的，依照《中华人民共和国动物防疫法》第七十五条的规定予以处罚。

[第 32 条 · 第二十一条违规的处罚依据 · 查看 Lean 形式化](丹东市农村垃圾管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条违规的处罚依据。按档案原文将违反第二十一条的行为转介至《中华人民共和国动物防疫法》第七十五条 -/
structure PenaltyReference where
  law : String
  article : Nat
  deriving DecidableEq

def ruralWastePenaltyReference (violatesArticle21 : Bool) : Option PenaltyReference :=
  if violatesArticle21 then some ⟨"中华人民共和国动物防疫法", 75⟩ else none

theorem article21ViolationRefersToArticle75 :
    (ruralWastePenaltyReference true).map PenaltyReference.article = some 75 := rfl

example : ruralWastePenaltyReference true = some ⟨"中华人民共和国动物防疫法", 75⟩ := by decide
example : ruralWastePenaltyReference false = none := by decide
```

</details>

### [丹东市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79)

索引公布日 2022-07-21，施行日 2022-07-21。

> 第二十七条　在城市、镇规划区内的建设项目，应当按建设工程规划许可证要求，履行建设项目放线、验线程序：
> （一）建设单位或者个人依法办理施工许可后，委托具有相应测绘资质的单位进行放线；
> （二）建设单位或者个人应当在放线后、施工前，向市、县（市）城乡规划主管部门书面申请验线。
> 城乡规划主管部门应当对符合规划要求的，出具验线合格证明；不符合规划要求的，提出书面整改意见，并由建设单位或者个人整改后重新履行验线程序。

[第 27 条 · 城市、镇规划区建设项目的书面验线申请 · 查看 Lean 形式化](丹东市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市、镇规划区建设项目的书面验线申请。以实际先后顺序判断放线后、施工前的书面申请这一程序要件 -/
def lineCheckApplication (settingOut application start : Nat) (written : Bool) : Prop :=
  written = true ∧ settingOut < application ∧ application < start

theorem applicationAtSettingOutFails (settingOut start : Nat) (written : Bool) :
    ¬ lineCheckApplication settingOut settingOut start written := by
  intro h
  exact (Nat.lt_irrefl settingOut) h.2.1

example : lineCheckApplication 1 2 3 true := by
  unfold lineCheckApplication
  decide
example : ¬ lineCheckApplication 1 2 3 false := by
  unfold lineCheckApplication
  decide
example : ¬ lineCheckApplication 1 3 3 true := by
  unfold lineCheckApplication
  decide
```

</details>

> 第五十九条　本条例所称核发许可期限，不包含听证和专家评审时间。
> 本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
> 本条例第五十一条所称建设工程造价，按照有违法建设情形的单体建筑物工程造价确定；工程造价无法确定的，由城乡规划主管部门委托有资质的评估单位进行评估确定。

[第 59 条 · 第一款核发许可期限的计时 · 查看 Lean 形式化](丹东市城乡规划条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款核发许可期限的计时。按互斥计时段区分普通办理、听证和专家评审，后两类计零 -/
inductive PermitPhase where
  | ordinary | hearing | expertReview

def permitDays : List (PermitPhase × Nat) → Nat
  | [] => 0
  | (.ordinary, days) :: rest => days + permitDays rest
  | (.hearing, _) :: rest => permitDays rest
  | (.expertReview, _) :: rest => permitDays rest

theorem hearingAndExpertReviewDoNotCount (hearingDays reviewDays : Nat)
    (rest : List (PermitPhase × Nat)) :
    permitDays ((.hearing, hearingDays) :: (.expertReview, reviewDays) :: rest) =
      permitDays rest := rfl

example : permitDays [(.ordinary, 4), (.hearing, 2), (.expertReview, 1)] = 4 := by decide
example : permitDays [(.ordinary, 4), (.hearing, 2)] ≠ 6 := by decide
```

</details>

### [丹东市城市供热条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e)

索引公布日 2018-10-17，施行日 2018-11-01。

> 第二十四条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证用户的卧室、起居室（厅）和卫生间温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。
> 非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 24 条 · 第一款所列三个房间的全天温度义务 · 查看 Lean 形式化](丹东市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列三个房间的全天温度义务。在供热期内，且无不可抗力和用户原因时，以各房间全天最低温度比较十八度下限 -/
def minimumTemperatureRule (heatingSeason forceMajeure userCause : Bool)
    (bedroom livingRoom bathroom : Nat) : Prop :=
  (heatingSeason = true ∧ forceMajeure = false ∧ userCause = false) →
    18 ≤ bedroom ∧ 18 ≤ livingRoom ∧ 18 ≤ bathroom

theorem coveredRoomsEachMeetMinimum (bedroom livingRoom bathroom : Nat)
    (h : minimumTemperatureRule true false false bedroom livingRoom bathroom) :
    18 ≤ bedroom ∧ 18 ≤ livingRoom ∧ 18 ≤ bathroom :=
  h ⟨rfl, rfl, rfl⟩

example : minimumTemperatureRule true false false 18 19 18 := by
  unfold minimumTemperatureRule
  decide
example : ¬ minimumTemperatureRule true false false 18 19 17 := by
  unfold minimumTemperatureRule
  decide
example : minimumTemperatureRule true true false 17 17 17 := by
  unfold minimumTemperatureRule
  decide
```

</details>

> 第三十七条　市人民政府根据实际情况，可以决定对暂停供热的用户收取供热设施运行基础费，但不得超过按照供热面积交纳热费总额的百分之十五。

[第 37 条 · 暂停供热用户的运行基础费 · 查看 Lean 形式化](丹东市城市供热条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂停供热用户的运行基础费。收取以用户暂停供热和市政府决定为前提，基础费与按面积热费总额按百分之十五比较 -/
def pausedHeatingFeeWithinRule (paused cityDecision : Bool) (total fee : Nat) : Prop :=
  paused = true ∧ cityDecision = true ∧ 100 * fee ≤ 15 * total

theorem chargeRespectsFifteenPercentCap (paused cityDecision : Bool) (total fee : Nat)
    (h : pausedHeatingFeeWithinRule paused cityDecision total fee) :
    100 * fee ≤ 15 * total :=
  h.2.2

example : pausedHeatingFeeWithinRule true true 2000 300 := by
  unfold pausedHeatingFeeWithinRule
  decide
example : ¬ pausedHeatingFeeWithinRule true true 2000 301 := by
  unfold pausedHeatingFeeWithinRule
  decide
example : ¬ pausedHeatingFeeWithinRule true false 2000 300 := by
  unfold pausedHeatingFeeWithinRule
  decide
```

</details>

### [丹东市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814)

索引公布日 2021-04-16，施行日 2021-06-01。

> 第十八条　鼓励公民无偿献血，捐献造血干细胞、遗体和人体器官(组织)。

[第 18 条 · 对公民捐献行为的鼓励 · 查看 Lean 形式化](丹东市文明行为促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对公民捐献行为的鼓励。将无偿献血、造血干细胞捐献、遗体捐献和人体器官或组织捐献列为鼓励事项 -/
inductive DonationActivity where
  | blood (unpaid : Bool) | hematopoieticStemCells | body | humanOrganOrTissue | other

def citizenDonationEncouraged : DonationActivity → Bool
  | .blood unpaid => unpaid
  | .hematopoieticStemCells | .body | .humanOrganOrTissue => true
  | .other => false

theorem unpaidBloodDonationEncouraged : citizenDonationEncouraged (.blood true) = true := rfl

example : citizenDonationEncouraged .body = true := by decide
example : citizenDonationEncouraged (.blood false) = false := by decide
```

</details>

> 第四十一条　对违反本条例规定的不文明行为，依照《中华人民共和国治安管理处罚法》《中华人民共和国道路交通安全法》《辽宁省道路交通安全违法行为罚款执行标准规定》《辽宁省养犬管理规定》《辽宁省爱国卫生管理条例》《辽宁省城市市容和环境卫生管理规定》《辽宁省城市园林绿化管理办法》等法律、法规、规章的规定处理。

[第 41 条 · 不文明行为的规范转介 · 查看 Lean 形式化](丹东市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为的规范转介。违反本条例的不文明行为按适用的外部法律、法规或规章处理，适用性由外部规范确定 -/
inductive HandlingNorm where
  | publicSecurity | trafficSafety | provincialTrafficFines | dogManagement
  | patrioticHealth | cityAppearanceAndSanitation | urbanGreening
  | otherLawRegulationOrRule
  deriving DecidableEq

def uncivilConductReferral (violatesOrdinance : Bool)
    (applicableNorms : List HandlingNorm) : List HandlingNorm :=
  if violatesOrdinance then applicableNorms else []

theorem referralRequiresOrdinanceViolation (norms : List HandlingNorm) :
    uncivilConductReferral false norms = [] := rfl

example : uncivilConductReferral true [.dogManagement] = [.dogManagement] := by decide
example : uncivilConductReferral false [.urbanGreening] = [] := by decide
```

</details>

> 第四十三条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚。

[第 43 条 · 从重处罚的酌处条件 · 查看 Lean 形式化](丹东市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从重处罚的酌处条件。条例所定行为拒不改正或者多次违反时，可以在法定处罚幅度内从重处罚。 -/
def mayAggravate (coveredConduct refusedCorrection repeated withinStatutoryRange : Bool) : Bool :=
  coveredConduct && (refusedCorrection || repeated) && withinStatutoryRange

theorem noAggravationWithoutEitherGround (coveredConduct withinStatutoryRange : Bool) :
    mayAggravate coveredConduct false false withinStatutoryRange = false := by
  cases coveredConduct <;> rfl

example : mayAggravate true false true true = true := by decide
example : mayAggravate true true false false = false := by decide
```

</details>

> 第四十四条　违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务。行政执法部门可以根据违法行为和社会服务岗位设置的实际情况，安排违法行为人参加一定时长的社会服务；违法行为人参加并完成相应的社会服务，可以依法从轻、减轻或者免予处罚。

[第 44 条 · 社会服务后的酌处条件 · 查看 Lean 形式化](丹东市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务后的酌处条件。应受罚款的行为人经安排参加并完成相应社会服务后，可以依法从轻、减轻或者免予处罚。 -/
def mayAdjustAfterService
    (subjectToFine assignedService participated completed : Bool) : Bool :=
  subjectToFine && assignedService && participated && completed

theorem unfinishedServiceDoesNotQualify (subjectToFine assignedService participated : Bool) :
    mayAdjustAfterService subjectToFine assignedService participated false = false := by
  simp [mayAdjustAfterService]

example : mayAdjustAfterService true true true true = true := by decide
example : mayAdjustAfterService true true true false = false := by decide
```

</details>

### [丹东市机动车停放条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02)

索引公布日 2023-04-04，施行日 2023-05-01。

> 第十二条　自然资源行政主管部门在审批建设项目时，应当加强新建大型建设项目交通影响评价，听取公安交管等有关部门的意见，防止出现新的交通拥堵节点。

[第 12 条 · 新建大型建设项目审批程序 · 查看 Lean 形式化](丹东市机动车停放条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建大型建设项目审批程序。自然资源行政主管部门审批新建大型建设项目时，应加强交通影响评价并听取有关部门意见。 -/
def largeProjectApprovalProcedure
    (inApproval newLargeProject enhancedTrafficAssessment heardAuthorities : Bool) : Bool :=
  !(inApproval && newLargeProject) || (enhancedTrafficAssessment && heardAuthorities)

theorem missingConsultationLeavesProcedureIncomplete (assessment : Bool) :
    largeProjectApprovalProcedure true true assessment false = false := by
  simp [largeProjectApprovalProcedure]

example : largeProjectApprovalProcedure true true true true = true := by decide
example : largeProjectApprovalProcedure true true true false = false := by decide
```

</details>

> 第十六条　住建部门建立、完善全市统一的停车综合管理信息服务系统，采集全市停车设施信息，并向社会提供信息服务，实时公布停车设施分布位置、泊位数量、使用状况和收费标准等信息。
> 停车设施经营（管理）者应当按照有关规定开放数据接口，向停车综合管理信息服务系统提供停车设施及停放服务相关信息。住建部门应当与公安交管、自然资源、应急管理、市场监督管理等行政主管部门共享系统内信息。

[第 16 条 · 第一款列举的停车信息实时公开 · 查看 Lean 形式化](丹东市机动车停放条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款列举的停车信息实时公开。住建部门实时公开停车设施分布位置、泊位数量、使用状况和收费标准等信息。 -/
def listedParkingInformationPublishedLive
    (locationLive spacesLive availabilityLive feesLive : Bool) : Bool :=
  locationLive && spacesLive && availabilityLive && feesLive

theorem missingFeesLeavesDisclosureIncomplete (location spaces availability : Bool) :
    listedParkingInformationPublishedLive location spaces availability false = false := by
  simp [listedParkingInformationPublishedLive]

example : listedParkingInformationPublishedLive true true true true = true := by decide
example : listedParkingInformationPublishedLive true true true false = false := by decide
```

</details>

### [丹东市气象灾害防御与气候资源保护开发利用条例](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c)

索引公布日 2024-04-08，施行日 2024-05-01。

> 第二十条　气象、农业农村等部门应当根据当地生态和气候状况，组织开展农业防灾减灾气象服务和农用天气预报，开展病虫害发生气候趋势预测分析和农业气象灾害监测预警评估，推广农业气象适用技术。

[第 20 条 · 气象、农业农村等部门的农业防灾减灾服务和农用天气预报 · 查看 Lean 形式化](丹东市气象灾害防御与气候资源保护开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象、农业农村等部门的农业防灾减灾服务和农用天气预报。分别检查组织服务、组织预报和考虑当地生态、气候状况 -/
structure AgriculturalWeatherServices where
  consideredLocalEcology : Bool
  consideredLocalClimate : Bool
  organizedDisasterReductionServices : Bool
  organizedAgriculturalForecasts : Bool

def AgriculturalWeatherServices.complete (work : AgriculturalWeatherServices) : Bool :=
  work.consideredLocalEcology && work.consideredLocalClimate &&
    work.organizedDisasterReductionServices && work.organizedAgriculturalForecasts

theorem agriculturalWeatherServicesIncludeForecast (work : AgriculturalWeatherServices)
    (h : work.complete = true) : work.organizedAgriculturalForecasts = true := by
  simp [AgriculturalWeatherServices.complete, Bool.and_eq_true] at h
  exact h.2

example : AgriculturalWeatherServices.complete ⟨true, true, true, true⟩ = true := by decide
example : AgriculturalWeatherServices.complete ⟨true, true, true, false⟩ = false := by decide
```

</details>

> 第三十二条　市、县（市、区）人民政府在组织城市建设时应当综合考虑城市气候影响，科学设置、调整通风廊道并纳入国土空间规划，采取防护措施，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等不利气候条件影响。

[第 32 条 · 市、县（市、区）人民政府组织城市建设时的通风廊道和防护措施 · 查看 Lean 形式化](丹东市气象灾害防御与气候资源保护开发利用条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府组织城市建设时的通风廊道和防护措施。检查综合考虑城市气候、科学设置调整通风廊道、纳入国土空间规划和采取防护措施 -/
structure UrbanClimateMeasures where
  consideredUrbanClimate : Bool
  arrangedCorridorsScientifically : Bool
  includedCorridorsInSpatialPlan : Bool
  tookProtectiveMeasures : Bool

def UrbanClimateMeasures.complete (work : UrbanClimateMeasures) : Bool :=
  work.consideredUrbanClimate && work.arrangedCorridorsScientifically &&
    work.includedCorridorsInSpatialPlan && work.tookProtectiveMeasures

theorem ventilationCorridorsRequirePlanningAndProtection (work : UrbanClimateMeasures)
    (h : work.complete = true) :
    work.includedCorridorsInSpatialPlan = true ∧ work.tookProtectiveMeasures = true := by
  simp [UrbanClimateMeasures.complete, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : UrbanClimateMeasures.complete ⟨true, true, true, true⟩ = true := by decide
example : UrbanClimateMeasures.complete ⟨true, true, false, true⟩ = false := by decide
```

</details>

### [丹东市河道管理条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6)

索引公布日 2021-04-19，施行日 2021-06-01。

> 第十条　市、县人民政府水行政主管部门根据河道堤防的重要程度、堤基状况等，可以在河道管理范围的相连地域划定堤防安全保护区，报同级人民政府批准后公布并设立标志。在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。

[第 10 条 · 第一款划定堤防安全保护区的行政程序 · 查看 Lean 形式化](丹东市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款划定堤防安全保护区的行政程序。已选划定范围须与河道管理范围相连，由同级政府批准后公布并设立标志，批准、公布和设立标志的先后以可比较的过程时点表示 -/
structure ProtectionZoneDesignation where
  adjacentToManagedRiverArea : Bool
  approvedBySameLevelGovernment : Bool
  approvalTime : Nat
  publicationTime : Nat
  signageTime : Nat

def ProtectionZoneDesignation.followsProcedure (d : ProtectionZoneDesignation) : Bool :=
  d.adjacentToManagedRiverArea && d.approvedBySameLevelGovernment &&
    decide (d.approvalTime < d.publicationTime ∧ d.approvalTime < d.signageTime)

theorem approvalPrecedesPublicationAndSignage (d : ProtectionZoneDesignation)
    (h : d.followsProcedure = true) :
    d.approvalTime < d.publicationTime ∧ d.approvalTime < d.signageTime := by
  simp [ProtectionZoneDesignation.followsProcedure, Bool.and_eq_true] at h
  exact ⟨h.2.1, h.2.2⟩

example : ProtectionZoneDesignation.followsProcedure ⟨true, true, 2, 3, 3⟩ = true := by decide
example : ProtectionZoneDesignation.followsProcedure ⟨true, true, 2, 1, 3⟩ = false := by decide
```

</details>

> 第四十条　因整治疏浚河道、航道和涉水工程产生的砂石，需经营销售的，按经营性采砂管理，由市、县人民政府统一组织经营管理；需综合利用的，按照河道采砂进行管理，办理采砂许可证。

[第 40 条 · 河道航道整治疏浚或涉水工程所产砂石的用途分流 · 查看 Lean 形式化](丹东市河道管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道航道整治疏浚或涉水工程所产砂石的用途分流。经营销售按经营性采砂管理并由市、县政府统一组织经营管理，综合利用按河道采砂管理并办理采砂许可证 -/
inductive SandUse where
  | commercialSale
  | integratedUse

inductive SandManagementRequirement where
  | commercialMiningManagement
  | unifiedCityOrCountyManagement
  | riverMiningManagement
  | obtainMiningPermit
  deriving DecidableEq

def sandManagementRequirements : SandUse → List SandManagementRequirement
  | .commercialSale => [.commercialMiningManagement, .unifiedCityOrCountyManagement]
  | .integratedUse => [.riverMiningManagement, .obtainMiningPermit]

theorem integratedUseRequiresRiverMiningManagementAndPermit :
    .riverMiningManagement ∈ sandManagementRequirements .integratedUse ∧
      .obtainMiningPermit ∈ sandManagementRequirements .integratedUse := by decide

example : .unifiedCityOrCountyManagement ∈ sandManagementRequirements .commercialSale := by decide
example : .unifiedCityOrCountyManagement ∉ sandManagementRequirements .integratedUse := by decide
```

</details>

### [丹东市红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0)

索引公布日 2024-04-08，施行日 2024-07-01。

> 第三条　本条例所称红色资源，是指中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的物质资源和精神资源，包括：
> （一）重要机构、会议、事件、战役、战斗有关的旧址、遗址、遗迹和场所；
> （二）烈士陵园、烈士骨灰堂、烈士英名墙、纪念堂馆、烈士碑亭、烈士塑像、烈士广场等纪念设施；
> （三）重要人物、英雄烈士的故居旧居、活动地、墓地；
> （四）重要文件、手稿、电文、报刊、音像、标语、宣传品、口述资料、回忆录、著作、档案等文字及影像资料，遗物等代表性实物；
> （五）其他具有代表性的红色资源。

[第 3 条 · 红色资源的认定范围 · 查看 Lean 形式化](丹东市红色资源保护利用条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源的认定范围。形成背景、历史价值、纪念意义及教育意义适用于列举资源和代表性兜底资源 -/
inductive ResourceCategory where
  | historicalSite | memorialFacility | personRelatedSite
  | historicalRecordOrObject | other
  deriving DecidableEq

def redResource (category : ResourceCategory)
    (formedInSpecifiedContext historicalValue commemorativeValue educationalValue
      representative : Bool) : Bool :=
  formedInSpecifiedContext && historicalValue && commemorativeValue && educationalValue &&
    (category != .other || representative)

theorem redResourceRequiresHistoricalValue (category : ResourceCategory)
    (context commemoration education representative : Bool) :
    redResource category context false commemoration education representative = false := by
  simp [redResource]

example : redResource .historicalSite true true true true false = true := by decide
example : redResource .other true true true true false = false := by decide
example : redResource .other true true true true true = true := by decide
```

</details>

> 第七条　市人民政府成立红色资源保护利用专家委员会，对红色资源认定和保护管理提供咨询、论证及评审意见。
> 专家委员会由宣传、党史、文化、文物、规划、教育、档案、军史等相关领域专业人士组成。

[第 7 条 · 市政府组建专家委员会及其意见职责 · 查看 Lean 形式化](丹东市红色资源保护利用条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府组建专家委员会及其意见职责。以相关专业人员组成委员会，并覆盖红色资源认定、保护管理两项事项的咨询、论证及评审意见 -/
structure ExpertOpinions where
  consultation : Bool
  evaluation : Bool
  review : Bool

def opinionsComplete (opinions : ExpertOpinions) : Bool :=
  opinions.consultation && opinions.evaluation && opinions.review

def expertCommitteeComplete (createdByCityGovernment relevantProfessionals : Bool)
    (recognition protectionManagement : ExpertOpinions) : Bool :=
  createdByCityGovernment && relevantProfessionals &&
    opinionsComplete recognition && opinionsComplete protectionManagement

theorem committeeNeedsProtectionReview (created membership : Bool)
    (recognition : ExpertOpinions) (consultation evaluation : Bool) :
    expertCommitteeComplete created membership recognition
      ⟨consultation, evaluation, false⟩ = false := by
  simp [expertCommitteeComplete, opinionsComplete]

example : expertCommitteeComplete true true ⟨true, true, true⟩ ⟨true, true, true⟩ = true := by decide
example : expertCommitteeComplete true true ⟨true, true, true⟩ ⟨true, true, false⟩ = false := by decide
```

</details>

> 第十三条　市、县（市、区）人民政府对列入红色资源名录的不可移动红色资源组织设置保护标识。保护标识样式由市文化和旅游主管部门会同相关主管部门提出，报市人民政府审核确定。
> 对于上述范围内已经消失但列入红色资源名录的不可移动红色资源参照前款组织设置纪念标识。

[第 13 条 · 不可移动红色资源的标识种类 · 查看 Lean 形式化](丹东市红色资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色资源的标识种类。按名录、不可移动以及是否消失三项事实确定本条的标识要求 -/
inductive RedResourceMarker where
  | protection | memorial
  deriving DecidableEq

def requiredRedMarker (listed immovable disappeared : Bool) : Option RedResourceMarker :=
  if listed && immovable then
    if disappeared then some .memorial else some .protection
  else none

theorem memorialMarkerIff (listed immovable disappeared : Bool) :
    requiredRedMarker listed immovable disappeared = some .memorial ↔
      listed = true ∧ immovable = true ∧ disappeared = true := by
  cases listed <;> cases immovable <;> cases disappeared <;> decide

example : requiredRedMarker true true true = some .memorial := by decide
example : requiredRedMarker true true false = some .protection := by decide
example : requiredRedMarker false true true ≠ some .memorial := by decide
```

</details>

> 第十八条　非国有红色资源所有权人不具备保护能力，市、县（市、区）人民政府可以根据保护的实际需要，在公平、自愿的基础上依法通过购买、置换、托管、接受捐赠等方式保护红色资源，法律、法规规定需要评估的，依法开展评估。

[第 18 条 · 市、县（市、区）人民政府介入保护及评估 · 查看 Lean 形式化](丹东市红色资源保护利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府介入保护及评估。对非国有资源，以所有权人缺乏保护能力、实际保护需要和公平自愿作为该款介入条件；对介入措施另核验法律法规是否要求评估 -/
structure RedResourceIntervention where
  nonStateOwned : Prop
  ownerLacksAbility : Prop
  neededForProtection : Prop
  fairBasis : Prop
  voluntaryBasis : Prop
  assessmentRequiredByLaw : Prop

def canInterveneForRedResource (f : RedResourceIntervention) : Prop :=
  f.nonStateOwned ∧ f.ownerLacksAbility ∧ f.neededForProtection ∧
    f.fairBasis ∧ f.voluntaryBasis

def mustAssessRedResourceIntervention (f : RedResourceIntervention) : Prop :=
  canInterveneForRedResource f ∧ f.assessmentRequiredByLaw

theorem assessmentRequiresVoluntaryBasis (f : RedResourceIntervention)
    (h : mustAssessRedResourceIntervention f) : f.voluntaryBasis :=
  h.1.2.2.2.2

example : mustAssessRedResourceIntervention ⟨True, True, True, True, True, True⟩ :=
  ⟨⟨trivial, trivial, trivial, trivial, trivial⟩, trivial⟩
example : ¬ mustAssessRedResourceIntervention ⟨True, True, True, True, False, True⟩ :=
  fun h => assessmentRequiresVoluntaryBasis _ h
```

</details>

> 第二十二条　本市在清明节、青年节、建党节、建军节、烈士纪念日、国庆节、抗美援朝纪念日等重大历史事件、重要纪念日等时间节点，组织开展各类红色主题纪念活动。

[第 22 条 · 本市组织红色主题纪念活动的时间节点 · 查看 Lean 形式化](丹东市红色资源保护利用条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市组织红色主题纪念活动的时间节点。各列举纪念日期触发组织活动义务，其他节点以是否属于重大历史事件或重要纪念日等认定 -/
inductive CommemorationDate where
  | qingming | youthDay | partyAnniversary | armyDay
  | martyrsDay | nationalDay | koreanWarAnniversary | other (qualifying : Bool)

def cityOrganizesRedCommemoration : CommemorationDate → Bool
  | .other qualifying => qualifying
  | _ => true

theorem qingmingTriggersCommemoration :
    cityOrganizesRedCommemoration .qingming = true := rfl

example : cityOrganizesRedCommemoration .martyrsDay = true := by decide
example : cityOrganizesRedCommemoration (.other false) = false := by decide
```

</details>

### [丹东市草莓产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005)

索引公布日 2026-02-25，施行日 2026-03-01。

> 第五条　市、县（市、区）农业农村主管部门负责统筹协调本行政区域内草莓产业发展相关工作，做好草莓生产等有关活动的标准建立、指导服务和监督管理，加强草莓质量安全监督管理能力建设。
> 市、县（市、区）市场监督管理部门负责丹东草莓品牌保护工作，对草莓进入批发、零售市场或者食品生产加工企业后的有关活动进行监督管理。
> 市、县（市、区）商务主管部门负责组织开展草莓及其产品宣传推介、产销对接等有关活动，促进草莓及其产品流通。
> 市、县（市、区）发展和改革、工业和信息化、财政、自然资源、生态环境、科学技术、文化旅游和广播电视、人力资源和社会保障、卫生健康、交通运输、公安、数据等有关部门按照各自职责，依法做好草莓产业发展相关工作。
> 供销合作社、海关、气象、邮政管理等有关单位按照各自职责，依法做好草莓产业发展相关工作。

[第 5 条 · 第二款市场监督管理部门对流通及加工阶段的监管 · 查看 Lean 形式化](丹东市草莓产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款市场监督管理部门对流通及加工阶段的监管。草莓进入批发市场、零售市场或食品生产加工企业后，触发本款对相关活动的监管规则 -/
def marketStageSupervision (relatedActivity enteredWholesale enteredRetail enteredProcessor : Bool) :
    Bool :=
  relatedActivity && (enteredWholesale || enteredRetail || enteredProcessor)

theorem retailEntryEnoughForMarketSupervision (enteredWholesale enteredProcessor : Bool) :
    marketStageSupervision true enteredWholesale true enteredProcessor = true := by
  simp [marketStageSupervision]

example : marketStageSupervision true false false true = true := by decide
example : marketStageSupervision true false false false = false := by decide
example : marketStageSupervision false false true false = false := by decide
```

</details>

> 第二十九条　市、县（市、区）人民政府对本行政区域内草莓及其产品质量安全监督管理工作负责，统一领导、组织、协调本行政区域内草莓及其产品质量安全监督管理工作，建立健全草莓及其产品质量安全全程监督管理工作机制和信息共享机制。

[第 29 条 · 市、县（市、区）人民政府在本行政区域内的质量安全监管机制 · 查看 Lean 形式化](丹东市草莓产业发展促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）人民政府在本行政区域内的质量安全监管机制。以辖区内草莓及其产品的质量安全监管为范围，同时检验全程监督管理机制和信息共享机制 -/
def meetsStrawberryMechanismDuties
    (fullProcessOversight informationSharing : Bool) : Bool :=
  fullProcessOversight && informationSharing

theorem missingInformationSharingLeavesMechanismsIncomplete (fullProcessOversight : Bool) :
    meetsStrawberryMechanismDuties fullProcessOversight false = false := by
  simp [meetsStrawberryMechanismDuties]

example : meetsStrawberryMechanismDuties true true = true := by decide
example : meetsStrawberryMechanismDuties true false = false := by decide
```

</details>

> 第四十五条　本条例自2026年3月1日起施行。

[第 45 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [丹东鸭绿江口湿地国家级自然保护区管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e)

索引公布日 2018-02-28，施行日 2018-03-01。

> 第三条　自然保护区的面积、范围及功能区划，以国务院批准的、由环境保护部下发的《关于发布河北大海陀等28处国家级自然保护区面积、范围及功能区划的通知》（环函[2013]161号）为准。（见附件）
> 自然保护区总面积八万一千四百三十公顷，分为核心区、缓冲区和实验区三个功能区。
> （一）核心区总面积一万六千公顷。核心区有两处，分别为大洋河口核心区和二道沟核心区。大洋河口核心区从鹤大公路以南五百米处起至浅海两米等深线，东界与西界以孤山苇场场界为界；二道沟核心区为东港市长山镇和北井子镇滩涂及浅海海域。
> （二）缓冲区总面积两万公顷。位于核心区和实验区之间，内沿围着核心区，外沿连着实验区，北界海防大堤南五百米，南界两米等深线（大鹿岛和獐岛陆地及向海延伸八百米海域除外），东起古沟，西至圆山岛。
> （三）实验区总面积四万五千四百三十公顷。为自然保护区内除核心区、缓冲区以外的区域。

[第 3 条 · 第二款及第三项的功能区划 · 查看 Lean 形式化](丹东鸭绿江口湿地国家级自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款及第三项的功能区划。保护区范围内，核心区和缓冲区之外为实验区 -/
def inExperimentalZone (withinReserve inCore inBuffer : Bool) : Bool :=
  withinReserve && !inCore && !inBuffer

theorem experimentalZoneExcludesCoreAndBuffer (withinReserve inCore inBuffer : Bool) :
    inExperimentalZone withinReserve inCore inBuffer = true ↔
      withinReserve = true ∧ inCore = false ∧ inBuffer = false := by
  cases withinReserve <;> cases inCore <;> cases inBuffer <;> decide

example : inExperimentalZone true false false = true := by decide
example : inExperimentalZone true false true = false := by decide
example : inExperimentalZone false false false = false := by decide
```

</details>

> 第十四条　自然保护区管理机构应当根据自然保护区候鸟保护的需要，制定环境噪声控制标准和禁止使用声响装置区域，设立标志。

[第 14 条 · 保护区管理机构的噪声管理事项 · 查看 Lean 形式化](丹东鸭绿江口湿地国家级自然保护区管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区管理机构的噪声管理事项。依据候鸟保护需要确定环境噪声控制标准及禁止使用声响装置的区域，并设置标志 -/
def noiseManagementComplete (basedOnProtectionNeeds standardSet
    deviceProhibitionAreaSet signsInstalled : Bool) : Bool :=
  basedOnProtectionNeeds && standardSet && deviceProhibitionAreaSet && signsInstalled

theorem noiseManagementRequiresSigns (needs standard area : Bool) :
    noiseManagementComplete needs standard area false = false := by
  simp [noiseManagementComplete]

example : noiseManagementComplete true true true true = true := by decide
example : noiseManagementComplete true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [丹东市人民代表大会及其常务委员会立法条例](原文/丹东市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 制定编制主体](条文补录2201.lean#L12) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [27](丹东市人民代表大会及其常务委员会立法条例.lean#L11) · [第 28 条 · 派员职责核对](条文补录2801.lean#L13) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 条件许可行为](条文补录901.lean#L12) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 39 条 · 阶段义务](条文补录501.lean#L15) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 可选行为记录](条文补录9901.lean#L31) · [第 43 条 · 派员职责核对](条文补录2801.lean#L26) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 45 条 · 条件义务](条文补录401.lean#L41) · [第 46 条 · 阶段义务](条文补录501.lean#L28) · [第 47 条 · 听取职责核对](条文补录2801.lean#L39) · [第 48 条 · 报告报送要求](条文补录2401.lean#L24) · [第 49 条 · 报告报送要求](条文补录2401.lean#L37) · [第 50 条 · 义务](行为规范001.lean#L23) · [第 51 条 · 数量下限](条文补录101.lean#L27) · [第 52 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 53 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 54 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 55 条 · 过半数](条文补录101.lean#L38) · [第 56 条 · 可选决策程序](条文补录3101.lean#L54) · [第 57 条 · 可选决策程序](条文补录3101.lean#L68) · [第 58 条 · 可选办理方式](条文补录3101.lean#L82) · [第 59 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 61 条 · 决定审批主体](条文补录2201.lean#L25) · [62](丹东市人民代表大会及其常务委员会立法条例.lean#L68) · [第 63 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 64 条 · 过半数](条文补录101.lean#L51) · [第 65 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 66 条 · 任一情形](条文补录001.lean#L14) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 68 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [69](丹东市人民代表大会及其常务委员会立法条例.lean#L28) · [第 70 条 · 期限余量](数值规则.lean#L11) · [第 71 条 · 办理管理主体](条文补录2201.lean#L38) · [第 72 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 73 条 · 及时办理](条文补录1201.lean#L13) · [第 74 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 75 条 · 主体许可行为](条文补录901.lean#L25) · [第 76 条 · 义务](行为规范001.lean#L27) · [第 77 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 78 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 79 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 80 条 · 何时开始施行](条文补录14201.lean#L14) |
| [丹东市人民代表大会议事规则](原文/丹东市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399) | 70 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 决定审批主体](条文补录2201.lean#L51) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 8 条 · 比例下限](条文补录101.lean#L64) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 过半数](条文补录101.lean#L77) · [第 14 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 16 条 · 决定审批主体](条文补录2201.lean#L64) · [第 17 条 · 报告报送要求](条文补录2401.lean#L50) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 24 条 · 决定审批主体](条文补录2201.lean#L77) · [第 25 条 · 办理程度核对](条文补录2501.lean#L13) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 30 条 · 主体许可行为](条文补录901.lean#L38) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 33 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 36 条 · 可选决策程序](条文补录3101.lean#L124) · [第 37 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 40 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 42 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 43 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [44](丹东市人民代表大会议事规则.lean#L11) · [第 45 条 · 数量下限](条文补录101.lean#L91) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 47 条 · 阶段义务](条文补录501.lean#L67) · [48](丹东市人民代表大会议事规则.lean#L27) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 50 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 52 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 56 条 · 条件义务](条文补录401.lean#L54) · [第 57 条 · 可选行为记录](条文补录9901.lean#L69) · [第 58 条 · 主体许可行为](条文补录901.lean#L51) · [第 59 条 · 条件义务](条文补录401.lean#L67) · [第 60 条 · 义务](行为规范001.lean#L16) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 62 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 64 条 · 过半数](条文补录101.lean#L103) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [66](丹东市人民代表大会议事规则.lean#L54) · [第 67 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 68 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 69 条 · 办理管理主体](条文补录2201.lean#L90) · [第 70 条 · 何时开始施行](条文补录14201.lean#L31) |
| [丹东市养老服务条例](原文/丹东市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L64) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 标准规范核对](条文补录1401.lean#L13) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 鼓励事项](条文补录1501.lean#L12) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 19 条 · 清单义务适用](条文补录2001.lean#L13) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 21 条 · 层级履行核对](条文补录4701.lean#L28) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L34) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L38) · [第 27 条 · 标准规范核对](条文补录1401.lean#L26) · [28](丹东市养老服务条例.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L42) · [第 31 条 · 义务](行为规范001.lean#L46) · [第 32 条 · 禁止行为](条文补录001.lean#L31) · [第 33 条 · 义务](行为规范001.lean#L50) · [第 34 条 · 义务](行为规范001.lean#L54) · [第 35 条 · 公示公开要求](条文补录2401.lean#L63) · [第 36 条 · 条件义务](条文补录401.lean#L93) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 40 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 41 条 · 鼓励事项](条文补录1501.lean#L26) · [第 42 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 45 条 · 加强工作](条文补录1701.lean#L12) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 47 条 · 层级履行核对](条文补录4701.lean#L43) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 51 条 · 分句条件义务](条文补录601.lean#L40) · [第 52 条 · 加强工作](条文补录1701.lean#L25) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 54 条 · 鼓励事项](条文补录1501.lean#L40) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L125) · [56](丹东市养老服务条例.lean#L27) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 58 条 · 义务](行为规范001.lean#L58) · [第 59 条 · 并列两项任务](条文补录1101.lean#L13) · [60](丹东市养老服务条例.lean#L58) · [第 61 条 · 义务](行为规范001.lean#L62) · [第 62 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 63 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 64 条 · 义务](行为规范001.lean#L66) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 66 条 · 期限余量](数值规则.lean#L24) · [第 67 条 · 义务](行为规范001.lean#L70) · [第 68 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 69 条 · 罚款上限](条文补录101.lean#L116) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 71 条 · 法律法规转致](条文补录1001.lean#L26) · [第 72 条 · 何时开始施行](条文补录001.lean#L49) |
| [丹东市农村垃圾管理条例](原文/丹东市农村垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 义务](行为规范001.lean#L77) · [第 8 条 · 各级职责](条文补录701.lean#L14) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 10 条 · 办理程度核对](条文补录2501.lean#L26) · [第 11 条 · 可选办理方式](条文补录3101.lean#L152) · [12](丹东市农村垃圾管理条例.lean#L11) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [14](丹东市农村垃圾管理条例.lean#L28) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 禁止](行为规范001.lean#L85) · [第 19 条 · 禁止](行为规范001.lean#L89) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L93) · [第 23 条 · 并列义务](条文补录401.lean#L106) · [第 24 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 罚款上限](条文补录101.lean#L127) · [第 27 条 · 罚款区间](数值规则.lean#L38) · [第 28 条 · 任一情形](条文补录001.lean#L62) · [第 29 条 · 罚款区间](条文补录001.lean#L77) · [第 30 条 · 罚款区间](条文补录001.lean#L90) · [第 31 条 · 罚款区间](条文补录001.lean#L104) · [32](丹东市农村垃圾管理条例.lean#L81) · [第 33 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 34 条 · 明示主体的整句选择办理](条文补录14901.lean#L45) · [第 35 条 · 义务](行为规范001.lean#L97) · [第 36 条 · 何时开始施行](条文补录14201.lean#L48) |
| [丹东市城乡规划条例](原文/丹东市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L104) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 组织实施主体](条文补录2201.lean#L103) · [第 11 条 · 编制文件](条文补录1601.lean#L90) · [第 12 条 · 规划方案核对](条文补录1401.lean#L39) · [第 13 条 · 组织实施主体](条文补录2201.lean#L116) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 15 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 工作日数余量](条文补录001.lean#L120) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 数量上限](条文补录101.lean#L138) · [第 24 条 · 义务](行为规范001.lean#L108) · [第 25 条 · 工作日数余量](条文补录001.lean#L138) · [第 26 条 · 条件义务](条文补录401.lean#L119) · [27](丹东市城乡规划条例.lean#L11) · [第 28 条 · 期限余量](数值规则.lean#L51) · [第 29 条 · 义务与禁止](条文补录601.lean#L53) · [第 30 条 · 阶段义务](条文补录501.lean#L80) · [第 31 条 · 规定要求核对](条文补录1401.lean#L52) · [第 32 条 · 条件义务](条文补录401.lean#L132) · [第 33 条 · 前件与履行记录](条文补录10701.lean#L84) · [第 34 条 · 办理依据核对](条文补录3801.lean#L26) · [第 35 条 · 义务与禁止](条文补录601.lean#L66) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 39 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 40 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 42 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 45 条 · 逐年办理](条文补录1201.lean#L52) · [第 46 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 48 条 · 义务与禁止](条文补录601.lean#L79) · [第 49 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 51 条 · 责令事项核对](条文补录2601.lean#L26) · [第 52 条 · 限期指令核对](条文补录2601.lean#L40) · [第 53 条 · 罚款区间](条文补录001.lean#L156) · [第 54 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 55 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 56 条 · 责令事项核对](条文补录2601.lean#L54) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 58 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [59](丹东市城乡规划条例.lean#L37) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 61 条 · 何时开始施行](条文补录14201.lean#L62) |
| [丹东市城市供热条例](原文/丹东市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [第 6 条 · 义务](行为规范001.lean#L115) · [第 7 条 · 义务](行为规范001.lean#L119) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 条件禁止](条文补录401.lean#L145) · [第 11 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L123) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L127) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 义务与禁止](条文补录601.lean#L118) · [第 20 条 · 期限余量](数值规则.lean#L66) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L93) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [24](丹东市城市供热条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L131) · [第 26 条 · 数量下限](条文补录101.lean#L151) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 日数余量](条文补录001.lean#L169) · [第 29 条 · 及时办理](条文补录1201.lean#L65) · [第 30 条 · 分项禁止](条文补录301.lean#L52) · [第 31 条 · 日数余量](条文补录001.lean#L184) · [第 32 条 · 层级履行核对](条文补录4701.lean#L73) · [第 33 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 34 条 · 义务](行为规范001.lean#L135) · [第 35 条 · 数量上限](条文补录101.lean#L164) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L52) · [37](丹东市城市供热条例.lean#L37) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 40 条 · 阶段义务](条文补录501.lean#L106) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 43 条 · 任一情形](条文补录001.lean#L199) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 46 条 · 限期指令核对](条文补录2601.lean#L68) · [第 47 条 · 限期指令核对](条文补录2601.lean#L82) · [第 48 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 49 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 51 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 52 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 53 条 · 何时开始施行](条文补录001.lean#L219) |
| [丹东市文明行为促进条例](原文/丹东市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 分项义务](条文补录301.lean#L92) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 分项义务](条文补录301.lean#L115) · [第 13 条 · 分项义务](条文补录301.lean#L135) · [第 14 条 · 分项义务](条文补录301.lean#L156) · [第 15 条 · 分项义务](条文补录301.lean#L175) · [第 16 条 · 分项义务](条文补录301.lean#L194) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [18](丹东市文明行为促进条例.lean#L52) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 24 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 27 条 · 组织活动](条文补录1701.lean#L38) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 29 条 · 条件权利行使](条文补录901.lean#L90) · [第 30 条 · 义务](行为规范001.lean#L142) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 33 条 · 层级履行核对](条文补录4701.lean#L88) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 35 条 · 办理程度核对](条文补录2501.lean#L52) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L155) · [第 38 条 · 推进职责核对](条文补录2801.lean#L65) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L166) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [41](丹东市文明行为促进条例.lean#L70) · [第 42 条 · 罚款区间](数值规则.lean#L79) · [43](丹东市文明行为促进条例.lean#L11) · [44](丹东市文明行为促进条例.lean#L26) · [第 45 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 46 条 · 何时开始施行](条文补录001.lean#L232) |
| [丹东市机动车停放条例](原文/丹东市机动车停放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L213) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L153) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 义务](行为规范001.lean#L157) · [第 11 条 · 条件义务](条文补录401.lean#L197) · [12](丹东市机动车停放条例.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 15 条 · 列举情形之一](条文补录301.lean#L229) · [16](丹东市机动车停放条例.lean#L27) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 分项义务](条文补录301.lean#L249) · [第 19 条 · 普遍禁止](条文补录701.lean#L66) · [第 20 条 · 禁止](行为规范001.lean#L161) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 22 条 · 分项义务](条文补录301.lean#L271) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 24 条 · 直接负责事项](条文补录801.lean#L86) · [第 25 条 · 列举情形之一](条文补录301.lean#L293) · [第 26 条 · 条件义务](条文补录401.lean#L210) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L245) |
| [丹东市气象灾害防御与气候资源保护开发利用条例](原文/丹东市气象灾害防御与气候资源保护开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L314) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 8 条 · 并列四项任务](条文补录1101.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L168) · [第 10 条 · 履行双限定核对](条文补录6201.lean#L10) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 层级履行核对](条文补录4701.lean#L118) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 组织活动](条文补录1701.lean#L51) · [第 15 条 · 条件许可行为](条文补录901.lean#L103) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 协助职责核对](条文补录2801.lean#L91) · [第 19 条 · 可选办理方式](条文补录3101.lean#L180) · [20](丹东市气象灾害防御与气候资源保护开发利用条例.lean#L11) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 期限余量](数值规则.lean#L92) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 26 条 · 组织活动](条文补录1701.lean#L64) · [第 27 条 · 听取职责核对](条文补录2801.lean#L104) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 30 条 · 并列四项任务](条文补录1101.lean#L65) · [第 31 条 · 层级履行核对](条文补录4701.lean#L133) · [32](丹东市气象灾害防御与气候资源保护开发利用条例.lean#L34) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L258) |
| [丹东市河道管理条例](原文/丹东市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6) | 51 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L175) · [第 6 条 · 职责分工事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [10](丹东市河道管理条例.lean#L11) · [第 11 条 · 组织实施主体](条文补录2201.lean#L129) · [第 12 条 · 必经手续要求](条文补录3501.lean#L27) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 普遍禁止](条文补录701.lean#L79) · [第 16 条 · 直接负责事项](条文补录801.lean#L131) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 19 条 · 会同办理](条文补录1201.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L183) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 22 条 · 办理管理主体](条文补录2201.lean#L142) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 24 条 · 规定要求核对](条文补录1401.lean#L65) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 标准规范核对](条文补录1401.lean#L78) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 分项禁止](条文补录301.lean#L330) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 32 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 33 条 · 并列原则核对](条文补录1401.lean#L91) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 35 条 · 分项义务](条文补录301.lean#L353) · [第 36 条 · 村居委员会职责](条文补录701.lean#L92) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 38 条 · 数量上限](条文补录101.lean#L175) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L91) · [40](丹东市河道管理条例.lean#L36) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 42 条 · 罚款区间](数值规则.lean#L106) · [第 43 条 · 罚款区间](条文补录001.lean#L271) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 45 条 · 任一情形](条文补录001.lean#L284) · [第 46 条 · 罚款区间](条文补录001.lean#L299) · [第 47 条 · 责令事项核对](条文补录2601.lean#L96) · [第 48 条 · 罚款区间](条文补录001.lean#L312) · [第 49 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 50 条 · 法律法规转致](条文补录1001.lean#L78) · [第 51 条 · 何时开始施行](条文补录001.lean#L327) |
| [丹东市红色资源保护利用条例](原文/丹东市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](丹东市红色资源保护利用条例.lean#L74) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 5 条 · 层级职责核对](条文补录4701.lean#L148) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [7](丹东市红色资源保护利用条例.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 登记备案要求](条文补录2401.lean#L76) · [第 10 条 · 会同办理](条文补录1201.lean#L104) · [第 11 条 · 数量下限](条文补录101.lean#L187) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L25) · [13](丹东市红色资源保护利用条例.lean#L11) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 15 条 · 分项义务](条文补录301.lean#L375) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L26) · [18](丹东市红色资源保护利用条例.lean#L35) · [第 19 条 · 鼓励事项](条文补录1501.lean#L124) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 21 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [22](丹东市红色资源保护利用条例.lean#L132) · [第 23 条 · 义务](行为规范001.lean#L190) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L194) · [第 28 条 · 义务](行为规范001.lean#L198) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 30 条 · 并列两项任务](条文补录1101.lean#L104) · [第 31 条 · 并列三项任务](条文补录1101.lean#L117) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 33 条 · 何时开始施行](条文补录001.lean#L340) |
| [丹东市草莓产业发展促进条例](原文/丹东市草莓产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 4 条 · 并列四项任务](条文补录1101.lean#L130) · [5](丹东市草莓产业发展促进条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L205) · [第 7 条 · 义务](行为规范001.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L213) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 义务](行为规范001.lean#L217) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L221) · [第 14 条 · 义务](行为规范001.lean#L225) · [第 15 条 · 义务](行为规范001.lean#L229) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 义务](行为规范001.lean#L233) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 层级履行核对](条文补录4701.lean#L163) · [第 20 条 · 鼓励事项](条文补录1501.lean#L152) · [第 21 条 · 并列两项任务](条文补录1101.lean#L143) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 24 条 · 义务](行为规范001.lean#L237) · [第 25 条 · 规定要求核对](条文补录1401.lean#L104) · [第 26 条 · 禁止行为](条文补录001.lean#L353) · [第 27 条 · 鼓励职责核对](条文补录2801.lean#L143) · [第 28 条 · 义务](行为规范001.lean#L241) · [29](丹东市草莓产业发展促进条例.lean#L32) · [第 30 条 · 并列三项任务](条文补录1101.lean#L156) · [第 31 条 · 加强工作](条文补录1701.lean#L77) · [第 32 条 · 义务](行为规范001.lean#L245) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 34 条 · 并列三项任务](条文补录1101.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L249) · [第 36 条 · 加强工作](条文补录1701.lean#L90) · [第 37 条 · 并列五项任务](条文补录1101.lean#L182) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 39 条 · 并列三项任务](条文补录1101.lean#L195) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 罚款区间](条文补录001.lean#L370) · [第 42 条 · 罚款区间](条文补录001.lean#L383) · [第 43 条 · 责令事项核对](条文补录2601.lean#L110) · [第 44 条 · 法律法规转致](条文补录1001.lean#L104) · [45](施行日期.lean#L1) |
| [丹东鸭绿江口湿地国家级自然保护区管理条例](原文/丹东鸭绿江口湿地国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [3](丹东鸭绿江口湿地国家级自然保护区管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L256) · [第 6 条 · 制定编制主体](条文补录2201.lean#L155) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L260) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L264) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L117) · [14](丹东鸭绿江口湿地国家级自然保护区管理条例.lean#L42) · [第 15 条 · 禁止行为明示修饰语核对](条文补录15001.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 两项禁止](条文补录601.lean#L235) · [第 19 条 · 办理程度核对](条文补录2501.lean#L91) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 罚款区间](数值规则.lean#L119) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 24 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 25 条 · 何时开始施行](条文补录14201.lean#L76) |
| [丹东市地热水资源保护管理条例](原文/丹东市地热水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759769139861a6) | 待核 | [原文第 25 行](原文/丹东市地热水资源保护管理条例.md?plain=1#L25) · [节选 · 工作要求](条文节选.lean#L8) |
| [丹东市城市市容和环境卫生管理条例](原文/丹东市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c8ff270185c90053a70025) | 待核 | [原文第 25 行](原文/丹东市城市市容和环境卫生管理条例.md?plain=1#L25) · [节选 · 地域范围](条文节选.lean#L33) |
