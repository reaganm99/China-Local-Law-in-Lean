import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第一条（节选）　本条例所称停车设施，是指公共停车场、专用停车场、道路临时停车泊位等供机动车停放的场所。
定义的属类与限定语核对
-/
def check_107252bc72e6_1 : Rule :=
  ⟨"停车设施", "公共停车场、专用停车场、道路临时停车泊位等供机动车停放", "场所", []⟩
theorem rule_107252bc72e6_1 (e : Evidence) :
    review check_107252bc72e6_1 e = .matched ↔ fits check_107252bc72e6_1 e :=
  matched_iff check_107252bc72e6_1 e
example : tests check_107252bc72e6_1 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
