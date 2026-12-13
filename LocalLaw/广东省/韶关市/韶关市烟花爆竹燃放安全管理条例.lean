import Std

/- 《韶关市烟花爆竹燃放安全管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2018-12-10
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例»

/- 原文
第二条　本市行政区域内烟花爆竹的经营、运输、燃放等活动，适用本条例。
本市行政区域内禁止生产烟花爆竹。
-/

/- 行政区域内经营、运输、燃放和生产。在本市地域内，经营、运输、燃放适用本条例，生产另受禁止。 -/
inductive Art2Activity where
  | trade | transport | discharge | manufacture

def art2Rule (inCity : Bool) (activity : Art2Activity) : Option Bool :=
  if inCity then
    match activity with
    | .manufacture => some false
    | .trade | .transport | .discharge => some true
  else none

theorem localManufactureIsProhibited :
    art2Rule true .manufacture = some false ∧
      art2Rule true .transport = some true := by decide

example : art2Rule true .trade = some true := by decide
example : art2Rule false .manufacture = none := by decide

/- 原文
第四条　市、县(市、区)人民政府应当定期组织公安、安全生产监督管理、质量监督检验、工商行政管理、邮政管理和交通运输等部门开展烟花爆竹安全监督检查，对烟花爆竹安全隐患进行排查处理，打击非法经营、储存、运输烟花爆竹的行为。烟花爆竹相关行业协会应当积极配合有关部门开展烟花爆竹安全监督检查。
-/

/- 属地政府和行业协会的行政职责。市、县级政府定期组织检查、排查处理隐患、查处列明的非法行为，相关行业协会配合检查。 -/
def art4Complies (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool) : Bool :=
  periodicInspection && addressesHazards && addressesIllegalActivity && associationCooperates

theorem oversightRequiresPeriodicInspection (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool)
    (h : art4Complies periodicInspection addressesHazards addressesIllegalActivity associationCooperates = true) : periodicInspection = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1

example : art4Complies true true true true = true := by decide
example : art4Complies false true true true = false := by decide

/- 原文
第六条　安全生产监督管理部门应当建立烟花爆竹经营企业档案，公安部门应当建立烟花爆竹运输企业、运输车辆档案。
-/

/- 两部门分别建档。安全生产监督管理部门建立经营企业档案，公安部门建立运输企业与运输车辆档案。 -/
def art6Complies (businessRegister carrierRegister vehicleRegister : Bool) : Bool :=
  businessRegister && carrierRegister && vehicleRegister

theorem fireworksRegistersIncludeOperators (businessRegister carrierRegister vehicleRegister : Bool)
    (h : art6Complies businessRegister carrierRegister vehicleRegister = true) : businessRegister = true := by
  simp only [art6Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art6Complies true true true = true := by decide
example : art6Complies false true true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市烟花爆竹燃放安全管理条例»
