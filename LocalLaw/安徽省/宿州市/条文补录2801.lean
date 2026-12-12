import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第九条（节选）　广播电视台、报纸、期刊、网络等媒体应当加强垃圾治理宣传，
加强工作力度核对
-/
def check_224267fe70b0_9 : Rule := ⟨"广播电视台、报纸、期刊、网络等媒体", .strengthen, "加强", "垃圾治理宣传"⟩
theorem rule_224267fe70b0_9 (e : Evidence) :
    review check_224267fe70b0_9 e = .met ↔ fulfilled check_224267fe70b0_9 e :=
  met_iff check_224267fe70b0_9 e
example : tests check_224267fe70b0_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十二条（节选）　市、县（区）人民政府教育部门应当推动淮海战役红色文化进校园，
推动职责核对
-/
def check_194f2de6a466_32 : Rule := ⟨"市、县（区）人民政府教育部门", .promotion, "推动", "淮海战役红色文化进校园"⟩
theorem rule_194f2de6a466_32 (e : Evidence) :
    review check_194f2de6a466_32 e = .met ↔ fulfilled check_194f2de6a466_32 e :=
  met_iff check_194f2de6a466_32 e
example : tests check_194f2de6a466_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
