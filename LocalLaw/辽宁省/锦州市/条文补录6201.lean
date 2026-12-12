import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十三条（节选）　编制立法规划和年度立法计划应当公开征求立法项目建议，
履行方式限定核对
-/
def check_66e50e816a9c_13 : Rule :=
  ⟨"编制立法规划和年度立法计划应当", "征求立法项目建议", .publicly, none⟩
theorem rule_66e50e816a9c_13 (e : Evidence) :
    review check_66e50e816a9c_13 e = .met ↔ fulfilled check_66e50e816a9c_13 e :=
  met_iff check_66e50e816a9c_13 e
example : tests check_66e50e816a9c_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第十二条（节选）　县（市、区）人民政府申报的红色资源列入名录的，县（市、区）人民政府文化旅游主管部门应当及时告知红色资源所有权人、使用人、实际管理人以及其他利害关系人；
履行时间限定核对
-/
def check_5de7790272c4_12 : Rule :=
  ⟨"县（市、区）人民政府申报的红色资源列入名录的，县（市、区）人民政府文化旅游主管部门应当", "告知红色资源所有权人、使用人、实际管理人以及其他利害关系人", .timely, none⟩
theorem rule_5de7790272c4_12 (e : Evidence) :
    review check_5de7790272c4_12 e = .met ↔ fulfilled check_5de7790272c4_12 e :=
  met_iff check_5de7790272c4_12 e
example : tests check_5de7790272c4_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
