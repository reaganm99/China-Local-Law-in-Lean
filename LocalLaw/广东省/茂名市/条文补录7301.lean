import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二条（节选）　本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求和社会公序良俗，体现社会文明进步的行为。
定义的属类与限定语核对
-/
def check_210403cce665_2 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规，符合社会主义道德要求和社会公序良俗，体现社会文明进步", "行为", []⟩
theorem rule_210403cce665_2 (e : Evidence) :
    review check_210403cce665_2 e = .matched ↔ fits check_210403cce665_2 e :=
  matched_iff check_210403cce665_2 e
example : tests check_210403cce665_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
