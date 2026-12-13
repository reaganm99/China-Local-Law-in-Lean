import Std

/- 《山西省促进中小企业发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
-/

namespace LocalLaw.«山西省».«本级».«山西省促进中小企业发展条例»

/- 原文
第一条　为了促进中小企业高质量发展，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
-/

/- 制定依据与目的。记录首条明示的制定目的、上位法依据和本省实际 -/
def statesDraftingRationale (seeksQualityDevelopment citesPromotionLaw reflectsProvincialContext : Bool) : Bool :=
  seeksQualityDevelopment && citesPromotionLaw && reflectsProvincialContext

theorem omittingProvincialContextLeavesRationaleIncomplete
    (seeksQualityDevelopment citesPromotionLaw : Bool) :
    statesDraftingRationale seeksQualityDevelopment citesPromotionLaw false = false := by
  cases seeksQualityDevelopment <;> cases citesPromotionLaw <;> decide

example : statesDraftingRationale true true true = true := by decide
example : statesDraftingRationale true false true = false := by decide

/- 原文
第四条　本省执行全国统一的市场准入负面清单制度。市场准入负面清单以外的行业、领域、业务，中小企业均可依法平等进入。
-/

/- 负面清单以外的平等准入。中小企业可以依法平等进入全国统一负面清单以外的行业、领域、业务 -/
def coveredByEqualAccessClause (isSME listed meetsApplicableLaw : Bool) : Bool :=
  isSME && !listed && meetsApplicableLaw

theorem listedActivityOutsideEqualAccessClause (isSME meetsApplicableLaw : Bool) :
    coveredByEqualAccessClause isSME true meetsApplicableLaw = false := by
  cases isSME <;> cases meetsApplicableLaw <;> decide

example : coveredByEqualAccessClause true false true = true := by decide
example : coveredByEqualAccessClause true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省促进中小企业发展条例»
