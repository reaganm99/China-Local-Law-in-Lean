import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十四条（节选）　依法应当经法定监护人同意的，须经其法定监护人书面同意。
必经手续要求
-/
def check_f3c812443516_14 : Rule := ⟨"依法应当经法定监护人同意的，", .duty, "其法定监护人书面同意", .consent, ""⟩
theorem rule_f3c812443516_14 (e : Evidence) :
    review check_f3c812443516_14 e = .satisfied ↔ completed check_f3c812443516_14 e :=
  completed_iff check_f3c812443516_14 e
example : tests check_f3c812443516_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
