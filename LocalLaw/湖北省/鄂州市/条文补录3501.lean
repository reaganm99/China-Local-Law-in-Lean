import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第十五条（节选）　利用非公共载体设置户外广告的，设置人须经载体所有权人书面同意后，方可提出许可申请。
事前手续条件分支
-/
def check_4cf09c1a358b_15 : Rule := ⟨"利用非公共载体设置户外广告的，设置人", .prerequisite, "载体所有权人书面同意", .consent, "提出许可申请"⟩
theorem rule_4cf09c1a358b_15 (e : Evidence) :
    review check_4cf09c1a358b_15 e = .satisfied ↔ completed check_4cf09c1a358b_15 e :=
  completed_iff check_4cf09c1a358b_15 e
example : tests check_4cf09c1a358b_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
