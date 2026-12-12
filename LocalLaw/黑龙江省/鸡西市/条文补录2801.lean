import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e95efa563557_26 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e95efa563557_26 (e : Evidence) :
    review check_e95efa563557_26 e = .met ↔ fulfilled check_e95efa563557_26 e :=
  met_iff check_e95efa563557_26 e
example : tests check_e95efa563557_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e95efa563557_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e95efa563557_43 (e : Evidence) :
    review check_e95efa563557_43 e = .met ↔ fulfilled check_e95efa563557_43 e :=
  met_iff check_e95efa563557_43 e
example : tests check_e95efa563557_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第六条（节选）　城市二次供水的新建和改造应当统筹考虑城市公共供水管网区域集中调蓄调压布局，
统筹职责核对
-/
def check_8bd34c755d81_6 : Rule := ⟨"城市二次供水的新建和改造", .coordination, "统筹", "考虑城市公共供水管网区域集中调蓄调压布局"⟩
theorem rule_8bd34c755d81_6 (e : Evidence) :
    review check_8bd34c755d81_6 e = .met ↔ fulfilled check_8bd34c755d81_6 e :=
  met_iff check_8bd34c755d81_6 e
example : tests check_8bd34c755d81_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
