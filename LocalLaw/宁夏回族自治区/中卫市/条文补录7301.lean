import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第四十条（节选）　本条例所称城乡居民二次供水，是指将集中式供水的管道水另行加压贮存，再送至用户的供水方式。
定义的属类与限定语核对
-/
def check_c4b1c1c3b9c8_40 : Rule :=
  ⟨"城乡居民二次供水", "将集中式供水的管道水另行加压贮存，再送至用户", "供水方式", []⟩
theorem rule_c4b1c1c3b9c8_40 (e : Evidence) :
    review check_c4b1c1c3b9c8_40 e = .matched ↔ fits check_c4b1c1c3b9c8_40 e :=
  matched_iff check_c4b1c1c3b9c8_40 e
example : tests check_c4b1c1c3b9c8_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
