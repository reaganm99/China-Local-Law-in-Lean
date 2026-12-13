import Std

/- 《天津市医疗纠纷处置条例》
天津市人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
-/

namespace LocalLaw.«天津市».«本级».«天津市医疗纠纷处置条例»

/- 原文
第三十条　医务人员在执业活动中和人民调解员在调解过程中，其人格尊严、人身安全不受侵犯。
-/

/- 执业和调解中的人格与人身权益。医务人员执业及人民调解员调解中人格尊严、人身安全不受侵害 -/
def medicalDisputeDignityRights (medicalProfessionalPracticing peopleMediatorMediating personalDignity personalSafety : Bool) : Bool :=
  (medicalProfessionalPracticing || peopleMediatorMediating) && (personalDignity || personalSafety)

theorem medicalDisputeDignityRightsBoundary :
    medicalDisputeDignityRights true true true true = true ∧ medicalDisputeDignityRights true true false false = false := by decide

example : medicalDisputeDignityRights true true true true = true := by decide
example : medicalDisputeDignityRights true true false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市医疗纠纷处置条例»
