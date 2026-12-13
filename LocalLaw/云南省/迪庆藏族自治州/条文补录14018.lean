import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第六条（节选）　市城市管理综合行政执法机构应当建立辖区日常巡查和执法责任制度，坚持教育与处罚、疏导与治理相结合，
协同原则与两端核对
-/
def check_1d9ccb0f1607_6 : Rule :=
  ⟨"市城市管理综合行政执法机构应当建立辖区日常巡查和执法责任制度，坚持", "疏导", "治理", .combine⟩
theorem rule_1d9ccb0f1607_6 (e : Evidence) :
    review check_1d9ccb0f1607_6 e = .matched ↔ confirmed check_1d9ccb0f1607_6 e :=
  matched_iff check_1d9ccb0f1607_6 e
example : tests check_1d9ccb0f1607_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
