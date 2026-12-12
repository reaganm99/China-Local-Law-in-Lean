import Std

/- 《常州市水生态环境保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
-/

namespace LocalLaw.«江苏省».«常州市».«常州市水生态环境保护条例»

/- 原文
第二十二条　市、相关县级市（区）人民政府应当根据本条例第十一条所列重点保护区域的水生态环境保护规划，在重点保护区域内的重点湖泊、骨干河道等沿岸建设岸线植被缓冲带、隔离带、湖口人工湿地等生态安全缓冲区；在城市近郊、工业集聚区周边等区域，可以整合湿地、水网等自然要素，结合公园、生态林等建设，因地制宜建设人工湿地、水源涵养林等生态安全缓冲区。
-/

/- 市及相关县级市、区人民政府建设生态安全缓冲区。根据重点保护区域的水生态环境保护规划，在区域内重点湖泊、骨干河道等沿岸建设缓冲区；在城市近郊、工业集聚区周边等区域可以因地制宜建设。 -/
def bufferZoneConstruction (inProtectedArea specifiedShore discretionaryLocation : Bool) :
    Bool × Bool :=
  (inProtectedArea && specifiedShore, discretionaryLocation)

theorem discretionaryLocationDoesNotRemoveDuty :
    (bufferZoneConstruction true true true).1 = true := rfl

example : bufferZoneConstruction true true false = (true, false) := rfl
example : bufferZoneConstruction false true true = (false, true) := rfl

/- 原文
第五十八条　违反本条例规定，因破坏水生态环境造成他人损害的，应当依法承担侵权责任。
违反国家规定造成水生态环境损害的，国家规定的机关或者法律规定的组织有权依法请求侵权人承担生态环境损害赔偿责任。
对破坏水生态环境损害社会公共利益的行为，符合法律规定的机关和组织可以依法向人民法院提起公益诉讼。
-/

/- 破坏水生态环境的侵权责任、赔偿请求与公益诉讼。违反条例且因破坏水生态环境造成他人损害的，依法承担侵权责任。违反国家规定并造成水生态环境损害时，规定的机关或组织可依法请求赔偿；破坏水生态环境且损害社会公共利益时，符合法律规定的机关和组织可依法提起公益诉讼。 -/
def privateWaterEcologyTort (violatesOrdinance damagesOthersThroughEcologicalHarm : Bool) : Bool :=
  violatesOrdinance && damagesOthersThroughEcologicalHarm

def waterEcologyCompensationClaim (violatesNationalRules harmsWaterEcology eligibleClaimant : Bool) : Bool :=
  violatesNationalRules && harmsWaterEcology && eligibleClaimant

def waterEcologyPublicInterestAction (damagesWaterEcology harmsPublicInterest eligibleClaimant : Bool) : Bool :=
  damagesWaterEcology && harmsPublicInterest && eligibleClaimant

theorem compensationRequiresEligibleClaimant (violatesNationalRules harmsWaterEcology : Bool) :
    waterEcologyCompensationClaim violatesNationalRules harmsWaterEcology false = false := by
  simp [waterEcologyCompensationClaim]

example : waterEcologyCompensationClaim true true true = true := rfl
example : waterEcologyCompensationClaim false true true = false := rfl
example : privateWaterEcologyTort true false = false := rfl
example : privateWaterEcologyTort true true = true := rfl
example : waterEcologyPublicInterestAction true true true = true := rfl
example : waterEcologyPublicInterestAction true false true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市水生态环境保护条例»
