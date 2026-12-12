import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十一条（节选）　建设项目配套建设的停车场应当与主体工程同时设计、同时建设、同时交付使用，经验收合格后，方可投入使用。
事前手续条件分支
-/
def check_f0c272dc9683_11 : Rule := ⟨"建设项目配套建设的停车场应当与主体工程同时设计、同时建设、同时交付使用，", .prerequisite, "验收合格", .acceptance, "投入使用"⟩
theorem rule_f0c272dc9683_11 (e : Evidence) :
    review check_f0c272dc9683_11 e = .satisfied ↔ completed check_f0c272dc9683_11 e :=
  completed_iff check_f0c272dc9683_11 e
example : tests check_f0c272dc9683_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
