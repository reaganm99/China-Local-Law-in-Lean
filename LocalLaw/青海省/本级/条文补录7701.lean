import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_e847b4816944_7 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_e847b4816944_7 (e : Evidence) :
    review check_e847b4816944_7 e = .matched ↔ confirmed check_e847b4816944_7 e :=
  matched_iff check_e847b4816944_7 e
example : tests check_e847b4816944_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第七条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_b29b9a103b77_7 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_b29b9a103b77_7 (e : Evidence) :
    review check_b29b9a103b77_7 e = .matched ↔ confirmed check_b29b9a103b77_7 e :=
  matched_iff check_b29b9a103b77_7 e
example : tests check_b29b9a103b77_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第四条（节选）　法制宣传教育工作应当全面规划，实行经常教育与集中教育相结合、普及教育与重点教育相结合、宣传教育与法治实践相结合的原则，
协同原则与两端核对
-/
def check_f407cb3cd8e6_4 : Rule :=
  ⟨"法制宣传教育工作应当全面规划，实行", "经常教育", "集中教育", .combine⟩
theorem rule_f407cb3cd8e6_4 (e : Evidence) :
    review check_f407cb3cd8e6_4 e = .matched ↔ confirmed check_f407cb3cd8e6_4 e :=
  matched_iff check_f407cb3cd8e6_4 e
example : tests check_f407cb3cd8e6_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十七条（节选）　高原美丽城镇建设应当正确处理建设与生态保护的关系，坚持自然恢复与人工修复相结合的原则，
协同原则与两端核对
-/
def check_c25e3eea7ada_27 : Rule :=
  ⟨"高原美丽城镇建设应当正确处理建设与生态保护的关系，坚持", "自然恢复", "人工修复", .combine⟩
theorem rule_c25e3eea7ada_27 (e : Evidence) :
    review check_c25e3eea7ada_27 e = .matched ↔ confirmed check_c25e3eea7ada_27 e :=
  matched_iff check_c25e3eea7ada_27 e
example : tests check_c25e3eea7ada_27 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
