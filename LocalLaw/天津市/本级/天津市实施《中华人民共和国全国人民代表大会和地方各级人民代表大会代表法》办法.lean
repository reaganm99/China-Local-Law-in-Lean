import Std

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第三十条　市、区和乡、民族乡、镇的人民代表大会五分之一以上的代表，有权提议临时召集本级人民代表大会会议。
-/

/- 代表提议临时召集本级会议的比例门槛。各级人大代表达到本级代表总数五分之一即满足联名人数要求 -/
def canProposeSpecialSession (total sponsors : Nat) : Prop :=
  total ≤ 5 * sponsors

theorem exactFifthQualifies (sponsors : Nat) :
    canProposeSpecialSession (5 * sponsors) sponsors := Nat.le_refl _

example : canProposeSpecialSession 101 21 := by unfold canProposeSpecialSession; decide
example : ¬ canProposeSpecialSession 101 20 := by unfold canProposeSpecialSession; decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»


/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-07-30
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法».Extra2

/- 原文
第二条　本市各级人民代表大会代表是本市各级国家权力机关组成人员。
本市各级人民代表大会代表每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止。
-/

/- 代表任期五年起止。本级人大代表任期五年，本届首次会议起至下届首次会议止 -/
def delegateTermOfOffice (localPeopleCongressDeputy fiveYearTerm currentOrLaterThanFirstMeeting beforeNextCongressFirstMeeting : Bool) : Bool :=
  localPeopleCongressDeputy && fiveYearTerm && currentOrLaterThanFirstMeeting && beforeNextCongressFirstMeeting

theorem delegateTermOfOfficeBoundary :
    delegateTermOfOffice true true true true = true ∧ delegateTermOfOffice true true true false = false := by decide

example : delegateTermOfOffice true true true true = true := by decide
example : delegateTermOfOffice true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法».Extra2
