import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十二条（节选）　湘江干流堤顶兼做公路的，须经县级以上地方人民政府河道主管机关批准。
必经手续要求
-/
def check_1c72648fcff6_32 : Rule := ⟨"湘江干流堤顶兼做公路的，", .duty, "县级以上地方人民政府河道主管机关批准", .approval, ""⟩
theorem rule_1c72648fcff6_32 (e : Evidence) :
    review check_1c72648fcff6_32 e = .satisfied ↔ completed check_1c72648fcff6_32 e :=
  completed_iff check_1c72648fcff6_32 e
example : tests check_1c72648fcff6_32 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
