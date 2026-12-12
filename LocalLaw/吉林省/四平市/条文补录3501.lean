import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第十六条（节选）　因城市管理、项目建设或者其他原因，占用、改动、拆除公共项目的海绵城市设施应当经相关行业主管部门同意，
必经手续要求
-/
def check_15444477d86f_16 : Rule := ⟨"因城市管理、项目建设或者其他原因，占用、改动、拆除公共项目的海绵城市设施", .duty, "相关行业主管部门同意", .consent, ""⟩
theorem rule_15444477d86f_16 (e : Evidence) :
    review check_15444477d86f_16 e = .satisfied ↔ completed check_15444477d86f_16 e :=
  completed_iff check_15444477d86f_16 e
example : tests check_15444477d86f_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
