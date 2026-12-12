import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十三条（节选）　确需修改的，保护图则和保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_05671ee0ffd9_33 : Rule := ⟨"确需修改的，保护图则和保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_05671ee0ffd9_33 (e : Evidence) :
    review check_05671ee0ffd9_33 e = .satisfied ↔ completed check_05671ee0ffd9_33 e :=
  completed_iff check_05671ee0ffd9_33 e
example : tests check_05671ee0ffd9_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十二条（节选）　设置大型户外广告应当经市、县（区）人民政府市容环境卫生行政主管部门批准。
必经手续要求
-/
def check_e4c724de63d9_22 : Rule := ⟨"设置大型户外广告", .duty, "市、县（区）人民政府市容环境卫生行政主管部门批准", .approval, ""⟩
theorem rule_e4c724de63d9_22 (e : Evidence) :
    review check_e4c724de63d9_22 e = .satisfied ↔ completed check_e4c724de63d9_22 e :=
  completed_iff check_e4c724de63d9_22 e
example : tests check_e4c724de63d9_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十八条（节选）　对进入名录的老窖池、老作坊和储酒空间进行修缮、改建和扩建的，对进入名录的老窖池、老作坊进行迁移的，应当经市人民政府文化主管部门批准。
必经手续要求
-/
def check_98c468a8704c_18 : Rule := ⟨"对进入名录的老窖池、老作坊和储酒空间进行修缮、改建和扩建的，对进入名录的老窖池、老作坊进行迁移的，", .duty, "市人民政府文化主管部门批准", .approval, ""⟩
theorem rule_98c468a8704c_18 (e : Evidence) :
    review check_98c468a8704c_18 e = .satisfied ↔ completed check_98c468a8704c_18 e :=
  completed_iff check_98c468a8704c_18 e
example : tests check_98c468a8704c_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
