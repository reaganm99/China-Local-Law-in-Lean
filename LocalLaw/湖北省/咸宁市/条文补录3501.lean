import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十三条（节选）　市政公用设施工程应当符合相关专项规划或者工程建设标准要求，由具备相应资质条件的单位设计和施工，竣工后经验收合格方可交付使用。
事前手续条件分支
-/
def check_750efd66a66d_23 : Rule := ⟨"市政公用设施工程应当符合相关专项规划或者工程建设标准要求，由具备相应资质条件的单位设计和施工，竣工后", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_750efd66a66d_23 (e : Evidence) :
    review check_750efd66a66d_23 e = .satisfied ↔ completed check_750efd66a66d_23 e :=
  completed_iff check_750efd66a66d_23 e
example : tests check_750efd66a66d_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
