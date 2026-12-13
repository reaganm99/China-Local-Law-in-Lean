import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第四十条（节选）　有关部门实施行政处罚，应当坚持教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_b9a31a5a3abc_40 : Rule :=
  ⟨"有关部门实施行政处罚，应当坚持", "教育", "处罚", .combine⟩
theorem rule_b9a31a5a3abc_40 (e : Evidence) :
    review check_b9a31a5a3abc_40 e = .matched ↔ confirmed check_b9a31a5a3abc_40 e :=
  matched_iff check_b9a31a5a3abc_40 e
example : tests check_b9a31a5a3abc_40 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
