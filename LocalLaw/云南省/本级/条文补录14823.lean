import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十三条（节选）　法治副校长应当协助学校开展法治教育、学生保护、安全管理、预防犯罪、依法治理等工作。
协助职责核对
-/
def check_97b28c9ae061_23 : Rule := ⟨"法治副校长", .assistance, "协助", "学校开展法治教育、学生保护、安全管理、预防犯罪、依法治理等工作"⟩
theorem rule_97b28c9ae061_23 (e : Evidence) :
    review check_97b28c9ae061_23 e = .met ↔ fulfilled check_97b28c9ae061_23 e :=
  met_iff check_97b28c9ae061_23 e
example : tests check_97b28c9ae061_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
