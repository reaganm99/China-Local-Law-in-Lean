import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_90be3d8a3bbb_29 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_90be3d8a3bbb_29 (e : Evidence) :
    review check_90be3d8a3bbb_29 e = .met ↔ fulfilled check_90be3d8a3bbb_29 e :=
  met_iff check_90be3d8a3bbb_29 e
example : tests check_90be3d8a3bbb_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_90be3d8a3bbb_41 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_90be3d8a3bbb_41 (e : Evidence) :
    review check_90be3d8a3bbb_41 e = .met ↔ fulfilled check_90be3d8a3bbb_41 e :=
  met_iff check_90be3d8a3bbb_41 e
example : tests check_90be3d8a3bbb_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十二条（节选）　新闻媒体应当加强文明行为的宣传和舆论监督。
加强工作力度核对
-/
def check_13543cb89a2a_22 : Rule := ⟨"新闻媒体", .strengthen, "加强", "文明行为的宣传和舆论监督"⟩
theorem rule_13543cb89a2a_22 (e : Evidence) :
    review check_13543cb89a2a_22 e = .met ↔ fulfilled check_13543cb89a2a_22 e :=
  met_iff check_13543cb89a2a_22 e
example : tests check_13543cb89a2a_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
