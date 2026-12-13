import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第三十三条（节选）　确需进入核心景区的车辆，应当经风景名胜区管理机构批准。
必经手续要求
-/
def check_a247c38206bb_33 : Rule := ⟨"确需进入核心景区的车辆，", .duty, "风景名胜区管理机构批准", .approval, ""⟩
theorem rule_a247c38206bb_33 (e : Evidence) :
    review check_a247c38206bb_33 e = .satisfied ↔ completed check_a247c38206bb_33 e :=
  completed_iff check_a247c38206bb_33 e
example : tests check_a247c38206bb_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
