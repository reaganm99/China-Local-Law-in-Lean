import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第二十一条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa1053320658_21 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa1053320658_21 (e : Evidence) :
    review check_fa1053320658_21 e = .met ↔ fulfilled check_fa1053320658_21 e :=
  met_iff check_fa1053320658_21 e
example : tests check_fa1053320658_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十一条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa1053320658_31 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa1053320658_31 (e : Evidence) :
    review check_fa1053320658_31 e = .met ↔ fulfilled check_fa1053320658_31 e :=
  met_iff check_fa1053320658_31 e
example : tests check_fa1053320658_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十条（节选）　市、县级人民政府应当鼓励和支持有关单位依法举办家庭教育行业会议，
鼓励支持职责核对
-/
def check_bae0cf870a55_30 : Rule := ⟨"市、县级人民政府", .combined, "鼓励和支持", "有关单位依法举办家庭教育行业会议"⟩
theorem rule_bae0cf870a55_30 (e : Evidence) :
    review check_bae0cf870a55_30 e = .met ↔ fulfilled check_bae0cf870a55_30 e :=
  met_iff check_bae0cf870a55_30 e
example : tests check_bae0cf870a55_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十七条（节选）　政务服务中心应当加强无障碍环境建设和改造，
加强工作力度核对
-/
def check_f181d0377f91_37 : Rule := ⟨"政务服务中心", .strengthen, "加强", "无障碍环境建设和改造"⟩
theorem rule_f181d0377f91_37 (e : Evidence) :
    review check_f181d0377f91_37 e = .met ↔ fulfilled check_f181d0377f91_37 e :=
  met_iff check_f181d0377f91_37 e
example : tests check_f181d0377f91_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
