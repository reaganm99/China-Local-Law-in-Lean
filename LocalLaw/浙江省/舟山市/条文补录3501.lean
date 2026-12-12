import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十六条（节选）　业主大会成立后，物业服务用房和物业管理区域内其他共有物业的经营管理，应当经业主大会同意。
必经手续要求
-/
def check_74c4a0b62f43_56 : Rule := ⟨"业主大会成立后，物业服务用房和物业管理区域内其他共有物业的经营管理，", .duty, "业主大会同意", .consent, ""⟩
theorem rule_74c4a0b62f43_56 (e : Evidence) :
    review check_74c4a0b62f43_56 e = .satisfied ↔ completed check_74c4a0b62f43_56 e :=
  completed_iff check_74c4a0b62f43_56 e
example : tests check_74c4a0b62f43_56 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
