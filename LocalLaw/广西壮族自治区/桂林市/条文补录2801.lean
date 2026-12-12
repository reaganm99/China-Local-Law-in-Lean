import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十条（节选）　市、县级人民政府应当加大喀斯特景观资源综合治理力度，
加强工作力度核对
-/
def check_1b515a7a18f3_20 : Rule := ⟨"市、县级人民政府", .strengthen, "加大", "喀斯特景观资源综合治理力度"⟩
theorem rule_1b515a7a18f3_20 (e : Evidence) :
    review check_1b515a7a18f3_20 e = .met ↔ fulfilled check_1b515a7a18f3_20 e :=
  met_iff check_1b515a7a18f3_20 e
example : tests check_1b515a7a18f3_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fdd75db03942_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fdd75db03942_23 (e : Evidence) :
    review check_fdd75db03942_23 e = .met ↔ fulfilled check_fdd75db03942_23 e :=
  met_iff check_fdd75db03942_23 e
example : tests check_fdd75db03942_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_fdd75db03942_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_fdd75db03942_35 (e : Evidence) :
    review check_fdd75db03942_35 e = .met ↔ fulfilled check_fdd75db03942_35 e :=
  met_iff check_fdd75db03942_35 e
example : tests check_fdd75db03942_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十一条（节选）　有关政务服务部门应当加强协同联动，
加强工作力度核对
-/
def check_52a04dfa5f88_21 : Rule := ⟨"有关政务服务部门", .strengthen, "加强", "协同联动"⟩
theorem rule_52a04dfa5f88_21 (e : Evidence) :
    review check_52a04dfa5f88_21 e = .met ↔ fulfilled check_52a04dfa5f88_21 e :=
  met_iff check_52a04dfa5f88_21 e
example : tests check_52a04dfa5f88_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
