import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_0bcc604ae9f4_8 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_0bcc604ae9f4_8 (e : Evidence) :
    review check_0bcc604ae9f4_8 e = .matched ↔ confirmed check_0bcc604ae9f4_8 e :=
  matched_iff check_0bcc604ae9f4_8 e
example : tests check_0bcc604ae9f4_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第六条（节选）　城市供水用水实行开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则，
协同原则与两端核对
-/
def check_32a51c9df1f8_6 : Rule :=
  ⟨"城市供水用水实行", "开发", "保护水源", .combine⟩
theorem rule_32a51c9df1f8_6 (e : Evidence) :
    review check_32a51c9df1f8_6 e = .matched ↔ confirmed check_32a51c9df1f8_6 e :=
  matched_iff check_32a51c9df1f8_6 e
example : tests check_32a51c9df1f8_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
