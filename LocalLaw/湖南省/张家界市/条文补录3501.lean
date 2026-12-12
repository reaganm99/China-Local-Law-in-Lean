import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第十八条（节选）　禁止损毁和擅自砍伐、移植城镇绿化树木，确需砍伐、移植的，应当经城镇绿化主管部门批准。
必经手续要求
-/
def check_2a96f01a021d_18 : Rule := ⟨"禁止损毁和擅自砍伐、移植城镇绿化树木，确需砍伐、移植的，", .duty, "城镇绿化主管部门批准", .approval, ""⟩
theorem rule_2a96f01a021d_18 (e : Evidence) :
    review check_2a96f01a021d_18 e = .satisfied ↔ completed check_2a96f01a021d_18 e :=
  completed_iff check_2a96f01a021d_18 e
example : tests check_2a96f01a021d_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
