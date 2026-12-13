import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四条（节选）　劳动教育应当坚持劳动与教育相结合，
协同原则与两端核对
-/
def check_7164a3c0e01f_4 : Rule :=
  ⟨"劳动教育应当坚持", "劳动", "教育", .combine⟩
theorem rule_7164a3c0e01f_4 (e : Evidence) :
    review check_7164a3c0e01f_4 e = .matched ↔ confirmed check_7164a3c0e01f_4 e :=
  matched_iff check_7164a3c0e01f_4 e
example : tests check_7164a3c0e01f_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第三条（节选）　文明行为促进工作实行德治与法治相结合，
协同原则与两端核对
-/
def check_7972025b1b45_3 : Rule :=
  ⟨"文明行为促进工作实行", "德治", "法治", .combine⟩
theorem rule_7972025b1b45_3 (e : Evidence) :
    review check_7972025b1b45_3 e = .matched ↔ confirmed check_7972025b1b45_3 e :=
  matched_iff check_7972025b1b45_3 e
example : tests check_7972025b1b45_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
