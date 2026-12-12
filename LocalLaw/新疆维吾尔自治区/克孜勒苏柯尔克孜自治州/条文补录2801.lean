import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十八条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f8464127ec6a_18 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f8464127ec6a_18 (e : Evidence) :
    review check_f8464127ec6a_18 e = .met ↔ fulfilled check_f8464127ec6a_18 e :=
  met_iff check_f8464127ec6a_18 e
example : tests check_f8464127ec6a_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十六条（节选）　有关的专门委员会审议法规案，应当听取法规草案起草情况的汇报，
听取职责核对
-/
def check_f8464127ec6a_26 : Rule := ⟨"有关的专门委员会审议法规案，", .procedure, "听取", "法规草案起草情况的汇报"⟩
theorem rule_f8464127ec6a_26 (e : Evidence) :
    review check_f8464127ec6a_26 e = .met ↔ fulfilled check_f8464127ec6a_26 e :=
  met_iff check_f8464127ec6a_26 e
example : tests check_f8464127ec6a_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十一条（节选）　预备会议前，各代表团应当组织代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项，
组织职责核对
-/
def check_073362df1073_11 : Rule := ⟨"预备会议前，各代表团", .coordination, "组织", "代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项"⟩
theorem rule_073362df1073_11 (e : Evidence) :
    review check_073362df1073_11 e = .met ↔ fulfilled check_073362df1073_11 e :=
  met_iff check_073362df1073_11 e
example : tests check_073362df1073_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十三条（节选）　自治州人民代表大会会议应当加大现代信息技术运用，
加强工作力度核对
-/
def check_073362df1073_23 : Rule := ⟨"自治州人民代表大会会议", .strengthen, "加大", "现代信息技术运用"⟩
theorem rule_073362df1073_23 (e : Evidence) :
    review check_073362df1073_23 e = .met ↔ fulfilled check_073362df1073_23 e :=
  met_iff check_073362df1073_23 e
example : tests check_073362df1073_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
