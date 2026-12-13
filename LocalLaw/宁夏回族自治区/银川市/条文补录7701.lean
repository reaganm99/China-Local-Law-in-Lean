import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第三条（节选）　养犬管理坚持禁限结合、政府监管、公众监督和养犬人自律相结合的原则。
协同原则与两端核对
-/
def check_16373920787c_3 : Rule :=
  ⟨"养犬管理坚持", "公众监督", "养犬人自律", .combine⟩
theorem rule_16373920787c_3 (e : Evidence) :
    review check_16373920787c_3 e = .matched ↔ confirmed check_16373920787c_3 e :=
  matched_iff check_16373920787c_3 e
example : tests check_16373920787c_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十三条（节选）　确定房地产开发项目，应当坚持旧区改建和新区建设相结合的原则，
协同原则与两端核对
-/
def check_1b968d79ad37_13 : Rule :=
  ⟨"确定房地产开发项目，应当坚持", "旧区改建", "新区建设", .combine⟩
theorem rule_1b968d79ad37_13 (e : Evidence) :
    review check_1b968d79ad37_13 e = .matched ↔ confirmed check_1b968d79ad37_13 e :=
  matched_iff check_1b968d79ad37_13 e
example : tests check_1b968d79ad37_13 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十九条（节选）　城市绿化应当兼顾生态功能与景观美化效果，实行乔木和灌木、常绿树和落叶树、树木和花草、平面绿化和立体绿化相结合，
协同原则与两端核对
-/
def check_9a474c6cf8a8_19 : Rule :=
  ⟨"城市绿化应当兼顾生态功能与景观美化效果，实行", "平面绿化", "立体绿化", .combine⟩
theorem rule_9a474c6cf8a8_19 (e : Evidence) :
    review check_9a474c6cf8a8_19 e = .matched ↔ confirmed check_9a474c6cf8a8_19 e :=
  matched_iff check_9a474c6cf8a8_19 e
example : tests check_9a474c6cf8a8_19 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
