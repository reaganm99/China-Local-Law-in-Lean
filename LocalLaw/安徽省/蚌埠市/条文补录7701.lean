import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第三条（节选）　公共资源交易监督管理实行综合监督管理与行业监督管理相结合、监督与交易经办相分离的体制。
协同原则与两端核对
-/
def check_394f4cc1c28f_3 : Rule :=
  ⟨"公共资源交易监督管理实行", "综合监督管理", "行业监督管理", .combine⟩
theorem rule_394f4cc1c28f_3 (e : Evidence) :
    review check_394f4cc1c28f_3 e = .matched ↔ confirmed check_394f4cc1c28f_3 e :=
  matched_iff check_394f4cc1c28f_3 e
example : tests check_394f4cc1c28f_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三条（节选）　文明行为促进工作坚持法治与德治相结合、教育引导与强制管理相结合、奖励与惩处相结合的原则，
协同原则与两端核对
-/
def check_21fdee3ac3dc_3 : Rule :=
  ⟨"文明行为促进工作坚持", "法治", "德治", .combine⟩
theorem rule_21fdee3ac3dc_3 (e : Evidence) :
    review check_21fdee3ac3dc_3 e = .matched ↔ confirmed check_21fdee3ac3dc_3 e :=
  matched_iff check_21fdee3ac3dc_3 e
example : tests check_21fdee3ac3dc_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
