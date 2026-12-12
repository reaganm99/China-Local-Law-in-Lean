import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十七条（节选）　传统历史街巷名称，未经批准，不得擅自更改。
未办手续禁止分支
-/
def check_e00c3f7fa86a_17 : Rule := ⟨"传统历史街巷名称，", .prohibition, "批准", .approval, "擅自更改"⟩
theorem rule_e00c3f7fa86a_17 (e : Evidence) :
    review check_e00c3f7fa86a_17 e = .satisfied ↔ completed check_e00c3f7fa86a_17 e :=
  completed_iff check_e00c3f7fa86a_17 e
example : tests check_e00c3f7fa86a_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
