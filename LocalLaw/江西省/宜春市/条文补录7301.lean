import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第三条（节选）　本条例所称农贸市场，是指依法设立，有固定场所和相应设施，以食用农产品现货交易为主，集中和公开交易的场所。
定义的属类与限定语核对
-/
def check_b3ff1089132b_3 : Rule :=
  ⟨"农贸市场", "依法设立，有固定场所和相应设施，以食用农产品现货交易为主，集中和公开交易", "场所", []⟩
theorem rule_b3ff1089132b_3 (e : Evidence) :
    review check_b3ff1089132b_3 e = .matched ↔ fits check_b3ff1089132b_3 e :=
  matched_iff check_b3ff1089132b_3 e
example : tests check_b3ff1089132b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
