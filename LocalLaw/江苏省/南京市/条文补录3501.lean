import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十九条（节选）　因生产建设需要，确需占用防洪堤的，必须经有关水行政主管部门批准。
必经手续要求
-/
def check_4a06e3ccb353_19 : Rule := ⟨"因生产建设需要，确需占用防洪堤的，", .duty, "有关水行政主管部门批准", .approval, ""⟩
theorem rule_4a06e3ccb353_19 (e : Evidence) :
    review check_4a06e3ccb353_19 e = .satisfied ↔ completed check_4a06e3ccb353_19 e :=
  completed_iff check_4a06e3ccb353_19 e
example : tests check_4a06e3ccb353_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
