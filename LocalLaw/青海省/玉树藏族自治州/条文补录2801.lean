import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第三十六条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会的成员列席会议，
邀请职责核对
-/
def check_210033aa5c82_36 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关的专门委员会的成员列席会议"⟩
theorem rule_210033aa5c82_36 (e : Evidence) :
    review check_210033aa5c82_36 e = .met ↔ fulfilled check_210033aa5c82_36 e :=
  met_iff check_210033aa5c82_36 e
example : tests check_210033aa5c82_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
