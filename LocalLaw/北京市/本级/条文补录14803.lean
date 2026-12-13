import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十三条（节选）　使用测绘成果，应当征得该测绘成果所有权人的同意，未经同意不得擅自复制、使用、转让或者转借。
未办手续禁止分支
-/
def check_c48ba73bd3a9_33 : Rule := ⟨"使用测绘成果，应当征得该测绘成果所有权人的同意，", .prohibition, "同意", .consent, "擅自复制、使用、转让或者转借"⟩
theorem rule_c48ba73bd3a9_33 (e : Evidence) :
    review check_c48ba73bd3a9_33 e = .satisfied ↔ completed check_c48ba73bd3a9_33 e :=
  completed_iff check_c48ba73bd3a9_33 e
example : tests check_c48ba73bd3a9_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
