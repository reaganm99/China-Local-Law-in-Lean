import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第三十一条（节选）　未经批准不得擅自拆除公共厕所、生活垃圾转运站等环境卫生设施或者改变其用途。
未办手续禁止分支
-/
def check_08783636acd4_31 : Rule := ⟨"", .prohibition, "批准", .approval, "擅自拆除公共厕所、生活垃圾转运站等环境卫生设施或者改变其用途"⟩
theorem rule_08783636acd4_31 (e : Evidence) :
    review check_08783636acd4_31 e = .satisfied ↔ completed check_08783636acd4_31 e :=
  completed_iff check_08783636acd4_31 e
example : tests check_08783636acd4_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
