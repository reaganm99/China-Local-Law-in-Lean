import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十六条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_e170ceb835b4_26 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_e170ceb835b4_26 (e : Evidence) :
    review check_e170ceb835b4_26 e = .met ↔ fulfilled check_e170ceb835b4_26 e :=
  met_iff check_e170ceb835b4_26 e
example : tests check_e170ceb835b4_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十九条（节选）　常务委员会分组会议每次审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e170ceb835b4_39 : Rule := ⟨"常务委员会分组会议每次审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e170ceb835b4_39 (e : Evidence) :
    review check_e170ceb835b4_39 e = .met ↔ fulfilled check_e170ceb835b4_39 e :=
  met_iff check_e170ceb835b4_39 e
example : tests check_e170ceb835b4_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
