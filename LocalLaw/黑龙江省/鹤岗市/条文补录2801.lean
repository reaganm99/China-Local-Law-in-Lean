import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b2cfa1cf6481_34 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b2cfa1cf6481_34 (e : Evidence) :
    review check_b2cfa1cf6481_34 e = .met ↔ fulfilled check_b2cfa1cf6481_34 e :=
  met_iff check_b2cfa1cf6481_34 e
example : tests check_b2cfa1cf6481_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b2cfa1cf6481_48 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b2cfa1cf6481_48 (e : Evidence) :
    review check_b2cfa1cf6481_48 e = .met ↔ fulfilled check_b2cfa1cf6481_48 e :=
  met_iff check_b2cfa1cf6481_48 e
example : tests check_b2cfa1cf6481_48 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十六条（节选）　市、县城乡规划主管部门应当会同有关部门依据城市总体规划、县人民政府所在地镇总体规划的要求，
会同职责核对
-/
def check_f83da281729f_16 : Rule := ⟨"市、县城乡规划主管部门", .coordination, "会同有关部门", "依据城市总体规划、县人民政府所在地镇总体规划的要求"⟩
theorem rule_f83da281729f_16 (e : Evidence) :
    review check_f83da281729f_16 e = .met ↔ fulfilled check_f83da281729f_16 e :=
  met_iff check_f83da281729f_16 e
example : tests check_f83da281729f_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第四条（节选）　市、县人民政府应当鼓励多元化投资城市供热基础设施建设，
鼓励职责核对
-/
def check_1231b0edbeaa_4 : Rule := ⟨"市、县人民政府", .promotion, "鼓励", "多元化投资城市供热基础设施建设"⟩
theorem rule_1231b0edbeaa_4 (e : Evidence) :
    review check_1231b0edbeaa_4 e = .met ↔ fulfilled check_1231b0edbeaa_4 e :=
  met_iff check_1231b0edbeaa_4 e
example : tests check_1231b0edbeaa_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
