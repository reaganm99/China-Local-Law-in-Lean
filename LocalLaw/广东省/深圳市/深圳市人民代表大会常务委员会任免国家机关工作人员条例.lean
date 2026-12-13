import Std

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
深圳市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-08
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文
第十七条　市人大常委会会议表决任免案前，市人大常委会组成人员认为有足以影响任免的问题，经主任会议决定，可以不付表决。
列入市人大常委会会议议程的任免案，在交付表决前，提案人要求撤回的，经主任会议同意，对该任免案的审议即行终止。
-/

/- 付表决前的两类程序。任免疑问与议程上案件的撤回分别须主任会议作出相应决定。 -/
def mayWithholdVote (beforeVote concern chairDecision : Bool) : Bool :=
  beforeVote && concern && chairDecision

def endsReview (onAgenda beforeSubmission withdrawalRequested approved : Bool) : Bool :=
  onAgenda && beforeSubmission && withdrawalRequested && approved

theorem requestAloneDoesNotEndReview (onAgenda beforeSubmission : Bool) :
    endsReview onAgenda beforeSubmission true false = false := by
  simp [endsReview]

example : endsReview true true true true = true := by decide
example : mayWithholdVote true true false = false := by decide

/- 原文
第二十四条　除下列职务以外，市人大常委会任命的国家机关工作人员，在市人民代表大会换届后，职务不作变动的，一般不需要提请重新任命：
（一）市长提请决定任命的职务；
（二）市人大常委会代表资格审查委员会主任委员、副主任委员、委员，市人大常委会各工作委员会委员。
-/

/- 换届后职务未变动的一般规则。排除市长提请决定任命的职务、代表资格审查委员会职务和常委会工作委员会委员。 -/
def generallyNoReappointment
    (appointedByCommittee afterTermChange unchanged mayoralNomination credentialsCommittee
      workingCommitteeMember : Bool) : Bool :=
  appointedByCommittee && afterTermChange && unchanged &&
    !(mayoralNomination || credentialsCommittee || workingCommitteeMember)

theorem mayoralNominationExcluded (a b c d e : Bool) :
    generallyNoReappointment a b c true d e = false := by
  simp [generallyNoReappointment]

example : generallyNoReappointment true true true false false false = true := by decide
example : generallyNoReappointment true true true false false true = false := by decide

/- 原文
第二十五条　市人大常委会任命的国家机关工作人员，因工作机构名称变更，职责范围没有变动的，不再重新任命，但是应当报市人大常委会备案。
-/

/- 机构更名但职责范围不变。适用时无需重新任命，仍须报常委会备案。 -/
def renameProcedure (appointedByCommittee institutionRenamed dutiesUnchanged : Bool) :
    Option (Bool × Bool) :=
  if appointedByCommittee && institutionRenamed && dutiesUnchanged then
    some (false, true)
  else none

theorem filingStillRequired :
    renameProcedure true true true = some (false, true) := by decide

example : renameProcedure true true true = some (false, true) := by decide
example : renameProcedure true true false = none := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会任免国家机关工作人员条例»


/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
深圳市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-08
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会任免国家机关工作人员条例».Extra7

/- 原文
第七条　[市人大常委会根据市监察委员会主任提名，任免市监察委员会副主任和委员。]{.mark}
-/

/- 监督委员会人员的任免程序。市人大常委会根据市监察委员会主任提名，任免副主任和委员 -/
def supervisoryCommissionAppointment (municipalStandingCommittee nominatedBySupervisionDirector deputyDirector commissionMember : Bool) : Bool :=
  municipalStandingCommittee && nominatedBySupervisionDirector && (deputyDirector || commissionMember)

theorem supervisoryCommissionAppointmentBoundary :
    supervisoryCommissionAppointment true true true true = true ∧ supervisoryCommissionAppointment true false true true = false := by decide

example : supervisoryCommissionAppointment true true true true = true := by decide
example : supervisoryCommissionAppointment true false true true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会任免国家机关工作人员条例».Extra7
