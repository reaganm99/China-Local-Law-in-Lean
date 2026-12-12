import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第十九条（节选）　伏季休渔期间，海洋捕捞渔船和海洋捕捞辅助船应当按照规定的时间回港休渔，未经渔业行政主管部门批准，不得出港作业。
未办手续禁止分支
-/
def check_2a5e490a7b2b_19 : Rule := ⟨"伏季休渔期间，海洋捕捞渔船和海洋捕捞辅助船应当按照规定的时间回港休渔，", .prohibition, "渔业行政主管部门批准", .approval, "出港作业"⟩
theorem rule_2a5e490a7b2b_19 (e : Evidence) :
    review check_2a5e490a7b2b_19 e = .satisfied ↔ completed check_2a5e490a7b2b_19 e :=
  completed_iff check_2a5e490a7b2b_19 e
example : tests check_2a5e490a7b2b_19 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
