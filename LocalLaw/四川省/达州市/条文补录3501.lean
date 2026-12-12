import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第十五条（节选）　农贸市场的土地使用权以及房屋所有权未经批准不得擅自分割转让。
未办手续禁止分支
-/
def check_f239a5ad7142_15 : Rule := ⟨"农贸市场的土地使用权以及房屋所有权", .prohibition, "批准", .approval, "擅自分割转让"⟩
theorem rule_f239a5ad7142_15 (e : Evidence) :
    review check_f239a5ad7142_15 e = .satisfied ↔ completed check_f239a5ad7142_15 e :=
  completed_iff check_f239a5ad7142_15 e
example : tests check_f239a5ad7142_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十八条（节选）　处置建筑垃圾的单位应当经市容环境卫生主管部门核准后，方可按照核准内容进行处置。
事前手续条件分支
-/
def check_efa1d446a626_48 : Rule := ⟨"处置建筑垃圾的单位", .prerequisite, "市容环境卫生主管部门核准", .confirmation, "按照核准内容进行处置"⟩
theorem rule_efa1d446a626_48 (e : Evidence) :
    review check_efa1d446a626_48 e = .satisfied ↔ completed check_efa1d446a626_48 e :=
  completed_iff check_efa1d446a626_48 e
example : tests check_efa1d446a626_48 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
