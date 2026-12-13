import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第四十条（节选）　本条例所称大型户外广告，是指面积大于五平方米的电子显示屏，以及任一边长四米以上或者单面面积十平方米以上的户外广告设施。
定义的属类与限定语核对
-/
def check_8469af3207e6_40 : Rule :=
  ⟨"大型户外广告", "面积大于五平方米的电子显示屏，以及任一边长四米以上或者单面面积十平方米以上", "户外广告设施", []⟩
theorem rule_8469af3207e6_40 (e : Evidence) :
    review check_8469af3207e6_40 e = .matched ↔ fits check_8469af3207e6_40 e :=
  matched_iff check_8469af3207e6_40 e
example : tests check_8469af3207e6_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
