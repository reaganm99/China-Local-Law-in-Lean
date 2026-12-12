import Std

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-07-03，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州冷水鱼产业促进条例»

/- 原文
第十条　自治州和有关县（市）人民政府及其有关部门应当建立健全冷水鱼品牌运营管理制度，完善冷水鱼区域公用品牌、企业品牌和产品品牌培育、推介、保护机制，增强品牌市场竞争力。对获得地理标志农产品、有机农产品、绿色食品、名特优新农产品、国家现代农业全产业链标准化示范基地等冷水鱼生产经营主体，给予补助或者奖励。
-/

/- 指定认定或资质的补助奖励。取得所列认定或资质的冷水鱼生产经营主体应获补助或奖励。参数 otherRecognition 代表条文等字包含的其他认定或资质。 -/
def qualifiesForBrandSupport
    (operator geo organic green specialty demonstration otherRecognition : Bool) : Bool :=
  operator && (geo || organic || green || specialty || demonstration || otherRecognition)

theorem organicRecognitionQualifies (green specialty demonstration otherRecognition : Bool) :
    qualifiesForBrandSupport true false true green specialty demonstration otherRecognition = true := by
  rfl

example : qualifiesForBrandSupport true false false false false true false = true := by decide
example : qualifiesForBrandSupport false true false false false false false = false := by decide

/- 原文
第十四条　自治州和有关县（市）人民政府应当将冷水鱼产业发展经费列入财政预算，统筹利用相关资金，支持冷水鱼产业发展。鼓励社会资本加大对冷水鱼产业的投入。
鼓励金融机构在信贷、投资等方面对冷水鱼生产经营主体给予支持，鼓励保险机构根据冷水鱼产业发展的需要开发保险品种，扩大冷水鱼产业保险覆盖面。
-/

/- 产业发展经费的财政安排。自治州和有关县（市）政府须将发展经费列入预算，并统筹利用相关资金支持产业发展。 -/
def meetsFundingDuties (autonomousPrefecture relevantCounty budgeted coordinated : Bool) : Bool :=
  !(autonomousPrefecture || relevantCounty) || (budgeted && coordinated)

theorem budgetAloneDoesNotSatisfyDuties (autonomousPrefecture relevantCounty : Bool)
    (applicable : (autonomousPrefecture || relevantCounty) = true) :
    meetsFundingDuties autonomousPrefecture relevantCounty true false = false := by
  simp [meetsFundingDuties, applicable]

example : meetsFundingDuties false true true true = true := by decide
example : meetsFundingDuties true false false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州冷水鱼产业促进条例»
