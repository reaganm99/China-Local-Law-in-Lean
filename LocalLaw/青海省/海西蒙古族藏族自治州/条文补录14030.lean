import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十条（节选）　井具、照明等市政设施的产权单位应当加强对其设施的日常巡查，
加强工作力度核对
-/
def check_0a398d4df8c8_20 : Rule := ⟨"井具、照明等市政设施的产权单位", .strengthen, "加强", "对其设施的日常巡查"⟩
theorem rule_0a398d4df8c8_20 (e : Evidence) :
    review check_0a398d4df8c8_20 e = .met ↔ fulfilled check_0a398d4df8c8_20 e :=
  met_iff check_0a398d4df8c8_20 e
example : tests check_0a398d4df8c8_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十六条（节选）　城镇管理主管部门应当加强执法队伍建设，
加强工作力度核对
-/
def check_0a398d4df8c8_56 : Rule := ⟨"城镇管理主管部门", .strengthen, "加强", "执法队伍建设"⟩
theorem rule_0a398d4df8c8_56 (e : Evidence) :
    review check_0a398d4df8c8_56 e = .met ↔ fulfilled check_0a398d4df8c8_56 e :=
  met_iff check_0a398d4df8c8_56 e
example : tests check_0a398d4df8c8_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
