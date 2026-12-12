import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2653133ec44d_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2653133ec44d_22 (e : Evidence) :
    review check_2653133ec44d_22 e = .met ↔ fulfilled check_2653133ec44d_22 e :=
  met_iff check_2653133ec44d_22 e
example : tests check_2653133ec44d_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十条（节选）　市、县（区）人民政府及有关部门、精神文明建设工作指导机构应当组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等文明创建活动。
组织开展职责核对
-/
def check_cbbd90c03a4a_30 : Rule := ⟨"市、县（区）人民政府及有关部门、精神文明建设工作指导机构", .combined, "组织开展", "文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等文明创建活动"⟩
theorem rule_cbbd90c03a4a_30 (e : Evidence) :
    review check_cbbd90c03a4a_30 e = .met ↔ fulfilled check_cbbd90c03a4a_30 e :=
  met_iff check_cbbd90c03a4a_30 e
example : tests check_cbbd90c03a4a_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十四条（节选）　市、县（区）人民政府及有关部门在制定公共政策和重大改革措施时，应当加强道德风险和效果评估，
加强工作力度核对
-/
def check_cbbd90c03a4a_34 : Rule := ⟨"市、县（区）人民政府及有关部门在制定公共政策和重大改革措施时，", .strengthen, "加强", "道德风险和效果评估"⟩
theorem rule_cbbd90c03a4a_34 (e : Evidence) :
    review check_cbbd90c03a4a_34 e = .met ↔ fulfilled check_cbbd90c03a4a_34 e :=
  met_iff check_cbbd90c03a4a_34 e
example : tests check_cbbd90c03a4a_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第二十二条（节选）　市、县（区）人民政府应当统筹协调流域城乡污水集中处理设施和配套管网的规划和建设，
统筹协调职责核对
-/
def check_e0ba4add2a02_22 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹协调", "流域城乡污水集中处理设施和配套管网的规划和建设"⟩
theorem rule_e0ba4add2a02_22 (e : Evidence) :
    review check_e0ba4add2a02_22 e = .met ↔ fulfilled check_e0ba4add2a02_22 e :=
  met_iff check_e0ba4add2a02_22 e
example : tests check_e0ba4add2a02_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第六条（节选）　湄洲岛管委会应当加强湄洲岛保护管理的宣传教育，
加强工作力度核对
-/
def check_684a47b083b5_6 : Rule := ⟨"湄洲岛管委会", .strengthen, "加强", "湄洲岛保护管理的宣传教育"⟩
theorem rule_684a47b083b5_6 (e : Evidence) :
    review check_684a47b083b5_6 e = .met ↔ fulfilled check_684a47b083b5_6 e :=
  met_iff check_684a47b083b5_6 e
example : tests check_684a47b083b5_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二十五条（节选）　湄洲岛管委会应当加强岛内旅游经营者和从业人员的管理，
加强工作力度核对
-/
def check_684a47b083b5_25 : Rule := ⟨"湄洲岛管委会", .strengthen, "加强", "岛内旅游经营者和从业人员的管理"⟩
theorem rule_684a47b083b5_25 (e : Evidence) :
    review check_684a47b083b5_25 e = .met ↔ fulfilled check_684a47b083b5_25 e :=
  met_iff check_684a47b083b5_25 e
example : tests check_684a47b083b5_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
