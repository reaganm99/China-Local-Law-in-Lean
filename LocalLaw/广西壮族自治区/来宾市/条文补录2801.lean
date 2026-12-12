import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十九条（节选）　市、北之江流域县（区）人民政府应当统筹安排饮用水水源工程建设，
统筹职责核对
-/
def check_657404751534_39 : Rule := ⟨"市、北之江流域县（区）人民政府", .coordination, "统筹", "安排饮用水水源工程建设"⟩
theorem rule_657404751534_39 (e : Evidence) :
    review check_657404751534_39 e = .met ↔ fulfilled check_657404751534_39 e :=
  met_iff check_657404751534_39 e
example : tests check_657404751534_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7e25c278474b_29 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7e25c278474b_29 (e : Evidence) :
    review check_7e25c278474b_29 e = .met ↔ fulfilled check_7e25c278474b_29 e :=
  met_iff check_7e25c278474b_29 e
example : tests check_7e25c278474b_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十一条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_7e25c278474b_41 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7e25c278474b_41 (e : Evidence) :
    review check_7e25c278474b_41 e = .met ↔ fulfilled check_7e25c278474b_41 e :=
  met_iff check_7e25c278474b_41 e
example : tests check_7e25c278474b_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
