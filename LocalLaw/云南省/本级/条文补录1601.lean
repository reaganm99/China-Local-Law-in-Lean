import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十条（节选）　自贸试验区应当建立顾问制度和决策咨询机制，
建立或设立事项
-/
def check_91637a509686_20 : Rule := ⟨.establish, "自贸试验区", "顾问制度和决策咨询机制"⟩
theorem rule_91637a509686_20 (e : Evidence) :
    review check_91637a509686_20 e = .missing ↔ gap check_91637a509686_20 e :=
  gap_iff check_91637a509686_20 e
example : tests check_91637a509686_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十五条（节选）　自贸试验区应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_91637a509686_25 : Rule := ⟨.establish, "自贸试验区", "畅通有效的政企沟通机制"⟩
theorem rule_91637a509686_25 (e : Evidence) :
    review check_91637a509686_25 e = .missing ↔ gap check_91637a509686_25 e :=
  gap_iff check_91637a509686_25 e
example : tests check_91637a509686_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十四条（节选）　自贸试验区应当建立健全政府信息公开机制，
建立与健全事项
-/
def check_91637a509686_54 : Rule := ⟨.both, "自贸试验区", "政府信息公开机制"⟩
theorem rule_91637a509686_54 (e : Evidence) :
    review check_91637a509686_54 e = .missing ↔ gap check_91637a509686_54 e :=
  gap_iff check_91637a509686_54 e
example : tests check_91637a509686_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十六条（节选）　自贸试验区应当建立完善知识产权交易体系、评估机制、质押融资风险分担机制和方便快捷的质物处置机制。
建立与健全事项
-/
def check_91637a509686_56 : Rule := ⟨.both, "自贸试验区", "知识产权交易体系、评估机制、质押融资风险分担机制和方便快捷的质物处置机制"⟩
theorem rule_91637a509686_56 (e : Evidence) :
    review check_91637a509686_56 e = .missing ↔ gap check_91637a509686_56 e :=
  gap_iff check_91637a509686_56 e
example : tests check_91637a509686_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十七条（节选）　自贸试验区应当完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制，
健全或完善事项
-/
def check_91637a509686_57 : Rule := ⟨.improve, "自贸试验区", "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制"⟩
theorem rule_91637a509686_57 (e : Evidence) :
    review check_91637a509686_57 e = .missing ↔ gap check_91637a509686_57 e :=
  gap_iff check_91637a509686_57 e
example : tests check_91637a509686_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第三十六条（节选）　省人民政府卫生健康、人力资源社会保障部门应当建立符合中医药特点的人才评价制度，
建立或设立事项
-/
def check_e0158d0e7f7b_36 : Rule := ⟨.establish, "省人民政府卫生健康、人力资源社会保障部门", "符合中医药特点的人才评价制度"⟩
theorem rule_e0158d0e7f7b_36 (e : Evidence) :
    review check_e0158d0e7f7b_36 e = .missing ↔ gap check_e0158d0e7f7b_36 e :=
  gap_iff check_e0158d0e7f7b_36 e
example : tests check_e0158d0e7f7b_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十八条（节选）　县级以上人民政府应当建立健全政府、银行业金融机构、融资担保机构合作和风险分担机制，
建立与健全事项
-/
def check_4c7f832d92d2_18 : Rule := ⟨.both, "县级以上人民政府", "政府、银行业金融机构、融资担保机构合作和风险分担机制"⟩
theorem rule_4c7f832d92d2_18 (e : Evidence) :
    review check_4c7f832d92d2_18 e = .missing ↔ gap check_4c7f832d92d2_18 e :=
  gap_iff check_4c7f832d92d2_18 e
example : tests check_4c7f832d92d2_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第五条（节选）　丽江市及其所属古城区、玉龙纳西族自治县人民政府应当将丽江古城的保护管理纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_94c6a4fb732b_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "丽江市及其所属古城区、玉龙纳西族自治县人民政府", "丽江古城的保护管理"⟩
theorem rule_94c6a4fb732b_5 (e : Evidence) :
    review check_94c6a4fb732b_5 e = .missing ↔ gap check_94c6a4fb732b_5 e :=
  gap_iff check_94c6a4fb732b_5 e
example : tests check_94c6a4fb732b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第十七条（节选）　县级以上人民政府对引进的急需、紧缺高层次人才，应当制定相应的优惠政策。
制定文件
-/
def check_f96a3e24ac96_17 : Rule := ⟨.formulate, "县级以上人民政府对引进的急需、紧缺高层次人才，", "相应的优惠政策"⟩
theorem rule_f96a3e24ac96_17 (e : Evidence) :
    review check_f96a3e24ac96_17 e = .missing ↔ gap check_f96a3e24ac96_17 e :=
  gap_iff check_f96a3e24ac96_17 e
example : tests check_f96a3e24ac96_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十二条（节选）　国家机关、企业、事业单位及其他社会组织应当建立健全公开、公平、竞争、择优的人才选拔任用制度，
建立与健全事项
-/
def check_f96a3e24ac96_22 : Rule := ⟨.both, "国家机关、企业、事业单位及其他社会组织", "公开、公平、竞争、择优的人才选拔任用制度"⟩
theorem rule_f96a3e24ac96_22 (e : Evidence) :
    review check_f96a3e24ac96_22 e = .missing ↔ gap check_f96a3e24ac96_22 e :=
  gap_iff check_f96a3e24ac96_22 e
example : tests check_f96a3e24ac96_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十二条（节选）　省人民代表大会举行会议期间，应当设立议案审查委员会，
建立或设立事项
-/
def check_e9109e2158a0_12 : Rule := ⟨.establish, "省人民代表大会举行会议期间，", "议案审查委员会"⟩
theorem rule_e9109e2158a0_12 (e : Evidence) :
    review check_e9109e2158a0_12 e = .missing ↔ gap check_e9109e2158a0_12 e :=
  gap_iff check_e9109e2158a0_12 e
example : tests check_e9109e2158a0_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十六条（节选）　企业工会应当建立本企业困难职工档案，
建立或设立事项
-/
def check_7f8c9d6542a0_26 : Rule := ⟨.establish, "企业工会", "本企业困难职工档案"⟩
theorem rule_7f8c9d6542a0_26 (e : Evidence) :
    review check_7f8c9d6542a0_26 e = .missing ↔ gap check_7f8c9d6542a0_26 e :=
  gap_iff check_7f8c9d6542a0_26 e
example : tests check_7f8c9d6542a0_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十一条（节选）　发展改革、人力资源社会保障、市场监管、税务、公安等有关部门和金融机构应当健全完善市场主体退出制度，
健全或完善事项
-/
def check_dbcf27b4b922_51 : Rule := ⟨.improve, "发展改革、人力资源社会保障、市场监管、税务、公安等有关部门和金融机构", "完善市场主体退出制度"⟩
theorem rule_dbcf27b4b922_51 (e : Evidence) :
    review check_dbcf27b4b922_51 e = .missing ↔ gap check_dbcf27b4b922_51 e :=
  gap_iff check_dbcf27b4b922_51 e
example : tests check_dbcf27b4b922_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第六条（节选）　县级以上人民政府应当将公共图书馆事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_3da02191aee0_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上人民政府", "公共图书馆事业"⟩
theorem rule_3da02191aee0_6 (e : Evidence) :
    review check_3da02191aee0_6 e = .missing ↔ gap check_3da02191aee0_6 e :=
  gap_iff check_3da02191aee0_6 e
example : tests check_3da02191aee0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十六条（节选）　公共图书馆应当建立健全安全管理制度，
建立与健全事项
-/
def check_3da02191aee0_26 : Rule := ⟨.both, "公共图书馆", "安全管理制度"⟩
theorem rule_3da02191aee0_26 (e : Evidence) :
    review check_3da02191aee0_26 e = .missing ↔ gap check_3da02191aee0_26 e :=
  gap_iff check_3da02191aee0_26 e
example : tests check_3da02191aee0_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十三条（节选）　公共图书馆应当建立完善公众投诉反馈机制，
建立与健全事项
-/
def check_3da02191aee0_33 : Rule := ⟨.both, "公共图书馆", "公众投诉反馈机制"⟩
theorem rule_3da02191aee0_33 (e : Evidence) :
    review check_3da02191aee0_33 e = .missing ↔ gap check_3da02191aee0_33 e :=
  gap_iff check_3da02191aee0_33 e
example : tests check_3da02191aee0_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十九条（节选）　公共图书馆应当建立志愿服务机制，
建立或设立事项
-/
def check_3da02191aee0_39 : Rule := ⟨.establish, "公共图书馆", "志愿服务机制"⟩
theorem rule_3da02191aee0_39 (e : Evidence) :
    review check_3da02191aee0_39 e = .missing ↔ gap check_3da02191aee0_39 e :=
  gap_iff check_3da02191aee0_39 e
example : tests check_3da02191aee0_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四条（节选）　县级以上人民政府应当把农村公路的发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d68e3d3cfcfe_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "农村公路的发展"⟩
theorem rule_d68e3d3cfcfe_4 (e : Evidence) :
    review check_d68e3d3cfcfe_4 e = .missing ↔ gap check_d68e3d3cfcfe_4 e :=
  gap_iff check_d68e3d3cfcfe_4 e
example : tests check_d68e3d3cfcfe_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四十三条（节选）　省人民政府应当建立和完善生态保护补偿机制，
建立与健全事项
-/
def check_289c28b8adbc_43 : Rule := ⟨.both, "省人民政府", "生态保护补偿机制"⟩
theorem rule_289c28b8adbc_43 (e : Evidence) :
    review check_289c28b8adbc_43 e = .missing ↔ gap check_289c28b8adbc_43 e :=
  gap_iff check_289c28b8adbc_43 e
example : tests check_289c28b8adbc_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十二条（节选）　县级以上卫生行政部门、医疗机构应当建立健全医疗纠纷的预防和处置制度。
建立与健全事项
-/
def check_eb51bd8a8dac_32 : Rule := ⟨.both, "县级以上卫生行政部门、医疗机构", "医疗纠纷的预防和处置制度"⟩
theorem rule_eb51bd8a8dac_32 (e : Evidence) :
    review check_eb51bd8a8dac_32 e = .missing ↔ gap check_eb51bd8a8dac_32 e :=
  gap_iff check_eb51bd8a8dac_32 e
example : tests check_eb51bd8a8dac_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十三条（节选）　人大街道工委应当建立健全人大街道工委组成人员联系人大代表、人大代表联系人民群众的工作机制，
建立与健全事项
-/
def check_e59ace26e153_13 : Rule := ⟨.both, "人大街道工委", "人大街道工委组成人员联系人大代表、人大代表联系人民群众的工作机制"⟩
theorem rule_e59ace26e153_13 (e : Evidence) :
    review check_e59ace26e153_13 e = .missing ↔ gap check_e59ace26e153_13 e :=
  gap_iff check_e59ace26e153_13 e
example : tests check_e59ace26e153_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第十六条（节选）　县级人大常委会应当建立常委会主任会议组成人员分工联系人大街道工委制度；
建立或设立事项
-/
def check_e59ace26e153_16 : Rule := ⟨.establish, "县级人大常委会", "常委会主任会议组成人员分工联系人大街道工委制度"⟩
theorem rule_e59ace26e153_16 (e : Evidence) :
    review check_e59ace26e153_16 e = .missing ↔ gap check_e59ace26e153_16 e :=
  gap_iff check_e59ace26e153_16 e
example : tests check_e59ace26e153_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十五条（节选）　承办单位应当制定办理工作方案，
制定文件
-/
def check_e934690c6559_25 : Rule := ⟨.formulate, "承办单位", "办理工作方案"⟩
theorem rule_e934690c6559_25 (e : Evidence) :
    review check_e934690c6559_25 e = .missing ↔ gap check_e934690c6559_25 e :=
  gap_iff check_e934690c6559_25 e
example : tests check_e934690c6559_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十七条（节选）　县级以上人民政府教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院、妇女联合会、工会、共产主义青年团、残疾人联合会应当将反家庭暴力法律法规和相关知识纳入业务培训，
纳入或列入事项
-/
def check_169c35ea7c19_17 : Rule := ⟨.includeIn "业务培训", "县级以上人民政府教育、公安、民政、司法行政、卫生健康等部门和人民法院、人民检察院、妇女联合会、工会、共产主义青年团、残疾人联合会", "反家庭暴力法律法规和相关知识"⟩
theorem rule_169c35ea7c19_17 (e : Evidence) :
    review check_169c35ea7c19_17 e = .missing ↔ gap check_169c35ea7c19_17 e :=
  gap_iff check_169c35ea7c19_17 e
example : tests check_169c35ea7c19_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十一条（节选）　司法鉴定机构应当建立鉴定复核制度，
建立或设立事项
-/
def check_1e78d0a27883_31 : Rule := ⟨.establish, "司法鉴定机构", "鉴定复核制度"⟩
theorem rule_1e78d0a27883_31 (e : Evidence) :
    review check_1e78d0a27883_31 e = .missing ↔ gap check_1e78d0a27883_31 e :=
  gap_iff check_1e78d0a27883_31 e
example : tests check_1e78d0a27883_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十条（节选）　省、州（市）、县（市、区）应当编制国土空间总体规划。
编制文件
-/
def check_05f6355fd45e_10 : Rule := ⟨.compile, "省、州（市）、县（市、区）", "国土空间总体规划"⟩
theorem rule_05f6355fd45e_10 (e : Evidence) :
    review check_05f6355fd45e_10 e = .missing ↔ gap check_05f6355fd45e_10 e :=
  gap_iff check_05f6355fd45e_10 e
example : tests check_05f6355fd45e_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十一条（节选）　州（市）、县（市、区）、乡（镇）应当编制国土空间详细规划。
编制文件
-/
def check_05f6355fd45e_11 : Rule := ⟨.compile, "州（市）、县（市、区）、乡（镇）", "国土空间详细规划"⟩
theorem rule_05f6355fd45e_11 (e : Evidence) :
    review check_05f6355fd45e_11 e = .missing ↔ gap check_05f6355fd45e_11 e :=
  gap_iff check_05f6355fd45e_11 e
example : tests check_05f6355fd45e_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十二条（节选）　重点区域、九大高原湖泊等重点流域应当编制国土空间专项规划。
编制文件
-/
def check_05f6355fd45e_12 : Rule := ⟨.compile, "重点区域、九大高原湖泊等重点流域", "国土空间专项规划"⟩
theorem rule_05f6355fd45e_12 (e : Evidence) :
    review check_05f6355fd45e_12 e = .missing ↔ gap check_05f6355fd45e_12 e :=
  gap_iff check_05f6355fd45e_12 e
example : tests check_05f6355fd45e_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第八条（节选）　城乡规划的制定、修改、实施和监督检查，应当建立健全信息公开、公众参与等制度，
建立与健全事项
-/
def check_bba0e05a6b9b_8 : Rule := ⟨.both, "城乡规划的制定、修改、实施和监督检查，", "信息公开、公众参与等制度"⟩
theorem rule_bba0e05a6b9b_8 (e : Evidence) :
    review check_bba0e05a6b9b_8 e = .missing ↔ gap check_bba0e05a6b9b_8 e :=
  gap_iff check_bba0e05a6b9b_8 e
example : tests check_bba0e05a6b9b_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十九条（节选）　省人民政府经济合作管理部门、省人民政府行政监察部门应当建立转办制度。
建立或设立事项
-/
def check_29ddc9b31494_29 : Rule := ⟨.establish, "省人民政府经济合作管理部门、省人民政府行政监察部门", "转办制度"⟩
theorem rule_29ddc9b31494_29 (e : Evidence) :
    review check_29ddc9b31494_29 e = .missing ↔ gap check_29ddc9b31494_29 e :=
  gap_iff check_29ddc9b31494_29 e
example : tests check_29ddc9b31494_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第七条（节选）　县级以上人民政府应当建立学前教育经费保障机制，
建立或设立事项
-/
def check_f8a63c1ff232_7 : Rule := ⟨.establish, "县级以上人民政府", "学前教育经费保障机制"⟩
theorem rule_f8a63c1ff232_7 (e : Evidence) :
    review check_f8a63c1ff232_7 e = .missing ↔ gap check_f8a63c1ff232_7 e :=
  gap_iff check_f8a63c1ff232_7 e
example : tests check_f8a63c1ff232_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十一条（节选）　县级以上人民政府应当建立教育、人力资源社会保障、公安、司法行政、卫生健康、住房城乡建设、交通运输、市场监管、应急管理、城市管理等部门参加的学校安全保障和风险防控协调机制，
建立或设立事项
-/
def check_97b28c9ae061_11 : Rule := ⟨.establish, "县级以上人民政府", "教育、人力资源社会保障、公安、司法行政、卫生健康、住房城乡建设、交通运输、市场监管、应急管理、城市管理等部门参加的学校安全保障和风险防控协调机制"⟩
theorem rule_97b28c9ae061_11 (e : Evidence) :
    review check_97b28c9ae061_11 e = .missing ↔ gap check_97b28c9ae061_11 e :=
  gap_iff check_97b28c9ae061_11 e
example : tests check_97b28c9ae061_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第四十九条（节选）　县级以上人民政府统一领导本行政区域内的生产安全事故应急工作，应当建立健全生产安全事故预警和应急救援体系，
建立与健全事项
-/
def check_2f23ad7f1a9c_49 : Rule := ⟨.both, "县级以上人民政府统一领导本行政区域内的生产安全事故应急工作，", "生产安全事故预警和应急救援体系"⟩
theorem rule_2f23ad7f1a9c_49 (e : Evidence) :
    review check_2f23ad7f1a9c_49 e = .missing ↔ gap check_2f23ad7f1a9c_49 e :=
  gap_iff check_2f23ad7f1a9c_49 e
example : tests check_2f23ad7f1a9c_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第十四条（节选）　宗教院校应当建立健全管理制度，
建立与健全事项
-/
def check_e4e4c62831a2_14 : Rule := ⟨.both, "宗教院校", "管理制度"⟩
theorem rule_e4e4c62831a2_14 (e : Evidence) :
    review check_e4e4c62831a2_14 e = .missing ↔ gap check_e4e4c62831a2_14 e :=
  gap_iff check_e4e4c62831a2_14 e
example : tests check_e4e4c62831a2_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十一条（节选）　宗教活动场所应当建立健全内部管理制度，
建立与健全事项
-/
def check_e4e4c62831a2_21 : Rule := ⟨.both, "宗教活动场所", "内部管理制度"⟩
theorem rule_e4e4c62831a2_21 (e : Evidence) :
    review check_e4e4c62831a2_21 e = .missing ↔ gap check_e4e4c62831a2_21 e :=
  gap_iff check_e4e4c62831a2_21 e
example : tests check_e4e4c62831a2_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第八条（节选）　常务委员会开展监督工作，应当制定年度监督工作计划，
制定文件
-/
def check_3bc990566fe4_8 : Rule := ⟨.formulate, "常务委员会开展监督工作，", "年度监督工作计划"⟩
theorem rule_3bc990566fe4_8 (e : Evidence) :
    review check_3bc990566fe4_8 e = .missing ↔ gap check_3bc990566fe4_8 e :=
  gap_iff check_3bc990566fe4_8 e
example : tests check_3bc990566fe4_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十条（节选）　居民委员会应当建立健全财务管理制度，
建立与健全事项
-/
def check_ec663dc1983d_20 : Rule := ⟨.both, "居民委员会", "财务管理制度"⟩
theorem rule_ec663dc1983d_20 (e : Evidence) :
    review check_ec663dc1983d_20 e = .missing ↔ gap check_ec663dc1983d_20 e :=
  gap_iff check_ec663dc1983d_20 e
example : tests check_ec663dc1983d_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十条（节选）　县级以上人民政府应当将工人文化宫建设纳入本级城乡规划和财政预算；
纳入或列入事项
-/
def check_422f3b11db0d_30 : Rule := ⟨.includeIn "本级城乡规划和财政预算", "县级以上人民政府", "工人文化宫建设"⟩
theorem rule_422f3b11db0d_30 (e : Evidence) :
    review check_422f3b11db0d_30 e = .missing ↔ gap check_422f3b11db0d_30 e :=
  gap_iff check_422f3b11db0d_30 e
example : tests check_422f3b11db0d_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十五条（节选）　学校、幼儿园应当建立健全校园食品安全管理制度，
建立与健全事项
-/
def check_56303d26da9f_15 : Rule := ⟨.both, "学校、幼儿园", "校园食品安全管理制度"⟩
theorem rule_56303d26da9f_15 (e : Evidence) :
    review check_56303d26da9f_15 e = .missing ↔ gap check_56303d26da9f_15 e :=
  gap_iff check_56303d26da9f_15 e
example : tests check_56303d26da9f_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十六条（节选）　学校、幼儿园应当建立健全校园安全管理制度，
建立与健全事项
-/
def check_56303d26da9f_16 : Rule := ⟨.both, "学校、幼儿园", "校园安全管理制度"⟩
theorem rule_56303d26da9f_16 (e : Evidence) :
    review check_56303d26da9f_16 e = .missing ↔ gap check_56303d26da9f_16 e :=
  gap_iff check_56303d26da9f_16 e
example : tests check_56303d26da9f_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第七条（节选）　村应当建立村务监督委员会，
建立或设立事项
-/
def check_338b9f9fd12f_7 : Rule := ⟨.establish, "村", "村务监督委员会"⟩
theorem rule_338b9f9fd12f_7 (e : Evidence) :
    review check_338b9f9fd12f_7 e = .missing ↔ gap check_338b9f9fd12f_7 e :=
  gap_iff check_338b9f9fd12f_7 e
example : tests check_338b9f9fd12f_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十二条（节选）　广播电台、电视台应当建立健全播放节目的先审后播、重播重审制度。
建立与健全事项
-/
def check_729dd2e81900_12 : Rule := ⟨.both, "广播电台、电视台", "播放节目的先审后播、重播重审制度"⟩
theorem rule_729dd2e81900_12 (e : Evidence) :
    review check_729dd2e81900_12 e = .missing ↔ gap check_729dd2e81900_12 e :=
  gap_iff check_729dd2e81900_12 e
example : tests check_729dd2e81900_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第六条（节选）　县级以上人民政府应当将慈善事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_df51939f6279_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "慈善事业"⟩
theorem rule_df51939f6279_6 (e : Evidence) :
    review check_df51939f6279_6 e = .missing ↔ gap check_df51939f6279_6 e :=
  gap_iff check_df51939f6279_6 e
example : tests check_df51939f6279_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十六条（节选）　有关县级人民政府及其住房城乡建设、城市管理等部门应当健全全流域生活垃圾收集转运体系，
健全或完善事项
-/
def check_825220ef7a38_36 : Rule := ⟨.improve, "有关县级人民政府及其住房城乡建设、城市管理等部门", "全流域生活垃圾收集转运体系"⟩
theorem rule_825220ef7a38_36 (e : Evidence) :
    review check_825220ef7a38_36 e = .missing ↔ gap check_825220ef7a38_36 e :=
  gap_iff check_825220ef7a38_36 e
example : tests check_825220ef7a38_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十六条（节选）　玉溪市、有关县级人民政府应当建立抚仙湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，
建立或设立事项
-/
def check_825220ef7a38_46 : Rule := ⟨.establish, "玉溪市、有关县级人民政府", "抚仙湖流域山水林田湖草沙一体化保护和系统治理协同推进工作机制"⟩
theorem rule_825220ef7a38_46 (e : Evidence) :
    review check_825220ef7a38_46 e = .missing ↔ gap check_825220ef7a38_46 e :=
  gap_iff check_825220ef7a38_46 e
example : tests check_825220ef7a38_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十七条（节选）　无线电管理机构应当建立无线电电磁环境监测和评估制度，
建立或设立事项
-/
def check_7de1530649c5_27 : Rule := ⟨.establish, "无线电管理机构", "无线电电磁环境监测和评估制度"⟩
theorem rule_7de1530649c5_27 (e : Evidence) :
    review check_7de1530649c5_27 e = .missing ↔ gap check_7de1530649c5_27 e :=
  gap_iff check_7de1530649c5_27 e
example : tests check_7de1530649c5_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四条（节选）　普洱市人民政府、思茅区人民政府（以下简称市、区人民政府）应当将城市管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9374027db797_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "普洱市人民政府、思茅区人民政府（以下简称市、区人民政府）", "城市管理"⟩
theorem rule_9374027db797_4 (e : Evidence) :
    review check_9374027db797_4 e = .missing ↔ gap check_9374027db797_4 e :=
  gap_iff check_9374027db797_4 e
example : tests check_9374027db797_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十八条（节选）　市、区人民政府应当将集贸市场纳入城市建设规划，
纳入或列入事项
-/
def check_9374027db797_38 : Rule := ⟨.includeIn "城市建设规划", "市、区人民政府", "集贸市场"⟩
theorem rule_9374027db797_38 (e : Evidence) :
    review check_9374027db797_38 e = .missing ↔ gap check_9374027db797_38 e :=
  gap_iff check_9374027db797_38 e
example : tests check_9374027db797_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四十九条（节选）　市、区人民政府及其相关部门应当建立健全数字化城市管理平台和公共停车、道路交通、应急指挥等城市管理综合信息系统。
建立与健全事项
-/
def check_9374027db797_49 : Rule := ⟨.both, "市、区人民政府及其相关部门", "数字化城市管理平台和公共停车、道路交通、应急指挥等城市管理综合信息系统"⟩
theorem rule_9374027db797_49 (e : Evidence) :
    review check_9374027db797_49 e = .missing ↔ gap check_9374027db797_49 e :=
  gap_iff check_9374027db797_49 e
example : tests check_9374027db797_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十九条（节选）　综合档案馆应当制定本馆收集档案范围细则，
制定文件
-/
def check_771023c484ae_19 : Rule := ⟨.formulate, "综合档案馆", "本馆收集档案范围细则"⟩
theorem rule_771023c484ae_19 (e : Evidence) :
    review check_771023c484ae_19 e = .missing ↔ gap check_771023c484ae_19 e :=
  gap_iff check_771023c484ae_19 e
example : tests check_771023c484ae_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十一条（节选）　档案馆和机关、群团组织、国有企业事业单位应当建立健全档案登记统计制度，
建立与健全事项
-/
def check_771023c484ae_31 : Rule := ⟨.both, "档案馆和机关、群团组织、国有企业事业单位", "档案登记统计制度"⟩
theorem rule_771023c484ae_31 (e : Evidence) :
    review check_771023c484ae_31 e = .missing ↔ gap check_771023c484ae_31 e :=
  gap_iff check_771023c484ae_31 e
example : tests check_771023c484ae_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十三条（节选）　机关、群团组织、国有企业事业单位应当将档案信息化建设纳入本单位信息化建设规划，
纳入或列入事项
-/
def check_771023c484ae_43 : Rule := ⟨.includeIn "本单位信息化建设规划", "机关、群团组织、国有企业事业单位", "档案信息化建设"⟩
theorem rule_771023c484ae_43 (e : Evidence) :
    review check_771023c484ae_43 e = .missing ↔ gap check_771023c484ae_43 e :=
  gap_iff check_771023c484ae_43 e
example : tests check_771023c484ae_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十九条（节选）　开展森林航空消防的地区，县级以上人民政府应当建立森林航空消防协作机制，
建立或设立事项
-/
def check_329dec0875f5_39 : Rule := ⟨.establish, "开展森林航空消防的地区，县级以上人民政府", "森林航空消防协作机制"⟩
theorem rule_329dec0875f5_39 (e : Evidence) :
    review check_329dec0875f5_39 e = .missing ↔ gap check_329dec0875f5_39 e :=
  gap_iff check_329dec0875f5_39 e
example : tests check_329dec0875f5_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十一条（节选）　县级以上人民政府应当制定具体措施，
制定文件
-/
def check_31b103bfedbe_11 : Rule := ⟨.formulate, "县级以上人民政府", "具体措施"⟩
theorem rule_31b103bfedbe_11 (e : Evidence) :
    review check_31b103bfedbe_11 e = .missing ↔ gap check_31b103bfedbe_11 e :=
  gap_iff check_31b103bfedbe_11 e
example : tests check_31b103bfedbe_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十五条（节选）　发展改革、教育、卫生健康、人力资源社会保障、住房城乡建设、民政、扶贫开发等部门应当制定民生改善保障措施，
制定文件
-/
def check_2591f34581ed_15 : Rule := ⟨.formulate, "发展改革、教育、卫生健康、人力资源社会保障、住房城乡建设、民政、扶贫开发等部门", "民生改善保障措施"⟩
theorem rule_2591f34581ed_15 (e : Evidence) :
    review check_2591f34581ed_15 e = .missing ↔ gap check_2591f34581ed_15 e :=
  gap_iff check_2591f34581ed_15 e
example : tests check_2591f34581ed_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十五条（节选）　省人民政府应当将水土保持生态效益补偿纳入全省生态效益补偿制度，
纳入或列入事项
-/
def check_abd02babb14d_25 : Rule := ⟨.includeIn "全省生态效益补偿制度", "省人民政府", "水土保持生态效益补偿"⟩
theorem rule_abd02babb14d_25 (e : Evidence) :
    review check_abd02babb14d_25 e = .missing ↔ gap check_abd02babb14d_25 e :=
  gap_iff check_abd02babb14d_25 e
example : tests check_abd02babb14d_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十四条（节选）　省水文机构应当建立水文数据库。
建立或设立事项
-/
def check_233b9ca539c8_14 : Rule := ⟨.establish, "省水文机构", "水文数据库"⟩
theorem rule_233b9ca539c8_14 (e : Evidence) :
    review check_233b9ca539c8_14 e = .missing ↔ gap check_233b9ca539c8_14 e :=
  gap_iff check_233b9ca539c8_14 e
example : tests check_233b9ca539c8_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位和其它组织应当将法制宣传教育列入工作计划，
纳入或列入事项
-/
def check_1b19e59470e3_11 : Rule := ⟨.includeIn "工作计划", "国家机关、社会团体、企业事业单位和其它组织", "法制宣传教育"⟩
theorem rule_1b19e59470e3_11 (e : Evidence) :
    review check_1b19e59470e3_11 e = .missing ↔ gap check_1b19e59470e3_11 e :=
  gap_iff check_1b19e59470e3_11 e
example : tests check_1b19e59470e3_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十六条（节选）　文化、新闻、出版、广播、电影、电视等部门应当将法制宣传教育列入重要工作内容，
纳入或列入事项
-/
def check_1b19e59470e3_16 : Rule := ⟨.includeIn "重要工作内容", "文化、新闻、出版、广播、电影、电视等部门", "法制宣传教育"⟩
theorem rule_1b19e59470e3_16 (e : Evidence) :
    review check_1b19e59470e3_16 e = .missing ↔ gap check_1b19e59470e3_16 e :=
  gap_iff check_1b19e59470e3_16 e
example : tests check_1b19e59470e3_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十条（节选）　市人民政府设立的泸沽湖管理机构（以下简称泸沽湖管理机构）、县、镇人民政府应当建立统一的综合服务监管平台。
建立或设立事项
-/
def check_73344a18beca_10 : Rule := ⟨.establish, "市人民政府设立的泸沽湖管理机构（以下简称泸沽湖管理机构）、县、镇人民政府", "统一的综合服务监管平台"⟩
theorem rule_73344a18beca_10 (e : Evidence) :
    review check_73344a18beca_10 e = .missing ↔ gap check_73344a18beca_10 e :=
  gap_iff check_73344a18beca_10 e
example : tests check_73344a18beca_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十六条（节选）　泸沽湖流域应当建立和完善生活垃圾处理机制，
建立与健全事项
-/
def check_73344a18beca_36 : Rule := ⟨.both, "泸沽湖流域", "生活垃圾处理机制"⟩
theorem rule_73344a18beca_36 (e : Evidence) :
    review check_73344a18beca_36 e = .missing ↔ gap check_73344a18beca_36 e :=
  gap_iff check_73344a18beca_36 e
example : tests check_73344a18beca_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十二条（节选）　省、市、县人民政府应当将泸沽湖保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_73344a18beca_52 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县人民政府", "泸沽湖保护工作"⟩
theorem rule_73344a18beca_52 (e : Evidence) :
    review check_73344a18beca_52 e = .missing ↔ gap check_73344a18beca_52 e :=
  gap_iff check_73344a18beca_52 e
example : tests check_73344a18beca_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十三条（节选）　市、县人民政府应当建立生态产品价值实现机制，
建立或设立事项
-/
def check_73344a18beca_53 : Rule := ⟨.establish, "市、县人民政府", "生态产品价值实现机制"⟩
theorem rule_73344a18beca_53 (e : Evidence) :
    review check_73344a18beca_53 e = .missing ↔ gap check_73344a18beca_53 e :=
  gap_iff check_73344a18beca_53 e
example : tests check_73344a18beca_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第四十二条（节选）　从事水产品加工和销售的企业、组织，应当建立经营档案，
建立或设立事项
-/
def check_2d2efe5c1d31_42 : Rule := ⟨.establish, "从事水产品加工和销售的企业、组织，", "经营档案"⟩
theorem rule_2d2efe5c1d31_42 (e : Evidence) :
    review check_2d2efe5c1d31_42 e = .missing ↔ gap check_2d2efe5c1d31_42 e :=
  gap_iff check_2d2efe5c1d31_42 e
example : tests check_2d2efe5c1d31_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的湿地保护负责，应当将湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bef07a7c59a9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府对本行政区域内的湿地保护负责，", "湿地保护"⟩
theorem rule_bef07a7c59a9_4 (e : Evidence) :
    review check_bef07a7c59a9_4 e = .missing ↔ gap check_bef07a7c59a9_4 e :=
  gap_iff check_bef07a7c59a9_4 e
example : tests check_bef07a7c59a9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十六条（节选）　经营二甲醚气的瓶装燃气经营者，应当建立独立、专用的储存、充装、配送、使用的工艺系统，
建立或设立事项
-/
def check_945afbc0a546_26 : Rule := ⟨.establish, "经营二甲醚气的瓶装燃气经营者，", "独立、专用的储存、充装、配送、使用的工艺系统"⟩
theorem rule_945afbc0a546_26 (e : Evidence) :
    review check_945afbc0a546_26 e = .missing ↔ gap check_945afbc0a546_26 e :=
  gap_iff check_945afbc0a546_26 e
example : tests check_945afbc0a546_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十一条（节选）　县级以上人民政府燃气管理部门和有关部门应当建立健全监督管理制度，
建立与健全事项
-/
def check_945afbc0a546_31 : Rule := ⟨.both, "县级以上人民政府燃气管理部门和有关部门", "监督管理制度"⟩
theorem rule_945afbc0a546_31 (e : Evidence) :
    review check_945afbc0a546_31 e = .missing ↔ gap check_945afbc0a546_31 e :=
  gap_iff check_945afbc0a546_31 e
example : tests check_945afbc0a546_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十九条（节选）　非居民用户应当建立健全本单位的燃气使用管理制度，
建立与健全事项
-/
def check_945afbc0a546_39 : Rule := ⟨.both, "非居民用户", "本单位的燃气使用管理制度"⟩
theorem rule_945afbc0a546_39 (e : Evidence) :
    review check_945afbc0a546_39 e = .missing ↔ gap check_945afbc0a546_39 e :=
  gap_iff check_945afbc0a546_39 e
example : tests check_945afbc0a546_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四十条（节选）　市、区人民政府及其有关部门应当建立和完善城市公共服务体系，
建立与健全事项
-/
def check_b9e686adc1df_40 : Rule := ⟨.both, "市、区人民政府及其有关部门", "城市公共服务体系"⟩
theorem rule_b9e686adc1df_40 (e : Evidence) :
    review check_b9e686adc1df_40 e = .missing ↔ gap check_b9e686adc1df_40 e :=
  gap_iff check_b9e686adc1df_40 e
example : tests check_b9e686adc1df_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第二十一条（节选）　省、州（市）人民政府应当建立健全生态环境损害调查、鉴定评估、损害修复、资金管理和信息共享等工作机制。
建立与健全事项
-/
def check_7c44ac69deaa_21 : Rule := ⟨.both, "省、州（市）人民政府", "生态环境损害调查、鉴定评估、损害修复、资金管理和信息共享等工作机制"⟩
theorem rule_7c44ac69deaa_21 (e : Evidence) :
    review check_7c44ac69deaa_21 e = .missing ↔ gap check_7c44ac69deaa_21 e :=
  gap_iff check_7c44ac69deaa_21 e
example : tests check_7c44ac69deaa_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二十三条（节选）　有关主管部门应当建立健全信息共享机制，
建立与健全事项
-/
def check_79a220f59bf1_23 : Rule := ⟨.both, "有关主管部门", "信息共享机制"⟩
theorem rule_79a220f59bf1_23 (e : Evidence) :
    review check_79a220f59bf1_23 e = .missing ↔ gap check_79a220f59bf1_23 e :=
  gap_iff check_79a220f59bf1_23 e
example : tests check_79a220f59bf1_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二十九条（节选）　对可能造成重要生态系统破坏、损害重要物种及其栖息地和生境的，应当制定专项保护、恢复和补偿方案，
制定文件
-/
def check_79a220f59bf1_29 : Rule := ⟨.formulate, "对可能造成重要生态系统破坏、损害重要物种及其栖息地和生境的，", "专项保护、恢复和补偿方案"⟩
theorem rule_79a220f59bf1_29 (e : Evidence) :
    review check_79a220f59bf1_29 e = .missing ↔ gap check_79a220f59bf1_29 e :=
  gap_iff check_79a220f59bf1_29 e
example : tests check_79a220f59bf1_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第四十一条（节选）　电力企业、用电户应当制定电力设施突发事件应急预案，
制定文件
-/
def check_b5cedd6ce132_41 : Rule := ⟨.formulate, "电力企业、用电户", "电力设施突发事件应急预案"⟩
theorem rule_b5cedd6ce132_41 (e : Evidence) :
    review check_b5cedd6ce132_41 e = .missing ↔ gap check_b5cedd6ce132_41 e :=
  gap_iff check_b5cedd6ce132_41 e
example : tests check_b5cedd6ce132_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第五条（节选）　矛盾纠纷多元化解工作应当健全社会稳定风险预警评估、矛盾纠纷排查化解、突发事件应对、社会心理疏导和危机干预、重点群体帮扶、重点地区管理、重点时期管控等制度，
健全或完善事项
-/
def check_107e7062defb_5 : Rule := ⟨.improve, "矛盾纠纷多元化解工作", "社会稳定风险预警评估、矛盾纠纷排查化解、突发事件应对、社会心理疏导和危机干预、重点群体帮扶、重点地区管理、重点时期管控等制度"⟩
theorem rule_107e7062defb_5 (e : Evidence) :
    review check_107e7062defb_5 e = .missing ↔ gap check_107e7062defb_5 e :=
  gap_iff check_107e7062defb_5 e
example : tests check_107e7062defb_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十五条（节选）　人民检察院应当完善参与矛盾纠纷化解工作机制。
健全或完善事项
-/
def check_107e7062defb_15 : Rule := ⟨.improve, "人民检察院", "参与矛盾纠纷化解工作机制"⟩
theorem rule_107e7062defb_15 (e : Evidence) :
    review check_107e7062defb_15 e = .missing ↔ gap check_107e7062defb_15 e :=
  gap_iff check_107e7062defb_15 e
example : tests check_107e7062defb_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十四条（节选）　边境地区应当建立完善边境矛盾纠纷多元化解机制，
建立与健全事项
-/
def check_107e7062defb_24 : Rule := ⟨.both, "边境地区", "边境矛盾纠纷多元化解机制"⟩
theorem rule_107e7062defb_24 (e : Evidence) :
    review check_107e7062defb_24 e = .missing ↔ gap check_107e7062defb_24 e :=
  gap_iff check_107e7062defb_24 e
example : tests check_107e7062defb_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十二条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，应当建立健全以信用为基础的新型监管机制，
建立与健全事项
-/
def check_646339c1cae0_22 : Rule := ⟨.both, "国家机关和法律、法规授权的具有管理公共事务职能的组织，", "以信用为基础的新型监管机制"⟩
theorem rule_646339c1cae0_22 (e : Evidence) :
    review check_646339c1cae0_22 e = .missing ↔ gap check_646339c1cae0_22 e :=
  gap_iff check_646339c1cae0_22 e
example : tests check_646339c1cae0_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第八条（节选）　被确定为禁毒重点整治地区的人民政府，应当制定整治方案，
制定文件
-/
def check_0b7bf317dc4a_8 : Rule := ⟨.formulate, "被确定为禁毒重点整治地区的人民政府，", "整治方案"⟩
theorem rule_0b7bf317dc4a_8 (e : Evidence) :
    review check_0b7bf317dc4a_8 e = .missing ↔ gap check_0b7bf317dc4a_8 e :=
  gap_iff check_0b7bf317dc4a_8 e
example : tests check_0b7bf317dc4a_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十八条（节选）　利用财政性资金设立的科学技术计划项目的管理机构，应当建立项目的评审、监理、诚信和绩效制度，
建立或设立事项
-/
def check_44be6c3b5df0_38 : Rule := ⟨.establish, "利用财政性资金设立的科学技术计划项目的管理机构，", "项目的评审、监理、诚信和绩效制度"⟩
theorem rule_44be6c3b5df0_38 (e : Evidence) :
    review check_44be6c3b5df0_38 e = .missing ↔ gap check_44be6c3b5df0_38 e :=
  gap_iff check_44be6c3b5df0_38 e
example : tests check_44be6c3b5df0_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十八条（节选）　永胜县人民政府应当建立程海流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，
建立或设立事项
-/
def check_aa0082819e1f_48 : Rule := ⟨.establish, "永胜县人民政府", "程海流域山水林田湖草沙一体化保护和系统治理协同推进工作机制"⟩
theorem rule_aa0082819e1f_48 (e : Evidence) :
    review check_aa0082819e1f_48 e = .missing ↔ gap check_aa0082819e1f_48 e :=
  gap_iff check_aa0082819e1f_48 e
example : tests check_aa0082819e1f_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第四条（节选）　县级以上人民政府是本行政区域内突发事件应对工作的行政领导机关，应当设立突发事件应急委员会，
建立或设立事项
-/
def check_52075afc5d6d_4 : Rule := ⟨.establish, "县级以上人民政府是本行政区域内突发事件应对工作的行政领导机关，", "突发事件应急委员会"⟩
theorem rule_52075afc5d6d_4 (e : Evidence) :
    review check_52075afc5d6d_4 e = .missing ↔ gap check_52075afc5d6d_4 e :=
  gap_iff check_52075afc5d6d_4 e
example : tests check_52075afc5d6d_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第十八条（节选）　县级以上人民政府及有关部门应当建立省内跨区域的应急物资调剂供应渠道；
建立或设立事项
-/
def check_52075afc5d6d_18 : Rule := ⟨.establish, "县级以上人民政府及有关部门", "省内跨区域的应急物资调剂供应渠道"⟩
theorem rule_52075afc5d6d_18 (e : Evidence) :
    review check_52075afc5d6d_18 e = .missing ↔ gap check_52075afc5d6d_18 e :=
  gap_iff check_52075afc5d6d_18 e
example : tests check_52075afc5d6d_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第二十三条（节选）　县级以上人民政府应当建立突发事件信息报告员制度，
建立或设立事项
-/
def check_52075afc5d6d_23 : Rule := ⟨.establish, "县级以上人民政府", "突发事件信息报告员制度"⟩
theorem rule_52075afc5d6d_23 (e : Evidence) :
    review check_52075afc5d6d_23 e = .missing ↔ gap check_52075afc5d6d_23 e :=
  gap_iff check_52075afc5d6d_23 e
example : tests check_52075afc5d6d_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十九条（节选）　开展公开募捐活动，应当制定募捐方案，
制定文件
-/
def check_73c3d006b287_19 : Rule := ⟨.formulate, "开展公开募捐活动，", "募捐方案"⟩
theorem rule_73c3d006b287_19 (e : Evidence) :
    review check_73c3d006b287_19 e = .missing ↔ gap check_73c3d006b287_19 e :=
  gap_iff check_73c3d006b287_19 e
example : tests check_73c3d006b287_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十三条（节选）　县级以上红十字会应当建立财务管理、内部控制、审计公开和监督检查制度，
建立或设立事项
-/
def check_73c3d006b287_23 : Rule := ⟨.establish, "县级以上红十字会", "财务管理、内部控制、审计公开和监督检查制度"⟩
theorem rule_73c3d006b287_23 (e : Evidence) :
    review check_73c3d006b287_23 e = .missing ↔ gap check_73c3d006b287_23 e :=
  gap_iff check_73c3d006b287_23 e
example : tests check_73c3d006b287_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十八条（节选）　县级以上红十字会应当建立救灾救助财产接受发放管理制度和专项审查监督制度，
建立或设立事项
-/
def check_73c3d006b287_28 : Rule := ⟨.establish, "县级以上红十字会", "救灾救助财产接受发放管理制度和专项审查监督制度"⟩
theorem rule_73c3d006b287_28 (e : Evidence) :
    review check_73c3d006b287_28 e = .missing ↔ gap check_73c3d006b287_28 e :=
  gap_iff check_73c3d006b287_28 e
example : tests check_73c3d006b287_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十一条（节选）　经营者应当建立卫星定位车载终端的使用和管理制度，
建立或设立事项
-/
def check_6110da471c08_11 : Rule := ⟨.establish, "经营者", "卫星定位车载终端的使用和管理制度"⟩
theorem rule_6110da471c08_11 (e : Evidence) :
    review check_6110da471c08_11 e = .missing ↔ gap check_6110da471c08_11 e :=
  gap_iff check_6110da471c08_11 e
example : tests check_6110da471c08_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的陆生野生动物保护工作负责，应当制定陆生野生动物及其栖息地相关保护规划和措施，
制定文件
-/
def check_70c04c95a4c5_4 : Rule := ⟨.formulate, "县级以上人民政府对本行政区域内的陆生野生动物保护工作负责，", "陆生野生动物及其栖息地相关保护规划和措施"⟩
theorem rule_70c04c95a4c5_4 (e : Evidence) :
    review check_70c04c95a4c5_4 e = .missing ↔ gap check_70c04c95a4c5_4 e :=
  gap_iff check_70c04c95a4c5_4 e
example : tests check_70c04c95a4c5_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第十九条（节选）　劳动保障行政部门应当将企业建立集体合同制度的情况纳入劳动执法年审的内容。
纳入或列入事项
-/
def check_400fe869816a_19 : Rule := ⟨.includeIn "劳动执法年审的内容", "劳动保障行政部门", "企业建立集体合同制度的情况"⟩
theorem rule_400fe869816a_19 (e : Evidence) :
    review check_400fe869816a_19 e = .missing ↔ gap check_400fe869816a_19 e :=
  gap_iff check_400fe869816a_19 e
example : tests check_400fe869816a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十二条（节选）　县级以上人民政府劳动保障行政部门、地方总工会和综合经济管理部门，应当建立劳动关系三方协商机制，
建立或设立事项
-/
def check_400fe869816a_22 : Rule := ⟨.establish, "县级以上人民政府劳动保障行政部门、地方总工会和综合经济管理部门，", "劳动关系三方协商机制"⟩
theorem rule_400fe869816a_22 (e : Evidence) :
    review check_400fe869816a_22 e = .missing ↔ gap check_400fe869816a_22 e :=
  gap_iff check_400fe869816a_22 e
example : tests check_400fe869816a_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第七条（节选）　人大常委会应当建立健全预算审查监督听取人大代表、有关部门和社会各界意见建议的机制。
建立与健全事项
-/
def check_e7cdf2e70fbc_7 : Rule := ⟨.both, "人大常委会", "预算审查监督听取人大代表、有关部门和社会各界意见建议的机制"⟩
theorem rule_e7cdf2e70fbc_7 (e : Evidence) :
    review check_e7cdf2e70fbc_7 e = .missing ↔ gap check_e7cdf2e70fbc_7 e :=
  gap_iff check_e7cdf2e70fbc_7 e
example : tests check_e7cdf2e70fbc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第五条（节选）　省、州（市）、县（市、区）应当建立和完善预防未成年人犯罪工作协调机制，
建立与健全事项
-/
def check_ad2cf94bfbcd_5 : Rule := ⟨.both, "省、州（市）、县（市、区）", "预防未成年人犯罪工作协调机制"⟩
theorem rule_ad2cf94bfbcd_5 (e : Evidence) :
    review check_ad2cf94bfbcd_5 e = .missing ↔ gap check_ad2cf94bfbcd_5 e :=
  gap_iff check_ad2cf94bfbcd_5 e
example : tests check_ad2cf94bfbcd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十四条（节选）　学校应当建立健全未成年学生不良行为排查、登记和报告工作制度，
建立与健全事项
-/
def check_ad2cf94bfbcd_24 : Rule := ⟨.both, "学校", "未成年学生不良行为排查、登记和报告工作制度"⟩
theorem rule_ad2cf94bfbcd_24 (e : Evidence) :
    review check_ad2cf94bfbcd_24 e = .missing ↔ gap check_ad2cf94bfbcd_24 e :=
  gap_iff check_ad2cf94bfbcd_24 e
example : tests check_ad2cf94bfbcd_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
