import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十六条（节选）　本条例所称的环境卫生责任区，是指单位或个人所有、使用、管理的建筑物（构筑物）、设施、场所及其周边一定范围内的环境卫生区域。
定义的属类与限定语核对
-/
def check_042c20f82110_26 : Rule :=
  ⟨"环境卫生责任区", "单位或个人所有、使用、管理的建筑物（构筑物）、设施、场所及其周边一定范围内", "环境卫生区域", []⟩
theorem rule_042c20f82110_26 (e : Evidence) :
    review check_042c20f82110_26 e = .matched ↔ fits check_042c20f82110_26 e :=
  matched_iff check_042c20f82110_26 e
example : tests check_042c20f82110_26 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
