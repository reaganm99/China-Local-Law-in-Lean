import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第九条（节选）　因抢险救灾、重点建设项目等特殊情况确需挖掘的，应当经市人民政府批准，
必经手续要求
-/
def check_7e1e9b627027_9 : Rule := ⟨"因抢险救灾、重点建设项目等特殊情况确需挖掘的，", .duty, "市人民政府批准", .approval, ""⟩
theorem rule_7e1e9b627027_9 (e : Evidence) :
    review check_7e1e9b627027_9 e = .satisfied ↔ completed check_7e1e9b627027_9 e :=
  completed_iff check_7e1e9b627027_9 e
example : tests check_7e1e9b627027_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
