import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三条（节选）　本市城市桥梁、隧道安全管理遵循安全第一、预防为主、管理与养护并重的原则。
并重原则与两端核对
-/
def check_3bfa5491c2b0_3 : Rule :=
  ⟨"本市城市桥梁、隧道安全管理遵循", "管理", "养护", .equalWeight⟩
theorem rule_3bfa5491c2b0_3 (e : Evidence) :
    review check_3bfa5491c2b0_3 e = .matched ↔ confirmed check_3bfa5491c2b0_3 e :=
  matched_iff check_3bfa5491c2b0_3 e
example : tests check_3bfa5491c2b0_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四条（节选）　科技创新中心建设应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，遵循科技创新与制度创新相结合、科技创新与产业创新相结合、开放合作与自立自强相结合、政府引导与市场机制相结合的原则，
协同原则与两端核对
-/
def check_0a33ebb02b22_4 : Rule :=
  ⟨"科技创新中心建设应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，遵循", "科技创新", "制度创新", .combine⟩
theorem rule_0a33ebb02b22_4 (e : Evidence) :
    review check_0a33ebb02b22_4 e = .matched ↔ confirmed check_0a33ebb02b22_4 e :=
  matched_iff check_0a33ebb02b22_4 e
example : tests check_0a33ebb02b22_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第四条（节选）　对见义勇为人员的奖励和保护，应当公开、公平、公正、及时，实行政府主导与社会参与相结合、精神鼓励与物质奖励相结合、抚恤优待与社会保障相结合的原则。
协同原则与两端核对
-/
def check_1de8a7f27c28_4 : Rule :=
  ⟨"对见义勇为人员的奖励和保护，应当公开、公平、公正、及时，实行", "抚恤优待", "社会保障", .combine⟩
theorem rule_1de8a7f27c28_4 (e : Evidence) :
    review check_1de8a7f27c28_4 e = .matched ↔ confirmed check_1de8a7f27c28_4 e :=
  matched_iff check_1de8a7f27c28_4 e
example : tests check_1de8a7f27c28_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
