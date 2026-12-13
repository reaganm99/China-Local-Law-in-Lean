import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_98337048664b_8 : Rule :=
  ⟨"立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_98337048664b_8 (e : Evidence) :
    review check_98337048664b_8 e = .matched ↔ confirmed check_98337048664b_8 e :=
  matched_iff check_98337048664b_8 e
example : tests check_98337048664b_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第四条（节选）　各级人民政府对农业资源应坚持保护、节约与合理开发利用并重的方针。
并重原则与两端核对
-/
def check_fab2807a45f4_4 : Rule :=
  ⟨"各级人民政府对农业资源应坚持", "节约", "合理开发利用", .equalWeight⟩
theorem rule_fab2807a45f4_4 (e : Evidence) :
    review check_fab2807a45f4_4 e = .matched ↔ confirmed check_fab2807a45f4_4 e :=
  matched_iff check_fab2807a45f4_4 e
example : tests check_fab2807a45f4_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十条（节选）　治理开发荒山、荒沟、荒丘、荒滩应合理规划，坚持治理、开发与保护相结合，
协同原则与两端核对
-/
def check_fab2807a45f4_30 : Rule :=
  ⟨"治理开发荒山、荒沟、荒丘、荒滩应合理规划，坚持", "开发", "保护", .combine⟩
theorem rule_fab2807a45f4_30 (e : Evidence) :
    review check_fab2807a45f4_30 e = .matched ↔ confirmed check_fab2807a45f4_30 e :=
  matched_iff check_fab2807a45f4_30 e
example : tests check_fab2807a45f4_30 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第四条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_20b8f0a91543_4 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_20b8f0a91543_4 (e : Evidence) :
    review check_20b8f0a91543_4 e = .matched ↔ confirmed check_20b8f0a91543_4 e :=
  matched_iff check_20b8f0a91543_4 e
example : tests check_20b8f0a91543_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
