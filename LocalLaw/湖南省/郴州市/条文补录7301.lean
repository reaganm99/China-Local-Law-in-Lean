import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第三十条（节选）　本条例所称养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构。
定义的属类与限定语核对
-/
def check_422c45febc0c_30 : Rule :=
  ⟨"养老机构", "依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上", "机构", []⟩
theorem rule_422c45febc0c_30 (e : Evidence) :
    review check_422c45febc0c_30 e = .matched ↔ fits check_422c45febc0c_30 e :=
  matched_iff check_422c45febc0c_30 e
example : tests check_422c45febc0c_30 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
