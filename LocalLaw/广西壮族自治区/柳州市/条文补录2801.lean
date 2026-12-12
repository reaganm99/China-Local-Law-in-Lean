import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第十六条（节选）　农贸市场实行星级管理制度，市场监督管理部门应当会同商务主管部门、城市管理综合执法部门等有关部门制定星级农贸市场创建标准和考核评估奖励制度，
会同职责核对
-/
def check_6182c57cd7c0_16 : Rule := ⟨"农贸市场实行星级管理制度，市场监督管理部门", .coordination, "会同", "商务主管部门、城市管理综合执法部门等有关部门制定星级农贸市场创建标准和考核评估奖励制度"⟩
theorem rule_6182c57cd7c0_16 (e : Evidence) :
    review check_6182c57cd7c0_16 e = .met ↔ fulfilled check_6182c57cd7c0_16 e :=
  met_iff check_6182c57cd7c0_16 e
example : tests check_6182c57cd7c0_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_625dff11d637_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_625dff11d637_22 (e : Evidence) :
    review check_625dff11d637_22 e = .met ↔ fulfilled check_625dff11d637_22 e :=
  met_iff check_625dff11d637_22 e
example : tests check_625dff11d637_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_625dff11d637_37 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_625dff11d637_37 (e : Evidence) :
    review check_625dff11d637_37 e = .met ↔ fulfilled check_625dff11d637_37 e :=
  met_iff check_625dff11d637_37 e
example : tests check_625dff11d637_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
