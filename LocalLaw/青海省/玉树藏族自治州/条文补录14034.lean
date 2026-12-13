import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第三十七条（节选）　州、县（市）人民政府应当统筹财力支持传统村落保护发展，
统筹职责核对
-/
def check_2523b0ec3d4b_37 : Rule := ⟨"州、县（市）人民政府", .coordination, "统筹", "财力支持传统村落保护发展"⟩
theorem rule_2523b0ec3d4b_37 (e : Evidence) :
    review check_2523b0ec3d4b_37 e = .met ↔ fulfilled check_2523b0ec3d4b_37 e :=
  met_iff check_2523b0ec3d4b_37 e
example : tests check_2523b0ec3d4b_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第二十五条（节选）　州、县（市）人民政府应当推进健康生态旅游发展，
推进职责核对
-/
def check_767f05af29a5_25 : Rule := ⟨"州、县（市）人民政府", .promotion, "推进", "健康生态旅游发展"⟩
theorem rule_767f05af29a5_25 (e : Evidence) :
    review check_767f05af29a5_25 e = .met ↔ fulfilled check_767f05af29a5_25 e :=
  met_iff check_767f05af29a5_25 e
example : tests check_767f05af29a5_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
