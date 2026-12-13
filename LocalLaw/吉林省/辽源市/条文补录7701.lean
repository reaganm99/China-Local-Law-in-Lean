import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三条（节选）　养犬管理实行管理和服务相结合，
协同原则与两端核对
-/
def check_3d12b3eb342e_3 : Rule :=
  ⟨"养犬管理实行", "管理", "服务", .combine⟩
theorem rule_3d12b3eb342e_3 (e : Evidence) :
    review check_3d12b3eb342e_3 e = .matched ↔ confirmed check_3d12b3eb342e_3 e :=
  matched_iff check_3d12b3eb342e_3 e
example : tests check_3d12b3eb342e_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三条（节选）　煤矿文化遗产的保护，应当坚持保护为主、保护与利用相结合的原则，
协同原则与两端核对
-/
def check_734a06b70d45_3 : Rule :=
  ⟨"煤矿文化遗产的保护，应当坚持", "保护", "利用", .combine⟩
theorem rule_734a06b70d45_3 (e : Evidence) :
    review check_734a06b70d45_3 e = .matched ↔ confirmed check_734a06b70d45_3 e :=
  matched_iff check_734a06b70d45_3 e
example : tests check_734a06b70d45_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
