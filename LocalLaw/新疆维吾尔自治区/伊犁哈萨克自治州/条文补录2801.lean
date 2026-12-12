import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四十条（节选）　自治州人民代表大会及其常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_de809fdb6188_40 : Rule := ⟨"自治州人民代表大会及其常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_de809fdb6188_40 (e : Evidence) :
    review check_de809fdb6188_40 e = .met ↔ fulfilled check_de809fdb6188_40 e :=
  met_iff check_de809fdb6188_40 e
example : tests check_de809fdb6188_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十一条（节选）　预备会议前，各代表团应当组织代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案，
组织职责核对
-/
def check_e565cc57b887_11 : Rule := ⟨"预备会议前，各代表团", .coordination, "组织", "代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案"⟩
theorem rule_e565cc57b887_11 (e : Evidence) :
    review check_e565cc57b887_11 e = .met ↔ fulfilled check_e565cc57b887_11 e :=
  met_iff check_e565cc57b887_11 e
example : tests check_e565cc57b887_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
