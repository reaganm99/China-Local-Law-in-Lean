import Std

/- 《辽宁省人民代表大会议事规则》
辽宁省人民代表大会 · 索引公布日 2023-01-16，施行日 2023-01-16
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会议事规则»

/- 原文
第三十三条　代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在省人民代表大会闭会后审议。有关专门委员会进行审议后，向省人民代表大会常务委员会提出审议结果报告，经省人民代表大会常务委员会审议通过后，印发省人民代表大会下次会议。
-/

/- 联名议案闭会后审议及报告印发。十人以上联名且主席团决定不列入本次议程的议案交专委会闭会后审议，审议结果经常委会通过后印发下次会议。 -/
def postSessionReview (sponsors : Nat) (excludedFromAgenda : Bool) : Bool :=
  decide (10 ≤ sponsors) && excludedFromAgenda

def circulateNextMeeting (sponsors : Nat)
    (excludedFromAgenda committeeReviewed standingApproved : Bool) : Bool :=
  postSessionReview sponsors excludedFromAgenda && committeeReviewed && standingApproved

theorem noCirculationWithoutStandingApproval (sponsors : Nat)
    (excludedFromAgenda committeeReviewed : Bool) :
    circulateNextMeeting sponsors excludedFromAgenda committeeReviewed false = false := by
  simp [circulateNextMeeting]

example : circulateNextMeeting 10 true true true = true := by decide
example : circulateNextMeeting 9 true true true = false := by decide
example : circulateNextMeeting 10 false true true = false := by decide

/- 原文
第六十五条　会议表决议案可以采用无记名按表决器、举手等方式，由主席团决定。
预备会议、主席团会议表决，采用举手方式。
-/

/- 预备会议和主席团会议的表决方式。预备会议、主席团会议采用举手方式表决。 -/
inductive SpecifiedMeeting where
  | preparatory
  | presidium

def specifiedVotingMethod : SpecifiedMeeting → Bool → Bool
  | .preparatory, byHands => byHands
  | .presidium, byHands => byHands

theorem specifiedMeetingsRequireHands (meeting : SpecifiedMeeting) :
    specifiedVotingMethod meeting false = false := by
  cases meeting <;> rfl

example : specifiedVotingMethod .preparatory true = true := by decide
example : specifiedVotingMethod .presidium false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会议事规则»
