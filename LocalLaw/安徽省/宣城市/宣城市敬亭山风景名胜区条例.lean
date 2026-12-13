import Std

/- 《宣城市敬亭山风景名胜区条例》
宣城市人民代表大会常务委员会 · 索引公布日 2018-06-29，施行日 2018-06-29
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市敬亭山风景名胜区条例»

/- 原文
第三十八条　违反本条例第十一条第一款、第二十二条、第二十六条第（二）（五）（十）（十一）（十二）（十三）项规定的，依照有关法律法规规定处罚。
违反本条例规定的行为，有关部门已经依法予以处罚的，风景区管理机构不再处罚。
-/

/- 第三十八条第二款。违反本条例的行为已经由有关部门依法处罚的，风景区管理机构不再处罚 -/
def repeatPenaltyCompliant (ordinanceViolation priorLawfulPenalty scenicAgencyPenalty : Bool) : Prop :=
  ordinanceViolation = true ∧ priorLawfulPenalty = true → scenicAgencyPenalty = false

theorem lawfulPriorPenaltyBarsScenicAgencyPenalty
    (ordinanceViolation priorLawfulPenalty : Bool)
    (violation : ordinanceViolation = true) (prior : priorLawfulPenalty = true) :
    ¬ repeatPenaltyCompliant ordinanceViolation priorLawfulPenalty true := by
  intro compliant
  cases compliant ⟨violation, prior⟩

example : repeatPenaltyCompliant true true false := by
  unfold repeatPenaltyCompliant
  decide

example : ¬ repeatPenaltyCompliant true true true := by
  unfold repeatPenaltyCompliant
  decide

end LocalLaw.«安徽省».«宣城市».«宣城市敬亭山风景名胜区条例»
