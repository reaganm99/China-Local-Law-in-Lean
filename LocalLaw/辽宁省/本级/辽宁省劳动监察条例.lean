import Std

/- 《辽宁省劳动监察条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612866c70f258d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省劳动监察条例»

/- 原文
第十八条　劳动监察人员实施监察必须两人以上，出示《劳动保障监察证》，并对被检查单位的商业、技术秘密予以保密。
-/

/- 劳动监察人数、证件及保密。至少两人、出示证件、保护商业秘密和技术秘密 -/
def inspectionMeetsRequirements (inspectors : Nat)
    (credentialsShown commercialSecretsProtected technicalSecretsProtected : Bool) : Bool :=
  decide (2 ≤ inspectors) && credentialsShown && commercialSecretsProtected &&
    technicalSecretsProtected

theorem singleInspectorInsufficient (credentials commercial technical : Bool) :
    inspectionMeetsRequirements 1 credentials commercial technical = false := rfl

example : inspectionMeetsRequirements 2 true true true = true := by decide
example : inspectionMeetsRequirements 2 true true false = false := by decide

/- 原文
第二十一条　违反本条例其他规定，在《中华人民共和国劳动合同法》、《劳动合同法实施条例》和《劳动保障监察条例》中有处罚规定的，按照法律、行政法规的规定执行。
-/

/- 违反本条例其他规定时的处罚依据。有该类违反行为且任一列明规范规定处罚时，依法律、行政法规执行 -/
def appliesReferencedPenalty (violatedOtherProvision contractLaw implementationRegulation
    inspectionRegulation : Bool) : Bool :=
  violatedOtherProvision && (contractLaw || implementationRegulation || inspectionRegulation)

theorem inspectionRegulationAloneSufficesWithViolation (violatedOtherProvision : Bool) :
    appliesReferencedPenalty violatedOtherProvision false false true = violatedOtherProvision := by
  cases violatedOtherProvision <;> rfl

example : appliesReferencedPenalty true false true false = true := by decide
example : appliesReferencedPenalty true false false false = false := by decide
example : appliesReferencedPenalty false false true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省劳动监察条例»
