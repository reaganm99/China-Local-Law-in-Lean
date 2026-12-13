import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十七条（节选）　实施市容和环境卫生行政处罚，应当坚持处罚与教育相结合的原则，
协同原则与两端核对
-/
def check_da9342de2aa1_47 : Rule :=
  ⟨"实施市容和环境卫生行政处罚，应当坚持", "处罚", "教育", .combine⟩
theorem rule_da9342de2aa1_47 (e : Evidence) :
    review check_da9342de2aa1_47 e = .matched ↔ confirmed check_da9342de2aa1_47 e :=
  matched_iff check_da9342de2aa1_47 e
example : tests check_da9342de2aa1_47 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第三条（节选）　文明行为促进工作应当突出道德要求，坚持法治和德治相结合、倡导和治理相结合、自律和他律相结合，
协同原则与两端核对
-/
def check_ac42e859a8df_3 : Rule :=
  ⟨"文明行为促进工作应当突出道德要求，坚持", "法治", "德治", .combine⟩
theorem rule_ac42e859a8df_3 (e : Evidence) :
    review check_ac42e859a8df_3 e = .matched ↔ confirmed check_ac42e859a8df_3 e :=
  matched_iff check_ac42e859a8df_3 e
example : tests check_ac42e859a8df_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
