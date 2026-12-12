import Std

/- 《上海市未成年人保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
-/

namespace LocalLaw.«上海市».«上海市未成年人保护条例»

/- 原文
第五十七条　对尚未完成义务教育的辍学未成年学生，教育部门或者乡镇人民政府应当责令其父母或者其他监护人将其送入学校接受义务教育。
对学校拒绝接收符合条件的学生或者违反国家规定开除、变相开除学生的，教育部门应当及时予以处理。
-/

/- 第一款规定的责令送学条件。未成年学生已经辍学且尚未完成义务教育的，教育部门或者乡镇人民政府应当责令其父母或者其他监护人将其送入学校接受义务教育。 -/
def triggersReturnOrder
    (minorStudent droppedOut completedCompulsoryEducation : Bool) : Bool :=
  minorStudent && droppedOut && !completedCompulsoryEducation

theorem completionExcludesReturnOrder (minorStudent droppedOut : Bool) :
    triggersReturnOrder minorStudent droppedOut true = false := by
  simp [triggersReturnOrder]

example : triggersReturnOrder true true false = true := rfl

example : triggersReturnOrder true false false = false := rfl

example : triggersReturnOrder true true true = false := rfl

end LocalLaw.«上海市».«上海市未成年人保护条例»
