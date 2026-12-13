import Std

/- 《辽宁省促进市场公平竞争条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省促进市场公平竞争条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府应当研究制定实施公平竞争政策的重要措施，完善监管体系，建立健全公平竞争协调机制，协调处理维护市场竞争秩序的重大问题。
-/

/- 省、市、县人民政府的公平竞争工作。重要措施、监管体系、协调机制和重大问题处理四项职责并列 -/
def governmentCompetitionWork (measures oversight coordination majorIssues : Bool) : Bool :=
  measures && oversight && coordination && majorIssues

theorem governmentWorkRequiresAllFour (m o c i : Bool) :
    governmentCompetitionWork m o c i = true ↔
      m = true ∧ o = true ∧ c = true ∧ i = true := by
  cases m <;> cases o <;> cases c <;> cases i <;> decide

example : governmentCompetitionWork true true true true = true := by decide
example : governmentCompetitionWork true true true false = false := by decide

/- 原文
第七条　本省推动与其他省、自治区、直辖市开展市场公平竞争工作协作，加强政策协同、信息共享和执法联动。
-/

/- 跨省市场公平竞争工作协作。分别核对政策协同、信息共享与执法联动 -/
def crossRegionCooperation (policy information enforcement : Bool) : Bool :=
  policy && information && enforcement

theorem jointEnforcementCompletesCooperation (enforcement : Bool) :
    crossRegionCooperation true true enforcement = enforcement := by
  rfl

example : crossRegionCooperation true true true = true := by decide
example : crossRegionCooperation true false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省促进市场公平竞争条例»
