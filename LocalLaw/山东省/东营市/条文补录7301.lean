import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第三条（节选）　本条例所称网格员，是指在网格从事服务管理工作的人员。
定义的属类与限定语核对
-/
def check_cec95c5852a0_3 : Rule :=
  ⟨"网格员", "在网格从事服务管理工作", "人员", []⟩
theorem rule_cec95c5852a0_3 (e : Evidence) :
    review check_cec95c5852a0_3 e = .matched ↔ fits check_cec95c5852a0_3 e :=
  matched_iff check_cec95c5852a0_3 e
example : tests check_cec95c5852a0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
