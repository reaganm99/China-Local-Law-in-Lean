import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十二条（节选）　拖拉机、联合收割机等自走式农业机械应当经农机监理机构登记，
必经手续要求
-/
def check_8b7b746f2e6a_22 : Rule := ⟨"拖拉机、联合收割机等自走式农业机械", .duty, "农机监理机构登记", .registration, ""⟩
theorem rule_8b7b746f2e6a_22 (e : Evidence) :
    review check_8b7b746f2e6a_22 e = .satisfied ↔ completed check_8b7b746f2e6a_22 e :=
  completed_iff check_8b7b746f2e6a_22 e
example : tests check_8b7b746f2e6a_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .satisfied, .pending, .pending] := by rfl

end LocalLaw.Supplement
