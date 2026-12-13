import Std

/- 《河北省海域使用管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-07-30
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
-/

namespace LocalLaw.«河北省».«本级».«河北省海域使用管理条例»

/- 原文
第三条　在本省管辖海域内从事持续使用特定海域三个月以上的排他性用海活动，适用本条例。
-/

/- 条例适用范围。限本省管辖海域内持续使用特定海域满三个月的排他性活动 -/
def seaUseInScope (provincial fixedArea continuous exclusive : Bool)
    (months : Nat) : Bool :=
  provincial && fixedArea && continuous && exclusive && decide (3 ≤ months)

theorem scopeThreshold (months : Nat) :
    seaUseInScope true true true true months = true ↔ 3 ≤ months := by
  simp [seaUseInScope]

example : seaUseInScope true true true true 3 = true := by decide
example : seaUseInScope true true true true 2 = false := by decide
example : seaUseInScope true true true false 4 = false := by decide

/- 原文
第十一条　海洋功能区划和海域使用规划一经批准，必须严格执行。确需修改的，由原编制机关会同本级有关部门提出修改方案，报原批准机关批准。
-/

/- 已获批准的海洋功能区划及海域使用规划。批准后必须严格执行，确需修改时由原编制机关会同同级有关部门提出方案并报原批准机关批准 -/
def strictImplementationRequired (approved : Bool) : Bool := approved

def revisionMeetsProcedure (approved necessary originalDrafter sameLevelDepartments
    originalApproval : Bool) : Bool :=
  if approved then necessary && originalDrafter && sameLevelDepartments && originalApproval
  else true

theorem requiredRevisionProcedure (drafter departments approval : Bool) :
    revisionMeetsProcedure true true drafter departments approval = true ↔
      (drafter = true ∧ departments = true) ∧ approval = true := by
  simp [revisionMeetsProcedure]

example : revisionMeetsProcedure true true true true true = true := by decide
example : revisionMeetsProcedure true true true false true = false := by decide
example : revisionMeetsProcedure true false true true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省海域使用管理条例»
