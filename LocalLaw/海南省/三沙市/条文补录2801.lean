import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十三条（节选）　分组审议时，提请机关应当派员到会听取意见，
派员职责核对
-/
def check_6d38f7a3b3a0_13 : Rule := ⟨"分组审议时，提请机关", .delegation, "派员", "到会听取意见"⟩
theorem rule_6d38f7a3b3a0_13 (e : Evidence) :
    review check_6d38f7a3b3a0_13 e = .met ↔ fulfilled check_6d38f7a3b3a0_13 e :=
  met_iff check_6d38f7a3b3a0_13 e
example : tests check_6d38f7a3b3a0_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十八条（节选）　对涉及多个行政管理部门的地方性法规草案，起草单位应当征求相关部门的意见。
征求职责核对
-/
def check_31c058ae6067_18 : Rule := ⟨"对涉及多个行政管理部门的地方性法规草案，起草单位", .procedure, "征求", "相关部门的意见"⟩
theorem rule_31c058ae6067_18 (e : Evidence) :
    review check_31c058ae6067_18 e = .met ↔ fulfilled check_31c058ae6067_18 e :=
  met_iff check_31c058ae6067_18 e
example : tests check_31c058ae6067_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
