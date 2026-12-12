import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第三十二条（节选）　清除冰雪时，含有融雪剂等化学产品的积雪应当及时清运，
履行时间限定核对
-/
def check_599dd72c644a_32 : Rule :=
  ⟨"清除冰雪时，含有融雪剂等化学产品的积雪应当", "清运", .timely, none⟩
theorem rule_599dd72c644a_32 (e : Evidence) :
    review check_599dd72c644a_32 e = .met ↔ fulfilled check_599dd72c644a_32 e :=
  met_iff check_599dd72c644a_32 e
example : tests check_599dd72c644a_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十三条（节选）　已经废弃的设施，其所有人、使用人或者管理人应当及时拆除。
履行时间限定核对
-/
def check_8a8b041c14cb_13 : Rule :=
  ⟨"已经废弃的设施，其所有人、使用人或者管理人应当", "拆除", .timely, none⟩
theorem rule_8a8b041c14cb_13 (e : Evidence) :
    review check_8a8b041c14cb_13 e = .met ↔ fulfilled check_8a8b041c14cb_13 e :=
  met_iff check_8a8b041c14cb_13 e
example : tests check_8a8b041c14cb_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十九条（节选）　开挖城镇道路、维修管道、清疏河道或者排水管（沟）所产生的淤泥、污物，栽培或者修剪树木、花卉、草坪等作业所产生的枝叶、泥土等废弃物，施工或者养护单位应当及时清理。
履行时间限定核对
-/
def check_8a8b041c14cb_39 : Rule :=
  ⟨"开挖城镇道路、维修管道、清疏河道或者排水管（沟）所产生的淤泥、污物，栽培或者修剪树木、花卉、草坪等作业所产生的枝叶、泥土等废弃物，施工或者养护单位应当", "清理", .timely, none⟩
theorem rule_8a8b041c14cb_39 (e : Evidence) :
    review check_8a8b041c14cb_39 e = .met ↔ fulfilled check_8a8b041c14cb_39 e :=
  met_iff check_8a8b041c14cb_39 e
example : tests check_8a8b041c14cb_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
