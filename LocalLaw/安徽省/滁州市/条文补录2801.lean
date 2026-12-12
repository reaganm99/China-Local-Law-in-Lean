import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十四条（节选）　市、县（市、区）人民政府应当支持光伏企业创新发展，
支持职责核对
-/
def check_b70f48f99b83_14 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "光伏企业创新发展"⟩
theorem rule_b70f48f99b83_14 (e : Evidence) :
    review check_b70f48f99b83_14 e = .met ↔ fulfilled check_b70f48f99b83_14 e :=
  met_iff check_b70f48f99b83_14 e
example : tests check_b70f48f99b83_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹建设非物质文化遗产收藏、展示、研究和传承等文化公共设施。
统筹职责核对
-/
def check_a13211c19c37_21 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "建设非物质文化遗产收藏、展示、研究和传承等文化公共设施"⟩
theorem rule_a13211c19c37_21 (e : Evidence) :
    review check_a13211c19c37_21 e = .met ↔ fulfilled check_a13211c19c37_21 e :=
  met_iff check_a13211c19c37_21 e
example : tests check_a13211c19c37_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
