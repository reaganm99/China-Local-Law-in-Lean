import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第三条（节选）　养犬管理实行管理和服务相结合，
协同原则与两端核对
-/
def check_62377885dc7e_3 : Rule :=
  ⟨"养犬管理实行", "管理", "服务", .combine⟩
theorem rule_62377885dc7e_3 (e : Evidence) :
    review check_62377885dc7e_3 e = .matched ↔ confirmed check_62377885dc7e_3 e :=
  matched_iff check_62377885dc7e_3 e
example : tests check_62377885dc7e_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治与德治相结合，
协同原则与两端核对
-/
def check_7b2fa61a8f39_7 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_7b2fa61a8f39_7 (e : Evidence) :
    review check_7b2fa61a8f39_7 e = .matched ↔ confirmed check_7b2fa61a8f39_7 e :=
  matched_iff check_7b2fa61a8f39_7 e
example : tests check_7b2fa61a8f39_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十一条（节选）　市、县级市（区）人民政府修复一般湿地，应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，
协同原则与两端核对
-/
def check_e1a12cb1528a_31 : Rule :=
  ⟨"市、县级市（区）人民政府修复一般湿地，应当坚持", "自然恢复", "人工修复", .combine⟩
theorem rule_e1a12cb1528a_31 (e : Evidence) :
    review check_e1a12cb1528a_31 e = .matched ↔ confirmed check_e1a12cb1528a_31 e :=
  matched_iff check_e1a12cb1528a_31 e
example : tests check_e1a12cb1528a_31 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
