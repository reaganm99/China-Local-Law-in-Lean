import Std

/- 《江苏省基本农田保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
-/

namespace LocalLaw.«江苏省».«本级».«江苏省基本农田保护条例»

/- 原文
第四条　基本农田保护区内的土地，除法律规定属于国家所有即全民所有的以外，属于乡（镇）或村农民集体所有。农业生产经营组织和农田承包经营者有权在不违背国家有关法律、法规和本条例规定的前提下，自主经营并按规定获取收益，同时必须履行法定的义务，服从土地管理部门和农业有关行政主管部门的指导、监督和管理。
-/

/- 第四条第二句的经营与收益权益。农业生产经营组织或农田承包经营者在遵守适用法律法规及本条例的前提下，有权自主经营并按规定获取收益。 -/
def farmlandOperatingRights (agriculturalOrganization contractor complies : Bool) : Bool :=
  (agriculturalOrganization || contractor) && complies

theorem farmlandOperatingRights_iff (agriculturalOrganization contractor complies : Bool) :
    farmlandOperatingRights agriculturalOrganization contractor complies = true ↔
      (agriculturalOrganization = true ∨ contractor = true) ∧ complies = true := by
  simp [farmlandOperatingRights]

example : farmlandOperatingRights false true true = true := rfl
example : farmlandOperatingRights true false false = false := rfl

/- 原文
第七条　对基本农田建设、保护和管理作出显著贡献的单位和个人，由县级以上地方人民政府给予奖励和表彰。
一切单位和个人都有保护基本农田的义务，对侵占、破坏基本农田以及其他违反本条例的行为有检举、控告的权利。
-/

/- 第七条第一款的奖励表彰。县级以上地方人民政府对基本农田建设、保护和管理作出显著贡献的单位和个人给予奖励和表彰。 -/
def farmlandCommendationEligible (unit individual significantFarmlandContribution : Bool) : Bool :=
  (unit || individual) && significantFarmlandContribution

theorem farmlandCommendationEligible_iff (unit individual significantFarmlandContribution : Bool) :
    farmlandCommendationEligible unit individual significantFarmlandContribution = true ↔
      (unit = true ∨ individual = true) ∧ significantFarmlandContribution = true := by
  simp [farmlandCommendationEligible]

example : farmlandCommendationEligible true false true = true := rfl
example : farmlandCommendationEligible false true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省基本农田保护条例»
