import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff67299ea24b_36 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff67299ea24b_36 (e : Evidence) :
    review check_ff67299ea24b_36 e = .met ↔ fulfilled check_ff67299ea24b_36 e :=
  met_iff check_ff67299ea24b_36 e
example : tests check_ff67299ea24b_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十七条（节选）　教育主管部门和教育机构应当推进文明校园建设，
推进职责核对
-/
def check_44829883b391_47 : Rule := ⟨"教育主管部门和教育机构", .promotion, "推进", "文明校园建设"⟩
theorem rule_44829883b391_47 (e : Evidence) :
    review check_44829883b391_47 e = .met ↔ fulfilled check_44829883b391_47 e :=
  met_iff check_44829883b391_47 e
example : tests check_44829883b391_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十条（节选）　快递、外卖等行业应当加强对从业人员的交通规则教育，
加强工作力度核对
-/
def check_44829883b391_50 : Rule := ⟨"快递、外卖等行业", .strengthen, "加强", "对从业人员的交通规则教育"⟩
theorem rule_44829883b391_50 (e : Evidence) :
    review check_44829883b391_50 e = .met ↔ fulfilled check_44829883b391_50 e :=
  met_iff check_44829883b391_50 e
example : tests check_44829883b391_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
