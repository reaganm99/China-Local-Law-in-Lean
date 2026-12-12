import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十六条（节选）　净月区管委会应当根据净月潭风景区总体规划和详细规划以及生态环境保护需要，建设机动车停车场。
根据实际情况办理
-/
def check_af72032b615f_16 : Rule := ⟨"净月区管委会", .circumstance, "根据净月潭风景区总体规划和详细规划以及生态环境保护需要", "建设机动车停车场"⟩
theorem rule_af72032b615f_16 (e : Evidence) :
    review check_af72032b615f_16 e = .missing ↔ gap check_af72032b615f_16 e :=
  gap_iff check_af72032b615f_16 e
example : tests check_af72032b615f_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第八条（节选）　市、县（市）区人民政府应当按照粮食安全责任制要求，承担保障本行政区域内粮食安全主体责任，
依明示要求办理
-/
def check_d99aee4c0f45_8 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照粮食安全责任制要求", "承担保障本行政区域内粮食安全主体责任"⟩
theorem rule_d99aee4c0f45_8 (e : Evidence) :
    review check_d99aee4c0f45_8 e = .missing ↔ gap check_d99aee4c0f45_8 e :=
  gap_iff check_d99aee4c0f45_8 e
example : tests check_d99aee4c0f45_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十三条（节选）　市、县（市）区人民政府应当按照国家、省有关规定，建立人才表彰奖励制度，
依明示要求办理
-/
def check_fd0676113048_43 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照国家、省有关规定", "建立人才表彰奖励制度"⟩
theorem rule_fd0676113048_43 (e : Evidence) :
    review check_fd0676113048_43 e = .missing ↔ gap check_fd0676113048_43 e :=
  gap_iff check_fd0676113048_43 e
example : tests check_fd0676113048_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第五十九条（节选）　市、县（市）区人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育机构、医疗机构、养老机构和托幼机构，
根据实际情况办理
-/
def check_45549668c7df_59 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育机构、医疗机构、养老机构和托幼机构"⟩
theorem rule_45549668c7df_59 (e : Evidence) :
    review check_45549668c7df_59 e = .missing ↔ gap check_45549668c7df_59 e :=
  gap_iff check_45549668c7df_59 e
example : tests check_45549668c7df_59 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四条（节选）　有关行政管理部门应当按照职责分工，依法做好公园管理的相关工作。
依明示要求办理
-/
def check_5dd8178d2b35_4 : Rule := ⟨"有关行政管理部门", .instruction, "按照职责分工", "依法做好公园管理的相关工作"⟩
theorem rule_5dd8178d2b35_4 (e : Evidence) :
    review check_5dd8178d2b35_4 e = .missing ↔ gap check_5dd8178d2b35_4 e :=
  gap_iff check_5dd8178d2b35_4 e
example : tests check_5dd8178d2b35_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十八条（节选）　民政、公安、城乡建设、卫生健康、市场监督管理等部门应当按照各自职责，依法受理有关养老服务投诉、举报，
依明示要求办理
-/
def check_1f7058b70cb9_78 : Rule := ⟨"民政、公安、城乡建设、卫生健康、市场监督管理等部门", .instruction, "按照各自职责", "依法受理有关养老服务投诉、举报"⟩
theorem rule_1f7058b70cb9_78 (e : Evidence) :
    review check_1f7058b70cb9_78 e = .missing ↔ gap check_1f7058b70cb9_78 e :=
  gap_iff check_1f7058b70cb9_78 e
example : tests check_1f7058b70cb9_78 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四条（节选）　制定法规应当依照法定的权限和程序，遵循宪法的基本原则，
依明示要求办理
-/
def check_3808b0159140_4 : Rule := ⟨"制定法规", .instruction, "依照法定的权限和程序", "遵循宪法的基本原则"⟩
theorem rule_3808b0159140_4 (e : Evidence) :
    review check_3808b0159140_4 e = .missing ↔ gap check_3808b0159140_4 e :=
  gap_iff check_3808b0159140_4 e
example : tests check_3808b0159140_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十六条（节选）　法制委员会应当根据分组会议审议的意见，提出审议结果的报告和法规草案表决稿，
根据实际情况办理
-/
def check_3808b0159140_26 : Rule := ⟨"法制委员会", .circumstance, "根据分组会议审议的意见", "提出审议结果的报告和法规草案表决稿"⟩
theorem rule_3808b0159140_26 (e : Evidence) :
    review check_3808b0159140_26 e = .missing ↔ gap check_3808b0159140_26 e :=
  gap_iff check_3808b0159140_26 e
example : tests check_3808b0159140_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十五条（节选）　家庭应当根据生活实际需求，合理采购食材，
根据实际情况办理
-/
def check_30883d445a01_15 : Rule := ⟨"家庭", .circumstance, "根据生活实际需求", "合理采购食材"⟩
theorem rule_30883d445a01_15 (e : Evidence) :
    review check_30883d445a01_15 e = .missing ↔ gap check_30883d445a01_15 e :=
  gap_iff check_30883d445a01_15 e
example : tests check_30883d445a01_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十三条（节选）　热电联产企业应当按照以热定电的原则，合理制定供热期热电联产机组的电力生产、供应计划，
依明示要求办理
-/
def check_50454684dd2d_13 : Rule := ⟨"热电联产企业", .instruction, "按照以热定电的原则", "合理制定供热期热电联产机组的电力生产、供应计划"⟩
theorem rule_50454684dd2d_13 (e : Evidence) :
    review check_50454684dd2d_13 e = .missing ↔ gap check_50454684dd2d_13 e :=
  gap_iff check_50454684dd2d_13 e
example : tests check_50454684dd2d_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十七条（节选）　市城市供热主管部门应当根据城市供热专项规划确定供热方案，明确建设项目的供热方式及热源等。
依明示要求办理
-/
def check_50454684dd2d_17 : Rule := ⟨"市城市供热主管部门", .instruction, "根据城市供热专项规划确定供热方案", "明确建设项目的供热方式及热源等"⟩
theorem rule_50454684dd2d_17 (e : Evidence) :
    review check_50454684dd2d_17 e = .missing ↔ gap check_50454684dd2d_17 e :=
  gap_iff check_50454684dd2d_17 e
example : tests check_50454684dd2d_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十七条（节选）　市、区人民政府应当按照国家有关规定，组织有关部门制定供热突发事件应急预案。
依明示要求办理
-/
def check_50454684dd2d_47 : Rule := ⟨"市、区人民政府", .instruction, "按照国家有关规定", "组织有关部门制定供热突发事件应急预案"⟩
theorem rule_50454684dd2d_47 (e : Evidence) :
    review check_50454684dd2d_47 e = .missing ↔ gap check_50454684dd2d_47 e :=
  gap_iff check_50454684dd2d_47 e
example : tests check_50454684dd2d_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第四条（节选）　房地产开发经营应当按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设，
依明示要求办理
-/
def check_f1305c0c50b3_4 : Rule := ⟨"房地产开发经营", .instruction, "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"⟩
theorem rule_f1305c0c50b3_4 (e : Evidence) :
    review check_f1305c0c50b3_4 e = .missing ↔ gap check_f1305c0c50b3_4 e :=
  gap_iff check_f1305c0c50b3_4 e
example : tests check_f1305c0c50b3_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十七条（节选）　市、县（市）区人民政府应当根据本行政区域内的安全生产状况和部门职责，明确部门监管范围，
依明示要求办理
-/
def check_df78ac8642fc_47 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据本行政区域内的安全生产状况和部门职责", "明确部门监管范围"⟩
theorem rule_df78ac8642fc_47 (e : Evidence) :
    review check_df78ac8642fc_47 e = .missing ↔ gap check_df78ac8642fc_47 e :=
  gap_iff check_df78ac8642fc_47 e
example : tests check_df78ac8642fc_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四条（节选）　市、县（市）、区人民政府有关部门应当按照职责分工，做好保障少数民族合法权益的工作。
依明示要求办理
-/
def check_0f14257b68c7_4 : Rule := ⟨"市、县（市）、区人民政府有关部门", .instruction, "按照职责分工", "做好保障少数民族合法权益的工作"⟩
theorem rule_0f14257b68c7_4 (e : Evidence) :
    review check_0f14257b68c7_4 e = .missing ↔ gap check_0f14257b68c7_4 e :=
  gap_iff check_0f14257b68c7_4 e
example : tests check_0f14257b68c7_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十八条（节选）　市、县(市)、双阳区、九台区人民政府应当根据降雨规律和暴雨内涝风险情况，开展常态化管网排查，
根据实际情况办理
-/
def check_232aed0c9b24_58 : Rule := ⟨"市、县(市)、双阳区、九台区人民政府", .circumstance, "根据降雨规律和暴雨内涝风险情况", "开展常态化管网排查"⟩
theorem rule_232aed0c9b24_58 (e : Evidence) :
    review check_232aed0c9b24_58 e = .missing ↔ gap check_232aed0c9b24_58 e :=
  gap_iff check_232aed0c9b24_58 e
example : tests check_232aed0c9b24_58 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第二十四条（节选）　国有博物馆、纪念馆、图书馆、文物保护研究所、高等院校等文物收藏单位，应当按照国家规定，建立馆藏文物的接收、鉴定、编目和档案制度，
依明示要求办理
-/
def check_5308d29a92f2_24 : Rule := ⟨"国有博物馆、纪念馆、图书馆、文物保护研究所、高等院校等文物收藏单位，", .instruction, "按照国家规定", "建立馆藏文物的接收、鉴定、编目和档案制度"⟩
theorem rule_5308d29a92f2_24 (e : Evidence) :
    review check_5308d29a92f2_24 e = .missing ↔ gap check_5308d29a92f2_24 e :=
  gap_iff check_5308d29a92f2_24 e
example : tests check_5308d29a92f2_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十条（节选）　市、县（市）区人民政府应当按照旅游发展规划，统筹完善旅游公共服务体系，
依明示要求办理
-/
def check_a355a167776d_40 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照旅游发展规划", "统筹完善旅游公共服务体系"⟩
theorem rule_a355a167776d_40 (e : Evidence) :
    review check_a355a167776d_40 e = .missing ↔ gap check_a355a167776d_40 e :=
  gap_iff check_a355a167776d_40 e
example : tests check_a355a167776d_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十二条（节选）　新建、改建、扩建的公共建筑、居住小区等，应当按照停车场的配建标准和设计规范，配套建设停车场。
依明示要求办理
-/
def check_a13915b9f595_12 : Rule := ⟨"新建、改建、扩建的公共建筑、居住小区等，", .instruction, "按照停车场的配建标准和设计规范", "配套建设停车场"⟩
theorem rule_a13915b9f595_12 (e : Evidence) :
    review check_a13915b9f595_12 e = .missing ↔ gap check_a13915b9f595_12 e :=
  gap_iff check_a13915b9f595_12 e
example : tests check_a13915b9f595_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十三条（节选）　市、县（市）、区人民政府应当根据档案安全保护工作的需要，统筹安排资金，
根据实际情况办理
-/
def check_9ee2f44c6a15_13 : Rule := ⟨"市、县（市）、区人民政府", .circumstance, "根据档案安全保护工作的需要", "统筹安排资金"⟩
theorem rule_9ee2f44c6a15_13 (e : Evidence) :
    review check_9ee2f44c6a15_13 e = .missing ↔ gap check_9ee2f44c6a15_13 e :=
  gap_iff check_9ee2f44c6a15_13 e
example : tests check_9ee2f44c6a15_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十九条（节选）　市、县（市）区人民政府应当根据气象灾害预警信息和气象灾害应急预案启动标准，及时作出启动应急预案的决定，
依明示要求办理
-/
def check_496f77c7568f_39 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据气象灾害预警信息和气象灾害应急预案启动标准", "及时作出启动应急预案的决定"⟩
theorem rule_496f77c7568f_39 (e : Evidence) :
    review check_496f77c7568f_39 e = .missing ↔ gap check_496f77c7568f_39 e :=
  gap_iff check_496f77c7568f_39 e
example : tests check_496f77c7568f_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十三条（节选）　市、县（市）区气象、应急管理、水务、农业农村、规划和自然资源、林业和园林、城乡建设等有关部门应当根据气象灾害发生的情况，加强对气象因素引发的衍生、次生灾害的联合监测，
根据实际情况办理
-/
def check_496f77c7568f_43 : Rule := ⟨"市、县（市）区气象、应急管理、水务、农业农村、规划和自然资源、林业和园林、城乡建设等有关部门", .circumstance, "根据气象灾害发生的情况", "加强对气象因素引发的衍生、次生灾害的联合监测"⟩
theorem rule_496f77c7568f_43 (e : Evidence) :
    review check_496f77c7568f_43 e = .missing ↔ gap check_496f77c7568f_43 e :=
  gap_iff check_496f77c7568f_43 e
example : tests check_496f77c7568f_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十八条（节选）　在五度以上二十度以下的坡耕地开垦种植农作物的，应当根据不同情况，修建截水沟、地埂植物带，
根据实际情况办理
-/
def check_1bdda1a1df97_18 : Rule := ⟨"在五度以上二十度以下的坡耕地开垦种植农作物的，", .circumstance, "根据不同情况", "修建截水沟、地埂植物带"⟩
theorem rule_1bdda1a1df97_18 (e : Evidence) :
    review check_1bdda1a1df97_18 e = .missing ↔ gap check_1bdda1a1df97_18 e :=
  gap_iff check_1bdda1a1df97_18 e
example : tests check_1bdda1a1df97_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第二十三条（节选）　市、县（市）区人民政府应当根据区域卫生规划，设置精神卫生医疗机构。
依明示要求办理
-/
def check_8107e6000256_23 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据区域卫生规划", "设置精神卫生医疗机构"⟩
theorem rule_8107e6000256_23 (e : Evidence) :
    review check_8107e6000256_23 e = .missing ↔ gap check_8107e6000256_23 e :=
  gap_iff check_8107e6000256_23 e
example : tests check_8107e6000256_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第七条（节选）　市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构和有关部门应当根据国家有关规定，建立健全统计数据质量责任制，
依明示要求办理
-/
def check_b878de13e74a_7 : Rule := ⟨"市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构和有关部门", .instruction, "根据国家有关规定", "建立健全统计数据质量责任制"⟩
theorem rule_b878de13e74a_7 (e : Evidence) :
    review check_b878de13e74a_7 e = .missing ↔ gap check_b878de13e74a_7 e :=
  gap_iff check_b878de13e74a_7 e
example : tests check_b878de13e74a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十三条（节选）　市、县（市）区人民政府应当根据统计工作需要，配备统计辅助调查人员。
根据实际情况办理
-/
def check_b878de13e74a_13 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据统计工作需要", "配备统计辅助调查人员"⟩
theorem rule_b878de13e74a_13 (e : Evidence) :
    review check_b878de13e74a_13 e = .missing ↔ gap check_b878de13e74a_13 e :=
  gap_iff check_b878de13e74a_13 e
example : tests check_b878de13e74a_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十条（节选）　市、县（市）区人民政府统计机构应当按照国家有关规定，加强与所在地国家统计调查机构间的工作衔接，
依明示要求办理
-/
def check_b878de13e74a_30 : Rule := ⟨"市、县（市）区人民政府统计机构", .instruction, "按照国家有关规定", "加强与所在地国家统计调查机构间的工作衔接"⟩
theorem rule_b878de13e74a_30 (e : Evidence) :
    review check_b878de13e74a_30 e = .missing ↔ gap check_b878de13e74a_30 e :=
  gap_iff check_b878de13e74a_30 e
example : tests check_b878de13e74a_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十九条（节选）　度假区管委会应当根据度假区旅游发展实际情况，建设相应的旅游公共基础设施，
根据实际情况办理
-/
def check_1be11c7ab170_19 : Rule := ⟨"度假区管委会", .circumstance, "根据度假区旅游发展实际情况", "建设相应的旅游公共基础设施"⟩
theorem rule_1be11c7ab170_19 (e : Evidence) :
    review check_1be11c7ab170_19 e = .missing ↔ gap check_1be11c7ab170_19 e :=
  gap_iff check_1be11c7ab170_19 e
example : tests check_1be11c7ab170_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第五条（节选）　高新区管委会应当根据市场需要，促进资源合理配置，
根据实际情况办理
-/
def check_4604e8b75234_5 : Rule := ⟨"高新区管委会", .circumstance, "根据市场需要", "促进资源合理配置"⟩
theorem rule_4604e8b75234_5 (e : Evidence) :
    review check_4604e8b75234_5 e = .missing ↔ gap check_4604e8b75234_5 e :=
  gap_iff check_4604e8b75234_5 e
example : tests check_4604e8b75234_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
