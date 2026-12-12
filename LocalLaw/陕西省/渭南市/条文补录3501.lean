import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十六条（节选）　因法定情形确需修改的，组织编制机关应当向原审批机关提出专题报告，经同意后，方可进行修改。
事前手续条件分支
-/
def check_8710586137b1_16 : Rule := ⟨"因法定情形确需修改的，组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "进行修改"⟩
theorem rule_8710586137b1_16 (e : Evidence) :
    review check_8710586137b1_16 e = .satisfied ↔ completed check_8710586137b1_16 e :=
  completed_iff check_8710586137b1_16 e
example : tests check_8710586137b1_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
