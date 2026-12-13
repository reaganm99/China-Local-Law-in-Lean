import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十三条（节选）　县级以上社会科学界联合会应当协助本级人民政府制定并落实社会科学普及规划和工作计划；
协助职责核对
-/
def check_6dc7fcfb8e83_13 : Rule := ⟨"县级以上社会科学界联合会", .assistance, "协助", "本级人民政府制定并落实社会科学普及规划和工作计划"⟩
theorem rule_6dc7fcfb8e83_13 (e : Evidence) :
    review check_6dc7fcfb8e83_13 e = .met ↔ fulfilled check_6dc7fcfb8e83_13 e :=
  met_iff check_6dc7fcfb8e83_13 e
example : tests check_6dc7fcfb8e83_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
