import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第三十二条（节选）　处置建筑垃圾的单位应当经城市管理行政主管部门核准后，方可处置。
事前手续条件分支
-/
def check_ba2e2f132241_32 : Rule := ⟨"处置建筑垃圾的单位", .prerequisite, "城市管理行政主管部门核准", .confirmation, "处置"⟩
theorem rule_ba2e2f132241_32 (e : Evidence) :
    review check_ba2e2f132241_32 e = .satisfied ↔ completed check_ba2e2f132241_32 e :=
  completed_iff check_ba2e2f132241_32 e
example : tests check_ba2e2f132241_32 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
