import Std

/- 《东莞市茅洲河流域协同保护规定》
东莞市人民代表大会常务委员会 · 索引公布日 2025-10-23，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市茅洲河流域协同保护规定»

/- 原文
第一条　为了加强东莞、深圳两市对茅洲河流域的协同保护，合理利用流域资源，改善流域生态环境，防治污染，推动流域高质量发展，根据有关法律、法规，结合本市实际制定本规定。
-/

/- 流域协同保护目的。规定旨在加强莞深流域协同保护并合理利用资源、改善生态、防治污染、推动高质量发展。 -/
inductive BasinPurpose where
  | jointProtection | reasonableResourceUse | improveEcology | preventPollution | highQualityDevelopment | setHousingRent

def basinProtectionPurposeDuty : BasinPurpose → Bool
  | .jointProtection => true
  | .reasonableResourceUse => true
  | .improveEcology => true
  | .preventPollution => true
  | .highQualityDevelopment => true
  | _ => false
theorem basinProtectionPurpose : basinProtectionPurposeDuty .jointProtection = true := by decide
example : basinProtectionPurposeDuty .setHousingRent = false := by decide
example : basinProtectionPurposeDuty .highQualityDevelopment = true := by decide

end LocalLaw.«广东省».«东莞市».«东莞市茅洲河流域协同保护规定»
