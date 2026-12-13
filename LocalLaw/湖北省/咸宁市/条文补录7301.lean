import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第三条（节选）　本条例所称地热资源，是指由地质作用形成，蕴藏在地壳内部或者溢出地表，温度25℃以上，以水为载体的热能资源。
定义的属类与限定语核对
-/
def check_78057e6cea68_3 : Rule :=
  ⟨"地热资源", "由地质作用形成，蕴藏在地壳内部或者溢出地表，温度25℃以上，以水为载体", "热能资源", []⟩
theorem rule_78057e6cea68_3 (e : Evidence) :
    review check_78057e6cea68_3 e = .matched ↔ fits check_78057e6cea68_3 e :=
  matched_iff check_78057e6cea68_3 e
example : tests check_78057e6cea68_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
