import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三条（节选）　城市环境卫生管理工作实行统一领导、分级分区负责、公众参与、社会监督、教育和处罚相结合的原则。
协同原则与两端核对
-/
def check_82213b7c4ea9_3 : Rule :=
  ⟨"城市环境卫生管理工作实行", "教育", "处罚", .combine⟩
theorem rule_82213b7c4ea9_3 (e : Evidence) :
    review check_82213b7c4ea9_3 e = .matched ↔ confirmed check_82213b7c4ea9_3 e :=
  matched_iff check_82213b7c4ea9_3 e
example : tests check_82213b7c4ea9_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
