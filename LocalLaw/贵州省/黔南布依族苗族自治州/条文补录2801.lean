import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第十一条（节选）　各代表团审议自治条例、单行条例、地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e6983cc7edef_11 : Rule := ⟨"各代表团审议自治条例、单行条例、地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e6983cc7edef_11 (e : Evidence) :
    review check_e6983cc7edef_11 e = .met ↔ fulfilled check_e6983cc7edef_11 e :=
  met_iff check_e6983cc7edef_11 e
example : tests check_e6983cc7edef_11 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十八条（节选）　常务委员会拟提请自治州人民代表大会审议的自治条例、单行条例、地方性法规案，应当征求省人民代表大会有关专门委员会的意见。
征求职责核对
-/
def check_e6983cc7edef_38 : Rule := ⟨"常务委员会拟提请自治州人民代表大会审议的自治条例、单行条例、地方性法规案，", .procedure, "征求", "省人民代表大会有关专门委员会的意见"⟩
theorem rule_e6983cc7edef_38 (e : Evidence) :
    review check_e6983cc7edef_38 e = .met ↔ fulfilled check_e6983cc7edef_38 e :=
  met_iff check_e6983cc7edef_38 e
example : tests check_e6983cc7edef_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
