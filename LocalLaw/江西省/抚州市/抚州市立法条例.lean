import Std

/- 《抚州市立法条例》
抚州市人民代表大会 · 索引公布日 2017-03-31，施行日 2017-03-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市立法条例»

/- 原文
第六条　除本条例第五条规定的外，下列事项由市人民代表大会常务委员会制定地方性法规：
（一）本市城乡建设与管理、环境保护、历史文化保护等方面需要作出具体规定的事项；
（二）法律规定由设区的市人民代表大会常务委员会制定法规的事项；
（三）市人民代表大会依法授权常务委员会制定法规的事项。
在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 第二款部分补充和修改。市人民代表大会闭会期间，常委会可对该大会制定的地方性法规作部分补充和修改，但不得抵触基本原则 -/
def partialAmendmentAllowed (inRecess enactedByAssembly isPartial conflictsWithBasicPrinciples : Bool) : Bool :=
  inRecess && enactedByAssembly && isPartial && !conflictsWithBasicPrinciples

theorem conflictPrecludesPartialAmendment (inRecess enactedByAssembly isPartial : Bool) :
    partialAmendmentAllowed inRecess enactedByAssembly isPartial true = false := by
  simp [partialAmendmentAllowed]

example : partialAmendmentAllowed true true true false = true := by decide
example : partialAmendmentAllowed false true true false = false := by decide

/- 原文
第四十二条　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，对该法规案的审议即行终止。
-/

/- 重大分歧搁置或暂不付表决后的终止。已列入常委会会议审议的法规案，重大分歧导致搁置满两年，或者暂不付表决满两年且未再次列入审议的，由主任会议报告并终止审议 -/
def terminationRequired (listed majorDisagreement deferredVote relisted : Bool)
    (shelvedYears deferredYears : Nat) : Prop :=
  listed = true ∧
    ((majorDisagreement = true ∧ 2 ≤ shelvedYears) ∨
     (deferredVote = true ∧ 2 ≤ deferredYears ∧ relisted = false))

theorem relistingLeavesDisagreementGround (majorDisagreement deferredVote : Bool)
    (shelvedYears deferredYears : Nat) :
    terminationRequired true majorDisagreement deferredVote true shelvedYears deferredYears ↔
      majorDisagreement = true ∧ 2 ≤ shelvedYears := by
  simp [terminationRequired]

example : terminationRequired true false true false 0 2 := by
  unfold terminationRequired
  decide
example : ¬ terminationRequired true false true true 0 2 := by
  unfold terminationRequired
  decide

end LocalLaw.«江西省».«抚州市».«抚州市立法条例»


/- 《抚州市立法条例》
抚州市人民代表大会 · 索引公布日 2017-03-31，施行日 2017-03-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市立法条例».Extra56

/- 原文
第五十六条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。
-/

/- 两款全文。原机关未通过或省人大常委会不予批准时，提案人认为必须制定且遵照规定程序的，可以向原机关重提。市人大会议议程由主席团决定，市人大常委会会议议程由主任会议决定。 -/
inductive LegislativeBody where
  | congress | standingCommittee

inductive ReviewOutcome where
  | failedLocalVote | deniedProvincialApproval | approved

inductive AgendaAuthority where
  | presidium | councilOfChairpersons

def resubmission (body : LegislativeBody) (outcome : ReviewOutcome)
    (proposerConsidersNecessary followsPrescribedProcedure : Bool) :
    Option (LegislativeBody × AgendaAuthority) :=
  match outcome with
  | .approved => none
  | .failedLocalVote | .deniedProvincialApproval =>
    if proposerConsidersNecessary && followsPrescribedProcedure then
      match body with
      | .congress => some (.congress, .presidium)
      | .standingCommittee => some (.standingCommittee, .councilOfChairpersons)
    else none

theorem standing_committee_resubmission :
    resubmission .standingCommittee .deniedProvincialApproval true true =
      some (.standingCommittee, .councilOfChairpersons) := rfl

example : resubmission .congress .failedLocalVote true true =
    some (.congress, .presidium) := rfl
example : resubmission .congress .deniedProvincialApproval true false = none := rfl
example : resubmission .standingCommittee .approved true true = none := rfl

end LocalLaw.«江西省».«抚州市».«抚州市立法条例».Extra56
