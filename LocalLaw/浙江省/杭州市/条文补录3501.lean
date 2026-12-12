import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第二十五条（节选）　在用公共汽车客运场站因城市建设确需拆除或者迁移的，应当经交通运输主管部门同意，
必经手续要求
-/
def check_817154cf3755_25 : Rule := ⟨"在用公共汽车客运场站因城市建设确需拆除或者迁移的，", .duty, "交通运输主管部门同意", .consent, ""⟩
theorem rule_817154cf3755_25 (e : Evidence) :
    review check_817154cf3755_25 e = .satisfied ↔ completed check_817154cf3755_25 e :=
  completed_iff check_817154cf3755_25 e
example : tests check_817154cf3755_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
