import Std

/- 《柳州市职业教育产教融合促进条例》
柳州市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市职业教育产教融合促进条例»

/- 原文
第十条　市、县（区）人民政府应当支持职业学校、企业、科研机构聚焦重点行业和新兴产业共建产教融合示范基地（园区）、产教融合实践中心、重点实验室等职业教育产教融合创新平台，开展协同创新，推动基础研究成果向产业技术转化。
-/

/- 市、县（区）人民政府支持共建产教融合创新平台。支持职业学校、企业和科研机构围绕重点行业、新兴产业共建创新平台。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | other
  deriving DecidableEq

def innovationPlatformSupport (government : GovernmentLevel)
    (eligibleCoBuilders keyIndustry emergingIndustry innovationPlatform : Bool) : Bool :=
  (decide (government = .city) || decide (government = .countyOrDistrict)) &&
    eligibleCoBuilders && (keyIndustry || emergingIndustry) && innovationPlatform

theorem researchPlatformSupport (government : GovernmentLevel)
    (localGovernment : government = .city ∨ government = .countyOrDistrict) :
    innovationPlatformSupport government true false true true = true := by
  rcases localGovernment with h | h <;> rw [h] <;> decide

example : innovationPlatformSupport .city true true false true = true := by decide
example : innovationPlatformSupport .countyOrDistrict true false false true = false := by decide
example : innovationPlatformSupport .other true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市职业教育产教融合促进条例»
