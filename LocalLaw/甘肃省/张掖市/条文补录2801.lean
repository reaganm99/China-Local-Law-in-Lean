import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第十条（节选）　开展村庄设计应当统筹考虑基础设施布局、公共空间节点、建筑布点和景观风貌，
统筹职责核对
-/
def check_93011bd100b7_10 : Rule := ⟨"开展村庄设计", .coordination, "统筹", "考虑基础设施布局、公共空间节点、建筑布点和景观风貌"⟩
theorem rule_93011bd100b7_10 (e : Evidence) :
    review check_93011bd100b7_10 e = .met ↔ fulfilled check_93011bd100b7_10 e :=
  met_iff check_93011bd100b7_10 e
example : tests check_93011bd100b7_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第四十三条（节选）　市、县（区）人民政府应当鼓励金融机构依法将更多资源配置到现代特色农业产业、农村基础设施建设、农村人居环境整治、新型农业经营主体发展等乡村发展的重点领域和薄弱环节，
鼓励职责核对
-/
def check_93011bd100b7_43 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "金融机构依法将更多资源配置到现代特色农业产业、农村基础设施建设、农村人居环境整治、新型农业经营主体发展等乡村发展的重点领域和薄弱环节"⟩
theorem rule_93011bd100b7_43 (e : Evidence) :
    review check_93011bd100b7_43 e = .met ↔ fulfilled check_93011bd100b7_43 e :=
  met_iff check_93011bd100b7_43 e
example : tests check_93011bd100b7_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十一条（节选）　市、县（区）人民政府应当统筹配置地表水、地下水、非常规水，
统筹职责核对
-/
def check_1df3539796b1_11 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "配置地表水、地下水、非常规水"⟩
theorem rule_1df3539796b1_11 (e : Evidence) :
    review check_1df3539796b1_11 e = .met ↔ fulfilled check_1df3539796b1_11 e :=
  met_iff check_1df3539796b1_11 e
example : tests check_1df3539796b1_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第六条（节选）　市、县区人民政府应当推进智慧城市道路交通管理体系建设，
推进职责核对
-/
def check_36941edfa4e5_6 : Rule := ⟨"市、县区人民政府", .promotion, "推进", "智慧城市道路交通管理体系建设"⟩
theorem rule_36941edfa4e5_6 (e : Evidence) :
    review check_36941edfa4e5_6 e = .met ↔ fulfilled check_36941edfa4e5_6 e :=
  met_iff check_36941edfa4e5_6 e
example : tests check_36941edfa4e5_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门、企业事业单位、乡（镇）人民政府、街道办事处、学校和新闻媒体，应当加强法律、法规宣传教育，
加强工作力度核对
-/
def check_6f8457095d3f_7 : Rule := ⟨"市、县（区）人民政府及其有关部门、企业事业单位、乡（镇）人民政府、街道办事处、学校和新闻媒体，", .strengthen, "加强", "法律、法规宣传教育"⟩
theorem rule_6f8457095d3f_7 (e : Evidence) :
    review check_6f8457095d3f_7 e = .met ↔ fulfilled check_6f8457095d3f_7 e :=
  met_iff check_6f8457095d3f_7 e
example : tests check_6f8457095d3f_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十四条（节选）　市、县（区）农业农村、畜牧兽医主管部门应当强化家庭农（牧）场、农民专业合作社、制种企业等涉农经营主体信用监管，
加强工作力度核对
-/
def check_409d5a319aa2_14 : Rule := ⟨"市、县（区）农业农村、畜牧兽医主管部门", .strengthen, "强化", "家庭农（牧）场、农民专业合作社、制种企业等涉农经营主体信用监管"⟩
theorem rule_409d5a319aa2_14 (e : Evidence) :
    review check_409d5a319aa2_14 e = .met ↔ fulfilled check_409d5a319aa2_14 e :=
  met_iff check_409d5a319aa2_14 e
example : tests check_409d5a319aa2_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十九条（节选）　广播、电视、报刊、网站、新媒体等平台应当加强社会信用舆论监督，
加强工作力度核对
-/
def check_409d5a319aa2_29 : Rule := ⟨"广播、电视、报刊、网站、新媒体等平台", .strengthen, "加强", "社会信用舆论监督"⟩
theorem rule_409d5a319aa2_29 (e : Evidence) :
    review check_409d5a319aa2_29 e = .met ↔ fulfilled check_409d5a319aa2_29 e :=
  met_iff check_409d5a319aa2_29 e
example : tests check_409d5a319aa2_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十二条（节选）　编制公共信用信息补充目录，应当征求相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众的意见。
征求职责核对
-/
def check_409d5a319aa2_32 : Rule := ⟨"编制公共信用信息补充目录，", .procedure, "征求", "相关市场主体、行业协会、商会、法律服务机构、专家学者和社会公众的意见"⟩
theorem rule_409d5a319aa2_32 (e : Evidence) :
    review check_409d5a319aa2_32 e = .met ↔ fulfilled check_409d5a319aa2_32 e :=
  met_iff check_409d5a319aa2_32 e
example : tests check_409d5a319aa2_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0c81645cd16c_24 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0c81645cd16c_24 (e : Evidence) :
    review check_0c81645cd16c_24 e = .met ↔ fulfilled check_0c81645cd16c_24 e :=
  met_iff check_0c81645cd16c_24 e
example : tests check_0c81645cd16c_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0c81645cd16c_37 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0c81645cd16c_37 (e : Evidence) :
    review check_0c81645cd16c_37 e = .met ↔ fulfilled check_0c81645cd16c_37 e :=
  met_iff check_0c81645cd16c_37 e
example : tests check_0c81645cd16c_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
