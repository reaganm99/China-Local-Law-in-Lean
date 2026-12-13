import Std

/- 《山西省非物质文化遗产条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-04-14，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
-/

namespace LocalLaw.«山西省».«本级».«山西省非物质文化遗产条例»

/- 原文
第十六条　代表性项目保护单位、代表性传承人、代表性传承团体（群体）依法行使相应的权利，承担相应的保护义务。
-/

/- 代表性主体的权利和保护义务。代表性项目保护单位、代表性传承人及代表性传承团体依法行使相应权利并承担相应保护义务 -/
inductive HeritageActor where
  | projectProtectionUnit | representativeInheritor | representativeGroup | other

def representativeRightsAndDuties (actor : HeritageActor)
    (lawfulExercise fulfillsProtectionDuties : Bool) : Bool :=
  match actor with
  | .other => true
  | _ => lawfulExercise && fulfillsProtectionDuties

theorem representativeRights_requireProtectionDuties (actor : HeritageActor)
    (covered : actor ≠ .other) :
    representativeRightsAndDuties actor true false = false := by
  cases actor <;> simp_all [representativeRightsAndDuties]

example : representativeRightsAndDuties .representativeGroup true true = true := by decide
example : representativeRightsAndDuties .projectProtectionUnit true false = false := by decide

/- 原文
第二十条　县级以上人民政府对传统文化历史积淀深厚、非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，在尊重当地居民意愿的前提下，实行区域性整体保护。
-/

/- 区域性整体保护条件。由县级以上人民政府对满足四项文化特征的特定区域，在尊重当地居民意愿的前提下实行区域性整体保护 -/
def regionalProtectionDuty (countyOrAbove historic concentrated distinctive intact
    respectsResidents : Bool) : Bool :=
  countyOrAbove && historic && concentrated && distinctive && intact && respectsResidents

theorem regionalProtection_respectsResidents (countyOrAbove historic concentrated distinctive
    intact : Bool) :
    regionalProtectionDuty countyOrAbove historic concentrated distinctive intact false = false := by
  simp [regionalProtectionDuty, Bool.and_false]

example : regionalProtectionDuty true true true true true true = true := by decide
example : regionalProtectionDuty true true true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省非物质文化遗产条例»
