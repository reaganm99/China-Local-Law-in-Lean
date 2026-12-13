import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第三条（节选）　犬只管理实行管理与服务相结合，
协同原则与两端核对
-/
def check_9595ac088bfd_3 : Rule :=
  ⟨"犬只管理实行", "管理", "服务", .combine⟩
theorem rule_9595ac088bfd_3 (e : Evidence) :
    review check_9595ac088bfd_3 e = .matched ↔ confirmed check_9595ac088bfd_3 e :=
  matched_iff check_9595ac088bfd_3 e
example : tests check_9595ac088bfd_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第三条（节选）　租赁住房管理坚持服务与管理相结合，
协同原则与两端核对
-/
def check_9213a3460b02_3 : Rule :=
  ⟨"租赁住房管理坚持", "服务", "管理", .combine⟩
theorem rule_9213a3460b02_3 (e : Evidence) :
    review check_9213a3460b02_3 e = .matched ↔ confirmed check_9213a3460b02_3 e :=
  matched_iff check_9213a3460b02_3 e
example : tests check_9213a3460b02_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
