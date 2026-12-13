import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第三条（节选）　中小学生集中就餐饮食健康管理遵循以人为本、分类监管、社会共治、安全与健康并重的原则。
并重原则与两端核对
-/
def check_04e56690c44c_3 : Rule :=
  ⟨"中小学生集中就餐饮食健康管理遵循", "安全", "健康", .equalWeight⟩
theorem rule_04e56690c44c_3 (e : Evidence) :
    review check_04e56690c44c_3 e = .matched ↔ confirmed check_04e56690c44c_3 e :=
  matched_iff check_04e56690c44c_3 e
example : tests check_04e56690c44c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第八条（节选）　坚持停车治理与公共交通优先发展相结合原则，
协同原则与两端核对
-/
def check_7656ce213235_8 : Rule :=
  ⟨"坚持", "停车治理", "公共交通优先发展", .combine⟩
theorem rule_7656ce213235_8 (e : Evidence) :
    review check_7656ce213235_8 e = .matched ↔ confirmed check_7656ce213235_8 e :=
  matched_iff check_7656ce213235_8 e
example : tests check_7656ce213235_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
