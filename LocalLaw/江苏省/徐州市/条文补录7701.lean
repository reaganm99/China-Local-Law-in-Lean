import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三条（节选）　养犬管理实行管理和服务相结合、行政机关执法和基层组织参与管理相结合、养犬人自律和社会公众监督相结合的原则。
协同原则与两端核对
-/
def check_eec5fca10179_3 : Rule :=
  ⟨"养犬管理实行", "管理", "服务", .combine⟩
theorem rule_eec5fca10179_3 (e : Evidence) :
    review check_eec5fca10179_3 e = .matched ↔ confirmed check_eec5fca10179_3 e :=
  matched_iff check_eec5fca10179_3 e
example : tests check_eec5fca10179_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第三条（节选）　学前教育是基础教育的组成部分，遵循保育与教育相结合的原则。
协同原则与两端核对
-/
def check_1c57a82d2139_3 : Rule :=
  ⟨"学前教育是基础教育的组成部分，遵循", "保育", "教育", .combine⟩
theorem rule_1c57a82d2139_3 (e : Evidence) :
    review check_1c57a82d2139_3 e = .matched ↔ confirmed check_1c57a82d2139_3 e :=
  matched_iff check_1c57a82d2139_3 e
example : tests check_1c57a82d2139_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
