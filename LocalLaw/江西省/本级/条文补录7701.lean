import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第四条（节选）　实行种植与管理抚育相结合，
协同原则与两端核对
-/
def check_2928b3afe208_4 : Rule :=
  ⟨"实行", "种植", "管理抚育", .combine⟩
theorem rule_2928b3afe208_4 (e : Evidence) :
    review check_2928b3afe208_4 e = .matched ↔ confirmed check_2928b3afe208_4 e :=
  matched_iff check_2928b3afe208_4 e
example : tests check_2928b3afe208_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第三条（节选）　劳动保障监察工作遵循教育与处罚相结合，
协同原则与两端核对
-/
def check_03cd4416a7de_3 : Rule :=
  ⟨"劳动保障监察工作遵循", "教育", "处罚", .combine⟩
theorem rule_03cd4416a7de_3 (e : Evidence) :
    review check_03cd4416a7de_3 e = .matched ↔ confirmed check_03cd4416a7de_3 e :=
  matched_iff check_03cd4416a7de_3 e
example : tests check_03cd4416a7de_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十三条（节选）　水利工程管理实行统一管理与分级管理相结合的原则。
协同原则与两端核对
-/
def check_1719c6a94816_13 : Rule :=
  ⟨"水利工程管理实行", "统一管理", "分级管理", .combine⟩
theorem rule_1719c6a94816_13 (e : Evidence) :
    review check_1719c6a94816_13 e = .matched ↔ confirmed check_1719c6a94816_13 e :=
  matched_iff check_1719c6a94816_13 e
example : tests check_1719c6a94816_13 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十一条（节选）　地震灾害预防，坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_ee0c0e3e8790_21 : Rule :=
  ⟨"地震灾害预防，坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_ee0c0e3e8790_21 (e : Evidence) :
    review check_ee0c0e3e8790_21 e = .matched ↔ confirmed check_ee0c0e3e8790_21 e :=
  matched_iff check_ee0c0e3e8790_21 e
example : tests check_ee0c0e3e8790_21 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
