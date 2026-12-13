import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第三条（节选）　本条例所称养犬人是指饲养、管理犬只的单位和个人。
定义的列明主体择一核对
-/
def check_7050ce6b1e91_3 : Rule :=
  ⟨"养犬人", "饲养、管理犬只", "单位", ["个人"]⟩
theorem rule_7050ce6b1e91_3 (e : Evidence) :
    review check_7050ce6b1e91_3 e = .matched ↔ fits check_7050ce6b1e91_3 e :=
  matched_iff check_7050ce6b1e91_3 e
example : tests check_7050ce6b1e91_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

end LocalLaw.Supplement
