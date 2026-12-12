import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十二条（节选）　自贸试验区应当建立基于企业信用评价和商品风险评估的通关便利制度。
建立或设立事项
-/
def check_47349151b751_22 : Rule := ⟨.establish, "自贸试验区", "基于企业信用评价和商品风险评估的通关便利制度"⟩
theorem rule_47349151b751_22 (e : Evidence) :
    review check_47349151b751_22 e = .missing ↔ gap check_47349151b751_22 e :=
  gap_iff check_47349151b751_22 e
example : tests check_47349151b751_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十七条（节选）　自贸试验区应当完善监管机制，
健全或完善事项
-/
def check_47349151b751_47 : Rule := ⟨.improve, "自贸试验区", "监管机制"⟩
theorem rule_47349151b751_47 (e : Evidence) :
    review check_47349151b751_47 e = .missing ↔ gap check_47349151b751_47 e :=
  gap_iff check_47349151b751_47 e
example : tests check_47349151b751_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十九条（节选）　各片区应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_47349151b751_49 : Rule := ⟨.establish, "各片区", "畅通有效的政企沟通机制"⟩
theorem rule_47349151b751_49 (e : Evidence) :
    review check_47349151b751_49 e = .missing ↔ gap check_47349151b751_49 e :=
  gap_iff check_47349151b751_49 e
example : tests check_47349151b751_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十条（节选）　省、设区的市人民政府专利管理部门应当建立技术调查官专家名录，
建立或设立事项
-/
def check_7c9c807c1a6a_30 : Rule := ⟨.establish, "省、设区的市人民政府专利管理部门", "技术调查官专家名录"⟩
theorem rule_7c9c807c1a6a_30 (e : Evidence) :
    review check_7c9c807c1a6a_30 e = .missing ↔ gap check_7c9c807c1a6a_30 e :=
  gap_iff check_7c9c807c1a6a_30 e
example : tests check_7c9c807c1a6a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十四条（节选）　专业市场主办方应当建立健全专利保护机制，
建立与健全事项
-/
def check_7c9c807c1a6a_34 : Rule := ⟨.both, "专业市场主办方", "专利保护机制"⟩
theorem rule_7c9c807c1a6a_34 (e : Evidence) :
    review check_7c9c807c1a6a_34 e = .missing ↔ gap check_7c9c807c1a6a_34 e :=
  gap_iff check_7c9c807c1a6a_34 e
example : tests check_7c9c807c1a6a_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十四条（节选）　省、市人民政府及其自然资源部门应当将种质资源保护、关键技术攻关、品种选育、加工仓储等所需的建设用地纳入国土空间规划，
纳入或列入事项
-/
def check_1fe9cc259ca2_34 : Rule := ⟨.includeIn "国土空间规划", "省、市人民政府及其自然资源部门", "种质资源保护、关键技术攻关、品种选育、加工仓储等所需的建设用地"⟩
theorem rule_1fe9cc259ca2_34 (e : Evidence) :
    review check_1fe9cc259ca2_34 e = .missing ↔ gap check_1fe9cc259ca2_34 e :=
  gap_iff check_1fe9cc259ca2_34 e
example : tests check_1fe9cc259ca2_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十七条（节选）　省、市人民政府及其有关部门应当制定促进中原农谷高质量发展的政策措施，
制定文件
-/
def check_1fe9cc259ca2_37 : Rule := ⟨.formulate, "省、市人民政府及其有关部门", "促进中原农谷高质量发展的政策措施"⟩
theorem rule_1fe9cc259ca2_37 (e : Evidence) :
    review check_1fe9cc259ca2_37 e = .missing ↔ gap check_1fe9cc259ca2_37 e :=
  gap_iff check_1fe9cc259ca2_37 e
example : tests check_1fe9cc259ca2_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第七条（节选）　各专门委员会之间应当建立工作协同机制，
建立或设立事项
-/
def check_5030e1fb82bc_7 : Rule := ⟨.establish, "各专门委员会之间", "工作协同机制"⟩
theorem rule_5030e1fb82bc_7 (e : Evidence) :
    review check_5030e1fb82bc_7 e = .missing ↔ gap check_5030e1fb82bc_7 e :=
  gap_iff check_5030e1fb82bc_7 e
example : tests check_5030e1fb82bc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十七条（节选）　代表建议、批评和意见承办单位应当建立健全办理工作制度，
建立与健全事项
-/
def check_399f28a2a29b_17 : Rule := ⟨.both, "代表建议、批评和意见承办单位", "办理工作制度"⟩
theorem rule_399f28a2a29b_17 (e : Evidence) :
    review check_399f28a2a29b_17 e = .missing ↔ gap check_399f28a2a29b_17 e :=
  gap_iff check_399f28a2a29b_17 e
example : tests check_399f28a2a29b_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十四条（节选）　承办单位应当建立内部督查制度，
建立或设立事项
-/
def check_399f28a2a29b_24 : Rule := ⟨.establish, "承办单位", "内部督查制度"⟩
theorem rule_399f28a2a29b_24 (e : Evidence) :
    review check_399f28a2a29b_24 e = .missing ↔ gap check_399f28a2a29b_24 e :=
  gap_iff check_399f28a2a29b_24 e
example : tests check_399f28a2a29b_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十五条（节选）　省人民代表大会进行选举应当制定选举办法，
制定文件
-/
def check_f58f26040028_45 : Rule := ⟨.formulate, "省人民代表大会进行选举", "选举办法"⟩
theorem rule_f58f26040028_45 (e : Evidence) :
    review check_f58f26040028_45 e = .missing ↔ gap check_f58f26040028_45 e :=
  gap_iff check_f58f26040028_45 e
example : tests check_f58f26040028_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十四条（节选）　国有、集体及其控股企业对中层以上管理人员应当建立民主评议制度，
建立或设立事项
-/
def check_f0fc8ef0cdff_14 : Rule := ⟨.establish, "国有、集体及其控股企业对中层以上管理人员", "民主评议制度"⟩
theorem rule_f0fc8ef0cdff_14 (e : Evidence) :
    review check_f0fc8ef0cdff_14 e = .missing ↔ gap check_f0fc8ef0cdff_14 e :=
  gap_iff check_f0fc8ef0cdff_14 e
example : tests check_f0fc8ef0cdff_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第四十一条（节选）　政务服务大厅应当健全首问负责、服务承诺、服务评价等制度，
健全或完善事项
-/
def check_691b26ad3739_41 : Rule := ⟨.improve, "政务服务大厅", "首问负责、服务承诺、服务评价等制度"⟩
theorem rule_691b26ad3739_41 (e : Evidence) :
    review check_691b26ad3739_41 e = .missing ↔ gap check_691b26ad3739_41 e :=
  gap_iff check_691b26ad3739_41 e
example : tests check_691b26ad3739_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十七条（节选）　各级信用平台网站与有关行业部门信用信息系统（网站）应当建立信用修复结果共享机制，
建立或设立事项
-/
def check_691b26ad3739_67 : Rule := ⟨.establish, "各级信用平台网站与有关行业部门信用信息系统（网站）", "信用修复结果共享机制"⟩
theorem rule_691b26ad3739_67 (e : Evidence) :
    review check_691b26ad3739_67 e = .missing ↔ gap check_691b26ad3739_67 e :=
  gap_iff check_691b26ad3739_67 e
example : tests check_691b26ad3739_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十六条（节选）　各级人民政府应当将本级财政供给单位的住房公积金列入同级财政预算，
纳入或列入事项
-/
def check_df76a975640b_26 : Rule := ⟨.includeIn "同级财政预算", "各级人民政府", "本级财政供给单位的住房公积金"⟩
theorem rule_df76a975640b_26 (e : Evidence) :
    review check_df76a975640b_26 e = .missing ↔ gap check_df76a975640b_26 e :=
  gap_iff check_df76a975640b_26 e
example : tests check_df76a975640b_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第九条（节选）　供销合作社出资企业应当完善现代企业制度，
健全或完善事项
-/
def check_c61d383ebe2d_9 : Rule := ⟨.improve, "供销合作社出资企业", "现代企业制度"⟩
theorem rule_c61d383ebe2d_9 (e : Evidence) :
    review check_c61d383ebe2d_9 e = .missing ↔ gap check_c61d383ebe2d_9 e :=
  gap_iff check_c61d383ebe2d_9 e
example : tests check_c61d383ebe2d_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十六条（节选）　省、省辖市人民政府应当建立科技成果转化的稳定投入机制。
建立或设立事项
-/
def check_42ea0b1b1720_26 : Rule := ⟨.establish, "省、省辖市人民政府", "科技成果转化的稳定投入机制"⟩
theorem rule_42ea0b1b1720_26 (e : Evidence) :
    review check_42ea0b1b1720_26 e = .missing ↔ gap check_42ea0b1b1720_26 e :=
  gap_iff check_42ea0b1b1720_26 e
example : tests check_42ea0b1b1720_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第三十七条（节选）　国有资产管理部门应当将国有独资企业及国有控股企业研究开发投入、科技成果转化等情况列入企业负责人经营业绩考核范围。
纳入或列入事项
-/
def check_42ea0b1b1720_37 : Rule := ⟨.includeIn "企业负责人经营业绩考核范围", "国有资产管理部门", "国有独资企业及国有控股企业研究开发投入、科技成果转化等情况"⟩
theorem rule_42ea0b1b1720_37 (e : Evidence) :
    review check_42ea0b1b1720_37 e = .missing ↔ gap check_42ea0b1b1720_37 e :=
  gap_iff check_42ea0b1b1720_37 e
example : tests check_42ea0b1b1720_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第三十一条（节选）　税务机关应当建立征收税费清单，
建立或设立事项
-/
def check_79443357d75e_31 : Rule := ⟨.establish, "税务机关", "征收税费清单"⟩
theorem rule_79443357d75e_31 (e : Evidence) :
    review check_79443357d75e_31 e = .missing ↔ gap check_79443357d75e_31 e :=
  gap_iff check_79443357d75e_31 e
example : tests check_79443357d75e_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第二十条（节选）　技防系统的使用单位应当建立值班监控、信息保存、信息使用、操作规范等管理制度，
建立或设立事项
-/
def check_c5560bdb8e23_20 : Rule := ⟨.establish, "技防系统的使用单位", "值班监控、信息保存、信息使用、操作规范等管理制度"⟩
theorem rule_c5560bdb8e23_20 (e : Evidence) :
    review check_c5560bdb8e23_20 e = .missing ↔ gap check_c5560bdb8e23_20 e :=
  gap_iff check_c5560bdb8e23_20 e
example : tests check_c5560bdb8e23_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十一条（节选）　渡口所在地县级人民政府应当建立健全渡口安全管理责任制，
建立与健全事项
-/
def check_35f68b6191dd_51 : Rule := ⟨.both, "渡口所在地县级人民政府", "渡口安全管理责任制"⟩
theorem rule_35f68b6191dd_51 (e : Evidence) :
    review check_35f68b6191dd_51 e = .missing ↔ gap check_35f68b6191dd_51 e :=
  gap_iff check_35f68b6191dd_51 e
example : tests check_35f68b6191dd_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第十六条（节选）　编制规划应当健全专家咨询论证制度，
健全或完善事项
-/
def check_d8803f276de1_16 : Rule := ⟨.improve, "编制规划", "专家咨询论证制度"⟩
theorem rule_d8803f276de1_16 (e : Evidence) :
    review check_d8803f276de1_16 e = .missing ↔ gap check_d8803f276de1_16 e :=
  gap_iff check_d8803f276de1_16 e
example : tests check_d8803f276de1_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十五条（节选）　人大常委会应当完善审查工作机制，
健全或完善事项
-/
def check_d76a9909748f_15 : Rule := ⟨.improve, "人大常委会", "审查工作机制"⟩
theorem rule_d76a9909748f_15 (e : Evidence) :
    review check_d76a9909748f_15 e = .missing ↔ gap check_d76a9909748f_15 e :=
  gap_iff check_d76a9909748f_15 e
example : tests check_d76a9909748f_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十六条（节选）　人大常委会应当完善规范性文件备案审查衔接联动机制，
健全或完善事项
-/
def check_d76a9909748f_36 : Rule := ⟨.improve, "人大常委会", "规范性文件备案审查衔接联动机制"⟩
theorem rule_d76a9909748f_36 (e : Evidence) :
    review check_d76a9909748f_36 e = .missing ↔ gap check_d76a9909748f_36 e :=
  gap_iff check_d76a9909748f_36 e
example : tests check_d76a9909748f_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十九条（节选）　城市生活垃圾管理按照省人民政府有关规定执行，城乡结合部和其他有条件的地方应当建立城乡一体的生活垃圾管理系统。
建立或设立事项
-/
def check_044d9136fc0b_39 : Rule := ⟨.establish, "城市生活垃圾管理按照省人民政府有关规定执行，城乡结合部和其他有条件的地方", "城乡一体的生活垃圾管理系统"⟩
theorem rule_044d9136fc0b_39 (e : Evidence) :
    review check_044d9136fc0b_39 e = .missing ↔ gap check_044d9136fc0b_39 e :=
  gap_iff check_044d9136fc0b_39 e
example : tests check_044d9136fc0b_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十五条（节选）　生态环境主管部门、县级以上人民政府自然资源等主管部门应当建立信息沟通机制，
建立或设立事项
-/
def check_e299141fd178_45 : Rule := ⟨.establish, "生态环境主管部门、县级以上人民政府自然资源等主管部门", "信息沟通机制"⟩
theorem rule_e299141fd178_45 (e : Evidence) :
    review check_e299141fd178_45 e = .missing ↔ gap check_e299141fd178_45 e :=
  gap_iff check_e299141fd178_45 e
example : tests check_e299141fd178_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十九条（节选）　房地产开发项目应当建立资本金制度，
建立或设立事项
-/
def check_05959a896a9e_19 : Rule := ⟨.establish, "房地产开发项目", "资本金制度"⟩
theorem rule_05959a896a9e_19 (e : Evidence) :
    review check_05959a896a9e_19 e = .missing ↔ gap check_05959a896a9e_19 e :=
  gap_iff check_05959a896a9e_19 e
example : tests check_05959a896a9e_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十六条（节选）　县级以上人民政府应当建立预警、会商、管网河湖联调联排等工作机制，
建立或设立事项
-/
def check_3cca5c803ff5_26 : Rule := ⟨.establish, "县级以上人民政府", "预警、会商、管网河湖联调联排等工作机制"⟩
theorem rule_3cca5c803ff5_26 (e : Evidence) :
    review check_3cca5c803ff5_26 e = .missing ↔ gap check_3cca5c803ff5_26 e :=
  gap_iff check_3cca5c803ff5_26 e
example : tests check_3cca5c803ff5_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十条（节选）　存在内涝风险的城市轨道交通、隧道、城市供水、污水处理、燃气、综合管廊、电力、电信等管理运营单位以及居住小区、地下空间等实际管理单位应当制定排水防涝应急预案，
制定文件
-/
def check_3cca5c803ff5_30 : Rule := ⟨.formulate, "存在内涝风险的城市轨道交通、隧道、城市供水、污水处理、燃气、综合管廊、电力、电信等管理运营单位以及居住小区、地下空间等实际管理单位", "排水防涝应急预案"⟩
theorem rule_3cca5c803ff5_30 (e : Evidence) :
    review check_3cca5c803ff5_30 e = .missing ↔ gap check_3cca5c803ff5_30 e :=
  gap_iff check_3cca5c803ff5_30 e
example : tests check_3cca5c803ff5_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十九条（节选）　市、县级人民政府应当建立健全污水处理与再生水利用监督管理和考核评价机制，
建立与健全事项
-/
def check_3cca5c803ff5_39 : Rule := ⟨.both, "市、县级人民政府", "污水处理与再生水利用监督管理和考核评价机制"⟩
theorem rule_3cca5c803ff5_39 (e : Evidence) :
    review check_3cca5c803ff5_39 e = .missing ↔ gap check_3cca5c803ff5_39 e :=
  gap_iff check_3cca5c803ff5_39 e
example : tests check_3cca5c803ff5_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第四十五条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库；
建立或设立事项
-/
def check_7112b0c8b543_45 : Rule := ⟨.establish, "县级以上人民政府负有安全生产监督管理职责的部门", "安全生产违法行为信息库"⟩
theorem rule_7112b0c8b543_45 (e : Evidence) :
    review check_7112b0c8b543_45 e = .missing ↔ gap check_7112b0c8b543_45 e :=
  gap_iff check_7112b0c8b543_45 e
example : tests check_7112b0c8b543_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第九条（节选）　宗教团体应当建立健全教务指导、宗教教育培训、教职人员认定管理监督等制度，
建立与健全事项
-/
def check_8ac7202f8442_9 : Rule := ⟨.both, "宗教团体", "教务指导、宗教教育培训、教职人员认定管理监督等制度"⟩
theorem rule_8ac7202f8442_9 (e : Evidence) :
    review check_8ac7202f8442_9 e = .missing ↔ gap check_8ac7202f8442_9 e :=
  gap_iff check_8ac7202f8442_9 e
example : tests check_8ac7202f8442_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十四条（节选）　宗教活动场所应当制定突发事件应急预案，
制定文件
-/
def check_8ac7202f8442_24 : Rule := ⟨.formulate, "宗教活动场所", "突发事件应急预案"⟩
theorem rule_8ac7202f8442_24 (e : Evidence) :
    review check_8ac7202f8442_24 e = .missing ↔ gap check_8ac7202f8442_24 e :=
  gap_iff check_8ac7202f8442_24 e
example : tests check_8ac7202f8442_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十八条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当完善代表联系人民群众制度，
健全或完善事项
-/
def check_f1c7849e8b92_38 : Rule := ⟨.improve, "县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "代表联系人民群众制度"⟩
theorem rule_f1c7849e8b92_38 (e : Evidence) :
    review check_f1c7849e8b92_38 e = .missing ↔ gap check_f1c7849e8b92_38 e :=
  gap_iff check_f1c7849e8b92_38 e
example : tests check_f1c7849e8b92_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当制定代表建议、批评和意见办理工作制度，
制定文件
-/
def check_f1c7849e8b92_44 : Rule := ⟨.formulate, "县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "代表建议、批评和意见办理工作制度"⟩
theorem rule_f1c7849e8b92_44 (e : Evidence) :
    review check_f1c7849e8b92_44 e = .missing ↔ gap check_f1c7849e8b92_44 e :=
  gap_iff check_f1c7849e8b92_44 e
example : tests check_f1c7849e8b92_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十二条（节选）　县级以上人民政府自然资源、农业农村主管部门和乡镇人民政府应当建立土地巡查制度，
建立或设立事项
-/
def check_c587b7d92cc5_62 : Rule := ⟨.establish, "县级以上人民政府自然资源、农业农村主管部门和乡镇人民政府", "土地巡查制度"⟩
theorem rule_c587b7d92cc5_62 (e : Evidence) :
    review check_c587b7d92cc5_62 e = .missing ↔ gap check_c587b7d92cc5_62 e :=
  gap_iff check_c587b7d92cc5_62 e
example : tests check_c587b7d92cc5_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六条（节选）　城乡规划的制定、实施、修改和监督检查，应当建立健全公众参与制度，
建立与健全事项
-/
def check_dfa23be1148e_6 : Rule := ⟨.both, "城乡规划的制定、实施、修改和监督检查，", "公众参与制度"⟩
theorem rule_dfa23be1148e_6 (e : Evidence) :
    review check_dfa23be1148e_6 e = .missing ↔ gap check_dfa23be1148e_6 e :=
  gap_iff check_dfa23be1148e_6 e
example : tests check_dfa23be1148e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十八条（节选）　历史文化名城、名镇、名村、历史文化街区、优秀近现代建筑和其他受保护的建筑应当编制保护规划，
编制文件
-/
def check_dfa23be1148e_18 : Rule := ⟨.compile, "历史文化名城、名镇、名村、历史文化街区、优秀近现代建筑和其他受保护的建筑", "保护规划"⟩
theorem rule_dfa23be1148e_18 (e : Evidence) :
    review check_dfa23be1148e_18 e = .missing ↔ gap check_dfa23be1148e_18 e :=
  gap_iff check_dfa23be1148e_18 e
example : tests check_dfa23be1148e_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十九条（节选）　城市、县、镇人民政府应当制定近期建设规划。
制定文件
-/
def check_dfa23be1148e_29 : Rule := ⟨.formulate, "城市、县、镇人民政府", "近期建设规划"⟩
theorem rule_dfa23be1148e_29 (e : Evidence) :
    review check_dfa23be1148e_29 e = .missing ↔ gap check_dfa23be1148e_29 e :=
  gap_iff check_dfa23be1148e_29 e
example : tests check_dfa23be1148e_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四十一条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
建立与健全事项
-/
def check_d2dd28b37cc8_41 : Rule := ⟨.both, "各级人民政府", "整治形式主义为基层减负长效机制"⟩
theorem rule_d2dd28b37cc8_41 (e : Evidence) :
    review check_d2dd28b37cc8_41 e = .missing ↔ gap check_d2dd28b37cc8_41 e :=
  gap_iff check_d2dd28b37cc8_41 e
example : tests check_d2dd28b37cc8_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五十二条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
建立与健全事项
-/
def check_d0c5150030bb_52 : Rule := ⟨.both, "各级人民政府", "整治形式主义为基层减负长效机制"⟩
theorem rule_d0c5150030bb_52 (e : Evidence) :
    review check_d0c5150030bb_52 e = .missing ↔ gap check_d0c5150030bb_52 e :=
  gap_iff check_d0c5150030bb_52 e
example : tests check_d0c5150030bb_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第十六条（节选）　国有林场、自然保护区、森林公园和有林的农村集体经济组织及其他基层单位，应当建立健全护林组织，
建立与健全事项
-/
def check_e22dfacb51db_16 : Rule := ⟨.both, "国有林场、自然保护区、森林公园和有林的农村集体经济组织及其他基层单位，", "护林组织"⟩
theorem rule_e22dfacb51db_16 (e : Evidence) :
    review check_e22dfacb51db_16 e = .missing ↔ gap check_e22dfacb51db_16 e :=
  gap_iff check_e22dfacb51db_16 e
example : tests check_e22dfacb51db_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第五条（节选）　在水土流失重点预防区和重点治理区，县级以上人民政府应当建立水土保持目标责任制，
建立或设立事项
-/
def check_2b68b592b27e_5 : Rule := ⟨.establish, "在水土流失重点预防区和重点治理区，县级以上人民政府", "水土保持目标责任制"⟩
theorem rule_2b68b592b27e_5 (e : Evidence) :
    review check_2b68b592b27e_5 e = .missing ↔ gap check_2b68b592b27e_5 e :=
  gap_iff check_2b68b592b27e_5 e
example : tests check_2b68b592b27e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十一条（节选）　县级以上人民政府水行政主管部门应当建立投诉、举报受理制度，
建立或设立事项
-/
def check_2b68b592b27e_41 : Rule := ⟨.establish, "县级以上人民政府水行政主管部门", "投诉、举报受理制度"⟩
theorem rule_2b68b592b27e_41 (e : Evidence) :
    review check_2b68b592b27e_41 e = .missing ↔ gap check_2b68b592b27e_41 e :=
  gap_iff check_2b68b592b27e_41 e
example : tests check_2b68b592b27e_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十五条（节选）　矿山采掘作业必须编制作业规程，
编制文件
-/
def check_6ecc53321c72_15 : Rule := ⟨.compile, "矿山采掘作业", "作业规程"⟩
theorem rule_6ecc53321c72_15 (e : Evidence) :
    review check_6ecc53321c72_15 e = .missing ↔ gap check_6ecc53321c72_15 e :=
  gap_iff check_6ecc53321c72_15 e
example : tests check_6ecc53321c72_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第二十条（节选）　各级红十字会应当建立经费收支、财产管理以及捐赠款物专项帐目的审查监督制度，
建立或设立事项
-/
def check_43d84fba478b_20 : Rule := ⟨.establish, "各级红十字会", "经费收支、财产管理以及捐赠款物专项帐目的审查监督制度"⟩
theorem rule_43d84fba478b_20 (e : Evidence) :
    review check_43d84fba478b_20 e = .missing ↔ gap check_43d84fba478b_20 e :=
  gap_iff check_43d84fba478b_20 e
example : tests check_43d84fba478b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第三十九条（节选）　省辖市、县级人民政府应当建立健全劳动预备制度。
建立与健全事项
-/
def check_c4e74e50d9c5_39 : Rule := ⟨.both, "省辖市、县级人民政府", "劳动预备制度"⟩
theorem rule_c4e74e50d9c5_39 (e : Evidence) :
    review check_c4e74e50d9c5_39 e = .missing ↔ gap check_c4e74e50d9c5_39 e :=
  gap_iff check_c4e74e50d9c5_39 e
example : tests check_c4e74e50d9c5_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第四十九条（节选）　县级以上人力资源行政部门应当建立健全举报制度，
建立与健全事项
-/
def check_c4e74e50d9c5_49 : Rule := ⟨.both, "县级以上人力资源行政部门", "举报制度"⟩
theorem rule_c4e74e50d9c5_49 (e : Evidence) :
    review check_c4e74e50d9c5_49 e = .missing ↔ gap check_c4e74e50d9c5_49 e :=
  gap_iff check_c4e74e50d9c5_49 e
example : tests check_c4e74e50d9c5_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十一条（节选）　县级以上人民政府与同级工会应当建立联席会议制度，
建立或设立事项
-/
def check_7ed7c9915be5_21 : Rule := ⟨.establish, "县级以上人民政府与同级工会", "联席会议制度"⟩
theorem rule_7ed7c9915be5_21 (e : Evidence) :
    review check_7ed7c9915be5_21 e = .missing ↔ gap check_7ed7c9915be5_21 e :=
  gap_iff check_7ed7c9915be5_21 e
example : tests check_7ed7c9915be5_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十一条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，当地人民政府应当建立协调机制，
建立或设立事项
-/
def check_e57ef731a3a7_31 : Rule := ⟨.establish, "发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，当地人民政府", "协调机制"⟩
theorem rule_e57ef731a3a7_31 (e : Evidence) :
    review check_e57ef731a3a7_31 e = .missing ↔ gap check_e57ef731a3a7_31 e :=
  gap_iff check_e57ef731a3a7_31 e
example : tests check_e57ef731a3a7_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第十条（节选）　县级以上人民政府应当建立健全贫困户精准识别机制，
建立与健全事项
-/
def check_67d22869f36d_10 : Rule := ⟨.both, "县级以上人民政府", "贫困户精准识别机制"⟩
theorem rule_67d22869f36d_10 (e : Evidence) :
    review check_67d22869f36d_10 e = .missing ↔ gap check_67d22869f36d_10 e :=
  gap_iff check_67d22869f36d_10 e
example : tests check_67d22869f36d_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十八条（节选）　各级技术市场管理部门，应当建立健全技术市场统计制度，
建立与健全事项
-/
def check_d08c58887238_18 : Rule := ⟨.both, "各级技术市场管理部门，", "技术市场统计制度"⟩
theorem rule_d08c58887238_18 (e : Evidence) :
    review check_d08c58887238_18 e = .missing ↔ gap check_d08c58887238_18 e :=
  gap_iff check_d08c58887238_18 e
example : tests check_d08c58887238_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十九条（节选）　各级财政部门应当建立健全政府非税收入票据领购、登记、保管、使用、核销、销毁等制度，
建立与健全事项
-/
def check_f9862573d194_29 : Rule := ⟨.both, "各级财政部门", "政府非税收入票据领购、登记、保管、使用、核销、销毁等制度"⟩
theorem rule_f9862573d194_29 (e : Evidence) :
    review check_f9862573d194_29 e = .missing ↔ gap check_f9862573d194_29 e :=
  gap_iff check_f9862573d194_29 e
example : tests check_f9862573d194_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第三十六条（节选）　政府非税收入的征收和使用单位应当建立健全内部财务审计制度，
建立与健全事项
-/
def check_f9862573d194_36 : Rule := ⟨.both, "政府非税收入的征收和使用单位", "内部财务审计制度"⟩
theorem rule_f9862573d194_36 (e : Evidence) :
    review check_f9862573d194_36 e = .missing ↔ gap check_f9862573d194_36 e :=
  gap_iff check_f9862573d194_36 e
example : tests check_f9862573d194_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十二条（节选）　县级以上人民政府应当将数字基础设施的建设和布局纳入国土空间规划，
纳入或列入事项
-/
def check_377cd21f679c_12 : Rule := ⟨.includeIn "国土空间规划", "县级以上人民政府", "数字基础设施的建设和布局"⟩
theorem rule_377cd21f679c_12 (e : Evidence) :
    review check_377cd21f679c_12 e = .missing ↔ gap check_377cd21f679c_12 e :=
  gap_iff check_377cd21f679c_12 e
example : tests check_377cd21f679c_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第七条（节选）　企业事业单位和其他社会组织应当将文明行为基本规范纳入行业规范、团体章程等规章制度，
纳入或列入事项
-/
def check_ac54bbdeaf28_7 : Rule := ⟨.includeIn "行业规范、团体章程等规章制度", "企业事业单位和其他社会组织", "文明行为基本规范"⟩
theorem rule_ac54bbdeaf28_7 (e : Evidence) :
    review check_ac54bbdeaf28_7 e = .missing ↔ gap check_ac54bbdeaf28_7 e :=
  gap_iff check_ac54bbdeaf28_7 e
example : tests check_ac54bbdeaf28_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四十条（节选）　县级以上人民政府、精神文明建设指导委员会及其办事机构应当建立、健全文明行为促进目标责任制和考评制度，
建立与健全事项
-/
def check_ac54bbdeaf28_40 : Rule := ⟨.both, "县级以上人民政府、精神文明建设指导委员会及其办事机构", "文明行为促进目标责任制和考评制度"⟩
theorem rule_ac54bbdeaf28_40 (e : Evidence) :
    review check_ac54bbdeaf28_40 e = .missing ↔ gap check_ac54bbdeaf28_40 e :=
  gap_iff check_ac54bbdeaf28_40 e
example : tests check_ac54bbdeaf28_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十三条（节选）　学校应当建立未成年学生保护工作制度，
建立或设立事项
-/
def check_fdb00678f43a_13 : Rule := ⟨.establish, "学校", "未成年学生保护工作制度"⟩
theorem rule_fdb00678f43a_13 (e : Evidence) :
    review check_fdb00678f43a_13 e = .missing ↔ gap check_fdb00678f43a_13 e :=
  gap_iff check_fdb00678f43a_13 e
example : tests check_fdb00678f43a_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十七条（节选）　学校应当将法治教育纳入教育教学计划，
纳入或列入事项
-/
def check_fdb00678f43a_17 : Rule := ⟨.includeIn "教育教学计划", "学校", "法治教育"⟩
theorem rule_fdb00678f43a_17 (e : Evidence) :
    review check_fdb00678f43a_17 e = .missing ↔ gap check_fdb00678f43a_17 e :=
  gap_iff check_fdb00678f43a_17 e
example : tests check_fdb00678f43a_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当健全保护未成年人工作联动机制，
健全或完善事项
-/
def check_fdb00678f43a_48 : Rule := ⟨.improve, "公安机关、人民检察院、人民法院和司法行政部门", "保护未成年人工作联动机制"⟩
theorem rule_fdb00678f43a_48 (e : Evidence) :
    review check_fdb00678f43a_48 e = .missing ↔ gap check_fdb00678f43a_48 e :=
  gap_iff check_fdb00678f43a_48 e
example : tests check_fdb00678f43a_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第二十七条（节选）　开展气候可行性论证，应当编制可行性论证报告，
编制文件
-/
def check_aa763e748043_27 : Rule := ⟨.compile, "开展气候可行性论证，", "可行性论证报告"⟩
theorem rule_aa763e748043_27 (e : Evidence) :
    review check_aa763e748043_27 e = .missing ↔ gap check_aa763e748043_27 e :=
  gap_iff check_aa763e748043_27 e
example : tests check_aa763e748043_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第四条（节选）　省人民政府应当将水文事业的发展纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_458597ad7836_4 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "省人民政府", "水文事业的发展"⟩
theorem rule_458597ad7836_4 (e : Evidence) :
    review check_458597ad7836_4 e = .missing ↔ gap check_458597ad7836_4 e :=
  gap_iff check_458597ad7836_4 e
example : tests check_458597ad7836_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十四条（节选）　港口、码头、装卸站和船舶修造厂所在地市、县级人民政府应当建立船舶水上污染物、废弃物的接收、转运、处置联单制度，
建立或设立事项
-/
def check_59572cad7cb7_44 : Rule := ⟨.establish, "港口、码头、装卸站和船舶修造厂所在地市、县级人民政府", "船舶水上污染物、废弃物的接收、转运、处置联单制度"⟩
theorem rule_59572cad7cb7_44 (e : Evidence) :
    review check_59572cad7cb7_44 e = .missing ↔ gap check_59572cad7cb7_44 e :=
  gap_iff check_59572cad7cb7_44 e
example : tests check_59572cad7cb7_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第五条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，
建立与健全事项
-/
def check_72ee10df47e5_5 : Rule := ⟨.both, "人民法院、人民检察院、公安机关、司法行政部门", "沟通协调机制"⟩
theorem rule_72ee10df47e5_5 (e : Evidence) :
    review check_72ee10df47e5_5 e = .missing ↔ gap check_72ee10df47e5_5 e :=
  gap_iff check_72ee10df47e5_5 e
example : tests check_72ee10df47e5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第六条（节选）　教育行政部门、学校应当将国家版图意识教育纳入中小学教学内容，
纳入或列入事项
-/
def check_8d56befcd458_6 : Rule := ⟨.includeIn "中小学教学内容", "教育行政部门、学校", "国家版图意识教育"⟩
theorem rule_8d56befcd458_6 (e : Evidence) :
    review check_8d56befcd458_6 e = .missing ↔ gap check_8d56befcd458_6 e :=
  gap_iff check_8d56befcd458_6 e
example : tests check_8d56befcd458_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十二条（节选）　经营者应当建立文明服务、售后服务以及接受消费者监督等规章制度，
建立或设立事项
-/
def check_c45a9b0f604d_32 : Rule := ⟨.establish, "经营者", "文明服务、售后服务以及接受消费者监督等规章制度"⟩
theorem rule_c45a9b0f604d_32 (e : Evidence) :
    review check_c45a9b0f604d_32 e = .missing ↔ gap check_c45a9b0f604d_32 e :=
  gap_iff check_c45a9b0f604d_32 e
example : tests check_c45a9b0f604d_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十九条（节选）　县级以上人民政府应当将公共消防设施的建设、维护资金列入本级财政预算；
纳入或列入事项
-/
def check_c61207ddad50_19 : Rule := ⟨.includeIn "本级财政预算", "县级以上人民政府", "公共消防设施的建设、维护资金"⟩
theorem rule_c61207ddad50_19 (e : Evidence) :
    review check_c61207ddad50_19 e = .missing ↔ gap check_c61207ddad50_19 e :=
  gap_iff check_c61207ddad50_19 e
example : tests check_c61207ddad50_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十七条（节选）　大型商场、公共娱乐场所应当建立适合自身需要的专职消防组织，
建立或设立事项
-/
def check_c61207ddad50_47 : Rule := ⟨.establish, "大型商场、公共娱乐场所", "适合自身需要的专职消防组织"⟩
theorem rule_c61207ddad50_47 (e : Evidence) :
    review check_c61207ddad50_47 e = .missing ↔ gap check_c61207ddad50_47 e :=
  gap_iff check_c61207ddad50_47 e
example : tests check_c61207ddad50_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十九条（节选）　联防队、巡防队和保安组织应当将消防工作纳入职责范围，
纳入或列入事项
-/
def check_c61207ddad50_49 : Rule := ⟨.includeIn "职责范围", "联防队、巡防队和保安组织", "消防工作"⟩
theorem rule_c61207ddad50_49 (e : Evidence) :
    review check_c61207ddad50_49 e = .missing ↔ gap check_c61207ddad50_49 e :=
  gap_iff check_c61207ddad50_49 e
example : tests check_c61207ddad50_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十一条（节选）　司法机关、行政执法机关应当建立健全涉案财物保管制度，
建立与健全事项
-/
def check_7a7a9e3bc31f_11 : Rule := ⟨.both, "司法机关、行政执法机关", "涉案财物保管制度"⟩
theorem rule_7a7a9e3bc31f_11 (e : Evidence) :
    review check_7a7a9e3bc31f_11 e = .missing ↔ gap check_7a7a9e3bc31f_11 e :=
  gap_iff check_7a7a9e3bc31f_11 e
example : tests check_7a7a9e3bc31f_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十七条（节选）　燃气经营企业应当建立健全燃气安全评估和风险管理体系，
建立与健全事项
-/
def check_1132a22bf4fd_47 : Rule := ⟨.both, "燃气经营企业", "燃气安全评估和风险管理体系"⟩
theorem rule_1132a22bf4fd_47 (e : Evidence) :
    review check_1132a22bf4fd_47 e = .missing ↔ gap check_1132a22bf4fd_47 e :=
  gap_iff check_1132a22bf4fd_47 e
example : tests check_1132a22bf4fd_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十八条（节选）　街道办事处、乡镇人民政府应当建立物业管理联席会议制度。
建立或设立事项
-/
def check_f97e84ca3def_78 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "物业管理联席会议制度"⟩
theorem rule_f97e84ca3def_78 (e : Evidence) :
    review check_f97e84ca3def_78 e = .missing ↔ gap check_f97e84ca3def_78 e :=
  gap_iff check_f97e84ca3def_78 e
example : tests check_f97e84ca3def_78 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第五条（节选）　县级以上矛盾纠纷多元预防化解综合协调机构，应当完善矛盾纠纷多元预防化解工作协调机制，
健全或完善事项
-/
def check_2b4ffb3c0643_5 : Rule := ⟨.improve, "县级以上矛盾纠纷多元预防化解综合协调机构，", "矛盾纠纷多元预防化解工作协调机制"⟩
theorem rule_2b4ffb3c0643_5 (e : Evidence) :
    review check_2b4ffb3c0643_5 e = .missing ↔ gap check_2b4ffb3c0643_5 e :=
  gap_iff check_2b4ffb3c0643_5 e
example : tests check_2b4ffb3c0643_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十六条（节选）　各级人民政府及其有关部门应当建立矛盾纠纷排查预警机制，
建立或设立事项
-/
def check_2b4ffb3c0643_16 : Rule := ⟨.establish, "各级人民政府及其有关部门", "矛盾纠纷排查预警机制"⟩
theorem rule_2b4ffb3c0643_16 (e : Evidence) :
    review check_2b4ffb3c0643_16 e = .missing ↔ gap check_2b4ffb3c0643_16 e :=
  gap_iff check_2b4ffb3c0643_16 e
example : tests check_2b4ffb3c0643_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十七条（节选）　乡镇人民政府（街道办事处）应当建立分片定责、日常巡查、逐级报告等矛盾纠纷排查工作制度，
建立或设立事项
-/
def check_2b4ffb3c0643_17 : Rule := ⟨.establish, "乡镇人民政府（街道办事处）", "分片定责、日常巡查、逐级报告等矛盾纠纷排查工作制度"⟩
theorem rule_2b4ffb3c0643_17 (e : Evidence) :
    review check_2b4ffb3c0643_17 e = .missing ↔ gap check_2b4ffb3c0643_17 e :=
  gap_iff check_2b4ffb3c0643_17 e
example : tests check_2b4ffb3c0643_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十九条（节选）　人民法院、人民检察院、公安机关应当建立联合防范和打击虚假诉讼工作机制，
建立或设立事项
-/
def check_2b4ffb3c0643_19 : Rule := ⟨.establish, "人民法院、人民检察院、公安机关", "联合防范和打击虚假诉讼工作机制"⟩
theorem rule_2b4ffb3c0643_19 (e : Evidence) :
    review check_2b4ffb3c0643_19 e = .missing ↔ gap check_2b4ffb3c0643_19 e :=
  gap_iff check_2b4ffb3c0643_19 e
example : tests check_2b4ffb3c0643_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三十九条（节选）　乡镇人民政府（街道办事处）应当建立健全矛盾纠纷化解工作机制。
建立与健全事项
-/
def check_2b4ffb3c0643_39 : Rule := ⟨.both, "乡镇人民政府（街道办事处）", "矛盾纠纷化解工作机制"⟩
theorem rule_2b4ffb3c0643_39 (e : Evidence) :
    review check_2b4ffb3c0643_39 e = .missing ↔ gap check_2b4ffb3c0643_39 e :=
  gap_iff check_2b4ffb3c0643_39 e
example : tests check_2b4ffb3c0643_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十四条（节选）　各级人民政府应当建立诚信督导机制，
建立或设立事项
-/
def check_d26d6050f7b1_54 : Rule := ⟨.establish, "各级人民政府", "诚信督导机制"⟩
theorem rule_d26d6050f7b1_54 (e : Evidence) :
    review check_d26d6050f7b1_54 e = .missing ↔ gap check_d26d6050f7b1_54 e :=
  gap_iff check_d26d6050f7b1_54 e
example : tests check_d26d6050f7b1_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十六条（节选）　各级审判机关、检察机关应当完善监督制约机制，
健全或完善事项
-/
def check_d26d6050f7b1_56 : Rule := ⟨.improve, "各级审判机关、检察机关", "监督制约机制"⟩
theorem rule_d26d6050f7b1_56 (e : Evidence) :
    review check_d26d6050f7b1_56 e = .missing ↔ gap check_d26d6050f7b1_56 e :=
  gap_iff check_d26d6050f7b1_56 e
example : tests check_d26d6050f7b1_56 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第七条（节选）　各级社会治安综合治理委员会应当建立监督检查制度和考核制度，
建立或设立事项
-/
def check_e3c15382db1c_7 : Rule := ⟨.establish, "各级社会治安综合治理委员会", "监督检查制度和考核制度"⟩
theorem rule_e3c15382db1c_7 (e : Evidence) :
    review check_e3c15382db1c_7 e = .missing ↔ gap check_e3c15382db1c_7 e :=
  gap_iff check_e3c15382db1c_7 e
example : tests check_e3c15382db1c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十一条（节选）　工矿、商贸、交通运输、建筑施工、旅游、学校等企事业单位应当建立健全安全制度，
建立与健全事项
-/
def check_e3c15382db1c_11 : Rule := ⟨.both, "工矿、商贸、交通运输、建筑施工、旅游、学校等企事业单位", "安全制度"⟩
theorem rule_e3c15382db1c_11 (e : Evidence) :
    review check_e3c15382db1c_11 e = .missing ↔ gap check_e3c15382db1c_11 e :=
  gap_iff check_e3c15382db1c_11 e
example : tests check_e3c15382db1c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十五条（节选）　各级人民政府及有关部门应当建立矛盾纠纷排查预警机制，
建立或设立事项
-/
def check_414b8e932f98_35 : Rule := ⟨.establish, "各级人民政府及有关部门", "矛盾纠纷排查预警机制"⟩
theorem rule_414b8e932f98_35 (e : Evidence) :
    review check_414b8e932f98_35 e = .missing ↔ gap check_414b8e932f98_35 e :=
  gap_iff check_414b8e932f98_35 e
example : tests check_414b8e932f98_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第五十一条（节选）　教育、公安、交通运输、文化和旅游、应急管理、市场监管、城市管理、消防救援等有关部门和机构应当将校园及周边安全纳入社会治安整体防控体系，
纳入或列入事项
-/
def check_414b8e932f98_51 : Rule := ⟨.includeIn "社会治安整体防控体系", "教育、公安、交通运输、文化和旅游、应急管理、市场监管、城市管理、消防救援等有关部门和机构", "校园及周边安全"⟩
theorem rule_414b8e932f98_51 (e : Evidence) :
    review check_414b8e932f98_51 e = .missing ↔ gap check_414b8e932f98_51 e :=
  gap_iff check_414b8e932f98_51 e
example : tests check_414b8e932f98_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第十九条（节选）　图书出版、发行单位应当将社会科学普及作品纳入出版、发行计划，
纳入或列入事项
-/
def check_6dc7fcfb8e83_19 : Rule := ⟨.includeIn "出版、发行计划", "图书出版、发行单位", "社会科学普及作品"⟩
theorem rule_6dc7fcfb8e83_19 (e : Evidence) :
    review check_6dc7fcfb8e83_19 e = .missing ↔ gap check_6dc7fcfb8e83_19 e :=
  gap_iff check_6dc7fcfb8e83_19 e
example : tests check_6dc7fcfb8e83_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十六条（节选）　各级人民政府应当将社会科学普及场馆及设施的建设纳入城乡建设规划；
纳入或列入事项
-/
def check_6dc7fcfb8e83_26 : Rule := ⟨.includeIn "城乡建设规划", "各级人民政府", "社会科学普及场馆及设施的建设"⟩
theorem rule_6dc7fcfb8e83_26 (e : Evidence) :
    review check_6dc7fcfb8e83_26 e = .missing ↔ gap check_6dc7fcfb8e83_26 e :=
  gap_iff check_6dc7fcfb8e83_26 e
example : tests check_6dc7fcfb8e83_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十二条（节选）　社会科学界联合会应当建立社会科学普及指导员制度，
建立或设立事项
-/
def check_6dc7fcfb8e83_32 : Rule := ⟨.establish, "社会科学界联合会", "社会科学普及指导员制度"⟩
theorem rule_6dc7fcfb8e83_32 (e : Evidence) :
    review check_6dc7fcfb8e83_32 e = .missing ↔ gap check_6dc7fcfb8e83_32 e :=
  gap_iff check_6dc7fcfb8e83_32 e
example : tests check_6dc7fcfb8e83_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十一条（节选）　卫生健康行政部门、从事人工终止妊娠手术的机构以及开展助产技术服务的机构，应当建立健全有关制度，
建立与健全事项
-/
def check_009fc2d4fca4_11 : Rule := ⟨.both, "卫生健康行政部门、从事人工终止妊娠手术的机构以及开展助产技术服务的机构，", "有关制度"⟩
theorem rule_009fc2d4fca4_11 (e : Evidence) :
    review check_009fc2d4fca4_11 e = .missing ↔ gap check_009fc2d4fca4_11 e :=
  gap_iff check_009fc2d4fca4_11 e
example : tests check_009fc2d4fca4_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十二条（节选）　使用机构必须建立真实、完整的终止妊娠药品购买、使用记录。
建立或设立事项
-/
def check_009fc2d4fca4_12 : Rule := ⟨.establish, "使用机构", "真实、完整的终止妊娠药品购买、使用记录"⟩
theorem rule_009fc2d4fca4_12 (e : Evidence) :
    review check_009fc2d4fca4_12 e = .missing ↔ gap check_009fc2d4fca4_12 e :=
  gap_iff check_009fc2d4fca4_12 e
example : tests check_009fc2d4fca4_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十四条（节选）　交通运输经营者、管理者应当建立健全驾驶人员涉毒筛查制度，
建立与健全事项
-/
def check_cfdbd5f9f651_24 : Rule := ⟨.both, "交通运输经营者、管理者", "驾驶人员涉毒筛查制度"⟩
theorem rule_cfdbd5f9f651_24 (e : Evidence) :
    review check_cfdbd5f9f651_24 e = .missing ↔ gap check_cfdbd5f9f651_24 e :=
  gap_iff check_cfdbd5f9f651_24 e
example : tests check_cfdbd5f9f651_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第二十三条（节选）　省科学技术协会应当建立科技馆评价体系，
建立或设立事项
-/
def check_4fce27b38f0f_23 : Rule := ⟨.establish, "省科学技术协会", "科技馆评价体系"⟩
theorem rule_4fce27b38f0f_23 (e : Evidence) :
    review check_4fce27b38f0f_23 e = .missing ↔ gap check_4fce27b38f0f_23 e :=
  gap_iff check_4fce27b38f0f_23 e
example : tests check_4fce27b38f0f_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十四条（节选）　县级以上人民政府应当将科普场馆、设施建设纳入城乡建设规划和基本建设计划，
纳入或列入事项
-/
def check_0f80bf35f19a_24 : Rule := ⟨.includeIn "城乡建设规划和基本建设计划", "县级以上人民政府", "科普场馆、设施建设"⟩
theorem rule_0f80bf35f19a_24 (e : Evidence) :
    review check_0f80bf35f19a_24 e = .missing ↔ gap check_0f80bf35f19a_24 e :=
  gap_iff check_0f80bf35f19a_24 e
example : tests check_0f80bf35f19a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十一条（节选）　河南省科学院应当完善科技成果转移转化体系，
健全或完善事项
-/
def check_beedab703199_21 : Rule := ⟨.improve, "河南省科学院", "科技成果转移转化体系"⟩
theorem rule_beedab703199_21 (e : Evidence) :
    review check_beedab703199_21 e = .missing ↔ gap check_beedab703199_21 e :=
  gap_iff check_beedab703199_21 e
example : tests check_beedab703199_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十七条（节选）　河南省科学院应当建立以首席科学家、首席工程师、项目负责人为核心的科技创新组织管理制度，
建立或设立事项
-/
def check_beedab703199_27 : Rule := ⟨.establish, "河南省科学院", "以首席科学家、首席工程师、项目负责人为核心的科技创新组织管理制度"⟩
theorem rule_beedab703199_27 (e : Evidence) :
    review check_beedab703199_27 e = .missing ↔ gap check_beedab703199_27 e :=
  gap_iff check_beedab703199_27 e
example : tests check_beedab703199_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十九条（节选）　河南省科学院应当建立全员岗位聘用制度。
建立或设立事项
-/
def check_beedab703199_29 : Rule := ⟨.establish, "河南省科学院", "全员岗位聘用制度"⟩
theorem rule_beedab703199_29 (e : Evidence) :
    review check_beedab703199_29 e = .missing ↔ gap check_beedab703199_29 e :=
  gap_iff check_beedab703199_29 e
example : tests check_beedab703199_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十七条（节选）　提供平台服务的网络运营者应当建立保障数据安全的平台规则和隐私保护制度，
建立或设立事项
-/
def check_01a0511e2fc0_27 : Rule := ⟨.establish, "提供平台服务的网络运营者", "保障数据安全的平台规则和隐私保护制度"⟩
theorem rule_01a0511e2fc0_27 (e : Evidence) :
    review check_01a0511e2fc0_27 e = .missing ↔ gap check_01a0511e2fc0_27 e :=
  gap_iff check_01a0511e2fc0_27 e
example : tests check_01a0511e2fc0_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第三十三条（节选）　县级以上人民政府人力资源社会保障部门应当建立职业培训信息化公共服务平台，
建立或设立事项
-/
def check_04015588d653_33 : Rule := ⟨.establish, "县级以上人民政府人力资源社会保障部门", "职业培训信息化公共服务平台"⟩
theorem rule_04015588d653_33 (e : Evidence) :
    review check_04015588d653_33 e = .missing ↔ gap check_04015588d653_33 e :=
  gap_iff check_04015588d653_33 e
example : tests check_04015588d653_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十条（节选）　新建、扩建、改建建设项目，应当制订节水措施方案，
制定文件
-/
def check_4e4c26197269_30 : Rule := ⟨.formulate, "新建、扩建、改建建设项目，", "节水措施方案"⟩
theorem rule_4e4c26197269_30 (e : Evidence) :
    review check_4e4c26197269_30 e = .missing ↔ gap check_4e4c26197269_30 e :=
  gap_iff check_4e4c26197269_30 e
example : tests check_4e4c26197269_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第八条（节选）　县级人大常委会应当建立常委会主任会议成员分工联系人大街道工委制度。
建立或设立事项
-/
def check_b24ce65ddeb5_8 : Rule := ⟨.establish, "县级人大常委会", "常委会主任会议成员分工联系人大街道工委制度"⟩
theorem rule_b24ce65ddeb5_8 (e : Evidence) :
    review check_b24ce65ddeb5_8 e = .missing ↔ gap check_b24ce65ddeb5_8 e :=
  gap_iff check_b24ce65ddeb5_8 e
example : tests check_b24ce65ddeb5_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十四条（节选）　劳动保障、建设等有关行政主管部门应当建立工资支付监控制度和工资保证金制度，
建立或设立事项
-/
def check_22cf6d0080c0_24 : Rule := ⟨.establish, "劳动保障、建设等有关行政主管部门", "工资支付监控制度和工资保证金制度"⟩
theorem rule_22cf6d0080c0_24 (e : Evidence) :
    review check_22cf6d0080c0_24 e = .missing ↔ gap check_22cf6d0080c0_24 e :=
  gap_iff check_22cf6d0080c0_24 e
example : tests check_22cf6d0080c0_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十四条（节选）　网络货运经营者应当健全实际承运人权益保护制度，
健全或完善事项
-/
def check_aaf8dcfed04b_34 : Rule := ⟨.improve, "网络货运经营者", "实际承运人权益保护制度"⟩
theorem rule_aaf8dcfed04b_34 (e : Evidence) :
    review check_aaf8dcfed04b_34 e = .missing ↔ gap check_aaf8dcfed04b_34 e :=
  gap_iff check_aaf8dcfed04b_34 e
example : tests check_aaf8dcfed04b_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第八条（节选）　依法成立的快递行业组织应当制定行业相应规范，
制定文件
-/
def check_4bce119aadf3_8 : Rule := ⟨.formulate, "依法成立的快递行业组织", "行业相应规范"⟩
theorem rule_4bce119aadf3_8 (e : Evidence) :
    review check_4bce119aadf3_8 e = .missing ↔ gap check_4bce119aadf3_8 e :=
  gap_iff check_4bce119aadf3_8 e
example : tests check_4bce119aadf3_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门应当编制露天矿山综合治理和生态修复专项规划，
编制文件
-/
def check_b8bf1e4c36dc_6 : Rule := ⟨.compile, "县级以上人民政府自然资源主管部门", "露天矿山综合治理和生态修复专项规划"⟩
theorem rule_b8bf1e4c36dc_6 (e : Evidence) :
    review check_b8bf1e4c36dc_6 e = .missing ↔ gap check_b8bf1e4c36dc_6 e :=
  gap_iff check_b8bf1e4c36dc_6 e
example : tests check_b8bf1e4c36dc_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十七条（节选）　县级以上人民政府自然资源主管部门应当建立露天矿山综合治理和生态修复投诉、举报机制，
建立或设立事项
-/
def check_b8bf1e4c36dc_27 : Rule := ⟨.establish, "县级以上人民政府自然资源主管部门", "露天矿山综合治理和生态修复投诉、举报机制"⟩
theorem rule_b8bf1e4c36dc_27 (e : Evidence) :
    review check_b8bf1e4c36dc_27 e = .missing ↔ gap check_b8bf1e4c36dc_27 e :=
  gap_iff check_b8bf1e4c36dc_27 e
example : tests check_b8bf1e4c36dc_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二十四条（节选）　列入非物质文化遗产代表性项目名录的项目，县级以上人民政府文化主管部门应当制定保护规划，
制定文件
-/
def check_29e69fa4323d_24 : Rule := ⟨.formulate, "列入非物质文化遗产代表性项目名录的项目，县级以上人民政府文化主管部门", "保护规划"⟩
theorem rule_29e69fa4323d_24 (e : Evidence) :
    review check_29e69fa4323d_24 e = .missing ↔ gap check_29e69fa4323d_24 e :=
  gap_iff check_29e69fa4323d_24 e
example : tests check_29e69fa4323d_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十四条（节选）　省交通运输主管部门应当建立健全清障救援工作考核机制，
建立与健全事项
-/
def check_36a9e4726305_34 : Rule := ⟨.both, "省交通运输主管部门", "清障救援工作考核机制"⟩
theorem rule_36a9e4726305_34 (e : Evidence) :
    review check_36a9e4726305_34 e = .missing ↔ gap check_36a9e4726305_34 e :=
  gap_iff check_36a9e4726305_34 e
example : tests check_36a9e4726305_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十四条（节选）　省、市、县（市、区）应当建立河长制考核制度，
建立或设立事项
-/
def check_af5bc69ebd3e_54 : Rule := ⟨.establish, "省、市、县（市、区）", "河长制考核制度"⟩
theorem rule_af5bc69ebd3e_54 (e : Evidence) :
    review check_af5bc69ebd3e_54 e = .missing ↔ gap check_af5bc69ebd3e_54 e :=
  gap_iff check_af5bc69ebd3e_54 e
example : tests check_af5bc69ebd3e_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第九条（节选）　各级防汛指挥机构应当建立黄河防汛督察制度，
建立或设立事项
-/
def check_ae42efeacc0d_9 : Rule := ⟨.establish, "各级防汛指挥机构", "黄河防汛督察制度"⟩
theorem rule_ae42efeacc0d_9 (e : Evidence) :
    review check_ae42efeacc0d_9 e = .missing ↔ gap check_ae42efeacc0d_9 e :=
  gap_iff check_ae42efeacc0d_9 e
example : tests check_ae42efeacc0d_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当将居民住宅区消防安全列入基层治理网格、基层治理平台管理服务事项，
纳入或列入事项
-/
def check_0c1eaaead68c_3 : Rule := ⟨.includeIn "基层治理网格、基层治理平台管理服务事项", "乡镇人民政府、街道办事处", "居民住宅区消防安全"⟩
theorem rule_0c1eaaead68c_3 (e : Evidence) :
    review check_0c1eaaead68c_3 e = .missing ↔ gap check_0c1eaaead68c_3 e :=
  gap_iff check_0c1eaaead68c_3 e
example : tests check_0c1eaaead68c_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第六条（节选）　学校应当将消防安全知识纳入教育、教学内容。
纳入或列入事项
-/
def check_0c1eaaead68c_6 : Rule := ⟨.includeIn "教育、教学内容", "学校", "消防安全知识"⟩
theorem rule_0c1eaaead68c_6 (e : Evidence) :
    review check_0c1eaaead68c_6 e = .missing ↔ gap check_0c1eaaead68c_6 e :=
  gap_iff check_0c1eaaead68c_6 e
example : tests check_0c1eaaead68c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四条（节选）　实验区应当建立健全容错纠错机制，
建立与健全事项
-/
def check_06a9b1e47c9b_4 : Rule := ⟨.both, "实验区", "容错纠错机制"⟩
theorem rule_06a9b1e47c9b_4 (e : Evidence) :
    review check_06a9b1e47c9b_4 e = .missing ↔ gap check_06a9b1e47c9b_4 e :=
  gap_iff check_06a9b1e47c9b_4 e
example : tests check_06a9b1e47c9b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十条（节选）　实验区应当制定产业政策与准入标准，
制定文件
-/
def check_06a9b1e47c9b_20 : Rule := ⟨.formulate, "实验区", "产业政策与准入标准"⟩
theorem rule_06a9b1e47c9b_20 (e : Evidence) :
    review check_06a9b1e47c9b_20 e = .missing ↔ gap check_06a9b1e47c9b_20 e :=
  gap_iff check_06a9b1e47c9b_20 e
example : tests check_06a9b1e47c9b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十七条（节选）　实验区应当建立科技型中小企业融资担保风险补偿机制，
建立或设立事项
-/
def check_06a9b1e47c9b_37 : Rule := ⟨.establish, "实验区", "科技型中小企业融资担保风险补偿机制"⟩
theorem rule_06a9b1e47c9b_37 (e : Evidence) :
    review check_06a9b1e47c9b_37 e = .missing ↔ gap check_06a9b1e47c9b_37 e :=
  gap_iff check_06a9b1e47c9b_37 e
example : tests check_06a9b1e47c9b_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十八条（节选）　实验区应当编制符合实际需要的人才发展专项规划，
编制文件
-/
def check_06a9b1e47c9b_48 : Rule := ⟨.compile, "实验区", "符合实际需要的人才发展专项规划"⟩
theorem rule_06a9b1e47c9b_48 (e : Evidence) :
    review check_06a9b1e47c9b_48 e = .missing ↔ gap check_06a9b1e47c9b_48 e :=
  gap_iff check_06a9b1e47c9b_48 e
example : tests check_06a9b1e47c9b_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十七条（节选）　实验区应当完善政府、工会和企业代表组织参与的三方劳动关系协调机制，
健全或完善事项
-/
def check_06a9b1e47c9b_57 : Rule := ⟨.improve, "实验区", "政府、工会和企业代表组织参与的三方劳动关系协调机制"⟩
theorem rule_06a9b1e47c9b_57 (e : Evidence) :
    review check_06a9b1e47c9b_57 e = .missing ↔ gap check_06a9b1e47c9b_57 e :=
  gap_iff check_06a9b1e47c9b_57 e
example : tests check_06a9b1e47c9b_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四条（节选）　自主创新示范区所在地省辖市人民政府应当建立健全相应的领导体制和工作推进机制，
建立与健全事项
-/
def check_031ee4911312_4 : Rule := ⟨.both, "自主创新示范区所在地省辖市人民政府", "相应的领导体制和工作推进机制"⟩
theorem rule_031ee4911312_4 (e : Evidence) :
    review check_031ee4911312_4 e = .missing ↔ gap check_031ee4911312_4 e :=
  gap_iff check_031ee4911312_4 e
example : tests check_031ee4911312_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十条（节选）　省人民政府、自主创新示范区所在地省辖市人民政府和管理委员会应当建立健全自主创新奖励制度，
建立与健全事项
-/
def check_031ee4911312_30 : Rule := ⟨.both, "省人民政府、自主创新示范区所在地省辖市人民政府和管理委员会", "自主创新奖励制度"⟩
theorem rule_031ee4911312_30 (e : Evidence) :
    review check_031ee4911312_30 e = .missing ↔ gap check_031ee4911312_30 e :=
  gap_iff check_031ee4911312_30 e
example : tests check_031ee4911312_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十四条（节选）　自主创新示范区应当建立人才综合服务平台，
建立或设立事项
-/
def check_031ee4911312_44 : Rule := ⟨.establish, "自主创新示范区", "人才综合服务平台"⟩
theorem rule_031ee4911312_44 (e : Evidence) :
    review check_031ee4911312_44 e = .missing ↔ gap check_031ee4911312_44 e :=
  gap_iff check_031ee4911312_44 e
example : tests check_031ee4911312_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十四条（节选）　自主创新示范区应当建立健全科教资源、人才管理协调机制，
建立与健全事项
-/
def check_031ee4911312_54 : Rule := ⟨.both, "自主创新示范区", "科教资源、人才管理协调机制"⟩
theorem rule_031ee4911312_54 (e : Evidence) :
    review check_031ee4911312_54 e = .missing ↔ gap check_031ee4911312_54 e :=
  gap_iff check_031ee4911312_54 e
example : tests check_031ee4911312_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十八条（节选）　省直有关部门、自主创新示范区所在地省辖市有关单位应当建立健全巡视巡察、审计、财政监督检查结果信息共享、协同互认机制，
建立与健全事项
-/
def check_031ee4911312_58 : Rule := ⟨.both, "省直有关部门、自主创新示范区所在地省辖市有关单位", "巡视巡察、审计、财政监督检查结果信息共享、协同互认机制"⟩
theorem rule_031ee4911312_58 (e : Evidence) :
    review check_031ee4911312_58 e = .missing ↔ gap check_031ee4911312_58 e :=
  gap_iff check_031ee4911312_58 e
example : tests check_031ee4911312_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十二条（节选）　自主创新示范区应当建立民商事纠纷多元化解决机制。
建立或设立事项
-/
def check_031ee4911312_62 : Rule := ⟨.establish, "自主创新示范区", "民商事纠纷多元化解决机制"⟩
theorem rule_031ee4911312_62 (e : Evidence) :
    review check_031ee4911312_62 e = .missing ↔ gap check_031ee4911312_62 e :=
  gap_iff check_031ee4911312_62 e
example : tests check_031ee4911312_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十三条（节选）　自主创新示范区应当建立科学、民主、依法决策机制，
建立或设立事项
-/
def check_031ee4911312_63 : Rule := ⟨.establish, "自主创新示范区", "科学、民主、依法决策机制"⟩
theorem rule_031ee4911312_63 (e : Evidence) :
    review check_031ee4911312_63 e = .missing ↔ gap check_031ee4911312_63 e :=
  gap_iff check_031ee4911312_63 e
example : tests check_031ee4911312_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
