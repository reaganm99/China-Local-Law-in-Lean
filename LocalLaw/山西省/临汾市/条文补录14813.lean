import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十二条（节选）　岩溶泉域水资源的开发利用，应当统筹地表水和地下水，
统筹职责核对
-/
def check_d0f08edf5771_12 : Rule := ⟨"岩溶泉域水资源的开发利用，", .coordination, "统筹", "地表水和地下水"⟩
theorem rule_d0f08edf5771_12 (e : Evidence) :
    review check_d0f08edf5771_12 e = .met ↔ fulfilled check_d0f08edf5771_12 e :=
  met_iff check_d0f08edf5771_12 e
example : tests check_d0f08edf5771_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
