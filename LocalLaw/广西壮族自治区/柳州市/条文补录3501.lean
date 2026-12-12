import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十条（节选）　确需修改的，规划的组织编制机关应当向原审批机关提出报告，经批准后，方可编制修改方案。
事前手续条件分支
-/
def check_26db3c0682d0_20 : Rule := ⟨"确需修改的，规划的组织编制机关应当向原审批机关提出报告，", .prerequisite, "批准", .approval, "编制修改方案"⟩
theorem rule_26db3c0682d0_20 (e : Evidence) :
    review check_26db3c0682d0_20 e = .satisfied ↔ completed check_26db3c0682d0_20 e :=
  completed_iff check_26db3c0682d0_20 e
example : tests check_26db3c0682d0_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十三条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_9134ee6f3886_23 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_9134ee6f3886_23 (e : Evidence) :
    review check_9134ee6f3886_23 e = .satisfied ↔ completed check_9134ee6f3886_23 e :=
  completed_iff check_9134ee6f3886_23 e
example : tests check_9134ee6f3886_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
