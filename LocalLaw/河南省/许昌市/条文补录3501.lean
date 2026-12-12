import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十二条（节选）　确有用水需要的，经市水行政主管部门批准后方可实施。
事前手续条件分支
-/
def check_27ec65d568d8_22 : Rule := ⟨"确有用水需要的，", .prerequisite, "市水行政主管部门批准", .approval, "实施"⟩
theorem rule_27ec65d568d8_22 (e : Evidence) :
    review check_27ec65d568d8_22 e = .satisfied ↔ completed check_27ec65d568d8_22 e :=
  completed_iff check_27ec65d568d8_22 e
example : tests check_27ec65d568d8_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
