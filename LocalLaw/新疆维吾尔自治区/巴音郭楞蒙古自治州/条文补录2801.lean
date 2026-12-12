import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_995ca5643240_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_995ca5643240_22 (e : Evidence) :
    review check_995ca5643240_22 e = .met ↔ fulfilled check_995ca5643240_22 e :=
  met_iff check_995ca5643240_22 e
example : tests check_995ca5643240_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十二条（节选）　有关的专门委员会审议法规案，应当听取法规草案起草情况的汇报，
听取职责核对
-/
def check_995ca5643240_32 : Rule := ⟨"有关的专门委员会审议法规案，", .procedure, "听取", "法规草案起草情况的汇报"⟩
theorem rule_995ca5643240_32 (e : Evidence) :
    review check_995ca5643240_32 e = .met ↔ fulfilled check_995ca5643240_32 e :=
  met_iff check_995ca5643240_32 e
example : tests check_995ca5643240_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十八条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_995ca5643240_38 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_995ca5643240_38 (e : Evidence) :
    review check_995ca5643240_38 e = .met ↔ fulfilled check_995ca5643240_38 e :=
  met_iff check_995ca5643240_38 e
example : tests check_995ca5643240_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十条（节选）　预备会议前，各代表团应当组织代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案，
组织职责核对
-/
def check_ff1f610a09ca_10 : Rule := ⟨"预备会议前，各代表团", .coordination, "组织", "代表审议自治州人民代表大会常务委员会提出的主席团和秘书长名单草案"⟩
theorem rule_ff1f610a09ca_10 (e : Evidence) :
    review check_ff1f610a09ca_10 e = .met ↔ fulfilled check_ff1f610a09ca_10 e :=
  met_iff check_ff1f610a09ca_10 e
example : tests check_ff1f610a09ca_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十八条（节选）　博斯腾湖周边县人民政府、焉耆垦区团（镇）应当统筹建设城镇污水管网，
统筹职责核对
-/
def check_a6f8fc744702_18 : Rule := ⟨"博斯腾湖周边县人民政府、焉耆垦区团（镇）", .coordination, "统筹", "建设城镇污水管网"⟩
theorem rule_a6f8fc744702_18 (e : Evidence) :
    review check_a6f8fc744702_18 e = .met ↔ fulfilled check_a6f8fc744702_18 e :=
  met_iff check_a6f8fc744702_18 e
example : tests check_a6f8fc744702_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
