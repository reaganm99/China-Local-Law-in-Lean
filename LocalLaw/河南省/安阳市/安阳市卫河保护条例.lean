import Std

/- 《安阳市卫河保护条例》
安阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市卫河保护条例»

/- 原文
第一条　为了加强卫河流域水生态保护，防御、减轻洪涝灾害，推进生态文明建设和高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强水生态保护和防御、减轻洪涝灾害均为立法目的，和其他目的并列。 -/
def namesWaterAndFloodPurposes (waterEcology floodMitigation : Bool) : Bool :=
  waterEcology && floodMitigation

theorem namesWaterAndFloodPurposesBoundary (floodMitigation : Bool) : namesWaterAndFloodPurposes true floodMitigation = floodMitigation := by
  simp [namesWaterAndFloodPurposes]

example : namesWaterAndFloodPurposes true true = true := by decide
example : namesWaterAndFloodPurposes true false = false := by decide

/- 原文
第十六条　市、县两级司法机关应当与毗邻的同级司法机关协同，建立健全卫河流域水生态保护和防洪减灾工作的司法协作机制，共同预防和惩治破坏流域水生态保护和防洪减灾等各类违法犯罪活动。
-/

/- 司法协作。市、县两级司法机关与毗邻的同级司法机关建立协作机制。 -/
def judicialCoordinationRequired (municipalOrCounty adjacent sameLevel : Bool) : Bool :=
  municipalOrCounty && adjacent && sameLevel

theorem judicialCoordinationRequiredBoundary (adjacent : Bool) : judicialCoordinationRequired true adjacent true = adjacent := by
  simp [judicialCoordinationRequired]

example : judicialCoordinationRequired true true true = true := by decide
example : judicialCoordinationRequired true true false = false := by decide

/- 原文
第四十一条　县人民政府水行政主管部门，在市水行政主管部门的统筹协调下，按照海河流域、漳卫河系防洪规划，做好本行政区域内卫河防洪抢险应急预案和防御超标准洪水预案编制工作，并及时修订完善。
-/

/- 预案编制与修订。县级水行政主管部门在市级统筹下按流域防洪规划编制两类预案并及时修订。 -/
def countyPlanningComplete (cityCoordination basinPlans emergencyPlan excessFloodPlan timelyRevision : Bool) : Bool :=
  cityCoordination && basinPlans && emergencyPlan && excessFloodPlan && timelyRevision

theorem countyPlanningCompleteBoundary (timelyRevision : Bool) : countyPlanningComplete true true true true timelyRevision = timelyRevision := by
  simp [countyPlanningComplete]

example : countyPlanningComplete true true true true true = true := by decide
example : countyPlanningComplete true true true true false = false := by decide

end LocalLaw.«河南省».«安阳市».«安阳市卫河保护条例»
