import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第四十条（节选）　对见义勇为者、从事慈善公益或者志愿服务活动成绩显著的自然人、法人和其他组织，市、区（县级市）人民政府或者有关部门应当按照规定给予表彰和奖励。
明示办理依据核对
-/
def check_7605d4e0e6dc_40 : Rule :=
  ⟨"对见义勇为者、从事慈善公益或者志愿服务活动成绩显著的自然人、法人和其他组织，市、区（县级市）人民政府或者有关部门应当", false, "按照规定", "给予表彰和奖励", .rules, false⟩
theorem rule_7605d4e0e6dc_40 (e : Evidence) :
    review check_7605d4e0e6dc_40 e = .met ↔ observed check_7605d4e0e6dc_40 e :=
  met_iff check_7605d4e0e6dc_40 e
example : tests check_7605d4e0e6dc_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十二条（节选）　纳入计划管理的用水户应当按照规定向用水计划主管部门提交用水计划。
明示办理依据核对
-/
def check_96c2df1d4fe3_12 : Rule :=
  ⟨"纳入计划管理的用水户应当", false, "按照规定", "向用水计划主管部门提交用水计划", .rules, false⟩
theorem rule_96c2df1d4fe3_12 (e : Evidence) :
    review check_96c2df1d4fe3_12 e = .met ↔ observed check_96c2df1d4fe3_12 e :=
  met_iff check_96c2df1d4fe3_12 e
example : tests check_96c2df1d4fe3_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
