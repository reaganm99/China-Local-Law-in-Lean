import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_5d22049e413e_6 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_5d22049e413e_6 (e : Evidence) :
    review check_5d22049e413e_6 e = .matched ↔ confirmed check_5d22049e413e_6 e :=
  matched_iff check_5d22049e413e_6 e
example : tests check_5d22049e413e_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第四十一条（节选）　市容和环境卫生执法坚持教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_91534527b6ac_41 : Rule :=
  ⟨"市容和环境卫生执法坚持", "教育", "处罚", .combine⟩
theorem rule_91534527b6ac_41 (e : Evidence) :
    review check_91534527b6ac_41 e = .matched ↔ confirmed check_91534527b6ac_41 e :=
  matched_iff check_91534527b6ac_41 e
example : tests check_91534527b6ac_41 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
