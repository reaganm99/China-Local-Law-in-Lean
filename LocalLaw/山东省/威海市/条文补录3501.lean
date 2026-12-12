import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十四条（节选）　山体保护专项规划应当经市人民政府研究同意，
必经手续要求
-/
def check_59c3e7be575d_14 : Rule := ⟨"山体保护专项规划", .duty, "市人民政府研究同意", .consent, ""⟩
theorem rule_59c3e7be575d_14 (e : Evidence) :
    review check_59c3e7be575d_14 e = .satisfied ↔ completed check_59c3e7be575d_14 e :=
  completed_iff check_59c3e7be575d_14 e
example : tests check_59c3e7be575d_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十七条（节选）　海岸带保护专项规划应当经市国土空间规划委员会研究同意，
必经手续要求
-/
def check_329ec2c4b1d8_17 : Rule := ⟨"海岸带保护专项规划", .duty, "市国土空间规划委员会研究同意", .consent, ""⟩
theorem rule_329ec2c4b1d8_17 (e : Evidence) :
    review check_329ec2c4b1d8_17 e = .satisfied ↔ completed check_329ec2c4b1d8_17 e :=
  completed_iff check_329ec2c4b1d8_17 e
example : tests check_329ec2c4b1d8_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
