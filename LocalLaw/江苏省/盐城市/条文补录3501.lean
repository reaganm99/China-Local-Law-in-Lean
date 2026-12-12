import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第十条（节选）　电梯生产单位经依法许可后，方可从事生产活动。
事前手续条件分支
-/
def check_47ce0af61449_10 : Rule := ⟨"电梯生产单位", .prerequisite, "依法许可", .license, "从事生产活动"⟩
theorem rule_47ce0af61449_10 (e : Evidence) :
    review check_47ce0af61449_10 e = .satisfied ↔ completed check_47ce0af61449_10 e :=
  completed_iff check_47ce0af61449_10 e
example : tests check_47ce0af61449_10 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
