import Std

/- 《天津市气象灾害防御条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-07-17
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
-/

namespace LocalLaw.«天津市».«本级».«天津市气象灾害防御条例»

/- 原文
第三条　气象灾害防御工作实行以人为本、科学防御、统筹规划、政府主导、分级负责、部门联动、社会参与的原则。
-/

/- 气象灾害防御总体原则。七项并列原则包括以人为本、科学防御、统筹规划、政府主导、分级负责、部门联动及社会参与 -/
structure DisasterPreventionPrinciples where
  peopleCentered : Bool
  scienceBased : Bool
  coordinatedPlanning : Bool
  governmentLed : Bool
  tieredResponsibility : Bool
  interagencyCoordination : Bool
  publicParticipation : Bool

def coversAllPrinciples (p : DisasterPreventionPrinciples) : Bool :=
  p.peopleCentered && p.scienceBased && p.coordinatedPlanning &&
    p.governmentLed && p.tieredResponsibility && p.interagencyCoordination &&
    p.publicParticipation

theorem socialParticipationRequired (p : DisasterPreventionPrinciples)
    (h : p.publicParticipation = false) : coversAllPrinciples p = false := by
  simp [coversAllPrinciples, h]

example : coversAllPrinciples ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : coversAllPrinciples ⟨true, true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«天津市».«本级».«天津市气象灾害防御条例»
