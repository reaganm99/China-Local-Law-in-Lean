import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第七条（节选）　市、有关县（市、区）文化和旅游主管部门应当鼓励和支持公民、法人和其他组织依法设立吕剧行业协会，
鼓励支持职责核对
-/
def check_a942eebba908_7 : Rule := ⟨"市、有关县（市、区）文化和旅游主管部门", .combined, "鼓励和支持", "公民、法人和其他组织依法设立吕剧行业协会"⟩
theorem rule_a942eebba908_7 (e : Evidence) :
    review check_a942eebba908_7 e = .met ↔ fulfilled check_a942eebba908_7 e :=
  met_iff check_a942eebba908_7 e
example : tests check_a942eebba908_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十三条（节选）　市、有关县（市、区）人民政府农业农村主管部门应当会同科技、市场监管、气象等部门、单位开展冬枣品质科学研究，
会同职责核对
-/
def check_e613b7ffa3e3_13 : Rule := ⟨"市、有关县（市、区）人民政府农业农村主管部门", .coordination, "会同", "科技、市场监管、气象等部门、单位开展冬枣品质科学研究"⟩
theorem rule_e613b7ffa3e3_13 (e : Evidence) :
    review check_e613b7ffa3e3_13 e = .met ↔ fulfilled check_e613b7ffa3e3_13 e :=
  met_iff check_e613b7ffa3e3_13 e
example : tests check_e613b7ffa3e3_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_de3dc0281809_45 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_de3dc0281809_45 (e : Evidence) :
    review check_de3dc0281809_45 e = .met ↔ fulfilled check_de3dc0281809_45 e :=
  met_iff check_de3dc0281809_45 e
example : tests check_de3dc0281809_45 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十五条（节选）　制定城乡规划，应当加强对城市水系和特色景观环境的整体控制。
加强工作力度核对
-/
def check_0c9ba6bfcf7f_15 : Rule := ⟨"制定城乡规划，", .strengthen, "加强", "对城市水系和特色景观环境的整体控制"⟩
theorem rule_0c9ba6bfcf7f_15 (e : Evidence) :
    review check_0c9ba6bfcf7f_15 e = .met ↔ fulfilled check_0c9ba6bfcf7f_15 e :=
  met_iff check_0c9ba6bfcf7f_15 e
example : tests check_0c9ba6bfcf7f_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十四条（节选）　确需改变、提升的，绿化改造方案应当组织专家进行论证，
组织职责核对
-/
def check_6b1adc7dcc75_24 : Rule := ⟨"确需改变、提升的，绿化改造方案", .coordination, "组织", "专家进行论证"⟩
theorem rule_6b1adc7dcc75_24 (e : Evidence) :
    review check_6b1adc7dcc75_24 e = .met ↔ fulfilled check_6b1adc7dcc75_24 e :=
  met_iff check_6b1adc7dcc75_24 e
example : tests check_6b1adc7dcc75_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第五条（节选）　市、县（区）人民政府应当加强对海岸带生态保护与利用管理工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_f21cdff5701b_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对海岸带生态保护与利用管理工作的组织领导和统筹协调"⟩
theorem rule_f21cdff5701b_5 (e : Evidence) :
    review check_f21cdff5701b_5 e = .met ↔ fulfilled check_f21cdff5701b_5 e :=
  met_iff check_f21cdff5701b_5 e
example : tests check_f21cdff5701b_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第七条（节选）　市、沿海县（区）人民政府应当支持企业、科研机构开展渔业本土种质资源研究、开发、利用，
支持职责核对
-/
def check_32e6baa2528e_7 : Rule := ⟨"市、沿海县（区）人民政府", .assistance, "支持", "企业、科研机构开展渔业本土种质资源研究、开发、利用"⟩
theorem rule_32e6baa2528e_7 (e : Evidence) :
    review check_32e6baa2528e_7 e = .met ↔ fulfilled check_32e6baa2528e_7 e :=
  met_iff check_32e6baa2528e_7 e
example : tests check_32e6baa2528e_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第十条（节选）　编制革命遗址遗迹保护利用规划和实施方案，应当听取党史研究机构等有关单位、专家和公众的意见。
听取职责核对
-/
def check_c429629f25af_10 : Rule := ⟨"编制革命遗址遗迹保护利用规划和实施方案，", .procedure, "听取", "党史研究机构等有关单位、专家和公众的意见"⟩
theorem rule_c429629f25af_10 (e : Evidence) :
    review check_c429629f25af_10 e = .met ↔ fulfilled check_c429629f25af_10 e :=
  met_iff check_c429629f25af_10 e
example : tests check_c429629f25af_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第十一条（节选）　文物行政部门批准前应当征求同级党史研究机构的意见。
征求职责核对
-/
def check_c429629f25af_11 : Rule := ⟨"文物行政部门批准前", .procedure, "征求", "同级党史研究机构的意见"⟩
theorem rule_c429629f25af_11 (e : Evidence) :
    review check_c429629f25af_11 e = .met ↔ fulfilled check_c429629f25af_11 e :=
  met_iff check_c429629f25af_11 e
example : tests check_c429629f25af_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第十二条（节选）　市、县（区）文物行政部门在批准前应当征求同级党史研究机构的意见。
征求职责核对
-/
def check_c429629f25af_12 : Rule := ⟨"市、县（区）文物行政部门在批准前", .procedure, "征求", "同级党史研究机构的意见"⟩
theorem rule_c429629f25af_12 (e : Evidence) :
    review check_c429629f25af_12 e = .met ↔ fulfilled check_c429629f25af_12 e :=
  met_iff check_c429629f25af_12 e
example : tests check_c429629f25af_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十三条（节选）　利用革命遗址遗迹开展各类革命传统教育、爱国主义教育和党史教育的，其展览展示的内容、史料以及讲解词，应当征求党史研究机构的意见。
征求职责核对
-/
def check_c429629f25af_23 : Rule := ⟨"利用革命遗址遗迹开展各类革命传统教育、爱国主义教育和党史教育的，其展览展示的内容、史料以及讲解词，", .procedure, "征求", "党史研究机构的意见"⟩
theorem rule_c429629f25af_23 (e : Evidence) :
    review check_c429629f25af_23 e = .met ↔ fulfilled check_c429629f25af_23 e :=
  met_iff check_c429629f25af_23 e
example : tests check_c429629f25af_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第八条（节选）　市、县（市、区）负责社会心理服务管理工作的部门应当统筹社会心理服务场所建设，
统筹职责核对
-/
def check_c22166a9042d_8 : Rule := ⟨"市、县（市、区）负责社会心理服务管理工作的部门", .coordination, "统筹", "社会心理服务场所建设"⟩
theorem rule_c22166a9042d_8 (e : Evidence) :
    review check_c22166a9042d_8 e = .met ↔ fulfilled check_c22166a9042d_8 e :=
  met_iff check_c22166a9042d_8 e
example : tests check_c22166a9042d_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十六条（节选）　市、县（市、区）人民政府应当支持社会心理服务工作者参与矛盾纠纷化解工作。
支持职责核对
-/
def check_c22166a9042d_16 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "社会心理服务工作者参与矛盾纠纷化解工作"⟩
theorem rule_c22166a9042d_16 (e : Evidence) :
    review check_c22166a9042d_16 e = .met ↔ fulfilled check_c22166a9042d_16 e :=
  met_iff check_c22166a9042d_16 e
example : tests check_c22166a9042d_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
