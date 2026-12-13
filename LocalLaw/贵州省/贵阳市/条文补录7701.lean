import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三条（节选）　本市住房租赁坚持管理与服务相结合，
协同原则与两端核对
-/
def check_ced654bb83db_3 : Rule :=
  ⟨"本市住房租赁坚持", "管理", "服务", .combine⟩
theorem rule_ced654bb83db_3 (e : Evidence) :
    review check_ced654bb83db_3 e = .matched ↔ confirmed check_ced654bb83db_3 e :=
  matched_iff check_ced654bb83db_3 e
example : tests check_ced654bb83db_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第三条（节选）　文明城市建设推进工作应当构建党委领导、政府主导、部门负责、社会参与的工作格局，遵循法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则。
协同原则与两端核对
-/
def check_25bb6aea62f4_3 : Rule :=
  ⟨"文明城市建设推进工作应当构建党委领导、政府主导、部门负责、社会参与的工作格局，遵循", "法治", "德治", .combine⟩
theorem rule_25bb6aea62f4_3 (e : Evidence) :
    review check_25bb6aea62f4_3 e = .matched ↔ confirmed check_25bb6aea62f4_3 e :=
  matched_iff check_25bb6aea62f4_3 e
example : tests check_25bb6aea62f4_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
