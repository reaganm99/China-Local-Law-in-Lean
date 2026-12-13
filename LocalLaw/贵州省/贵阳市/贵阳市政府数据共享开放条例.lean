import Std

/- 《贵阳市政府数据共享开放条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市政府数据共享开放条例»

/- 原文
第一条　为了全面实施大数据战略行动，加快建设国家大数据（贵州）综合试验区，推动政府数据共享开放和开发应用，促进数字经济健康发展，提高政府治理能力和服务水平，激发市场活力和社会创造力，根据《中华人民共和国网络安全法》《贵州省大数据发展应用促进条例》和有关法律法规的规定，结合本市实际，制定本条例。
-/

/- 制定依据和目的。区分列明的上位依据、其他有关法律法规和结合本市实际，并记录政府数据共享开放和开发应用这一目的。 -/
def draftingRecord (national provincial relevant localConditions dataPurpose : Bool) : Bool :=
  national && provincial && relevant && localConditions && dataPurpose

theorem dataPurposeRequiredForRecord :
    draftingRecord true true true true false = false := by decide

example : draftingRecord true true true true true = true := by decide
example : draftingRecord true false true true true = false := by decide

/- 原文
第三十一条　违反本条例规定，在政府数据共享、开放过程中泄露国家秘密、商业秘密和个人隐私的，依照有关法律法规处罚。
-/

/- 违法泄露的处罚依据。违反本条例并在政府数据共享或开放过程中泄露所列受保护信息时，处罚适用有关法律法规。 -/
def referToRelevantPenaltyLaw (violation sharing opening protectedDisclosure : Bool) : Bool :=
  violation && (sharing || opening) && protectedDisclosure

theorem violationRequiredForReferral :
    referToRelevantPenaltyLaw false true false true = false := by decide

example : referToRelevantPenaltyLaw true false true true = true := by decide
example : referToRelevantPenaltyLaw true false false true = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市政府数据共享开放条例»
