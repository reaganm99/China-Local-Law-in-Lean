import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二条（节选）　本条例所称民办教育是指国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办的从事学历教育及非学历教育的活动。
定义的属类与限定语核对
-/
def check_a3f4c0a03ef0_2 : Rule :=
  ⟨"民办教育", "国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办的从事学历教育及非学历教育", "活动", []⟩
theorem rule_a3f4c0a03ef0_2 (e : Evidence) :
    review check_a3f4c0a03ef0_2 e = .matched ↔ fits check_a3f4c0a03ef0_2 e :=
  matched_iff check_a3f4c0a03ef0_2 e
example : tests check_a3f4c0a03ef0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
