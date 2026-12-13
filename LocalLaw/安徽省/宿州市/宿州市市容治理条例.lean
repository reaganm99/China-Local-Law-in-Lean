import Std

/- 《宿州市市容治理条例》
宿州市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市市容治理条例»

/- 原文
第三条　市容治理坚持以人为本、源头治理、政府主导、公众参与、协调创新的原则。
-/

/- 市容治理原则。以条文列明的五项原则共同描述市容治理原则。 -/
def principlesRequireParticipationCheck (peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation : Bool) : Bool :=
  peopleCentered && sourceGovernance && governmentLed && publicParticipation && coordinatedInnovation

theorem principlesRequireParticipation (peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation : Bool) :
    principlesRequireParticipationCheck peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation = true → publicParticipation = true := by
  intro h
  simp only [principlesRequireParticipationCheck, Bool.and_eq_true] at h
  exact h.1.2

example : principlesRequireParticipationCheck true true true true true = true := by decide

example : principlesRequireParticipationCheck true true true false true = false := by decide

end LocalLaw.«安徽省».«宿州市».«宿州市市容治理条例»
