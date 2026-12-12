import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十条（节选）　在大会全体会议上临时要求发言的，经大会执行主席同意，方可发言。
事前手续条件分支
-/
def check_bbf407120c28_60 : Rule := ⟨"在大会全体会议上临时要求发言的，", .prerequisite, "大会执行主席同意", .consent, "发言"⟩
theorem rule_bbf407120c28_60 (e : Evidence) :
    review check_bbf407120c28_60 e = .satisfied ↔ completed check_bbf407120c28_60 e :=
  completed_iff check_bbf407120c28_60 e
example : tests check_bbf407120c28_60 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
