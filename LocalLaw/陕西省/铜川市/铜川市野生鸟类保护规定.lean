import Std

/- 《铜川市野生鸟类保护规定》
铜川市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市野生鸟类保护规定»

/- 原文
第一条　为了加强野生鸟类保护，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》、《陕西省实施〈中华人民共和国野生动物保护法〉办法》、《陕西省人民代表大会常务委员会关于加强野生鸟类保护的决定》等法律法规，结合本市实际，制定本规定。
-/

/- 立法目的。按原文顺序以零至三编码保护鸟类、维护生物多样性和生态平衡、推进生态文明建设及促进人与自然和谐共生。 -/
def isBirdProtectionPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem ecologicalCivilizationIsPurpose : isBirdProtectionPurpose 2 = true := by decide

example : isBirdProtectionPurpose 2 = true := by decide
example : isBirdProtectionPurpose 4 = false := by decide

/- 原文
第二条　本规定所保护的野生鸟类，是指本行政区域内国家重点保护、省重点保护和有重要生态、科学、社会价值的野生鸟类，包括野生鸟类的蛋、幼体和成体。
-/

/- 地域和保护类别。本行政区域内属于国家重点、省重点或具重要生态科学社会价值类别的野生鸟类纳入保护。 -/
def isCoveredCategory (withinArea national provincial valuable : Bool) : Bool :=
  withinArea && (national || provincial || valuable)

theorem localProvincialCategoryCovered : isCoveredCategory true false true false = true := by decide

example : isCoveredCategory true false true false = true := by decide
example : isCoveredCategory false false true false = false := by decide

/- 原文
第八条　违反本规定的行为，依照《中华人民共和国野生动物保护法》、《陕西省实施〈中华人民共和国野生动物保护法〉办法》、《陕西省人民代表大会常务委员会关于加强野生鸟类保护的决定》及相关法律法规的规定处罚。
-/

/- 处罚依据转引。违反本规定的行为适用条文列举的国家法律、省级法规或决定，以及其他相关法律法规。 -/
def usesExternalPenaltyAuthority (violation nationalLaw provincialMeasures provincialDecision otherRelevantLaw : Bool) : Bool :=
  violation && (nationalLaw || provincialMeasures || provincialDecision || otherRelevantLaw)

theorem relevantLawCanSupplyPenaltyAuthority : usesExternalPenaltyAuthority true false false false true = true := by decide

example : usesExternalPenaltyAuthority true false false false true = true := by decide
example : usesExternalPenaltyAuthority true false false false false = false := by decide

/- 原文
第九条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行野生鸟类保护职责。
-/

/- 开发区履职。国务院或省政府批准设立的开发区依市政府授权在本区域内履行保护职责。 -/
def zoneExercisesDuties (stateApproved provinceApproved cityAuthorized inZone : Bool) : Bool :=
  (stateApproved || provinceApproved) && cityAuthorized && inZone

theorem authorizedProvincialZoneExercisesDuties : zoneExercisesDuties false true true true = true := by decide

example : zoneExercisesDuties false true true true = true := by decide
example : zoneExercisesDuties false true false true = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市野生鸟类保护规定»
