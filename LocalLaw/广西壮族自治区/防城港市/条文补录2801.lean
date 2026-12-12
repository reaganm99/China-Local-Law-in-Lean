import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第八条（节选）　市、县（市）人民政府应当推进智能化城市公共交通体系建设，
推进职责核对
-/
def check_3ef4a50c3a1c_8 : Rule := ⟨"市、县（市）人民政府", .promotion, "推进", "智能化城市公共交通体系建设"⟩
theorem rule_3ef4a50c3a1c_8 (e : Evidence) :
    review check_3ef4a50c3a1c_8 e = .met ↔ fulfilled check_3ef4a50c3a1c_8 e :=
  met_iff check_3ef4a50c3a1c_8 e
example : tests check_3ef4a50c3a1c_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第三十条（节选）　住房城乡建设主管部门、乡镇人民政府、街道办事处应当指导无物业服务小区依法成立业主委员会履行停车管理服务职责，
指导职责核对
-/
def check_834900aadf97_30 : Rule := ⟨"住房城乡建设主管部门、乡镇人民政府、街道办事处", .assistance, "指导", "无物业服务小区依法成立业主委员会履行停车管理服务职责"⟩
theorem rule_834900aadf97_30 (e : Evidence) :
    review check_834900aadf97_30 e = .met ↔ fulfilled check_834900aadf97_30 e :=
  met_iff check_834900aadf97_30 e
example : tests check_834900aadf97_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第四条（节选）　市、区（市）人民政府应当统筹城乡污水集中处理设施以及污水配套管网建设，
统筹职责核对
-/
def check_0afc9aad1b2a_4 : Rule := ⟨"市、区（市）人民政府", .coordination, "统筹", "城乡污水集中处理设施以及污水配套管网建设"⟩
theorem rule_0afc9aad1b2a_4 (e : Evidence) :
    review check_0afc9aad1b2a_4 e = .met ↔ fulfilled check_0afc9aad1b2a_4 e :=
  met_iff check_0afc9aad1b2a_4 e
example : tests check_0afc9aad1b2a_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十五条（节选）　市、区（市）人民政府应当督促行使海岸带监督管理职责的部门建立健全海岸带保护日常巡查、定期检查和专项检查制度，
督促职责核对
-/
def check_dde4cba85065_25 : Rule := ⟨"市、区（市）人民政府", .procedure, "督促", "行使海岸带监督管理职责的部门建立健全海岸带保护日常巡查、定期检查和专项检查制度"⟩
theorem rule_dde4cba85065_25 (e : Evidence) :
    review check_dde4cba85065_25 e = .met ↔ fulfilled check_dde4cba85065_25 e :=
  met_iff check_dde4cba85065_25 e
example : tests check_dde4cba85065_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十条（节选）　对列入立法计划的立法项目，有关的专门委员会、常务委员会有关工作机构应当组织做好立法调研活动。
组织职责核对
-/
def check_738e59bdae18_20 : Rule := ⟨"对列入立法计划的立法项目，有关的专门委员会、常务委员会有关工作机构", .coordination, "组织", "做好立法调研活动"⟩
theorem rule_738e59bdae18_20 (e : Evidence) :
    review check_738e59bdae18_20 e = .met ↔ fulfilled check_738e59bdae18_20 e :=
  met_iff check_738e59bdae18_20 e
example : tests check_738e59bdae18_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_738e59bdae18_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_738e59bdae18_25 (e : Evidence) :
    review check_738e59bdae18_25 e = .met ↔ fulfilled check_738e59bdae18_25 e :=
  met_iff check_738e59bdae18_25 e
example : tests check_738e59bdae18_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十二条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_738e59bdae18_42 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_738e59bdae18_42 (e : Evidence) :
    review check_738e59bdae18_42 e = .met ↔ fulfilled check_738e59bdae18_42 e :=
  met_iff check_738e59bdae18_42 e
example : tests check_738e59bdae18_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
