import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第二条（节选）　本条例所称产业科创，是指围绕地方产业发展，从事科学技术的研究开发和创新，以及运用科学技术成果促进地方产业发展的活动。
定义的属类与限定语核对
-/
def check_a3dfeb309317_2 : Rule :=
  ⟨"产业科创", "围绕地方产业发展，从事科学技术的研究开发和创新，以及运用科学技术成果促进地方产业发展", "活动", []⟩
theorem rule_a3dfeb309317_2 (e : Evidence) :
    review check_a3dfeb309317_2 e = .matched ↔ fits check_a3dfeb309317_2 e :=
  matched_iff check_a3dfeb309317_2 e
example : tests check_a3dfeb309317_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十九条（节选）　本条例所称河道及其配套工程是指河床、水体、直接依附河道兴建的堤、坝、防护林草、护坡、青坎（平台）、涵、闸、泵站等与河道配套发挥作用的水工程。
定义的属类与限定语核对
-/
def check_dbd6dfd775c8_39 : Rule :=
  ⟨"河道及其配套工程", "河床、水体、直接依附河道兴建的堤、坝、防护林草、护坡、青坎（平台）、涵、闸、泵站等与河道配套发挥作用", "水工程", []⟩
theorem rule_dbd6dfd775c8_39 (e : Evidence) :
    review check_dbd6dfd775c8_39 e = .matched ↔ fits check_dbd6dfd775c8_39 e :=
  matched_iff check_dbd6dfd775c8_39 e
example : tests check_dbd6dfd775c8_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
