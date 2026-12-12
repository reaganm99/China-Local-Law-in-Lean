import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第六条（节选）　鹰潭市、贵溪市人民政府及其有关部门，江西阳际峰保护区管理机构（以下简称保护区管理机构）应当加强江西阳际峰保护区保护的宣传教育工作，
加强工作力度核对
-/
def check_af16bb8c4a13_6 : Rule := ⟨"鹰潭市、贵溪市人民政府及其有关部门，江西阳际峰保护区管理机构（以下简称保护区管理机构）", .strengthen, "加强", "江西阳际峰保护区保护的宣传教育工作"⟩
theorem rule_af16bb8c4a13_6 (e : Evidence) :
    review check_af16bb8c4a13_6 e = .met ↔ fulfilled check_af16bb8c4a13_6 e :=
  met_iff check_af16bb8c4a13_6 e
example : tests check_af16bb8c4a13_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十九条（节选）　市、区（市）人民政府（管委会）应当加强城镇、工业集聚区的雨污分流管网、污水集中处理等配套设施的规划、建设，
加强工作力度核对
-/
def check_b61346a612a5_19 : Rule := ⟨"市、区（市）人民政府（管委会）", .strengthen, "加强", "城镇、工业集聚区的雨污分流管网、污水集中处理等配套设施的规划、建设"⟩
theorem rule_b61346a612a5_19 (e : Evidence) :
    review check_b61346a612a5_19 e = .met ↔ fulfilled check_b61346a612a5_19 e :=
  met_iff check_b61346a612a5_19 e
example : tests check_b61346a612a5_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_ac889c8e4b5b_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_ac889c8e4b5b_23 (e : Evidence) :
    review check_ac889c8e4b5b_23 e = .met ↔ fulfilled check_ac889c8e4b5b_23 e :=
  met_iff check_ac889c8e4b5b_23 e
example : tests check_ac889c8e4b5b_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十五条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ac889c8e4b5b_35 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ac889c8e4b5b_35 (e : Evidence) :
    review check_ac889c8e4b5b_35 e = .met ↔ fulfilled check_ac889c8e4b5b_35 e :=
  met_iff check_ac889c8e4b5b_35 e
example : tests check_ac889c8e4b5b_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
