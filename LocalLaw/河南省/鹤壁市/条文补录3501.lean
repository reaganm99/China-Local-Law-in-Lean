import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十条（节选）　确需修改的，保护发展规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_dae0d98ef92d_10 : Rule := ⟨"确需修改的，保护发展规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_dae0d98ef92d_10 (e : Evidence) :
    review check_dae0d98ef92d_10 e = .satisfied ↔ completed check_dae0d98ef92d_10 e :=
  completed_iff check_dae0d98ef92d_10 e
example : tests check_dae0d98ef92d_10 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三十条（节选）　禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，因教学、科研以及其他特殊情况确需饲养的，应当经所在地县（区）人民政府市容环境卫生行政主管部门批准。
必经手续要求
-/
def check_c9df224107f8_30 : Rule := ⟨"禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，因教学、科研以及其他特殊情况确需饲养的，", .duty, "所在地县（区）人民政府市容环境卫生行政主管部门批准", .approval, ""⟩
theorem rule_c9df224107f8_30 (e : Evidence) :
    review check_c9df224107f8_30 e = .satisfied ↔ completed check_c9df224107f8_30 e :=
  completed_iff check_c9df224107f8_30 e
example : tests check_c9df224107f8_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十六条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_a41118621cb2_16 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_a41118621cb2_16 (e : Evidence) :
    review check_a41118621cb2_16 e = .satisfied ↔ completed check_a41118621cb2_16 e :=
  completed_iff check_a41118621cb2_16 e
example : tests check_a41118621cb2_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
