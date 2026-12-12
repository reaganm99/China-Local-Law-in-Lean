import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关专门委员会和常务委员会有关工作机构应当听取人民代表大会代表和有关方面的意见。
听取职责核对
-/
def check_d5f91d80b5c7_32 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会、有关专门委员会和常务委员会有关工作机构", .procedure, "听取", "人民代表大会代表和有关方面的意见"⟩
theorem rule_d5f91d80b5c7_32 (e : Evidence) :
    review check_d5f91d80b5c7_32 e = .met ↔ fulfilled check_d5f91d80b5c7_32 e :=
  met_iff check_d5f91d80b5c7_32 e
example : tests check_d5f91d80b5c7_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十四条（节选）　县（市、区）人民政府古树名木主管部门应当加强古树名木资源的日常监测，
加强工作力度核对
-/
def check_b1187f136563_14 : Rule := ⟨"县（市、区）人民政府古树名木主管部门", .strengthen, "加强", "古树名木资源的日常监测"⟩
theorem rule_b1187f136563_14 (e : Evidence) :
    review check_b1187f136563_14 e = .met ↔ fulfilled check_b1187f136563_14 e :=
  met_iff check_b1187f136563_14 e
example : tests check_b1187f136563_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第二十一条（节选）　市、县（市、区）人民政府环境保护主管部门应当会同有关部门负责本行业内从事施工作业的非道路移动机械排气污染防治的监督管理。
会同职责核对
-/
def check_5b4100ec8d2b_21 : Rule := ⟨"市、县（市、区）人民政府环境保护主管部门", .coordination, "会同有关部门", "负责本行业内从事施工作业的非道路移动机械排气污染防治的监督管理"⟩
theorem rule_5b4100ec8d2b_21 (e : Evidence) :
    review check_5b4100ec8d2b_21 e = .met ↔ fulfilled check_5b4100ec8d2b_21 e :=
  met_iff check_5b4100ec8d2b_21 e
example : tests check_5b4100ec8d2b_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第二十条（节选）　市、县（市、区）人民政府应当统筹安排建设城镇污水集中处理设施及配套管网和再生水利用设施，
统筹职责核对
-/
def check_f9920f949fbf_20 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排建设城镇污水集中处理设施及配套管网和再生水利用设施"⟩
theorem rule_f9920f949fbf_20 (e : Evidence) :
    review check_f9920f949fbf_20 e = .met ↔ fulfilled check_f9920f949fbf_20 e :=
  met_iff check_f9920f949fbf_20 e
example : tests check_f9920f949fbf_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十条（节选）　市、县(市、区)人民政府应当组织开展河道保护的宣传教育。
组织开展职责核对
-/
def check_18b4a453138b_10 : Rule := ⟨"市、县(市、区)人民政府", .combined, "组织开展", "河道保护的宣传教育"⟩
theorem rule_18b4a453138b_10 (e : Evidence) :
    review check_18b4a453138b_10 e = .met ↔ fulfilled check_18b4a453138b_10 e :=
  met_iff check_18b4a453138b_10 e
example : tests check_18b4a453138b_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十一条（节选）　市、县（市、区）文化主管部门应当会同相关部门定期开展非物质文化遗产调查，
会同职责核对
-/
def check_ee9e0fdf7f8b_11 : Rule := ⟨"市、县（市、区）文化主管部门", .coordination, "会同", "相关部门定期开展非物质文化遗产调查"⟩
theorem rule_ee9e0fdf7f8b_11 (e : Evidence) :
    review check_ee9e0fdf7f8b_11 e = .met ↔ fulfilled check_ee9e0fdf7f8b_11 e :=
  met_iff check_ee9e0fdf7f8b_11 e
example : tests check_ee9e0fdf7f8b_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
