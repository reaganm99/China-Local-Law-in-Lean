import Std

/- 《淮安市文明行为促进条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市文明行为促进条例»

/- 原文
第四十八条　因违反本条例规定应当受到行政处罚的违法行为人，申请参加并按要求完成行政执法部门安排的社会服务的，行政执法部门可以依法从轻、减轻处罚或者不予处罚。
-/

/- 社会服务与行政处罚裁量。因违反本条例应受行政处罚的行为人申请参加并按要求完成执法部门安排的社会服务，执法部门可以依法从轻、减轻或者不予处罚。 -/
def serviceBasedDiscretionAvailable
    (subjectToPenalty applied completedAsRequired : Bool) : Bool :=
  subjectToPenalty && applied && completedAsRequired

theorem serviceBasedDiscretionRequiresApplication
    (subjectToPenalty completedAsRequired : Bool) :
    serviceBasedDiscretionAvailable subjectToPenalty false completedAsRequired = false := by
  cases subjectToPenalty <;> rfl

example : serviceBasedDiscretionAvailable true true true = true := rfl
example : serviceBasedDiscretionAvailable true true false = false := rfl

/- 原文
第四十九条　违反本条例规定拒不履行处罚决定的，作出处罚决定的行政执法部门除依法进行处理外，应当将处罚决定作为当事人个人信用信息予以记录。
-/

/- 拒不履行处罚决定的处理和信用记录。行为人违反本条例规定拒不履行处罚决定时，作出处罚决定的部门除依法处理外，还应将处罚决定记入当事人个人信用信息。 -/
def refusalDutiesMet (refused handled creditRecorded : Bool) : Bool :=
  !refused || (handled && creditRecorded)

theorem refusalHandlingRequiresCreditRecord (handled : Bool) :
    refusalDutiesMet true handled false = false := by
  cases handled <;> rfl

example : refusalDutiesMet true true true = true := rfl
example : refusalDutiesMet true false true = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安市文明行为促进条例»
