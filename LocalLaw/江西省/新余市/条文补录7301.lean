import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第二条（节选）　本条例所称孔目江水体，是指孔目江干流、支流、湖泊、水库、山塘等自然或者人工形成的水域。
定义的属类与限定语核对
-/
def check_44f06a5d86ea_2 : Rule :=
  ⟨"孔目江水体", "孔目江干流、支流、湖泊、水库、山塘等自然或者人工形成", "水域", []⟩
theorem rule_44f06a5d86ea_2 (e : Evidence) :
    review check_44f06a5d86ea_2 e = .matched ↔ fits check_44f06a5d86ea_2 e :=
  matched_iff check_44f06a5d86ea_2 e
example : tests check_44f06a5d86ea_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
