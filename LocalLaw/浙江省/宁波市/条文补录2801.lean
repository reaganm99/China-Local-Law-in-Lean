import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十一条（节选）　市人大常委会代表工作机构对再次办理后代表仍不满意的、代表多年提出未得到解决的以及其他认为有必要的代表建议、批评和意见，应当组织第三方专家对办理工作进行评估，
组织职责核对
-/
def check_254a9fbecb2d_31 : Rule := ⟨"市人大常委会代表工作机构对再次办理后代表仍不满意的、代表多年提出未得到解决的以及其他认为有必要的代表建议、批评和意见，", .coordination, "组织", "第三方专家对办理工作进行评估"⟩
theorem rule_254a9fbecb2d_31 (e : Evidence) :
    review check_254a9fbecb2d_31 e = .met ↔ fulfilled check_254a9fbecb2d_31 e :=
  met_iff check_254a9fbecb2d_31 e
example : tests check_254a9fbecb2d_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第九条（节选）　公共汽车场站设施的建设资金以政府投入为主，市和县（市）人民政府应当加大对公共汽车场站设施建设的投入，
加强工作力度核对
-/
def check_0c395085d9ab_9 : Rule := ⟨"公共汽车场站设施的建设资金以政府投入为主，市和县（市）人民政府", .strengthen, "加大", "对公共汽车场站设施建设的投入"⟩
theorem rule_0c395085d9ab_9 (e : Evidence) :
    review check_0c395085d9ab_9 e = .met ↔ fulfilled check_0c395085d9ab_9 e :=
  met_iff check_0c395085d9ab_9 e
example : tests check_0c395085d9ab_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第九条（节选）　报刊、广播电视、网络等公共信息载体应当加强养犬管理法律法规、行为规范以及狂犬病防治的宣传，
加强工作力度核对
-/
def check_7b35da58f37a_9 : Rule := ⟨"报刊、广播电视、网络等公共信息载体", .strengthen, "加强", "养犬管理法律法规、行为规范以及狂犬病防治的宣传"⟩
theorem rule_7b35da58f37a_9 (e : Evidence) :
    review check_7b35da58f37a_9 e = .met ↔ fulfilled check_7b35da58f37a_9 e :=
  met_iff check_7b35da58f37a_9 e
example : tests check_7b35da58f37a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十八条（节选）　市和区（县、市）人民政府应当推进出租房安全隐患排查、发现、整改、处置等各环节紧密衔接、统筹协调的安全风险隐患排查治理机制建设，
推进职责核对
-/
def check_51ede8742c23_28 : Rule := ⟨"市和区（县、市）人民政府", .promotion, "推进", "出租房安全隐患排查、发现、整改、处置等各环节紧密衔接、统筹协调的安全风险隐患排查治理机制建设"⟩
theorem rule_51ede8742c23_28 (e : Evidence) :
    review check_51ede8742c23_28 e = .met ↔ fulfilled check_51ede8742c23_28 e :=
  met_iff check_51ede8742c23_28 e
example : tests check_51ede8742c23_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关市人民代表大会代表参加。
邀请职责核对
-/
def check_ff1c158752a9_18 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关市人民代表大会代表参加"⟩
theorem rule_ff1c158752a9_18 (e : Evidence) :
    review check_ff1c158752a9_18 e = .met ↔ fulfilled check_ff1c158752a9_18 e :=
  met_iff check_ff1c158752a9_18 e
example : tests check_ff1c158752a9_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff1c158752a9_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff1c158752a9_20 (e : Evidence) :
    review check_ff1c158752a9_20 e = .met ↔ fulfilled check_ff1c158752a9_20 e :=
  met_iff check_ff1c158752a9_20 e
example : tests check_ff1c158752a9_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ff1c158752a9_38 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ff1c158752a9_38 (e : Evidence) :
    review check_ff1c158752a9_38 e = .met ↔ fulfilled check_ff1c158752a9_38 e :=
  met_iff check_ff1c158752a9_38 e
example : tests check_ff1c158752a9_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案，应当邀请有关市人民代表大会代表列席会议；
邀请职责核对
-/
def check_ff1c158752a9_39 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关市人民代表大会代表列席会议"⟩
theorem rule_ff1c158752a9_39 (e : Evidence) :
    review check_ff1c158752a9_39 e = .met ↔ fulfilled check_ff1c158752a9_39 e :=
  met_iff check_ff1c158752a9_39 e
example : tests check_ff1c158752a9_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第五条（节选）　患方所在单位和居住地乡镇人民政府（街道办事处）、村（居）民委员会，应当配合做好医疗纠纷的处置工作。
配合职责核对
-/
def check_50d1ce11ad48_5 : Rule := ⟨"患方所在单位和居住地乡镇人民政府（街道办事处）、村（居）民委员会，", .assistance, "配合", "做好医疗纠纷的处置工作"⟩
theorem rule_50d1ce11ad48_5 (e : Evidence) :
    review check_50d1ce11ad48_5 e = .met ↔ fulfilled check_50d1ce11ad48_5 e :=
  met_iff check_50d1ce11ad48_5 e
example : tests check_50d1ce11ad48_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三条（节选）　开展城市更新活动，应当加强科技创新能力建设，
加强工作力度核对
-/
def check_f29068d5e79f_3 : Rule := ⟨"开展城市更新活动，", .strengthen, "加强", "科技创新能力建设"⟩
theorem rule_f29068d5e79f_3 (e : Evidence) :
    review check_f29068d5e79f_3 e = .met ↔ fulfilled check_f29068d5e79f_3 e :=
  met_iff check_f29068d5e79f_3 e
example : tests check_f29068d5e79f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十九条（节选）　环境卫生设施的产权单位，应当加强对环境卫生设施的管理，
加强工作力度核对
-/
def check_df9634484fae_59 : Rule := ⟨"环境卫生设施的产权单位，", .strengthen, "加强", "对环境卫生设施的管理"⟩
theorem rule_df9634484fae_59 (e : Evidence) :
    review check_df9634484fae_59 e = .met ↔ fulfilled check_df9634484fae_59 e :=
  met_iff check_df9634484fae_59 e
example : tests check_df9634484fae_59 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十三条（节选）　对城市桥涵设施应当加强检测评估，
加强工作力度核对
-/
def check_d9814042bbfa_33 : Rule := ⟨"对城市桥涵设施", .strengthen, "加强", "检测评估"⟩
theorem rule_d9814042bbfa_33 (e : Evidence) :
    review check_d9814042bbfa_33 e = .met ↔ fulfilled check_d9814042bbfa_33 e :=
  met_iff check_d9814042bbfa_33 e
example : tests check_d9814042bbfa_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第六条（节选）　村民委员会、村集体经济组织等应当配合做好相关工作。
配合职责核对
-/
def check_1c9aab94460e_6 : Rule := ⟨"村民委员会、村集体经济组织等", .assistance, "配合", "做好相关工作"⟩
theorem rule_1c9aab94460e_6 (e : Evidence) :
    review check_1c9aab94460e_6 e = .met ↔ fulfilled check_1c9aab94460e_6 e :=
  met_iff check_1c9aab94460e_6 e
example : tests check_1c9aab94460e_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十一条（节选）　教育部门应当指导各类学校开展志愿服务工作，
指导职责核对
-/
def check_47fe2886eb36_21 : Rule := ⟨"教育部门", .assistance, "指导", "各类学校开展志愿服务工作"⟩
theorem rule_47fe2886eb36_21 (e : Evidence) :
    review check_47fe2886eb36_21 e = .met ↔ fulfilled check_47fe2886eb36_21 e :=
  met_iff check_47fe2886eb36_21 e
example : tests check_47fe2886eb36_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第五条（节选）　市和区（县、市）人民政府及其有关部门应当统筹谋划、集中开展慈善活动组织、慈善文化宣传、慈善项目展示、慈善典型褒扬等工作，
统筹职责核对
-/
def check_f432637d663b_5 : Rule := ⟨"市和区（县、市）人民政府及其有关部门", .coordination, "统筹", "谋划、集中开展慈善活动组织、慈善文化宣传、慈善项目展示、慈善典型褒扬等工作"⟩
theorem rule_f432637d663b_5 (e : Evidence) :
    review check_f432637d663b_5 e = .met ↔ fulfilled check_f432637d663b_5 e :=
  met_iff check_f432637d663b_5 e
example : tests check_f432637d663b_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十一条（节选）　市和区（县、市）人民政府应当推动构建以算力中心、数据中心、可信数据空间等数据基础设施为依托的数据产业特色园区，
推动职责核对
-/
def check_17a0f069791d_31 : Rule := ⟨"市和区（县、市）人民政府", .promotion, "推动", "构建以算力中心、数据中心、可信数据空间等数据基础设施为依托的数据产业特色园区"⟩
theorem rule_17a0f069791d_31 (e : Evidence) :
    review check_17a0f069791d_31 e = .met ↔ fulfilled check_17a0f069791d_31 e :=
  met_iff check_17a0f069791d_31 e
example : tests check_17a0f069791d_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十四条（节选）　编制气候资源开发利用和保护规划，应当听取有关部门、专家和社会公众的意见。
听取职责核对
-/
def check_ef22c24a3374_14 : Rule := ⟨"编制气候资源开发利用和保护规划，", .procedure, "听取", "有关部门、专家和社会公众的意见"⟩
theorem rule_ef22c24a3374_14 (e : Evidence) :
    review check_ef22c24a3374_14 e = .met ↔ fulfilled check_ef22c24a3374_14 e :=
  met_iff check_ef22c24a3374_14 e
example : tests check_ef22c24a3374_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十一条（节选）　各级红十字会应当协助同级人民政府和卫生健康主管部门开展献血的宣传、动员、奖励工作。
协助职责核对
-/
def check_34e2718ac47e_11 : Rule := ⟨"各级红十字会", .assistance, "协助", "同级人民政府和卫生健康主管部门开展献血的宣传、动员、奖励工作"⟩
theorem rule_34e2718ac47e_11 (e : Evidence) :
    review check_34e2718ac47e_11 e = .met ↔ fulfilled check_34e2718ac47e_11 e :=
  met_iff check_34e2718ac47e_11 e
example : tests check_34e2718ac47e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第八条（节选）　市和区（县、市）人民政府及其有关部门、镇（乡）人民政府、街道办事处应当加强诚信文化宣传教育，
加强工作力度核对
-/
def check_ad1ef6f1b9bd_8 : Rule := ⟨"市和区（县、市）人民政府及其有关部门、镇（乡）人民政府、街道办事处", .strengthen, "加强", "诚信文化宣传教育"⟩
theorem rule_ad1ef6f1b9bd_8 (e : Evidence) :
    review check_ad1ef6f1b9bd_8 e = .met ↔ fulfilled check_ad1ef6f1b9bd_8 e :=
  met_iff check_ad1ef6f1b9bd_8 e
example : tests check_ad1ef6f1b9bd_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第四十条（节选）　行业协会（商会）应当加强行业自律，
加强工作力度核对
-/
def check_ad1ef6f1b9bd_40 : Rule := ⟨"行业协会（商会）", .strengthen, "加强", "行业自律"⟩
theorem rule_ad1ef6f1b9bd_40 (e : Evidence) :
    review check_ad1ef6f1b9bd_40 e = .met ↔ fulfilled check_ad1ef6f1b9bd_40 e :=
  met_iff check_ad1ef6f1b9bd_40 e
example : tests check_ad1ef6f1b9bd_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十一条（节选）　市和县（市）区人民政府、乡（镇）人民政府、街道办事处应当加强社区教育基础设施建设，
加强工作力度核对
-/
def check_c6d7483ef278_11 : Rule := ⟨"市和县（市）区人民政府、乡（镇）人民政府、街道办事处", .strengthen, "加强", "社区教育基础设施建设"⟩
theorem rule_c6d7483ef278_11 (e : Evidence) :
    review check_c6d7483ef278_11 e = .met ↔ fulfilled check_c6d7483ef278_11 e :=
  met_iff check_c6d7483ef278_11 e
example : tests check_c6d7483ef278_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十九条（节选）　市和县（市）区应当组织开展系列终身教育宣传活动。
组织开展职责核对
-/
def check_c6d7483ef278_29 : Rule := ⟨"市和县（市）区", .combined, "组织开展", "系列终身教育宣传活动"⟩
theorem rule_c6d7483ef278_29 (e : Evidence) :
    review check_c6d7483ef278_29 e = .met ↔ fulfilled check_c6d7483ef278_29 e :=
  met_iff check_c6d7483ef278_29 e
example : tests check_c6d7483ef278_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十二条（节选）　经济和信息化、文广旅游、农业农村、人力社保等部门应当支持具有地方特色的传统工艺、技艺的传承人等开展授徒传艺、技能推广等活动，
支持职责核对
-/
def check_f6abd23a9fe9_22 : Rule := ⟨"经济和信息化、文广旅游、农业农村、人力社保等部门", .assistance, "支持", "具有地方特色的传统工艺、技艺的传承人等开展授徒传艺、技能推广等活动"⟩
theorem rule_f6abd23a9fe9_22 (e : Evidence) :
    review check_f6abd23a9fe9_22 e = .met ↔ fulfilled check_f6abd23a9fe9_22 e :=
  met_iff check_f6abd23a9fe9_22 e
example : tests check_f6abd23a9fe9_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十条（节选）　市、县（市）卫生健康主管部门应当会同自然资源和规划等部门将院前医疗急救服务设施建设等内容纳入医疗卫生设施专项规划，
会同职责核对
-/
def check_459dbc8a5f25_10 : Rule := ⟨"市、县（市）卫生健康主管部门", .coordination, "会同", "自然资源和规划等部门将院前医疗急救服务设施建设等内容纳入医疗卫生设施专项规划"⟩
theorem rule_459dbc8a5f25_10 (e : Evidence) :
    review check_459dbc8a5f25_10 e = .met ↔ fulfilled check_459dbc8a5f25_10 e :=
  met_iff check_459dbc8a5f25_10 e
example : tests check_459dbc8a5f25_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十七条（节选）　新区应当推动各类社会组织规范、健康、有序发展，
推动职责核对
-/
def check_434b2668630b_27 : Rule := ⟨"新区", .promotion, "推动", "各类社会组织规范、健康、有序发展"⟩
theorem rule_434b2668630b_27 (e : Evidence) :
    review check_434b2668630b_27 e = .met ↔ fulfilled check_434b2668630b_27 e :=
  met_iff check_434b2668630b_27 e
example : tests check_434b2668630b_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十八条（节选）　新区应当推动建立公共财政对社会组织资助和激励机制，
推动职责核对
-/
def check_434b2668630b_28 : Rule := ⟨"新区", .promotion, "推动", "建立公共财政对社会组织资助和激励机制"⟩
theorem rule_434b2668630b_28 (e : Evidence) :
    review check_434b2668630b_28 e = .met ↔ fulfilled check_434b2668630b_28 e :=
  met_iff check_434b2668630b_28 e
example : tests check_434b2668630b_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
