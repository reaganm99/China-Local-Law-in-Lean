import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第四条（节选）　本条例所称的学校是指施行学前教育、初等教育、中等教育、职业技术教育、特殊教育的机构。
定义的属类与限定语核对
-/
def check_6181c52bb955_4 : Rule :=
  ⟨"学校", "施行学前教育、初等教育、中等教育、职业技术教育、特殊教育", "机构", []⟩
theorem rule_6181c52bb955_4 (e : Evidence) :
    review check_6181c52bb955_4 e = .matched ↔ fits check_6181c52bb955_4 e :=
  matched_iff check_6181c52bb955_4 e
example : tests check_6181c52bb955_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
