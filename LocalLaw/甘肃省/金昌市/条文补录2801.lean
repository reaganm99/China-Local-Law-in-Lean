import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十六条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a7ab5fc4ae73_26 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a7ab5fc4ae73_26 (e : Evidence) :
    review check_a7ab5fc4ae73_26 e = .met ↔ fulfilled check_a7ab5fc4ae73_26 e :=
  met_iff check_a7ab5fc4ae73_26 e
example : tests check_a7ab5fc4ae73_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门在编制国土空间规划和相关专项规划时，应当统筹考虑生活垃圾转运、集中处置等设施建设要求，
统筹职责核对
-/
def check_640436e9e365_8 : Rule := ⟨"市、县（区）人民政府及其有关部门在编制国土空间规划和相关专项规划时，", .coordination, "统筹", "考虑生活垃圾转运、集中处置等设施建设要求"⟩
theorem rule_640436e9e365_8 (e : Evidence) :
    review check_640436e9e365_8 e = .met ↔ fulfilled check_640436e9e365_8 e :=
  met_iff check_640436e9e365_8 e
example : tests check_640436e9e365_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
