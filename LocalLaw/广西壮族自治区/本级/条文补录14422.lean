import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第十八条（节选）　县级以上人民政府应当推动中医治未病健康工程实施，
推动职责核对
-/
def check_3caa8f7fb4e6_18 : Rule := ⟨"县级以上人民政府", .promotion, "推动", "中医治未病健康工程实施"⟩
theorem rule_3caa8f7fb4e6_18 (e : Evidence) :
    review check_3caa8f7fb4e6_18 e = .met ↔ fulfilled check_3caa8f7fb4e6_18 e :=
  met_iff check_3caa8f7fb4e6_18 e
example : tests check_3caa8f7fb4e6_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
