import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第十九条（节选）　住宅专项维修资金的使用遵循方便快捷、公开透明、受益人和负担人相一致的原则。
协同原则与两端核对
-/
def check_28d1f0f418bf_19 : Rule :=
  ⟨"住宅专项维修资金的使用遵循", "受益人", "负担人", .consistent⟩
theorem rule_28d1f0f418bf_19 (e : Evidence) :
    review check_28d1f0f418bf_19 e = .matched ↔ confirmed check_28d1f0f418bf_19 e :=
  matched_iff check_28d1f0f418bf_19 e
example : tests check_28d1f0f418bf_19 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第三条（节选）　城市绿化以种植本地宜生树种为主，实行树木和花草相结合，
协同原则与两端核对
-/
def check_6b9dbf899700_3 : Rule :=
  ⟨"城市绿化以种植本地宜生树种为主，实行", "树木", "花草", .combine⟩
theorem rule_6b9dbf899700_3 (e : Evidence) :
    review check_6b9dbf899700_3 e = .matched ↔ confirmed check_6b9dbf899700_3 e :=
  matched_iff check_6b9dbf899700_3 e
example : tests check_6b9dbf899700_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
