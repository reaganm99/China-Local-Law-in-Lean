import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十六条（节选）　市人民政府有关部门和滨海新区等相关区人民政府应当支持自贸试验区改革创新，
支持职责核对
-/
def check_fa197034e485_16 : Rule := ⟨"市人民政府有关部门和滨海新区等相关区人民政府", .assistance, "支持", "自贸试验区改革创新"⟩
theorem rule_fa197034e485_16 (e : Evidence) :
    review check_fa197034e485_16 e = .met ↔ fulfilled check_fa197034e485_16 e :=
  met_iff check_fa197034e485_16 e
example : tests check_fa197034e485_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十二条（节选）　自贸试验区应当配合国家有关部门实施外商投资国家安全审查工作。
配合职责核对
-/
def check_fa197034e485_62 : Rule := ⟨"自贸试验区", .assistance, "配合", "国家有关部门实施外商投资国家安全审查工作"⟩
theorem rule_fa197034e485_62 (e : Evidence) :
    review check_fa197034e485_62 e = .met ↔ fulfilled check_fa197034e485_62 e :=
  met_iff check_fa197034e485_62 e
example : tests check_fa197034e485_62 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三条（节选）　示范区建设应当推进自主创新，
推进职责核对
-/
def check_3a3560ea55e1_3 : Rule := ⟨"示范区建设", .promotion, "推进", "自主创新"⟩
theorem rule_3a3560ea55e1_3 (e : Evidence) :
    review check_3a3560ea55e1_3 e = .met ↔ fulfilled check_3a3560ea55e1_3 e :=
  met_iff check_3a3560ea55e1_3 e
example : tests check_3a3560ea55e1_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十四条（节选）　政府及相关部门应当支持企业在示范区开展技术创新、产业创新、业态创新、应用创新、商业模式创新等活动。
支持职责核对
-/
def check_3a3560ea55e1_14 : Rule := ⟨"政府及相关部门", .assistance, "支持", "企业在示范区开展技术创新、产业创新、业态创新、应用创新、商业模式创新等活动"⟩
theorem rule_3a3560ea55e1_14 (e : Evidence) :
    review check_3a3560ea55e1_14 e = .met ↔ fulfilled check_3a3560ea55e1_14 e :=
  met_iff check_3a3560ea55e1_14 e
example : tests check_3a3560ea55e1_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十七条（节选）　市知识产权部门、市场监管部门应当推动专利技术与标准的有效融合，
推动职责核对
-/
def check_2e1a026705c4_17 : Rule := ⟨"市知识产权部门、市场监管部门", .promotion, "推动", "专利技术与标准的有效融合"⟩
theorem rule_2e1a026705c4_17 (e : Evidence) :
    review check_2e1a026705c4_17 e = .met ↔ fulfilled check_2e1a026705c4_17 e :=
  met_iff check_2e1a026705c4_17 e
example : tests check_2e1a026705c4_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十二条（节选）　个体工商户应当参加所在区、县人民政府义务植树主管部门安排的义务植树劳动。
参加职责核对
-/
def check_89eb8488d368_12 : Rule := ⟨"个体工商户", .procedure, "参加", "所在区、县人民政府义务植树主管部门安排的义务植树劳动"⟩
theorem rule_89eb8488d368_12 (e : Evidence) :
    review check_89eb8488d368_12 e = .met ↔ fulfilled check_89eb8488d368_12 e :=
  met_iff check_89eb8488d368_12 e
example : tests check_89eb8488d368_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十二条（节选）　市和区人民政府应当统筹规划、建设、管护城乡道路以及垃圾污水处理、供水供电供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施，
统筹职责核对
-/
def check_a8975c7c9aa4_52 : Rule := ⟨"市和区人民政府", .coordination, "统筹", "规划、建设、管护城乡道路以及垃圾污水处理、供水供电供气、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施"⟩
theorem rule_a8975c7c9aa4_52 (e : Evidence) :
    review check_a8975c7c9aa4_52 e = .met ↔ fulfilled check_a8975c7c9aa4_52 e :=
  met_iff check_a8975c7c9aa4_52 e
example : tests check_a8975c7c9aa4_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第六条（节选）　机关、团体、部队、企业事业单位和居民委员会、村民委员会，应当协助红十字会宣传人体器官捐献的意义，
协助职责核对
-/
def check_d49b3a6daff5_6 : Rule := ⟨"机关、团体、部队、企业事业单位和居民委员会、村民委员会，", .assistance, "协助", "红十字会宣传人体器官捐献的意义"⟩
theorem rule_d49b3a6daff5_6 (e : Evidence) :
    review check_d49b3a6daff5_6 e = .met ↔ fulfilled check_d49b3a6daff5_6 e :=
  met_iff check_d49b3a6daff5_6 e
example : tests check_d49b3a6daff5_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十四条（节选）　市和区人民政府应当加强对家庭婴幼儿照护的支持和指导，
加强工作力度核对
-/
def check_a0fc0b3c2f55_24 : Rule := ⟨"市和区人民政府", .strengthen, "加强", "对家庭婴幼儿照护的支持和指导"⟩
theorem rule_a0fc0b3c2f55_24 (e : Evidence) :
    review check_a0fc0b3c2f55_24 e = .met ↔ fulfilled check_a0fc0b3c2f55_24 e :=
  met_iff check_a0fc0b3c2f55_24 e
example : tests check_a0fc0b3c2f55_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十六条（节选）　市和区人民政府应当推进人才工作信息化建设，
推进职责核对
-/
def check_78f151ec4977_46 : Rule := ⟨"市和区人民政府", .promotion, "推进", "人才工作信息化建设"⟩
theorem rule_78f151ec4977_46 (e : Evidence) :
    review check_78f151ec4977_46 e = .met ↔ fulfilled check_78f151ec4977_46 e :=
  met_iff check_78f151ec4977_46 e
example : tests check_78f151ec4977_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十九条（节选）　市人民代表大会常务委员会，应当加强对办理代表建议、批评和意见工作的监督。
加强工作力度核对
-/
def check_6d1388a5ca37_29 : Rule := ⟨"市人民代表大会常务委员会，", .strengthen, "加强", "对办理代表建议、批评和意见工作的监督"⟩
theorem rule_6d1388a5ca37_29 (e : Evidence) :
    review check_6d1388a5ca37_29 e = .met ↔ fulfilled check_6d1388a5ca37_29 e :=
  met_iff check_6d1388a5ca37_29 e
example : tests check_6d1388a5ca37_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十九条（节选）　专门委员会审议代表议案，应当邀请提议案代表列席会议、发表意见，
邀请职责核对
-/
def check_8b7fb74b7800_19 : Rule := ⟨"专门委员会审议代表议案，", .procedure, "邀请", "提议案代表列席会议、发表意见"⟩
theorem rule_8b7fb74b7800_19 (e : Evidence) :
    review check_8b7fb74b7800_19 e = .met ↔ fulfilled check_8b7fb74b7800_19 e :=
  met_iff check_8b7fb74b7800_19 e
example : tests check_8b7fb74b7800_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十条（节选）　常务委员会会议审议专门委员会关于代表议案的审议结果报告，应当邀请提议案代表列席会议。
邀请职责核对
-/
def check_8b7fb74b7800_20 : Rule := ⟨"常务委员会会议审议专门委员会关于代表议案的审议结果报告，", .procedure, "邀请", "提议案代表列席会议"⟩
theorem rule_8b7fb74b7800_20 (e : Evidence) :
    review check_8b7fb74b7800_20 e = .met ↔ fulfilled check_8b7fb74b7800_20 e :=
  met_iff check_8b7fb74b7800_20 e
example : tests check_8b7fb74b7800_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十二条（节选）　常务委员会会议审议有关机关办理情况的报告和再次办理情况的报告，应当邀请提议案代表列席会议。
邀请职责核对
-/
def check_8b7fb74b7800_22 : Rule := ⟨"常务委员会会议审议有关机关办理情况的报告和再次办理情况的报告，", .procedure, "邀请", "提议案代表列席会议"⟩
theorem rule_8b7fb74b7800_22 (e : Evidence) :
    review check_8b7fb74b7800_22 e = .met ↔ fulfilled check_8b7fb74b7800_22 e :=
  met_iff check_8b7fb74b7800_22 e
example : tests check_8b7fb74b7800_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第二十八条（节选）　对规范性文件进行审查，法制工作委员会、相关专委会、工作机构应当加强调查研究，
加强工作力度核对
-/
def check_0c36f6d1d318_28 : Rule := ⟨"对规范性文件进行审查，法制工作委员会、相关专委会、工作机构", .strengthen, "加强", "调查研究"⟩
theorem rule_0c36f6d1d318_28 (e : Evidence) :
    review check_0c36f6d1d318_28 e = .met ↔ fulfilled check_0c36f6d1d318_28 e :=
  met_iff check_0c36f6d1d318_28 e
example : tests check_0c36f6d1d318_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第十二条（节选）　常务委员会、专门委员会和常务委员会工作机构应当协助代表建立代表小组，
协助职责核对
-/
def check_a6680a482672_12 : Rule := ⟨"常务委员会、专门委员会和常务委员会工作机构", .assistance, "协助", "代表建立代表小组"⟩
theorem rule_a6680a482672_12 (e : Evidence) :
    review check_a6680a482672_12 e = .met ↔ fulfilled check_a6680a482672_12 e :=
  met_iff check_a6680a482672_12 e
example : tests check_a6680a482672_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第十三条（节选）　常务委员会应当推动代表之家、代表联络站等工作平台的建设，
推动职责核对
-/
def check_a6680a482672_13 : Rule := ⟨"常务委员会", .promotion, "推动", "代表之家、代表联络站等工作平台的建设"⟩
theorem rule_a6680a482672_13 (e : Evidence) :
    review check_a6680a482672_13 e = .met ↔ fulfilled check_a6680a482672_13 e :=
  met_iff check_a6680a482672_13 e
example : tests check_a6680a482672_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十二条（节选）　市人大常委会讨论、决定重大事项，应当加强调查研究，
加强工作力度核对
-/
def check_d4c2df3fc5cd_12 : Rule := ⟨"市人大常委会讨论、决定重大事项，", .strengthen, "加强", "调查研究"⟩
theorem rule_d4c2df3fc5cd_12 (e : Evidence) :
    review check_d4c2df3fc5cd_12 e = .met ↔ fulfilled check_d4c2df3fc5cd_12 e :=
  met_iff check_d4c2df3fc5cd_12 e
example : tests check_d4c2df3fc5cd_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十三条（节选）　市人大常委会讨论、决定重大事项，应当加强合法性审查，
加强工作力度核对
-/
def check_d4c2df3fc5cd_13 : Rule := ⟨"市人大常委会讨论、决定重大事项，", .strengthen, "加强", "合法性审查"⟩
theorem rule_d4c2df3fc5cd_13 (e : Evidence) :
    review check_d4c2df3fc5cd_13 e = .met ↔ fulfilled check_d4c2df3fc5cd_13 e :=
  met_iff check_d4c2df3fc5cd_13 e
example : tests check_d4c2df3fc5cd_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六条（节选）　各级人民政府和新闻媒体应当加强优化营商环境的法律、法规和政策措施的宣传，
加强工作力度核对
-/
def check_f1fa9058ea0b_6 : Rule := ⟨"各级人民政府和新闻媒体", .strengthen, "加强", "优化营商环境的法律、法规和政策措施的宣传"⟩
theorem rule_f1fa9058ea0b_6 (e : Evidence) :
    review check_f1fa9058ea0b_6 e = .met ↔ fulfilled check_f1fa9058ea0b_6 e :=
  met_iff check_f1fa9058ea0b_6 e
example : tests check_f1fa9058ea0b_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十七条（节选）　对依法进入破产程序的企业，有关部门和单位应当配合做好破产工作，
配合职责核对
-/
def check_f1fa9058ea0b_47 : Rule := ⟨"对依法进入破产程序的企业，有关部门和单位", .assistance, "配合", "做好破产工作"⟩
theorem rule_f1fa9058ea0b_47 (e : Evidence) :
    review check_f1fa9058ea0b_47 e = .met ↔ fulfilled check_f1fa9058ea0b_47 e :=
  met_iff check_f1fa9058ea0b_47 e
example : tests check_f1fa9058ea0b_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十一条（节选）　市和区县人民政府及其有关部门应当支持有条件的工业园区、科技园区等产业集聚区建立中小企业技术创新基地、产业化基地和科技企业孵化基地，
支持职责核对
-/
def check_fd08311c2ccb_31 : Rule := ⟨"市和区县人民政府及其有关部门", .assistance, "支持", "有条件的工业园区、科技园区等产业集聚区建立中小企业技术创新基地、产业化基地和科技企业孵化基地"⟩
theorem rule_fd08311c2ccb_31 (e : Evidence) :
    review check_fd08311c2ccb_31 e = .met ↔ fulfilled check_fd08311c2ccb_31 e :=
  met_iff check_fd08311c2ccb_31 e
example : tests check_fd08311c2ccb_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十三条（节选）　市和区县人民政府及其有关部门应当推进中小企业服务体系建设，
推进职责核对
-/
def check_fd08311c2ccb_43 : Rule := ⟨"市和区县人民政府及其有关部门", .promotion, "推进", "中小企业服务体系建设"⟩
theorem rule_fd08311c2ccb_43 (e : Evidence) :
    review check_fd08311c2ccb_43 e = .met ↔ fulfilled check_fd08311c2ccb_43 e :=
  met_iff check_fd08311c2ccb_43 e
example : tests check_fd08311c2ccb_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十六条（节选）　有关部门应当加强对中小企业统计指标数据的采集和动态监测，
加强工作力度核对
-/
def check_fd08311c2ccb_46 : Rule := ⟨"有关部门", .strengthen, "加强", "对中小企业统计指标数据的采集和动态监测"⟩
theorem rule_fd08311c2ccb_46 (e : Evidence) :
    review check_fd08311c2ccb_46 e = .met ↔ fulfilled check_fd08311c2ccb_46 e :=
  met_iff check_fd08311c2ccb_46 e
example : tests check_fd08311c2ccb_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第十四条（节选）　市和区人民政府及有关部门按照规定举办会展活动的，应当加大向社会购买服务的力度，
加强工作力度核对
-/
def check_cadd6af4b158_14 : Rule := ⟨"市和区人民政府及有关部门按照规定举办会展活动的，", .strengthen, "加大", "向社会购买服务的力度"⟩
theorem rule_cadd6af4b158_14 (e : Evidence) :
    review check_cadd6af4b158_14 e = .met ↔ fulfilled check_cadd6af4b158_14 e :=
  met_iff check_cadd6af4b158_14 e
example : tests check_cadd6af4b158_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十五条（节选）　工业和信息化、住房城乡建设、交通运输、文化和旅游、商务等部门应当支持会展基础设施以及交通、餐饮、住宿等配套设施建设。
支持职责核对
-/
def check_cadd6af4b158_25 : Rule := ⟨"工业和信息化、住房城乡建设、交通运输、文化和旅游、商务等部门", .assistance, "支持", "会展基础设施以及交通、餐饮、住宿等配套设施建设"⟩
theorem rule_cadd6af4b158_25 (e : Evidence) :
    review check_cadd6af4b158_25 e = .met ↔ fulfilled check_cadd6af4b158_25 e :=
  met_iff check_cadd6af4b158_25 e
example : tests check_cadd6af4b158_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十三条（节选）　本市各类中小企业公共服务平台应当加强对中小商业企业在市场开拓、管理咨询、融资担保等方面的服务和指导。
加强工作力度核对
-/
def check_40171d116b14_13 : Rule := ⟨"本市各类中小企业公共服务平台", .strengthen, "加强", "对中小商业企业在市场开拓、管理咨询、融资担保等方面的服务和指导"⟩
theorem rule_40171d116b14_13 (e : Evidence) :
    review check_40171d116b14_13 e = .met ↔ fulfilled check_40171d116b14_13 e :=
  met_iff check_40171d116b14_13 e
example : tests check_40171d116b14_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十条（节选）　市和相关区人民政府及有关部门应当鼓励和支持海水淡化产业共性技术公共服务平台和大型海水淡化试验场建设，
鼓励支持职责核对
-/
def check_7dd19bbaff8f_10 : Rule := ⟨"市和相关区人民政府及有关部门", .combined, "鼓励和支持", "海水淡化产业共性技术公共服务平台和大型海水淡化试验场建设"⟩
theorem rule_7dd19bbaff8f_10 (e : Evidence) :
    review check_7dd19bbaff8f_10 e = .met ↔ fulfilled check_7dd19bbaff8f_10 e :=
  met_iff check_7dd19bbaff8f_10 e
example : tests check_7dd19bbaff8f_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十四条（节选）　本市因地制宜推动符合相关标准的海水淡化水进入市政供水管网，水务部门应当加强对供水水质的监管，
加强工作力度核对
-/
def check_7dd19bbaff8f_14 : Rule := ⟨"本市因地制宜推动符合相关标准的海水淡化水进入市政供水管网，水务部门", .strengthen, "加强", "对供水水质的监管"⟩
theorem rule_7dd19bbaff8f_14 (e : Evidence) :
    review check_7dd19bbaff8f_14 e = .met ↔ fulfilled check_7dd19bbaff8f_14 e :=
  met_iff check_7dd19bbaff8f_14 e
example : tests check_7dd19bbaff8f_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十八条（节选）　公共体育场地设施的规划设计和竣工验收，应当征求本级人民政府体育主管部门意见。
征求职责核对
-/
def check_ccea61a72eec_28 : Rule := ⟨"公共体育场地设施的规划设计和竣工验收，", .procedure, "征求", "本级人民政府体育主管部门意见"⟩
theorem rule_ccea61a72eec_28 (e : Evidence) :
    review check_ccea61a72eec_28 e = .met ↔ fulfilled check_ccea61a72eec_28 e :=
  met_iff check_ccea61a72eec_28 e
example : tests check_ccea61a72eec_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第八条（节选）　市和区人民政府应当统筹城乡公共文化设施布局，
统筹职责核对
-/
def check_41fc1e2ce7db_8 : Rule := ⟨"市和区人民政府", .coordination, "统筹", "城乡公共文化设施布局"⟩
theorem rule_41fc1e2ce7db_8 (e : Evidence) :
    review check_41fc1e2ce7db_8 e = .met ↔ fulfilled check_41fc1e2ce7db_8 e :=
  met_iff check_41fc1e2ce7db_8 e
example : tests check_41fc1e2ce7db_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第七条（节选）　公共电信基础设施的运营者应当加强对公共电信基础设施的保护和管理，
加强工作力度核对
-/
def check_ee90328799ee_7 : Rule := ⟨"公共电信基础设施的运营者", .strengthen, "加强", "对公共电信基础设施的保护和管理"⟩
theorem rule_ee90328799ee_7 (e : Evidence) :
    review check_ee90328799ee_7 e = .met ↔ fulfilled check_ee90328799ee_7 e :=
  met_iff check_ee90328799ee_7 e
example : tests check_ee90328799ee_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五十条（节选）　本市省际公路建设项目应当统筹北京市、河北省的公路建设计划安排，
统筹职责核对
-/
def check_14204e7dde11_50 : Rule := ⟨"本市省际公路建设项目", .coordination, "统筹", "北京市、河北省的公路建设计划安排"⟩
theorem rule_14204e7dde11_50 (e : Evidence) :
    review check_14204e7dde11_50 e = .met ↔ fulfilled check_14204e7dde11_50 e :=
  met_iff check_14204e7dde11_50 e
example : tests check_14204e7dde11_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强养老服务宣传，
加强工作力度核对
-/
def check_c1f051990a50_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "养老服务宣传"⟩
theorem rule_c1f051990a50_8 (e : Evidence) :
    review check_c1f051990a50_8 e = .met ↔ fulfilled check_c1f051990a50_8 e :=
  met_iff check_c1f051990a50_8 e
example : tests check_c1f051990a50_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十条（节选）　人大街道工委应当加强制度建设，
加强工作力度核对
-/
def check_ce5d489fbbe3_10 : Rule := ⟨"人大街道工委", .strengthen, "加强", "制度建设"⟩
theorem rule_ce5d489fbbe3_10 (e : Evidence) :
    review check_ce5d489fbbe3_10 e = .met ↔ fulfilled check_ce5d489fbbe3_10 e :=
  met_iff check_ce5d489fbbe3_10 e
example : tests check_ce5d489fbbe3_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十条（节选）　各选区应当组织正式代表候选人与选民见面，
组织职责核对
-/
def check_6c08b68ed8d9_40 : Rule := ⟨"各选区", .coordination, "组织", "正式代表候选人与选民见面"⟩
theorem rule_6c08b68ed8d9_40 (e : Evidence) :
    review check_6c08b68ed8d9_40 e = .met ↔ fulfilled check_6c08b68ed8d9_40 e :=
  met_iff check_6c08b68ed8d9_40 e
example : tests check_6c08b68ed8d9_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第七条（节选）　患方当事人所在单位和居住地乡镇人民政府、街道办事处、居民委员会、村民委员会，应当配合做好医疗纠纷处置工作。
配合职责核对
-/
def check_d66391822e46_7 : Rule := ⟨"患方当事人所在单位和居住地乡镇人民政府、街道办事处、居民委员会、村民委员会，", .assistance, "配合", "做好医疗纠纷处置工作"⟩
theorem rule_d66391822e46_7 (e : Evidence) :
    review check_d66391822e46_7 e = .met ↔ fulfilled check_d66391822e46_7 e :=
  met_iff check_d66391822e46_7 e
example : tests check_d66391822e46_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十条（节选）　新闻媒体应当加强反食品浪费的宣传和舆论监督，
加强工作力度核对
-/
def check_6a6e1f1f0643_10 : Rule := ⟨"新闻媒体", .strengthen, "加强", "反食品浪费的宣传和舆论监督"⟩
theorem rule_6a6e1f1f0643_10 (e : Evidence) :
    review check_6a6e1f1f0643_10 e = .met ↔ fulfilled check_6a6e1f1f0643_10 e :=
  met_iff check_6a6e1f1f0643_10 e
example : tests check_6a6e1f1f0643_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十三条（节选）　单位食堂应当加强食品采购、储存、加工等环节的管理，
加强工作力度核对
-/
def check_6a6e1f1f0643_13 : Rule := ⟨"单位食堂", .strengthen, "加强", "食品采购、储存、加工等环节的管理"⟩
theorem rule_6a6e1f1f0643_13 (e : Evidence) :
    review check_6a6e1f1f0643_13 e = .met ↔ fulfilled check_6a6e1f1f0643_13 e :=
  met_iff check_6a6e1f1f0643_13 e
example : tests check_6a6e1f1f0643_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十二条（节选）　食品、餐饮行业协会等应当加强行业自律，
加强工作力度核对
-/
def check_6a6e1f1f0643_22 : Rule := ⟨"食品、餐饮行业协会等", .strengthen, "加强", "行业自律"⟩
theorem rule_6a6e1f1f0643_22 (e : Evidence) :
    review check_6a6e1f1f0643_22 e = .met ↔ fulfilled check_6a6e1f1f0643_22 e :=
  met_iff check_6a6e1f1f0643_22 e
example : tests check_6a6e1f1f0643_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十条（节选）　本市各级人民政府及其有关部门、街道办事处、居民委员会、村民委员会和新闻媒体应当加强土壤污染防治的宣传教育，
加强工作力度核对
-/
def check_3edf90c2581f_10 : Rule := ⟨"本市各级人民政府及其有关部门、街道办事处、居民委员会、村民委员会和新闻媒体", .strengthen, "加强", "土壤污染防治的宣传教育"⟩
theorem rule_3edf90c2581f_10 (e : Evidence) :
    review check_3edf90c2581f_10 e = .met ↔ fulfilled check_3edf90c2581f_10 e :=
  met_iff check_3edf90c2581f_10 e
example : tests check_3edf90c2581f_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十七条（节选）　未利用地、复垦土地等拟开垦为耕地的，农业农村部门应当会同生态环境、规划和自然资源部门进行土壤污染状况调查，
会同职责核对
-/
def check_3edf90c2581f_37 : Rule := ⟨"未利用地、复垦土地等拟开垦为耕地的，农业农村部门", .coordination, "会同", "生态环境、规划和自然资源部门进行土壤污染状况调查"⟩
theorem rule_3edf90c2581f_37 (e : Evidence) :
    review check_3edf90c2581f_37 e = .met ↔ fulfilled check_3edf90c2581f_37 e :=
  met_iff check_3edf90c2581f_37 e
example : tests check_3edf90c2581f_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十一条（节选）　专门委员会审议地方性法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_2f5eb3d9452c_11 : Rule := ⟨"专门委员会审议地方性法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_2f5eb3d9452c_11 (e : Evidence) :
    review check_2f5eb3d9452c_11 e = .met ↔ fulfilled check_2f5eb3d9452c_11 e :=
  met_iff check_2f5eb3d9452c_11 e
example : tests check_2f5eb3d9452c_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十五条（节选）　专门委员会审议地方性法规案时，应当邀请提案人列席会议，
邀请职责核对
-/
def check_2f5eb3d9452c_15 : Rule := ⟨"专门委员会审议地方性法规案时，", .procedure, "邀请", "提案人列席会议"⟩
theorem rule_2f5eb3d9452c_15 (e : Evidence) :
    review check_2f5eb3d9452c_15 e = .met ↔ fulfilled check_2f5eb3d9452c_15 e :=
  met_iff check_2f5eb3d9452c_15 e
example : tests check_2f5eb3d9452c_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十八条（节选）　常务委员会会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2f5eb3d9452c_28 : Rule := ⟨"常务委员会会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2f5eb3d9452c_28 (e : Evidence) :
    review check_2f5eb3d9452c_28 e = .met ↔ fulfilled check_2f5eb3d9452c_28 e :=
  met_iff check_2f5eb3d9452c_28 e
example : tests check_2f5eb3d9452c_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第九条（节选）　报刊、广播、电视及网络媒体应当加强金融法律、法规以及有关知识的公益宣传和舆论监督，
加强工作力度核对
-/
def check_c6df7d35eabf_9 : Rule := ⟨"报刊、广播、电视及网络媒体", .strengthen, "加强", "金融法律、法规以及有关知识的公益宣传和舆论监督"⟩
theorem rule_c6df7d35eabf_9 (e : Evidence) :
    review check_c6df7d35eabf_9 e = .met ↔ fulfilled check_c6df7d35eabf_9 e :=
  met_iff check_c6df7d35eabf_9 e
example : tests check_c6df7d35eabf_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十九条（节选）　编制本市城市总体规划、区总体规划，应当组织开展原总体规划实施评价和城市发展定位、人口规模及空间分布、各类建设用地需求、生态环境保护、城市特色等相关专题研究，
组织开展职责核对
-/
def check_c2f1437f4504_19 : Rule := ⟨"编制本市城市总体规划、区总体规划，", .combined, "组织开展", "原总体规划实施评价和城市发展定位、人口规模及空间分布、各类建设用地需求、生态环境保护、城市特色等相关专题研究"⟩
theorem rule_c2f1437f4504_19 (e : Evidence) :
    review check_c2f1437f4504_19 e = .met ↔ fulfilled check_c2f1437f4504_19 e :=
  met_iff check_c2f1437f4504_19 e
example : tests check_c2f1437f4504_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十九条（节选）　市和区人民政府应当组织有关部门、单位采取相应的预防治理措施，
组织职责核对
-/
def check_4973dc53ebc4_19 : Rule := ⟨"市和区人民政府", .coordination, "组织", "有关部门、单位采取相应的预防治理措施"⟩
theorem rule_4973dc53ebc4_19 (e : Evidence) :
    review check_4973dc53ebc4_19 e = .met ↔ fulfilled check_4973dc53ebc4_19 e :=
  met_iff check_4973dc53ebc4_19 e
example : tests check_4973dc53ebc4_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第九条（节选）　国家机关、企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户等用人单位及其职工，应当参加职工基本医疗保险。
参加职责核对
-/
def check_83ad3ddb4c04_9 : Rule := ⟨"国家机关、企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户等用人单位及其职工，", .procedure, "参加", "职工基本医疗保险"⟩
theorem rule_83ad3ddb4c04_9 (e : Evidence) :
    review check_83ad3ddb4c04_9 e = .met ↔ fulfilled check_83ad3ddb4c04_9 e :=
  met_iff check_83ad3ddb4c04_9 e
example : tests check_83ad3ddb4c04_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十五条（节选）　市医疗保障行政部门应当会同市财政等有关部门及时提出职工基本医疗保险费费率、城乡居民基本医疗保险缴费标准和政府补助标准的具体方案和调整方案，
会同职责核对
-/
def check_83ad3ddb4c04_15 : Rule := ⟨"市医疗保障行政部门", .coordination, "会同", "市财政等有关部门及时提出职工基本医疗保险费费率、城乡居民基本医疗保险缴费标准和政府补助标准的具体方案和调整方案"⟩
theorem rule_83ad3ddb4c04_15 (e : Evidence) :
    review check_83ad3ddb4c04_15 e = .met ↔ fulfilled check_83ad3ddb4c04_15 e :=
  met_iff check_83ad3ddb4c04_15 e
example : tests check_83ad3ddb4c04_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十二条（节选）　市和区人民政府组织编制国土空间规划时，应当征求宗教事务部门意见，
征求职责核对
-/
def check_8b3b780d39d7_12 : Rule := ⟨"市和区人民政府组织编制国土空间规划时，", .procedure, "征求", "宗教事务部门意见"⟩
theorem rule_8b3b780d39d7_12 (e : Evidence) :
    review check_8b3b780d39d7_12 e = .met ↔ fulfilled check_8b3b780d39d7_12 e :=
  met_iff check_8b3b780d39d7_12 e
example : tests check_8b3b780d39d7_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十八条（节选）　宗教活动场所应当加强内部管理，
加强工作力度核对
-/
def check_8b3b780d39d7_18 : Rule := ⟨"宗教活动场所", .strengthen, "加强", "内部管理"⟩
theorem rule_8b3b780d39d7_18 (e : Evidence) :
    review check_8b3b780d39d7_18 e = .met ↔ fulfilled check_8b3b780d39d7_18 e :=
  met_iff check_8b3b780d39d7_18 e
example : tests check_8b3b780d39d7_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十四条（节选）　乡、民族乡、镇的人民代表大会代表应当参加上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训。
参加职责核对
-/
def check_05ecc0f8c64e_44 : Rule := ⟨"乡、民族乡、镇的人民代表大会代表", .procedure, "参加", "上级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团组织的代表履职学习培训"⟩
theorem rule_05ecc0f8c64e_44 (e : Evidence) :
    review check_05ecc0f8c64e_44 e = .met ↔ fulfilled check_05ecc0f8c64e_44 e :=
  met_iff check_05ecc0f8c64e_44 e
example : tests check_05ecc0f8c64e_44 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十四条（节选）　市和区总工会应当参加同级劳动人事争议仲裁工作。
参加职责核对
-/
def check_e3ecc4fc9aeb_24 : Rule := ⟨"市和区总工会", .procedure, "参加", "同级劳动人事争议仲裁工作"⟩
theorem rule_e3ecc4fc9aeb_24 (e : Evidence) :
    review check_e3ecc4fc9aeb_24 e = .met ↔ fulfilled check_e3ecc4fc9aeb_24 e :=
  met_iff check_e3ecc4fc9aeb_24 e
example : tests check_e3ecc4fc9aeb_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十九条（节选）　各级林业行政主管部门应当组织森林清查，
组织职责核对
-/
def check_2e2c415bb730_19 : Rule := ⟨"各级林业行政主管部门", .coordination, "组织", "森林清查"⟩
theorem rule_2e2c415bb730_19 (e : Evidence) :
    review check_2e2c415bb730_19 e = .met ↔ fulfilled check_2e2c415bb730_19 e :=
  met_iff check_2e2c415bb730_19 e
example : tests check_2e2c415bb730_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十六条（节选）　报刊、广播、电视、网络媒体等应当加强家庭医生签约服务的宣传，
加强工作力度核对
-/
def check_6fb6a990c229_16 : Rule := ⟨"报刊、广播、电视、网络媒体等", .strengthen, "加强", "家庭医生签约服务的宣传"⟩
theorem rule_6fb6a990c229_16 (e : Evidence) :
    review check_6fb6a990c229_16 e = .met ↔ fulfilled check_6fb6a990c229_16 e :=
  met_iff check_6fb6a990c229_16 e
example : tests check_6fb6a990c229_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十七条（节选）　新闻媒体应当加强劳动法律、法规的宣传，
加强工作力度核对
-/
def check_6583d99f1c45_27 : Rule := ⟨"新闻媒体", .strengthen, "加强", "劳动法律、法规的宣传"⟩
theorem rule_6583d99f1c45_27 (e : Evidence) :
    review check_6583d99f1c45_27 e = .met ↔ fulfilled check_6583d99f1c45_27 e :=
  met_iff check_6583d99f1c45_27 e
example : tests check_6583d99f1c45_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十二条（节选）　城市照明应当统筹兼顾功能照明与景观照明，
统筹职责核对
-/
def check_d33e5e249ba3_22 : Rule := ⟨"城市照明", .coordination, "统筹", "兼顾功能照明与景观照明"⟩
theorem rule_d33e5e249ba3_22 (e : Evidence) :
    review check_d33e5e249ba3_22 e = .met ↔ fulfilled check_d33e5e249ba3_22 e :=
  met_iff check_d33e5e249ba3_22 e
example : tests check_d33e5e249ba3_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十四条（节选）　需要配套设置景观照明设施的项目，规划资源部门在审查建设工程设计方案时，应当征求城市管理部门意见。
征求职责核对
-/
def check_d33e5e249ba3_24 : Rule := ⟨"需要配套设置景观照明设施的项目，规划资源部门在审查建设工程设计方案时，", .procedure, "征求", "城市管理部门意见"⟩
theorem rule_d33e5e249ba3_24 (e : Evidence) :
    review check_d33e5e249ba3_24 e = .met ↔ fulfilled check_d33e5e249ba3_24 e :=
  met_iff check_d33e5e249ba3_24 e
example : tests check_d33e5e249ba3_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十八条（节选）　需要配套建设环境卫生设施的项目，规划资源部门在审查建设工程设计方案时，应当征求城市管理部门意见。
征求职责核对
-/
def check_d33e5e249ba3_48 : Rule := ⟨"需要配套建设环境卫生设施的项目，规划资源部门在审查建设工程设计方案时，", .procedure, "征求", "城市管理部门意见"⟩
theorem rule_d33e5e249ba3_48 (e : Evidence) :
    review check_d33e5e249ba3_48 e = .met ↔ fulfilled check_d33e5e249ba3_48 e :=
  met_iff check_d33e5e249ba3_48 e
example : tests check_d33e5e249ba3_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十二条（节选）　人力资源和社会保障部门应当会同有关部门通过广播、电视、报刊、互联网等媒体对京津冀一卡通的政策措施、应用场景和使用方式等进行宣传，
会同职责核对
-/
def check_40bc20663135_22 : Rule := ⟨"人力资源和社会保障部门", .coordination, "会同有关部门", "通过广播、电视、报刊、互联网等媒体对京津冀一卡通的政策措施、应用场景和使用方式等进行宣传"⟩
theorem rule_40bc20663135_22 (e : Evidence) :
    review check_40bc20663135_22 e = .met ↔ fulfilled check_40bc20663135_22 e :=
  met_iff check_40bc20663135_22 e
example : tests check_40bc20663135_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十四条（节选）　市有关部门、滨海新区人民政府和天津港集团等应当加强港区道路、给排水、供热、能源输送、污水处理、垃圾处理等公共服务配套设施建设及维护，
加强工作力度核对
-/
def check_72f30b0c0fa3_14 : Rule := ⟨"市有关部门、滨海新区人民政府和天津港集团等", .strengthen, "加强", "港区道路、给排水、供热、能源输送、污水处理、垃圾处理等公共服务配套设施建设及维护"⟩
theorem rule_72f30b0c0fa3_14 (e : Evidence) :
    review check_72f30b0c0fa3_14 e = .met ↔ fulfilled check_72f30b0c0fa3_14 e :=
  met_iff check_72f30b0c0fa3_14 e
example : tests check_72f30b0c0fa3_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十条（节选）　市口岸服务、交通运输等部门应当配合海关、海事、边检等国家驻津机构在天津口岸实施监管制度创新，
配合职责核对
-/
def check_72f30b0c0fa3_40 : Rule := ⟨"市口岸服务、交通运输等部门", .assistance, "配合", "海关、海事、边检等国家驻津机构在天津口岸实施监管制度创新"⟩
theorem rule_72f30b0c0fa3_40 (e : Evidence) :
    review check_72f30b0c0fa3_40 e = .met ↔ fulfilled check_72f30b0c0fa3_40 e :=
  met_iff check_72f30b0c0fa3_40 e
example : tests check_72f30b0c0fa3_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第六条（节选）　各级人民政府及其文物、教育等部门以及报刊、广播、电视、网络等媒体，应当加强文物保护法律、法规和优秀历史文化遗产保护的宣传教育工作，
加强工作力度核对
-/
def check_1168d93fa383_6 : Rule := ⟨"各级人民政府及其文物、教育等部门以及报刊、广播、电视、网络等媒体，", .strengthen, "加强", "文物保护法律、法规和优秀历史文化遗产保护的宣传教育工作"⟩
theorem rule_1168d93fa383_6 (e : Evidence) :
    review check_1168d93fa383_6 e = .met ↔ fulfilled check_1168d93fa383_6 e :=
  met_iff check_1168d93fa383_6 e
example : tests check_1168d93fa383_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十二条（节选）　有关部门在编制和调整与旅游业发展相关的规划时，应当征求同级文化和旅游部门意见，
征求职责核对
-/
def check_5945dc7423fb_12 : Rule := ⟨"有关部门在编制和调整与旅游业发展相关的规划时，", .procedure, "征求", "同级文化和旅游部门意见"⟩
theorem rule_5945dc7423fb_12 (e : Evidence) :
    review check_5945dc7423fb_12 e = .met ↔ fulfilled check_5945dc7423fb_12 e :=
  met_iff check_5945dc7423fb_12 e
example : tests check_5945dc7423fb_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十六条（节选）　商务、体育、交通运输等部门在组织重大经贸、会展、体育等活动中，应当协同配合文化和旅游部门进行旅游形象推广工作。
协同职责核对
-/
def check_5945dc7423fb_26 : Rule := ⟨"商务、体育、交通运输等部门在组织重大经贸、会展、体育等活动中，", .coordination, "协同", "配合文化和旅游部门进行旅游形象推广工作"⟩
theorem rule_5945dc7423fb_26 (e : Evidence) :
    review check_5945dc7423fb_26 e = .met ↔ fulfilled check_5945dc7423fb_26 e :=
  met_iff check_5945dc7423fb_26 e
example : tests check_5945dc7423fb_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第六条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他团体和组织，应当协助各级人民政府及有关部门、人民法院、人民检察院，
协助职责核对
-/
def check_e3984df81cb9_6 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他团体和组织，", .assistance, "协助", "各级人民政府及有关部门、人民法院、人民检察院"⟩
theorem rule_e3984df81cb9_6 (e : Evidence) :
    review check_e3984df81cb9_6 e = .met ↔ fulfilled check_e3984df81cb9_6 e :=
  met_iff check_e3984df81cb9_6 e
example : tests check_e3984df81cb9_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_e3984df81cb9_50 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_e3984df81cb9_50 (e : Evidence) :
    review check_e3984df81cb9_50 e = .met ↔ fulfilled check_e3984df81cb9_50 e :=
  met_iff check_e3984df81cb9_50 e
example : tests check_e3984df81cb9_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十二条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等人民团体、有关社会组织以及基层群众性自治组织，应当协助有关部门做好未成年人网络保护工作，
协助职责核对
-/
def check_e3984df81cb9_52 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等人民团体、有关社会组织以及基层群众性自治组织，", .assistance, "协助", "有关部门做好未成年人网络保护工作"⟩
theorem rule_e3984df81cb9_52 (e : Evidence) :
    review check_e3984df81cb9_52 e = .met ↔ fulfilled check_e3984df81cb9_52 e :=
  met_iff check_e3984df81cb9_52 e
example : tests check_e3984df81cb9_52 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十一条（节选）　市和区档案主管部门应当会同相关主管部门、档案馆建立健全本行政区域内重大活动和突发事件档案的收集、整理、保护、利用工作机制，
会同职责核对
-/
def check_a01d2347a516_21 : Rule := ⟨"市和区档案主管部门", .coordination, "会同", "相关主管部门、档案馆建立健全本行政区域内重大活动和突发事件档案的收集、整理、保护、利用工作机制"⟩
theorem rule_a01d2347a516_21 (e : Evidence) :
    review check_a01d2347a516_21 e = .met ↔ fulfilled check_a01d2347a516_21 e :=
  met_iff check_a01d2347a516_21 e
example : tests check_a01d2347a516_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十二条（节选）　市和区档案主管部门应当加强对档案开放审核工作的统筹协调。
加强工作力度核对
-/
def check_a01d2347a516_32 : Rule := ⟨"市和区档案主管部门", .strengthen, "加强", "对档案开放审核工作的统筹协调"⟩
theorem rule_a01d2347a516_32 (e : Evidence) :
    review check_a01d2347a516_32 e = .met ↔ fulfilled check_a01d2347a516_32 e :=
  met_iff check_a01d2347a516_32 e
example : tests check_a01d2347a516_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十七条（节选）　国家档案馆应当加强馆藏档案开发利用，
加强工作力度核对
-/
def check_a01d2347a516_37 : Rule := ⟨"国家档案馆", .strengthen, "加强", "馆藏档案开发利用"⟩
theorem rule_a01d2347a516_37 (e : Evidence) :
    review check_a01d2347a516_37 e = .met ↔ fulfilled check_a01d2347a516_37 e :=
  met_iff check_a01d2347a516_37 e
example : tests check_a01d2347a516_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第九条（节选）　各级人民政府、残疾人联合会应当鼓励和支持社会各界为残疾人提供捐助和服务、开展志愿者助残等公益活动。
鼓励支持职责核对
-/
def check_f1feda06fcc4_9 : Rule := ⟨"各级人民政府、残疾人联合会", .combined, "鼓励和支持", "社会各界为残疾人提供捐助和服务、开展志愿者助残等公益活动"⟩
theorem rule_f1feda06fcc4_9 (e : Evidence) :
    review check_f1feda06fcc4_9 e = .met ↔ fulfilled check_f1feda06fcc4_9 e :=
  met_iff check_f1feda06fcc4_9 e
example : tests check_f1feda06fcc4_9 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十二条（节选）　市人民政府及其有关部门应当鼓励具备条件的普通高等学校和高等职业学校开设适合残疾人的专业，
鼓励职责核对
-/
def check_f1feda06fcc4_22 : Rule := ⟨"市人民政府及其有关部门", .promotion, "鼓励", "具备条件的普通高等学校和高等职业学校开设适合残疾人的专业"⟩
theorem rule_f1feda06fcc4_22 (e : Evidence) :
    review check_f1feda06fcc4_22 e = .met ↔ fulfilled check_f1feda06fcc4_22 e :=
  met_iff check_f1feda06fcc4_22 e
example : tests check_f1feda06fcc4_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第二十四条（节选）　规划和建设项目应当统筹考虑气候资源状况和可利用程度。
统筹职责核对
-/
def check_b1d0296d60e2_24 : Rule := ⟨"规划和建设项目", .coordination, "统筹", "考虑气候资源状况和可利用程度"⟩
theorem rule_b1d0296d60e2_24 (e : Evidence) :
    review check_b1d0296d60e2_24 e = .met ↔ fulfilled check_b1d0296d60e2_24 e :=
  met_iff check_b1d0296d60e2_24 e
example : tests check_b1d0296d60e2_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十三条（节选）　市和区、县人民政府、有关部门和单位，应当加强对机场、港口、高速公路、航道、渔场等重要场所和交通要道的大雾、霾的监测设施建设，
加强工作力度核对
-/
def check_33053375771f_13 : Rule := ⟨"市和区、县人民政府、有关部门和单位，", .strengthen, "加强", "对机场、港口、高速公路、航道、渔场等重要场所和交通要道的大雾、霾的监测设施建设"⟩
theorem rule_33053375771f_13 (e : Evidence) :
    review check_33053375771f_13 e = .met ↔ fulfilled check_33053375771f_13 e :=
  met_iff check_33053375771f_13 e
example : tests check_33053375771f_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十六条（节选）　市和区、县人民政府有关部门在编制城乡规划中，应当统筹考虑气候可行性和气象灾害的风险性，
统筹职责核对
-/
def check_33053375771f_16 : Rule := ⟨"市和区、县人民政府有关部门在编制城乡规划中，", .coordination, "统筹", "考虑气候可行性和气象灾害的风险性"⟩
theorem rule_33053375771f_16 (e : Evidence) :
    review check_33053375771f_16 e = .met ↔ fulfilled check_33053375771f_16 e :=
  met_iff check_33053375771f_16 e
example : tests check_33053375771f_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十四条（节选）　气象灾害应急预案启动后，市和区、县气象主管机构应当组织所属的气象台站对灾害性天气进行跟踪监测，
组织职责核对
-/
def check_33053375771f_24 : Rule := ⟨"气象灾害应急预案启动后，市和区、县气象主管机构", .coordination, "组织", "所属的气象台站对灾害性天气进行跟踪监测"⟩
theorem rule_33053375771f_24 (e : Evidence) :
    review check_33053375771f_24 e = .met ↔ fulfilled check_33053375771f_24 e :=
  met_iff check_33053375771f_24 e
example : tests check_33053375771f_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十五条（节选）　发现永定河干流邵七堤断面流量持续低于预警流量，可能造成永定河干流断流时，市水行政主管部门应当配合海河流域管理机构实施应急调度。
配合职责核对
-/
def check_1565e1b7abde_55 : Rule := ⟨"发现永定河干流邵七堤断面流量持续低于预警流量，可能造成永定河干流断流时，市水行政主管部门", .assistance, "配合", "海河流域管理机构实施应急调度"⟩
theorem rule_1565e1b7abde_55 (e : Evidence) :
    review check_1565e1b7abde_55 e = .met ↔ fulfilled check_1565e1b7abde_55 e :=
  met_iff check_1565e1b7abde_55 e
example : tests check_1565e1b7abde_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十三条（节选）　对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，市规划资源主管部门应当会同有关部门约谈该区人民政府的主要负责人。
会同职责核对
-/
def check_39ebd596ca3b_43 : Rule := ⟨"对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，市规划资源主管部门", .coordination, "会同有关部门", "约谈该区人民政府的主要负责人"⟩
theorem rule_39ebd596ca3b_43 (e : Evidence) :
    review check_39ebd596ca3b_43 e = .met ↔ fulfilled check_39ebd596ca3b_43 e :=
  met_iff check_39ebd596ca3b_43 e
example : tests check_39ebd596ca3b_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第九条（节选）　各级机关、人民团体、企业事业单位、基层群众性自治组织等应当加强矛盾纠纷化解法治宣传教育，
加强工作力度核对
-/
def check_2aa8d306f41a_9 : Rule := ⟨"各级机关、人民团体、企业事业单位、基层群众性自治组织等", .strengthen, "加强", "矛盾纠纷化解法治宣传教育"⟩
theorem rule_2aa8d306f41a_9 (e : Evidence) :
    review check_2aa8d306f41a_9 e = .met ↔ fulfilled check_2aa8d306f41a_9 e :=
  met_iff check_2aa8d306f41a_9 e
example : tests check_2aa8d306f41a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六条（节选）　本市在地方立法、政策制定、规划编制、项目布局中，应当统筹考虑碳达峰、碳中和目标，
统筹职责核对
-/
def check_c4127df071bb_6 : Rule := ⟨"本市在地方立法、政策制定、规划编制、项目布局中，", .coordination, "统筹", "考虑碳达峰、碳中和目标"⟩
theorem rule_c4127df071bb_6 (e : Evidence) :
    review check_c4127df071bb_6 e = .met ↔ fulfilled check_c4127df071bb_6 e :=
  met_iff check_c4127df071bb_6 e
example : tests check_c4127df071bb_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十六条（节选）　交通运输、城市管理、邮政等部门应当推动公共交通、物流、环卫、邮政、快递等行业机动车船新能源替代工作。
推动职责核对
-/
def check_c4127df071bb_46 : Rule := ⟨"交通运输、城市管理、邮政等部门", .promotion, "推动", "公共交通、物流、环卫、邮政、快递等行业机动车船新能源替代工作"⟩
theorem rule_c4127df071bb_46 (e : Evidence) :
    review check_c4127df071bb_46 e = .met ↔ fulfilled check_c4127df071bb_46 e :=
  met_iff check_c4127df071bb_46 e
example : tests check_c4127df071bb_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十六条（节选）　市和区人民政府应当推动各类应急救援队伍之间的合作，
推动职责核对
-/
def check_17aebc376d83_26 : Rule := ⟨"市和区人民政府", .promotion, "推动", "各类应急救援队伍之间的合作"⟩
theorem rule_17aebc376d83_26 (e : Evidence) :
    review check_17aebc376d83_26 e = .met ↔ fulfilled check_17aebc376d83_26 e :=
  met_iff check_17aebc376d83_26 e
example : tests check_17aebc376d83_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第七条（节选）　新闻媒体应当加强绿化科学知识、绿化法律法规和建设生态宜居城市的宣传工作，
加强工作力度核对
-/
def check_99faa2112e8c_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "绿化科学知识、绿化法律法规和建设生态宜居城市的宣传工作"⟩
theorem rule_99faa2112e8c_7 (e : Evidence) :
    review check_99faa2112e8c_7 e = .met ↔ fulfilled check_99faa2112e8c_7 e :=
  met_iff check_99faa2112e8c_7 e
example : tests check_99faa2112e8c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第六条（节选）　在绿色生态屏障一级管控区内，应当统筹生态廊道、农田、林地、湿地、河道等空间布局，
统筹职责核对
-/
def check_61ba3e15cbbf_6 : Rule := ⟨"在绿色生态屏障一级管控区内，", .coordination, "统筹", "生态廊道、农田、林地、湿地、河道等空间布局"⟩
theorem rule_61ba3e15cbbf_6 (e : Evidence) :
    review check_61ba3e15cbbf_6 e = .met ↔ fulfilled check_61ba3e15cbbf_6 e :=
  met_iff check_61ba3e15cbbf_6 e
example : tests check_61ba3e15cbbf_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第八条（节选）　绿色生态屏障一级管控区内应当加强对林地、湿地等生态保护区域人员进出、车辆通行的组织引导。
加强工作力度核对
-/
def check_61ba3e15cbbf_8 : Rule := ⟨"绿色生态屏障一级管控区内", .strengthen, "加强", "对林地、湿地等生态保护区域人员进出、车辆通行的组织引导"⟩
theorem rule_61ba3e15cbbf_8 (e : Evidence) :
    review check_61ba3e15cbbf_8 e = .met ↔ fulfilled check_61ba3e15cbbf_8 e :=
  met_iff check_61ba3e15cbbf_8 e
example : tests check_61ba3e15cbbf_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十九条（节选）　提供生成式人工智能服务的网络数据处理者应当加强对训练数据和训练数据处理活动的安全管理，
加强工作力度核对
-/
def check_b60a6dd5fd31_29 : Rule := ⟨"提供生成式人工智能服务的网络数据处理者", .strengthen, "加强", "对训练数据和训练数据处理活动的安全管理"⟩
theorem rule_b60a6dd5fd31_29 (e : Evidence) :
    review check_b60a6dd5fd31_29 e = .met ↔ fulfilled check_b60a6dd5fd31_29 e :=
  met_iff check_b60a6dd5fd31_29 e
example : tests check_b60a6dd5fd31_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第十条（节选）　市教育部门、科技部门应当引导高等职业学校和实施职业教育的普通高等学校将企业生产一线实际需求作为工程技术研究选题的重要来源，
引导职责核对
-/
def check_d81165adba48_10 : Rule := ⟨"市教育部门、科技部门", .promotion, "引导", "高等职业学校和实施职业教育的普通高等学校将企业生产一线实际需求作为工程技术研究选题的重要来源"⟩
theorem rule_d81165adba48_10 (e : Evidence) :
    review check_d81165adba48_10 e = .met ↔ fulfilled check_d81165adba48_10 e :=
  met_iff check_d81165adba48_10 e
example : tests check_d81165adba48_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十七条（节选）　市教育部门应当会同市财政部门及其他市资金管理部门制定职业教育产教融合专项资金项目和资金管理办法，
会同职责核对
-/
def check_d81165adba48_27 : Rule := ⟨"市教育部门", .coordination, "会同", "市财政部门及其他市资金管理部门制定职业教育产教融合专项资金项目和资金管理办法"⟩
theorem rule_d81165adba48_27 (e : Evidence) :
    review check_d81165adba48_27 e = .met ↔ fulfilled check_d81165adba48_27 e :=
  met_iff check_d81165adba48_27 e
example : tests check_d81165adba48_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十一条（节选）　为城市供水的水库周边和河道、渠道沿线的区和乡镇人民政府、街道办事处应当加强保水护水工作，
加强工作力度核对
-/
def check_4d01c3ceb63c_41 : Rule := ⟨"为城市供水的水库周边和河道、渠道沿线的区和乡镇人民政府、街道办事处", .strengthen, "加强", "保水护水工作"⟩
theorem rule_4d01c3ceb63c_41 (e : Evidence) :
    review check_4d01c3ceb63c_41 e = .met ↔ fulfilled check_4d01c3ceb63c_41 e :=
  met_iff check_4d01c3ceb63c_41 e
example : tests check_4d01c3ceb63c_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十二条（节选）　蓄滞洪区所在地的区、县人民政府，应当组织水行政主管部门等编制蓄滞洪区居民安全转移预案。
组织职责核对
-/
def check_0445e0254d69_12 : Rule := ⟨"蓄滞洪区所在地的区、县人民政府，", .coordination, "组织", "水行政主管部门等编制蓄滞洪区居民安全转移预案"⟩
theorem rule_0445e0254d69_12 (e : Evidence) :
    review check_0445e0254d69_12 e = .met ↔ fulfilled check_0445e0254d69_12 e :=
  met_iff check_0445e0254d69_12 e
example : tests check_0445e0254d69_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第四十五条（节选）　市交通运输主管部门制定道路运输相关政策，应当统筹考虑与北京市、河北省道路运输的协调，
统筹职责核对
-/
def check_b31ded5f9ff3_45 : Rule := ⟨"市交通运输主管部门制定道路运输相关政策，", .coordination, "统筹", "考虑与北京市、河北省道路运输的协调"⟩
theorem rule_b31ded5f9ff3_45 (e : Evidence) :
    review check_b31ded5f9ff3_45 e = .met ↔ fulfilled check_b31ded5f9ff3_45 e :=
  met_iff check_b31ded5f9ff3_45 e
example : tests check_b31ded5f9ff3_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十一条（节选）　编制长城保护规划、审批与长城有关的建设工程、决定与长城保护有关的其他重大事项，应当听取专家意见。
听取职责核对
-/
def check_64f87b800f49_21 : Rule := ⟨"编制长城保护规划、审批与长城有关的建设工程、决定与长城保护有关的其他重大事项，", .procedure, "听取", "专家意见"⟩
theorem rule_64f87b800f49_21 (e : Evidence) :
    review check_64f87b800f49_21 e = .met ↔ fulfilled check_64f87b800f49_21 e :=
  met_iff check_64f87b800f49_21 e
example : tests check_64f87b800f49_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十二条（节选）　人民警察、消防员、导游、公共交通工具的驾驶员和乘务员、教师等人员所在单位，应当组织相关人员参加急救培训。
组织职责核对
-/
def check_846e66bfed8a_42 : Rule := ⟨"人民警察、消防员、导游、公共交通工具的驾驶员和乘务员、教师等人员所在单位，", .coordination, "组织", "相关人员参加急救培训"⟩
theorem rule_846e66bfed8a_42 (e : Evidence) :
    review check_846e66bfed8a_42 e = .met ↔ fulfilled check_846e66bfed8a_42 e :=
  met_iff check_846e66bfed8a_42 e
example : tests check_846e66bfed8a_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十三条（节选）　学生的监护人（家长）应当加强家庭教育，
加强工作力度核对
-/
def check_7c815777aa26_23 : Rule := ⟨"学生的监护人（家长）", .strengthen, "加强", "家庭教育"⟩
theorem rule_7c815777aa26_23 (e : Evidence) :
    review check_7c815777aa26_23 e = .met ↔ fulfilled check_7c815777aa26_23 e :=
  met_iff check_7c815777aa26_23 e
example : tests check_7c815777aa26_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十四条（节选）　发生校园欺凌，相关学生的监护人（家长）应当配合学校和有关部门进行调查处理。
配合职责核对
-/
def check_7c815777aa26_24 : Rule := ⟨"发生校园欺凌，相关学生的监护人（家长）", .assistance, "配合", "学校和有关部门进行调查处理"⟩
theorem rule_7c815777aa26_24 (e : Evidence) :
    review check_7c815777aa26_24 e = .met ↔ fulfilled check_7c815777aa26_24 e :=
  met_iff check_7c815777aa26_24 e
example : tests check_7c815777aa26_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十六条（节选）　学校对有不良行为的未成年学生，应当加强管理教育，
加强工作力度核对
-/
def check_7748fcb17c58_26 : Rule := ⟨"学校对有不良行为的未成年学生，", .strengthen, "加强", "管理教育"⟩
theorem rule_7748fcb17c58_26 (e : Evidence) :
    review check_7748fcb17c58_26 e = .met ↔ fulfilled check_7748fcb17c58_26 e :=
  met_iff check_7748fcb17c58_26 e
example : tests check_7748fcb17c58_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十七条（节选）　市和区预防未成年人犯罪专项工作组有关成员单位，应当加强协调联动，
加强工作力度核对
-/
def check_7748fcb17c58_47 : Rule := ⟨"市和区预防未成年人犯罪专项工作组有关成员单位，", .strengthen, "加强", "协调联动"⟩
theorem rule_7748fcb17c58_47 (e : Evidence) :
    review check_7748fcb17c58_47 e = .met ↔ fulfilled check_7748fcb17c58_47 e :=
  met_iff check_7748fcb17c58_47 e
example : tests check_7748fcb17c58_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三十九条（节选）　网络食品交易第三方平台提供者应当配合食品安全监督管理部门开展食品安全监督检查、食品安全案件调查处理、食品安全事故处置等工作。
配合职责核对
-/
def check_19272fb95564_39 : Rule := ⟨"网络食品交易第三方平台提供者", .assistance, "配合", "食品安全监督管理部门开展食品安全监督检查、食品安全案件调查处理、食品安全事故处置等工作"⟩
theorem rule_19272fb95564_39 (e : Evidence) :
    review check_19272fb95564_39 e = .met ↔ fulfilled check_19272fb95564_39 e :=
  met_iff check_19272fb95564_39 e
example : tests check_19272fb95564_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第九条（节选）　园区应当加强社会主义精神文明建设，
加强工作力度核对
-/
def check_680d457bf860_9 : Rule := ⟨"园区", .strengthen, "加强", "社会主义精神文明建设"⟩
theorem rule_680d457bf860_9 (e : Evidence) :
    review check_680d457bf860_9 e = .met ↔ fulfilled check_680d457bf860_9 e :=
  met_iff check_680d457bf860_9 e
example : tests check_680d457bf860_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十一条（节选）　市商务、发展改革、交通运输、投资促进、地方金融管理等部门以及滨海新区人民政府应当统筹港口特色货类和各区域优势产业，
统筹职责核对
-/
def check_82fe368a224f_21 : Rule := ⟨"市商务、发展改革、交通运输、投资促进、地方金融管理等部门以及滨海新区人民政府", .coordination, "统筹", "港口特色货类和各区域优势产业"⟩
theorem rule_82fe368a224f_21 (e : Evidence) :
    review check_82fe368a224f_21 e = .met ↔ fulfilled check_82fe368a224f_21 e :=
  met_iff check_82fe368a224f_21 e
example : tests check_82fe368a224f_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十七条（节选）　市口岸服务、交通运输等部门应当配合天津海关、海事、边检等单位在天津口岸实施监管制度创新，
配合职责核对
-/
def check_82fe368a224f_27 : Rule := ⟨"市口岸服务、交通运输等部门", .assistance, "配合", "天津海关、海事、边检等单位在天津口岸实施监管制度创新"⟩
theorem rule_82fe368a224f_27 (e : Evidence) :
    review check_82fe368a224f_27 e = .met ↔ fulfilled check_82fe368a224f_27 e :=
  met_iff check_82fe368a224f_27 e
example : tests check_82fe368a224f_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第八条（节选）　滨海新区应当推进港产城协同联动，
推进职责核对
-/
def check_3cc4e70e5bb8_8 : Rule := ⟨"滨海新区", .promotion, "推进", "港产城协同联动"⟩
theorem rule_3cc4e70e5bb8_8 (e : Evidence) :
    review check_3cc4e70e5bb8_8 e = .met ↔ fulfilled check_3cc4e70e5bb8_8 e :=
  met_iff check_3cc4e70e5bb8_8 e
example : tests check_3cc4e70e5bb8_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第二十四条（节选）　滨海新区应当支持航运服务业发展，
支持职责核对
-/
def check_3cc4e70e5bb8_24 : Rule := ⟨"滨海新区", .assistance, "支持", "航运服务业发展"⟩
theorem rule_3cc4e70e5bb8_24 (e : Evidence) :
    review check_3cc4e70e5bb8_24 e = .met ↔ fulfilled check_3cc4e70e5bb8_24 e :=
  met_iff check_3cc4e70e5bb8_24 e
example : tests check_3cc4e70e5bb8_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十七条（节选）　滨海新区应当支持提升口岸信息化智能化水平，
支持职责核对
-/
def check_3cc4e70e5bb8_37 : Rule := ⟨"滨海新区", .assistance, "支持", "提升口岸信息化智能化水平"⟩
theorem rule_3cc4e70e5bb8_37 (e : Evidence) :
    review check_3cc4e70e5bb8_37 e = .met ↔ fulfilled check_3cc4e70e5bb8_37 e :=
  met_iff check_3cc4e70e5bb8_37 e
example : tests check_3cc4e70e5bb8_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十九条（节选）　滨海新区应当支持综合保税区高水平开放、高质量发展，
支持职责核对
-/
def check_3cc4e70e5bb8_39 : Rule := ⟨"滨海新区", .assistance, "支持", "综合保税区高水平开放、高质量发展"⟩
theorem rule_3cc4e70e5bb8_39 (e : Evidence) :
    review check_3cc4e70e5bb8_39 e = .met ↔ fulfilled check_3cc4e70e5bb8_39 e :=
  met_iff check_3cc4e70e5bb8_39 e
example : tests check_3cc4e70e5bb8_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十条（节选）　滨海新区应当加强知识产权促进与保护，
加强工作力度核对
-/
def check_3cc4e70e5bb8_40 : Rule := ⟨"滨海新区", .strengthen, "加强", "知识产权促进与保护"⟩
theorem rule_3cc4e70e5bb8_40 (e : Evidence) :
    review check_3cc4e70e5bb8_40 e = .met ↔ fulfilled check_3cc4e70e5bb8_40 e :=
  met_iff check_3cc4e70e5bb8_40 e
example : tests check_3cc4e70e5bb8_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十四条（节选）　滨海新区应当加强劳动者权益保障，
加强工作力度核对
-/
def check_3cc4e70e5bb8_44 : Rule := ⟨"滨海新区", .strengthen, "加强", "劳动者权益保障"⟩
theorem rule_3cc4e70e5bb8_44 (e : Evidence) :
    review check_3cc4e70e5bb8_44 e = .met ↔ fulfilled check_3cc4e70e5bb8_44 e :=
  met_iff check_3cc4e70e5bb8_44 e
example : tests check_3cc4e70e5bb8_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
