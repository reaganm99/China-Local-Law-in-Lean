import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第二条（节选）　本条例所称城市公园，是指具有生态园林景观和设施，供公众游憩观赏、文化健身、防灾避险的城市公共场所。
定义的属类与限定语核对
-/
def check_fce4dcc2ca80_2 : Rule :=
  ⟨"城市公园", "具有生态园林景观和设施，供公众游憩观赏、文化健身、防灾避险", "城市公共场所", []⟩
theorem rule_fce4dcc2ca80_2 (e : Evidence) :
    review check_fce4dcc2ca80_2 e = .matched ↔ fits check_fce4dcc2ca80_2 e :=
  matched_iff check_fce4dcc2ca80_2 e
example : tests check_fce4dcc2ca80_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
