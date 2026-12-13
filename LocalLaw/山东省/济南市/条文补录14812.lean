import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十条（节选）　社会群防群治队伍实行义务与有偿服务相结合。
协同原则与两端核对
-/
def check_fae13ab59e26_30 : Rule :=
  ⟨"社会群防群治队伍实行", "义务", "有偿服务", .combine⟩
theorem rule_fae13ab59e26_30 (e : Evidence) :
    review check_fae13ab59e26_30 e = .matched ↔ confirmed check_fae13ab59e26_30 e :=
  matched_iff check_fae13ab59e26_30 e
example : tests check_fae13ab59e26_30 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
