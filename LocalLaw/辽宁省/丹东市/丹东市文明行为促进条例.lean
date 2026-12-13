import Std

/- 《丹东市文明行为促进条例》
丹东市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市文明行为促进条例»

/- 原文
第四十三条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚。
-/

/- 从重处罚的酌处条件。条例所定行为拒不改正或者多次违反时，可以在法定处罚幅度内从重处罚。 -/
def mayAggravate (coveredConduct refusedCorrection repeated withinStatutoryRange : Bool) : Bool :=
  coveredConduct && (refusedCorrection || repeated) && withinStatutoryRange

theorem noAggravationWithoutEitherGround (coveredConduct withinStatutoryRange : Bool) :
    mayAggravate coveredConduct false false withinStatutoryRange = false := by
  cases coveredConduct <;> rfl

example : mayAggravate true false true true = true := by decide
example : mayAggravate true true false false = false := by decide

/- 原文
第四十四条　违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务。行政执法部门可以根据违法行为和社会服务岗位设置的实际情况，安排违法行为人参加一定时长的社会服务；违法行为人参加并完成相应的社会服务，可以依法从轻、减轻或者免予处罚。
-/

/- 社会服务后的酌处条件。应受罚款的行为人经安排参加并完成相应社会服务后，可以依法从轻、减轻或者免予处罚。 -/
def mayAdjustAfterService
    (subjectToFine assignedService participated completed : Bool) : Bool :=
  subjectToFine && assignedService && participated && completed

theorem unfinishedServiceDoesNotQualify (subjectToFine assignedService participated : Bool) :
    mayAdjustAfterService subjectToFine assignedService participated false = false := by
  simp [mayAdjustAfterService]

example : mayAdjustAfterService true true true true = true := by decide
example : mayAdjustAfterService true true true false = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市文明行为促进条例»
