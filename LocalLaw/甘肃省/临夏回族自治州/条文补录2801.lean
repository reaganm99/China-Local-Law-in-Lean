import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_33bf3bc0a0e0_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_33bf3bc0a0e0_25 (e : Evidence) :
    review check_33bf3bc0a0e0_25 e = .met ↔ fulfilled check_33bf3bc0a0e0_25 e :=
  met_iff check_33bf3bc0a0e0_25 e
example : tests check_33bf3bc0a0e0_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十条（节选）　废止法规案，应当听取各方面意见，
听取职责核对
-/
def check_33bf3bc0a0e0_30 : Rule := ⟨"废止法规案，", .procedure, "听取", "各方面意见"⟩
theorem rule_33bf3bc0a0e0_30 (e : Evidence) :
    review check_33bf3bc0a0e0_30 e = .met ↔ fulfilled check_33bf3bc0a0e0_30 e :=
  met_iff check_33bf3bc0a0e0_30 e
example : tests check_33bf3bc0a0e0_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十一条（节选）　代表团审议时，相关工作委员会应当派人听取意见，
派员职责核对
-/
def check_33bf3bc0a0e0_31 : Rule := ⟨"代表团审议时，相关工作委员会", .delegation, "派人", "听取意见"⟩
theorem rule_33bf3bc0a0e0_31 (e : Evidence) :
    review check_33bf3bc0a0e0_31 e = .met ↔ fulfilled check_33bf3bc0a0e0_31 e :=
  met_iff check_33bf3bc0a0e0_31 e
example : tests check_33bf3bc0a0e0_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
