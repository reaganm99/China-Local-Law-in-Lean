import Std

/- 《银川市促进非公有制经济发展条例》
银川市人民代表大会常务委员会 · 施行日 2004-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市促进非公有制经济发展条例»

/- 原文
第十九条　非公有制经济组织享有与其他市场主体平等的市场准入待遇。凡是国家法律、法规没有明令禁止的行业和商品，符合国家产业政策、行业标准条件的非公有制经济组织都可以生产、经营。
-/

/- 市场准入与生产经营条件。非公有制经济组织享受平等市场准入待遇。国家法律、法规未明令禁止的行业和商品，符合国家产业政策及行业标准条件的组织可以生产、经营。 -/
def privateBusinessMayOperate
    (nonPublic expresslyProhibited compliesWithPolicy meetsIndustryStandards : Bool) : Bool :=
  nonPublic && !expresslyProhibited && compliesWithPolicy && meetsIndustryStandards

theorem eligiblePrivateOrganizationMayOperate :
    privateBusinessMayOperate true false true true = true := by decide

example : privateBusinessMayOperate true true true true = false := by decide
example : privateBusinessMayOperate true false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市促进非公有制经济发展条例»
