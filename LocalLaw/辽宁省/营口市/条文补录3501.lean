import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十条（节选）　用水单位自行建设的与城市公共供水管道连接的管道及其附属设施，应当经城市公共供水单位验收合格后，方可投入使用。
事前手续条件分支
-/
def check_32a51c9df1f8_20 : Rule := ⟨"用水单位自行建设的与城市公共供水管道连接的管道及其附属设施，", .prerequisite, "城市公共供水单位验收合格", .acceptance, "投入使用"⟩
theorem rule_32a51c9df1f8_20 (e : Evidence) :
    review check_32a51c9df1f8_20 e = .satisfied ↔ completed check_32a51c9df1f8_20 e :=
  completed_iff check_32a51c9df1f8_20 e
example : tests check_32a51c9df1f8_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
