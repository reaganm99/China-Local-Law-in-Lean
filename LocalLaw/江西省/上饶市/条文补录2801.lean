import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十八条（节选）　市人民代表大会有关专门委员会审议时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_fd807b6b9127_18 : Rule := ⟨"市人民代表大会有关专门委员会审议时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_fd807b6b9127_18 (e : Evidence) :
    review check_fd807b6b9127_18 e = .met ↔ fulfilled check_fd807b6b9127_18 e :=
  met_iff check_fd807b6b9127_18 e
example : tests check_fd807b6b9127_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十一条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_fd807b6b9127_21 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fd807b6b9127_21 (e : Evidence) :
    review check_fd807b6b9127_21 e = .met ↔ fulfilled check_fd807b6b9127_21 e :=
  met_iff check_fd807b6b9127_21 e
example : tests check_fd807b6b9127_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十九条（节选）　市人民代表大会常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_fd807b6b9127_39 : Rule := ⟨"市人民代表大会常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_fd807b6b9127_39 (e : Evidence) :
    review check_fd807b6b9127_39 e = .met ↔ fulfilled check_fd807b6b9127_39 e :=
  met_iff check_fd807b6b9127_39 e
example : tests check_fd807b6b9127_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
