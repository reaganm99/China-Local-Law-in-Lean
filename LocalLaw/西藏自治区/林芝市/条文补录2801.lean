import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十八条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加，
邀请职责核对
-/
def check_bbf407120c28_38 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "市人民代表大会代表参加"⟩
theorem rule_bbf407120c28_38 (e : Evidence) :
    review check_bbf407120c28_38 e = .met ↔ fulfilled check_bbf407120c28_38 e :=
  met_iff check_bbf407120c28_38 e
example : tests check_bbf407120c28_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第七条（节选）　物业服务企业、业主委员会、房屋租赁经营企业等应当协助乡镇人民政府、街道办事处和有关部门做好出租房安全管理工作。
协助职责核对
-/
def check_f4fe4f2bf951_7 : Rule := ⟨"物业服务企业、业主委员会、房屋租赁经营企业等", .assistance, "协助", "乡镇人民政府、街道办事处和有关部门做好出租房安全管理工作"⟩
theorem rule_f4fe4f2bf951_7 (e : Evidence) :
    review check_f4fe4f2bf951_7 e = .met ↔ fulfilled check_f4fe4f2bf951_7 e :=
  met_iff check_f4fe4f2bf951_7 e
example : tests check_f4fe4f2bf951_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十一条（节选）　立法规划和年度立法计划，应当征求自治区人民代表大会常务委员会的意见。
征求职责核对
-/
def check_50e926db5f3d_11 : Rule := ⟨"立法规划和年度立法计划，", .procedure, "征求", "自治区人民代表大会常务委员会的意见"⟩
theorem rule_50e926db5f3d_11 (e : Evidence) :
    review check_50e926db5f3d_11 e = .met ↔ fulfilled check_50e926db5f3d_11 e :=
  met_iff check_50e926db5f3d_11 e
example : tests check_50e926db5f3d_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_50e926db5f3d_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_50e926db5f3d_22 (e : Evidence) :
    review check_50e926db5f3d_22 e = .met ↔ fulfilled check_50e926db5f3d_22 e :=
  met_iff check_50e926db5f3d_22 e
example : tests check_50e926db5f3d_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十九条（节选）　市人民代表大会有关专门委员会审议法规案，应当邀请市人民代表大会法制委员会、其他有关专门委员会参加。
邀请职责核对
-/
def check_50e926db5f3d_39 : Rule := ⟨"市人民代表大会有关专门委员会审议法规案，", .procedure, "邀请", "市人民代表大会法制委员会、其他有关专门委员会参加"⟩
theorem rule_50e926db5f3d_39 (e : Evidence) :
    review check_50e926db5f3d_39 e = .met ↔ fulfilled check_50e926db5f3d_39 e :=
  met_iff check_50e926db5f3d_39 e
example : tests check_50e926db5f3d_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第八条（节选）　市、县（市、区）人民政府应当统筹推进促进民宿发展的基础设施和公共服务设施建设，
统筹推进职责核对
-/
def check_1a0c1522651b_8 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "促进民宿发展的基础设施和公共服务设施建设"⟩
theorem rule_1a0c1522651b_8 (e : Evidence) :
    review check_1a0c1522651b_8 e = .met ↔ fulfilled check_1a0c1522651b_8 e :=
  met_iff check_1a0c1522651b_8 e
example : tests check_1a0c1522651b_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三条（节选）　雅鲁藏布江流域生态保护应当统筹山水林田湖草沙冰一体化保护和系统治理。
统筹职责核对
-/
def check_bca12989c8dc_3 : Rule := ⟨"雅鲁藏布江流域生态保护", .coordination, "统筹", "山水林田湖草沙冰一体化保护和系统治理"⟩
theorem rule_bca12989c8dc_3 (e : Evidence) :
    review check_bca12989c8dc_3 e = .met ↔ fulfilled check_bca12989c8dc_3 e :=
  met_iff check_bca12989c8dc_3 e
example : tests check_bca12989c8dc_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门对雅鲁藏布江干流、支流的漂浮物进行清理打捞。
组织职责核对
-/
def check_bca12989c8dc_37 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .coordination, "组织", "有关部门对雅鲁藏布江干流、支流的漂浮物进行清理打捞"⟩
theorem rule_bca12989c8dc_37 (e : Evidence) :
    review check_bca12989c8dc_37 e = .met ↔ fulfilled check_bca12989c8dc_37 e :=
  met_iff check_bca12989c8dc_37 e
example : tests check_bca12989c8dc_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
