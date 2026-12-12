import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十三条（节选）　工会、共青团、妇联等社会团体应当协助人民政府做好学生体质健康促进工作。
协助职责核对
-/
def check_72f7661f52a4_33 : Rule := ⟨"工会、共青团、妇联等社会团体", .assistance, "协助", "人民政府做好学生体质健康促进工作"⟩
theorem rule_72f7661f52a4_33 (e : Evidence) :
    review check_72f7661f52a4_33 e = .met ↔ fulfilled check_72f7661f52a4_33 e :=
  met_iff check_72f7661f52a4_33 e
example : tests check_72f7661f52a4_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十九条（节选）　各代表团审议地方性法规案时，提案人应当派员听取意见，
派员职责核对
-/
def check_ad2f08168a05_19 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派员", "听取意见"⟩
theorem rule_ad2f08168a05_19 (e : Evidence) :
    review check_ad2f08168a05_19 e = .met ↔ fulfilled check_ad2f08168a05_19 e :=
  met_iff check_ad2f08168a05_19 e
example : tests check_ad2f08168a05_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，提案人应当派人听取审议意见，
派员职责核对
-/
def check_ad2f08168a05_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，提案人", .delegation, "派人", "听取审议意见"⟩
theorem rule_ad2f08168a05_32 (e : Evidence) :
    review check_ad2f08168a05_32 e = .met ↔ fulfilled check_ad2f08168a05_32 e :=
  met_iff check_ad2f08168a05_32 e
example : tests check_ad2f08168a05_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十三条（节选）　有关委员会应当派人听取会议审议意见。
派员职责核对
-/
def check_ad2f08168a05_33 : Rule := ⟨"有关委员会", .delegation, "派人", "听取会议审议意见"⟩
theorem rule_ad2f08168a05_33 (e : Evidence) :
    review check_ad2f08168a05_33 e = .met ↔ fulfilled check_ad2f08168a05_33 e :=
  met_iff check_ad2f08168a05_33 e
example : tests check_ad2f08168a05_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十条（节选）　市人民代表大会会议举行前，代表应当听取原选举单位和人民群众的意见，
听取职责核对
-/
def check_2a43a59234a9_10 : Rule := ⟨"市人民代表大会会议举行前，代表", .procedure, "听取", "原选举单位和人民群众的意见"⟩
theorem rule_2a43a59234a9_10 (e : Evidence) :
    review check_2a43a59234a9_10 e = .met ↔ fulfilled check_2a43a59234a9_10 e :=
  met_iff check_2a43a59234a9_10 e
example : tests check_2a43a59234a9_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十七条（节选）　财政经济委员会进行初步审查时，应当邀请部分市人民代表大会代表参加，
邀请职责核对
-/
def check_2a43a59234a9_47 : Rule := ⟨"财政经济委员会进行初步审查时，", .procedure, "邀请", "部分市人民代表大会代表参加"⟩
theorem rule_2a43a59234a9_47 (e : Evidence) :
    review check_2a43a59234a9_47 e = .met ↔ fulfilled check_2a43a59234a9_47 e :=
  met_iff check_2a43a59234a9_47 e
example : tests check_2a43a59234a9_47 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十二条（节选）　住房城乡建设、自然资源规划、财政、民政等部门应当支持对老年人家庭日常生活设施实施无障碍改造，
支持职责核对
-/
def check_314241a8136c_12 : Rule := ⟨"住房城乡建设、自然资源规划、财政、民政等部门", .assistance, "支持", "对老年人家庭日常生活设施实施无障碍改造"⟩
theorem rule_314241a8136c_12 (e : Evidence) :
    review check_314241a8136c_12 e = .met ↔ fulfilled check_314241a8136c_12 e :=
  met_iff check_314241a8136c_12 e
example : tests check_314241a8136c_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十八条（节选）　养老机构所在地民政部门应当督促养老机构实施安置方案，
督促职责核对
-/
def check_314241a8136c_28 : Rule := ⟨"养老机构所在地民政部门", .procedure, "督促", "养老机构实施安置方案"⟩
theorem rule_314241a8136c_28 (e : Evidence) :
    review check_314241a8136c_28 e = .met ↔ fulfilled check_314241a8136c_28 e :=
  met_iff check_314241a8136c_28 e
example : tests check_314241a8136c_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十三条（节选）　供销合作社应当配合商务行政管理部门做好再生资源回收管理工作，
配合职责核对
-/
def check_95439ec4bd5f_13 : Rule := ⟨"供销合作社", .assistance, "配合", "商务行政管理部门做好再生资源回收管理工作"⟩
theorem rule_95439ec4bd5f_13 (e : Evidence) :
    review check_95439ec4bd5f_13 e = .met ↔ fulfilled check_95439ec4bd5f_13 e :=
  met_iff check_95439ec4bd5f_13 e
example : tests check_95439ec4bd5f_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当配合有关行政管理部门做好本辖区内再生资源回收的日常巡查管理工作。
配合职责核对
-/
def check_95439ec4bd5f_14 : Rule := ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会", .assistance, "配合", "有关行政管理部门做好本辖区内再生资源回收的日常巡查管理工作"⟩
theorem rule_95439ec4bd5f_14 (e : Evidence) :
    review check_95439ec4bd5f_14 e = .met ↔ fulfilled check_95439ec4bd5f_14 e :=
  met_iff check_95439ec4bd5f_14 e
example : tests check_95439ec4bd5f_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十七条（节选）　编制发展规划，依法需要组织环境影响评价的，发展规划编制责任单位应当组织环境影响评价。
组织职责核对
-/
def check_849a9b82c6da_17 : Rule := ⟨"编制发展规划，依法需要组织环境影响评价的，发展规划编制责任单位", .coordination, "组织", "环境影响评价"⟩
theorem rule_849a9b82c6da_17 (e : Evidence) :
    review check_849a9b82c6da_17 e = .met ↔ fulfilled check_849a9b82c6da_17 e :=
  met_iff check_849a9b82c6da_17 e
example : tests check_849a9b82c6da_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第八条（节选）　宣传、城市管理、教育体育、文化和旅游、卫生健康等部门和单位，应当加强城市市容和环境卫生管理法律、法规和环境卫生知识的宣传教育，
加强工作力度核对
-/
def check_b2c1eed80d09_8 : Rule := ⟨"宣传、城市管理、教育体育、文化和旅游、卫生健康等部门和单位，", .strengthen, "加强", "城市市容和环境卫生管理法律、法规和环境卫生知识的宣传教育"⟩
theorem rule_b2c1eed80d09_8 (e : Evidence) :
    review check_b2c1eed80d09_8 e = .met ↔ fulfilled check_b2c1eed80d09_8 e :=
  met_iff check_b2c1eed80d09_8 e
example : tests check_b2c1eed80d09_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三条（节选）　市、县（市、区）人民政府和开发（度假）区管委会应当加强对城市管理综合行政执法工作的领导，
加强工作力度核对
-/
def check_e0b7f11ad147_3 : Rule := ⟨"市、县（市、区）人民政府和开发（度假）区管委会", .strengthen, "加强", "对城市管理综合行政执法工作的领导"⟩
theorem rule_e0b7f11ad147_3 (e : Evidence) :
    review check_e0b7f11ad147_3 e = .met ↔ fulfilled check_e0b7f11ad147_3 e :=
  met_iff check_e0b7f11ad147_3 e
example : tests check_e0b7f11ad147_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第六条（节选）　公民、法人和其他组织应当配合城市管理综合行政执法人员依法行使职权。
配合职责核对
-/
def check_e0b7f11ad147_6 : Rule := ⟨"公民、法人和其他组织", .assistance, "配合", "城市管理综合行政执法人员依法行使职权"⟩
theorem rule_e0b7f11ad147_6 (e : Evidence) :
    review check_e0b7f11ad147_6 e = .met ↔ fulfilled check_e0b7f11ad147_6 e :=
  met_iff check_e0b7f11ad147_6 e
example : tests check_e0b7f11ad147_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十条（节选）　编制城市轨道规划应当听取相关县（市、区）人民政府和社会各方意见，
听取职责核对
-/
def check_9fe057337e06_10 : Rule := ⟨"编制城市轨道规划", .procedure, "听取", "相关县（市、区）人民政府和社会各方意见"⟩
theorem rule_9fe057337e06_10 (e : Evidence) :
    review check_9fe057337e06_10 e = .met ↔ fulfilled check_9fe057337e06_10 e :=
  met_iff check_9fe057337e06_10 e
example : tests check_9fe057337e06_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十四条（节选）　城市轨道交通工程建设涉及供电、供水、供气、排水、通信等管线的，有关部门和产权单位应当配合城市轨道交通建设经营单位做好勘察、施工工作，
配合职责核对
-/
def check_9fe057337e06_14 : Rule := ⟨"城市轨道交通工程建设涉及供电、供水、供气、排水、通信等管线的，有关部门和产权单位", .assistance, "配合", "城市轨道交通建设经营单位做好勘察、施工工作"⟩
theorem rule_9fe057337e06_14 (e : Evidence) :
    review check_9fe057337e06_14 e = .met ↔ fulfilled check_9fe057337e06_14 e :=
  met_iff check_9fe057337e06_14 e
example : tests check_9fe057337e06_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十三条（节选）　有关行政管理部门、城市轨道交通建设经营单位应当配合相关部门及时对现场进行勘查、检验，
配合职责核对
-/
def check_9fe057337e06_53 : Rule := ⟨"有关行政管理部门、城市轨道交通建设经营单位", .assistance, "配合", "相关部门及时对现场进行勘查、检验"⟩
theorem rule_9fe057337e06_53 (e : Evidence) :
    review check_9fe057337e06_53 e = .met ↔ fulfilled check_9fe057337e06_53 e :=
  met_iff check_9fe057337e06_53 e
example : tests check_9fe057337e06_53 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十五条（节选）　司法行政部门应当指导有关人民调解委员会建立学生人身伤害事故纠纷调处中心，
指导职责核对
-/
def check_fe97ab6ebb28_15 : Rule := ⟨"司法行政部门", .assistance, "指导", "有关人民调解委员会建立学生人身伤害事故纠纷调处中心"⟩
theorem rule_fe97ab6ebb28_15 (e : Evidence) :
    review check_fe97ab6ebb28_15 e = .met ↔ fulfilled check_fe97ab6ebb28_15 e :=
  met_iff check_fe97ab6ebb28_15 e
example : tests check_fe97ab6ebb28_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十七条（节选）　市、县（市、区）人民政府、高新区、经开区、度假区、阳宗海风景区管委会应当加强安全生产执法体系和执法能力建设，
加强工作力度核对
-/
def check_805215e0c397_17 : Rule := ⟨"市、县（市、区）人民政府、高新区、经开区、度假区、阳宗海风景区管委会", .strengthen, "加强", "安全生产执法体系和执法能力建设"⟩
theorem rule_805215e0c397_17 (e : Evidence) :
    review check_805215e0c397_17 e = .met ↔ fulfilled check_805215e0c397_17 e :=
  met_iff check_805215e0c397_17 e
example : tests check_805215e0c397_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第七条（节选）　本市应当统筹发展公路、铁路、航空、水运、管道等运输方式，
统筹职责核对
-/
def check_fde551179e24_7 : Rule := ⟨"本市", .coordination, "统筹", "发展公路、铁路、航空、水运、管道等运输方式"⟩
theorem rule_fde551179e24_7 (e : Evidence) :
    review check_fde551179e24_7 e = .met ↔ fulfilled check_fde551179e24_7 e :=
  met_iff check_fde551179e24_7 e
example : tests check_fde551179e24_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第八条（节选）　本市应当推进油、气、电力保障基地建设，
推进职责核对
-/
def check_fde551179e24_8 : Rule := ⟨"本市", .promotion, "推进", "油、气、电力保障基地建设"⟩
theorem rule_fde551179e24_8 (e : Evidence) :
    review check_fde551179e24_8 e = .met ↔ fulfilled check_fde551179e24_8 e :=
  met_iff check_fde551179e24_8 e
example : tests check_fde551179e24_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第九条（节选）　本市应当推进物流基础设施及通道建设，
推进职责核对
-/
def check_fde551179e24_9 : Rule := ⟨"本市", .promotion, "推进", "物流基础设施及通道建设"⟩
theorem rule_fde551179e24_9 (e : Evidence) :
    review check_fde551179e24_9 e = .met ↔ fulfilled check_fde551179e24_9 e :=
  met_iff check_fde551179e24_9 e
example : tests check_fde551179e24_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十条（节选）　本市应当推进信息基础设施、重点领域云平台和大数据中心建设，
推进职责核对
-/
def check_fde551179e24_10 : Rule := ⟨"本市", .promotion, "推进", "信息基础设施、重点领域云平台和大数据中心建设"⟩
theorem rule_fde551179e24_10 (e : Evidence) :
    review check_fde551179e24_10 e = .met ↔ fulfilled check_fde551179e24_10 e :=
  met_iff check_fde551179e24_10 e
example : tests check_fde551179e24_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十九条（节选）　本市应当支持文化领域扩大开放，
支持职责核对
-/
def check_fde551179e24_19 : Rule := ⟨"本市", .assistance, "支持", "文化领域扩大开放"⟩
theorem rule_fde551179e24_19 (e : Evidence) :
    review check_fde551179e24_19 e = .met ↔ fulfilled check_fde551179e24_19 e :=
  met_iff check_fde551179e24_19 e
example : tests check_fde551179e24_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十九条（节选）　国家机关、社会团体、企事业单位和其他组织应当鼓励和支持本单位、本系统的人员参加志愿服务活动；
鼓励支持职责核对
-/
def check_1c29325dfb70_29 : Rule := ⟨"国家机关、社会团体、企事业单位和其他组织", .combined, "鼓励和支持", "本单位、本系统的人员参加志愿服务活动"⟩
theorem rule_1c29325dfb70_29 (e : Evidence) :
    review check_1c29325dfb70_29 e = .met ↔ fulfilled check_1c29325dfb70_29 e :=
  met_iff check_1c29325dfb70_29 e
example : tests check_1c29325dfb70_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十二条（节选）　市政设施管理单位应当加强日常检查，
加强工作力度核对
-/
def check_7299504fe63b_22 : Rule := ⟨"市政设施管理单位", .strengthen, "加强", "日常检查"⟩
theorem rule_7299504fe63b_22 (e : Evidence) :
    review check_7299504fe63b_22 e = .met ↔ fulfilled check_7299504fe63b_22 e :=
  met_iff check_7299504fe63b_22 e
example : tests check_7299504fe63b_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十二条（节选）　公共媒体应当加强对不文明行为的舆论监督，
加强工作力度核对
-/
def check_7299504fe63b_32 : Rule := ⟨"公共媒体", .strengthen, "加强", "对不文明行为的舆论监督"⟩
theorem rule_7299504fe63b_32 (e : Evidence) :
    review check_7299504fe63b_32 e = .met ↔ fulfilled check_7299504fe63b_32 e :=
  met_iff check_7299504fe63b_32 e
example : tests check_7299504fe63b_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加大对民办教育事业的投入力度，
加强工作力度核对
-/
def check_21dfa473474e_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对民办教育事业的投入力度"⟩
theorem rule_21dfa473474e_11 (e : Evidence) :
    review check_21dfa473474e_11 e = .met ↔ fulfilled check_21dfa473474e_11 e :=
  met_iff check_21dfa473474e_11 e
example : tests check_21dfa473474e_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十七条（节选）　市、县（市、区）人民政府及相关部门应当鼓励民营经济组织参与公共资源交易，
鼓励职责核对
-/
def check_f4e1f81339bd_17 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .promotion, "鼓励", "民营经济组织参与公共资源交易"⟩
theorem rule_f4e1f81339bd_17 (e : Evidence) :
    review check_f4e1f81339bd_17 e = .met ↔ fulfilled check_f4e1f81339bd_17 e :=
  met_iff check_f4e1f81339bd_17 e
example : tests check_f4e1f81339bd_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十条（节选）　市、县（市、区）人民政府应当组织有关部门和单位针对本行政区域内的灾害事故特点制定应急救援预案，
组织职责核对
-/
def check_30b2145e9465_40 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门和单位针对本行政区域内的灾害事故特点制定应急救援预案"⟩
theorem rule_30b2145e9465_40 (e : Evidence) :
    review check_30b2145e9465_40 e = .met ↔ fulfilled check_30b2145e9465_40 e :=
  met_iff check_30b2145e9465_40 e
example : tests check_30b2145e9465_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第十四条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当组织开展健康教育和健康促进工作，
组织开展职责核对
-/
def check_52a38d29d67c_14 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .combined, "组织开展", "健康教育和健康促进工作"⟩
theorem rule_52a38d29d67c_14 (e : Evidence) :
    review check_52a38d29d67c_14 e = .met ↔ fulfilled check_52a38d29d67c_14 e :=
  met_iff check_52a38d29d67c_14 e
example : tests check_52a38d29d67c_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第二十七条（节选）　市、县（市、区）人民政府重大经济、技术活动涉及知识产权的，活动组织者应当会同知识产权行政管理部门查验由申请单位提交的知识产权证明文件和有关方面提供的知识产权评估、评价报告。
会同职责核对
-/
def check_6932ab7639aa_27 : Rule := ⟨"市、县（市、区）人民政府重大经济、技术活动涉及知识产权的，活动组织者", .coordination, "会同", "知识产权行政管理部门查验由申请单位提交的知识产权证明文件和有关方面提供的知识产权评估、评价报告"⟩
theorem rule_6932ab7639aa_27 (e : Evidence) :
    review check_6932ab7639aa_27 e = .met ↔ fulfilled check_6932ab7639aa_27 e :=
  met_iff check_6932ab7639aa_27 e
example : tests check_6932ab7639aa_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十四条（节选）　各类展会的举办方和参展商应当加强知识产权保护，
加强工作力度核对
-/
def check_6932ab7639aa_34 : Rule := ⟨"各类展会的举办方和参展商", .strengthen, "加强", "知识产权保护"⟩
theorem rule_6932ab7639aa_34 (e : Evidence) :
    review check_6932ab7639aa_34 e = .met ↔ fulfilled check_6932ab7639aa_34 e :=
  met_iff check_6932ab7639aa_34 e
example : tests check_6932ab7639aa_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十六条（节选）　广告和印刷经营者应当配合知识产权行政管理部门的执法检查。
配合职责核对
-/
def check_6932ab7639aa_36 : Rule := ⟨"广告和印刷经营者", .assistance, "配合", "知识产权行政管理部门的执法检查"⟩
theorem rule_6932ab7639aa_36 (e : Evidence) :
    review check_6932ab7639aa_36 e = .met ↔ fulfilled check_6932ab7639aa_36 e :=
  met_iff check_6932ab7639aa_36 e
example : tests check_6932ab7639aa_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十条（节选）　赡养人的配偶应当协助赡养人履行赡养义务。
协助职责核对
-/
def check_5e3c948f57b0_10 : Rule := ⟨"赡养人的配偶", .assistance, "协助", "赡养人履行赡养义务"⟩
theorem rule_5e3c948f57b0_10 (e : Evidence) :
    review check_5e3c948f57b0_10 e = .met ↔ fulfilled check_5e3c948f57b0_10 e :=
  met_iff check_5e3c948f57b0_10 e
example : tests check_5e3c948f57b0_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当加大对农业和农村节能工作的资金投入，
加强工作力度核对
-/
def check_961704906fb9_29 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对农业和农村节能工作的资金投入"⟩
theorem rule_961704906fb9_29 (e : Evidence) :
    review check_961704906fb9_29 e = .met ↔ fulfilled check_961704906fb9_29 e :=
  met_iff check_961704906fb9_29 e
example : tests check_961704906fb9_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十条（节选）　度假区应当支持所在地的经济和社会发展，
支持职责核对
-/
def check_673143c14a88_10 : Rule := ⟨"度假区", .assistance, "支持", "所在地的经济和社会发展"⟩
theorem rule_673143c14a88_10 (e : Evidence) :
    review check_673143c14a88_10 e = .met ↔ fulfilled check_673143c14a88_10 e :=
  met_iff check_673143c14a88_10 e
example : tests check_673143c14a88_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十九条（节选）　管委会应当加强信息化建设，
加强工作力度核对
-/
def check_673143c14a88_19 : Rule := ⟨"管委会", .strengthen, "加强", "信息化建设"⟩
theorem rule_673143c14a88_19 (e : Evidence) :
    review check_673143c14a88_19 e = .met ↔ fulfilled check_673143c14a88_19 e :=
  met_iff check_673143c14a88_19 e
example : tests check_673143c14a88_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第四条（节选）　市属各部门及相关县（区）人民政府应当支持经开区的建设和发展。
支持职责核对
-/
def check_757eb7f43d28_4 : Rule := ⟨"市属各部门及相关县（区）人民政府", .assistance, "支持", "经开区的建设和发展"⟩
theorem rule_757eb7f43d28_4 (e : Evidence) :
    review check_757eb7f43d28_4 e = .met ↔ fulfilled check_757eb7f43d28_4 e :=
  met_iff check_757eb7f43d28_4 e
example : tests check_757eb7f43d28_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
