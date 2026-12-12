import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十条（节选）　充换电设施应当符合国家相关标准和技术规范，经验收合格后方可投入使用。
事前手续条件分支
-/
def check_9f4dbcbcf9e2_30 : Rule := ⟨"充换电设施应当符合国家相关标准和技术规范，", .prerequisite, "验收合格", .acceptance, "投入使用"⟩
theorem rule_9f4dbcbcf9e2_30 (e : Evidence) :
    review check_9f4dbcbcf9e2_30 e = .satisfied ↔ completed check_9f4dbcbcf9e2_30 e :=
  completed_iff check_9f4dbcbcf9e2_30 e
example : tests check_9f4dbcbcf9e2_30 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
