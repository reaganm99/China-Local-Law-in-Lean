import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四十五条（节选）　本条例所称克扣工资是指用人单位违反本条例规定，扣除劳动者工资的行为。
定义的属类与限定语核对
-/
def check_6a04c9e59538_45 : Rule :=
  ⟨"克扣工资", "用人单位违反本条例规定，扣除劳动者工资", "行为", []⟩
theorem rule_6a04c9e59538_45 (e : Evidence) :
    review check_6a04c9e59538_45 e = .matched ↔ fits check_6a04c9e59538_45 e :=
  matched_iff check_6a04c9e59538_45 e
example : tests check_6a04c9e59538_45 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
