import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十七条（节选）　代表在大会全体会议上临时要求发言的，须经大会执行主席许可，
必经手续要求
-/
def check_64f67de40245_57 : Rule := ⟨"代表在大会全体会议上临时要求发言的，", .duty, "大会执行主席许可", .license, ""⟩
theorem rule_64f67de40245_57 (e : Evidence) :
    review check_64f67de40245_57 e = .satisfied ↔ completed check_64f67de40245_57 e :=
  completed_iff check_64f67de40245_57 e
example : tests check_64f67de40245_57 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
