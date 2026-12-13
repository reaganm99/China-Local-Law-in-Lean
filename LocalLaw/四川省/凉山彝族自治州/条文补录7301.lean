import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三条（节选）　本条例所称的地方立法，是指自治州自治条例和单行条例、地方性法规的制定、修改、废止以及自治州人民代表大会常务委员会审查规章的活动。
定义的属类与限定语核对
-/
def check_c870e5fa9ef4_3 : Rule :=
  ⟨"地方立法", "自治州自治条例和单行条例、地方性法规的制定、修改、废止以及自治州人民代表大会常务委员会审查规章", "活动", []⟩
theorem rule_c870e5fa9ef4_3 (e : Evidence) :
    review check_c870e5fa9ef4_3 e = .matched ↔ fits check_c870e5fa9ef4_3 e :=
  matched_iff check_c870e5fa9ef4_3 e
example : tests check_c870e5fa9ef4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
