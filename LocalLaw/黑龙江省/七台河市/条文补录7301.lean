import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第三条（节选）　本条例所称倭肯河流域，是指本市行政区域内倭肯河干流及其主要支流形成的集水区域。
定义的属类与限定语核对
-/
def check_4f04aee2ba23_3 : Rule :=
  ⟨"倭肯河流域", "本市行政区域内倭肯河干流及其主要支流形成", "集水区域", []⟩
theorem rule_4f04aee2ba23_3 (e : Evidence) :
    review check_4f04aee2ba23_3 e = .matched ↔ fits check_4f04aee2ba23_3 e :=
  matched_iff check_4f04aee2ba23_3 e
example : tests check_4f04aee2ba23_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
