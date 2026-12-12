import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十二条（节选）　实验区应当建立城乡均衡发展的养老、医疗、住房等各项社会保障制度，
建立或设立事项
-/
def check_f566009be44a_42 : Rule := ⟨.establish, "实验区", "城乡均衡发展的养老、医疗、住房等各项社会保障制度"⟩
theorem rule_f566009be44a_42 (e : Evidence) :
    review check_f566009be44a_42 e = .missing ↔ gap check_f566009be44a_42 e :=
  gap_iff check_f566009be44a_42 e
example : tests check_f566009be44a_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十五条（节选）　实验区应当建立境内外人才引进、使用、评价和激励机制，
建立或设立事项
-/
def check_f566009be44a_45 : Rule := ⟨.establish, "实验区", "境内外人才引进、使用、评价和激励机制"⟩
theorem rule_f566009be44a_45 (e : Evidence) :
    review check_f566009be44a_45 e = .missing ↔ gap check_f566009be44a_45 e :=
  gap_iff check_f566009be44a_45 e
example : tests check_f566009be44a_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十六条（节选）　市、县（市、区）卫生健康主管部门应当完善基层医疗服务网络，
健全或完善事项
-/
def check_d74f3835b931_26 : Rule := ⟨.improve, "市、县（市、区）卫生健康主管部门", "基层医疗服务网络"⟩
theorem rule_d74f3835b931_26 (e : Evidence) :
    review check_d74f3835b931_26 e = .missing ↔ gap check_d74f3835b931_26 e :=
  gap_iff check_d74f3835b931_26 e
example : tests check_d74f3835b931_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十九条（节选）　市、县（市、区）民政主管部门应当建立居家养老服务举报投诉制度，
建立或设立事项
-/
def check_d74f3835b931_39 : Rule := ⟨.establish, "市、县（市、区）民政主管部门", "居家养老服务举报投诉制度"⟩
theorem rule_d74f3835b931_39 (e : Evidence) :
    review check_d74f3835b931_39 e = .missing ↔ gap check_d74f3835b931_39 e :=
  gap_iff check_d74f3835b931_39 e
example : tests check_d74f3835b931_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十一条（节选）　施工单位应当建立健全应急救援体系，
建立与健全事项
-/
def check_88fe87251209_21 : Rule := ⟨.both, "施工单位", "应急救援体系"⟩
theorem rule_88fe87251209_21 (e : Evidence) :
    review check_88fe87251209_21 e = .missing ↔ gap check_88fe87251209_21 e :=
  gap_iff check_88fe87251209_21 e
example : tests check_88fe87251209_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第九条（节选）　县级以上地方人民政府在培育和发展人力资源市场中，应当建立政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制，
建立或设立事项
-/
def check_863a85107256_9 : Rule := ⟨.establish, "县级以上地方人民政府在培育和发展人力资源市场中，", "政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制"⟩
theorem rule_863a85107256_9 (e : Evidence) :
    review check_863a85107256_9 e = .missing ↔ gap check_863a85107256_9 e :=
  gap_iff check_863a85107256_9 e
example : tests check_863a85107256_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十三条（节选）　人力资源服务机构发布人力资源供求信息，应当建立健全信息发布审查和投诉处理机制，
建立与健全事项
-/
def check_863a85107256_33 : Rule := ⟨.both, "人力资源服务机构发布人力资源供求信息，", "信息发布审查和投诉处理机制"⟩
theorem rule_863a85107256_33 (e : Evidence) :
    review check_863a85107256_33 e = .missing ↔ gap check_863a85107256_33 e :=
  gap_iff check_863a85107256_33 e
example : tests check_863a85107256_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第八条（节选）　省人大常委会应当完善代表工作信息化系统，
健全或完善事项
-/
def check_99fcf72dac5d_8 : Rule := ⟨.improve, "省人大常委会", "代表工作信息化系统"⟩
theorem rule_99fcf72dac5d_8 (e : Evidence) :
    review check_99fcf72dac5d_8 e = .missing ↔ gap check_99fcf72dac5d_8 e :=
  gap_iff check_99fcf72dac5d_8 e
example : tests check_99fcf72dac5d_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十四条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院以及其他机关和组织应当建立内部督查制度，
建立或设立事项
-/
def check_99fcf72dac5d_34 : Rule := ⟨.establish, "省人民政府、省监察委员会、省高级人民法院、省人民检察院以及其他机关和组织", "内部督查制度"⟩
theorem rule_99fcf72dac5d_34 (e : Evidence) :
    review check_99fcf72dac5d_34 e = .missing ↔ gap check_99fcf72dac5d_34 e :=
  gap_iff check_99fcf72dac5d_34 e
example : tests check_99fcf72dac5d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第五条（节选）　县级以上地方人民政府应当把体育产业的发展目标纳入国民经济和社会发展的总体规划；
纳入或列入事项
-/
def check_a3a2749317dd_5 : Rule := ⟨.includeIn "国民经济和社会发展的总体规划", "县级以上地方人民政府", "体育产业的发展目标"⟩
theorem rule_a3a2749317dd_5 (e : Evidence) :
    review check_a3a2749317dd_5 e = .missing ↔ gap check_a3a2749317dd_5 e :=
  gap_iff check_a3a2749317dd_5 e
example : tests check_a3a2749317dd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十一条（节选）　体育行政管理部门与其他有关行政管理部门之间应当建立体育经营活动管理信息共享渠道，
建立或设立事项
-/
def check_a3a2749317dd_11 : Rule := ⟨.establish, "体育行政管理部门与其他有关行政管理部门之间", "体育经营活动管理信息共享渠道"⟩
theorem rule_a3a2749317dd_11 (e : Evidence) :
    review check_a3a2749317dd_11 e = .missing ↔ gap check_a3a2749317dd_11 e :=
  gap_iff check_a3a2749317dd_11 e
example : tests check_a3a2749317dd_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十八条（节选）　体育行政管理部门应当建立健全监督制度，
建立与健全事项
-/
def check_a3a2749317dd_18 : Rule := ⟨.both, "体育行政管理部门", "监督制度"⟩
theorem rule_a3a2749317dd_18 (e : Evidence) :
    review check_a3a2749317dd_18 e = .missing ↔ gap check_a3a2749317dd_18 e :=
  gap_iff check_a3a2749317dd_18 e
example : tests check_a3a2749317dd_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十六条（节选）　平台企业应当建立健全平台管理制度，
建立与健全事项
-/
def check_189e56389d61_16 : Rule := ⟨.both, "平台企业", "平台管理制度"⟩
theorem rule_189e56389d61_16 (e : Evidence) :
    review check_189e56389d61_16 e = .missing ↔ gap check_189e56389d61_16 e :=
  gap_iff check_189e56389d61_16 e
example : tests check_189e56389d61_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十九条（节选）　水泥、预拌混凝土和预拌砂浆生产企业，应当建立健全质量、计量管理制度，
建立与健全事项
-/
def check_c40d9fef15ef_19 : Rule := ⟨.both, "水泥、预拌混凝土和预拌砂浆生产企业，", "质量、计量管理制度"⟩
theorem rule_c40d9fef15ef_19 (e : Evidence) :
    review check_c40d9fef15ef_19 e = .missing ↔ gap check_c40d9fef15ef_19 e :=
  gap_iff check_c40d9fef15ef_19 e
example : tests check_c40d9fef15ef_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十七条（节选）　工业、商贸、物流企业应当建立物流统计台帐，
建立或设立事项
-/
def check_63bd457f2811_17 : Rule := ⟨.establish, "工业、商贸、物流企业", "物流统计台帐"⟩
theorem rule_63bd457f2811_17 (e : Evidence) :
    review check_63bd457f2811_17 e = .missing ↔ gap check_63bd457f2811_17 e :=
  gap_iff check_63bd457f2811_17 e
example : tests check_63bd457f2811_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十一条（节选）　省人民政府人力资源和社会保障、科学技术、教育以及其他有关部门应当建立符合科技成果转化工作特点的职称评审制度，
建立或设立事项
-/
def check_36b1793e431f_41 : Rule := ⟨.establish, "省人民政府人力资源和社会保障、科学技术、教育以及其他有关部门", "符合科技成果转化工作特点的职称评审制度"⟩
theorem rule_36b1793e431f_41 (e : Evidence) :
    review check_36b1793e431f_41 e = .missing ↔ gap check_36b1793e431f_41 e :=
  gap_iff check_36b1793e431f_41 e
example : tests check_36b1793e431f_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第二十三条（节选）　县级以上地方人民政府教育行政部门应当将闽台职业教育纳入教育督导范围；
纳入或列入事项
-/
def check_52a10519b3e4_23 : Rule := ⟨.includeIn "教育督导范围", "县级以上地方人民政府教育行政部门", "闽台职业教育"⟩
theorem rule_52a10519b3e4_23 (e : Evidence) :
    review check_52a10519b3e4_23 e = .missing ↔ gap check_52a10519b3e4_23 e :=
  gap_iff check_52a10519b3e4_23 e
example : tests check_52a10519b3e4_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十二条（节选）　县级以上地方人民政府应当将公共文化设施建设纳入本级国土空间规划，
纳入或列入事项
-/
def check_21e41f5ac9d3_12 : Rule := ⟨.includeIn "本级国土空间规划", "县级以上地方人民政府", "公共文化设施建设"⟩
theorem rule_21e41f5ac9d3_12 (e : Evidence) :
    review check_21e41f5ac9d3_12 e = .missing ↔ gap check_21e41f5ac9d3_12 e :=
  gap_iff check_21e41f5ac9d3_12 e
example : tests check_21e41f5ac9d3_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十条（节选）　县级以上地方人民政府应当建立优质文化资源直达基层机制，
建立或设立事项
-/
def check_21e41f5ac9d3_30 : Rule := ⟨.establish, "县级以上地方人民政府", "优质文化资源直达基层机制"⟩
theorem rule_21e41f5ac9d3_30 (e : Evidence) :
    review check_21e41f5ac9d3_30 e = .missing ↔ gap check_21e41f5ac9d3_30 e :=
  gap_iff check_21e41f5ac9d3_30 e
example : tests check_21e41f5ac9d3_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十五条（节选）　农业投资项目的主管部门和使用部门，应当建立健全农业投资的管理、核算、监督和报告制度，
建立与健全事项
-/
def check_f9c95c2d7e41_25 : Rule := ⟨.both, "农业投资项目的主管部门和使用部门，", "农业投资的管理、核算、监督和报告制度"⟩
theorem rule_f9c95c2d7e41_25 (e : Evidence) :
    review check_f9c95c2d7e41_25 e = .missing ↔ gap check_f9c95c2d7e41_25 e :=
  gap_iff check_f9c95c2d7e41_25 e
example : tests check_f9c95c2d7e41_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十八条（节选）　县级以上地方人民政府农业行政主管部门及其他有关部门应当建立农民专业合作社名录，
建立或设立事项
-/
def check_a8884e08eb54_18 : Rule := ⟨.establish, "县级以上地方人民政府农业行政主管部门及其他有关部门", "农民专业合作社名录"⟩
theorem rule_a8884e08eb54_18 (e : Evidence) :
    review check_a8884e08eb54_18 e = .missing ↔ gap check_a8884e08eb54_18 e :=
  gap_iff check_a8884e08eb54_18 e
example : tests check_a8884e08eb54_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十七条（节选）　收取农民负担款项的部门和单位，应当建立健全财务管理制度，
建立与健全事项
-/
def check_0e82387f850e_17 : Rule := ⟨.both, "收取农民负担款项的部门和单位，", "财务管理制度"⟩
theorem rule_0e82387f850e_17 (e : Evidence) :
    review check_0e82387f850e_17 e = .missing ↔ gap check_0e82387f850e_17 e :=
  gap_iff check_0e82387f850e_17 e
example : tests check_0e82387f850e_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第五条（节选）　省、设区的市和侨务重点县（市、区）应当建立华侨权益保障协调工作机制，
建立或设立事项
-/
def check_adcfa1acd905_5 : Rule := ⟨.establish, "省、设区的市和侨务重点县（市、区）", "华侨权益保障协调工作机制"⟩
theorem rule_adcfa1acd905_5 (e : Evidence) :
    review check_adcfa1acd905_5 e = .missing ↔ gap check_adcfa1acd905_5 e :=
  gap_iff check_adcfa1acd905_5 e
example : tests check_adcfa1acd905_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第十三条（节选）　县级人民政府应当将反走私治理纳入网格化监督管理体系，
纳入或列入事项
-/
def check_3f50f37c1f6e_13 : Rule := ⟨.includeIn "网格化监督管理体系", "县级人民政府", "反走私治理"⟩
theorem rule_3f50f37c1f6e_13 (e : Evidence) :
    review check_3f50f37c1f6e_13 e = .missing ↔ gap check_3f50f37c1f6e_13 e :=
  gap_iff check_3f50f37c1f6e_13 e
example : tests check_3f50f37c1f6e_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十三条（节选）　县级以上地方各级人大常委会应当将规范性文件备案审查工作列入年度工作计划。
纳入或列入事项
-/
def check_74d45ed4ac3e_33 : Rule := ⟨.includeIn "年度工作计划", "县级以上地方各级人大常委会", "规范性文件备案审查工作"⟩
theorem rule_74d45ed4ac3e_33 (e : Evidence) :
    review check_74d45ed4ac3e_33 e = .missing ↔ gap check_74d45ed4ac3e_33 e :=
  gap_iff check_74d45ed4ac3e_33 e
example : tests check_74d45ed4ac3e_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十四条（节选）　人大常委会讨论、决定重大事项，应当建立健全意见采纳情况反馈机制。
建立与健全事项
-/
def check_08c489470381_14 : Rule := ⟨.both, "人大常委会讨论、决定重大事项，", "意见采纳情况反馈机制"⟩
theorem rule_08c489470381_14 (e : Evidence) :
    review check_08c489470381_14 e = .missing ↔ gap check_08c489470381_14 e :=
  gap_iff check_08c489470381_14 e
example : tests check_08c489470381_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十条（节选）　省人民政府生态环境主管部门应当建立工业固体废物、危险废物等固体废物污染环境防治信息平台，
建立或设立事项
-/
def check_6ab292aad60d_10 : Rule := ⟨.establish, "省人民政府生态环境主管部门", "工业固体废物、危险废物等固体废物污染环境防治信息平台"⟩
theorem rule_6ab292aad60d_10 (e : Evidence) :
    review check_6ab292aad60d_10 e = .missing ↔ gap check_6ab292aad60d_10 e :=
  gap_iff check_6ab292aad60d_10 e
example : tests check_6ab292aad60d_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十九条（节选）　按照国家有关规定开展企业外排废水和周边地下水监测，监测结果有超标情况的，应当制定整改方案，
制定文件
-/
def check_6ab292aad60d_19 : Rule := ⟨.formulate, "按照国家有关规定开展企业外排废水和周边地下水监测，监测结果有超标情况的，", "整改方案"⟩
theorem rule_6ab292aad60d_19 (e : Evidence) :
    review check_6ab292aad60d_19 e = .missing ↔ gap check_6ab292aad60d_19 e :=
  gap_iff check_6ab292aad60d_19 e
example : tests check_6ab292aad60d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十三条（节选）　单位内部自行利用、处置同一厂区内产生的危险废物的，应当建立内部转运管理制度，
建立或设立事项
-/
def check_6ab292aad60d_33 : Rule := ⟨.establish, "单位内部自行利用、处置同一厂区内产生的危险废物的，", "内部转运管理制度"⟩
theorem rule_6ab292aad60d_33 (e : Evidence) :
    review check_6ab292aad60d_33 e = .missing ↔ gap check_6ab292aad60d_33 e :=
  gap_iff check_6ab292aad60d_33 e
example : tests check_6ab292aad60d_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第六条（节选）　国防教育联席会议应当建立健全定期例会、重大事项会商等工作制度。
建立与健全事项
-/
def check_05f9d2d1a38a_6 : Rule := ⟨.both, "国防教育联席会议", "定期例会、重大事项会商等工作制度"⟩
theorem rule_05f9d2d1a38a_6 (e : Evidence) :
    review check_05f9d2d1a38a_6 e = .missing ↔ gap check_05f9d2d1a38a_6 e :=
  gap_iff check_05f9d2d1a38a_6 e
example : tests check_05f9d2d1a38a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三条（节选）　地方各级人民政府是城乡供水安全保障的责任主体，应当将发展城乡供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0188c5294eeb_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "地方各级人民政府是城乡供水安全保障的责任主体，", "发展城乡供水事业"⟩
theorem rule_0188c5294eeb_3 (e : Evidence) :
    review check_0188c5294eeb_3 e = .missing ↔ gap check_0188c5294eeb_3 e :=
  gap_iff check_0188c5294eeb_3 e
example : tests check_0188c5294eeb_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第六条（节选）　县级以上地方人民政府及其有关部门、乡（镇）人民政府应当建立城乡供水应急管理制度，
建立或设立事项
-/
def check_0188c5294eeb_6 : Rule := ⟨.establish, "县级以上地方人民政府及其有关部门、乡（镇）人民政府", "城乡供水应急管理制度"⟩
theorem rule_0188c5294eeb_6 (e : Evidence) :
    review check_0188c5294eeb_6 e = .missing ↔ gap check_0188c5294eeb_6 e :=
  gap_iff check_0188c5294eeb_6 e
example : tests check_0188c5294eeb_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十八条（节选）　居民生活用水应当建立节约用水激励机制。
建立或设立事项
-/
def check_0188c5294eeb_38 : Rule := ⟨.establish, "居民生活用水", "节约用水激励机制"⟩
theorem rule_0188c5294eeb_38 (e : Evidence) :
    review check_0188c5294eeb_38 e = .missing ↔ gap check_0188c5294eeb_38 e :=
  gap_iff check_0188c5294eeb_38 e
example : tests check_0188c5294eeb_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当将生活垃圾处理设施年度建设计划纳入土地利用年度计划，
纳入或列入事项
-/
def check_d29a035b8004_12 : Rule := ⟨.includeIn "土地利用年度计划", "设区的市、县（市、区）人民政府", "生活垃圾处理设施年度建设计划"⟩
theorem rule_d29a035b8004_12 (e : Evidence) :
    review check_d29a035b8004_12 e = .missing ↔ gap check_d29a035b8004_12 e :=
  gap_iff check_d29a035b8004_12 e
example : tests check_d29a035b8004_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十八条（节选）　建设项目工程监理单位应当将扬尘污染防治纳入工程监理内容，
纳入或列入事项
-/
def check_451fcd34a361_48 : Rule := ⟨.includeIn "工程监理内容", "建设项目工程监理单位", "扬尘污染防治"⟩
theorem rule_451fcd34a361_48 (e : Evidence) :
    review check_451fcd34a361_48 e = .missing ↔ gap check_451fcd34a361_48 e :=
  gap_iff check_451fcd34a361_48 e
example : tests check_451fcd34a361_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十九条（节选）　宗教活动场所应当制定突发事件应急预案，
制定文件
-/
def check_ac423f2b220e_29 : Rule := ⟨.formulate, "宗教活动场所", "突发事件应急预案"⟩
theorem rule_ac423f2b220e_29 (e : Evidence) :
    review check_ac423f2b220e_29 e = .missing ↔ gap check_ac423f2b220e_29 e :=
  gap_iff check_ac423f2b220e_29 e
example : tests check_ac423f2b220e_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十三条（节选）　宗教活动场所应当建立健全居住人员管理档案。
建立与健全事项
-/
def check_ac423f2b220e_33 : Rule := ⟨.both, "宗教活动场所", "居住人员管理档案"⟩
theorem rule_ac423f2b220e_33 (e : Evidence) :
    review check_ac423f2b220e_33 e = .missing ↔ gap check_ac423f2b220e_33 e :=
  gap_iff check_ac423f2b220e_33 e
example : tests check_ac423f2b220e_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十四条（节选）　执法检查组应当制定执法检查工作方案，
制定文件
-/
def check_0b08bedcdc43_34 : Rule := ⟨.formulate, "执法检查组", "执法检查工作方案"⟩
theorem rule_0b08bedcdc43_34 (e : Evidence) :
    review check_0b08bedcdc43_34 e = .missing ↔ gap check_0b08bedcdc43_34 e :=
  gap_iff check_0b08bedcdc43_34 e
example : tests check_0b08bedcdc43_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十七条（节选）　城市、县(区)、镇、乡人民政府应当建立违法建设行政责任追究制度。
建立或设立事项
-/
def check_8bb9819fece5_57 : Rule := ⟨.establish, "城市、县(区)、镇、乡人民政府", "违法建设行政责任追究制度"⟩
theorem rule_8bb9819fece5_57 (e : Evidence) :
    review check_8bb9819fece5_57 e = .missing ↔ gap check_8bb9819fece5_57 e :=
  gap_iff check_8bb9819fece5_57 e
example : tests check_8bb9819fece5_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十条（节选）　地方各级人民政府应当将归侨、侨眷纳入当地城乡居民医疗保障范围；
纳入或列入事项
-/
def check_1d876f5b6e0a_10 : Rule := ⟨.includeIn "当地城乡居民医疗保障范围", "地方各级人民政府", "归侨、侨眷"⟩
theorem rule_1d876f5b6e0a_10 (e : Evidence) :
    review check_1d876f5b6e0a_10 e = .missing ↔ gap check_1d876f5b6e0a_10 e :=
  gap_iff check_1d876f5b6e0a_10 e
example : tests check_1d876f5b6e0a_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二十一条（节选）　县（市、区）人民政府应当建立民办教师退养制度，
建立或设立事项
-/
def check_cff8c7c62e58_21 : Rule := ⟨.establish, "县（市、区）人民政府", "民办教师退养制度"⟩
theorem rule_cff8c7c62e58_21 (e : Evidence) :
    review check_cff8c7c62e58_21 e = .missing ↔ gap check_cff8c7c62e58_21 e :=
  gap_iff check_cff8c7c62e58_21 e
example : tests check_cff8c7c62e58_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第六条（节选）　县级人民政府应当建立村民委员会成员基本报酬按时足额发放保障机制。
建立或设立事项
-/
def check_e013f4ca8f2e_6 : Rule := ⟨.establish, "县级人民政府", "村民委员会成员基本报酬按时足额发放保障机制"⟩
theorem rule_e013f4ca8f2e_6 (e : Evidence) :
    review check_e013f4ca8f2e_6 e = .missing ↔ gap check_e013f4ca8f2e_6 e :=
  gap_iff check_e013f4ca8f2e_6 e
example : tests check_e013f4ca8f2e_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十一条（节选）　当地医疗保健机构应当将流动人口和贫困家族的孕产妇列入系统保健管理的范围。
纳入或列入事项
-/
def check_66e0ce365311_11 : Rule := ⟨.includeIn "系统保健管理的范围", "当地医疗保健机构", "流动人口和贫困家族的孕产妇"⟩
theorem rule_66e0ce365311_11 (e : Evidence) :
    review check_66e0ce365311_11 e = .missing ↔ gap check_66e0ce365311_11 e :=
  gap_iff check_66e0ce365311_11 e
example : tests check_66e0ce365311_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十条（节选）　经营惊险娱乐项目的，还应当制定应急措施和救护方案。
制定文件
-/
def check_daa5c4dc28a9_20 : Rule := ⟨.formulate, "经营惊险娱乐项目的，还", "应急措施和救护方案"⟩
theorem rule_daa5c4dc28a9_20 (e : Evidence) :
    review check_daa5c4dc28a9_20 e = .missing ↔ gap check_daa5c4dc28a9_20 e :=
  gap_iff check_daa5c4dc28a9_20 e
example : tests check_daa5c4dc28a9_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第九条（节选）　在采掘和剥离工作面开工前，必须编制作业规程，
编制文件
-/
def check_536d3066d874_9 : Rule := ⟨.compile, "在采掘和剥离工作面开工前，", "作业规程"⟩
theorem rule_536d3066d874_9 (e : Evidence) :
    review check_536d3066d874_9 e = .missing ↔ gap check_536d3066d874_9 e :=
  gap_iff check_536d3066d874_9 e
example : tests check_536d3066d874_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十八条（节选）　矿山企业必须建立排土场、矸石山、尾矿库检查和维护制度，
建立或设立事项
-/
def check_536d3066d874_18 : Rule := ⟨.establish, "矿山企业", "排土场、矸石山、尾矿库检查和维护制度"⟩
theorem rule_536d3066d874_18 (e : Evidence) :
    review check_536d3066d874_18 e = .missing ↔ gap check_536d3066d874_18 e :=
  gap_iff check_536d3066d874_18 e
example : tests check_536d3066d874_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五条（节选）　教育行政部门应当把道路交通安全知识列入中、小学生安全教育的内容。
纳入或列入事项
-/
def check_cfc84faa2a5f_5 : Rule := ⟨.includeIn "中、小学生安全教育的内容", "教育行政部门", "道路交通安全知识"⟩
theorem rule_cfc84faa2a5f_5 (e : Evidence) :
    review check_cfc84faa2a5f_5 e = .missing ↔ gap check_cfc84faa2a5f_5 e :=
  gap_iff check_cfc84faa2a5f_5 e
example : tests check_cfc84faa2a5f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十条（节选）　平安建设主管机构和有关部门应当健全平安建设志愿服务激励保障机制，
健全或完善事项
-/
def check_55dd285e32aa_40 : Rule := ⟨.improve, "平安建设主管机构和有关部门", "平安建设志愿服务激励保障机制"⟩
theorem rule_55dd285e32aa_40 (e : Evidence) :
    review check_55dd285e32aa_40 e = .missing ↔ gap check_55dd285e32aa_40 e :=
  gap_iff check_55dd285e32aa_40 e
example : tests check_55dd285e32aa_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府应当建立健全房屋使用安全救助机制，
建立与健全事项
-/
def check_acc8978a5a84_30 : Rule := ⟨.both, "设区的市、县（市、区）人民政府", "房屋使用安全救助机制"⟩
theorem rule_acc8978a5a84_30 (e : Evidence) :
    review check_acc8978a5a84_30 e = .missing ↔ gap check_acc8978a5a84_30 e :=
  gap_iff check_acc8978a5a84_30 e
example : tests check_acc8978a5a84_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当建立房屋信息台账，
建立或设立事项
-/
def check_acc8978a5a84_33 : Rule := ⟨.establish, "乡（镇）人民政府、街道办事处", "房屋信息台账"⟩
theorem rule_acc8978a5a84_33 (e : Evidence) :
    review check_acc8978a5a84_33 e = .missing ↔ gap check_acc8978a5a84_33 e :=
  gap_iff check_acc8978a5a84_33 e
example : tests check_acc8978a5a84_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十八条（节选）　设区的市、县（市、区）人民政府应当制定房屋使用安全应急处置预案，
制定文件
-/
def check_acc8978a5a84_48 : Rule := ⟨.formulate, "设区的市、县（市、区）人民政府", "房屋使用安全应急处置预案"⟩
theorem rule_acc8978a5a84_48 (e : Evidence) :
    review check_acc8978a5a84_48 e = .missing ↔ gap check_acc8978a5a84_48 e :=
  gap_iff check_acc8978a5a84_48 e
example : tests check_acc8978a5a84_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十八条（节选）　设区的市、县（市、区）人民政府应当建立经营性自建房挂牌巡检制度，
建立或设立事项
-/
def check_acc8978a5a84_58 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "经营性自建房挂牌巡检制度"⟩
theorem rule_acc8978a5a84_58 (e : Evidence) :
    review check_acc8978a5a84_58 e = .missing ↔ gap check_acc8978a5a84_58 e :=
  gap_iff check_acc8978a5a84_58 e
example : tests check_acc8978a5a84_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十条（节选）　评标专家库管理单位应当建立评标专家工作档案，
建立或设立事项
-/
def check_e6718b0a6d5c_20 : Rule := ⟨.establish, "评标专家库管理单位", "评标专家工作档案"⟩
theorem rule_e6718b0a6d5c_20 (e : Evidence) :
    review check_e6718b0a6d5c_20 e = .missing ↔ gap check_e6718b0a6d5c_20 e :=
  gap_iff check_e6718b0a6d5c_20 e
example : tests check_e6718b0a6d5c_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十六条（节选）　学校、幼儿园应当建立以校长（园长）为第一责任人的未成年人保护工作制度，
建立或设立事项
-/
def check_db4030f7699c_16 : Rule := ⟨.establish, "学校、幼儿园", "以校长（园长）为第一责任人的未成年人保护工作制度"⟩
theorem rule_db4030f7699c_16 (e : Evidence) :
    review check_db4030f7699c_16 e = .missing ↔ gap check_db4030f7699c_16 e :=
  gap_iff check_db4030f7699c_16 e
example : tests check_db4030f7699c_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十七条（节选）　学校、幼儿园应当建立健全门卫制度等安全管理制度，
建立与健全事项
-/
def check_db4030f7699c_17 : Rule := ⟨.both, "学校、幼儿园", "门卫制度等安全管理制度"⟩
theorem rule_db4030f7699c_17 (e : Evidence) :
    review check_db4030f7699c_17 e = .missing ↔ gap check_db4030f7699c_17 e :=
  gap_iff check_db4030f7699c_17 e
example : tests check_db4030f7699c_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十八条（节选）　学校、幼儿园应当制定应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案，
制定文件
-/
def check_db4030f7699c_18 : Rule := ⟨.formulate, "学校、幼儿园", "应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案"⟩
theorem rule_db4030f7699c_18 (e : Evidence) :
    review check_db4030f7699c_18 e = .missing ↔ gap check_db4030f7699c_18 e :=
  gap_iff check_db4030f7699c_18 e
example : tests check_db4030f7699c_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十九条（节选）　学校、幼儿园应当建立家长委员会等参与的校园食品安全检查制度，
建立或设立事项
-/
def check_db4030f7699c_19 : Rule := ⟨.establish, "学校、幼儿园", "家长委员会等参与的校园食品安全检查制度"⟩
theorem rule_db4030f7699c_19 (e : Evidence) :
    review check_db4030f7699c_19 e = .missing ↔ gap check_db4030f7699c_19 e :=
  gap_iff check_db4030f7699c_19 e
example : tests check_db4030f7699c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第四十三条（节选）　网络直播服务提供者应当建立网络直播发布者真实身份信息动态核验机制，
建立或设立事项
-/
def check_db4030f7699c_43 : Rule := ⟨.establish, "网络直播服务提供者", "网络直播发布者真实身份信息动态核验机制"⟩
theorem rule_db4030f7699c_43 (e : Evidence) :
    review check_db4030f7699c_43 e = .missing ↔ gap check_db4030f7699c_43 e :=
  gap_iff check_db4030f7699c_43 e
example : tests check_db4030f7699c_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当建立未成年人司法保护联动机制，
建立或设立事项
-/
def check_db4030f7699c_60 : Rule := ⟨.establish, "公安机关、人民检察院、人民法院和司法行政部门", "未成年人司法保护联动机制"⟩
theorem rule_db4030f7699c_60 (e : Evidence) :
    review check_db4030f7699c_60 e = .missing ↔ gap check_db4030f7699c_60 e :=
  gap_iff check_db4030f7699c_60 e
example : tests check_db4030f7699c_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十四条（节选）　各级机关应当建立健全政企政民互动与社会评议制度，
建立与健全事项
-/
def check_711703063382_14 : Rule := ⟨.both, "各级机关", "政企政民互动与社会评议制度"⟩
theorem rule_711703063382_14 (e : Evidence) :
    review check_711703063382_14 e = .missing ↔ gap check_711703063382_14 e :=
  gap_iff check_711703063382_14 e
example : tests check_711703063382_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十五条（节选）　各级机关应当建立健全数字赋能效能工作制度，
建立与健全事项
-/
def check_711703063382_15 : Rule := ⟨.both, "各级机关", "数字赋能效能工作制度"⟩
theorem rule_711703063382_15 (e : Evidence) :
    review check_711703063382_15 e = .missing ↔ gap check_711703063382_15 e :=
  gap_iff check_711703063382_15 e
example : tests check_711703063382_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第三十七条（节选）　知识产权管理部门、司法机关等应当建立知识产权快速协同保护机制，
建立或设立事项
-/
def check_7598e0f34fdd_37 : Rule := ⟨.establish, "知识产权管理部门、司法机关等", "知识产权快速协同保护机制"⟩
theorem rule_7598e0f34fdd_37 (e : Evidence) :
    review check_7598e0f34fdd_37 e = .missing ↔ gap check_7598e0f34fdd_37 e :=
  gap_iff check_7598e0f34fdd_37 e
example : tests check_7598e0f34fdd_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五十四条（节选）　司法行政部门应当建立涉企行政执法诉求沟通机制，
建立或设立事项
-/
def check_7598e0f34fdd_54 : Rule := ⟨.establish, "司法行政部门", "涉企行政执法诉求沟通机制"⟩
theorem rule_7598e0f34fdd_54 (e : Evidence) :
    review check_7598e0f34fdd_54 e = .missing ↔ gap check_7598e0f34fdd_54 e :=
  gap_iff check_7598e0f34fdd_54 e
example : tests check_7598e0f34fdd_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第二十二条（节选）　县级以上地方人民政府应当建立气候影响后评估制度，
建立或设立事项
-/
def check_2f2ccac6d2cf_22 : Rule := ⟨.establish, "县级以上地方人民政府", "气候影响后评估制度"⟩
theorem rule_2f2ccac6d2cf_22 (e : Evidence) :
    review check_2f2ccac6d2cf_22 e = .missing ↔ gap check_2f2ccac6d2cf_22 e :=
  gap_iff check_2f2ccac6d2cf_22 e
example : tests check_2f2ccac6d2cf_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第十三条（节选）　县级以上地方人民政府及其水行政主管部门、水利工程主管部门应当建立健全安全监督检查制度，
建立与健全事项
-/
def check_9d12f80c5e90_13 : Rule := ⟨.both, "县级以上地方人民政府及其水行政主管部门、水利工程主管部门", "安全监督检查制度"⟩
theorem rule_9d12f80c5e90_13 (e : Evidence) :
    review check_9d12f80c5e90_13 e = .missing ↔ gap check_9d12f80c5e90_13 e :=
  gap_iff check_9d12f80c5e90_13 e
example : tests check_9d12f80c5e90_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十九条（节选）　省、设区的市人民政府应当建立跨行政区域水环境联防联治机制，
建立或设立事项
-/
def check_b68f96ee18c7_19 : Rule := ⟨.establish, "省、设区的市人民政府", "跨行政区域水环境联防联治机制"⟩
theorem rule_b68f96ee18c7_19 (e : Evidence) :
    review check_b68f96ee18c7_19 e = .missing ↔ gap check_b68f96ee18c7_19 e :=
  gap_iff check_b68f96ee18c7_19 e
example : tests check_b68f96ee18c7_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十条（节选）　设区的市、县（市、区）人民政府应当制定饮用水水源地突发环境事件应急预案，
制定文件
-/
def check_b68f96ee18c7_50 : Rule := ⟨.formulate, "设区的市、县（市、区）人民政府", "饮用水水源地突发环境事件应急预案"⟩
theorem rule_b68f96ee18c7_50 (e : Evidence) :
    review check_b68f96ee18c7_50 e = .missing ↔ gap check_b68f96ee18c7_50 e :=
  gap_iff check_b68f96ee18c7_50 e
example : tests check_b68f96ee18c7_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十一条（节选）　省、设区的市人民政府生态环境主管部门应当建立水污染排放监测预警机制。
建立或设立事项
-/
def check_b68f96ee18c7_51 : Rule := ⟨.establish, "省、设区的市人民政府生态环境主管部门", "水污染排放监测预警机制"⟩
theorem rule_b68f96ee18c7_51 (e : Evidence) :
    review check_b68f96ee18c7_51 e = .missing ↔ gap check_b68f96ee18c7_51 e :=
  gap_iff check_b68f96ee18c7_51 e
example : tests check_b68f96ee18c7_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三十七条（节选）　海上搜救中心成员单位、专业海上搜救队伍应当建立健全应急值班及通信联络制度，
建立与健全事项
-/
def check_f310a655a25c_37 : Rule := ⟨.both, "海上搜救中心成员单位、专业海上搜救队伍", "应急值班及通信联络制度"⟩
theorem rule_f310a655a25c_37 (e : Evidence) :
    review check_f310a655a25c_37 e = .missing ↔ gap check_f310a655a25c_37 e :=
  gap_iff check_f310a655a25c_37 e
example : tests check_f310a655a25c_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十二条（节选）　控制性详细规划应当将海岸带的保护要求纳入规划控制指标体系；
纳入或列入事项
-/
def check_f2574a4b8563_12 : Rule := ⟨.includeIn "规划控制指标体系", "控制性详细规划", "海岸带的保护要求"⟩
theorem rule_f2574a4b8563_12 (e : Evidence) :
    review check_f2574a4b8563_12 e = .missing ↔ gap check_f2574a4b8563_12 e :=
  gap_iff check_f2574a4b8563_12 e
example : tests check_f2574a4b8563_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三条（节选）　地方各级人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_ef8e53219b83_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "地方各级人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_ef8e53219b83_3 (e : Evidence) :
    review check_ef8e53219b83_3 e = .missing ↔ gap check_ef8e53219b83_3 e :=
  gap_iff check_ef8e53219b83_3 e
example : tests check_ef8e53219b83_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第三十四条（节选）　县级以上地方人民政府有关部门应当建立举报制度；
建立或设立事项
-/
def check_34bc449f8e32_34 : Rule := ⟨.establish, "县级以上地方人民政府有关部门", "举报制度"⟩
theorem rule_34bc449f8e32_34 (e : Evidence) :
    review check_34bc449f8e32_34 e = .missing ↔ gap check_34bc449f8e32_34 e :=
  gap_iff check_34bc449f8e32_34 e
example : tests check_34bc449f8e32_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第八条（节选）　各单位应当将爱国卫生工作纳入日常工作计划，
纳入或列入事项
-/
def check_25d68d00f837_8 : Rule := ⟨.includeIn "日常工作计划", "各单位", "爱国卫生工作"⟩
theorem rule_25d68d00f837_8 (e : Evidence) :
    review check_25d68d00f837_8 e = .missing ↔ gap check_25d68d00f837_8 e :=
  gap_iff check_25d68d00f837_8 e
example : tests check_25d68d00f837_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十九条（节选）　专项维修资金代管单位应当建立专项维修资金管理系统，
建立或设立事项
-/
def check_52156570acf2_59 : Rule := ⟨.establish, "专项维修资金代管单位", "专项维修资金管理系统"⟩
theorem rule_52156570acf2_59 (e : Evidence) :
    review check_52156570acf2_59 e = .missing ↔ gap check_52156570acf2_59 e :=
  gap_iff check_52156570acf2_59 e
example : tests check_52156570acf2_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十九条（节选）　牲畜定点屠宰场点应当建立牲畜屠宰质量安全管理制度，
建立或设立事项
-/
def check_f61940fa982d_19 : Rule := ⟨.establish, "牲畜定点屠宰场点", "牲畜屠宰质量安全管理制度"⟩
theorem rule_f61940fa982d_19 (e : Evidence) :
    review check_f61940fa982d_19 e = .missing ↔ gap check_f61940fa982d_19 e :=
  gap_iff check_f61940fa982d_19 e
example : tests check_f61940fa982d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十四条（节选）　牲畜定点屠宰场点应当建立信息报送制度，
建立或设立事项
-/
def check_f61940fa982d_34 : Rule := ⟨.establish, "牲畜定点屠宰场点", "信息报送制度"⟩
theorem rule_f61940fa982d_34 (e : Evidence) :
    review check_f61940fa982d_34 e = .missing ↔ gap check_f61940fa982d_34 e :=
  gap_iff check_f61940fa982d_34 e
example : tests check_f61940fa982d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第六条（节选）　广播、电视、报刊、网络等媒体应当将生态公益林保护纳入公益宣传内容，
纳入或列入事项
-/
def check_f4396bc09c9d_6 : Rule := ⟨.includeIn "公益宣传内容", "广播、电视、报刊、网络等媒体", "生态公益林保护"⟩
theorem rule_f4396bc09c9d_6 (e : Evidence) :
    review check_f4396bc09c9d_6 e = .missing ↔ gap check_f4396bc09c9d_6 e :=
  gap_iff check_f4396bc09c9d_6 e
example : tests check_f4396bc09c9d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十一条（节选）　国有林场、自然保护区、国家公园、风景名胜区以及其他国有森林经营单位应当建立专业管护队伍，
建立或设立事项
-/
def check_f4396bc09c9d_21 : Rule := ⟨.establish, "国有林场、自然保护区、国家公园、风景名胜区以及其他国有森林经营单位", "专业管护队伍"⟩
theorem rule_f4396bc09c9d_21 (e : Evidence) :
    review check_f4396bc09c9d_21 e = .missing ↔ gap check_f4396bc09c9d_21 e :=
  gap_iff check_f4396bc09c9d_21 e
example : tests check_f4396bc09c9d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十二条（节选）　县级以上地方人民政府应当建立全面反映市场供求状况、资源稀缺程度、生态环境损害成本和修复效益的资源有偿使用制度；
建立或设立事项
-/
def check_a6d04900bfbf_42 : Rule := ⟨.establish, "县级以上地方人民政府", "全面反映市场供求状况、资源稀缺程度、生态环境损害成本和修复效益的资源有偿使用制度"⟩
theorem rule_a6d04900bfbf_42 (e : Evidence) :
    review check_a6d04900bfbf_42 e = .missing ↔ gap check_a6d04900bfbf_42 e :=
  gap_iff check_a6d04900bfbf_42 e
example : tests check_a6d04900bfbf_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十三条（节选）　县级以上地方人民政府财政主管部门应当完善政府绿色采购制度，
健全或完善事项
-/
def check_a6d04900bfbf_43 : Rule := ⟨.improve, "县级以上地方人民政府财政主管部门", "政府绿色采购制度"⟩
theorem rule_a6d04900bfbf_43 (e : Evidence) :
    review check_a6d04900bfbf_43 e = .missing ↔ gap check_a6d04900bfbf_43 e :=
  gap_iff check_a6d04900bfbf_43 e
example : tests check_a6d04900bfbf_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第五十条（节选）　县级以上地方人民政府电力行政主管部门应当建立举报制度，
建立或设立事项
-/
def check_e3195043a382_50 : Rule := ⟨.establish, "县级以上地方人民政府电力行政主管部门", "举报制度"⟩
theorem rule_e3195043a382_50 (e : Evidence) :
    review check_e3195043a382_50 e = .missing ↔ gap check_e3195043a382_50 e :=
  gap_iff check_e3195043a382_50 e
example : tests check_e3195043a382_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十一条（节选）　网络服务提供者应当完善知识产权保护机制，
健全或完善事项
-/
def check_1a181ee11d8c_31 : Rule := ⟨.improve, "网络服务提供者", "知识产权保护机制"⟩
theorem rule_1a181ee11d8c_31 (e : Evidence) :
    review check_1a181ee11d8c_31 e = .missing ↔ gap check_1a181ee11d8c_31 e :=
  gap_iff check_1a181ee11d8c_31 e
example : tests check_1a181ee11d8c_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十三条（节选）　大型文化、体育等活动的主办方、承办方，应当完善知识产权授权合作机制和风险管控机制，
健全或完善事项
-/
def check_1a181ee11d8c_33 : Rule := ⟨.improve, "大型文化、体育等活动的主办方、承办方，", "知识产权授权合作机制和风险管控机制"⟩
theorem rule_1a181ee11d8c_33 (e : Evidence) :
    review check_1a181ee11d8c_33 e = .missing ↔ gap check_1a181ee11d8c_33 e :=
  gap_iff check_1a181ee11d8c_33 e
example : tests check_1a181ee11d8c_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十条（节选）　地方各级人民政府应当将社会科学普及场馆及设施的建设纳入城乡建设规划；
纳入或列入事项
-/
def check_aa9f8bfcad5f_20 : Rule := ⟨.includeIn "城乡建设规划", "地方各级人民政府", "社会科学普及场馆及设施的建设"⟩
theorem rule_aa9f8bfcad5f_20 (e : Evidence) :
    review check_aa9f8bfcad5f_20 e = .missing ↔ gap check_aa9f8bfcad5f_20 e :=
  gap_iff check_aa9f8bfcad5f_20 e
example : tests check_aa9f8bfcad5f_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十四条（节选）　文化宣传、新闻出版、广播电视等部门应当将禁毒宣传教育纳入工作计划。
纳入或列入事项
-/
def check_573f0acfc483_14 : Rule := ⟨.includeIn "工作计划", "文化宣传、新闻出版、广播电视等部门", "禁毒宣传教育"⟩
theorem rule_573f0acfc483_14 (e : Evidence) :
    review check_573f0acfc483_14 e = .missing ↔ gap check_573f0acfc483_14 e :=
  gap_iff check_573f0acfc483_14 e
example : tests check_573f0acfc483_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十六条（节选）　交通运输、铁路、民用航空管理等部门应当将禁毒知识纳入对旅客宣传的内容。
纳入或列入事项
-/
def check_573f0acfc483_16 : Rule := ⟨.includeIn "对旅客宣传的内容", "交通运输、铁路、民用航空管理等部门", "禁毒知识"⟩
theorem rule_573f0acfc483_16 (e : Evidence) :
    review check_573f0acfc483_16 e = .missing ↔ gap check_573f0acfc483_16 e :=
  gap_iff check_573f0acfc483_16 e
example : tests check_573f0acfc483_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十三条（节选）　省人民政府农业农村、林业主管部门应当建立种业信息服务平台，
建立或设立事项
-/
def check_8bdf4ba8a836_33 : Rule := ⟨.establish, "省人民政府农业农村、林业主管部门", "种业信息服务平台"⟩
theorem rule_8bdf4ba8a836_33 (e : Evidence) :
    review check_8bdf4ba8a836_33 e = .missing ↔ gap check_8bdf4ba8a836_33 e :=
  gap_iff check_8bdf4ba8a836_33 e
example : tests check_8bdf4ba8a836_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十九条（节选）　设区的市以及有条件的县（市、区）应当设立相应的专项资金。
建立或设立事项
-/
def check_4463078aba46_49 : Rule := ⟨.establish, "设区的市以及有条件的县（市、区）", "相应的专项资金"⟩
theorem rule_4463078aba46_49 (e : Evidence) :
    review check_4463078aba46_49 e = .missing ↔ gap check_4463078aba46_49 e :=
  gap_iff check_4463078aba46_49 e
example : tests check_4463078aba46_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第七条（节选）　县级以上地方红十字会应当建立红十字会人道救助体系，
建立或设立事项
-/
def check_73a95ddf73e6_7 : Rule := ⟨.establish, "县级以上地方红十字会", "红十字会人道救助体系"⟩
theorem rule_73a95ddf73e6_7 (e : Evidence) :
    review check_73a95ddf73e6_7 e = .missing ↔ gap check_73a95ddf73e6_7 e :=
  gap_iff check_73a95ddf73e6_7 e
example : tests check_73a95ddf73e6_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第八条（节选）　县级以上地方红十字会应当建立应急救护培训体系，
建立或设立事项
-/
def check_73a95ddf73e6_8 : Rule := ⟨.establish, "县级以上地方红十字会", "应急救护培训体系"⟩
theorem rule_73a95ddf73e6_8 (e : Evidence) :
    review check_73a95ddf73e6_8 e = .missing ↔ gap check_73a95ddf73e6_8 e :=
  gap_iff check_73a95ddf73e6_8 e
example : tests check_73a95ddf73e6_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十四条（节选）　施工单位应当编制绿色建筑专项施工方案，
编制文件
-/
def check_86fe564a3c5e_14 : Rule := ⟨.compile, "施工单位", "绿色建筑专项施工方案"⟩
theorem rule_86fe564a3c5e_14 (e : Evidence) :
    review check_86fe564a3c5e_14 e = .missing ↔ gap check_86fe564a3c5e_14 e :=
  gap_iff check_86fe564a3c5e_14 e
example : tests check_86fe564a3c5e_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十四条（节选）　卫生和计划生育、人力资源和社会保障部门应当健全完善护理制度，
健全或完善事项
-/
def check_852b3b54a213_24 : Rule := ⟨.improve, "卫生和计划生育、人力资源和社会保障部门", "完善护理制度"⟩
theorem rule_852b3b54a213_24 (e : Evidence) :
    review check_852b3b54a213_24 e = .missing ↔ gap check_852b3b54a213_24 e :=
  gap_iff check_852b3b54a213_24 e
example : tests check_852b3b54a213_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十一条（节选）　医疗保障管理部门应当将符合条件的医养结合机构纳入基本医疗保险定点范围。
纳入或列入事项
-/
def check_852b3b54a213_51 : Rule := ⟨.includeIn "基本医疗保险定点范围", "医疗保障管理部门", "符合条件的医养结合机构"⟩
theorem rule_852b3b54a213_51 (e : Evidence) :
    review check_852b3b54a213_51 e = .missing ↔ gap check_852b3b54a213_51 e :=
  gap_iff check_852b3b54a213_51 e
example : tests check_852b3b54a213_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十四条（节选）　县级以上地方人民政府应当将老年体育纳入全民健身实施计划，
纳入或列入事项
-/
def check_852b3b54a213_64 : Rule := ⟨.includeIn "全民健身实施计划", "县级以上地方人民政府", "老年体育"⟩
theorem rule_852b3b54a213_64 (e : Evidence) :
    review check_852b3b54a213_64 e = .missing ↔ gap check_852b3b54a213_64 e :=
  gap_iff check_852b3b54a213_64 e
example : tests check_852b3b54a213_64 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第九条（节选）　财政部门应当建立健全本级预算用于补助下级人民政府专项资金使用情况的监督制度。
建立与健全事项
-/
def check_69957600e75c_9 : Rule := ⟨.both, "财政部门", "本级预算用于补助下级人民政府专项资金使用情况的监督制度"⟩
theorem rule_69957600e75c_9 (e : Evidence) :
    review check_69957600e75c_9 e = .missing ↔ gap check_69957600e75c_9 e :=
  gap_iff check_69957600e75c_9 e
example : tests check_69957600e75c_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十一条（节选）　违法建设处置部门和乡（镇）人民政府、街道办事处应当建立和完善违法建设日常巡查制度，
建立与健全事项
-/
def check_bb9214469b24_11 : Rule := ⟨.both, "违法建设处置部门和乡（镇）人民政府、街道办事处", "违法建设日常巡查制度"⟩
theorem rule_bb9214469b24_11 (e : Evidence) :
    review check_bb9214469b24_11 e = .missing ↔ gap check_bb9214469b24_11 e :=
  gap_iff check_bb9214469b24_11 e
example : tests check_bb9214469b24_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第十七条（节选）　设区的市、县（市）人民政府应当建立公共汽车客运经营企业成本评估制度和补贴补偿制度，
建立或设立事项
-/
def check_5a4237eca946_17 : Rule := ⟨.establish, "设区的市、县（市）人民政府", "公共汽车客运经营企业成本评估制度和补贴补偿制度"⟩
theorem rule_5a4237eca946_17 (e : Evidence) :
    review check_5a4237eca946_17 e = .missing ↔ gap check_5a4237eca946_17 e :=
  gap_iff check_5a4237eca946_17 e
example : tests check_5a4237eca946_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十二条（节选）　闽江、九龙江流域县级以上地方人民政府应当将流域保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_c69bb6a47609_12 : Rule := ⟨.includeIn "国民经济和社会发展规划", "闽江、九龙江流域县级以上地方人民政府", "流域保护工作"⟩
theorem rule_c69bb6a47609_12 (e : Evidence) :
    review check_c69bb6a47609_12 e = .missing ↔ gap check_c69bb6a47609_12 e :=
  gap_iff check_c69bb6a47609_12 e
example : tests check_c69bb6a47609_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十九条（节选）　闽江、九龙江流域县级以上地方人民政府水行政主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_c69bb6a47609_19 : Rule := ⟨.includeIn "年度水量调度计划", "闽江、九龙江流域县级以上地方人民政府水行政主管部门", "生态水量"⟩
theorem rule_c69bb6a47609_19 (e : Evidence) :
    review check_c69bb6a47609_19 e = .missing ↔ gap check_c69bb6a47609_19 e :=
  gap_iff check_c69bb6a47609_19 e
example : tests check_c69bb6a47609_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十五条（节选）　高速铁路、城市轻轨、地铁、枢纽变电站、输油输气管线（站）、石油化工、核电、通信等工程设施和可能发生严重次生灾害的建设工程，应当建立地震紧急处置工作机制和技术系统，
建立或设立事项
-/
def check_184ed64d7549_35 : Rule := ⟨.establish, "高速铁路、城市轻轨、地铁、枢纽变电站、输油输气管线（站）、石油化工、核电、通信等工程设施和可能发生严重次生灾害的建设工程，", "地震紧急处置工作机制和技术系统"⟩
theorem rule_184ed64d7549_35 (e : Evidence) :
    review check_184ed64d7549_35 e = .missing ↔ gap check_184ed64d7549_35 e :=
  gap_iff check_184ed64d7549_35 e
example : tests check_184ed64d7549_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十一条（节选）　县级以上地方人民政府应当建立本级非物质文化遗产代表性项目（以下简称代表性项目）名录，
建立或设立事项
-/
def check_a7b32e078eb1_11 : Rule := ⟨.establish, "县级以上地方人民政府", "本级非物质文化遗产代表性项目（以下简称代表性项目）名录"⟩
theorem rule_a7b32e078eb1_11 (e : Evidence) :
    review check_a7b32e078eb1_11 e = .missing ↔ gap check_a7b32e078eb1_11 e :=
  gap_iff check_a7b32e078eb1_11 e
example : tests check_a7b32e078eb1_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第八条（节选）　县级以上人大常委会应当建立预算审查前听取人大代表和社会各界意见建议的机制，
建立或设立事项
-/
def check_d4eef2272051_8 : Rule := ⟨.establish, "县级以上人大常委会", "预算审查前听取人大代表和社会各界意见建议的机制"⟩
theorem rule_d4eef2272051_8 (e : Evidence) :
    review check_d4eef2272051_8 e = .missing ↔ gap check_d4eef2272051_8 e :=
  gap_iff check_d4eef2272051_8 e
example : tests check_d4eef2272051_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十八条（节选）　根据预算法规定需要调整的，应当编制预算调整方案，
编制文件
-/
def check_d4eef2272051_28 : Rule := ⟨.compile, "根据预算法规定需要调整的，", "预算调整方案"⟩
theorem rule_d4eef2272051_28 (e : Evidence) :
    review check_d4eef2272051_28 e = .missing ↔ gap check_d4eef2272051_28 e :=
  gap_iff check_d4eef2272051_28 e
example : tests check_d4eef2272051_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十三条（节选）　风景名胜区应当编制总体规划和详细规划。
编制文件
-/
def check_73e408255b19_13 : Rule := ⟨.compile, "风景名胜区", "总体规划和详细规划"⟩
theorem rule_73e408255b19_13 (e : Evidence) :
    review check_73e408255b19_13 e = .missing ↔ gap check_73e408255b19_13 e :=
  gap_iff check_73e408255b19_13 e
example : tests check_73e408255b19_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第九条（节选）　各级各类学校应当把食品安全知识纳入相关教育内容。
纳入或列入事项
-/
def check_13c31f72871c_9 : Rule := ⟨.includeIn "相关教育内容", "各级各类学校", "食品安全知识"⟩
theorem rule_13c31f72871c_9 (e : Evidence) :
    review check_13c31f72871c_9 e = .missing ↔ gap check_13c31f72871c_9 e :=
  gap_iff check_13c31f72871c_9 e
example : tests check_13c31f72871c_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第七十八条（节选）　县级以上地方人民政府食品安全监督管理、农业农村、海洋与渔业、卫生等行政部门以及海关应当建立部门间的信息通报、执法协作、联合惩戒等工作机制。
建立或设立事项
-/
def check_13c31f72871c_78 : Rule := ⟨.establish, "县级以上地方人民政府食品安全监督管理、农业农村、海洋与渔业、卫生等行政部门以及海关", "部门间的信息通报、执法协作、联合惩戒等工作机制"⟩
theorem rule_13c31f72871c_78 (e : Evidence) :
    review check_13c31f72871c_78 e = .missing ↔ gap check_13c31f72871c_78 e :=
  gap_iff check_13c31f72871c_78 e
example : tests check_13c31f72871c_78 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十一条（节选）　省人民政府食品安全监督管理、农业农村、海洋与渔业等行政部门应当建立食品安全全程追溯管理协作机制，
建立或设立事项
-/
def check_13c31f72871c_81 : Rule := ⟨.establish, "省人民政府食品安全监督管理、农业农村、海洋与渔业等行政部门", "食品安全全程追溯管理协作机制"⟩
theorem rule_13c31f72871c_81 (e : Evidence) :
    review check_13c31f72871c_81 e = .missing ↔ gap check_13c31f72871c_81 e :=
  gap_iff check_13c31f72871c_81 e
example : tests check_13c31f72871c_81 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十三条（节选）　县级以上地方人民政府人力资源社会保障行政部门应当建立举报制度，
建立或设立事项
-/
def check_b5b6bf305be7_53 : Rule := ⟨.establish, "县级以上地方人民政府人力资源社会保障行政部门", "举报制度"⟩
theorem rule_b5b6bf305be7_53 (e : Evidence) :
    review check_b5b6bf305be7_53 e = .missing ↔ gap check_b5b6bf305be7_53 e :=
  gap_iff check_b5b6bf305be7_53 e
example : tests check_b5b6bf305be7_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
