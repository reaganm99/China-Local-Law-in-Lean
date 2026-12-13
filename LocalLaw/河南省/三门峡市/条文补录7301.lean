import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第三条（节选）　本条例所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_14725648f1b8_3 : Rule :=
  ⟨"名木", "具有重要历史、文化、科学、景观价值或者具有重要纪念意义", "树木", []⟩
theorem rule_14725648f1b8_3 (e : Evidence) :
    review check_14725648f1b8_3 e = .matched ↔ fits check_14725648f1b8_3 e :=
  matched_iff check_14725648f1b8_3 e
example : tests check_14725648f1b8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法、法律和法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_dfe6c882ef56_3 : Rule :=
  ⟨"文明行为", "遵守宪法、法律和法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_dfe6c882ef56_3 (e : Evidence) :
    review check_dfe6c882ef56_3 e = .matched ↔ fits check_dfe6c882ef56_3 e :=
  matched_iff check_dfe6c882ef56_3 e
example : tests check_dfe6c882ef56_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
