import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第二十三条（节选）　右江区、凌云县人民政府应当鼓励和支持水库水质保护范围内的村屯建设净化沼气池、人工湿地等设施，
鼓励支持职责核对
-/
def check_1f6e60c8bd0c_23 : Rule := ⟨"右江区、凌云县人民政府", .combined, "鼓励和支持", "水库水质保护范围内的村屯建设净化沼气池、人工湿地等设施"⟩
theorem rule_1f6e60c8bd0c_23 (e : Evidence) :
    review check_1f6e60c8bd0c_23 e = .met ↔ fulfilled check_1f6e60c8bd0c_23 e :=
  met_iff check_1f6e60c8bd0c_23 e
example : tests check_1f6e60c8bd0c_23 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第三十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a34a827487c2_30 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a34a827487c2_30 (e : Evidence) :
    review check_a34a827487c2_30 e = .met ↔ fulfilled check_a34a827487c2_30 e :=
  met_iff check_a34a827487c2_30 e
example : tests check_a34a827487c2_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十四条（节选）　常务委员会会议分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a34a827487c2_44 : Rule := ⟨"常务委员会会议分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a34a827487c2_44 (e : Evidence) :
    review check_a34a827487c2_44 e = .met ↔ fulfilled check_a34a827487c2_44 e :=
  met_iff check_a34a827487c2_44 e
example : tests check_a34a827487c2_44 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第八十条（节选）　有关的专门委员会和常务委员会办事机构、工作机构应当加强立法宣传工作，
加强工作力度核对
-/
def check_a34a827487c2_80 : Rule := ⟨"有关的专门委员会和常务委员会办事机构、工作机构", .strengthen, "加强", "立法宣传工作"⟩
theorem rule_a34a827487c2_80 (e : Evidence) :
    review check_a34a827487c2_80 e = .met ↔ fulfilled check_a34a827487c2_80 e :=
  met_iff check_a34a827487c2_80 e
example : tests check_a34a827487c2_80 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强非物质文化遗产保护队伍建设，
加强工作力度核对
-/
def check_7c6bd195432b_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "非物质文化遗产保护队伍建设"⟩
theorem rule_7c6bd195432b_28 (e : Evidence) :
    review check_7c6bd195432b_28 e = .met ↔ fulfilled check_7c6bd195432b_28 e :=
  met_iff check_7c6bd195432b_28 e
example : tests check_7c6bd195432b_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
