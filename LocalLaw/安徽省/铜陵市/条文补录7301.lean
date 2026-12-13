import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第三十八条（节选）　本条例所称的养犬人，是指饲养犬只的个人和单位。
定义的列明主体择一核对
-/
def check_50f446337642_38 : Rule :=
  ⟨"养犬人", "饲养犬只", "个人", ["单位"]⟩
theorem rule_50f446337642_38 (e : Evidence) :
    review check_50f446337642_38 e = .matched ↔ fits check_50f446337642_38 e :=
  matched_iff check_50f446337642_38 e
example : tests check_50f446337642_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

end LocalLaw.Supplement
