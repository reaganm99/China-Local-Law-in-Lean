import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5da7cfe53458_27 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5da7cfe53458_27 (e : Evidence) :
    review check_5da7cfe53458_27 e = .met ↔ fulfilled check_5da7cfe53458_27 e :=
  met_iff check_5da7cfe53458_27 e
example : tests check_5da7cfe53458_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十八条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_5da7cfe53458_48 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_5da7cfe53458_48 (e : Evidence) :
    review check_5da7cfe53458_48 e = .met ↔ fulfilled check_5da7cfe53458_48 e :=
  met_iff check_5da7cfe53458_48 e
example : tests check_5da7cfe53458_48 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第五条（节选）　涑水河、姚暹渠、湾湾河、中条山沟峪溪流等伍姓湖主要径流区域内的有关县（市、区）人民政府应当配合做好伍姓湖的保护工作。
配合职责核对
-/
def check_20af533136c1_5 : Rule := ⟨"涑水河、姚暹渠、湾湾河、中条山沟峪溪流等伍姓湖主要径流区域内的有关县（市、区）人民政府", .assistance, "配合", "做好伍姓湖的保护工作"⟩
theorem rule_20af533136c1_5 (e : Evidence) :
    review check_20af533136c1_5 e = .met ↔ fulfilled check_20af533136c1_5 e :=
  met_iff check_20af533136c1_5 e
example : tests check_20af533136c1_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十三条（节选）　县（市、区）人民政府商务主管部门应当指导再生资源回收企业根据市场需求，
指导职责核对
-/
def check_d49ce57f65e5_23 : Rule := ⟨"县（市、区）人民政府商务主管部门", .assistance, "指导", "再生资源回收企业根据市场需求"⟩
theorem rule_d49ce57f65e5_23 (e : Evidence) :
    review check_d49ce57f65e5_23 e = .met ↔ fulfilled check_d49ce57f65e5_23 e :=
  met_iff check_d49ce57f65e5_23 e
example : tests check_d49ce57f65e5_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十四条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当指导乡、镇、村在乡镇人民政府、街道办事处驻地、集镇和人口规模较大的村庄规划和建设无害化公共厕所。
指导职责核对
-/
def check_d49ce57f65e5_24 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", .assistance, "指导", "乡、镇、村在乡镇人民政府、街道办事处驻地、集镇和人口规模较大的村庄规划和建设无害化公共厕所"⟩
theorem rule_d49ce57f65e5_24 (e : Evidence) :
    review check_d49ce57f65e5_24 e = .met ↔ fulfilled check_d49ce57f65e5_24 e :=
  met_iff check_d49ce57f65e5_24 e
example : tests check_d49ce57f65e5_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十九条（节选）　国家湿地公园所在地的县（市、区）人民政府应当统筹国家湿地公园基础设施、公共服务设施和经营性项目建设，
统筹职责核对
-/
def check_e4ea228da7ef_19 : Rule := ⟨"国家湿地公园所在地的县（市、区）人民政府", .coordination, "统筹", "国家湿地公园基础设施、公共服务设施和经营性项目建设"⟩
theorem rule_e4ea228da7ef_19 (e : Evidence) :
    review check_e4ea228da7ef_19 e = .met ↔ fulfilled check_e4ea228da7ef_19 e :=
  met_iff check_e4ea228da7ef_19 e
example : tests check_e4ea228da7ef_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当加强遗址历史文化的宣传，
加强工作力度核对
-/
def check_66cb47dcb11d_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "遗址历史文化的宣传"⟩
theorem rule_66cb47dcb11d_10 (e : Evidence) :
    review check_66cb47dcb11d_10 e = .met ↔ fulfilled check_66cb47dcb11d_10 e :=
  met_iff check_66cb47dcb11d_10 e
example : tests check_66cb47dcb11d_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
