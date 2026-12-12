import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十二条（节选）　大型游乐设施应当依法经市场监督管理等相关部门验收合格后方可使用，
事前手续条件分支
-/
def check_eabaa9c45c24_12 : Rule := ⟨"大型游乐设施应当依法", .prerequisite, "市场监督管理等相关部门验收合格", .acceptance, "使用"⟩
theorem rule_eabaa9c45c24_12 (e : Evidence) :
    review check_eabaa9c45c24_12 e = .satisfied ↔ completed check_eabaa9c45c24_12 e :=
  completed_iff check_eabaa9c45c24_12 e
example : tests check_eabaa9c45c24_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
