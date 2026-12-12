import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十七条（节选）　公共供水系统不能满足用户用水需要，确需使用自备水源的，应当经市、县（区）水行政主管部门依法批准。
必经手续要求
-/
def check_e6bc8387b3b0_17 : Rule := ⟨"公共供水系统不能满足用户用水需要，确需使用自备水源的，", .duty, "市、县（区）水行政主管部门依法批准", .approval, ""⟩
theorem rule_e6bc8387b3b0_17 (e : Evidence) :
    review check_e6bc8387b3b0_17 e = .satisfied ↔ completed check_e6bc8387b3b0_17 e :=
  completed_iff check_e6bc8387b3b0_17 e
example : tests check_e6bc8387b3b0_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
