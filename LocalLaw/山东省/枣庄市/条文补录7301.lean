import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十九条（节选）　本条例所称石榴生产经营主体，是指从事石榴及其制品生产、研发、加工、运输、销售等活动的自然人、法人和非法人组织。
定义的列明主体择一核对
-/
def check_48e95e2d42da_59 : Rule :=
  ⟨"石榴生产经营主体", "从事石榴及其制品生产、研发、加工、运输、销售等活动", "自然人", ["法人", "非法人组织"]⟩
theorem rule_48e95e2d42da_59 (e : Evidence) :
    review check_48e95e2d42da_59 e = .matched ↔ fits check_48e95e2d42da_59 e :=
  matched_iff check_48e95e2d42da_59 e
example : tests check_48e95e2d42da_59 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

end LocalLaw.Supplement
