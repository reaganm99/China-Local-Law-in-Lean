# 三沙市地方性法规

[返回海南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 252 / 252 个可计条号，其中 246 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [三沙市人民代表大会常务委员会人事任免规定](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9)

索引公布日 2024-01-01，施行日 2024-01-01。

> 第二条　市人大常委会行使人事任免权，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。

[第 2 条 · 依法任免 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法任免。市人大常委会行使人事任免权须坚持党的领导、充分发扬民主并严格依法办事 -/
def appointmentPrinciples (partyLeadership democraticProcess lawfulProcess : Bool) : Bool := partyLeadership && democraticProcess && lawfulProcess
theorem appointmentPrinciplesRequiresLawfulProcess (partyLeadership democraticProcess lawfulProcess : Bool) (h : appointmentPrinciples partyLeadership democraticProcess lawfulProcess = true) : lawfulProcess = true := by
  simp [appointmentPrinciples, Bool.and_eq_true] at h
  grind

example : appointmentPrinciples true true true = true := by decide
example : appointmentPrinciples true true false = false := by decide
```

</details>

> 第四条　市人大常委会任免本市国家权力机关中的下列人员：
> （一）在市人民代表大会闭会期间，根据市人大常委会主任会议的提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员；
> （二）根据市人大常委会主任会议的提名，任免市人大常委会代表资格审查委员会主任委员、副主任委员、委员；
> （三）根据市人大常委会主任会议的提名，任免市人大常委会副秘书长、各办事机构和各工作机构负责人。
> 前款规定的市人民代表大会各专门委员会组成人员的人选，由市人大常委会主任会议在市人民代表大会代表中提名；市人大常委会代表资格审查委员会组成人员的人选，由市人大常委会主任会议在市人大常委会组成人员中提名。

[第 4 条 · 专门委员会个别副主任委员和部分委员 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会个别副主任委员和部分委员。常委会在市人代会闭会期间依主任会议提名任免，候选人为市人大代表 -/
def specialCommitteeAppointment (recess directorsNomination cityDeputy listedRole : Bool) : Bool := recess && directorsNomination && cityDeputy && listedRole
theorem specialCommitteeAppointmentRequiresCityDeputy (recess directorsNomination cityDeputy listedRole : Bool) (h : specialCommitteeAppointment recess directorsNomination cityDeputy listedRole = true) : cityDeputy = true := by
  simp [specialCommitteeAppointment, Bool.and_eq_true] at h
  grind

example : specialCommitteeAppointment true true true true = true := by decide
example : specialCommitteeAppointment true true false true = false := by decide
```

</details>

> 第五条　市人大常委会任免本市国家行政机关中的下列人员：
> （一）在市人民代表大会闭会期间，根据市长的提名，决定个别副市长的任免；
> （二）根据市长的提名，决定属于市人民政府组成人员的秘书长、局长、委员会主任的任免，报省人民政府备案。

[第 5 条 · 行政机关任免 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关任免。个别副市长的任免须闭会和市长提名，所列市政府组成人员的任免须市长提名和报省政府备案 -/
def administrativeAppointment (deputyMayor recess mayorNomination provincialFiling : Bool) : Bool :=
  mayorNomination && (if deputyMayor then recess else provincialFiling)
theorem memberAppointmentRequiresFiling (r m f : Bool) (h : administrativeAppointment false r m f = true) : f = true := by
  simp [administrativeAppointment, Bool.and_eq_true] at h
  exact h.2

example : administrativeAppointment true true true false = true := by decide
example : administrativeAppointment false true true false = false := by decide
```

</details>

> 第六条　根据市监察委员会主任的提名，任免市监察委员会副主任、委员。

[第 6 条 · 监察机关所列职务 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监察机关所列职务。市监察委员会副主任和委员由市监察委员会主任提名后任免 -/
def supervisionAppointment (listedRole commissionChairNomination : Bool) : Bool := listedRole && commissionChairNomination
theorem supervisionAppointmentRequiresCommissionChairNomination (listedRole commissionChairNomination : Bool) (h : supervisionAppointment listedRole commissionChairNomination = true) : commissionChairNomination = true := by
  simp [supervisionAppointment, Bool.and_eq_true] at h
  grind

example : supervisionAppointment true true = true := by decide
example : supervisionAppointment true false = false := by decide
```

</details>

> 第七条　市人大常委会任免本市国家审判机关中的下列人员：
> （一）根据市中级人民法院院长提名，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员；
> （二）根据市中级人民法院院长提名，决定任免市三沙群岛人民法院院长，任免市三沙群岛人民法院副院长、庭长、副庭长、审判委员会委员、审判员，任免市三沙群岛人民法院人民陪审员。

[第 7 条 · 两级法院所列职位 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两级法院所列职位。市人大常委会依市中院院长提名任免条文列举人选 -/
def judicialAppointment (listedCourtRole intermediateCourtPresidentNomination : Bool) : Bool := listedCourtRole && intermediateCourtPresidentNomination
theorem judicialAppointmentRequiresIntermediateCourtPresidentNomination (listedCourtRole intermediateCourtPresidentNomination : Bool) (h : judicialAppointment listedCourtRole intermediateCourtPresidentNomination = true) : intermediateCourtPresidentNomination = true := by
  simp [judicialAppointment, Bool.and_eq_true] at h
  grind

example : judicialAppointment true true = true := by decide
example : judicialAppointment true false = false := by decide
```

</details>

> 第八条　市人大常委会任免本市国家检察机关中的下列人员：
> （一）根据市人民检察院检察长提名，任免市人民检察院副检察长、检察委员会委员、检察员；
> （二）根据市人民检察院检察长提名，决定任免市三沙群岛人民检察院检察长，任免市三沙群岛人民检察院副检察长、检察委员会委员、检察员。

[第 8 条 · 两级检察院所列职位 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两级检察院所列职位。市人大常委会依市检察院检察长提名任免条文列举人选 -/
def procuratorialAppointment (listedProcuratorialRole cityChiefProcuratorNomination : Bool) : Bool := listedProcuratorialRole && cityChiefProcuratorNomination
theorem procuratorialAppointmentRequiresCityChiefProcuratorNomination (listedProcuratorialRole cityChiefProcuratorNomination : Bool) (h : procuratorialAppointment listedProcuratorialRole cityChiefProcuratorNomination = true) : cityChiefProcuratorNomination = true := by
  simp [procuratorialAppointment, Bool.and_eq_true] at h
  grind

example : procuratorialAppointment true true = true := by decide
example : procuratorialAppointment true false = false := by decide
```

</details>

> 第九条　在市人民代表大会闭会期间，市人大常委会推选或者决定下列代理人选：
> （一）在市人大常委会主任因为健康情况不能工作或者缺位的时候，由市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止；
> （二）市长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副市长中决定代理的人选；
> （三）市监察委员会主任因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副主任中决定代理的人选；
> （四）市中级人民法院院长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副院长中决定代理的人选；
> （五）市人民检察院检察长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副检察长中决定代理的人选。决定代理检察长，须报省人民检察院和省人民代表大会常务委员会备案。

[第 9 条 · 代理检察长决定及备案 · 查看 Lean 形式化](三沙市人民代表大会常务委员会人事任免规定.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代理检察长决定及备案。闭会期间市检察长不能履职，由主任会议提名副检察长人选，决定后报省检察院及省人大常委会备案 -/
def actingProcuratorProcess (recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling : Bool) : Bool := recess && incapacity && directorsNomination && deputyProcurator && provincialProcuratorFiling && provincialStandingCommitteeFiling
theorem actingProcuratorProcessRequiresProvincialStandingCommitteeFiling (recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling : Bool) (h : actingProcuratorProcess recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling = true) : provincialStandingCommitteeFiling = true := by
  simp [actingProcuratorProcess, Bool.and_eq_true] at h
  grind

example : actingProcuratorProcess true true true true true true = true := by decide
example : actingProcuratorProcess true true true true true false = false := by decide
```

</details>

### [三沙市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403)

索引公布日 2026-06-25，施行日 2026-06-25。

> 第二条　本市地方性法规的制定、修改、废止和解释，以及其它相关立法活动，适用本条例。

[第 2 条 · 立法活动范围 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法活动范围。制定、修改、废止、解释及其他相关地方立法活动适用 -/
inductive Activity where
  | enactment | amendment | repeal | interpretation | relatedLegislation | unrelated

def localLegislativeActivity : Activity → Bool
  | .enactment | .amendment | .repeal | .interpretation | .relatedLegislation => true
  | .unrelated => false

theorem interpretationIsCovered : localLegislativeActivity .interpretation = true := rfl

example : localLegislativeActivity .enactment = true := by decide
example : localLegislativeActivity .unrelated = false := by decide
```

</details>

> 第八条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。

[第 8 条 · 通常事项立法权限 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常事项立法权限。在法律没有特别规定的通常情形下，市立法应有实际需要、属于依法可立法事项且不与上位规范抵触 -/
def ordinaryLocalLegislation (localNeed competentSubject consistentWithHigherLaw : Bool) : Bool := localNeed && competentSubject && consistentWithHigherLaw
theorem ordinaryLocalLegislationRequiresConsistentWithHigherLaw (localNeed competentSubject consistentWithHigherLaw : Bool) (h : ordinaryLocalLegislation localNeed competentSubject consistentWithHigherLaw = true) : consistentWithHigherLaw = true := by
  simp [ordinaryLocalLegislation, Bool.and_eq_true] at h
  grind

example : ordinaryLocalLegislation true true true = true := by decide
example : ordinaryLocalLegislation true true false = false := by decide
```

</details>

> 第二十七条　列入大会议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。

[第 27 条 · 交付表决前撤回 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回。已列入大会议程的法规案，在交付表决前经提案人请求并说明理由、主席团同意及向大会报告后终止审议 -/
def withdrawalEndsReview (onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly : Bool) : Bool := onAgenda && beforeVoteSubmission && sponsorRequest && reasonGiven && presidiumApproval && reportedToAssembly
theorem withdrawalEndsReviewRequiresPresidiumApproval (onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly : Bool) (h : withdrawalEndsReview onAgenda beforeVoteSubmission sponsorRequest reasonGiven presidiumApproval reportedToAssembly = true) : presidiumApproval = true := by
  simp [withdrawalEndsReview, Bool.and_eq_true] at h
  grind

example : withdrawalEndsReview true true true true true true = true := by decide
example : withdrawalEndsReview true true true true false true = false := by decide
```

</details>

> 第二十九条　市人大常委会制定除应当由市人民代表大会制定的地方性法规以外，属其职权范围内的地方性法规；在市人民代表大会闭会期间，可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 29 条 · 部分补充和修改 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分补充和修改。常委会在市人民代表大会闭会期间可以部分补充和修改大会制定的法规，但须符合原法规基本原则 -/
def partialAssemblyLawAmendment (assemblyLaw recess partialChange consistentWithBasicPrinciples : Bool) : Bool := assemblyLaw && recess && partialChange && consistentWithBasicPrinciples
theorem partialAssemblyLawAmendmentRequiresConsistentWithBasicPrinciples (assemblyLaw recess partialChange consistentWithBasicPrinciples : Bool) (h : partialAssemblyLawAmendment assemblyLaw recess partialChange consistentWithBasicPrinciples = true) : consistentWithBasicPrinciples = true := by
  simp [partialAssemblyLawAmendment, Bool.and_eq_true] at h
  grind

example : partialAssemblyLawAmendment true true true true = true := by decide
example : partialAssemblyLawAmendment true true true false = false := by decide
```

</details>

> 第三十六条　拟提请市人大常委会会议审议的地方性法规案，应当在会议举行的十五日前将法规案送市人大常委会；未按规定期限送达的，一般不列入该次市人大常委会会议议程。

[第 36 条 · 送达期限 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 送达期限。拟提请市人大常委会审议的法规案应提前至少十五日送交，逾期一般不列入当次议程 -/
def ordinaryAgendaEligibility (daysBefore : Nat) : Bool := 15 ≤ daysBefore
theorem lateSubmissionExcludedByDefault (d : Nat) (late : d < 15) : ordinaryAgendaEligibility d = false := by
  simp [ordinaryAgendaEligibility, Nat.not_le.mpr late]

example : ordinaryAgendaEligibility 15 = true := by decide
example : ordinaryAgendaEligibility 14 = false := by decide
```

</details>

> 第六十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 62 条 · 重新提出后列入议程 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出后列入议程。全体会议表决未通过、提案人认为必须制定且依法重新提出时，由相应主席团或主任会议决定是否列入议程 -/
def reintroducedBillOnAgenda (failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval : Bool) : Bool := failedFullMeetingVote && sponsorDeemsNecessary && reintroducedByProcedure && agendaApproval
theorem reintroducedBillOnAgendaRequiresAgendaApproval (failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval : Bool) (h : reintroducedBillOnAgenda failedFullMeetingVote sponsorDeemsNecessary reintroducedByProcedure agendaApproval = true) : agendaApproval = true := by
  simp [reintroducedBillOnAgenda, Bool.and_eq_true] at h
  grind

example : reintroducedBillOnAgenda true true true true = true := by decide
example : reintroducedBillOnAgenda true true true false = false := by decide
```

</details>

> 第六十八条　本条例自公布之日起施行。

[第 68 条 · 施行起点 · 查看 Lean 形式化](三沙市制定地方性法规条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。以公布日为施行起点 -/
def effectiveOnOrAfterPublication (publicationDay currentDay : Nat) : Bool := publicationDay ≤ currentDay
theorem effectiveOnPublicationDay (d : Nat) : effectiveOnOrAfterPublication d d = true := by
  simp [effectiveOnOrAfterPublication]

example : effectiveOnOrAfterPublication 4 4 = true := by decide
example : effectiveOnOrAfterPublication 4 3 = false := by decide
```

</details>

### [三沙市海洋环境保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a)

索引公布日 2024-11-10，施行日 2024-11-10。

> 第十五条　违反本规定，造成或者可能造成海洋环境污染、生态破坏的，或者有关证据可能灭失或者被隐匿的，依照本规定行使海洋环境监督管理权的部门和机构可以依法采取查封、扣押有关船舶、设施、设备、物品等行政强制措施。

[第 15 条 · 行政强制措施的授权条件 · 查看 Lean 形式化](三沙市海洋环境保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政强制措施的授权条件。对有监督管理权的部门和机构建模，污染或生态破坏及其可能性须与违反本规定相结合，证据可能灭失或被隐匿是另一触发情形。 -/
def enforcementGround (authorized violated pollutionOrDamage evidenceRisk : Bool) : Bool :=
  authorized && ((violated && pollutionOrDamage) || evidenceRisk)
theorem evidenceRiskSuffices (violated pollutionOrDamage : Bool) :
    enforcementGround true violated pollutionOrDamage true = true := by
  cases violated <;> cases pollutionOrDamage <;> rfl
example : enforcementGround true true true false = true := rfl
example : enforcementGround false true true true = false := rfl
```

</details>

> 第三十六条　本规定自2024年11月10日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241110 day

theorem boundary : ¬ started 20241109 ∧ started 20241110 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [三沙市西沙群岛水资源节约与保护规定](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d)

索引公布日 2019-11-30，施行日 2019-11-30。

> 第三条　本规定所称水资源，包括地表和地下的淡水、再生水、海水淡化水和补给水。其中，补给水是指由本市以外其他地点运至西沙群岛的淡水。

[第 3 条 · 补给水定义 · 查看 Lean 形式化](三沙市西沙群岛水资源节约与保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补给水定义。本市以外其他地点运至西沙群岛的淡水属补给水，纳入水资源 -/
def isSupplyWater (fresh externalOrigin deliveredToXisha : Bool) : Bool := fresh && externalOrigin && deliveredToXisha
theorem supplyWaterHasExternalOrigin (f o d : Bool) (h : isSupplyWater f o d = true) : o = true := by
  simp [isSupplyWater, Bool.and_eq_true] at h
  grind

example : isSupplyWater true true true = true := by decide
example : isSupplyWater true false true = false := by decide
```

</details>

> 第三十条　本规定规定的行政处罚，根据国务院、省人民政府相对集中行政处罚权的规定，确定由综合行政执法部门行使的,从其规定。

[第 30 条 · 相对集中行政处罚权 · 查看 Lean 形式化](三沙市西沙群岛水资源节约与保护规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政处罚权。国务院、省人民政府有关规定确定由综合行政执法部门行使的行政处罚权，从其规定 -/
def centralizedEnforcementApplies (stateCouncilAssigns provincialGovernmentAssigns : Bool) : Bool := stateCouncilAssigns || provincialGovernmentAssigns
theorem provincialAssignmentApplies (s : Bool) : centralizedEnforcementApplies s true = true := by
  simp [centralizedEnforcementApplies]

example : centralizedEnforcementApplies false true = true := by decide
example : centralizedEnforcementApplies false false = false := by decide
```

</details>

### [三沙市西沙群岛海龟保护规定](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a)

索引公布日 2019-08-20，施行日 2019-08-20。

> 第十一条　任何组织和个人未经批准不得进入海龟产卵保护区域，不得在外围进行排放噪声、投射灯光等干扰保护区域内海龟产卵繁殖的工程建设、生产经营等活动。

[第 11 条 · 保护区域入内审批 · 查看 Lean 形式化](三沙市西沙群岛海龟保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域入内审批。未经批准进入海龟产卵保护区域触发入内禁止。 -/
def entryProhibited (entersProtectedArea approved : Bool) : Bool :=
  entersProtectedArea && !approved
theorem unapprovedEntryProhibited : entryProhibited true false = true := rfl
example : entryProhibited true true = false := rfl
example : entryProhibited false false = false := rfl
```

</details>

> 第十三条　禁止在海龟产卵保护区域内进行采石、挖砂、砍伐，以及倾倒、弃置、堆放、处理垃圾和其他固体废物等破坏产卵场环境的活动。

[第 13 条 · 保护区域内采石及挖砂 · 查看 Lean 形式化](三沙市西沙群岛海龟保护规定.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域内采石及挖砂。在海龟产卵保护区域内进行采石或挖砂，触发本条相应禁止。 -/
def extractionProhibited (inProtectedArea quarrying sandExcavation : Bool) : Bool :=
  inProtectedArea && (quarrying || sandExcavation)
theorem sandExcavationProhibited (quarrying : Bool) :
    extractionProhibited true quarrying true = true := by
  cases quarrying <;> rfl
example : extractionProhibited true true false = true := rfl
example : extractionProhibited false false true = false := rfl
```

</details>

### [三沙市西沙群岛爱国卫生管理办法](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第三条　本办法所称爱国卫生工作，包括健康教育与健康促进、公共环境卫生管理、城乡环境卫生整治、饮用水安全保障和病媒生物预防控制等工作。

[第 3 条 · 健康教育与健康促进的范围 · 查看 Lean 形式化](三沙市西沙群岛爱国卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康教育与健康促进的范围。将健康教育和健康促进识别为爱国卫生工作的列举事项。 -/
inductive HealthWork where
  | education | promotion | unrelated
def enumeratedHealthEducation : HealthWork → Bool
  | .education | .promotion => true
  | .unrelated => false
theorem healthPromotionIncluded : enumeratedHealthEducation .promotion = true := rfl
example : enumeratedHealthEducation .education = true := rfl
example : enumeratedHealthEducation .unrelated = false := rfl
```

</details>

> 第十九条　市人民政府应当全面组织开展禁烟、控烟工作：
> （一）禁止在室内公共场所吸烟；
> （二）禁止未成年人吸烟。

[第 19 条 · 室内公共场所及未成年人禁烟 · 查看 Lean 形式化](三沙市西沙群岛爱国卫生管理办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室内公共场所及未成年人禁烟。在室内公共场所吸烟或者由未成年人吸烟，触发禁烟。 -/
def smokingProhibited (indoorPublicPlace minor : Bool) : Bool :=
  indoorPublicPlace || minor
theorem minorSmokingProhibited (indoorPublicPlace : Bool) :
    smokingProhibited indoorPublicPlace true = true := by
  cases indoorPublicPlace <;> rfl
example : smokingProhibited true false = true := rfl
example : smokingProhibited false false = false := rfl
```

</details>

> 第二十二条　对运送或携带上岛礁的动植物应当按照有关规定接受检验检疫，防止动物传染病、寄生虫病和植物危险性病、虫、杂草以及其他有害生物的传入，保障公民生命和公共卫生安全。

[第 22 条 · 上岛礁程序义务的触发 · 查看 Lean 形式化](三沙市西沙群岛爱国卫生管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上岛礁程序义务的触发。动植物以运输或者随身携带方式上岛礁，触发依有关规定受检的义务。 -/
def arrivalReviewRequired (animalOrPlant transported carried : Bool) : Bool :=
  animalOrPlant && (transported || carried)
theorem carriageRequiresReview (transported : Bool) :
    arrivalReviewRequired true transported true = true := by
  cases transported <;> rfl
example : arrivalReviewRequired true true false = true := rfl
example : arrivalReviewRequired true false false = false := rfl
```

</details>

> 第二十四条　在传染病疫情爆发、流行时，市爱卫办应当协调有关部门采取下列预防、控制措施：
> （一）加强对公共场所的消毒；
> （二）加强粪便管理，清除垃圾、污物；
> （三）加强自来水和其他饮用水的管理，保护饮用水源；
> （四）开展防病知识的宣传；
> （五）加强易使传染病传播扩散活动的卫生管理；
> （六）其他有利于传染病疫情预防、控制的措施。

[第 24 条 · 市爱卫办的协调程序 · 查看 Lean 形式化](三沙市西沙群岛爱国卫生管理办法.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市爱卫办的协调程序。疫情暴发或者流行时触发协调有关部门的职责。 -/
def coordinationRequired (outbreak epidemic : Bool) : Bool :=
  outbreak || epidemic
theorem epidemicTriggersCoordination (outbreak : Bool) :
    coordinationRequired outbreak true = true := by
  cases outbreak <;> rfl
example : coordinationRequired true false = true := rfl
example : coordinationRequired false false = false := rfl
```

</details>

### [三沙市西沙群岛生活垃圾分类管理办法](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53)

索引公布日 2023-04-06，施行日 2023-04-06。

> 第三条　生活垃圾分类管理遵循政府主导、全民参与、属地负责的原则。

[第 3 条 · 生活垃圾分类管理原则 · 查看 Lean 形式化](三沙市西沙群岛生活垃圾分类管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类管理原则。政府主导、全民参与与属地负责均为管理原则。 -/
def sortingPrinciplesMet (governmentLed publicParticipation localResponsibility : Bool) : Bool :=
  governmentLed && publicParticipation && localResponsibility
theorem localResponsibilityNecessary (governmentLed publicParticipation : Bool) :
    sortingPrinciplesMet governmentLed publicParticipation false = false := by
  cases governmentLed <;> cases publicParticipation <;> rfl
example : sortingPrinciplesMet true true true = true := rfl
example : sortingPrinciplesMet true false true = false := rfl
```

</details>

> 第十九条　收集、运输单位应当遵守下列规定：
> （一）根据生活垃圾的种类、数量、作业时间等要求，配备相应的运输车辆、船舶、设备和作业人员；
> （二）保持运输工具的密闭、整洁，并喷涂明显标识；
> （三）按照规定的时间、地点、线路分类收集、运输至指定场所；
> （四）按时分类收集生活垃圾并分类运输至规定的处置场所，不得混装混运，不得将危险废物、医疗废物、工业废物、建筑垃圾等混入生活垃圾；
> （五）运输过程中不得随意倾倒、丢弃、遗撒、滴漏；
> （六）建立台账，实时、如实记录收集的生活垃圾类别、数量、去向等情况，并定期向属地管委会报告；
> （七）制定生活垃圾分类收集、运输应急预案，报属地管委会备案。
> （八）其他有关法律、法规的规定和行业规范、操作规程。

[第 19 条 · 分类收运应急预案 · 查看 Lean 形式化](三沙市西沙群岛生活垃圾分类管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类收运应急预案。收集、运输单位应制定应急预案，并报属地管委会备案。 -/
def emergencyPlanDutyMet (prepared filedLocally : Bool) : Bool :=
  prepared && filedLocally
theorem unfiledPlanInsufficient : emergencyPlanDutyMet true false = false := rfl
example : emergencyPlanDutyMet true true = true := rfl
example : emergencyPlanDutyMet false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [三沙市人民代表大会常务委员会人事任免规定](原文/三沙市人民代表大会常务委员会人事任免规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](三沙市人民代表大会常务委员会人事任免规定.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [4](三沙市人民代表大会常务委员会人事任免规定.lean#L24) · [5](三沙市人民代表大会常务委员会人事任免规定.lean#L41) · [6](三沙市人民代表大会常务委员会人事任免规定.lean#L57) · [7](三沙市人民代表大会常务委员会人事任免规定.lean#L70) · [8](三沙市人民代表大会常务委员会人事任免规定.lean#L85) · [9](三沙市人民代表大会常务委员会人事任免规定.lean#L100) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 条件许可行为](条文补录901.lean#L12) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 派员职责核对](条文补录2801.lean#L13) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 何时开始施行](条文补录001.lean#L14) |
| [三沙市制定地方性法规条例](原文/三沙市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](三沙市制定地方性法规条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](三沙市制定地方性法规条例.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 组织实施主体](条文补录2201.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 制定编制主体](条文补录2201.lean#L25) · [第 17 条 · 主体许可行为](条文补录901.lean#L38) · [第 18 条 · 征求职责核对](条文补录2801.lean#L26) · [第 19 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 过半数](条文补录101.lean#L30) · [27](三沙市制定地方性法规条例.lean#L41) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [29](三沙市制定地方性法规条例.lean#L54) · [第 30 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 31 条 · 分句条件义务](条文补录601.lean#L27) · [第 32 条 · 决定审批主体](条文补录2201.lean#L38) · [第 33 条 · 条件义务](条文补录401.lean#L28) · [第 34 条 · 条件许可行为](条文补录901.lean#L51) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L26) · [36](三沙市制定地方性法规条例.lean#L67) · [第 37 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 41 条 · 条件义务](条文补录401.lean#L41) · [第 42 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 过半数](条文补录101.lean#L43) · [第 44 条 · 可选办理方式](条文补录3101.lean#L68) · [第 45 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 47 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 条件义务](条文补录401.lean#L54) · [第 50 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 51 条 · 条件义务](条文补录401.lean#L67) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 53 条 · 主体许可行为](条文补录901.lean#L64) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 57 条 · 条件义务](条文补录401.lean#L80) · [第 58 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 60 条 · 任一情形](条文补录001.lean#L27) · [第 61 条 · 并列行为核对](条文补录2301.lean#L12) · [62](三沙市制定地方性法规条例.lean#L79) · [第 63 条 · 条件义务](条文补录401.lean#L93) · [第 64 条 · 条件义务](条文补录401.lean#L106) · [第 65 条 · 主体许可行为](条文补录901.lean#L77) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [68](三沙市制定地方性法规条例.lean#L92) |
| [三沙市海洋环境保护规定](原文/三沙市海洋环境保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 义务](行为规范001.lean#L39) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L43) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 层级权限核对](条文补录4701.lean#L13) · [15](三沙市海洋环境保护规定.lean#L11) · [第 16 条 · 社会公开](条文补录1201.lean#L13) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 并列五项任务](条文补录1101.lean#L26) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 26 条 · 加强工作](条文补录1701.lean#L12) · [第 27 条 · 并列三项任务](条文补录1101.lean#L39) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 29 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [36](施行日期.lean#L1) |
| [三沙市西沙群岛水资源节约与保护规定](原文/三沙市西沙群岛水资源节约与保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](三沙市西沙群岛水资源节约与保护规定.lean#L11) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L58) · [第 10 条 · 义务](行为规范001.lean#L62) · [第 11 条 · 义务](行为规范001.lean#L66) · [第 12 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 13 条 · 义务](行为规范001.lean#L70) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L74) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L78) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 义务](行为规范001.lean#L82) · [第 20 条 · 并列义务](条文补录401.lean#L119) · [第 21 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 23 条 · 罚款区间](条文补录001.lean#L44) · [第 24 条 · 罚款区间](条文补录001.lean#L57) · [第 25 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L70) · [第 28 条 · 罚款区间](条文补录001.lean#L83) · [第 29 条 · 罚款区间](条文补录001.lean#L96) · [30](三沙市西沙群岛水资源节约与保护规定.lean#L24) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 33 条 · 办理管理主体](条文补录2201.lean#L51) · [第 34 条 · 何时开始施行](条文补录001.lean#L109) |
| [三沙市西沙群岛海龟保护规定](原文/三沙市西沙群岛海龟保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L89) · [第 5 条 · 义务](行为规范001.lean#L93) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 7 条 · 及时办理](条文补录1201.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 列举情形之一](条文补录301.lean#L34) · [11](三沙市西沙群岛海龟保护规定.lean#L11) · [第 12 条 · 工作日数余量](条文补录001.lean#L122) · [13](三沙市西沙群岛海龟保护规定.lean#L22) · [第 14 条 · 制定编制主体](条文补录2201.lean#L64) · [第 15 条 · 义务](行为规范001.lean#L101) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 及时办理](条文补录1201.lean#L65) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 21 条 · 罚款区间](数值规则.lean#L24) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 23 条 · 罚款区间](条文补录001.lean#L137) · [第 24 条 · 倍数罚款](条文补录101.lean#L57) · [第 25 条 · 倍数罚款](条文补录101.lean#L73) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 法律法规转致](条文补录1001.lean#L52) · [第 29 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [三沙市西沙群岛爱国卫生管理办法](原文/三沙市西沙群岛爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [3](三沙市西沙群岛爱国卫生管理办法.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L108) · [第 6 条 · 并列四项任务](条文补录1101.lean#L52) · [第 7 条 · 指定主体实际经办的核对](条文补录14402.lean#L44) · [第 8 条 · 分项义务](条文补录301.lean#L54) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L112) · [第 11 条 · 义务](行为规范001.lean#L116) · [第 12 条 · 指定主体实际经办的核对](条文补录14402.lean#L61) · [第 13 条 · 义务](行为规范001.lean#L120) · [第 14 条 · 义务](行为规范001.lean#L124) · [第 15 条 · 义务](行为规范001.lean#L128) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 义务](行为规范001.lean#L136) · [第 18 条 · 禁止行为](条文补录001.lean#L150) · [19](三沙市西沙群岛爱国卫生管理办法.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [22](三沙市西沙群岛爱国卫生管理办法.lean#L40) · [第 23 条 · 普遍义务](条文补录701.lean#L14) · [24](三沙市西沙群岛爱国卫生管理办法.lean#L53) · [第 25 条 · 罚款区间](数值规则.lean#L43) · [第 26 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 27 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 29 条 · 主体许可行为](条文补录901.lean#L90) · [第 30 条 · 何时开始施行](条文补录001.lean#L167) |
| [三沙市西沙群岛生活垃圾分类管理办法](原文/三沙市西沙群岛生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [3](三沙市西沙群岛生活垃圾分类管理办法.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L143) · [第 5 条 · 并列两项任务](条文补录1101.lean#L65) · [第 6 条 · 义务](行为规范001.lean#L147) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 可选办理方式](条文补录3101.lean#L82) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 13 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [19](三沙市西沙群岛生活垃圾分类管理办法.lean#L24) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 分项义务](条文补录301.lean#L78) · [第 23 条 · 办理管理主体](条文补录2201.lean#L77) · [第 24 条 · 义务](行为规范001.lean#L155) · [第 25 条 · 义务](行为规范001.lean#L159) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 责令事项核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L180) · [第 29 条 · 罚款区间](数值规则.lean#L56) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 31 条 · 何时开始施行](条文补录14201.lean#L31) |
