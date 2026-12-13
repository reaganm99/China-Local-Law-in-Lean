import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二条（节选）　本条例所称的城市规划区，是指城市建成区和因城市建设发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_66e083786c55_2 : Rule :=
  ⟨"城市规划区", "城市建成区和因城市建设发展需要实行规划控制", "区域", []⟩
theorem rule_66e083786c55_2 (e : Evidence) :
    review check_66e083786c55_2 e = .matched ↔ fits check_66e083786c55_2 e :=
  matched_iff check_66e083786c55_2 e
example : tests check_66e083786c55_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
