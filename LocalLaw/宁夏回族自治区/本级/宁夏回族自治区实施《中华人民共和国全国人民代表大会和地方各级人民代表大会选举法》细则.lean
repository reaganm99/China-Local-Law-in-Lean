import Std

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则»

/- 原文
第二十九条　对公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日前向当地人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。
-/

/- 对公布的选民名单提出异议后的委员会和法院程序。分别检查公布后五日内申诉、委员会三日内决定、不服而在距选举至少五日时向当地法院起诉、法院于选举日前判决 -/
def voterListComplaintInTime (daysFromPublication : Nat) : Bool :=
  decide (daysFromPublication ≤ 5)

def committeeDecisionInTime (daysFromComplaint : Nat) : Bool :=
  decide (daysFromComplaint ≤ 3)

def localCourtChallengeAvailable (disagreesWithDecision : Bool) (daysBeforeElection : Nat) : Bool :=
  disagreesWithDecision && decide (5 ≤ daysBeforeElection)

def courtJudgmentInTime (judgmentDay electionDay : Nat) : Bool :=
  decide (judgmentDay < electionDay)

theorem courtChallengeRequiresDisagreement (days : Nat)
    (available : localCourtChallengeAvailable false days = true) : False := by
  simp [localCourtChallengeAvailable] at available

example : voterListComplaintInTime 5 && committeeDecisionInTime 3 &&
    localCourtChallengeAvailable true 5 && courtJudgmentInTime 19 20 = true := by decide
example : localCourtChallengeAvailable true 4 = false := by decide
example : courtJudgmentInTime 20 20 = false := by decide

/- 原文
第五十三条　对于县级人民代表大会代表，原选区选民五十人以上联名，对于乡级的人民代表大会代表，原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求，罢免要求应当写明罢免理由。
被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
县级的人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
表决罢免要求，由县级的人民代表大会常务委员会派有关负责人员主持。
-/

/- 向县级人大常委会书面提出罢免要求。原选区选民联名门槛随被提请罢免的代表层级而变，并须书面载明罢免理由 -/
inductive RecallTarget where
  | county
  | township

def recallRequestMayBeFiled (target : RecallTarget) (originalDistrictSignatures : Nat)
    (written givesReasons : Bool) : Bool :=
  let threshold := match target with
    | .county => 50
    | .township => 30
  decide (threshold ≤ originalDistrictSignatures) && written && givesReasons

theorem fiftySignaturesMeetCountyThreshold :
    recallRequestMayBeFiled .county 50 true true = true := by decide

example : recallRequestMayBeFiled .township 30 true true = true := by decide
example : recallRequestMayBeFiled .county 49 true true = false := by decide
example : recallRequestMayBeFiled .township 30 true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则»
