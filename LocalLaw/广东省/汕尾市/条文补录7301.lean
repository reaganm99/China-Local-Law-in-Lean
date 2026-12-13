import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第四十三条（节选）　本条例所称的通天式自建房是指农（居）民自建的，楼梯位于房屋内，楼梯间无自然采光通风或者无法直通室外的住宅。
定义的属类与限定语核对
-/
def check_1f7a8b958c6a_43 : Rule :=
  ⟨"通天式自建房", "农（居）民自建的，楼梯位于房屋内，楼梯间无自然采光通风或者无法直通室外", "住宅", []⟩
theorem rule_1f7a8b958c6a_43 (e : Evidence) :
    review check_1f7a8b958c6a_43 e = .matched ↔ fits check_1f7a8b958c6a_43 e :=
  matched_iff check_1f7a8b958c6a_43 e
example : tests check_1f7a8b958c6a_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
