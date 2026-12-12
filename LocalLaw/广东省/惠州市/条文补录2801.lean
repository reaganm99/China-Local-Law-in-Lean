import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_7ec086671e9d_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_7ec086671e9d_23 (e : Evidence) :
    review check_7ec086671e9d_23 e = .met ↔ fulfilled check_7ec086671e9d_23 e :=
  met_iff check_7ec086671e9d_23 e
example : tests check_7ec086671e9d_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十四条（节选）　常务委员会审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_7ec086671e9d_34 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_7ec086671e9d_34 (e : Evidence) :
    review check_7ec086671e9d_34 e = .met ↔ fulfilled check_7ec086671e9d_34 e :=
  met_iff check_7ec086671e9d_34 e
example : tests check_7ec086671e9d_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第二十三条（节选）　市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构应当组织挖掘葛洪文化、中医药养生文化、宗教文化等文化内涵，
组织职责核对
-/
def check_2f0eb137315d_23 : Rule := ⟨"市人民政府和博罗县人民政府、罗浮山风景名胜区管理机构", .coordination, "组织", "挖掘葛洪文化、中医药养生文化、宗教文化等文化内涵"⟩
theorem rule_2f0eb137315d_23 (e : Evidence) :
    review check_2f0eb137315d_23 e = .met ↔ fulfilled check_2f0eb137315d_23 e :=
  met_iff check_2f0eb137315d_23 e
example : tests check_2f0eb137315d_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
