# 拉萨市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 33 件**　共归档 33 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,336 / 1,336 个可计条号，其中 1,306 条涉及具体规则，另有 30 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [拉萨市中心城区水系保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2)

索引公布日 2023-12-06，施行日 2023-12-06。

> 第六条　各级河湖长定期开展水系巡查，加强水污染防治和水环境治理，协调、督促解决水系保护中的重大问题。

[第 6 条 · 河湖长水系保护职责 · 查看 Lean 形式化](拉萨市中心城区水系保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长水系保护职责。定期巡查，加强水污染防治和水环境治理，对重大问题协调并督促解决。协调与督促以存在重大问题为前提。 -/
def waterSystemResponsibilities
    (regularInspection prevention governance hasMajorProblem coordinated followedUp : Bool) : Bool :=
  regularInspection && prevention && governance && (!hasMajorProblem || (coordinated && followedUp))

theorem majorProblemsRequireFollowUp (inspection prevention governance coordinated : Bool) :
    waterSystemResponsibilities inspection prevention governance true coordinated false = false := by
  simp [waterSystemResponsibilities]

example : waterSystemResponsibilities true true true false false false = true := rfl
example : waterSystemResponsibilities true true true true false true = false := rfl
```

</details>

### [拉萨市人民代表大会代表工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654)

索引公布日 2006-01-08。

> 第三条　代表是本市地方国家权力机关的组成人员，代表人民的利益和意志，依照宪法和法律赋予市人民代表大会的各项职权，参加行使管理地方国家事务的权力。

[第 3 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。代表作为市人大组成人员依照法定职权参加管理地方国家事务 -/
def mayExerciseLocalPowers (member authorized : Bool) : Bool := member && authorized

theorem exerciseRequiresAuthority (member : Bool) : mayExerciseLocalPowers member false = false := by cases member <;> decide

example : mayExerciseLocalPowers true true = true := by decide
example : mayExerciseLocalPowers true false = false := by decide
```

</details>

> 第六条　出席市人民代表大会会议，审议各项议案和报告，对各项决议、决定进行表决。

[第 6 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。代表会议履职包括出席、审议和表决 -/
def performsSessionDuties (attends deliberates votes : Bool) : Bool := attends && deliberates && votes

theorem attendanceAloneInsufficient : performsSessionDuties true false false = false := by decide

example : performsSessionDuties true true true = true := by decide
example : performsSessionDuties true false true = false := by decide
```

</details>

> 第八条　依照法律规定的程序向市人民代表大会提出属于市人民代表大会职权范围内的议案。
> 依法提出建议、批评和意见。

[第 8 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。议案须符合法定程序且属于市人大职权范围 -/
def mayIntroduceMotion (procedure jurisdiction : Bool) : Bool := procedure && jurisdiction

theorem procedureDoesNotCureLackOfJurisdiction (procedure : Bool) : mayIntroduceMotion procedure false = false := by cases procedure <;> decide

example : mayIntroduceMotion true true = true := by decide
example : mayIntroduceMotion false true = false := by decide
```

</details>

> 第十四条　代表在闭会期间的活动以集体活动为主，以代表小组活动为基本形式。

[第 14 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。闭会期间以集体活动为主且以代表小组活动为基本形式 -/
def recessActivityComplies (inRecess collectiveWithGroupBasis : Bool) : Bool := !inRecess || collectiveWithGroupBasis

theorem recessRequiresGroupBasis : recessActivityComplies true false = false := by decide

example : recessActivityComplies true true = true := by decide
example : recessActivityComplies true false = false := by decide
```

</details>

> 第十五条　代表根据代表选举单位和所在行业、地域划分若干代表小组，每个代表小组推选组长1人，副组长1至2人。

[第 15 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。小组推选一名组长和一至两名副组长 -/
def validGroupLeadership (leaders deputies : Nat) : Bool := decide (leaders = 1 ∧ 1 ≤ deputies ∧ deputies ≤ 2)

theorem deputyUpperLimit : validGroupLeadership 1 2 = true ∧ validGroupLeadership 1 3 = false := by decide

example : validGroupLeadership 1 1 = true := by decide
example : validGroupLeadership 2 1 = false := by decide
```

</details>

> 第三十八条　凡涉及解决代表本人及其亲属个人问题的，代转人民群众来信的，属于学术探讨、产品推介的，或者没有实际内容的，不作为代表建议、批评和意见提出。

[第 38 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。排除个人问题、代转来信、学术探讨、产品推介及无实质内容的事项 -/
def qualifiesAsRepresentativeProposal (personal forwarded academic promotion empty : Bool) : Bool := !(personal || forwarded || academic || promotion || empty)

theorem forwardedLettersExcluded : qualifiesAsRepresentativeProposal false true false false false = false := by decide

example : qualifiesAsRepresentativeProposal false false false false false = true := by decide
example : qualifiesAsRepresentativeProposal false false false true false = false := by decide
```

</details>

> 第四十二条　承办单位应当区别不同情况，将办理代表建议、批评和意见的结果答复代表：
> （一）能够解决的问题，应当尽快解决并明确答复代表；
> （二）应该解决但一时难以落实解决措施的问题，应当先向代表如实说明情况，明确办理时限，在妥善解决后再行答复；
> （三）确实不能解决的问题，应当充分说明原因。

[第 42 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。应解决但暂难落实的事项需要说明情况、明确时限并在解决后答复 -/
def difficultCaseReplyComplies (explanation deadline laterReply : Bool) : Bool := explanation && deadline && laterReply

theorem difficultCasesRequireTimeLimit : difficultCaseReplyComplies true false true = false := by decide

example : difficultCaseReplyComplies true true true = true := by decide
example : difficultCaseReplyComplies false true true = false := by decide
```

</details>

> 第四十五条　代表对答复不满意的，可以将具体意见及时告知市人民代表大会常务委员会工作机构，由市人民代表大会常务委员会工作机构交由有关机关、组织再作研究，承办单位应当在三个月内再次答复代表。

[第 45 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。交有关机关组织再研究后承办单位应在三个月内再次答复 -/
def timelyRepeatReply (referred : Bool) (months : Nat) : Bool := referred && decide (months ≤ 3)

theorem replyDeadlineIsThreeMonths : timelyRepeatReply true 3 = true ∧ timelyRepeatReply true 4 = false := by decide

example : timelyRepeatReply true 2 = true := by decide
example : timelyRepeatReply true 5 = false := by decide
```

</details>

> 第四十八条　常务委员会举行会议或者组织重大活动，要及时向代表通报情况，征求代表意见。

[第 48 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。常委会开会或组织重大活动时须及时通报并征求代表意见 -/
def committeeNotifiesAndConsults (meeting majorEvent timelyNotice consulted : Bool) : Bool := !(meeting || majorEvent) || (timelyNotice && consulted)

theorem majorActivitiesRequireConsultation : committeeNotifiesAndConsults false true true false = false := by decide

example : committeeNotifiesAndConsults true false true true = true := by decide
example : committeeNotifiesAndConsults true false false true = false := by decide
```

</details>

> 第五十条　常务委员会组成人员到基层视察、调查研究时，要走访所在地的代表，听取他们的意见和要求。

[第 50 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。常委会组成人员赴基层视察或调研时须走访当地代表并听取意见和要求 -/
def localVisitComplies (inspection research visit heard : Bool) : Bool := !(inspection || research) || (visit && heard)

theorem inspectionRequiresLocalVisit : localVisitComplies true false false true = false := by decide

example : localVisitComplies false true true true = true := by decide
example : localVisitComplies false true true false = false := by decide
```

</details>

> 第五十三条　各县（区）人民代表大会常务委员会受市人民代表大会常务委员会委托负责联系本行政区的市人民代表大会代表，邀请参加本级人大及其常务委员会活动，并为代表开展闭会期间的活动提供服务。

[第 53 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市人民代表大会代表工作条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。受委托的县区人大常委会负责联系本行政区相关市人大代表并提供闭会活动服务 -/
def countyDelegateSupport (delegated contact invite service : Bool) : Bool := !delegated || (contact && invite && service)

theorem delegationRequiresLocalSupport : countyDelegateSupport true true true false = false := by decide

example : countyDelegateSupport true true true true = true := by decide
example : countyDelegateSupport true false true true = false := by decide
```

</details>

### [拉萨市人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267)

索引公布日 2004-11-26。

> 第六条　市人大常委会任免本市国家审判机关下列人员：市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员。

[第 6 条 · 市人大常委会任免本市国家审判机关人员 · 查看 Lean 形式化](拉萨市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会任免本市国家审判机关人员。枚举市中级人民法院五类任免岗位。 -/
inductive StandingCommitteeAppointsCourtOfficerCase where
  | vicePresident
  | divisionChief
  | deputyDivisionChief
  | adjudicationCommitteeMember
  | judge
  | courtClerk

def standingCommitteeAppointsCourtOfficer : StandingCommitteeAppointsCourtOfficerCase → Bool
  | .vicePresident => true
  | .divisionChief => true
  | .deputyDivisionChief => true
  | .adjudicationCommitteeMember => true
  | .judge => true
  | .courtClerk => false

theorem standingCommitteeAppointsCourtOfficerIncludesVicePresident : standingCommitteeAppointsCourtOfficer .vicePresident = true := rfl

example : standingCommitteeAppointsCourtOfficer .judge = true := rfl
example : standingCommitteeAppointsCourtOfficer .courtClerk = false := rfl
```

</details>

### [拉萨市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc)

索引公布日 2021-04-02，施行日 2021-04-02。

> 第五条　常务委员会举行会议，同时使用国家通用语言文字和藏语言文字，或者其中一种语言文字。

[第 5 条 · 会议使用语言文字 · 查看 Lean 形式化](拉萨市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议使用语言文字。以国家通用语言文字与藏语言文字为条文明列选项，允许两者同时使用或仅使用其中一种。 -/
def meetingLanguagesAllowed (standard tibetan : Bool) : Bool :=
  standard || tibetan

theorem tibetanAlonePermitted : meetingLanguagesAllowed false true = true := rfl

example : meetingLanguagesAllowed true true = true := rfl
example : meetingLanguagesAllowed false false = false := rfl
```

</details>

> 第四十条　常务委员会表决法规案时，有修正案的，先表决修正案。

[第 40 条 · 表决顺序 · 查看 Lean 形式化](拉萨市人民代表大会常务委员会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决顺序。存在修正案时，其表决顺序应早于法规案。 -/
def amendmentVoteOrder (amendmentPosition : Option Nat) (billPosition : Nat) : Bool :=
  match amendmentPosition with
  | none => true
  | some position => decide (position < billPosition)

theorem amendmentCannotShareVotePosition (position : Nat) :
    amendmentVoteOrder (some position) position = false := by
  simp [amendmentVoteOrder]

example : amendmentVoteOrder (some 1) 2 = true := rfl
example : amendmentVoteOrder (some 2) 1 = false := rfl
```

</details>

> 第四十八条　本规则解释权属于拉萨市人民代表大会常务委员会。

[第 48 条 · 规则解释权归属 · 查看 Lean 形式化](拉萨市人民代表大会常务委员会议事规则.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规则解释权归属。以请求行使规则解释权的机关为输入，核对其是否属于市人大常委会。 -/
inductive RuleAuthority where
  | municipalStandingCommittee | municipalCongress | municipalGovernment | other

def mayInterpretRules : RuleAuthority → Bool
  | .municipalStandingCommittee => true
  | _ => false

theorem municipalCongressIsNotInterpreter :
    mayInterpretRules .municipalCongress = false := rfl

example : mayInterpretRules .municipalStandingCommittee = true := rfl
example : mayInterpretRules .municipalGovernment = false := rfl
```

</details>

### [拉萨市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e)

索引公布日 2023-06-12，施行日 2023-06-12。

> 第二条　市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主和依法治国有机统一，坚持和完善人民代表大会制度，坚持全过程人民民主，集体行使职权，履行宪法和法律赋予的职责，体现人民意志，维护人民利益，接受人民监督。

[第 2 条 · 代表大会职权和原则 · 查看 Lean 形式化](拉萨市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表大会职权和原则。列举依宪依法履责、集体行使职权、全过程人民民主和人民监督等议事原则。 -/
def assemblyPrinciple (item : String) : Bool :=
  ["坚持指导思想", "坚持党的领导人民当家作主和依法治国有机统一", "坚持和完善人民代表大会制度", "坚持全过程人民民主", "集体行使职权", "履行宪法和法律赋予的职责", "体现人民意志", "维护人民利益", "接受人民监督"].contains item

theorem assemblyPrincipleRecognizes : assemblyPrinciple "集体行使职权" = true := by decide

example : assemblyPrinciple "集体行使职权" = true := by decide
example : assemblyPrinciple "由个人代行大会职权" = false := by decide
```

</details>

> 第十八条　主席团第一次会议的议程：
> （一）推选主席团常务主席；
> （二）推选代表大会各次全体会议的执行主席；
> （三）决定副秘书长的人选；
> （四）决定会议日程；
> （五）决定表决议案的办法；
> （六）决定代表提出议案的截止日期；
> （七）其他需要由主席团第一次会议决定的事项。

[第 18 条 · 主席团第一次会议议程 · 查看 Lean 形式化](拉萨市人民代表大会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团第一次会议议程。核对六项明确列举议程，并以其他事项须由第一次会议决定的条件容纳第七项。 -/
def firstPresidiumAgenda (item : String) (requiresFirstMeeting : Bool) : Bool :=
  ["推选主席团常务主席", "推选各次全体会议执行主席", "决定副秘书长人选",
    "决定会议日程", "决定表决议案办法", "决定代表提出议案截止日期"].contains item
    || requiresFirstMeeting

theorem standingChairOnAgenda : firstPresidiumAgenda "推选主席团常务主席" false = true := by decide

example : firstPresidiumAgenda "其他需决定事项" true = true := by decide
example : firstPresidiumAgenda "其他无需决定事项" false = false := by decide
```

</details>

> 第二十四条　市人民代表大会会议举行新闻发布会、记者会，根据需要设新闻发言人。
> 市人民代表大会会议通过广播、电视、报刊、网络等进行公开报道。

[第 24 条 · 新闻发布和公开报道 · 查看 Lean 形式化](拉萨市人民代表大会议事规则.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻发布和公开报道。会议举行新闻发布会和记者会，按需设发言人，并通过广播、电视、报刊、网络等公开报道。 -/
def listedReportingChannel (channel : String) : Bool :=
  ["广播", "电视", "报刊", "网络"].contains channel

def meetingPressEvent (event : String) : Bool :=
  ["新闻发布会", "记者会"].contains event

def spokespersonRequirement (needed appointed : Bool) : Bool :=
  !needed || appointed

theorem broadcastIsListed : listedReportingChannel "广播" = true := by decide

example : meetingPressEvent "记者会" = true := by decide
example : spokespersonRequirement true false = false := by decide
```

</details>

> 第五十一条　代表依法享有发言权和表决权。
> 代表在市人民代表大会各种会议上的发言和表决，不受法律追究。

[第 51 条 · 代表发言表决权和免责 · 查看 Lean 形式化](拉萨市人民代表大会议事规则.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表发言表决权和免责。代表在市人民代表大会各种会议上的发言和表决不受法律追究。 -/
def assemblyActivityProtected (isRepresentative atAssemblyMeeting : Bool) (act : String) : Bool :=
  isRepresentative && atAssemblyMeeting && ["发言", "表决"].contains act

theorem assemblyActivityProtectedApplies : assemblyActivityProtected true true "表决" = true := by decide

example : assemblyActivityProtected true true "表决" = true := by decide
example : assemblyActivityProtected true false "发言" = false := by decide
```

</details>

### [拉萨市全域旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4)

索引公布日 2025-05-28，施行日 2025-06-15。

> 第二十条　市、县（区）人民政府发掘红色文化资源，依托当地革命文物、博物馆（纪念馆、陈列馆）、纪念设施和爱国主义教育基地，建设红色旅游景区（点），推出红色旅游线路。

[第 20 条 · 市、县（区）人民政府的红色旅游开发 · 查看 Lean 形式化](拉萨市全域旅游发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的红色旅游开发。将资源发掘、景区建设和线路推出作为并列任务。 -/
def redTourismTasks (resourcesExplored sitesBuilt routesLaunched : Bool) : Bool :=
  resourcesExplored && sitesBuilt && routesLaunched

theorem redTourismNeedsSites (resourcesExplored routesLaunched : Bool) :
    redTourismTasks resourcesExplored false routesLaunched = false := by
  cases resourcesExplored <;> rfl

example : redTourismTasks true true true = true := by decide
example : redTourismTasks true false true = false := by decide
```

</details>

> 第二十五条　市、县（区）人民政府依托自然地理优势建设极限运动公园、高海拔登山营地等高原体育旅游基地；挖掘藏式传统赛马、赛牦牛、射箭等民族体育项目，开发山地越野、登山、攀岩、漂流、骑行、高原徒步等特色体育旅游产品。

[第 25 条 · 高原体育旅游基地及特色体育旅游产品开发 · 查看 Lean 形式化](拉萨市全域旅游发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高原体育旅游基地及特色体育旅游产品开发。记录依托自然地理条件建设基地、发掘传统体育项目和开发特色产品三类行政任务。 -/
def plateauTourismTasks (basesBuilt traditionsExplored productsDeveloped : Bool) : Bool :=
  basesBuilt && traditionsExplored && productsDeveloped

theorem plateauTourismNeedsProducts (basesBuilt traditionsExplored : Bool) :
    plateauTourismTasks basesBuilt traditionsExplored false = false := by
  cases basesBuilt <;> cases traditionsExplored <;> rfl

example : plateauTourismTasks true true true = true := by decide
example : plateauTourismTasks true true false = false := by decide
```

</details>

> 第二十九条　市人民政府和有关县（区）人民政府依托拉萨南北山绿化成果，科学确定绿化区域旅游开发的规模体量、空间布局及功能分区，合理规划建设旅游设施，打造集旅游、休闲、娱乐、观光于一体的公园景区。

[第 29 条 · 拉萨南北山绿化区域旅游开发规划 · 查看 Lean 形式化](拉萨市全域旅游发展促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拉萨南北山绿化区域旅游开发规划。将开发规模、空间布局、功能分区和旅游设施规划建设作为并列要素。 -/
def greeningTourismPlan (scale layout zoning facilities : Bool) : Bool :=
  scale && layout && zoning && facilities

theorem greeningTourismNeedsZoning (scale layout facilities : Bool) :
    greeningTourismPlan scale layout false facilities = false := by
  cases scale <;> cases layout <;> rfl

example : greeningTourismPlan true true true true = true := by decide
example : greeningTourismPlan true true false true = false := by decide
```

</details>

> 第三十条　市、县（区）人民政府整合多元化载体，利用中国西藏旅游文化国际博览会、雪顿节、藏历新年等大型会议博览、商贸交易、文艺展演、科技研讨及文化庆典等活动，开发培育具有地域文化特色的会展、节庆旅游产品。

[第 30 条 · 市、县（区）人民政府的会展和节庆旅游培育 · 查看 Lean 形式化](拉萨市全域旅游发展促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的会展和节庆旅游培育。将载体整合、利用有关活动和培育地域文化特色产品作为并列要素。 -/
def eventTourismTasks (venuesIntegrated eventsUsed regionalProductsDeveloped : Bool) : Bool :=
  venuesIntegrated && eventsUsed && regionalProductsDeveloped

theorem eventTourismNeedsRegionalProducts :
    eventTourismTasks true true false = false := rfl

example : eventTourismTasks true true true = true := by decide
example : eventTourismTasks false true true = false := by decide
```

</details>

### [拉萨市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570)

索引公布日 2021-09-08，施行日 2021-09-08。

> 第十二条　禁止养犬区不得饲养、繁殖、经营任何犬只。盲人、肢体重残人士等携带导盲犬等扶助犬的除外。

[第 12 条 · 禁止养犬区 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止养犬区。饲养、繁殖、经营与符合规定的携带扶助犬情形分别处理。 -/
inductive ProhibitedAreaActivity where
  | keeping | breeding | business | carryingQualifyingAssistanceDog

def prohibitedDogAreaViolation (inProhibitedArea : Bool) : ProhibitedAreaActivity → Bool
  | .keeping | .breeding | .business => inProhibitedArea
  | .carryingQualifyingAssistanceDog => false

theorem qualifyingAssistanceDogExempt :
    prohibitedDogAreaViolation true .carryingQualifyingAssistanceDog = false := rfl
example : prohibitedDogAreaViolation true .breeding = true := rfl
example : prohibitedDogAreaViolation false .keeping = false := rfl
```

</details>

> 第十三条　重点管理区实行犬只狂犬病强制免疫和养犬登记制度。一般管理区实行犬只狂犬病强制免疫制度。

[第 13 条 · 重点管理区与一般管理区 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区与一般管理区。区分强制免疫制度的地域适用范围和养犬登记制度的地域适用范围。 -/
inductive DogManagementArea where | key | ordinary | other

def mandatoryDogImmunizationRegime : DogManagementArea → Bool
  | .key | .ordinary => true
  | .other => false

def dogRegistrationRegime : DogManagementArea → Bool
  | .key => true
  | _ => false

theorem keyAreaHasBothRegimes :
    mandatoryDogImmunizationRegime .key = true ∧ dogRegistrationRegime .key = true := ⟨rfl, rfl⟩
example : mandatoryDogImmunizationRegime .ordinary = true := rfl
example : dogRegistrationRegime .ordinary = false := rfl
```

</details>

> 第十六条　养犬人应当在犬只出生满三个月起十五日内，携带犬只至农业农村部门设置或者委托的免疫点注射狂犬病疫苗，取得犬类免疫证明；已取得犬类免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只进行免疫。
> 鼓励养犬人为犬只按期服用预防寄生虫类药物。

[第 16 条 · 办理犬类免疫证明涉及的地点指定 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理犬类免疫证明涉及的地点指定。仅辨认农业农村部门设置或委托的免疫点。 -/
inductive RecognizedDogDocumentationSiteCase where
  | establishedByAgricultureDepartment
  | entrustedByAgricultureDepartment
  | neitherEstablishedNorEntrusted

def recognizedDogDocumentationSite : RecognizedDogDocumentationSiteCase → Bool
  | .establishedByAgricultureDepartment => true
  | .entrustedByAgricultureDepartment => true
  | .neitherEstablishedNorEntrusted => false

theorem recognizedDogDocumentationSiteIncludesEstablishedByAgricultureDepartment : recognizedDogDocumentationSite .establishedByAgricultureDepartment = true := rfl

example : recognizedDogDocumentationSite .entrustedByAgricultureDepartment = true := rfl
example : recognizedDogDocumentationSite .neitherEstablishedNorEntrusted = false := rfl
```

</details>

> 第十八条　个人申请养犬，应当符合下列条件：
> 1.  有合法身份证明；
> 2.  有完全民事行为能力；
> 3.  有固定住所；
> （四）饲养区域、饲养犬只的品种符合相关规定。

[第 18 条 · 个人申请养犬 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人申请养犬。将合法身份证明、完全民事行为能力、固定住所及区域和品种合规作为累计条件。 -/
def individualDogApplicationEligible
    (lawfulIdentity fullCivilCapacity fixedResidence compliantArea compliantBreed : Bool) : Bool :=
  lawfulIdentity && fullCivilCapacity && fixedResidence && compliantArea && compliantBreed

theorem allIndividualDogApplicationConditions : individualDogApplicationEligible true true true true true = true := rfl
example : individualDogApplicationEligible true true false true true = false := rfl
example : individualDogApplicationEligible true true true false true = false := rfl
```

</details>

> 第二十一条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前三十日内，持犬只免疫证明和养犬登记证到公安机关办理养犬登记延续手续。

[第 21 条 · 养犬登记证有效期和继续养犬的延续手续 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记证有效期和继续养犬的延续手续。有效期一年，延续由公安机关办理，使用距届满尚余日数表示届满前窗口。 -/
def dogRegistrationValidityYears : Nat := 1

def dogRenewalRequirements
    (daysUntilExpiry : Nat) (continuesKeeping immunizationCertificate registrationCertificate atPolice : Bool) : Bool :=
  continuesKeeping && decide (0 < daysUntilExpiry ∧ daysUntilExpiry ≤ 30) &&
    immunizationCertificate && registrationCertificate && atPolice

theorem dayThirtyWithinDogRenewalWindow : dogRenewalRequirements 30 true true true true = true := rfl
example : dogRenewalRequirements 1 true true true true = true := rfl
example : dogRenewalRequirements 31 true true true true = false := rfl
example : dogRenewalRequirements 0 true true true true = false := rfl
```

</details>

> 第二十四条　养犬人应当依法养犬、文明养犬、不得有下列行为：
> 1.  在住宅共用区域饲养犬只；
> 2.  干扰他人正常工作生活；
> 3.  放任、驱使犬只恐吓、伤害他人；
> 4.  影响公共卫生环境；
> 5.  虐待、遗弃犬只；
> 6.  擅自掩埋或者随意抛弃犬只尸体；
> 7.  伪造、变造、买卖养犬有关证件；
> 8.  法律、法规禁止的其他行为。
> 犬只因病死亡或者死因不明的，应当按照动物防疫相关规定处理。

[第 24 条 · 依法文明养犬的可独立确认的禁止行为 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法文明养犬的可独立确认的禁止行为。枚举住宅共用区域饲养、生活工作干扰、使犬恐吓或伤人、影响公共卫生、虐待遗弃及证件管理等禁止行为。 -/
inductive ListedProhibitedDogKeepingConductCase where
  | keepInSharedResidentialArea
  | disruptOrdinaryWorkOrLife
  | allowOrDirectDogToIntimidateOrHarm
  | affectPublicHygiene
  | abuseOrAbandonDog
  | buryWithoutApprovalOrDiscardCarcass
  | forgeAlterOrTradeDogDocumentation
  | otherwiseProhibitedByLaw
  | keepInPermittedArea

def listedProhibitedDogKeepingConduct : ListedProhibitedDogKeepingConductCase → Bool
  | .keepInSharedResidentialArea => true
  | .disruptOrdinaryWorkOrLife => true
  | .allowOrDirectDogToIntimidateOrHarm => true
  | .affectPublicHygiene => true
  | .abuseOrAbandonDog => true
  | .buryWithoutApprovalOrDiscardCarcass => true
  | .forgeAlterOrTradeDogDocumentation => true
  | .otherwiseProhibitedByLaw => true
  | .keepInPermittedArea => false

theorem listedProhibitedDogKeepingConductIncludesKeepInSharedResidentialArea : listedProhibitedDogKeepingConduct .keepInSharedResidentialArea = true := rfl

example : listedProhibitedDogKeepingConduct .otherwiseProhibitedByLaw = true := rfl
example : listedProhibitedDogKeepingConduct .keepInPermittedArea = false := rfl
```

</details>

> 第二十六条　禁止携犬进入下列场所和区域，盲人携带导盲犬和肢体重残人士携带扶助犬的除外：
> 1.  本条例规定的禁止养犬区；
> （二）图书馆、博物馆、纪念馆、体育场馆等公共文化体育场所。
> 前款规定以外其他场所的经营管理者，可以禁止携犬进入其经营管理场所，但应当设置明显标识。

[第 26 条 · 携犬进入受限场所 · 查看 Lean 形式化](拉萨市养犬管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬进入受限场所。禁养区和公共文体场所适用法定限制及指定扶助犬例外，其他场所采用管理决定和明显标识条件。 -/
inductive DogEntryVenue where | prohibitedDogArea | publicCulturalOrSportsVenue | other

def dogEntryProhibited (venue : DogEntryVenue)
    (qualifyingAssistanceDog operatorProhibits prominentSign : Bool) : Bool :=
  match venue with
  | .prohibitedDogArea | .publicCulturalOrSportsVenue => !qualifyingAssistanceDog
  | .other => operatorProhibits && prominentSign

theorem assistanceDogPublicVenueException :
    dogEntryProhibited .publicCulturalOrSportsVenue true false false = false := rfl
example : dogEntryProhibited .prohibitedDogArea false false false = true := rfl
example : dogEntryProhibited .other false true false = false := rfl
```

</details>

### [拉萨市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第五条　经依法批准的城乡规划，是城乡建设和规划管理的依据。
> 组织编制机关应当在城乡规划批准后一个月内，向社会公布，法律、行政法规规定不得公开的内容除外。

[第 5 条 · 规划依据与批准后的公布义务 · 查看 Lean 形式化](拉萨市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划依据与批准后的公布义务。依法批准的城乡规划作为城乡建设和规划管理依据，组织编制机关对依法可公开内容应在批准后一个月内公布。日期输入为相对已确定法定截止日的比较结果。 -/
inductive PlanningUse where
  | urbanRuralConstruction | planningAdministration | other

def servesAsPlanningBasis (lawfullyApproved : Bool) : PlanningUse → Bool
  | .urbanRuralConstruction | .planningAdministration => lawfullyApproved
  | .other => false

def publicationDutySatisfied
    (approved legallyNonpublic publishedByOrganization withinOneMonth : Bool) : Bool :=
  !approved || legallyNonpublic || (publishedByOrganization && withinOneMonth)

theorem confidentialContentExemptFromPublication (published timely : Bool) :
    publicationDutySatisfied true true published timely = true := rfl

example : (servesAsPlanningBasis true .planningAdministration && publicationDutySatisfied true false true true) = true := rfl
example : servesAsPlanningBasis false .urbanRuralConstruction = false := rfl
example : publicationDutySatisfied true false true false = false := rfl
```

</details>

> 第十条　规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护、军事设施保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。

[第 10 条 · 城市与镇总体规划中的民用强制性内容 · 查看 Lean 形式化](拉萨市城乡规划条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市与镇总体规划中的民用强制性内容。核对城市与镇总体规划中明列的民用强制性事项。 -/
def listedCivilPlanningRequirements
    (constructionLand publicFacilityLand water farmlandAndGreens environment heritage disaster : Bool) : Bool :=
  constructionLand && publicFacilityLand && water && farmlandAndGreens && environment && heritage && disaster

theorem waterSourcesAndSystemsRequired (land facilities farmland environment heritage disaster : Bool) :
    listedCivilPlanningRequirements land facilities false farmland environment heritage disaster = false := by
  simp [listedCivilPlanningRequirements]

example : listedCivilPlanningRequirements true true true true true true true = true := rfl
example : listedCivilPlanningRequirements true true true true true false true = false := rfl
```

</details>

> 第十三条　按照总体规划要求编制各行业专项规划。专项规划由自然资源行政主管部门组织编制的，报市、县人民政府审批；由相关部门组织编制的，经自然资源行政主管部门组织审查后，报市、县人民政府审批。

[第 13 条 · 行业专项规划编制与报批 · 查看 Lean 形式化](拉萨市城乡规划条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业专项规划编制与报批。各行业专项规划编制须符合总体规划要求并报市、县人民政府审批，其他相关部门组织编制时须先由自然资源行政主管部门组织审查。 -/
def sectorPlanningProcedure
    (followsOverallPlan organizedByNaturalResources reviewedBeforeSubmission submittedForGovernmentApproval : Bool) : Bool :=
  followsOverallPlan && (organizedByNaturalResources || reviewedBeforeSubmission) && submittedForGovernmentApproval

theorem otherDepartmentNeedsPriorReview (follows submitted : Bool) :
    sectorPlanningProcedure follows false false submitted = false := by
  simp [sectorPlanningProcedure]

example : sectorPlanningProcedure true true false true = true := rfl
example : sectorPlanningProcedure true false true false = false := rfl
```

</details>

### [拉萨市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b)

索引公布日 2026-03-30，施行日 2026-05-01。

> 第二十七条　燃放烟花爆竹，应当在市、县（区）人民政府允许燃放的地点、时段内适度燃放。
> 燃放烟花爆竹，应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放烟花爆竹。

[第 27 条 · 市、县（区）人民政府允许的地点和时段 · 查看 Lean 形式化](拉萨市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府允许的地点和时段。判断活动是否同时落在政府允许的地点和时段。 -/
def withinGovernmentApprovedPlaceAndTime (placeApproved timeApproved : Bool) : Bool :=
  placeApproved && timeApproved

theorem approvedLocationStillNeedsApprovedTime :
    withinGovernmentApprovedPlaceAndTime true false = false := rfl

example : withinGovernmentApprovedPlaceAndTime true true = true := by decide
example : withinGovernmentApprovedPlaceAndTime false true = false := by decide
```

</details>

> 第四十一条　本条例自2026年5月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [拉萨市塑料购物袋管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb)

索引公布日 2021-09-08，施行日 2021-09-08。

> 第三条　本条例所称塑料购物袋，包括超薄塑料购物袋（厚度小于0.025毫米）和非超薄塑料购物袋（厚度大于或者等于0.025毫米）。

[第 3 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市塑料购物袋管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。以微米表示厚度，25 微米起属于非超薄塑料购物袋 -/
def isUltrathin (micrometers : Rat) : Bool := decide (micrometers < 25)

theorem boundaryIsNotUltrathin : isUltrathin 24 = true ∧ isUltrathin 25 = false := by decide

example : isUltrathin 20 = true := by decide
example : isUltrathin 26 = false := by decide
```

</details>

> 第十五条　知道或者应当知道属于本条例禁止生产、销售、使用的超薄塑料购物袋而为其提供运输、仓储等便利条件的，由县级以上公安部门协助市场监督管理部门没收全部运输、仓储的收入，并处违法收入百分之五十以上三倍以下的罚款。

[第 15 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市塑料购物袋管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。对明知或应知禁用超薄袋而提供运输仓储等便利的行为按违法收入的50%至300%罚款 -/
def validFinePercentage (percent : Rat) : Bool := decide (50 ≤ percent ∧ percent ≤ 300)

theorem fineHasInclusiveBounds : validFinePercentage 50 = true ∧ validFinePercentage 300 = true := by decide

example : validFinePercentage 150 = true := by decide
example : validFinePercentage 301 = false := by decide
```

</details>

### [拉萨市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e)

索引公布日 2019-11-30，施行日 2019-12-04。

> 第二十条　集会、游行、示威在国家机关、军事机关、金融机关、邮电部门以及广播电台、电视台、新闻单位、看守所、外国驻拉萨领馆等单位所在地举行或者经过时，为了维持秩序，主管机关可以在附近设置临时警戒线，未经人民警察许可，不得逾越。

[第 20 条 · 权限与许可条件 · 查看 Lean 形式化](拉萨市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权限与许可条件。主管机关在集会游行示威于列举单位所在地举行或经过时，为维持秩序可设临时警戒线；逾越需人民警察许可。 -/
def temporaryOrderAuthority20 (competentAuthority coveredAssembly nearListedInstitution maintainOrder : Bool) : Bool := competentAuthority && coveredAssembly && nearListedInstitution && maintainOrder
theorem temporaryOrderAuthority20Positive : temporaryOrderAuthority20 true true true true = true := rfl
example : temporaryOrderAuthority20 true true true true = true := rfl
example : temporaryOrderAuthority20 true true false true = false := rfl
def prohibitedCrossing20 (temporaryLine crossing policePermission : Bool) : Bool :=
  temporaryLine && crossing && !policePermission
example : prohibitedCrossing20 true true false = true := rfl
example : prohibitedCrossing20 true true true = false := rfl
```

</details>

### [拉萨市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第三条　市容环境卫生工作实行统一领导、分级负责、部门管理、公众参与、社会监督相结合的原则。

[第 3 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。市容环境卫生管理结合统一领导、分级负责、部门管理、公众参与和社会监督 -/
def followsManagementPrinciples (leadership levels departments publicParticipation oversight : Bool) : Bool := leadership && levels && departments && publicParticipation && oversight

theorem publicParticipationIsRequired : followsManagementPrinciples true true true false true = false := by decide

example : followsManagementPrinciples true true true true true = true := by decide
example : followsManagementPrinciples true false true true true = false := by decide
```

</details>

> 第五条　市、县（区）城市管理执法部门按照职责，依照本条例对市容环境卫生违法行为实施行政处罚。

[第 5 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市市容环境卫生管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。市县区城管执法部门依照条例在职责范围内实施行政处罚 -/
def canImposePenalty (cityOrCountyDepartment assignedDuty underOrdinance : Bool) : Bool := cityOrCountyDepartment && assignedDuty && underOrdinance

theorem penaltyRequiresAssignedDuty : canImposePenalty true false true = false := by decide

example : canImposePenalty true true true = true := by decide
example : canImposePenalty false true true = false := by decide
```

</details>

> 第四十四条　产生工业垃圾、医用垃圾以及易燃、易爆、剧毒、放射性等有毒、有害废弃物的，相关单位和个人应当按照国家有关规定妥善处置，不得混入生活垃圾收集站和垃圾消纳场所。

[第 44 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市市容环境卫生管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。工业垃圾不得混入生活垃圾收集站或垃圾消纳场所 -/
def industrialWasteComplies (industrialWaste keptOutOfDomesticSites : Bool) : Bool := !industrialWaste || keptOutOfDomesticSites

theorem industrialWasteRequiresSeparation : industrialWasteComplies true false = false := by decide

example : industrialWasteComplies true true = true := by decide
example : industrialWasteComplies true false = false := by decide
```

</details>

### [拉萨市拉鲁湿地国家级自然保护区管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2)

索引公布日 2019-11-30，施行日 2019-12-04。

> 第三条　拉鲁湿地国家级自然保护区(以下简称自然保护区)位于西藏自治区拉萨市境内，具体范围和界线以国务院批准的文件为准。

[第 3 条 · 原文所列条件 · 查看 Lean 形式化](拉萨市拉鲁湿地国家级自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文所列条件。拉鲁湿地保护区位于拉萨市，具体范围和界线以国务院批准文件为准 -/
def withinReserve (inLhasa withinApprovedBoundary : Bool) : Bool := inLhasa && withinApprovedBoundary

theorem approvedBoundaryControls : withinReserve true false = false := by decide

example : withinReserve true true = true := by decide
example : withinReserve false true = false := by decide
```

</details>

### [拉萨市拉鲁湿地管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498)

索引公布日 2010-07-30。

> 第一条　为了保护城市生态系统功能和生物多样性，实现自然资源的可持续利用，加强对拉鲁湿地国家级自然保护区的保护和管理，根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》、《西藏自治区实施〈中华人民共和国自然保护区条例〉办法，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举保护、管理及可持续利用方面的目的。 -/
def wetlandPurpose (item : String) : Bool :=
  ["保护城市生态系统功能", "保护生物多样性", "自然资源可持续利用", "加强保护区保护和管理"].contains item

theorem wetlandPurposeRecognizes : wetlandPurpose "保护城市生态系统功能" = true := by decide

example : wetlandPurpose "保护城市生态系统功能" = true := by decide
example : wetlandPurpose "开发商业地产" = false := by decide
```

</details>

> 第二条　在拉萨市拉鲁湿地国家级自然保护区（以下简称保护区）及其水源区从事各项活动，应当遵守本条例。

[第 2 条 · 地域适用 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用。在保护区或水源区从事活动须遵守本条例。 -/
def wetlandRulesApply (reserve sourceArea : Bool) : Bool :=
  reserve || sourceArea

theorem wetlandRulesApplyApplies : wetlandRulesApply false true = true := by decide

example : wetlandRulesApply false true = true := by decide
example : wetlandRulesApply false false = false := by decide
```

</details>

> 第三条　保护区位于拉萨市区西北、东至曲米路，南至中干渠当热路，北至岗底斯山脊分水岭，西至北京西路（湿地公园）与岗底斯山交汇处。水源区包括北干渠、中干渠、南干渠以及流沙河。具体以《拉萨市总体规划》确定的界限为准。

[第 3 条 · 水源区列举 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源区列举。水源区列举四处水系，具体界限以总体规划为准。 -/
def listedSourceWater (item : String) : Bool :=
  ["北干渠", "中干渠", "南干渠", "流沙河"].contains item

theorem listedSourceWaterRecognizes : listedSourceWater "流沙河" = true := by decide

example : listedSourceWater "流沙河" = true := by decide
example : listedSourceWater "曲米路" = false := by decide
```

</details>

> 第七条　任何单位和个人都有对保护区及其水源区环境和自然资源的保护义务，并有对侵占、破坏保护区的单位和个人进行举报。

[第 7 条 · 保护义务和举报 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护义务和举报。单位和个人保护环境与自然资源，并可举报侵占、破坏保护区的行为。 -/
def reportableWetlandConduct (item : String) : Bool :=
  ["侵占保护区", "破坏保护区"].contains item

theorem reportableWetlandConductRecognizes : reportableWetlandConduct "侵占保护区" = true := by decide

example : reportableWetlandConduct "侵占保护区" = true := by decide
example : reportableWetlandConduct "遵守保护义务" = false := by decide
```

</details>

> 第十六条　违反本条例有下列行为的单位和个人，由市环境保护主管部门予以处罚：
> （一）擅自移动、破坏保护区界标、标志的，责令限期恢复原状，并处以100元以上5000元以下罚款；
> （二）擅自进入保护区或者经批准进入保护区而不服从管理的，每人次处以300元以上1000元以下罚款；
> （三）经批准在保护区内从事科学研究、教学、实习、采集标本等活动，应当提供活动成果备案，如不提供活动副本备案的，没收其所有活动成果，并处以100元以上5000元以下罚款
> （四）在自然保护区进行捕捞、狩猎、开垦、烧荒、开矿、挖沙等活动的处以300元以上1000元以下罚款；

[第 16 条 · 行政处罚幅度 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚幅度。按行为类别区分两档罚款。界标标志类同时责令限期恢复，成果未备案类同时没收活动成果。 -/
inductive WetlandOffense
  | boundaryMarker | unauthorizedEntry | disobeyManagement | missingFiling | prohibitedActivity
  deriving DecidableEq

def fineBounds : WetlandOffense → Nat × Nat
  | .boundaryMarker | .missingFiling => (100, 5000)
  | .unauthorizedEntry | .disobeyManagement | .prohibitedActivity => (300, 1000)

def fineInBounds (offense : WetlandOffense) (yuan : Nat) : Bool :=
  let (lower, upper) := fineBounds offense
  decide (lower ≤ yuan ∧ yuan ≤ upper)

theorem entryFineBounds : fineBounds .unauthorizedEntry = (300, 1000) := rfl

example : fineInBounds .missingFiling 5000 = true := by decide
example : fineInBounds .prohibitedActivity 1001 = false := by decide
```

</details>

> 第十八条　本条例未设定对违反水源区有关规定的处罚，应当依照相关法律、法规规定进行处罚。

[第 18 条 · 水源区罚则衔接 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源区罚则衔接。违反水源区规定且条例未设处罚时，依有关法律法规处罚。 -/
def referSourceAreaPenalty (sourceAreaViolation localPenalty : Bool) : Bool :=
  sourceAreaViolation && !localPenalty

theorem referSourceAreaPenaltyApplies : referSourceAreaPenalty true false = true := by decide

example : referSourceAreaPenalty true false = true := by decide
example : referSourceAreaPenalty true true = false := by decide
```

</details>

> 第十九条　妨碍保护区管理人员执行公务的，依照《中华人民共和国治安管理处罚法》给予处罚。

[第 19 条 · 治安处罚转引 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安处罚转引。妨碍保护区管理人员执行公务时转引治安管理处罚法。 -/
def publicDutyPenaltyReferral (item : String) : Bool :=
  ["妨碍保护区管理人员执行公务"].contains item

theorem publicDutyPenaltyReferralRecognizes : publicDutyPenaltyReferral "妨碍保护区管理人员执行公务" = true := by decide

example : publicDutyPenaltyReferral "妨碍保护区管理人员执行公务" = true := by decide
example : publicDutyPenaltyReferral "配合执行公务" = false := by decide
```

</details>

> 第二十二条　本条例自2010年9月1日起实行。
> —6—
> —5—

[第 22 条 · 施行日期 · 查看 Lean 形式化](拉萨市拉鲁湿地管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。以年月日为有效日期输入，按序比较2010年9月1日。 -/
def wetlandInForceFrom (year month day : Nat) : Bool :=
  decide (20100901 ≤ year * 10000 + month * 100 + day)

theorem wetlandInForceFromApplies : wetlandInForceFrom 2010 9 1 = true := by decide

example : wetlandInForceFrom 2010 9 1 = true := by decide
example : wetlandInForceFrom 2010 8 31 = false := by decide
```

</details>

### [拉萨市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507)

索引公布日 2022-01-25，施行日 2022-01-25。

> 第十条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
> 1.  着装得体整洁，不在公共场所赤膊；
> ```{=html}
> <!-- --
> ```
> 2.  等候服务依次排队，主动礼让老、弱、病、残、
> 孕、幼；
> （三）在公共场所和公共交通工具内合理设置电子设备音量；
> （四）不在公共场所躺卧、踩踏座椅，不以言语和举止侮辱、挑衅他人；
> （五）维护市容整洁，不违规占道经营、摆摊设点；
> （六）其他维护公共场所秩序的行为规范。

[第 10 条 · 维护公共场所秩序 · 查看 Lean 形式化](拉萨市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护公共场所秩序。标记明确列举的违规行为，保留其他规范的适用空间。 -/
inductive ListedPublicOrderViolationCase where
  | publicShirtlessness
  | queueJumping
  | failureToYieldToListedPerson
  | unreasonableDeviceVolumeInPublicOrTransit
  | lyingInPublic
  | steppingOnSeatInPublic
  | insultingOrProvokingOthers
  | unlawfulRoadsideBusinessOrStall
  | waitingInOrder

def listedPublicOrderViolation : ListedPublicOrderViolationCase → Bool
  | .publicShirtlessness => true
  | .queueJumping => true
  | .failureToYieldToListedPerson => true
  | .unreasonableDeviceVolumeInPublicOrTransit => true
  | .lyingInPublic => true
  | .steppingOnSeatInPublic => true
  | .insultingOrProvokingOthers => true
  | .unlawfulRoadsideBusinessOrStall => true
  | .waitingInOrder => false

theorem listedPublicOrderViolationIncludesPublicShirtlessness : listedPublicOrderViolation .publicShirtlessness = true := rfl

example : listedPublicOrderViolation .unlawfulRoadsideBusinessOrStall = true := rfl
example : listedPublicOrderViolation .waitingInOrder = false := rfl
```

</details>

> 第十八条　在维护餐饮文明方面，应当遵守下列文明行为规范:
> （一）杜绝食品浪费，践行"光盘行动"；
> （二）推行分餐制，使用公筷公勺；
> （三）不酗酒喧哗；
> （四）其他维护餐饮文明的行为规范。

[第 18 条 · 维护餐饮文明 · 查看 Lean 形式化](拉萨市文明行为促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护餐饮文明。标记明确列举的文明餐饮行为。 -/
inductive ListedDiningPracticeCase where
  | preventFoodWasteAndClearPlate
  | serveSeparatePortionsAndUseCommunalUtensils
  | avoidDrunkenNoise
  | wasteFood

def listedDiningPractice : ListedDiningPracticeCase → Bool
  | .preventFoodWasteAndClearPlate => true
  | .serveSeparatePortionsAndUseCommunalUtensils => true
  | .avoidDrunkenNoise => true
  | .wasteFood => false

theorem listedDiningPracticeIncludesPreventFoodWasteAndClearPlate : listedDiningPractice .preventFoodWasteAndClearPlate = true := rfl

example : listedDiningPractice .avoidDrunkenNoise = true := rfl
example : listedDiningPractice .wasteFood = false := rfl
```

</details>

> 第十九条　本市倡导下列文明行为：
> （一）无偿献血、自愿捐献造血干细胞、人体组织和器官；
> （二）具备急救技能的公民，对需要急救的人员实施紧急现场救护；
> （三）积极参与扶老救孤、济困赈灾、助学助残、扶贫帮困、医疗救助等公益活动；
> （四）践行节约适度、绿色低碳、文明健康的生产生活和消费方式；
> （五）文明节俭操办婚丧嫁娶和节庆等事宜；
> （六）文明、理性煨桑，不乱挂经幡。

[第 19 条 · 本市文明行为倡导中可独立确认的非医疗事项 · 查看 Lean 形式化](拉萨市文明行为促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市文明行为倡导中可独立确认的非医疗事项。对应第三项中的非医疗公益活动和第四至第六项。 -/
inductive ListedNonmedicalCivicPracticeCase where
  | careForElderlyAndOrphans
  | disasterAndHardshipRelief
  | educationalAndDisabilityAssistance
  | povertyAndHardshipAssistance
  | frugalGreenHealthyProductionLivingAndConsumption
  | frugalCivilCeremoniesAndFestivities
  | civilRationalSangOfferingAndOrderlyPrayerFlags
  | wastefulCelebration

def listedNonmedicalCivicPractice : ListedNonmedicalCivicPracticeCase → Bool
  | .careForElderlyAndOrphans => true
  | .disasterAndHardshipRelief => true
  | .educationalAndDisabilityAssistance => true
  | .povertyAndHardshipAssistance => true
  | .frugalGreenHealthyProductionLivingAndConsumption => true
  | .frugalCivilCeremoniesAndFestivities => true
  | .civilRationalSangOfferingAndOrderlyPrayerFlags => true
  | .wastefulCelebration => false

theorem listedNonmedicalCivicPracticeIncludesCareForElderlyAndOrphans : listedNonmedicalCivicPractice .careForElderlyAndOrphans = true := rfl

example : listedNonmedicalCivicPractice .civilRationalSangOfferingAndOrderlyPrayerFlags = true := rfl
example : listedNonmedicalCivicPractice .wastefulCelebration = false := rfl
```

</details>

> 第二十五条　市精神文明建设指导机构和有关部门应当定期组织开展"道德模范"等文明行为先进人物推选活动，举办各类对文明行为促进有示范作用的典型发布会和人物故事分享会等宣传活动。

[第 25 条 · 市精神文明建设指导机构和有关部门的定期组织事项 · 查看 Lean 形式化](拉萨市文明行为促进条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市精神文明建设指导机构和有关部门的定期组织事项。区分先进人物推选、示范性的典型发布和人物故事分享。 -/
inductive ListedPeriodicCivicPromotionCase where
  | roleModelSelection
  | exemplaryPracticePresentation
  | roleModelStorySharing
  | unrelatedEvent

def listedPeriodicCivicPromotion : ListedPeriodicCivicPromotionCase → Bool
  | .roleModelSelection => true
  | .exemplaryPracticePresentation => true
  | .roleModelStorySharing => true
  | .unrelatedEvent => false

theorem listedPeriodicCivicPromotionIncludesRoleModelSelection : listedPeriodicCivicPromotion .roleModelSelection = true := rfl

example : listedPeriodicCivicPromotion .roleModelStorySharing = true := rfl
example : listedPeriodicCivicPromotion .unrelatedEvent = false := rfl
```

</details>

### [拉萨市机动车停车场条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6)

2024年7月24日通过，2024年7月31日西藏自治区人大常委会批准。

> 第七条　市城市管理主管部门应当会同公安机关交通管理、交通运输、住房和城乡建设、发展改革和自然资源等主管部门组织编制机动车停车场专项规划，报市人民政府批准后实施。
> 任何单位和个人不得随意变更机动车停车场专项规划。确需变更的，应当报市人民政府批准，但不得减少停车泊位总数。

[第 7 条 · 第二款 · 查看 Lean 形式化](拉萨市机动车停车场条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def amendmentMeetsRule (beforeSpaces afterSpaces : Nat) (approved : Bool) : Prop :=
  approved = true ∧ beforeSpaces ≤ afterSpaces

theorem unchanged_total_iff (spaces : Nat) (approved : Bool) :
    amendmentMeetsRule spaces spaces approved ↔ approved = true := by
  simp [amendmentMeetsRule]

example : amendmentMeetsRule 80 80 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 79 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 81 false := by unfold amendmentMeetsRule; decide
```

</details>

### [拉萨市民族团结进步条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89)

索引公布日 2023-09-22，施行日 2023-11-01。

> 第一条　为了全面深入推进民族团结进步事业，巩固和发展平等团结互助和谐的社会主义民族关系，铸牢中华民族共同体意识，在着力创建全国民族团结进步模范区上当好排头兵，根据宪法以及《西藏自治区民族团结进步模范区创建条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](拉萨市民族团结进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举民族团结进步、民族关系、中华民族共同体意识和模范区创建目的。 -/
def unityPurpose (item : String) : Bool :=
  ["全面深入推进民族团结进步事业", "巩固和发展平等团结互助和谐的社会主义民族关系", "铸牢中华民族共同体意识", "在着力创建全国民族团结进步模范区上当好排头兵"].contains item

theorem unityPurposeRecognizes : unityPurpose "铸牢中华民族共同体意识" = true := by decide

example : unityPurpose "铸牢中华民族共同体意识" = true := by decide
example : unityPurpose "调整会议日程" = false := by decide
```

</details>

> 第五条　推进民族团结进步事业，实行党委统一领导、人大依法监督、政府全面负责、民族事务主管部门履职尽责、各部门通力合作、全社会共同参与的工作机制。

[第 5 条 · 工作机制 · 查看 Lean 形式化](拉萨市民族团结进步条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。按条文列举各方在工作机制中的作用。 -/
def unityMechanism (item : String) : Bool :=
  ["党委统一领导", "人大依法监督", "政府全面负责", "民族事务主管部门履职尽责", "各部门通力合作", "全社会共同参与"].contains item

theorem unityMechanismRecognizes : unityMechanism "政府全面负责" = true := by decide

example : unityMechanism "政府全面负责" = true := by decide
example : unityMechanism "人大全面负责" = false := by decide
```

</details>

> 第十条　市、县（区）人民政府一般每三年召开一次民族团结进步表彰大会，对在民族团结进步事业中作出显著成绩的单位（集体）和个人给予表彰奖励。

[第 10 条 · 表彰大会及对象 · 查看 Lean 形式化](拉萨市民族团结进步条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰大会及对象。市、县（区）政府一般每三年召开一次表彰大会，对显著成绩的单位、集体和个人予以表彰奖励。 -/
def commendationSchedule (intervalYears : Nat) : Bool :=
  intervalYears == 3

def commendationEligible (recipient : String) (notableAchievement : Bool) : Bool :=
  ["单位", "集体", "个人"].contains recipient && notableAchievement

theorem ordinaryCommendationInterval : commendationSchedule 3 = true := by decide

example : commendationEligible "集体" true = true := by decide
example : commendationEligible "个人" false = false := by decide
```

</details>

### [拉萨市水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第十条　河道、湖泊、沼泽管理范围的划定：
> 有堤防的河道，其管理范围为两堤之间的水域、沙洲、滩地（包括可耕地）、行洪区、滞洪区、两岸堤防及护堤地。无堤防的河道，其管理范围为水域、沙洲、滩地及根据历史最高洪水位或设计洪水位确定。
> 湖泊、沼泽的管理范围为湖泊、沼泽的水域、蓄洪区、滞洪区。

[第 10 条 · 河道、湖泊和沼泽管理范围 · 查看 Lean 形式化](拉萨市水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道、湖泊和沼泽管理范围。按水体类别、堤防及无堤防河段的获认定洪水位边界区分管理范围。 -/
inductive WaterBody where
  | embankedRiver | unembankedRiver | lake | marsh

inductive ManagedFeature where
  | water | sandbank | beach | floodConveyance | floodDetention
  | embankment | embankmentProtection | floodStorage | floodLevelArea

def managedWaterArea : WaterBody → ManagedFeature → Bool → Bool → Bool
  | .embankedRiver, .water, betweenDikes, _
  | .embankedRiver, .sandbank, betweenDikes, _
  | .embankedRiver, .beach, betweenDikes, _ => betweenDikes
  | .embankedRiver, .floodConveyance, _, _
  | .embankedRiver, .floodDetention, _, _
  | .embankedRiver, .embankment, _, _
  | .embankedRiver, .embankmentProtection, _, _ => true
  | .unembankedRiver, .water, _, _
  | .unembankedRiver, .sandbank, _, _
  | .unembankedRiver, .beach, _, _ => true
  | .unembankedRiver, .floodLevelArea, _, withinEstablishedFloodLevel => withinEstablishedFloodLevel
  | .lake, .water, _, _
  | .lake, .floodStorage, _, _
  | .lake, .floodDetention, _, _
  | .marsh, .water, _, _
  | .marsh, .floodStorage, _, _
  | .marsh, .floodDetention, _, _ => true
  | _, _, _, _ => false

theorem unembankedFloodBoundary : managedWaterArea .unembankedRiver .floodLevelArea false true = true := rfl
example : managedWaterArea .embankedRiver .beach true false = true := rfl
example : managedWaterArea .embankedRiver .beach false false = false := rfl
```

</details>

> 第二十八条　在水利工程防洪、排涝范围内直接受益的单位和个人，根据受益大小，按规定向水利工程管理单位缴纳水利工程维护管理费。
> 水利工程维护管理费及水费主要用于水利工程的养护、维修及更新。

[第 28 条 · 在水利工程防洪、排涝范围内直接受益的单位与个人 · 查看 Lean 形式化](拉萨市水利工程管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在水利工程防洪、排涝范围内直接受益的单位与个人。表示缴费适用条件及维护管理费和水费的主要用途。 -/
def paysMaintenanceFee (inFloodProtectionOrDrainageArea directlyBenefits : Bool) : Bool :=
  inFloodProtectionOrDrainageArea && directlyBenefits

inductive WaterFeeUse where
  | upkeep | repair | renewal | unrelated

def principalWaterFeeUse : WaterFeeUse → Bool
  | .upkeep | .repair | .renewal => true
  | .unrelated => false

theorem directBeneficiaryPaysMaintenanceFee : paysMaintenanceFee true true = true := rfl
example : principalWaterFeeUse .renewal = true := rfl
example : paysMaintenanceFee true false = false := rfl
```

</details>

> 第二十九条　违反本条例第二十五条规定的，由水行政主管部门责令其停止违法行为，限期排除阻碍或采取其他补救措施，并按以下标准罚款：
> （一）违反本条例第二十五条第（一）项规定的，处以2000元以下的罚款；
> （二）违反本条例第二十五条第（二）、（三）项规定的，处以3000元以上8000元以下的罚款；
> （三）违反本条例第二十五条第（四）项规定，有违法所得的，除没收违法所得外，处以5000元以上10000元以下的罚款；
> （四）违反本条例第二十五条第（五）、（六）、（七）项规定的，处以5000元以上10000元以下的罚款；

[第 29 条 · 违反第二十五条列举事项的处理 · 查看 Lean 形式化](拉萨市水利工程管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十五条列举事项的处理。区分水行政主管部门责令事项、罚款区间和第四项有违法所得时的没收。 -/
def waterAuthorityOrdersCessationAndRemedy (item : Nat) : Bool :=
  1 ≤ item && item ≤ 7

def waterViolationFineRange (item : Nat) (unlawfulProceeds : Bool) : Option (Nat × Nat) :=
  match item with
  | 1 => some (0, 2000)
  | 2 | 3 => some (3000, 8000)
  | 4 => if unlawfulProceeds then some (5000, 10000) else none
  | 5 | 6 | 7 => some (5000, 10000)
  | _ => none

def waterViolationConfiscation (item : Nat) (unlawfulProceeds : Bool) : Bool :=
  item == 4 && unlawfulProceeds

theorem fourthItemWithProceeds :
    waterViolationFineRange 4 true = some (5000, 10000) ∧ waterViolationConfiscation 4 true = true :=
  ⟨rfl, rfl⟩
example : waterAuthorityOrdersCessationAndRemedy 7 = true := rfl
example : waterViolationFineRange 4 false = none := rfl
```

</details>

> 第三十二条　在水利工程管理范围内从事生产经营活动的单位和个人，违反本条例第二十一条规定，危害防洪滞洪功能正常发挥的，责令其纠正违法行为，采取补救措施，赔偿损失，有违法所得的，没收违法所得。

[第 32 条 · 水利工程管理范围内从事生产经营的单位和个人 · 查看 Lean 形式化](拉萨市水利工程管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程管理范围内从事生产经营的单位和个人。适用纠正、补救和赔偿须同时满足第二十一条违反与防洪滞洪功能受危害，另据违法所得决定没收。 -/
def ordersCorrectionRemedyAndCompensation
    (inManagedArea businessActivity violatesArticle21 impairsFloodFunction : Bool) : Bool :=
  inManagedArea && businessActivity && violatesArticle21 && impairsFloodFunction

def confiscatesBusinessProceeds
    (inManagedArea businessActivity violatesArticle21 impairsFloodFunction unlawfulProceeds : Bool) : Bool :=
  ordersCorrectionRemedyAndCompensation inManagedArea businessActivity violatesArticle21 impairsFloodFunction &&
    unlawfulProceeds

theorem confiscationForObstructiveBusiness : confiscatesBusinessProceeds true true true true true = true := rfl
example : ordersCorrectionRemedyAndCompensation true true true true = true := rfl
example : confiscatesBusinessProceeds true true true false true = false := rfl
```

</details>

### [拉萨市爱国卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第一条　为了继承和发扬爱国卫生运动优良传统，全面改善人居环境，提升人民群众健康素养和健康水平，推进健康拉萨建设，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举爱国卫生传统、人居环境、健康素养和健康拉萨建设方面的目的。 -/
def sanitationPurpose (item : String) : Bool :=
  ["继承和发扬爱国卫生运动优良传统", "全面改善人居环境", "提升人民群众健康素养和健康水平", "推进健康拉萨建设"].contains item

theorem sanitationPurposeRecognizes : sanitationPurpose "全面改善人居环境" = true := by decide

example : sanitationPurpose "全面改善人居环境" = true := by decide
example : sanitationPurpose "审批建设用地" = false := by decide
```

</details>

> 第六条　每年四月“全国爱国卫生月”期间，本市集中组织开展爱国卫生系列活动。

[第 6 条 · 年度集中活动 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度集中活动。全国爱国卫生月期间，本市集中组织爱国卫生系列活动。 -/
def annualCampaignMonth (month : Nat) : Bool :=
  month == 4

theorem annualCampaignMonthApplies : annualCampaignMonth 4 = true := by decide

example : annualCampaignMonth 4 = true := by decide
example : annualCampaignMonth 5 = false := by decide
```

</details>

> 第十八条　市、县（区）人民政府应当制定和实施健康教育与健康促进工作规划，加强健康教育与健康促进人才和网络建设，组织全社会开展健康教育与健康促进活动。
> 市、县（区）卫生健康主管部门应当组织开展健康教育与健康促进工作，加强对传染病、慢性病等疾病防治的宣传教育，普及卫生健康知识，及时向公众发布疾病及相关防治信息。

[第 18 条 · 健康教育职责 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康教育职责。列举市、县（区）政府及卫生健康主管部门的公共教育、规划与发布职责。 -/
def healthEducationDuty (item : String) : Bool :=
  ["政府制定和实施健康教育与健康促进工作规划", "政府加强人才和网络建设", "政府组织全社会开展活动", "卫生健康主管部门组织健康教育与健康促进", "卫生健康主管部门加强疾病防治宣传教育", "卫生健康主管部门普及卫生健康知识", "卫生健康主管部门及时发布疾病及相关防治信息"].contains item

theorem healthEducationDutyRecognizes : healthEducationDuty "政府加强人才和网络建设" = true := by decide

example : healthEducationDuty "政府加强人才和网络建设" = true := by decide
example : healthEducationDuty "政府审批医疗器械" = false := by decide
```

</details>

> 第二十条　健康教育和健康促进包括以下活动：
> （一）市、县（区）人民政府应当加强健康公园、健康步道、健康场馆等场所的建设、管理和维护，提高公共健身设施利用率，组织开展形式多样的健身活动；
> （二）国家机关、企业事业单位、社会团体和其他组织应当组织开展符合人群特点的健身和体育竞赛活动，培养职工自我保健能力，鼓励用人单位开展健康知识普及、健康检查和健康指导；
> （三）村（居）民委员会应当定期组织开展卫生大扫除、清洁家园、清洁村庄（社区）等活动，发动群众做好家庭及周边环境卫生，推动爱国卫生运动融入群众日常生活；
> （四）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在提供医疗卫生服务时，对患者开展健康教育；
> （五）学校、托育机构应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的行为习惯和生活方式；
> （六）报刊、广播、电视、网络等媒体应当开设健康知识和健康教育栏目，发布健康公益广告，开展健康知识宣传；
> （七）车站、广场、公园、商场、集贸市场等人员密集的公共场所应当通过设置宣传栏、电子屏等多种形式开展健康知识宣传。

[第 20 条 · 活动分类 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动分类。列举各组织和各场所的健康促进与公共教育活动。 -/
def healthPromotionActivity (item : String) : Bool :=
  ["政府建设管理维护公共健身场所并组织健身活动", "单位组织健身及体育竞赛", "村居委会定期组织清洁活动", "医疗卫生机构面向患者开展健康教育", "学校和托育机构开展健康教育", "媒体开设健康知识和教育栏目", "人员密集公共场所宣传健康知识"].contains item

theorem healthPromotionActivityRecognizes : healthPromotionActivity "村居委会定期组织清洁活动" = true := by decide

example : healthPromotionActivity "村居委会定期组织清洁活动" = true := by decide
example : healthPromotionActivity "商场开展行政处罚" = false := by decide
```

</details>

> 第二十一条　公民应当树立自己是健康第一责任人意识，尊重他人的健康权利和利益，不得损害他人健康和社会公共利益，并遵守下列行为规范：
> （一）保持个人和家庭卫生，维护公共场所卫生，不随地吐痰、不乱扔垃圾；
> （二）增强节约意识，养成简约适度、绿色低碳的生活方式；
> （三）推行文明用餐，合理膳食，公筷分餐；
> （四）法律、法规规定应当遵守的其他行为规范。

[第 21 条 · 公民行为规范 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民行为规范。列举卫生、节约、文明用餐及其他法定行为规范。 -/
def citizenHealthConduct (item : String) : Bool :=
  ["保持个人和家庭卫生", "维护公共场所卫生", "不随地吐痰", "不乱扔垃圾", "养成简约适度绿色低碳生活方式", "合理膳食", "公筷分餐", "遵守其他法定行为规范"].contains item

theorem citizenHealthConductRecognizes : citizenHealthConduct "公筷分餐" = true := by decide

example : citizenHealthConduct "公筷分餐" = true := by decide
example : citizenHealthConduct "随地吐痰" = false := by decide
```

</details>

> 第二十五条　市、县（区）人民政府应当组织落实本辖区病媒生物防控工作，将其纳入环境卫生综合整治范畴。

[第 25 条 · 政府组织职责 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织职责。市、县（区）政府组织落实防控工作并纳入环境卫生综合整治。 -/
def environmentalGovernanceDuty (item : String) : Bool :=
  ["组织落实辖区工作", "纳入环境卫生综合整治"].contains item

theorem environmentalGovernanceDutyRecognizes : environmentalGovernanceDuty "纳入环境卫生综合整治" = true := by decide

example : environmentalGovernanceDuty "纳入环境卫生综合整治" = true := by decide
example : environmentalGovernanceDuty "转交媒体审批" = false := by decide
```

</details>

> 第二十六条　市、县（区）卫生健康主管部门应当根据当地病媒生物活动规律，定期开展密度控制水平监测与评估，组织集中、统一的病媒生物防控活动。
> 病媒生物防控采取以环境治理为主、药物防制为辅的综合防控措施，消除病媒生物孳生环境。

[第 26 条 · 卫生健康主管部门职责 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康主管部门职责。形式化市、县（区）卫生健康主管部门的定期监测评估和组织活动职责。 -/
def vectorControlAdministrativeDuty (activity : String) : Bool :=
  ["定期监测", "定期评估", "组织集中统一防控活动"].contains activity

theorem periodicAssessmentRequired : vectorControlAdministrativeDuty "定期评估" = true := by decide

example : vectorControlAdministrativeDuty "定期监测" = true := by decide
example : vectorControlAdministrativeDuty "一次性评估" = false := by decide
```

</details>

> 第三十二条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传播给人的生物，如鼠、蚊、蝇、蟑等。

[第 32 条 · 全文 · 查看 Lean 形式化](拉萨市爱国卫生管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。病媒生物是能从人或其他动物传播病原体给人的生物。 -/
def statutoryVector32 (organism sourceHuman sourceOtherAnimal carriesPathogen toHuman : Bool) : Bool := organism && (sourceHuman || sourceOtherAnimal) && carriesPathogen && toHuman
theorem statutoryVector32Positive : statutoryVector32 true false true true true = true := rfl
example : statutoryVector32 true false true true true = true := rfl
example : statutoryVector32 true true false true false = false := rfl
```

</details>

### [拉萨市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21)

索引公布日 2023-06-12，施行日 2023-08-01。

> 第四十八条　物业服务区域内发生下列情形之一的，物业服务人应当及时采取应急措施并向相关主管部门、专业经营单位报告：
> （一）发生火灾、水患、爆炸或者自然灾害等造成人员伤亡或者危及建筑物安全的；
> （二）建筑物及其附属设施设备发生安全隐患，且难以排除，严重危及业主、建筑物安全的；
> （三）发生群体性事件的；
> （四）其他严重影响业主正常生活的。

[第 48 条 · 全文 · 查看 Lean 形式化](拉萨市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。物业服务区域内发生列举情形，物业服务人及时应急并向主管部门和专业经营单位报告。 -/
def propertyEmergencyReport48 (propertyServiceProvider withinServiceArea disasterCausesInjuryOrBuildingThreat unresolvedSeriousHazard groupIncident otherSeriousDisruption : Bool) : Bool := propertyServiceProvider && withinServiceArea && (disasterCausesInjuryOrBuildingThreat || unresolvedSeriousHazard || groupIncident || otherSeriousDisruption)
theorem propertyEmergencyReport48Positive : propertyEmergencyReport48 true true false true false false = true := rfl
example : propertyEmergencyReport48 true true false true false false = true := rfl
example : propertyEmergencyReport48 true false true true true true = false := rfl
```

</details>

### [拉萨市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7)

索引公布日 2023-08-01，施行日 2023-08-01。

> 第三十四条　禁止下列损坏城市绿化及其设施的行为：
> 擅自改变绿地用途；
> 擅自在绿地内搭建建筑物、构筑物；
> （三）在绿地内堆放杂物、焚烧物品、排放污水或者倾倒有毒有害物质；
> （四）践踏绿地，损伤城市树木花草；
> （五）损坏绿化设施；
> （六）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
> （七）其他损坏城市绿化及其设施的行为。

[第 34 条 · 损坏城市绿化及其设施的禁止行为 · 查看 Lean 形式化](拉萨市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏城市绿化及其设施的禁止行为。分别判断擅自变更用途、擅自搭建、绿地内特定行为、损伤绿地和植物、损坏设施、利用树木承载设施以及其他损坏行为。 -/
def greenSpaceDamageProhibited
    (unauthorizedConversion unauthorizedConstruction prohibitedDepositOrDischarge
      tramplingOrPlantDamage facilityDamage treeBurden otherDamage : Bool) : Bool :=
  unauthorizedConversion || unauthorizedConstruction || prohibitedDepositOrDischarge ||
    tramplingOrPlantDamage || facilityDamage || treeBurden || otherDamage

theorem unauthorizedGreenSpaceConversionProhibited (construction deposits plants facilities trees other : Bool) :
    greenSpaceDamageProhibited true construction deposits plants facilities trees other = true := rfl

example : greenSpaceDamageProhibited false false false true false false false = true := by decide
example : greenSpaceDamageProhibited false false false false false false false = false := by decide
```

</details>

> 第三十七条　城市绿化主管部门、林业和草原主管部门应当加强对绿化植物的有害生物防治。引进种苗应当进行检疫，不符合检疫标准的种苗不得引进。珍稀濒临灭绝的苗木及其种质资源的交换、引进，应当按照国家有关规定办理。

[第 37 条 · 珍稀濒临灭绝苗木及其种质资源交换和引进的行政转引 · 查看 Lean 形式化](拉萨市绿化条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 珍稀濒临灭绝苗木及其种质资源交换和引进的行政转引。本条将该类法定对象的交换或引进转引至国家有关规定。 -/
def applyNationalRulesToProtectedSeedlingTransaction
    (coveredCategory isExchange isIntroduction : Bool) : Bool :=
  coveredCategory && (isExchange || isIntroduction)

theorem coveredSeedlingExchangeUsesNationalRules (isIntroduction : Bool) :
    applyNationalRulesToProtectedSeedlingTransaction true true isIntroduction = true := rfl

example : applyNationalRulesToProtectedSeedlingTransaction true false true = true := by decide
example : applyNationalRulesToProtectedSeedlingTransaction false true true = false := by decide
```

</details>

> 第四十六条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。

[第 46 条 · 其他违反条例且应当处罚的行为 · 查看 Lean 形式化](拉萨市绿化条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违反条例且应当处罚的行为。仅在属于其他违反本条例且应处罚的行为时转引有关法律、法规。 -/
def useRelatedPenaltyLaw (otherViolation punishable : Bool) : Bool :=
  otherViolation && punishable

theorem residualPenaltyRequiresPunishableConduct (otherViolation : Bool) :
    useRelatedPenaltyLaw otherViolation false = false := by
  cases otherViolation <;> rfl

example : useRelatedPenaltyLaw true true = true := by decide
example : useRelatedPenaltyLaw false true = false := by decide
```

</details>

### [拉萨市网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b)

索引公布日 2023-09-22，施行日 2023-11-01。

> 第四条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。

[第 4 条 · 网格化服务管理原则 · 查看 Lean 形式化](拉萨市网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理原则。完整核对须具备列明的七项原则。 -/
def gridPrinciples (party government consultation cooperation participation legality technology : Bool) : Bool :=
  party && government && consultation && cooperation && participation && legality && technology

theorem principlesRequirePublicParticipation (party government consultation cooperation legality technology : Bool) :
    gridPrinciples party government consultation cooperation false legality technology = false := by
  simp [gridPrinciples]

example : gridPrinciples true true true true true true true = true := rfl
example : gridPrinciples true true false true true true true = false := rfl
```

</details>

> 第十条　网格分为综合网格和专属网格。
> 综合网格是指在城乡社区以居民小区、居民小组、楼栋院落、路街等为基本单元，在行政村以村民小组、自然村落为基本单元划分的网格。
> 专属网格是指以国家机关、企业事业单位、宗教活动场所以及商务楼宇、专业市场等为基本单元划分的网格。

[第 10 条 · 明列的划分单元 · 查看 Lean 形式化](拉萨市网格化服务管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列的划分单元。按城乡社区、行政村及专属网格所明列的基本单元分类，保留其他单元不判定。 -/
inductive NamedUnit where
  | residentialCompound | residentGroup | buildingCourtyard | street
  | villagerGroup | naturalVillage | stateAgency | enterpriseOrInstitution
  | religiousVenue | commercialBuilding | specializedMarket | other

inductive GridCategory where
  | comprehensive | dedicated

def gridCategory : NamedUnit → Option GridCategory
  | .residentialCompound | .residentGroup | .buildingCourtyard | .street
  | .villagerGroup | .naturalVillage => some .comprehensive
  | .stateAgency | .enterpriseOrInstitution | .religiousVenue
  | .commercialBuilding | .specializedMarket => some .dedicated
  | .other => none

theorem naturalVillageIsComprehensive :
    gridCategory .naturalVillage = some .comprehensive := rfl

example : gridCategory .specializedMarket = some .dedicated := rfl
example : gridCategory .other = none := rfl
```

</details>

> 第十五条　综合网格的专职网格员薪酬和绩效，参照城乡社区工作者待遇确定。
> 综合网格的专职网格员享有基本养老、医疗、失业、工伤、生育等社会保险待遇。

[第 15 条 · 综合网格专职网格员待遇 · 查看 Lean 形式化](拉萨市网格化服务管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合网格专职网格员待遇。核对薪酬及绩效均参照社区工作者待遇，并涵盖条文明列的五项社会保险待遇。 -/
def listedGridWorkerBenefits
    (payReference performanceReference pension medical unemployment injury maternity : Bool) : Bool :=
  payReference && performanceReference && pension && medical && unemployment && injury && maternity

theorem listedBenefitsRequireInjuryInsurance (pay performance pension medical unemployment maternity : Bool) :
    listedGridWorkerBenefits pay performance pension medical unemployment false maternity = false := by
  simp [listedGridWorkerBenefits]

example : listedGridWorkerBenefits true true true true true true true = true := rfl
example : listedGridWorkerBenefits true false true true true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [拉萨市中心城区水系保护条例](原文/拉萨市中心城区水系保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [6](拉萨市中心城区水系保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L60) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 主体权利行使](条文补录901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L64) · [第 12 条 · 规划方案核对](条文补录1401.lean#L13) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 禁止](行为规范001.lean#L68) · [第 15 条 · 义务](行为规范001.lean#L72) · [第 16 条 · 征求职责核对](条文补录2801.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L76) · [第 18 条 · 并列义务](条文补录401.lean#L15) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 禁止行为](条文补录001.lean#L14) · [第 21 条 · 加强工作](条文补录1701.lean#L12) · [第 22 条 · 责令事项核对](条文补录2601.lean#L12) · [第 23 条 · 责令事项核对](条文补录2601.lean#L26) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 27 条 · 何时开始施行](条文补录14201.lean#L14) |
| [拉萨市人民代表大会代表工作条例](原文/拉萨市人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](拉萨市人民代表大会代表工作条例.lean#L11) · [第 4 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L83) · [6](拉萨市人民代表大会代表工作条例.lean#L23) · [第 7 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [8](拉萨市人民代表大会代表工作条例.lean#L35) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 12 条 · 适用语境与选择办理](条文补录14404.lean#L11) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [14](拉萨市人民代表大会代表工作条例.lean#L48) · [15](拉萨市人民代表大会代表工作条例.lean#L60) · [第 16 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 17 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L87) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 23 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 25 条 · 全部条件](条文补录001.lean#L35) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 29 条 · 并列行为核对](条文补录2301.lean#L12) · [第 30 条 · 过半数](条文补录101.lean#L25) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 33 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L91) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 36 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 37 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [38](拉萨市人民代表大会代表工作条例.lean#L72) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L95) · [42](拉萨市人民代表大会代表工作条例.lean#L84) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L14) · [45](拉萨市人民代表大会代表工作条例.lean#L99) · [第 46 条 · 并列两项任务](条文补录1101.lean#L26) · [第 47 条 · 并列两项任务](条文补录1101.lean#L39) · [48](拉萨市人民代表大会代表工作条例.lean#L111) · [第 49 条 · 可选行为记录](条文补录9901.lean#L12) · [50](拉萨市人民代表大会代表工作条例.lean#L123) · [第 51 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 52 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [53](拉萨市人民代表大会代表工作条例.lean#L135) · [第 54 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 56 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 57 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 58 条 · 主体许可行为](条文补录901.lean#L25) · [第 59 条 · 适用语境与选择办理](条文补录14404.lean#L28) · [第 60 条 · 何时开始施行](条文补录14402.lean#L14) |
| [拉萨市人民代表大会常务委员会任免国家机关工作人员条例](原文/拉萨市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 义务](行为规范001.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 5 条 · 首项核对列明范围](条文补录17501.lean#L12) · [6](拉萨市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 10 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 11 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 16 条 · 过半数](条文补录101.lean#L39) · [第 17 条 · 过半数](条文补录101.lean#L53) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 19 条 · 办理管理主体](条文补录2201.lean#L12) · [第 20 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 过半数](条文补录101.lean#L68) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 27 条 · 过半数](条文补录101.lean#L83) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 29 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 30 条 · 条件许可行为](条文补录901.lean#L38) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 32 条 · 决定审批主体](条文补录2201.lean#L25) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 何时开始施行](条文补录14201.lean#L31) |
| [拉萨市人民代表大会常务委员会议事规则](原文/拉萨市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 义务](行为规范001.lean#L102) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L106) · [5](拉萨市人民代表大会常务委员会议事规则.lean#L11) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 过半数](条文补录101.lean#L96) · [第 8 条 · 制定编制主体](条文补录2201.lean#L51) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 16 条 · 派员职责核对](条文补录2801.lean#L26) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 条件许可行为](条文补录901.lean#L51) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 可选委托记录](条文补录9901.lean#L50) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 26 条 · 及时办理](条文补录1201.lean#L13) · [第 27 条 · 及时办理](条文补录1201.lean#L26) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 31 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 32 条 · 条件义务](条文补录401.lean#L54) · [第 33 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 34 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 35 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 37 条 · 条件义务](条文补录401.lean#L67) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L111) · [40](拉萨市人民代表大会常务委员会议事规则.lean#L24) · [第 41 条 · 可选行为记录](条文补录9901.lean#L69) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 43 条 · 并列行为核对](条文补录2301.lean#L40) · [第 44 条 · 办理管理主体](条文补录2201.lean#L64) · [第 45 条 · 办理管理主体](条文补录2201.lean#L77) · [第 46 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 47 条 · 决定审批主体](条文补录2201.lean#L90) · [48](拉萨市人民代表大会常务委员会议事规则.lean#L41) · [第 49 条 · 何时开始施行](条文补录14201.lean#L48) |
| [拉萨市人民代表大会议事规则](原文/拉萨市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](拉萨市人民代表大会议事规则.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 6 条 · 决定审批主体](条文补录2201.lean#L103) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 8 条 · 比例下限](条文补录101.lean#L124) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 11 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 13 条 · 可选行为记录](条文补录9901.lean#L88) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 16 条 · 过半数](条文补录101.lean#L138) · [第 17 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [18](拉萨市人民代表大会议事规则.lean#L24) · [第 19 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 20 条 · 决定审批主体](条文补录2201.lean#L116) · [第 21 条 · 可选行为记录](条文补录9901.lean#L107) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 会议信息公开项目核对](条文补录11401.lean#L11) · [24](拉萨市人民代表大会议事规则.lean#L46) · [第 25 条 · 决定审批主体](条文补录2201.lean#L129) · [第 26 条 · 办理程度核对](条文补录2501.lean#L39) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L151) · [第 30 条 · 数量下限](条文补录101.lean#L167) · [第 31 条 · 数量上限](条文补录101.lean#L179) · [第 32 条 · 报告报送要求](条文补录2401.lean#L11) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 35 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 39 条 · 公示公开要求](条文补录2401.lean#L24) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 41 条 · 条件义务](条文补录401.lean#L93) · [第 42 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 46 条 · 条件义务](条文补录401.lean#L106) · [第 47 条 · 可选行为记录](条文补录9901.lean#L126) · [第 48 条 · 主体许可行为](条文补录901.lean#L64) · [第 49 条 · 条件义务](条文补录401.lean#L119) · [第 50 条 · 可选决策程序](条文补录3101.lean#L138) · [51](拉萨市人民代表大会议事规则.lean#L66) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 55 条 · 过半数](条文补录101.lean#L190) · [第 56 条 · 及时办理](条文补录1201.lean#L39) · [第 57 条 · 何时开始施行](条文补录14201.lean#L65) |
| [拉萨市全域旅游发展促进条例](原文/拉萨市全域旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L143) · [第 11 条 · 并列原则核对](条文补录1401.lean#L26) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 13 条 · 并列依据核对](条文补录2301.lean#L68) · [第 14 条 · 并列两项任务](条文补录1101.lean#L156) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 18 条 · 层级履行核对](条文补录4701.lean#L73) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [20](拉萨市全域旅游发展促进条例.lean#L11) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 22 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 23 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 24 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [25](拉萨市全域旅游发展促进条例.lean#L26) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [29](拉萨市全域旅游发展促进条例.lean#L41) · [30](拉萨市全域旅游发展促进条例.lean#L56) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 34 条 · 会同办理](条文补录1201.lean#L52) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 36 条 · 两项措施逐项核对](条文补录10401.lean#L145) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 38 条 · 并列三项任务](条文补录1101.lean#L169) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 41 条 · 并列两项任务](条文补录1101.lean#L182) · [第 42 条 · 义务](行为规范001.lean#L120) · [第 43 条 · 义务](行为规范001.lean#L124) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 45 条 · 加强工作](条文补录1701.lean#L38) · [第 46 条 · 分句条件义务](条文补录601.lean#L40) · [第 47 条 · 义务](行为规范001.lean#L128) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 49 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 51 条 · 禁止行为](条文补录001.lean#L64) · [第 52 条 · 分项义务](条文补录301.lean#L47) · [第 53 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 55 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 56 条 · 何时开始施行](条文补录001.lean#L85) |
| [拉萨市养犬管理条例](原文/拉萨市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [12](拉萨市养犬管理条例.lean#L11) · [13](拉萨市养犬管理条例.lean#L28) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [16](拉萨市养犬管理条例.lean#L48) · [第 17 条 · 期限余量](数值规则.lean#L28) · [18](拉萨市养犬管理条例.lean#L69) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L53) · [21](拉萨市养犬管理条例.lean#L86) · [第 22 条 · 日数余量](条文补录001.lean#L98) · [第 23 条 · 分句条件义务](条文补录601.lean#L66) · [24](拉萨市养犬管理条例.lean#L103) · [第 25 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [26](拉萨市养犬管理条例.lean#L144) · [第 27 条 · 立即办理](条文补录1201.lean#L78) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 30 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 31 条 · 条件义务](条文补录401.lean#L132) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 33 条 · 主体许可行为](条文补录901.lean#L77) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 35 条 · 条件义务](条文补录401.lean#L145) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 37 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 38 条 · 罚款上限](条文补录101.lean#L203) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 41 条 · 罚款上限](条文补录101.lean#L214) · [第 42 条 · 责令事项及前提核对](条文补录14401.lean#L47) · [第 43 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 44 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 45 条 · 何时开始施行](条文补录14402.lean#L28) |
| [拉萨市城乡规划条例](原文/拉萨市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 并列义务](条文补录401.lean#L223) · [5](拉萨市城乡规划条例.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L236) · [第 7 条 · 及时办理](条文补录1201.lean#L91) · [第 8 条 · 职责分工事项](条文补录801.lean#L41) · [第 9 条 · 明确事项核对](条文补录3001.lean#L38) · [10](拉萨市城乡规划条例.lean#L35) · [第 11 条 · 组织实施主体](条文补录2201.lean#L194) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [13](拉萨市城乡规划条例.lean#L51) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L176) · [第 16 条 · 组织实施主体](条文补录2201.lean#L207) · [第 17 条 · 主体许可行为](条文补录901.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L180) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 数量下限](条文补录101.lean#L290) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 22 条 · 义务](行为规范001.lean#L184) · [第 23 条 · 规划方案核对](条文补录1401.lean#L65) · [第 24 条 · 日数余量](条文补录001.lean#L167) · [第 25 条 · 日数余量](条文补录001.lean#L187) · [第 26 条 · 报告报送要求](条文补录2401.lean#L76) · [第 27 条 · 阶段禁止](条文补录501.lean#L67) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 30 条 · 日数余量](条文补录001.lean#L206) · [第 31 条 · 任一情形](条文补录001.lean#L221) · [第 32 条 · 条件义务](条文补录401.lean#L249) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 阶段义务](条文补录501.lean#L80) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 日数余量](条文补录001.lean#L244) · [第 40 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 41 条 · 日数余量](条文补录001.lean#L257) · [第 42 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 43 条 · 义务](行为规范001.lean#L188) · [第 44 条 · 阶段义务](条文补录501.lean#L93) · [第 45 条 · 期限余量](数值规则.lean#L83) · [第 46 条 · 日数余量](条文补录001.lean#L272) · [第 47 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 48 条 · 条件义务](条文补录401.lean#L275) · [第 49 条 · 条件义务](条文补录401.lean#L288) · [第 50 条 · 阶段义务](条文补录501.lean#L106) · [第 51 条 · 条件义务](条文补录401.lean#L301) · [第 52 条 · 列举情形之一](条文补录301.lean#L151) · [第 53 条 · 条件义务](条文补录401.lean#L314) · [第 54 条 · 列举情形之一](条文补录301.lean#L173) · [第 55 条 · 日数余量](条文补录001.lean#L287) · [第 56 条 · 条件义务](条文补录401.lean#L327) · [第 57 条 · 数量下限](条文补录101.lean#L302) · [第 58 条 · 条件义务](条文补录401.lean#L340) · [第 59 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 60 条 · 义务](行为规范001.lean#L192) · [第 61 条 · 义务](行为规范001.lean#L196) · [第 62 条 · 加强工作](条文补录1701.lean#L90) · [第 63 条 · 日数余量](条文补录001.lean#L300) · [第 64 条 · 任一情形](条文补录001.lean#L313) · [第 65 条 · 义务与禁止](条文补录601.lean#L105) · [第 66 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 67 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 68 条 · 倍数罚款](条文补录101.lean#L317) · [第 69 条 · 责令改正主体](条文补录2201.lean#L220) · [第 70 条 · 责令事项核对](条文补录2601.lean#L82) · [第 71 条 · 任一情形](条文补录001.lean#L331) · [第 72 条 · 罚款区间](条文补录001.lean#L347) · [第 73 条 · 罚款区间](条文补录001.lean#L360) · [第 74 条 · 罚款区间](条文补录001.lean#L373) · [第 75 条 · 罚款区间](条文补录001.lean#L386) · [第 76 条 · 日数余量](条文补录001.lean#L400) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 78 条 · 何时开始施行](条文补录14201.lean#L127) |
| [拉萨市城市管理条例](原文/拉萨市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列四项任务](条文补录1101.lean#L247) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 并列三项任务](条文补录1101.lean#L260) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 分句条件义务](条文补录601.lean#L157) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 周期办理](条文补录1201.lean#L104) · [第 15 条 · 分句条件义务](条文补录601.lean#L170) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 普遍禁止](条文补录701.lean#L66) · [第 19 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 20 条 · 普遍禁止](条文补录701.lean#L79) · [第 21 条 · 并列三项任务](条文补录1101.lean#L273) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 并列两项任务](条文补录1101.lean#L286) · [第 24 条 · 分项义务](条文补录301.lean#L210) · [第 25 条 · 义务](行为规范001.lean#L242) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [27](拉萨市城市管理条例.lean#L11) · [第 28 条 · 规定要求核对](条文补录1401.lean#L104) · [第 29 条 · 条件义务](条文补录401.lean#L405) · [第 30 条 · 并列义务](条文补录401.lean#L418) · [第 31 条 · 义务](行为规范001.lean#L246) · [第 32 条 · 禁止行为](条文补录001.lean#L482) · [第 33 条 · 清单许可适用](条文补录2001.lean#L69) · [第 34 条 · 工作日数余量](条文补录001.lean#L500) · [第 35 条 · 工作日数余量](条文补录001.lean#L513) · [第 36 条 · 罚款区间](条文补录001.lean#L527) · [第 37 条 · 罚款区间](条文补录001.lean#L540) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 40 条 · 分工和明示地域核对](条文补录6801.lean#L70) · [41](施行日期.lean#L1) |
| [拉萨市塑料购物袋管理条例](原文/拉萨市塑料购物袋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [3](拉萨市塑料购物袋管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 层级履行核对](条文补录4701.lean#L88) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 7 条 · 禁止](行为规范001.lean#L26) · [第 8 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 10 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 13 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [15](拉萨市塑料购物袋管理条例.lean#L23) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 17 条 · 罚款上限](条文补录101.lean#L370) · [第 18 条 · 罚款上限](条文补录101.lean#L381) · [第 19 条 · 罚款上限](条文补录101.lean#L392) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 24 条 · 何时开始施行](条文补录14201.lean#L141) |
| [拉萨市实施《中华人民共和国集会游行示威法》办法](原文/拉萨市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 义务](行为规范001.lean#L253) · [第 4 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 7 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 9 条 · 条件义务](条文补录401.lean#L431) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 11 条 · 可选决策程序](条文补录3101.lean#L250) · [第 12 条 · 任一情形](条文补录001.lean#L553) · [第 13 条 · 期限余量](数值规则.lean#L97) · [第 14 条 · 条件许可行为](条文补录901.lean#L103) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 禁止](行为规范001.lean#L257) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 19 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [20](拉萨市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 21 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 22 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 23 条 · 列举情形之一](条文补录301.lean#L231) · [第 24 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L45) · [第 25 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 26 条 · 办理管理主体](条文补录2201.lean#L233) · [第 27 条 · 经准许或通过后的事项时序](条文补录14202.lean#L12) |
| [拉萨市市容环境卫生管理条例](原文/拉萨市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](拉萨市市容环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [5](拉萨市市容环境卫生管理条例.lean#L23) · [第 6 条 · 职责分工事项](条文补录801.lean#L116) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 11 条 · 工作日数余量](条文补录001.lean#L570) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 13 条 · 清单义务适用](条文补录2001.lean#L83) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 18 条 · 义务](行为规范001.lean#L264) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 20 条 · 分句条件义务](条文补录601.lean#L183) · [第 21 条 · 分句条件义务](条文补录601.lean#L196) · [第 22 条 · 条件义务](条文补录401.lean#L444) · [第 23 条 · 禁止](行为规范001.lean#L268) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 25 条 · 须事先取得批准](条文补录1301.lean#L143) · [第 26 条 · 清单义务适用](条文补录2001.lean#L97) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 28 条 · 条件义务](条文补录401.lean#L457) · [第 29 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L272) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 32 条 · 条件义务](条文补录401.lean#L470) · [第 33 条 · 义务](行为规范001.lean#L276) · [第 34 条 · 阶段义务](条文补录501.lean#L145) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 36 条 · 条件义务](条文补录401.lean#L483) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 38 条 · 义务与禁止](条文补录601.lean#L209) · [第 39 条 · 清单禁止适用](条文补录2001.lean#L111) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 41 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 43 条 · 规定要求核对](条文补录1401.lean#L117) · [44](拉萨市市容环境卫生管理条例.lean#L35) · [第 45 条 · 及时办理](条文补录1201.lean#L117) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 47 条 · 标准规范核对](条文补录1401.lean#L130) · [第 48 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 52 条 · 义务](行为规范001.lean#L280) · [第 53 条 · 普遍禁止](条文补录701.lean#L92) · [第 54 条 · 罚款区间](条文补录001.lean#L584) · [第 55 条 · 罚款区间](条文补录001.lean#L597) · [第 56 条 · 罚款区间](条文补录001.lean#L610) · [第 57 条 · 罚款区间](条文补录001.lean#L624) · [第 58 条 · 罚款区间](条文补录001.lean#L638) · [第 59 条 · 罚款区间](条文补录001.lean#L651) · [第 60 条 · 罚款区间](条文补录001.lean#L664) · [第 61 条 · 罚款区间](条文补录001.lean#L678) · [第 62 条 · 罚款区间](条文补录001.lean#L691) · [第 63 条 · 罚款区间](条文补录001.lean#L704) · [第 64 条 · 罚款区间](条文补录001.lean#L717) · [第 65 条 · 罚款区间](条文补录001.lean#L730) · [第 66 条 · 罚款区间](条文补录001.lean#L743) · [第 67 条 · 罚款区间](条文补录001.lean#L756) · [第 68 条 · 罚款区间](条文补录001.lean#L769) · [第 69 条 · 罚款区间](条文补录001.lean#L782) · [第 70 条 · 罚款区间](条文补录001.lean#L795) · [第 71 条 · 罚款区间](数值规则.lean#L110) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 74 条 · 何时开始施行](条文补录14201.lean#L158) |
| [拉萨市拉鲁湿地国家级自然保护区管理条例](原文/拉萨市拉鲁湿地国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [3](拉萨市拉鲁湿地国家级自然保护区管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 义务](行为规范001.lean#L302) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 11 条 · 制定编制主体](条文补录2201.lean#L246) · [第 12 条 · 规定要求核对](条文补录1401.lean#L169) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 15 条 · 罚款区间](数值规则.lean#L138) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 17 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 18 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 19 条 · 何时开始施行](条文补录14201.lean#L172) |
| [拉萨市拉鲁湿地管理条例](原文/拉萨市拉鲁湿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498) | 22 | [1](拉萨市拉鲁湿地管理条例.lean#L11) · [2](拉萨市拉鲁湿地管理条例.lean#L24) · [3](拉萨市拉鲁湿地管理条例.lean#L37) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L309) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L130) · [7](拉萨市拉鲁湿地管理条例.lean#L50) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 报请批准或通过与结果记录](条文补录11601.lean#L81) · [第 10 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 13 条 · 报告报送要求](条文补录2401.lean#L89) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 禁止行为](条文补录001.lean#L875) · [16](拉萨市拉鲁湿地管理条例.lean#L63) · [第 17 条 · 罚款区间](数值规则.lean#L153) · [18](拉萨市拉鲁湿地管理条例.lean#L89) · [19](拉萨市拉鲁湿地管理条例.lean#L102) · [第 20 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L117) · [22](拉萨市拉鲁湿地管理条例.lean#L115) |
| [拉萨市文明行为促进条例](原文/拉萨市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L33) · [第 7 条 · 办理程度核对](条文补录2501.lean#L156) · [第 8 条 · 义务](行为规范001.lean#L37) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [10](拉萨市文明行为促进条例.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L290) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [18](拉萨市文明行为促进条例.lean#L53) · [19](拉萨市文明行为促进条例.lean#L79) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 义务](行为规范001.lean#L41) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 24 条 · 义务](行为规范001.lean#L45) · [25](拉萨市文明行为促进条例.lean#L115) · [第 26 条 · 义务](行为规范001.lean#L49) · [第 27 条 · 阶段义务](条文补录501.lean#L158) · [第 28 条 · 义务](行为规范001.lean#L53) · [第 29 条 · 加强工作](条文补录1701.lean#L116) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 33 条 · 处理依据转引核对](条文补录14401.lean#L65) · [第 34 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L62) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 何时开始施行](条文补录14402.lean#L45) |
| [拉萨市机动车停车场条例](原文/拉萨市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L311) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [7](拉萨市机动车停车场条例.lean#L15) · [第 8 条 · 义务](行为规范001.lean#L316) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 标准规范核对](条文补录1401.lean#L182) · [第 11 条 · 义务](行为规范001.lean#L320) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L324) · [第 14 条 · 标准规范核对](条文补录1401.lean#L195) · [第 15 条 · 条件义务](条文补录401.lean#L509) · [第 16 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 17 条 · 工作日数余量](条文补录001.lean#L898) · [第 18 条 · 日数余量](条文补录001.lean#L918) · [第 19 条 · 数量下限](条文补录101.lean#L414) · [第 20 条 · 分项义务](条文补录301.lean#L327) · [第 21 条 · 禁止行为](条文补录001.lean#L932) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 24 条 · 义务限定核对·接收方](条文补录10001.lean#L33) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 26 条 · 罚款区间](条文补录001.lean#L948) · [第 27 条 · 罚款区间](条文补录001.lean#L961) · [第 28 条 · 赔偿和致损归属核对](条文补录13701.lean#L119) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 31 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 32 条 · 何时开始施行](条文补录001.lean#L976) |
| [拉萨市民族团结进步条例](原文/拉萨市民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89) | 28 | [1](拉萨市民族团结进步条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [5](拉萨市民族团结进步条例.lean#L24) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [10](拉萨市民族团结进步条例.lean#L37) · [第 11 条 · 加强工作](条文补录1701.lean#L129) · [第 12 条 · 开展活动](条文补录1701.lean#L142) · [第 13 条 · 并列五项任务](条文补录1101.lean#L312) · [第 14 条 · 层级履行核对](条文补录4701.lean#L118) · [第 15 条 · 开展活动](条文补录1701.lean#L155) · [第 16 条 · 并列两项任务](条文补录1101.lean#L325) · [第 17 条 · 层级履行核对](条文补录4701.lean#L133) · [第 18 条 · 层级履行核对](条文补录4701.lean#L148) · [第 19 条 · 推进职责核对](条文补录2801.lean#L143) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 22 条 · 加强工作](条文补录1701.lean#L168) · [第 23 条 · 层级履行核对](条文补录4701.lean#L163) · [第 24 条 · 禁止行为](条文补录001.lean#L1017) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 28 条 · 何时开始施行](条文补录001.lean#L1035) |
| [拉萨市水利工程管理条例](原文/拉萨市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 6 条 · 义务](行为规范001.lean#L354) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 9 条 · 制定编制主体](条文补录2201.lean#L259) · [10](拉萨市水利工程管理条例.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L435) · [第 12 条 · 数量下限](条文补录101.lean#L450) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 14 条 · 办理管理主体](条文补录2201.lean#L272) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 16 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 17 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 18 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 22 条 · 阶段禁止](条文补录501.lean#L171) · [第 23 条 · 组织实施主体](条文补录2201.lean#L285) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 25 条 · 禁止行为](条文补录001.lean#L1048) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [28](拉萨市水利工程管理条例.lean#L49) · [29](拉萨市水利工程管理条例.lean#L69) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 罚款区间](数值规则.lean#L187) · [32](拉萨市水利工程管理条例.lean#L98) · [第 33 条 · 同版引款前件](条文补录10201.lean#L48) · [第 34 条 · 条件权利行使](条文补录901.lean#L142) · [第 35 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 39 条 · 何时开始施行](条文补录14201.lean#L200) |
| [拉萨市爱国卫生管理条例](原文/拉萨市爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba) | 33 | [1](拉萨市爱国卫生管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L400) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 村居委员会职责](条文补录701.lean#L144) · [6](拉萨市爱国卫生管理条例.lean#L24) · [第 7 条 · 明示途径核对](条文补录2701.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L379) · [第 9 条 · 办理程度核对](条文补录2501.lean#L208) · [第 10 条 · 义务](行为规范001.lean#L383) · [第 11 条 · 推进职责核对](条文补录2801.lean#L156) · [第 12 条 · 加强工作](条文补录1701.lean#L194) · [第 13 条 · 加强工作](条文补录1701.lean#L207) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 15 条 · 鼓励事项](条文补录1501.lean#L96) · [第 16 条 · 标准规范核对](条文补录1401.lean#L234) · [第 17 条 · 层级履行核对](条文补录4701.lean#L178) · [18](拉萨市爱国卫生管理条例.lean#L37) · [第 19 条 · 制定文件](条文补录1601.lean#L194) · [20](拉萨市爱国卫生管理条例.lean#L51) · [21](拉萨市爱国卫生管理条例.lean#L71) · [第 22 条 · 并列五项任务](条文补录1101.lean#L390) · [第 23 条 · 并列两项任务](条文补录1101.lean#L403) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L234) · [25](拉萨市爱国卫生管理条例.lean#L88) · [26](拉萨市爱国卫生管理条例.lean#L101) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 31 条 · 分工和明示地域核对](条文补录6801.lean#L160) · [32](拉萨市爱国卫生管理条例.lean#L125) · [第 33 条 · 何时开始施行](条文补录001.lean#L1132) |
| [拉萨市物业管理条例](原文/拉萨市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L416) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L390) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 规定要求核对](条文补录1401.lean#L247) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 11 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [第 12 条 · 配合职责核对](条文补录2801.lean#L169) · [第 13 条 · 标准规范核对](条文补录1401.lean#L260) · [第 14 条 · 条内完整释义与用语一致性](条文补录19401.lean#L30) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 16 条 · 清单义务适用](条文补录2001.lean#L139) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 18 条 · 条件许可行为](条文补录901.lean#L155) · [第 19 条 · 日数余量](条文补录001.lean#L1145) · [第 20 条 · 日数余量](条文补录001.lean#L1158) · [第 21 条 · 分项义务](条文补录301.lean#L432) · [第 22 条 · 分项义务](条文补录301.lean#L454) · [第 23 条 · 日数余量](条文补录001.lean#L1172) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L278) · [第 25 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 29 条 · 日数余量](条文补录001.lean#L1189) · [第 30 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 32 条 · 日数余量](条文补录001.lean#L1203) · [第 33 条 · 分项义务](条文补录301.lean#L477) · [第 34 条 · 清单义务适用](条文补录2001.lean#L153) · [第 35 条 · 期限余量](数值规则.lean#L213) · [第 36 条 · 日数余量](条文补录001.lean#L1218) · [第 37 条 · 日数余量](条文补录001.lean#L1236) · [第 38 条 · 按项核对可选方式](条文补录9301.lean#L165) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 40 条 · 明示途径核对](条文补录2701.lean#L116) · [第 41 条 · 阶段义务](条文补录501.lean#L197) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 43 条 · 日数余量](条文补录001.lean#L1250) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 45 条 · 条件义务](条文补录401.lean#L587) · [第 46 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 47 条 · 办理管理主体](条文补录2201.lean#L298) · [48](拉萨市物业管理条例.lean#L11) · [第 49 条 · 并列义务](条文补录401.lean#L600) · [第 50 条 · 日数余量](条文补录001.lean#L1269) · [第 51 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 52 条 · 提前量](条文补录101.lean#L479) · [第 53 条 · 清单义务适用](条文补录2001.lean#L167) · [第 54 条 · 及时办理](条文补录1201.lean#L221) · [第 55 条 · 原则适用核对](条文补录3801.lean#L124) · [第 56 条 · 日数余量](条文补录001.lean#L1284) · [第 57 条 · 义务](行为规范001.lean#L394) · [第 58 条 · 分项禁止](条文补录301.lean#L502) · [第 59 条 · 分句条件义务](条文补录601.lean#L300) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 61 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 62 条 · 阶段义务](条文补录501.lean#L210) · [第 63 条 · 条件义务](条文补录401.lean#L613) · [第 64 条 · 条件许可行为](条文补录901.lean#L168) · [第 65 条 · 义务](行为规范001.lean#L398) · [第 66 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 67 条 · 普遍禁止](条文补录701.lean#L157) · [第 68 条 · 主体许可行为](条文补录901.lean#L181) · [第 69 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 70 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 71 条 · 罚款区间](条文补录001.lean#L1298) · [第 72 条 · 罚款区间](条文补录001.lean#L1311) · [第 73 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 74 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 75 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 76 条 · 分工和明示地域核对](条文补录6801.lean#L175) · [第 77 条 · 制定编制主体](条文补录2201.lean#L311) · [第 78 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 79 条 · 何时开始施行](条文补录001.lean#L1324) |
| [拉萨市绿化条例](原文/拉萨市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 7 条 · 主体许可行为](条文补录901.lean#L194) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 10 条 · 分句条件义务](条文补录601.lean#L326) · [第 11 条 · 并列行为核对](条文补录2301.lean#L110) · [第 12 条 · 清单义务适用](条文补录2001.lean#L181) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 16 条 · 规定要求核对](条文补录1401.lean#L273) · [第 17 条 · 办理程度核对](条文补录2501.lean#L247) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 19 条 · 可选办理方式](条文补录3101.lean#L292) · [第 20 条 · 并列五项任务](条文补录1101.lean#L416) · [第 21 条 · 组织活动](条文补录1701.lean#L220) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 24 条 · 义务](行为规范001.lean#L405) · [第 25 条 · 加强工作](条文补录1701.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L409) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 29 条 · 并列义务](条文补录401.lean#L626) · [第 30 条 · 数量上限](条文补录101.lean#L493) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L260) · [34](拉萨市绿化条例.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L639) · [第 36 条 · 日数余量](条文补录001.lean#L1337) · [37](拉萨市绿化条例.lean#L35) · [第 38 条 · 罚款区间](条文补录001.lean#L1350) · [第 39 条 · 条件许可行为](条文补录901.lean#L207) · [第 40 条 · 倍数罚款](条文补录101.lean#L506) · [第 41 条 · 罚款区间](数值规则.lean#L229) · [第 42 条 · 罚款区间](条文补录001.lean#L1363) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L221) · [46](拉萨市绿化条例.lean#L50) · [第 47 条 · 何时开始施行](条文补录14201.lean#L228) |
| [拉萨市网格化服务管理条例](原文/拉萨市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [4](拉萨市网格化服务管理条例.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 7 条 · 并列两项任务](条文补录1101.lean#L429) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [10](拉萨市网格化服务管理条例.lean#L26) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 12 条 · 义务与禁止](条文补录601.lean#L352) · [第 13 条 · 制定编制主体](条文补录2201.lean#L324) · [第 14 条 · 义务](行为规范001.lean#L416) · [15](拉萨市网格化服务管理条例.lean#L54) · [第 16 条 · 义务](行为规范001.lean#L420) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 18 条 · 义务与禁止](条文补录601.lean#L365) · [第 19 条 · 禁止行为](条文补录001.lean#L1377) · [第 20 条 · 义务](行为规范001.lean#L424) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 条件禁止](条文补录401.lean#L652) · [第 23 条 · 并列行为核对](条文补录2301.lean#L124) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 义务](行为规范001.lean#L428) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 28 条 · 制定编制主体](条文补录2201.lean#L337) · [第 29 条 · 何时开始施行](条文补录001.lean#L1395) |
| [拉萨市优化营商环境条例](原文/拉萨市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列三项任务](条文补录1101.lean#L52) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 8 条 · 推动职责核对](条文补录2801.lean#L52) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 两项禁止](条文补录601.lean#L27) · [第 12 条 · 并列两项任务](条文补录1101.lean#L65) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 并列三项任务](条文补录1101.lean#L78) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 17 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 19 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 层级权限核对](条文补录4701.lean#L28) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L113) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 26 条 · 支持职责核对](条文补录2801.lean#L65) · [第 27 条 · 并列三项任务](条文补录1101.lean#L104) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 29 条 · 并列两项任务](条文补录1101.lean#L117) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 34 条 · 层级履行核对](条文补录4701.lean#L43) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 36 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 37 条 · 层级履行核对](条文补录4701.lean#L58) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 39 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 41 条 · 责令事项核对](条文补录2601.lean#L40) · [第 42 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 43 条 · 何时开始施行](条文补录001.lean#L51) |
| [拉萨市制定地方性法规条例](原文/拉萨市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 逐项要求的履行记录](条文补录12801.lean#L80) · [第 5 条 · 并列四项任务](条文补录1101.lean#L208) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 7 条 · 列举情形之一](条文补录301.lean#L68) · [第 8 条 · 组织实施主体](条文补录2201.lean#L142) · [第 9 条 · 并列主体许可核对](条文补录5401.lean#L11) · [第 10 条 · 明确要求的前件与履行记录](条文补录17201.lean#L30) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 14 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 加强工作](条文补录1701.lean#L51) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L78) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [第 18 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 19 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 25 条 · 派员职责核对](条文补录2801.lean#L91) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 29 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 31 条 · 过半数](条文补录101.lean#L226) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 33 条 · 条件义务](条文补录401.lean#L171) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 38 条 · 派员职责核对](条文补录2801.lean#L104) · [第 39 条 · 条件义务](条文补录401.lean#L184) · [第 40 条 · 过半数](条文补录101.lean#L239) · [第 41 条 · 数量下限](条文补录101.lean#L253) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 44 条 · 报告报送要求](条文补录2401.lean#L37) · [第 45 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 46 条 · 议程及表决前阶段核对](条文补录5101.lean#L96) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 48 条 · 过半数](条文补录101.lean#L264) · [第 49 条 · 可选决策程序](条文补录3101.lean#L222) · [第 50 条 · 可选办理方式](条文补录3101.lean#L236) · [第 51 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 54 条 · 决定审批主体](条文补录2201.lean#L155) · [第 55 条 · 交付表决与表决记录](条文补录11601.lean#L64) · [第 56 条 · 过半数](条文补录101.lean#L277) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 59 条 · 公告发布主体](条文补录2201.lean#L168) · [第 60 条 · 期限余量](数值规则.lean#L41) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 62 条 · 日数余量](条文补录001.lean#L115) · [第 63 条 · 条件义务](条文补录401.lean#L197) · [第 64 条 · 报告报送要求](条文补录2401.lean#L50) · [第 65 条 · 义务](行为规范001.lean#L135) · [第 66 条 · 加强工作](条文补录1701.lean#L64) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 69 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 70 条 · 报告报送要求](条文补录2401.lean#L63) · [第 71 条 · 何时开始施行](条文补录14201.lean#L82) |
| [拉萨市南北山绿化管理条例](原文/拉萨市南北山绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 分项义务](条文补录301.lean#L87) · [第 6 条 · 表彰适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L142) · [第 8 条 · 分项义务](条文补录301.lean#L109) · [第 9 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 11 条 · 办理管理主体](条文补录2201.lean#L181) · [第 12 条 · 并列义务](条文补录401.lean#L210) · [第 13 条 · 禁止行为](条文补录001.lean#L129) · [第 14 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 责令事项核对](条文补录2601.lean#L54) · [第 18 条 · 罚款区间](数值规则.lean#L56) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L39) · [第 22 条 · 何时开始施行](条文补录14201.lean#L96) |
| [拉萨市古村落保护条例](原文/拉萨市古村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 全部条件](条文补录001.lean#L149) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 义务](行为规范001.lean#L149) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 8 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 分项义务](条文补录301.lean#L129) · [第 12 条 · 义务](行为规范001.lean#L153) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 期限余量](数值规则.lean#L69) · [第 15 条 · 规划方案核对](条文补录1401.lean#L39) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 18 条 · 义务](行为规范001.lean#L157) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 20 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L161) · [第 22 条 · 可选行为记录](条文补录9901.lean#L145) · [第 23 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L165) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [第 26 条 · 加强工作](条文补录1701.lean#L77) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 同版引条前件](条文补录10201.lean#L12) · [第 29 条 · 责令事项核对](条文补录2601.lean#L68) · [第 30 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 32 条 · 义务](行为规范001.lean#L169) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 何时开始施行](条文补录14201.lean#L113) |
| [拉萨市城市供水用水条例](原文/拉萨市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 并列两项任务](条文补录1101.lean#L221) · [第 7 条 · 并列两项任务](条文补录1101.lean#L234) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 10 条 · 并列依据核对](条文补录2301.lean#L96) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [第 12 条 · 办理程度核对](条文补录2501.lean#L91) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L203) · [第 16 条 · 义务](行为规范001.lean#L207) · [第 17 条 · 禁止行为](条文补录001.lean#L413) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 19 条 · 禁止](行为规范001.lean#L211) · [第 20 条 · 阶段义务](条文补录501.lean#L119) · [第 21 条 · 条件义务](条文补录401.lean#L353) · [第 22 条 · 加强工作](条文补录1701.lean#L103) · [第 23 条 · 义务](行为规范001.lean#L215) · [第 24 条 · 禁止](行为规范001.lean#L219) · [第 25 条 · 清单义务适用](条文补录2001.lean#L55) · [第 26 条 · 全部条件](条文补录001.lean#L431) · [第 27 条 · 提前量](条文补录101.lean#L335) · [第 28 条 · 义务](行为规范001.lean#L223) · [第 29 条 · 义务](行为规范001.lean#L227) · [第 30 条 · 条件义务](条文补录401.lean#L366) · [第 31 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 32 条 · 条件义务](条文补录401.lean#L379) · [第 33 条 · 禁止行为](条文补录001.lean#L450) · [第 34 条 · 条件义务](条文补录401.lean#L392) · [第 35 条 · 规定要求核对](条文补录1401.lean#L91) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 37 条 · 提前量](条文补录101.lean#L358) · [第 38 条 · 义务](行为规范001.lean#L231) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 41 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 42 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 43 条 · 何时开始施行](条文补录001.lean#L469) |
| [拉萨市建筑垃圾管理条例](原文/拉萨市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 层级履行核对](条文补录4701.lean#L103) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 9 条 · 主体权利行使](条文补录901.lean#L116) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 普遍禁止](条文补录701.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L287) · [第 13 条 · 义务](行为规范001.lean#L291) · [第 14 条 · 明示途径核对](条文补录2701.lean#L38) · [第 15 条 · 期限余量](数值规则.lean#L123) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 17 条 · 分句条件义务](条文补录601.lean#L222) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 19 条 · 条件义务](条文补录401.lean#L496) · [第 20 条 · 标准规范核对](条文补录1401.lean#L143) · [第 21 条 · 义务](行为规范001.lean#L295) · [第 22 条 · 日数余量](条文补录001.lean#L808) · [第 23 条 · 分项义务](条文补录301.lean#L269) · [第 24 条 · 提前量](条文补录101.lean#L403) · [第 25 条 · 会同办理](条文补录1201.lean#L143) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 罚款区间](条文补录001.lean#L823) · [第 29 条 · 罚款区间](条文补录001.lean#L836) · [第 30 条 · 罚款区间](条文补录001.lean#L849) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 33 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 34 条 · 何时开始施行](条文补录001.lean#L862) |
| [拉萨市村庄规划建设管理条例](原文/拉萨市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 8 条 · 规划方案核对](条文补录1401.lean#L208) · [第 9 条 · 明确事项核对](条文补录3001.lean#L51) · [第 10 条 · 工作日数余量](条文补录001.lean#L989) · [第 11 条 · 各级职责](条文补录701.lean#L131) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 13 条 · 无偿办理](条文补录1201.lean#L169) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L131) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L522) · [第 20 条 · 期限余量](数值规则.lean#L173) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 22 条 · 条件许可行为](条文补录901.lean#L129) · [第 23 条 · 必经手续要求](条文补录3501.lean#L55) · [第 24 条 · 条件义务](条文补录401.lean#L535) · [第 25 条 · 条件义务](条文补录401.lean#L548) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 27 条 · 义务](行为规范001.lean#L331) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 29 条 · 办理程度核对](条文补录2501.lean#L169) · [第 30 条 · 办理程度核对](条文补录2501.lean#L182) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 32 条 · 清单职责适用](条文补录2001.lean#L125) · [第 33 条 · 义务](行为规范001.lean#L335) · [第 34 条 · 义务](行为规范001.lean#L339) · [第 35 条 · 义务](行为规范001.lean#L343) · [第 36 条 · 义务](行为规范001.lean#L347) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 38 条 · 同版引条前件](条文补录10201.lean#L30) · [第 39 条 · 罚款区间](条文补录001.lean#L1004) · [第 40 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 何时开始施行](条文补录14201.lean#L186) |
| [拉萨市水资源条例](原文/拉萨市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L347) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 义务](行为规范001.lean#L361) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 13 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 15 条 · 明示途径核对](条文补录2701.lean#L64) · [第 16 条 · 明示途径核对](条文补录2701.lean#L77) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 义务](行为规范001.lean#L365) · [第 20 条 · 条件义务](条文补录401.lean#L561) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 22 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 25 条 · 并列义务](条文补录401.lean#L574) · [第 26 条 · 罚款区间](数值规则.lean#L200) · [第 27 条 · 倍数罚款](条文补录101.lean#L465) · [第 28 条 · 罚款区间](条文补录001.lean#L1069) · [第 29 条 · 罚款区间](条文补录001.lean#L1087) · [第 30 条 · 任一情形](条文补录001.lean#L1102) · [第 31 条 · 履职行为行政处分核对](条文补录3401.lean#L138) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 33 条 · 何时开始施行](条文补录14201.lean#L214) |
| [拉萨市海绵城市建设管理条例](原文/拉萨市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L364) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 并列两项任务](条文补录1101.lean#L338) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 6 条 · 并列两项任务](条文补录1101.lean#L351) · [第 7 条 · 规划方案核对](条文补录1401.lean#L221) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 10 条 · 义务](行为规范001.lean#L372) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 办理场合与履行记录](条文补录10701.lean#L139) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L30) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 19 条 · 会同办理](条文补录1201.lean#L195) · [第 20 条 · 登记备案要求](条文补录2401.lean#L102) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 23 条 · 分项义务](条文补录301.lean#L381) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 25 条 · 分句条件义务](条文补录601.lean#L287) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 27 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 及时办理](条文补录1201.lean#L208) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 30 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 31 条 · 并列两项任务](条文补录1101.lean#L377) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 34 条 · 分工和明示地域核对](条文补录6801.lean#L145) · [第 35 条 · 何时开始施行](条文补录001.lean#L1119) |
| [拉萨市老城区保护条例](原文/拉萨市老城区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 4 条 · 原则适用核对](条文补录3801.lean#L152) · [第 5 条 · 义务](行为规范001.lean#L435) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L439) · [第 8 条 · 义务](行为规范001.lean#L443) · [第 9 条 · 组织及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 11 条 · 数量上限](条文补录101.lean#L521) · [第 12 条 · 禁令和义务分句分别核对](条文补录10301.lean#L76) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L223) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 18 条 · 禁止](行为规范001.lean#L447) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 21 条 · 义务](行为规范001.lean#L451) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 23 条 · 禁止行为](条文补录001.lean#L1408) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L182) · [第 27 条 · 协调关系核对](条文补录2701.lean#L142) · [第 28 条 · 分项禁止](条文补录301.lean#L545) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 30 条 · 义务](行为规范001.lean#L455) · [第 31 条 · 罚款区间](数值规则.lean#L242) · [第 32 条 · 罚款区间](条文补录001.lean#L1424) · [第 33 条 · 罚款区间](条文补录001.lean#L1437) · [第 34 条 · 罚款区间](条文补录001.lean#L1450) · [第 35 条 · 罚款区间](条文补录001.lean#L1463) · [第 36 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 37 条 · 责令事项核对](条文补录2601.lean#L96) · [第 38 条 · 罚款区间](条文补录001.lean#L1477) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L194) · [第 41 条 · 何时开始施行](条文补录14201.lean#L245) |
| [拉萨市地名管理条例](原文/拉萨市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201b0fe052e19) | 待核 | [原文第 31 行](原文/拉萨市地名管理条例.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L8) |
