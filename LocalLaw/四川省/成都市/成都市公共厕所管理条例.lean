import Std

/- 《成都市公共厕所管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
-/

namespace LocalLaw.«四川省».«成都市».«成都市公共厕所管理条例»

/- 原文
第三十条　城市管理综合行政执法部门及有关行政执法机关，按照各自职责对违反本条例的行为实施行政处罚。
-/

/- 公共厕所违法行政处罚部门。城管综合执法及其他机关按职责处罚条例违法行为 -/
def publicToiletAdministrativePenaltyCompetence (urbanManagementEnforcement otherCompetentAuthority withinAssignedDuties violationOfRegulation : Bool) : Bool :=
  (urbanManagementEnforcement || otherCompetentAuthority) && withinAssignedDuties && violationOfRegulation

theorem publicToiletAdministrativePenaltyCompetenceBoundary :
    publicToiletAdministrativePenaltyCompetence true true true true = true ∧ publicToiletAdministrativePenaltyCompetence true true true false = false := by decide

example : publicToiletAdministrativePenaltyCompetence true true true true = true := by decide
example : publicToiletAdministrativePenaltyCompetence true true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市公共厕所管理条例»
