import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十条（节选）　县级市、区人民政府及其教育行政部门应当推动优质教育资源共享，
推动职责核对
-/
def check_823bd5d3c5d8_30 : Rule := ⟨"县级市、区人民政府及其教育行政部门", .promotion, "推动", "优质教育资源共享"⟩
theorem rule_823bd5d3c5d8_30 (e : Evidence) :
    review check_823bd5d3c5d8_30 e = .met ↔ fulfilled check_823bd5d3c5d8_30 e :=
  met_iff check_823bd5d3c5d8_30 e
example : tests check_823bd5d3c5d8_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十九条（节选）　市、县级市、区人民政府及其有关部门应当统筹推进国家机关、法律法规授权的具有管理公共事务职能的组织、公共企事业单位依照有关法律、法规，
统筹推进职责核对
-/
def check_fdb5285a6d90_39 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .combined, "统筹推进", "国家机关、法律法规授权的具有管理公共事务职能的组织、公共企事业单位依照有关法律、法规"⟩
theorem rule_fdb5285a6d90_39 (e : Evidence) :
    review check_fdb5285a6d90_39 e = .met ↔ fulfilled check_fdb5285a6d90_39 e :=
  met_iff check_fdb5285a6d90_39 e
example : tests check_fdb5285a6d90_39 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十二条（节选）　市、县级市、区人民政府应当推进新型智慧城市建设，
推进职责核对
-/
def check_fdb5285a6d90_62 : Rule := ⟨"市、县级市、区人民政府", .promotion, "推进", "新型智慧城市建设"⟩
theorem rule_fdb5285a6d90_62 (e : Evidence) :
    review check_fdb5285a6d90_62 e = .met ↔ fulfilled check_fdb5285a6d90_62 e :=
  met_iff check_fdb5285a6d90_62 e
example : tests check_fdb5285a6d90_62 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第六条（节选）　低空经济领域行业协会、商会、产业促进会、产业联盟等社会组织，应当加强行业自律，
加强工作力度核对
-/
def check_87fabaf35add_6 : Rule := ⟨"低空经济领域行业协会、商会、产业促进会、产业联盟等社会组织，", .strengthen, "加强", "行业自律"⟩
theorem rule_87fabaf35add_6 (e : Evidence) :
    review check_87fabaf35add_6 e = .met ↔ fulfilled check_87fabaf35add_6 e :=
  met_iff check_87fabaf35add_6 e
example : tests check_87fabaf35add_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十四条（节选）　市、县级市、区人民政府应当支持检验检测认证、适航审定、产业投资、创新研发、企业培育、行业咨询、飞行培训等低空经济有关服务机构的建设。
支持职责核对
-/
def check_87fabaf35add_34 : Rule := ⟨"市、县级市、区人民政府", .assistance, "支持", "检验检测认证、适航审定、产业投资、创新研发、企业培育、行业咨询、飞行培训等低空经济有关服务机构的建设"⟩
theorem rule_87fabaf35add_34 (e : Evidence) :
    review check_87fabaf35add_34 e = .met ↔ fulfilled check_87fabaf35add_34 e :=
  met_iff check_87fabaf35add_34 e
example : tests check_87fabaf35add_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第二十一条（节选）　体育行政部门应当协助有关部门按照规定，
协助职责核对
-/
def check_5ca36d02107e_21 : Rule := ⟨"体育行政部门", .assistance, "协助", "有关部门按照规定"⟩
theorem rule_5ca36d02107e_21 (e : Evidence) :
    review check_5ca36d02107e_21 e = .met ↔ fulfilled check_5ca36d02107e_21 e :=
  met_iff check_5ca36d02107e_21 e
example : tests check_5ca36d02107e_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十条（节选）　市、县级市人民政府在编制和实施国土空间总体规划和年度土地供应计划时，应当统筹考虑中小企业技术创新和改造升级项目的用地需求，
统筹职责核对
-/
def check_f3e718aa6b43_30 : Rule := ⟨"市、县级市人民政府在编制和实施国土空间总体规划和年度土地供应计划时，", .coordination, "统筹", "考虑中小企业技术创新和改造升级项目的用地需求"⟩
theorem rule_f3e718aa6b43_30 (e : Evidence) :
    review check_f3e718aa6b43_30 e = .met ↔ fulfilled check_f3e718aa6b43_30 e :=
  met_iff check_f3e718aa6b43_30 e
example : tests check_f3e718aa6b43_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十七条（节选）　工业和信息化、发展改革、人力资源社会保障、科技等有关部门应当加强对中小企业服务机构的业务指导。
加强工作力度核对
-/
def check_f3e718aa6b43_37 : Rule := ⟨"工业和信息化、发展改革、人力资源社会保障、科技等有关部门", .strengthen, "加强", "对中小企业服务机构的业务指导"⟩
theorem rule_f3e718aa6b43_37 (e : Evidence) :
    review check_f3e718aa6b43_37 e = .met ↔ fulfilled check_f3e718aa6b43_37 e :=
  met_iff check_f3e718aa6b43_37 e
example : tests check_f3e718aa6b43_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第五十一条（节选）　市、县级市、区人民政府应当推进公共自行车运营服务的智能化和标准化，
推进职责核对
-/
def check_2d1b19d5a5cd_51 : Rule := ⟨"市、县级市、区人民政府", .promotion, "推进", "公共自行车运营服务的智能化和标准化"⟩
theorem rule_2d1b19d5a5cd_51 (e : Evidence) :
    review check_2d1b19d5a5cd_51 e = .met ↔ fulfilled check_2d1b19d5a5cd_51 e :=
  met_iff check_2d1b19d5a5cd_51 e
example : tests check_2d1b19d5a5cd_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派员听取意见，
派员职责核对
-/
def check_277a9dd402aa_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派员", "听取意见"⟩
theorem rule_277a9dd402aa_23 (e : Evidence) :
    review check_277a9dd402aa_23 e = .met ↔ fulfilled check_277a9dd402aa_23 e :=
  met_iff check_277a9dd402aa_23 e
example : tests check_277a9dd402aa_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派员听取意见，
派员职责核对
-/
def check_277a9dd402aa_31 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派员", "听取意见"⟩
theorem rule_277a9dd402aa_31 (e : Evidence) :
    review check_277a9dd402aa_31 e = .met ↔ fulfilled check_277a9dd402aa_31 e :=
  met_iff check_277a9dd402aa_31 e
example : tests check_277a9dd402aa_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十二条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_277a9dd402aa_32 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_277a9dd402aa_32 (e : Evidence) :
    review check_277a9dd402aa_32 e = .met ↔ fulfilled check_277a9dd402aa_32 e :=
  met_iff check_277a9dd402aa_32 e
example : tests check_277a9dd402aa_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十五条（节选）　编制规划应当征求同级人民代表大会有关专门委员会、人民代表大会常务委员会有关工作机构、政治协商会议有关专门委员会、有关部门以及下一级人民政府的意见。
征求职责核对
-/
def check_f20523b276f8_15 : Rule := ⟨"编制规划", .procedure, "征求", "同级人民代表大会有关专门委员会、人民代表大会常务委员会有关工作机构、政治协商会议有关专门委员会、有关部门以及下一级人民政府的意见"⟩
theorem rule_f20523b276f8_15 (e : Evidence) :
    review check_f20523b276f8_15 e = .met ↔ fulfilled check_f20523b276f8_15 e :=
  met_iff check_f20523b276f8_15 e
example : tests check_f20523b276f8_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十六条（节选）　对因种植过密影响树木生长的绿地，城市绿化行政主管部门应当指导绿化管理责任人按照相关规定进行疏解。
指导职责核对
-/
def check_de93a6ce8d7a_26 : Rule := ⟨"对因种植过密影响树木生长的绿地，城市绿化行政主管部门", .assistance, "指导", "绿化管理责任人按照相关规定进行疏解"⟩
theorem rule_de93a6ce8d7a_26 (e : Evidence) :
    review check_de93a6ce8d7a_26 e = .met ↔ fulfilled check_de93a6ce8d7a_26 e :=
  met_iff check_de93a6ce8d7a_26 e
example : tests check_de93a6ce8d7a_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十一条（节选）　在城市建设中，需要对依附于城市道路的原有设施进行拆除、移动的，应当征求市政行政主管部门及有关部门的意见。
征求职责核对
-/
def check_c208b48f7dc5_11 : Rule := ⟨"在城市建设中，需要对依附于城市道路的原有设施进行拆除、移动的，", .procedure, "征求", "市政行政主管部门及有关部门的意见"⟩
theorem rule_c208b48f7dc5_11 (e : Evidence) :
    review check_c208b48f7dc5_11 e = .met ↔ fulfilled check_c208b48f7dc5_11 e :=
  met_iff check_c208b48f7dc5_11 e
example : tests check_c208b48f7dc5_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十七条（节选）　有关产权单位应当加强日常巡查与维护，
加强工作力度核对
-/
def check_c208b48f7dc5_17 : Rule := ⟨"有关产权单位", .strengthen, "加强", "日常巡查与维护"⟩
theorem rule_c208b48f7dc5_17 (e : Evidence) :
    review check_c208b48f7dc5_17 e = .met ↔ fulfilled check_c208b48f7dc5_17 e :=
  met_iff check_c208b48f7dc5_17 e
example : tests check_c208b48f7dc5_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十八条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当统筹交通枢纽、城市地标、文化遗产、公园广场等空间节点与滨水公共空间内的设施设置，
统筹职责核对
-/
def check_411d801f030f_18 : Rule := ⟨"市人民政府、两河沿岸区人民政府、园区管理机构", .coordination, "统筹", "交通枢纽、城市地标、文化遗产、公园广场等空间节点与滨水公共空间内的设施设置"⟩
theorem rule_411d801f030f_18 (e : Evidence) :
    review check_411d801f030f_18 e = .met ↔ fulfilled check_411d801f030f_18 e :=
  met_iff check_411d801f030f_18 e
example : tests check_411d801f030f_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十三条（节选）　两河沿岸镇人民政府（街道办事处）应当组织开展滨水公共空间有关活动秩序的巡查工作。
组织开展职责核对
-/
def check_411d801f030f_33 : Rule := ⟨"两河沿岸镇人民政府（街道办事处）", .combined, "组织开展", "滨水公共空间有关活动秩序的巡查工作"⟩
theorem rule_411d801f030f_33 (e : Evidence) :
    review check_411d801f030f_33 e = .met ↔ fulfilled check_411d801f030f_33 e :=
  met_iff check_411d801f030f_33 e
example : tests check_411d801f030f_33 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十一条（节选）　市人民政府、两河沿岸区人民政府应当加强以惠山泥人、锡剧、精微绣、留青竹刻等为代表的非物质文化遗产保护，
加强工作力度核对
-/
def check_411d801f030f_41 : Rule := ⟨"市人民政府、两河沿岸区人民政府", .strengthen, "加强", "以惠山泥人、锡剧、精微绣、留青竹刻等为代表的非物质文化遗产保护"⟩
theorem rule_411d801f030f_41 (e : Evidence) :
    review check_411d801f030f_41 e = .met ↔ fulfilled check_411d801f030f_41 e :=
  met_iff check_411d801f030f_41 e
example : tests check_411d801f030f_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十五条（节选）　市、县级市、区人民政府应当统筹建立数据资源平台，
统筹职责核对
-/
def check_3f1138a69e6d_45 : Rule := ⟨"市、县级市、区人民政府", .coordination, "统筹", "建立数据资源平台"⟩
theorem rule_3f1138a69e6d_45 (e : Evidence) :
    review check_3f1138a69e6d_45 e = .met ↔ fulfilled check_3f1138a69e6d_45 e :=
  met_iff check_3f1138a69e6d_45 e
example : tests check_3f1138a69e6d_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十五条（节选）　市、县级市、区人民政府应当鼓励和支持养老服务机构按照服务内容和标准，
鼓励支持职责核对
-/
def check_61d4f2868fa2_25 : Rule := ⟨"市、县级市、区人民政府", .combined, "鼓励和支持", "养老服务机构按照服务内容和标准"⟩
theorem rule_61d4f2868fa2_25 (e : Evidence) :
    review check_61d4f2868fa2_25 e = .met ↔ fulfilled check_61d4f2868fa2_25 e :=
  met_iff check_61d4f2868fa2_25 e
example : tests check_61d4f2868fa2_25 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十九条（节选）　镇人民政府、街道办事处应当支持养老机构嵌入社区，
支持职责核对
-/
def check_61d4f2868fa2_29 : Rule := ⟨"镇人民政府、街道办事处", .assistance, "支持", "养老机构嵌入社区"⟩
theorem rule_61d4f2868fa2_29 (e : Evidence) :
    review check_61d4f2868fa2_29 e = .met ↔ fulfilled check_61d4f2868fa2_29 e :=
  met_iff check_61d4f2868fa2_29 e
example : tests check_61d4f2868fa2_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十二条（节选）　工会应当参加有关行政部门对伤亡事故和其他严重危害职工安全、健康问题的调查，
参加职责核对
-/
def check_1537a836cdbf_12 : Rule := ⟨"工会", .procedure, "参加", "有关行政部门对伤亡事故和其他严重危害职工安全、健康问题的调查"⟩
theorem rule_1537a836cdbf_12 (e : Evidence) :
    review check_1537a836cdbf_12 e = .met ↔ fulfilled check_1537a836cdbf_12 e :=
  met_iff check_1537a836cdbf_12 e
example : tests check_1537a836cdbf_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十七条（节选）　市、县级市、区人民代表大会常务委员会听取和审议有关开发区的专项工作报告，组织开展有关开发区的执法检查、专题询问等活动，应当邀请开发区内的相关代表参加，
邀请职责核对
-/
def check_c940665d0840_17 : Rule := ⟨"市、县级市、区人民代表大会常务委员会听取和审议有关开发区的专项工作报告，组织开展有关开发区的执法检查、专题询问等活动，", .procedure, "邀请", "开发区内的相关代表参加"⟩
theorem rule_c940665d0840_17 (e : Evidence) :
    review check_c940665d0840_17 e = .met ↔ fulfilled check_c940665d0840_17 e :=
  met_iff check_c940665d0840_17 e
example : tests check_c940665d0840_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第二十条（节选）　市、县级市、区人民代表大会常务委员会应当推动开发区深入践行全过程人民民主，
推动职责核对
-/
def check_c940665d0840_20 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", .promotion, "推动", "开发区深入践行全过程人民民主"⟩
theorem rule_c940665d0840_20 (e : Evidence) :
    review check_c940665d0840_20 e = .met ↔ fulfilled check_c940665d0840_20 e :=
  met_iff check_c940665d0840_20 e
example : tests check_c940665d0840_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十五条（节选）　市、县级市、区人民政府及其有关部门应当推进数字基础设施试点建设，
推进职责核对
-/
def check_0274cc242b2c_15 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推进", "数字基础设施试点建设"⟩
theorem rule_0274cc242b2c_15 (e : Evidence) :
    review check_0274cc242b2c_15 e = .met ↔ fulfilled check_0274cc242b2c_15 e :=
  met_iff check_0274cc242b2c_15 e
example : tests check_0274cc242b2c_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十八条（节选）　市、县级市、区人民政府及其有关部门应当推进建设车联网、工业互联网、产业互联网等基础设施，
推进职责核对
-/
def check_0274cc242b2c_18 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推进", "建设车联网、工业互联网、产业互联网等基础设施"⟩
theorem rule_0274cc242b2c_18 (e : Evidence) :
    review check_0274cc242b2c_18 e = .met ↔ fulfilled check_0274cc242b2c_18 e :=
  met_iff check_0274cc242b2c_18 e
example : tests check_0274cc242b2c_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十条（节选）　市、县级市、区人民政府应当促进数字技术与实体经济深度融合，
促进职责核对
-/
def check_0274cc242b2c_20 : Rule := ⟨"市、县级市、区人民政府", .promotion, "促进", "数字技术与实体经济深度融合"⟩
theorem rule_0274cc242b2c_20 (e : Evidence) :
    review check_0274cc242b2c_20 e = .met ↔ fulfilled check_0274cc242b2c_20 e :=
  met_iff check_0274cc242b2c_20 e
example : tests check_0274cc242b2c_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十一条（节选）　市、县级市、区人民政府及其有关部门应当推动企业实施制造装备、生产线、车间和工厂等的智能化改造和产品智能化升级，
推动职责核对
-/
def check_0274cc242b2c_21 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推动", "企业实施制造装备、生产线、车间和工厂等的智能化改造和产品智能化升级"⟩
theorem rule_0274cc242b2c_21 (e : Evidence) :
    review check_0274cc242b2c_21 e = .met ↔ fulfilled check_0274cc242b2c_21 e :=
  met_iff check_0274cc242b2c_21 e
example : tests check_0274cc242b2c_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十二条（节选）　市、县级市、区人民政府及其有关部门应当支持数字技术在先进制造业集群的融合应用，
支持职责核对
-/
def check_0274cc242b2c_22 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .assistance, "支持", "数字技术在先进制造业集群的融合应用"⟩
theorem rule_0274cc242b2c_22 (e : Evidence) :
    review check_0274cc242b2c_22 e = .met ↔ fulfilled check_0274cc242b2c_22 e :=
  met_iff check_0274cc242b2c_22 e
example : tests check_0274cc242b2c_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十七条（节选）　市、县级市、区人民政府及其有关部门应当推动数字化转型展示、交流、合作平台建设，
推动职责核对
-/
def check_0274cc242b2c_27 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推动", "数字化转型展示、交流、合作平台建设"⟩
theorem rule_0274cc242b2c_27 (e : Evidence) :
    review check_0274cc242b2c_27 e = .met ↔ fulfilled check_0274cc242b2c_27 e :=
  met_iff check_0274cc242b2c_27 e
example : tests check_0274cc242b2c_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十三条（节选）　市、县级市、区人民政府及其有关部门应当推动健康、教育、交通、社保、就业、养老、商贸、文旅、体育、助困、社区生活服务等民生领域的数字生活场景建设，
推动职责核对
-/
def check_0274cc242b2c_33 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推动", "健康、教育、交通、社保、就业、养老、商贸、文旅、体育、助困、社区生活服务等民生领域的数字生活场景建设"⟩
theorem rule_0274cc242b2c_33 (e : Evidence) :
    review check_0274cc242b2c_33 e = .met ↔ fulfilled check_0274cc242b2c_33 e :=
  met_iff check_0274cc242b2c_33 e
example : tests check_0274cc242b2c_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十八条（节选）　市、县级市、区人民政府及其有关部门应当推动社会治理应用场景创新，
推动职责核对
-/
def check_0274cc242b2c_38 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推动", "社会治理应用场景创新"⟩
theorem rule_0274cc242b2c_38 (e : Evidence) :
    review check_0274cc242b2c_38 e = .met ↔ fulfilled check_0274cc242b2c_38 e :=
  met_iff check_0274cc242b2c_38 e
example : tests check_0274cc242b2c_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十条（节选）　市、县级市、区人民政府及其有关部门应当统筹发展与安全，
统筹职责核对
-/
def check_0274cc242b2c_40 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .coordination, "统筹", "发展与安全"⟩
theorem rule_0274cc242b2c_40 (e : Evidence) :
    review check_0274cc242b2c_40 e = .met ↔ fulfilled check_0274cc242b2c_40 e :=
  met_iff check_0274cc242b2c_40 e
example : tests check_0274cc242b2c_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十三条（节选）　市、县级市、区人民政府及其有关部门应当支持企业在数据流通交易中提供专业化服务，
支持职责核对
-/
def check_e2b87a45285a_33 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .assistance, "支持", "企业在数据流通交易中提供专业化服务"⟩
theorem rule_e2b87a45285a_33 (e : Evidence) :
    review check_e2b87a45285a_33 e = .met ↔ fulfilled check_e2b87a45285a_33 e :=
  met_iff check_e2b87a45285a_33 e
example : tests check_e2b87a45285a_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第八条（节选）　市、县级市精神文明建设指导委员会应当组织有关部门、人民团体和社会公众制定市民文明公约。
组织职责核对
-/
def check_f8e4ccbfedfb_8 : Rule := ⟨"市、县级市精神文明建设指导委员会", .coordination, "组织", "有关部门、人民团体和社会公众制定市民文明公约"⟩
theorem rule_f8e4ccbfedfb_8 (e : Evidence) :
    review check_f8e4ccbfedfb_8 e = .met ↔ fulfilled check_f8e4ccbfedfb_8 e :=
  met_iff check_f8e4ccbfedfb_8 e
example : tests check_f8e4ccbfedfb_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第九条（节选）　市、县级市、区精神文明建设指导委员会应当组织开展文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等文明创建活动。
组织开展职责核对
-/
def check_f8e4ccbfedfb_9 : Rule := ⟨"市、县级市、区精神文明建设指导委员会", .combined, "组织开展", "文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭等文明创建活动"⟩
theorem rule_f8e4ccbfedfb_9 (e : Evidence) :
    review check_f8e4ccbfedfb_9 e = .met ↔ fulfilled check_f8e4ccbfedfb_9 e :=
  met_iff check_f8e4ccbfedfb_9 e
example : tests check_f8e4ccbfedfb_9 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第三十条（节选）　教育行政主管部门和教育机构应当推进文明校园建设，
推进职责核对
-/
def check_f8e4ccbfedfb_30 : Rule := ⟨"教育行政主管部门和教育机构", .promotion, "推进", "文明校园建设"⟩
theorem rule_f8e4ccbfedfb_30 (e : Evidence) :
    review check_f8e4ccbfedfb_30 e = .met ↔ fulfilled check_f8e4ccbfedfb_30 e :=
  met_iff check_f8e4ccbfedfb_30 e
example : tests check_f8e4ccbfedfb_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十三条（节选）　市、县级市、区人民政府应当推进自然生态环境良好、文化科普教育功能完善、在国内外具有较强吸引力的精品景区和特色旅游目的地建设，
推进职责核对
-/
def check_f83dc4fde213_13 : Rule := ⟨"市、县级市、区人民政府", .promotion, "推进", "自然生态环境良好、文化科普教育功能完善、在国内外具有较强吸引力的精品景区和特色旅游目的地建设"⟩
theorem rule_f83dc4fde213_13 (e : Evidence) :
    review check_f83dc4fde213_13 e = .met ↔ fulfilled check_f83dc4fde213_13 e :=
  met_iff check_f83dc4fde213_13 e
example : tests check_f83dc4fde213_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十四条（节选）　市、县级市、区人民政府应当鼓励社会资本开发具有特色的主题游乐、创意集市、影视演艺、商贸会展、健康养生、科普教育、研学旅行、体育旅游、自驾旅游等休闲度假项目和产品。
鼓励职责核对
-/
def check_f83dc4fde213_14 : Rule := ⟨"市、县级市、区人民政府", .promotion, "鼓励", "社会资本开发具有特色的主题游乐、创意集市、影视演艺、商贸会展、健康养生、科普教育、研学旅行、体育旅游、自驾旅游等休闲度假项目和产品"⟩
theorem rule_f83dc4fde213_14 (e : Evidence) :
    review check_f83dc4fde213_14 e = .met ↔ fulfilled check_f83dc4fde213_14 e :=
  met_iff check_f83dc4fde213_14 e
example : tests check_f83dc4fde213_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十六条（节选）　市、县级市、区人民政府应当支持利用世界文化遗产、历史文化街区、历史文化镇村、文物保护单位和历史建筑，
支持职责核对
-/
def check_f83dc4fde213_16 : Rule := ⟨"市、县级市、区人民政府", .assistance, "支持", "利用世界文化遗产、历史文化街区、历史文化镇村、文物保护单位和历史建筑"⟩
theorem rule_f83dc4fde213_16 (e : Evidence) :
    review check_f83dc4fde213_16 e = .met ↔ fulfilled check_f83dc4fde213_16 e :=
  met_iff check_f83dc4fde213_16 e
example : tests check_f83dc4fde213_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十八条（节选）　市、县级市、区人民政府应当推动制定老年旅游服务规范，
推动职责核对
-/
def check_f83dc4fde213_18 : Rule := ⟨"市、县级市、区人民政府", .promotion, "推动", "制定老年旅游服务规范"⟩
theorem rule_f83dc4fde213_18 (e : Evidence) :
    review check_f83dc4fde213_18 e = .met ↔ fulfilled check_f83dc4fde213_18 e :=
  met_iff check_f83dc4fde213_18 e
example : tests check_f83dc4fde213_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第十九条（节选）　教育、卫生计生部门和残疾人联合会应当组织教育、医疗、心理专家开展适龄残疾儿童少年的就学咨询，
组织职责核对
-/
def check_cd04728146cd_19 : Rule := ⟨"教育、卫生计生部门和残疾人联合会", .coordination, "组织", "教育、医疗、心理专家开展适龄残疾儿童少年的就学咨询"⟩
theorem rule_cd04728146cd_19 (e : Evidence) :
    review check_cd04728146cd_19 e = .met ↔ fulfilled check_cd04728146cd_19 e :=
  met_iff check_cd04728146cd_19 e
example : tests check_cd04728146cd_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十五条（节选）　财政、教育等部门和残疾人联合会应当加大特殊教育学校经费投入，
加强工作力度核对
-/
def check_cd04728146cd_25 : Rule := ⟨"财政、教育等部门和残疾人联合会", .strengthen, "加大", "特殊教育学校经费投入"⟩
theorem rule_cd04728146cd_25 (e : Evidence) :
    review check_cd04728146cd_25 e = .met ↔ fulfilled check_cd04728146cd_25 e :=
  met_iff check_cd04728146cd_25 e
example : tests check_cd04728146cd_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十三条（节选）　联合河长应当统筹上下游、左右岸、干支流地区的管理责任，
统筹职责核对
-/
def check_5aba2b9d4b26_23 : Rule := ⟨"联合河长", .coordination, "统筹", "上下游、左右岸、干支流地区的管理责任"⟩
theorem rule_5aba2b9d4b26_23 (e : Evidence) :
    review check_5aba2b9d4b26_23 e = .met ↔ fulfilled check_5aba2b9d4b26_23 e :=
  met_iff check_5aba2b9d4b26_23 e
example : tests check_5aba2b9d4b26_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十五条（节选）　市、县级市、区人民政府应当统筹协调湿地内的基础设施和公共服务设施建设，
统筹协调职责核对
-/
def check_11af47361a40_35 : Rule := ⟨"市、县级市、区人民政府", .coordination, "统筹协调", "湿地内的基础设施和公共服务设施建设"⟩
theorem rule_11af47361a40_35 (e : Evidence) :
    review check_11af47361a40_35 e = .met ↔ fulfilled check_11af47361a40_35 e :=
  met_iff check_11af47361a40_35 e
example : tests check_11af47361a40_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四十四条（节选）　物业服务人应当协助管道燃气经营企业做好物业管理区域内业主专有部分以外的燃气设施保护工作。
协助职责核对
-/
def check_4034f05c8b82_44 : Rule := ⟨"物业服务人", .assistance, "协助", "管道燃气经营企业做好物业管理区域内业主专有部分以外的燃气设施保护工作"⟩
theorem rule_4034f05c8b82_44 (e : Evidence) :
    review check_4034f05c8b82_44 e = .met ↔ fulfilled check_4034f05c8b82_44 e :=
  met_iff check_4034f05c8b82_44 e
example : tests check_4034f05c8b82_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十五条（节选）　物业管理行政主管部门和街道办事处（镇人民政府）应当加强对本辖区内物业服务情况的监督检查，
加强工作力度核对
-/
def check_0ff0fc08b1af_45 : Rule := ⟨"物业管理行政主管部门和街道办事处（镇人民政府）", .strengthen, "加强", "对本辖区内物业服务情况的监督检查"⟩
theorem rule_0ff0fc08b1af_45 (e : Evidence) :
    review check_0ff0fc08b1af_45 e = .met ↔ fulfilled check_0ff0fc08b1af_45 e :=
  met_iff check_0ff0fc08b1af_45 e
example : tests check_0ff0fc08b1af_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十五条（节选）　幼儿园、中小学、大中专院校应当组织开展生活垃圾分类知识普及教育。
组织开展职责核对
-/
def check_9e42d22ba14c_45 : Rule := ⟨"幼儿园、中小学、大中专院校", .combined, "组织开展", "生活垃圾分类知识普及教育"⟩
theorem rule_9e42d22ba14c_45 (e : Evidence) :
    review check_9e42d22ba14c_45 e = .met ↔ fulfilled check_9e42d22ba14c_45 e :=
  met_iff check_9e42d22ba14c_45 e
example : tests check_9e42d22ba14c_45 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十七条（节选）　各级人民政府及有关部门作出直接关系人民群众切身利益以及对社会稳定、公共安全等方面可能造成较大影响的重大决策前，应当听取社会公众意见，
听取职责核对
-/
def check_db966d46a0bc_37 : Rule := ⟨"各级人民政府及有关部门作出直接关系人民群众切身利益以及对社会稳定、公共安全等方面可能造成较大影响的重大决策前，", .procedure, "听取", "社会公众意见"⟩
theorem rule_db966d46a0bc_37 (e : Evidence) :
    review check_db966d46a0bc_37 e = .met ↔ fulfilled check_db966d46a0bc_37 e :=
  met_iff check_db966d46a0bc_37 e
example : tests check_db966d46a0bc_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十六条（节选）　镇人民政府（街道办事处）应当组织开展本辖区内基层社会治理工作，
组织开展职责核对
-/
def check_db966d46a0bc_46 : Rule := ⟨"镇人民政府（街道办事处）", .combined, "组织开展", "本辖区内基层社会治理工作"⟩
theorem rule_db966d46a0bc_46 (e : Evidence) :
    review check_db966d46a0bc_46 e = .met ↔ fulfilled check_db966d46a0bc_46 e :=
  met_iff check_db966d46a0bc_46 e
example : tests check_db966d46a0bc_46 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十条（节选）　镇人民政府（街道办事处）应当加强专职网格员队伍建设，
加强工作力度核对
-/
def check_db966d46a0bc_50 : Rule := ⟨"镇人民政府（街道办事处）", .strengthen, "加强", "专职网格员队伍建设"⟩
theorem rule_db966d46a0bc_50 (e : Evidence) :
    review check_db966d46a0bc_50 e = .met ↔ fulfilled check_db966d46a0bc_50 e :=
  met_iff check_db966d46a0bc_50 e
example : tests check_db966d46a0bc_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十三条（节选）　住房城乡建设等部门和镇人民政府（街道办事处）应当引导物业服务企业参与基层社会治理。
引导职责核对
-/
def check_db966d46a0bc_53 : Rule := ⟨"住房城乡建设等部门和镇人民政府（街道办事处）", .promotion, "引导", "物业服务企业参与基层社会治理"⟩
theorem rule_db966d46a0bc_53 (e : Evidence) :
    review check_db966d46a0bc_53 e = .met ↔ fulfilled check_db966d46a0bc_53 e :=
  met_iff check_db966d46a0bc_53 e
example : tests check_db966d46a0bc_53 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十二条（节选）　社会治理工作应当加强培育和践行社会主义核心价值观，
加强工作力度核对
-/
def check_db966d46a0bc_62 : Rule := ⟨"社会治理工作", .strengthen, "加强", "培育和践行社会主义核心价值观"⟩
theorem rule_db966d46a0bc_62 (e : Evidence) :
    review check_db966d46a0bc_62 e = .met ↔ fulfilled check_db966d46a0bc_62 e :=
  met_iff check_db966d46a0bc_62 e
example : tests check_db966d46a0bc_62 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十三条（节选）　镇人民政府、街道办事处应当组织有关单位与严重精神障碍患者监护人签订看护责任书，
组织职责核对
-/
def check_e19c0cc1029a_33 : Rule := ⟨"镇人民政府、街道办事处", .coordination, "组织", "有关单位与严重精神障碍患者监护人签订看护责任书"⟩
theorem rule_e19c0cc1029a_33 (e : Evidence) :
    review check_e19c0cc1029a_33 e = .met ↔ fulfilled check_e19c0cc1029a_33 e :=
  met_iff check_e19c0cc1029a_33 e
example : tests check_e19c0cc1029a_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十三条（节选）　市、县级市、区人民政府应当支持举办面向农业农村、残疾人、非物质文化遗产传承的职业教育。
支持职责核对
-/
def check_1b9d89d6a25f_23 : Rule := ⟨"市、县级市、区人民政府", .assistance, "支持", "举办面向农业农村、残疾人、非物质文化遗产传承的职业教育"⟩
theorem rule_1b9d89d6a25f_23 (e : Evidence) :
    review check_1b9d89d6a25f_23 e = .met ↔ fulfilled check_1b9d89d6a25f_23 e :=
  met_iff check_1b9d89d6a25f_23 e
example : tests check_1b9d89d6a25f_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十一条（节选）　市、县级市、区人民政府及其有关部门应当推进车联网基础设施建设与交通出行、交通管控、通信服务、地理信息等智慧城市基础设施建设相衔接、相融合，
推进职责核对
-/
def check_1449a441bb63_11 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .promotion, "推进", "车联网基础设施建设与交通出行、交通管控、通信服务、地理信息等智慧城市基础设施建设相衔接、相融合"⟩
theorem rule_1449a441bb63_11 (e : Evidence) :
    review check_1449a441bb63_11 e = .met ↔ fulfilled check_1449a441bb63_11 e :=
  met_iff check_1449a441bb63_11 e
example : tests check_1449a441bb63_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第四十六条（节选）　市、县级市、区人民政府及其有关部门应当强化车联网领域测试基地、产品质检中心等公共服务平台建设，
加强工作力度核对
-/
def check_1449a441bb63_46 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "强化", "车联网领域测试基地、产品质检中心等公共服务平台建设"⟩
theorem rule_1449a441bb63_46 (e : Evidence) :
    review check_1449a441bb63_46 e = .met ↔ fulfilled check_1449a441bb63_46 e :=
  met_iff check_1449a441bb63_46 e
example : tests check_1449a441bb63_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十四条（节选）　市、县级市、区人民政府应当支持国有锡剧院团建设，
支持职责核对
-/
def check_dfae19bd5462_14 : Rule := ⟨"市、县级市、区人民政府", .assistance, "支持", "国有锡剧院团建设"⟩
theorem rule_dfae19bd5462_14 (e : Evidence) :
    review check_dfae19bd5462_14 e = .met ↔ fulfilled check_dfae19bd5462_14 e :=
  met_iff check_dfae19bd5462_14 e
example : tests check_dfae19bd5462_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
