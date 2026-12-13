import Std

/- 《长春市制定地方性法规的规定》
长春市人民代表大会常务委员会 · 索引公布日 2003-10-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
-/

namespace LocalLaw.«吉林省».«长春市».«长春市制定地方性法规的规定»

/- 原文
第九条　在法规中规定由市人民政府就某项事务另行规定的，市人民政府应当按照要求，在法规公布施行之日起３个月内做出规定，遇有特殊情况，可以延至６个月。
-/

/- 市人民政府依地方性法规另行规定的期限。自法规公布施行之日起通常三个月内作出规定，特殊情况可延至六个月。 -/
def withinRulemakingDeadline (special : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 3 ∨ (special = true ∧ elapsedMonths ≤ 6)

theorem late_rule_requires_special_circumstances (special : Bool) (elapsedMonths : Nat)
    (late : 3 < elapsedMonths) (timely : withinRulemakingDeadline special elapsedMonths) :
    special = true ∧ elapsedMonths ≤ 6 := by
  rcases timely with ordinary | extended
  · exact False.elim (Nat.not_le_of_lt late ordinary)
  · exact extended

example : withinRulemakingDeadline true 6 := by
  unfold withinRulemakingDeadline
  decide
example : ¬ withinRulemakingDeadline false 4 := by
  unfold withinRulemakingDeadline
  decide

/- 原文
第三十七条　法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付诸表决，交法制委员会和有关的专门委员会进一步审议。
-/

/- 常务委员会暂不将法规案付诸表决。两次会议审议后仍有重大问题，主任会议提出且全体会议同意时，可以暂不表决并交有关委员会进一步审议。 -/
def mayDeferVote (readings : Nat) (majorIssue proposed plenaryAgrees : Bool) : Prop :=
  readings = 2 ∧ majorIssue = true ∧ proposed = true ∧ plenaryAgrees = true

theorem deferral_requires_plenary_consent (readings : Nat) (majorIssue proposed : Bool)
    (permitted : mayDeferVote readings majorIssue proposed false) : False :=
  Bool.noConfusion permitted.2.2.2

example : mayDeferVote 2 true true true := by
  unfold mayDeferVote
  decide
example : ¬ mayDeferVote 2 true false true := by
  unfold mayDeferVote
  decide

end LocalLaw.«吉林省».«长春市».«长春市制定地方性法规的规定»
