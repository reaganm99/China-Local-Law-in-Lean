import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十四条（节选）　在城市桥梁上设置大型广告及悬挂物的，须经市政设施行政主管部门批准后，方可实施。
事前手续条件分支
-/
def check_6e6f0c4a01d3_24 : Rule := ⟨"在城市桥梁上设置大型广告及悬挂物的，", .prerequisite, "市政设施行政主管部门批准", .approval, "实施"⟩
theorem rule_6e6f0c4a01d3_24 (e : Evidence) :
    review check_6e6f0c4a01d3_24 e = .satisfied ↔ completed check_6e6f0c4a01d3_24 e :=
  completed_iff check_6e6f0c4a01d3_24 e
example : tests check_6e6f0c4a01d3_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
