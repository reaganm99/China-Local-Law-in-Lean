import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_301026d082de_19 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_301026d082de_19 (e : Evidence) :
    review check_301026d082de_19 e = .met ↔ fulfilled check_301026d082de_19 e :=
  met_iff check_301026d082de_19 e
example : tests check_301026d082de_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第三十条（节选）　由分组会议对法规草案进行审议，提案人、有关委员会应当派人听取会议审议意见。
派员职责核对
-/
def check_301026d082de_30 : Rule := ⟨"由分组会议对法规草案进行审议，提案人、有关委员会", .delegation, "派人", "听取会议审议意见"⟩
theorem rule_301026d082de_30 (e : Evidence) :
    review check_301026d082de_30 e = .met ↔ fulfilled check_301026d082de_30 e :=
  met_iff check_301026d082de_30 e
example : tests check_301026d082de_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
