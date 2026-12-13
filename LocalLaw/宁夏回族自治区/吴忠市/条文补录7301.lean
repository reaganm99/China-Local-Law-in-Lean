import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三条（节选）　本条例所称文明行为，是指遵守法律法规，遵循社会公德、职业道德，体现家庭美德、个人品德，符合公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_04fb399c6b68_3 : Rule :=
  ⟨"文明行为", "遵守法律法规，遵循社会公德、职业道德，体现家庭美德、个人品德，符合公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_04fb399c6b68_3 (e : Evidence) :
    review check_04fb399c6b68_3 e = .matched ↔ fits check_04fb399c6b68_3 e :=
  matched_iff check_04fb399c6b68_3 e
example : tests check_04fb399c6b68_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
