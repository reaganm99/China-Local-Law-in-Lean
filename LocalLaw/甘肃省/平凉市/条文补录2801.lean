import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强规范养犬宣传教育，
加强工作力度核对
-/
def check_30107d6f4044_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "规范养犬宣传教育"⟩
theorem rule_30107d6f4044_7 (e : Evidence) :
    review check_30107d6f4044_7 e = .met ↔ fulfilled check_30107d6f4044_7 e :=
  met_iff check_30107d6f4044_7 e
example : tests check_30107d6f4044_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当支持古树名木保护研究，
支持职责核对
-/
def check_a498fa4a2b5b_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "古树名木保护研究"⟩
theorem rule_a498fa4a2b5b_9 (e : Evidence) :
    review check_a498fa4a2b5b_9 e = .met ↔ fulfilled check_a498fa4a2b5b_9 e :=
  met_iff check_a498fa4a2b5b_9 e
example : tests check_a498fa4a2b5b_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3b295c1678ae_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3b295c1678ae_14 (e : Evidence) :
    review check_3b295c1678ae_14 e = .met ↔ fulfilled check_3b295c1678ae_14 e :=
  met_iff check_3b295c1678ae_14 e
example : tests check_3b295c1678ae_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十六条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3b295c1678ae_26 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3b295c1678ae_26 (e : Evidence) :
    review check_3b295c1678ae_26 e = .met ↔ fulfilled check_3b295c1678ae_26 e :=
  met_iff check_3b295c1678ae_26 e
example : tests check_3b295c1678ae_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十八条（节选）　法制委员会审议法规案时，应当邀请有关的专门委员会的成员列席会议，
邀请职责核对
-/
def check_3b295c1678ae_28 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关的专门委员会的成员列席会议"⟩
theorem rule_3b295c1678ae_28 (e : Evidence) :
    review check_3b295c1678ae_28 e = .met ↔ fulfilled check_3b295c1678ae_28 e :=
  met_iff check_3b295c1678ae_28 e
example : tests check_3b295c1678ae_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
