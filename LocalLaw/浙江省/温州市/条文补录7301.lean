import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第十一条（节选）　本条例所称的业主，是指建筑物专有部分的所有权人。
定义的属类与限定语核对
-/
def check_a02c5e47175c_11 : Rule :=
  ⟨"业主", "建筑物专有部分", "所有权人", []⟩
theorem rule_a02c5e47175c_11 (e : Evidence) :
    review check_a02c5e47175c_11 e = .matched ↔ fits check_a02c5e47175c_11 e :=
  matched_iff check_a02c5e47175c_11 e
example : tests check_a02c5e47175c_11 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
