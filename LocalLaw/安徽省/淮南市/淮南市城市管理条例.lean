import Std

/- 《淮南市城市管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市城市管理条例»

/- 原文
第二十条　城市管线管理应当达到下列要求：
（一）新建、改建、扩建城市道路、广场，实行管线入地，其附属设施采取入室等隐蔽方式设置。但是按照设计施工规范不能入地或者现场不具备入地条件的除外；
（二）管线设置规范，标识清晰明显，不得妨碍城市道路交通，不得影响城市道路整体景观；
（三）管线出现脱落、断裂等，及时修复；
（四）各类管线工程资料按照有关规定移交城建档案管理机构统一管理。
-/

/- 城市道路与广场建设中的管线入地义务。新建、改建、扩建城市道路或广场时，管线原则上入地。按规范不能入地或现场不具备条件时例外。 -/
def undergroundRequired (coveredProject standardsPermit sitePermits : Bool) : Bool :=
  coveredProject && standardsPermit && sitePermits

theorem site_infeasibility_exempts_underground_requirement (standardsPermit : Bool) :
    undergroundRequired true standardsPermit false = false := by
  simp [undergroundRequired]

example : undergroundRequired true true true = true := by decide
example : undergroundRequired true false true = false := by decide

/- 原文
第四十二条　已由城市管理行政执法部门行使的相对集中行政处罚权以及与之有关的行政强制权，城市管理相关部门不得再行使，但是应当依法继续履行行政管理和监督职责。
-/

/- 行政处罚权相对集中后的相关部门职责。相关部门不得再行使已由城管执法部门行使的相对集中行政处罚及有关强制权，仍应依法履行管理和监督职责。 -/
def concentratedPowerRuleMet (powerConcentrated repeatedExercise management supervision : Bool) :
    Bool :=
  !powerConcentrated || (!repeatedExercise && management && supervision)

theorem continued_supervision_does_not_authorize_repeated_exercise (management : Bool) :
    concentratedPowerRuleMet true true management true = false := by
  simp [concentratedPowerRuleMet]

example : concentratedPowerRuleMet true false true true = true := by decide
example : concentratedPowerRuleMet true false true false = false := by decide

/- 原文
第五十三条　城市管理行政执法部门可以根据违法行为的性质和危害后果，采取不同的行政执法方式。
城市管理行政执法部门查处违法行为时，对情节较轻或者危害后果能够及时消除的，应当先对当事人进行教育、告诫、引导，并责令其改正；对拒不改正的，依法给予行政处罚。违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。但是法律、法规规定应当给予行政处罚的除外。
-/

/- 轻微违法不处罚及其例外。违法行为轻微、及时纠正且无危害后果的，不予行政处罚，但法律、法规规定应予处罚的除外。 -/
def minorViolationNoPenalty (minor timelyCorrection noHarm penaltyRequired : Bool) : Bool :=
  minor && timelyCorrection && noHarm && !penaltyRequired

theorem mandatory_penalty_excludes_leniency (timelyCorrection : Bool) :
    minorViolationNoPenalty true timelyCorrection true true = false := by
  simp [minorViolationNoPenalty]

example : minorViolationNoPenalty true true true false = true := by decide
example : minorViolationNoPenalty true true true true = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市城市管理条例»
