import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第九条（节选）　确需修改的，应当由组织编制机关对修改的必要性进行论证，并向原审批机关报告，经同意后方可编制修改方案，
事前手续条件分支
-/
def check_bfe44ea86808_9 : Rule := ⟨"确需修改的，应当由组织编制机关对修改的必要性进行论证，并向原审批机关报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_bfe44ea86808_9 (e : Evidence) :
    review check_bfe44ea86808_9 e = .satisfied ↔ completed check_bfe44ea86808_9 e :=
  completed_iff check_bfe44ea86808_9 e
example : tests check_bfe44ea86808_9 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
