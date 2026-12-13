import Std

/- 《益阳市机动车停车管理条例》
益阳市人民代表大会常务委员会 · 索引公布日 2025-01-22，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市机动车停车管理条例»

/- 原文
第四条　市、县（市）人民政府自然资源和规划部门应当依据停车设施专项规划和年度建设计划，将停车设施建设用地纳入土地供应计划，并会同城市管理、公安机关交通管理、住房和城乡建设等部门，根据城市交通发展情况和停车需求，制定建设项目停车设施配建标准，报本级人民政府批准后公布实施。
市、县（市）人民政府自然资源和规划部门应当根据城市发展和道路交通变化情况，适时组织对建设项目停车设施配建标准进行评估、调整，并按照前款规定报批和公布。
-/

/- 建设项目停车设施配建标准公布实施程序。自然资源和规划部门会同有关部门制定标准，经本级人民政府批准后公布实施。 -/
def parkingStandardProcedure (jointlyPrepared approvedBySameLevelGovernment published : Bool) : Bool :=
  jointlyPrepared && approvedBySameLevelGovernment && published

theorem parkingStandardProcedureRequiresApprovedBySameLevelGovernment (jointlyPrepared approvedBySameLevelGovernment published : Bool)
    (h : parkingStandardProcedure jointlyPrepared approvedBySameLevelGovernment published = true) : approvedBySameLevelGovernment = true := by
  cases approvedBySameLevelGovernment <;> simp_all [parkingStandardProcedure]

example : parkingStandardProcedure true true true = true := by decide
example : parkingStandardProcedure true false true = false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市机动车停车管理条例»
