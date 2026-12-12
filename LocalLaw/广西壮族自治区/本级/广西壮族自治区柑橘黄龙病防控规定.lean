import Std

/- 《广西壮族自治区柑橘黄龙病防控规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区柑橘黄龙病防控规定»

/- 原文
第十一条　自治区人民政府和柑橘产区设区的市、县级人民政府应当逐步建立柑橘黄龙病防控政策性保险制度，鼓励和支持保险机构开展柑橘黄龙病防控相关保险业务，鼓励和支持柑橘种植者和柑橘种苗繁育者参加保险。
-/

/- 政策性保险制度的政府主体。自治区政府及柑橘产区设区的市、县政府应逐步建立政策性保险制度。 -/
def insuranceSystemDuty (autonomousRegionGovernment cityWithDistricts countyGovernment producingArea : Bool) : Bool :=
  autonomousRegionGovernment || ((cityWithDistricts || countyGovernment) && producingArea)

theorem localInsuranceDutyInProducingArea (cityWithDistricts countyGovernment : Bool) :
    insuranceSystemDuty false cityWithDistricts countyGovernment true =
      (cityWithDistricts || countyGovernment) := by
  simp [insuranceSystemDuty]

example : insuranceSystemDuty true false false false = true := by decide
example : insuranceSystemDuty false true false false = false := by decide

/- 原文
第二十条　柑橘产区县级以上人民政府对因柑橘黄龙病自然灾害遭受损失的柑橘种植者和柑橘种苗繁育者,应当采取必要的措施扶持其灾后恢复生产。
-/

/- 灾后恢复生产扶持义务。柑橘产区县级以上政府应扶持因规定的自然灾害遭受损失的柑橘种植者或种苗繁育者恢复生产。 -/
def recoverySupportDuty (countyOrAbove producingArea coveredDisasterLoss grower seedlingProducer : Bool) : Bool :=
  countyOrAbove && producingArea && coveredDisasterLoss && (grower || seedlingProducer)

theorem eitherProducerRoleQualifies (grower seedlingProducer : Bool) :
    recoverySupportDuty true true true grower seedlingProducer = (grower || seedlingProducer) := by
  rfl

example : recoverySupportDuty true true true false true = true := by decide
example : recoverySupportDuty true true false true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区柑橘黄龙病防控规定»
