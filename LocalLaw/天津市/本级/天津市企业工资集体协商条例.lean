import Std

/- 《天津市企业工资集体协商条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-07-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
-/

namespace LocalLaw.«天津市».«本级».«天津市企业工资集体协商条例»

/- 原文
第十九条　工资集体协商会议由协商双方首席代表轮流主持，首次会议由提出协商意向一方的首席代表主持。
-/

/- 首次工资协商会议主持人。首次由提出协商意向的一方首席代表主持，此后双方首席代表轮流 -/
def firstWageNegotiationChair (wageBargainingMeeting chiefRepresentative firstMeeting initiatesBargaining chairsByRotation : Bool) : Bool :=
  wageBargainingMeeting && chiefRepresentative && ((firstMeeting && initiatesBargaining) || (!firstMeeting && chairsByRotation))

theorem firstWageNegotiationChairBoundary :
    firstWageNegotiationChair true true true true true = true ∧ firstWageNegotiationChair true true true false true = false := by decide

example : firstWageNegotiationChair true true true true true = true := by decide
example : firstWageNegotiationChair true true true false true = false := by decide

end LocalLaw.«天津市».«本级».«天津市企业工资集体协商条例»
