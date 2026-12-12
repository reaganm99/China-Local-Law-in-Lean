import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十四条（节选）　自贸试验区应当建立公允的知识产权评估机制，
建立或设立事项
-/
def check_614625c854e5_34 : Rule := ⟨.establish, "自贸试验区", "公允的知识产权评估机制"⟩
theorem rule_614625c854e5_34 (e : Evidence) :
    review check_614625c854e5_34 e = .missing ↔ gap check_614625c854e5_34 e :=
  gap_iff check_614625c854e5_34 e
example : tests check_614625c854e5_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十六条（节选）　自贸试验区应当健全政府对话、企业合作、民间互动的合作机制，
健全或完善事项
-/
def check_614625c854e5_36 : Rule := ⟨.improve, "自贸试验区", "政府对话、企业合作、民间互动的合作机制"⟩
theorem rule_614625c854e5_36 (e : Evidence) :
    review check_614625c854e5_36 e = .missing ↔ gap check_614625c854e5_36 e :=
  gap_iff check_614625c854e5_36 e
example : tests check_614625c854e5_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十九条（节选）　自贸试验区应当建立会展协调服务机制，
建立或设立事项
-/
def check_614625c854e5_49 : Rule := ⟨.establish, "自贸试验区", "会展协调服务机制"⟩
theorem rule_614625c854e5_49 (e : Evidence) :
    review check_614625c854e5_49 e = .missing ↔ gap check_614625c854e5_49 e :=
  gap_iff check_614625c854e5_49 e
example : tests check_614625c854e5_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十四条（节选）　自贸试验区应当制定产业发展战略规划，
制定文件
-/
def check_614625c854e5_54 : Rule := ⟨.formulate, "自贸试验区", "产业发展战略规划"⟩
theorem rule_614625c854e5_54 (e : Evidence) :
    review check_614625c854e5_54 e = .missing ↔ gap check_614625c854e5_54 e :=
  gap_iff check_614625c854e5_54 e
example : tests check_614625c854e5_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第七十条（节选）　自贸试验区应当建立反垄断审查工作机制，
建立或设立事项
-/
def check_614625c854e5_70 : Rule := ⟨.establish, "自贸试验区", "反垄断审查工作机制"⟩
theorem rule_614625c854e5_70 (e : Evidence) :
    review check_614625c854e5_70 e = .missing ↔ gap check_614625c854e5_70 e :=
  gap_iff check_614625c854e5_70 e
example : tests check_614625c854e5_70 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十七条（节选）　省、设区的市人民政府应当将专利指标和专利工作发展纳入国民经济和社会发展统计内容。
纳入或列入事项
-/
def check_f7f5119d8a14_27 : Rule := ⟨.includeIn "国民经济和社会发展统计内容", "省、设区的市人民政府", "专利指标和专利工作发展"⟩
theorem rule_f7f5119d8a14_27 (e : Evidence) :
    review check_f7f5119d8a14_27 e = .missing ↔ gap check_f7f5119d8a14_27 e :=
  gap_iff check_f7f5119d8a14_27 e
example : tests check_f7f5119d8a14_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十九条（节选）　县级以上中医药主管部门应当制定中医药专业技术人员继续教育规划，
制定文件
-/
def check_c552c996af78_39 : Rule := ⟨.formulate, "县级以上中医药主管部门", "中医药专业技术人员继续教育规划"⟩
theorem rule_c552c996af78_39 (e : Evidence) :
    review check_c552c996af78_39 e = .missing ↔ gap check_c552c996af78_39 e :=
  gap_iff check_c552c996af78_39 e
example : tests check_c552c996af78_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十三条（节选）　村庄规划实施应当制定近期建设方案，
制定文件
-/
def check_8cf4d2f42fa4_23 : Rule := ⟨.formulate, "村庄规划实施", "近期建设方案"⟩
theorem rule_8cf4d2f42fa4_23 (e : Evidence) :
    review check_8cf4d2f42fa4_23 e = .missing ↔ gap check_8cf4d2f42fa4_23 e :=
  gap_iff check_8cf4d2f42fa4_23 e
example : tests check_8cf4d2f42fa4_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第七条（节选）　县级以上人民政府在培育和发展人力资源市场中，应当建立政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制，
建立或设立事项
-/
def check_0d5e7ec4a0ea_7 : Rule := ⟨.establish, "县级以上人民政府在培育和发展人力资源市场中，", "政府宏观调控、市场公平竞争、单位自主用人、个人自主择业、人力资源服务机构诚信服务的人力资源流动配置机制"⟩
theorem rule_0d5e7ec4a0ea_7 (e : Evidence) :
    review check_0d5e7ec4a0ea_7 e = .missing ↔ gap check_0d5e7ec4a0ea_7 e :=
  gap_iff check_0d5e7ec4a0ea_7 e
example : tests check_0d5e7ec4a0ea_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十三条（节选）　司法行政部门和人民法院应当建立联系协调机制，
建立或设立事项
-/
def check_5f75d21c9deb_43 : Rule := ⟨.establish, "司法行政部门和人民法院", "联系协调机制"⟩
theorem rule_5f75d21c9deb_43 (e : Evidence) :
    review check_5f75d21c9deb_43 e = .missing ↔ gap check_5f75d21c9deb_43 e :=
  gap_iff check_5f75d21c9deb_43 e
example : tests check_5f75d21c9deb_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十六条（节选）　设区的市、县级价格主管部门应当健全价格监测机构和网络，
健全或完善事项
-/
def check_1a4f310e09fc_36 : Rule := ⟨.improve, "设区的市、县级价格主管部门", "价格监测机构和网络"⟩
theorem rule_1a4f310e09fc_36 (e : Evidence) :
    review check_1a4f310e09fc_36 e = .missing ↔ gap check_1a4f310e09fc_36 e :=
  gap_iff check_1a4f310e09fc_36 e
example : tests check_1a4f310e09fc_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十四条（节选）　〔政府监督〕县级以上人力资源和社会保障主管部门应当将企业民主管理情况纳入劳动保障监察的内容，
纳入或列入事项
-/
def check_e69b71c6de7d_34 : Rule := ⟨.includeIn "劳动保障监察的内容", "〔政府监督〕县级以上人力资源和社会保障主管部门", "企业民主管理情况"⟩
theorem rule_e69b71c6de7d_34 (e : Evidence) :
    review check_e69b71c6de7d_34 e = .missing ↔ gap check_e69b71c6de7d_34 e :=
  gap_iff check_e69b71c6de7d_34 e
example : tests check_e69b71c6de7d_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第三条（节选）　企业与企业职工一方应当建立集体协商制度，
建立或设立事项
-/
def check_2ad3164c83ee_3 : Rule := ⟨.establish, "企业与企业职工一方", "集体协商制度"⟩
theorem rule_2ad3164c83ee_3 (e : Evidence) :
    review check_2ad3164c83ee_3 e = .missing ↔ gap check_2ad3164c83ee_3 e :=
  gap_iff check_2ad3164c83ee_3 e
example : tests check_2ad3164c83ee_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第二十六条（节选）　省、设区的市人民政府应当建立健全公共资源交易平台体系，
建立与健全事项
-/
def check_7d5f79c19065_26 : Rule := ⟨.both, "省、设区的市人民政府", "公共资源交易平台体系"⟩
theorem rule_7d5f79c19065_26 (e : Evidence) :
    review check_7d5f79c19065_26 e = .missing ↔ gap check_7d5f79c19065_26 e :=
  gap_iff check_7d5f79c19065_26 e
example : tests check_7d5f79c19065_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第六十八条（节选）　司法行政部门、仲裁机构和司法机关应当建立完善调解、行政裁决、行政复议、仲裁、诉讼等相互协调、有机衔接的多元化纠纷解决机制，
建立与健全事项
-/
def check_7d5f79c19065_68 : Rule := ⟨.both, "司法行政部门、仲裁机构和司法机关", "调解、行政裁决、行政复议、仲裁、诉讼等相互协调、有机衔接的多元化纠纷解决机制"⟩
theorem rule_7d5f79c19065_68 (e : Evidence) :
    review check_7d5f79c19065_68 e = .missing ↔ gap check_7d5f79c19065_68 e :=
  gap_iff check_7d5f79c19065_68 e
example : tests check_7d5f79c19065_68 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十八条（节选）　自主创新示范区、高新技术产业开发区、经济技术开发区、高技术产业基地等高技术产业聚集区，应当制定吸引优秀科技人员和经营管理者创新创业的优惠政策，
制定文件
-/
def check_5ca6a00e416d_18 : Rule := ⟨.formulate, "自主创新示范区、高新技术产业开发区、经济技术开发区、高技术产业基地等高技术产业聚集区，", "吸引优秀科技人员和经营管理者创新创业的优惠政策"⟩
theorem rule_5ca6a00e416d_18 (e : Evidence) :
    review check_5ca6a00e416d_18 e = .missing ↔ gap check_5ca6a00e416d_18 e :=
  gap_iff check_5ca6a00e416d_18 e
example : tests check_5ca6a00e416d_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第六条（节选）　省、设区的市人民政府应当设立公共信用信息工作机构，
建立或设立事项
-/
def check_dc5012fa6e24_6 : Rule := ⟨.establish, "省、设区的市人民政府", "公共信用信息工作机构"⟩
theorem rule_dc5012fa6e24_6 (e : Evidence) :
    review check_dc5012fa6e24_6 e = .missing ↔ gap check_dc5012fa6e24_6 e :=
  gap_iff check_dc5012fa6e24_6 e
example : tests check_dc5012fa6e24_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十三条（节选）　〔披露与服务〕有关机关和组织应当建立行业公共信用信息披露制度，
建立或设立事项
-/
def check_dc5012fa6e24_13 : Rule := ⟨.establish, "〔披露与服务〕有关机关和组织", "行业公共信用信息披露制度"⟩
theorem rule_dc5012fa6e24_13 (e : Evidence) :
    review check_dc5012fa6e24_13 e = .missing ↔ gap check_dc5012fa6e24_13 e :=
  gap_iff check_dc5012fa6e24_13 e
example : tests check_dc5012fa6e24_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十二条（节选）　〔安全性要求〕公共信用信息工作机构、有关机关和组织应当建立健全信用信息安全管理制度，
建立与健全事项
-/
def check_dc5012fa6e24_22 : Rule := ⟨.both, "〔安全性要求〕公共信用信息工作机构、有关机关和组织", "信用信息安全管理制度"⟩
theorem rule_dc5012fa6e24_22 (e : Evidence) :
    review check_dc5012fa6e24_22 e = .missing ↔ gap check_dc5012fa6e24_22 e :=
  gap_iff check_dc5012fa6e24_22 e
example : tests check_dc5012fa6e24_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十六条（节选）　公路管理机构、公路经营企业应当建立公路突发事件应急物资储备保障制度，
建立或设立事项
-/
def check_d932bb9df816_46 : Rule := ⟨.establish, "公路管理机构、公路经营企业", "公路突发事件应急物资储备保障制度"⟩
theorem rule_d932bb9df816_46 (e : Evidence) :
    review check_d932bb9df816_46 e = .missing ↔ gap check_d932bb9df816_46 e :=
  gap_iff check_d932bb9df816_46 e
example : tests check_d932bb9df816_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十八条（节选）　县级以上交通运输主管部门及其公路管理机构应当建立公路突发事件监测网点和信息系统，
建立或设立事项
-/
def check_d932bb9df816_48 : Rule := ⟨.establish, "县级以上交通运输主管部门及其公路管理机构", "公路突发事件监测网点和信息系统"⟩
theorem rule_d932bb9df816_48 (e : Evidence) :
    review check_d932bb9df816_48 e = .missing ↔ gap check_d932bb9df816_48 e :=
  gap_iff check_d932bb9df816_48 e
example : tests check_d932bb9df816_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十五条（节选）　市、县（区）人民政府应当建立日常巡查管理制度，
建立或设立事项
-/
def check_d3e0ed22b841_55 : Rule := ⟨.establish, "市、县（区）人民政府", "日常巡查管理制度"⟩
theorem rule_d3e0ed22b841_55 (e : Evidence) :
    review check_d3e0ed22b841_55 e = .missing ↔ gap check_d3e0ed22b841_55 e :=
  gap_iff check_d3e0ed22b841_55 e
example : tests check_d3e0ed22b841_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十二条（节选）　县级人大常委会应当将人大街道工委工作纳入县级人大常委会总体工作安排，
纳入或列入事项
-/
def check_87fbb739f86f_12 : Rule := ⟨.includeIn "县级人大常委会总体工作安排", "县级人大常委会", "人大街道工委工作"⟩
theorem rule_87fbb739f86f_12 (e : Evidence) :
    review check_87fbb739f86f_12 e = .missing ↔ gap check_87fbb739f86f_12 e :=
  gap_iff check_87fbb739f86f_12 e
example : tests check_87fbb739f86f_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十三条（节选）　县级人大常委会应当建立主任会议成员分工联系人大街道工委制度，
建立或设立事项
-/
def check_87fbb739f86f_13 : Rule := ⟨.establish, "县级人大常委会", "主任会议成员分工联系人大街道工委制度"⟩
theorem rule_87fbb739f86f_13 (e : Evidence) :
    review check_87fbb739f86f_13 e = .missing ↔ gap check_87fbb739f86f_13 e :=
  gap_iff check_87fbb739f86f_13 e
example : tests check_87fbb739f86f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十条（节选）　县级以上古树名木主管部门应当建立举报制度，
建立或设立事项
-/
def check_b81869629ec6_10 : Rule := ⟨.establish, "县级以上古树名木主管部门", "举报制度"⟩
theorem rule_b81869629ec6_10 (e : Evidence) :
    review check_b81869629ec6_10 e = .missing ↔ gap check_b81869629ec6_10 e :=
  gap_iff check_b81869629ec6_10 e
example : tests check_b81869629ec6_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十七条（节选）　备案审查机构应当建立健全备案审查工作协作机制，
建立与健全事项
-/
def check_94ecc577ad9b_27 : Rule := ⟨.both, "备案审查机构", "备案审查工作协作机制"⟩
theorem rule_94ecc577ad9b_27 (e : Evidence) :
    review check_94ecc577ad9b_27 e = .missing ↔ gap check_94ecc577ad9b_27 e :=
  gap_iff check_94ecc577ad9b_27 e
example : tests check_94ecc577ad9b_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第二十六条（节选）　本省应当建立哲学社会科学统计调查制度，
建立或设立事项
-/
def check_e73d1826ba70_26 : Rule := ⟨.establish, "本省", "哲学社会科学统计调查制度"⟩
theorem rule_e73d1826ba70_26 (e : Evidence) :
    review check_e73d1826ba70_26 e = .missing ↔ gap check_e73d1826ba70_26 e :=
  gap_iff check_e73d1826ba70_26 e
example : tests check_e73d1826ba70_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十九条（节选）　煤矸石、尾矿、废石、废渣等工业固体废物历史存量较大的区域，设区的市、县（市、区）人民政府应当制定存量消减计划，
制定文件
-/
def check_6f3bf14badb0_19 : Rule := ⟨.formulate, "煤矸石、尾矿、废石、废渣等工业固体废物历史存量较大的区域，设区的市、县（市、区）人民政府", "存量消减计划"⟩
theorem rule_6f3bf14badb0_19 (e : Evidence) :
    review check_6f3bf14badb0_19 e = .missing ↔ gap check_6f3bf14badb0_19 e :=
  gap_iff check_6f3bf14badb0_19 e
example : tests check_6f3bf14badb0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十九条（节选）　需要申请办理取水许可证的建设项目取用地下水，应当编制水资源论证报告。
编制文件
-/
def check_5cbe3c1717c0_19 : Rule := ⟨.compile, "需要申请办理取水许可证的建设项目取用地下水，", "水资源论证报告"⟩
theorem rule_5cbe3c1717c0_19 (e : Evidence) :
    review check_5cbe3c1717c0_19 e = .missing ↔ gap check_5cbe3c1717c0_19 e :=
  gap_iff check_5cbe3c1717c0_19 e
example : tests check_5cbe3c1717c0_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十一条（节选）　地方法人金融机构、地方金融组织应当建立健全风险管理制度和内部责任追究制度，
建立与健全事项
-/
def check_7c3dff007c0a_41 : Rule := ⟨.both, "地方法人金融机构、地方金融组织", "风险管理制度和内部责任追究制度"⟩
theorem rule_7c3dff007c0a_41 (e : Evidence) :
    review check_7c3dff007c0a_41 e = .missing ↔ gap check_7c3dff007c0a_41 e :=
  gap_iff check_7c3dff007c0a_41 e
example : tests check_7c3dff007c0a_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十八条（节选）　地质灾害易发区的县（市、区）、乡（镇）人民政府应当建立健全基层群测群防组织，
建立与健全事项
-/
def check_370b732889c7_18 : Rule := ⟨.both, "地质灾害易发区的县（市、区）、乡（镇）人民政府", "基层群测群防组织"⟩
theorem rule_370b732889c7_18 (e : Evidence) :
    review check_370b732889c7_18 e = .missing ↔ gap check_370b732889c7_18 e :=
  gap_iff check_370b732889c7_18 e
example : tests check_370b732889c7_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十条（节选）　设区的市、县（市、区）人民政府应当将中水生产纳入城乡供水发展规划，
纳入或列入事项
-/
def check_d676c5667999_10 : Rule := ⟨.includeIn "城乡供水发展规划", "设区的市、县（市、区）人民政府", "中水生产"⟩
theorem rule_d676c5667999_10 (e : Evidence) :
    review check_d676c5667999_10 e = .missing ↔ gap check_d676c5667999_10 e :=
  gap_iff check_d676c5667999_10 e
example : tests check_d676c5667999_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十一条（节选）　城市公共空间之间、公共空间与周边区域之间应当建立便捷的交通系统，
建立或设立事项
-/
def check_36bb073df22f_11 : Rule := ⟨.establish, "城市公共空间之间、公共空间与周边区域之间", "便捷的交通系统"⟩
theorem rule_36bb073df22f_11 (e : Evidence) :
    review check_36bb073df22f_11 e = .missing ↔ gap check_36bb073df22f_11 e :=
  gap_iff check_36bb073df22f_11 e
example : tests check_36bb073df22f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十四条（节选）　省、设区的市大数据主管部门应当建立政务数据评价机制，
建立或设立事项
-/
def check_81c10b79a073_24 : Rule := ⟨.establish, "省、设区的市大数据主管部门", "政务数据评价机制"⟩
theorem rule_81c10b79a073_24 (e : Evidence) :
    review check_81c10b79a073_24 e = .missing ↔ gap check_81c10b79a073_24 e :=
  gap_iff check_81c10b79a073_24 e
example : tests check_81c10b79a073_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十条（节选）　南水北调中线工程、引汉济渭工程等水源涵养地区域内生产运行的尾矿库应当建立在线监测系统。
建立或设立事项
-/
def check_a97f9804cb12_30 : Rule := ⟨.establish, "南水北调中线工程、引汉济渭工程等水源涵养地区域内生产运行的尾矿库", "在线监测系统"⟩
theorem rule_a97f9804cb12_30 (e : Evidence) :
    review check_a97f9804cb12_30 e = .missing ↔ gap check_a97f9804cb12_30 e :=
  gap_iff check_a97f9804cb12_30 e
example : tests check_a97f9804cb12_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十二条（节选）　县级以上人民政府应当制定本行政区域生产安全事故应急救援预案；
制定文件
-/
def check_a97f9804cb12_52 : Rule := ⟨.formulate, "县级以上人民政府", "本行政区域生产安全事故应急救援预案"⟩
theorem rule_a97f9804cb12_52 (e : Evidence) :
    review check_a97f9804cb12_52 e = .missing ↔ gap check_a97f9804cb12_52 e :=
  gap_iff check_a97f9804cb12_52 e
example : tests check_a97f9804cb12_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第九条（节选）　省人民政府应当设立中小企业发展基金，
建立或设立事项
-/
def check_4bdb5d66fb2b_9 : Rule := ⟨.establish, "省人民政府", "中小企业发展基金"⟩
theorem rule_4bdb5d66fb2b_9 (e : Evidence) :
    review check_4bdb5d66fb2b_9 e = .missing ↔ gap check_4bdb5d66fb2b_9 e :=
  gap_iff check_4bdb5d66fb2b_9 e
example : tests check_4bdb5d66fb2b_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十七条（节选）　省人民政府应当建立中小企业政府性融资担保体系，
建立或设立事项
-/
def check_4bdb5d66fb2b_17 : Rule := ⟨.establish, "省人民政府", "中小企业政府性融资担保体系"⟩
theorem rule_4bdb5d66fb2b_17 (e : Evidence) :
    review check_4bdb5d66fb2b_17 e = .missing ↔ gap check_4bdb5d66fb2b_17 e :=
  gap_iff check_4bdb5d66fb2b_17 e
example : tests check_4bdb5d66fb2b_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二十一条（节选）　本省应当建立政府、金融机构、中小企业的常态化对接交流机制和金融服务快速响应机制；
建立或设立事项
-/
def check_4bdb5d66fb2b_21 : Rule := ⟨.establish, "本省", "政府、金融机构、中小企业的常态化对接交流机制和金融服务快速响应机制"⟩
theorem rule_4bdb5d66fb2b_21 (e : Evidence) :
    review check_4bdb5d66fb2b_21 e = .missing ↔ gap check_4bdb5d66fb2b_21 e :=
  gap_iff check_4bdb5d66fb2b_21 e
example : tests check_4bdb5d66fb2b_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十六条（节选）　县级以上人民政府应当建立和完善统一的中小企业投诉和维权服务平台，
建立与健全事项
-/
def check_4bdb5d66fb2b_56 : Rule := ⟨.both, "县级以上人民政府", "统一的中小企业投诉和维权服务平台"⟩
theorem rule_4bdb5d66fb2b_56 (e : Evidence) :
    review check_4bdb5d66fb2b_56 e = .missing ↔ gap check_4bdb5d66fb2b_56 e :=
  gap_iff check_4bdb5d66fb2b_56 e
example : tests check_4bdb5d66fb2b_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十五条（节选）　发包方应当将农村土地承包档案纳入村级档案管理。
纳入或列入事项
-/
def check_f9e96bf302b1_25 : Rule := ⟨.includeIn "村级档案管理", "发包方", "农村土地承包档案"⟩
theorem rule_f9e96bf302b1_25 (e : Evidence) :
    review check_f9e96bf302b1_25 e = .missing ↔ gap check_f9e96bf302b1_25 e :=
  gap_iff check_f9e96bf302b1_25 e
example : tests check_f9e96bf302b1_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第八条（节选）　农民专业合作社应当建立健全生产经营管理制度，
建立与健全事项
-/
def check_b9076149f48b_8 : Rule := ⟨.both, "农民专业合作社", "生产经营管理制度"⟩
theorem rule_b9076149f48b_8 (e : Evidence) :
    review check_b9076149f48b_8 e = .missing ↔ gap check_b9076149f48b_8 e :=
  gap_iff check_b9076149f48b_8 e
example : tests check_b9076149f48b_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十四条（节选）　县级以上人民法院、人民检察院和公安机关、民政等部门以及妇女联合会应当将预防和制止家庭暴力相关知识和技能纳入业务培训和统计工作，
纳入或列入事项
-/
def check_9820746e7b81_14 : Rule := ⟨.includeIn "业务培训和统计工作", "县级以上人民法院、人民检察院和公安机关、民政等部门以及妇女联合会", "预防和制止家庭暴力相关知识和技能"⟩
theorem rule_9820746e7b81_14 (e : Evidence) :
    review check_9820746e7b81_14 e = .missing ↔ gap check_9820746e7b81_14 e :=
  gap_iff check_9820746e7b81_14 e
example : tests check_9820746e7b81_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十九条（节选）　县级以上人民政府公安、民政、司法行政等相关部门和人民法院、人民检察院以及妇女联合会等组织应当建立健全反家庭暴力工作信息沟通共享机制，
建立与健全事项
-/
def check_9820746e7b81_29 : Rule := ⟨.both, "县级以上人民政府公安、民政、司法行政等相关部门和人民法院、人民检察院以及妇女联合会等组织", "反家庭暴力工作信息沟通共享机制"⟩
theorem rule_9820746e7b81_29 (e : Evidence) :
    review check_9820746e7b81_29 e = .missing ↔ gap check_9820746e7b81_29 e :=
  gap_iff check_9820746e7b81_29 e
example : tests check_9820746e7b81_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第八条（节选）　常务委员会应当编制年度监督工作计划，
编制文件
-/
def check_221747cf4789_8 : Rule := ⟨.compile, "常务委员会", "年度监督工作计划"⟩
theorem rule_221747cf4789_8 (e : Evidence) :
    review check_221747cf4789_8 e = .missing ↔ gap check_221747cf4789_8 e :=
  gap_iff check_221747cf4789_8 e
example : tests check_221747cf4789_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十二条（节选）　凡新建的居民住宅区，应当将增设的居民委员会的办公用房一并纳入基建计划。
纳入或列入事项
-/
def check_2d59d7ef1b29_22 : Rule := ⟨.includeIn "基建计划", "凡新建的居民住宅区，", "增设的居民委员会的办公用房一并"⟩
theorem rule_2d59d7ef1b29_22 (e : Evidence) :
    review check_2d59d7ef1b29_22 e = .missing ↔ gap check_2d59d7ef1b29_22 e :=
  gap_iff check_2d59d7ef1b29_22 e
example : tests check_2d59d7ef1b29_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十九条（节选）　地铁、公交、车站、机场、商场、体育场馆、文娱场所、旅游景点等公共场所，应当建立防范性骚扰工作机制，
建立或设立事项
-/
def check_14f4b20b85f3_19 : Rule := ⟨.establish, "地铁、公交、车站、机场、商场、体育场馆、文娱场所、旅游景点等公共场所，", "防范性骚扰工作机制"⟩
theorem rule_14f4b20b85f3_19 (e : Evidence) :
    review check_14f4b20b85f3_19 e = .missing ↔ gap check_14f4b20b85f3_19 e :=
  gap_iff check_14f4b20b85f3_19 e
example : tests check_14f4b20b85f3_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十条（节选）　县级以上人民政府与同级总工会应当建立联席会议制度，
建立或设立事项
-/
def check_1e5dcf0eaa52_20 : Rule := ⟨.establish, "县级以上人民政府与同级总工会", "联席会议制度"⟩
theorem rule_1e5dcf0eaa52_20 (e : Evidence) :
    review check_1e5dcf0eaa52_20 e = .missing ↔ gap check_1e5dcf0eaa52_20 e :=
  gap_iff check_1e5dcf0eaa52_20 e
example : tests check_1e5dcf0eaa52_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十二条（节选）　县级以上总工会应当建立健全工会法律服务工作机制，
建立与健全事项
-/
def check_1e5dcf0eaa52_32 : Rule := ⟨.both, "县级以上总工会", "工会法律服务工作机制"⟩
theorem rule_1e5dcf0eaa52_32 (e : Evidence) :
    review check_1e5dcf0eaa52_32 e = .missing ↔ gap check_1e5dcf0eaa52_32 e :=
  gap_iff check_1e5dcf0eaa52_32 e
example : tests check_1e5dcf0eaa52_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第十三条（节选）　学校、幼儿园和托育机构应当制定突发事件和意外伤害的预案，
制定文件
-/
def check_22c5cd8c48b6_13 : Rule := ⟨.formulate, "学校、幼儿园和托育机构", "突发事件和意外伤害的预案"⟩
theorem rule_22c5cd8c48b6_13 (e : Evidence) :
    review check_22c5cd8c48b6_13 e = .missing ↔ gap check_22c5cd8c48b6_13 e :=
  gap_iff check_22c5cd8c48b6_13 e
example : tests check_22c5cd8c48b6_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十一条（节选）　民政部门应当建立收养信息档案，
建立或设立事项
-/
def check_22c5cd8c48b6_51 : Rule := ⟨.establish, "民政部门", "收养信息档案"⟩
theorem rule_22c5cd8c48b6_51 (e : Evidence) :
    review check_22c5cd8c48b6_51 e = .missing ↔ gap check_22c5cd8c48b6_51 e :=
  gap_iff check_22c5cd8c48b6_51 e
example : tests check_22c5cd8c48b6_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十二条（节选）　县级以上人民政府应当建立困境、留守和流动未成年人关爱保护制度，
建立或设立事项
-/
def check_22c5cd8c48b6_62 : Rule := ⟨.establish, "县级以上人民政府", "困境、留守和流动未成年人关爱保护制度"⟩
theorem rule_22c5cd8c48b6_62 (e : Evidence) :
    review check_22c5cd8c48b6_62 e = .missing ↔ gap check_22c5cd8c48b6_62 e :=
  gap_iff check_22c5cd8c48b6_62 e
example : tests check_22c5cd8c48b6_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第二十六条（节选）　县级以上人民政府及发展改革、工业和信息化、科学技术等有关部门应当健全民营经济组织梯度培育体系，
健全或完善事项
-/
def check_5824505e4a11_26 : Rule := ⟨.improve, "县级以上人民政府及发展改革、工业和信息化、科学技术等有关部门", "民营经济组织梯度培育体系"⟩
theorem rule_5824505e4a11_26 (e : Evidence) :
    review check_5824505e4a11_26 e = .missing ↔ gap check_5824505e4a11_26 e :=
  gap_iff check_5824505e4a11_26 e
example : tests check_5824505e4a11_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三十七条（节选）　新建、改建、扩建建设项目，应当制定节约用水措施方案，
制定文件
-/
def check_c8ac1cd755d4_37 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节约用水措施方案"⟩
theorem rule_c8ac1cd755d4_37 (e : Evidence) :
    review check_c8ac1cd755d4_37 e = .missing ↔ gap check_c8ac1cd755d4_37 e :=
  gap_iff check_c8ac1cd755d4_37 e
example : tests check_c8ac1cd755d4_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十四条（节选）　公职人员培训机构应当将禁毒宣传教育列入相关教育培训计划。
纳入或列入事项
-/
def check_22c99d627fbe_14 : Rule := ⟨.includeIn "相关教育培训计划", "公职人员培训机构", "禁毒宣传教育"⟩
theorem rule_22c99d627fbe_14 (e : Evidence) :
    review check_22c99d627fbe_14 e = .missing ↔ gap check_22c99d627fbe_14 e :=
  gap_iff check_22c99d627fbe_14 e
example : tests check_22c99d627fbe_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十八条（节选）　铁路、公路、城市公共交通、船舶和航空器等运输企业及相关单位应当建立驾驶人员吸毒筛查制度，
建立或设立事项
-/
def check_22c99d627fbe_28 : Rule := ⟨.establish, "铁路、公路、城市公共交通、船舶和航空器等运输企业及相关单位", "驾驶人员吸毒筛查制度"⟩
theorem rule_22c99d627fbe_28 (e : Evidence) :
    review check_22c99d627fbe_28 e = .missing ↔ gap check_22c99d627fbe_28 e :=
  gap_iff check_22c99d627fbe_28 e
example : tests check_22c99d627fbe_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十三条（节选）　品种审定应当建立审定档案，
建立或设立事项
-/
def check_ca61f025824a_13 : Rule := ⟨.establish, "品种审定", "审定档案"⟩
theorem rule_ca61f025824a_13 (e : Evidence) :
    review check_ca61f025824a_13 e = .missing ↔ gap check_ca61f025824a_13 e :=
  gap_iff check_ca61f025824a_13 e
example : tests check_ca61f025824a_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十五条（节选）　种子企业应当建立品种试验档案，
建立或设立事项
-/
def check_ca61f025824a_15 : Rule := ⟨.establish, "种子企业", "品种试验档案"⟩
theorem rule_ca61f025824a_15 (e : Evidence) :
    review check_ca61f025824a_15 e = .missing ↔ gap check_ca61f025824a_15 e :=
  gap_iff check_ca61f025824a_15 e
example : tests check_ca61f025824a_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第八条（节选）　〔风险评估〕县级以上人民政府应当建立突发事件风险评估制度，
建立或设立事项
-/
def check_8aee92e0b832_8 : Rule := ⟨.establish, "〔风险评估〕县级以上人民政府", "突发事件风险评估制度"⟩
theorem rule_8aee92e0b832_8 (e : Evidence) :
    review check_8aee92e0b832_8 e = .missing ↔ gap check_8aee92e0b832_8 e :=
  gap_iff check_8aee92e0b832_8 e
example : tests check_8aee92e0b832_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第九条（节选）　〔经费保障〕县级以上人民政府应当将突发事件应对工作经费列入财政预算。
纳入或列入事项
-/
def check_8aee92e0b832_9 : Rule := ⟨.includeIn "财政预算", "〔经费保障〕县级以上人民政府", "突发事件应对工作经费"⟩
theorem rule_8aee92e0b832_9 (e : Evidence) :
    review check_8aee92e0b832_9 e = .missing ↔ gap check_8aee92e0b832_9 e :=
  gap_iff check_8aee92e0b832_9 e
example : tests check_8aee92e0b832_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十五条（节选）　〔应急培训〕县级以上人民政府建立健全突发事件应急管理培训制度，各级党校、行政学院应当将应急管理知识教育纳入到教学内容，
纳入或列入事项
-/
def check_8aee92e0b832_25 : Rule := ⟨.includeIn "到教学内容", "〔应急培训〕县级以上人民政府建立健全突发事件应急管理培训制度，各级党校、行政学院", "应急管理知识教育"⟩
theorem rule_8aee92e0b832_25 (e : Evidence) :
    review check_8aee92e0b832_25 e = .missing ↔ gap check_8aee92e0b832_25 e :=
  gap_iff check_8aee92e0b832_25 e
example : tests check_8aee92e0b832_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十三条（节选）　〔危险源、危险区域信息数据管理〕县级以上人民政府应当建立危险源、危险区域的信息数据库，
建立或设立事项
-/
def check_8aee92e0b832_33 : Rule := ⟨.establish, "〔危险源、危险区域信息数据管理〕县级以上人民政府", "危险源、危险区域的信息数据库"⟩
theorem rule_8aee92e0b832_33 (e : Evidence) :
    review check_8aee92e0b832_33 e = .missing ↔ gap check_8aee92e0b832_33 e :=
  gap_iff check_8aee92e0b832_33 e
example : tests check_8aee92e0b832_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十六条（节选）　〔突发事件信息系统〕县级以上人民政府应当建立统一的突发事件信息系统，
建立或设立事项
-/
def check_8aee92e0b832_36 : Rule := ⟨.establish, "〔突发事件信息系统〕县级以上人民政府", "统一的突发事件信息系统"⟩
theorem rule_8aee92e0b832_36 (e : Evidence) :
    review check_8aee92e0b832_36 e = .missing ↔ gap check_8aee92e0b832_36 e :=
  gap_iff check_8aee92e0b832_36 e
example : tests check_8aee92e0b832_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第八条（节选）　本省应当健全适应经济社会发展水平的耕地保护激励机制，
健全或完善事项
-/
def check_835ba899f1a9_8 : Rule := ⟨.improve, "本省", "适应经济社会发展水平的耕地保护激励机制"⟩
theorem rule_835ba899f1a9_8 (e : Evidence) :
    review check_835ba899f1a9_8 e = .missing ↔ gap check_835ba899f1a9_8 e :=
  gap_iff check_835ba899f1a9_8 e
example : tests check_835ba899f1a9_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第二十五条（节选）　县级以上人民政府应当建立政府粮食储备补贴标准增长机制，
建立或设立事项
-/
def check_835ba899f1a9_25 : Rule := ⟨.establish, "县级以上人民政府", "政府粮食储备补贴标准增长机制"⟩
theorem rule_835ba899f1a9_25 (e : Evidence) :
    review check_835ba899f1a9_25 e = .missing ↔ gap check_835ba899f1a9_25 e :=
  gap_iff check_835ba899f1a9_25 e
example : tests check_835ba899f1a9_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第二十二条（节选）　县级以上红十字会应当建立红十字人道救助体系，
建立或设立事项
-/
def check_16098ed68b90_22 : Rule := ⟨.establish, "县级以上红十字会", "红十字人道救助体系"⟩
theorem rule_16098ed68b90_22 (e : Evidence) :
    review check_16098ed68b90_22 e = .missing ↔ gap check_16098ed68b90_22 e :=
  gap_iff check_16098ed68b90_22 e
example : tests check_16098ed68b90_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十三条（节选）　县级以上红十字会应当建立财务管理、内部控制和监督检查等制度，
建立或设立事项
-/
def check_16098ed68b90_43 : Rule := ⟨.establish, "县级以上红十字会", "财务管理、内部控制和监督检查等制度"⟩
theorem rule_16098ed68b90_43 (e : Evidence) :
    review check_16098ed68b90_43 e = .missing ↔ gap check_16098ed68b90_43 e :=
  gap_iff check_16098ed68b90_43 e
example : tests check_16098ed68b90_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十五条（节选）　县级以上红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_16098ed68b90_45 : Rule := ⟨.both, "县级以上红十字会", "信息公开制度"⟩
theorem rule_16098ed68b90_45 (e : Evidence) :
    review check_16098ed68b90_45 e = .missing ↔ gap check_16098ed68b90_45 e :=
  gap_iff check_16098ed68b90_45 e
example : tests check_16098ed68b90_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第十八条（节选）　县级以上人民政府应当建立产业规划和技能人才需求发布机制，
建立或设立事项
-/
def check_732fcf0854bd_18 : Rule := ⟨.establish, "县级以上人民政府", "产业规划和技能人才需求发布机制"⟩
theorem rule_732fcf0854bd_18 (e : Evidence) :
    review check_732fcf0854bd_18 e = .missing ↔ gap check_732fcf0854bd_18 e :=
  gap_iff check_732fcf0854bd_18 e
example : tests check_732fcf0854bd_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十九条（节选）　职业学校、职业培训机构应当建立健全安全制度和应急机制，
建立与健全事项
-/
def check_732fcf0854bd_39 : Rule := ⟨.both, "职业学校、职业培训机构", "安全制度和应急机制"⟩
theorem rule_732fcf0854bd_39 (e : Evidence) :
    review check_732fcf0854bd_39 e = .missing ↔ gap check_732fcf0854bd_39 e :=
  gap_iff check_732fcf0854bd_39 e
example : tests check_732fcf0854bd_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四十四条（节选）　县级以上人民政府应当将职业教育经费列入本级财政预算，
纳入或列入事项
-/
def check_732fcf0854bd_44 : Rule := ⟨.includeIn "本级财政预算", "县级以上人民政府", "职业教育经费"⟩
theorem rule_732fcf0854bd_44 (e : Evidence) :
    review check_732fcf0854bd_44 e = .missing ↔ gap check_732fcf0854bd_44 e :=
  gap_iff check_732fcf0854bd_44 e
example : tests check_732fcf0854bd_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十条（节选）　本省应当建立防范、打击破坏野生动物资源违法犯罪部门联席会议制度。
建立或设立事项
-/
def check_0c9f6a7a60d7_30 : Rule := ⟨.establish, "本省", "防范、打击破坏野生动物资源违法犯罪部门联席会议制度"⟩
theorem rule_0c9f6a7a60d7_30 (e : Evidence) :
    review check_0c9f6a7a60d7_30 e = .missing ↔ gap check_0c9f6a7a60d7_30 e :=
  gap_iff check_0c9f6a7a60d7_30 e
example : tests check_0c9f6a7a60d7_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第四条（节选）　沙化土地所在地区的县级以上人民政府，应当将防沙治沙纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b330a62c6896_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "沙化土地所在地区的县级以上人民政府，", "防沙治沙"⟩
theorem rule_b330a62c6896_4 (e : Evidence) :
    review check_b330a62c6896_4 e = .missing ↔ gap check_b330a62c6896_4 e :=
  gap_iff check_b330a62c6896_4 e
example : tests check_b330a62c6896_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府和有防汛抗洪任务的乡（镇）人民政府都应当设立防汛指挥机构，
建立或设立事项
-/
def check_0fe6b905fee2_22 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府和有防汛抗洪任务的乡（镇）人民政府都", "防汛指挥机构"⟩
theorem rule_0fe6b905fee2_22 (e : Evidence) :
    review check_0fe6b905fee2_22 e = .missing ↔ gap check_0fe6b905fee2_22 e :=
  gap_iff check_0fe6b905fee2_22 e
example : tests check_0fe6b905fee2_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第四条（节选）　省、设区的市、县（市、区）应当建立健全预防未成年人犯罪工作推进机制，
建立与健全事项
-/
def check_77f92a76a749_4 : Rule := ⟨.both, "省、设区的市、县（市、区）", "预防未成年人犯罪工作推进机制"⟩
theorem rule_77f92a76a749_4 (e : Evidence) :
    review check_77f92a76a749_4 e = .missing ↔ gap check_77f92a76a749_4 e :=
  gap_iff check_77f92a76a749_4 e
example : tests check_77f92a76a749_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十二条（节选）　教育部门应当将预防犯罪教育的工作效果纳入学校年度考核内容。
纳入或列入事项
-/
def check_77f92a76a749_12 : Rule := ⟨.includeIn "学校年度考核内容", "教育部门", "预防犯罪教育的工作效果"⟩
theorem rule_77f92a76a749_12 (e : Evidence) :
    review check_77f92a76a749_12 e = .missing ↔ gap check_77f92a76a749_12 e :=
  gap_iff check_77f92a76a749_12 e
example : tests check_77f92a76a749_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第四条（节选）　相邻设区的市、县（市、区）人民政府应当建立封山禁牧工作协调机制，
建立或设立事项
-/
def check_75cde207c4a6_4 : Rule := ⟨.establish, "相邻设区的市、县（市、区）人民政府", "封山禁牧工作协调机制"⟩
theorem rule_75cde207c4a6_4 (e : Evidence) :
    review check_75cde207c4a6_4 e = .missing ↔ gap check_75cde207c4a6_4 e :=
  gap_iff check_75cde207c4a6_4 e
example : tests check_75cde207c4a6_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第七条（节选）　县级以上人力资源社会保障部门、总工会与企业联合会、工商业联合会等企业代表组织，应当建立健全协调劳动关系三方机制，
建立与健全事项
-/
def check_30978083a6d0_7 : Rule := ⟨.both, "县级以上人力资源社会保障部门、总工会与企业联合会、工商业联合会等企业代表组织，", "协调劳动关系三方机制"⟩
theorem rule_30978083a6d0_7 (e : Evidence) :
    review check_30978083a6d0_7 e = .missing ↔ gap check_30978083a6d0_7 e :=
  gap_iff check_30978083a6d0_7 e
example : tests check_30978083a6d0_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十七条（节选）　工会应当建立健全劳动法律监督投诉举报制度，
建立与健全事项
-/
def check_30978083a6d0_17 : Rule := ⟨.both, "工会", "劳动法律监督投诉举报制度"⟩
theorem rule_30978083a6d0_17 (e : Evidence) :
    review check_30978083a6d0_17 e = .missing ↔ gap check_30978083a6d0_17 e :=
  gap_iff check_30978083a6d0_17 e
example : tests check_30978083a6d0_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十三条（节选）　延安市、县（市、区）人民政府应当将延安革命旧址的利用纳入区域旅游发展规划，
纳入或列入事项
-/
def check_d3a5f625d69f_33 : Rule := ⟨.includeIn "区域旅游发展规划", "延安市、县（市、区）人民政府", "延安革命旧址的利用"⟩
theorem rule_d3a5f625d69f_33 (e : Evidence) :
    review check_d3a5f625d69f_33 e = .missing ↔ gap check_d3a5f625d69f_33 e :=
  gap_iff check_d3a5f625d69f_33 e
example : tests check_d3a5f625d69f_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六条（节选）　建设、勘察、设计、施工、工程监理、施工图审查、工程质量检测等与建设工程质量和安全生产有关的单位，应当建立健全建设工程质量和安全生产管理制度，
建立与健全事项
-/
def check_942a65b11222_6 : Rule := ⟨.both, "建设、勘察、设计、施工、工程监理、施工图审查、工程质量检测等与建设工程质量和安全生产有关的单位，", "建设工程质量和安全生产管理制度"⟩
theorem rule_942a65b11222_6 (e : Evidence) :
    review check_942a65b11222_6 e = .missing ↔ gap check_942a65b11222_6 e :=
  gap_iff check_942a65b11222_6 e
example : tests check_942a65b11222_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十二条（节选）　安装、拆卸建筑起重机械和整体提升脚手架、模板等自升式架设设施，应当编制拆装方案、制定安全施工措施，
编制文件
-/
def check_942a65b11222_42 : Rule := ⟨.compile, "安装、拆卸建筑起重机械和整体提升脚手架、模板等自升式架设设施，", "拆装方案、制定安全施工措施"⟩
theorem rule_942a65b11222_42 (e : Evidence) :
    review check_942a65b11222_42 e = .missing ↔ gap check_942a65b11222_42 e :=
  gap_iff check_942a65b11222_42 e
example : tests check_942a65b11222_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十九条（节选）　工程质量检测单位应当建立健全检测管理控制程序和检测业务信息化系统，
建立与健全事项
-/
def check_942a65b11222_49 : Rule := ⟨.both, "工程质量检测单位", "检测管理控制程序和检测业务信息化系统"⟩
theorem rule_942a65b11222_49 (e : Evidence) :
    review check_942a65b11222_49 e = .missing ↔ gap check_942a65b11222_49 e :=
  gap_iff check_942a65b11222_49 e
example : tests check_942a65b11222_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十条（节选）　工程质量检测单位应当建立档案管理制度，
建立或设立事项
-/
def check_942a65b11222_50 : Rule := ⟨.establish, "工程质量检测单位", "档案管理制度"⟩
theorem rule_942a65b11222_50 (e : Evidence) :
    review check_942a65b11222_50 e = .missing ↔ gap check_942a65b11222_50 e :=
  gap_iff check_942a65b11222_50 e
example : tests check_942a65b11222_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十六条（节选）　县级以上司法行政部门、各级律师协会应当建立维护律师执业权利快速处置、联动处理机制，
建立或设立事项
-/
def check_90dd1051502b_46 : Rule := ⟨.establish, "县级以上司法行政部门、各级律师协会", "维护律师执业权利快速处置、联动处理机制"⟩
theorem rule_90dd1051502b_46 (e : Evidence) :
    review check_90dd1051502b_46 e = .missing ↔ gap check_90dd1051502b_46 e :=
  gap_iff check_90dd1051502b_46 e
example : tests check_90dd1051502b_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第二十九条（节选）　农民专业合作社应当建立健全生产经营管理制度和果品质量安全管理制度，
建立与健全事项
-/
def check_b0d0a0fc89a5_29 : Rule := ⟨.both, "农民专业合作社", "生产经营管理制度和果品质量安全管理制度"⟩
theorem rule_b0d0a0fc89a5_29 (e : Evidence) :
    review check_b0d0a0fc89a5_29 e = .missing ↔ gap check_b0d0a0fc89a5_29 e :=
  gap_iff check_b0d0a0fc89a5_29 e
example : tests check_b0d0a0fc89a5_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十五条（节选）　县级以上人民政府及其果业、商务等有关行政主管部门，应当建立果业信息发布制度，
建立或设立事项
-/
def check_b0d0a0fc89a5_45 : Rule := ⟨.establish, "县级以上人民政府及其果业、商务等有关行政主管部门，", "果业信息发布制度"⟩
theorem rule_b0d0a0fc89a5_45 (e : Evidence) :
    review check_b0d0a0fc89a5_45 e = .missing ↔ gap check_b0d0a0fc89a5_45 e :=
  gap_iff check_b0d0a0fc89a5_45 e
example : tests check_b0d0a0fc89a5_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十九条（节选）　县（市、区）、乡（镇）人民政府应当建立健全民生实事项目实施情况评估制度和财政资金监督管理制度，
建立与健全事项
-/
def check_5eb254539494_19 : Rule := ⟨.both, "县（市、区）、乡（镇）人民政府", "民生实事项目实施情况评估制度和财政资金监督管理制度"⟩
theorem rule_5eb254539494_19 (e : Evidence) :
    review check_5eb254539494_19 e = .missing ↔ gap check_5eb254539494_19 e :=
  gap_iff check_5eb254539494_19 e
example : tests check_5eb254539494_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第二十条（节选）　县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团应当将民生实事项目实施情况列入年度监督工作计划，
纳入或列入事项
-/
def check_5eb254539494_20 : Rule := ⟨.includeIn "年度监督工作计划", "县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团", "民生实事项目实施情况"⟩
theorem rule_5eb254539494_20 (e : Evidence) :
    review check_5eb254539494_20 e = .missing ↔ gap check_5eb254539494_20 e :=
  gap_iff check_5eb254539494_20 e
example : tests check_5eb254539494_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第六条（节选）　学校应当将气象灾害防御知识纳入有关课程和课外教育内容，
纳入或列入事项
-/
def check_12e4d23439a2_6 : Rule := ⟨.includeIn "有关课程和课外教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_12e4d23439a2_6 (e : Evidence) :
    review check_12e4d23439a2_6 e = .missing ↔ gap check_12e4d23439a2_6 e :=
  gap_iff check_12e4d23439a2_6 e
example : tests check_12e4d23439a2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第四条（节选）　各级人民政府应当将水工程的建设列入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_7b5cea3799a4_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "各级人民政府", "水工程的建设"⟩
theorem rule_7b5cea3799a4_4 (e : Evidence) :
    review check_7b5cea3799a4_4 e = .missing ↔ gap check_7b5cea3799a4_4 e :=
  gap_iff check_7b5cea3799a4_4 e
example : tests check_7b5cea3799a4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第五条（节选）　省人民政府和汉江、丹江流域设区的市、县（市、区）人民政府应当将汉江、丹江流域水污染防治工作和城乡生活污水处理设施、生活垃圾处理设施建设纳入国民经济与社会发展规划和年度计划，
纳入或列入事项
-/
def check_57107dad1d56_5 : Rule := ⟨.includeIn "国民经济与社会发展规划和年度计划", "省人民政府和汉江、丹江流域设区的市、县（市、区）人民政府", "汉江、丹江流域水污染防治工作和城乡生活污水处理设施、生活垃圾处理设施建设"⟩
theorem rule_57107dad1d56_5 (e : Evidence) :
    review check_57107dad1d56_5 e = .missing ↔ gap check_57107dad1d56_5 e :=
  gap_iff check_57107dad1d56_5 e
example : tests check_57107dad1d56_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十条（节选）　认为确有必要开展清淤疏浚的，应当编制清淤疏浚方案，
编制文件
-/
def check_5ad3c0fecc48_20 : Rule := ⟨.compile, "认为确有必要开展清淤疏浚的，", "清淤疏浚方案"⟩
theorem rule_5ad3c0fecc48_20 (e : Evidence) :
    review check_5ad3c0fecc48_20 e = .missing ↔ gap check_5ad3c0fecc48_20 e :=
  gap_iff check_5ad3c0fecc48_20 e
example : tests check_5ad3c0fecc48_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将法制宣传教育列入工作计划，
纳入或列入事项
-/
def check_c5a4f7aee71e_11 : Rule := ⟨.includeIn "工作计划", "国家机关、社会团体、企业事业单位和其他组织", "法制宣传教育"⟩
theorem rule_c5a4f7aee71e_11 (e : Evidence) :
    review check_c5a4f7aee71e_11 e = .missing ↔ gap check_c5a4f7aee71e_11 e :=
  gap_iff check_c5a4f7aee71e_11 e
example : tests check_c5a4f7aee71e_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十二条（节选）　文化、新闻、出版、广播、电影、电视等部门应当将法制宣传列入文化事业工作计划，
纳入或列入事项
-/
def check_c5a4f7aee71e_12 : Rule := ⟨.includeIn "文化事业工作计划", "文化、新闻、出版、广播、电影、电视等部门", "法制宣传"⟩
theorem rule_c5a4f7aee71e_12 (e : Evidence) :
    review check_c5a4f7aee71e_12 e = .missing ↔ gap check_c5a4f7aee71e_12 e :=
  gap_iff check_c5a4f7aee71e_12 e
example : tests check_c5a4f7aee71e_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二十条（节选）　法制宣传教育应当建立考试、考核制度。
建立或设立事项
-/
def check_c5a4f7aee71e_20 : Rule := ⟨.establish, "法制宣传教育", "考试、考核制度"⟩
theorem rule_c5a4f7aee71e_20 (e : Evidence) :
    review check_c5a4f7aee71e_20 e = .missing ↔ gap check_c5a4f7aee71e_20 e :=
  gap_iff check_c5a4f7aee71e_20 e
example : tests check_c5a4f7aee71e_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第六条（节选）　人民法院、人民检察院、公安机关应当建立健全沟通协调机制，
建立与健全事项
-/
def check_2567c2f6331b_6 : Rule := ⟨.both, "人民法院、人民检察院、公安机关", "沟通协调机制"⟩
theorem rule_2567c2f6331b_6 (e : Evidence) :
    review check_2567c2f6331b_6 e = .missing ↔ gap check_2567c2f6331b_6 e :=
  gap_iff check_2567c2f6331b_6 e
example : tests check_2567c2f6331b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第四十一条（节选）　律师协会应当将律师事务所、律师履行法律援助义务的情况纳入年度考核内容，
纳入或列入事项
-/
def check_2567c2f6331b_41 : Rule := ⟨.includeIn "年度考核内容", "律师协会", "律师事务所、律师履行法律援助义务的情况"⟩
theorem rule_2567c2f6331b_41 (e : Evidence) :
    review check_2567c2f6331b_41 e = .missing ↔ gap check_2567c2f6331b_41 e :=
  gap_iff check_2567c2f6331b_41 e
example : tests check_2567c2f6331b_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十一条（节选）　涉及国家秘密测绘成果的单位，应当建立保密管理制度，
建立或设立事项
-/
def check_089c427b2d2f_31 : Rule := ⟨.establish, "涉及国家秘密测绘成果的单位，", "保密管理制度"⟩
theorem rule_089c427b2d2f_31 (e : Evidence) :
    review check_089c427b2d2f_31 e = .missing ↔ gap check_089c427b2d2f_31 e :=
  gap_iff check_089c427b2d2f_31 e
example : tests check_089c427b2d2f_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第十九条（节选）　价格认定机构应当建立健全集体讨论制度，
建立与健全事项
-/
def check_9667a1721f6c_19 : Rule := ⟨.both, "价格认定机构", "集体讨论制度"⟩
theorem rule_9667a1721f6c_19 (e : Evidence) :
    review check_9667a1721f6c_19 e = .missing ↔ gap check_9667a1721f6c_19 e :=
  gap_iff check_9667a1721f6c_19 e
example : tests check_9667a1721f6c_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第六条（节选）　省人民政府应当将清真食品监督管理工作经费纳入财政预算；
纳入或列入事项
-/
def check_20aa1fb37fbd_6 : Rule := ⟨.includeIn "财政预算", "省人民政府", "清真食品监督管理工作经费"⟩
theorem rule_20aa1fb37fbd_6 (e : Evidence) :
    review check_20aa1fb37fbd_6 e = .missing ↔ gap check_20aa1fb37fbd_6 e :=
  gap_iff check_20aa1fb37fbd_6 e
example : tests check_20aa1fb37fbd_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十九条（节选）　县级以上人民政府应当建立湿地保护协作、信息通报和数据共享机制，
建立或设立事项
-/
def check_ec8e9484c4d5_49 : Rule := ⟨.establish, "县级以上人民政府", "湿地保护协作、信息通报和数据共享机制"⟩
theorem rule_ec8e9484c4d5_49 (e : Evidence) :
    review check_ec8e9484c4d5_49 e = .missing ↔ gap check_ec8e9484c4d5_49 e :=
  gap_iff check_ec8e9484c4d5_49 e
example : tests check_ec8e9484c4d5_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第八条（节选）　煤炭、石油、天然气开发单位应当建立健全企业生态环境保护责任制，
建立与健全事项
-/
def check_92a292533651_8 : Rule := ⟨.both, "煤炭、石油、天然气开发单位", "企业生态环境保护责任制"⟩
theorem rule_92a292533651_8 (e : Evidence) :
    review check_92a292533651_8 e = .missing ↔ gap check_92a292533651_8 e :=
  gap_iff check_92a292533651_8 e
example : tests check_92a292533651_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十二条（节选）　物业服务行业协会应当建立健全行业信用承诺制度，
建立与健全事项
-/
def check_8fbd45f5ed53_12 : Rule := ⟨.both, "物业服务行业协会", "行业信用承诺制度"⟩
theorem rule_8fbd45f5ed53_12 (e : Evidence) :
    review check_8fbd45f5ed53_12 e = .missing ↔ gap check_8fbd45f5ed53_12 e :=
  gap_iff check_8fbd45f5ed53_12 e
example : tests check_8fbd45f5ed53_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第十七条（节选）　现代农业园区应当建立农产品质量安全的检验检测体系和可追溯体系。
建立或设立事项
-/
def check_959e08de7261_17 : Rule := ⟨.establish, "现代农业园区", "农产品质量安全的检验检测体系和可追溯体系"⟩
theorem rule_959e08de7261_17 (e : Evidence) :
    review check_959e08de7261_17 e = .missing ↔ gap check_959e08de7261_17 e :=
  gap_iff check_959e08de7261_17 e
example : tests check_959e08de7261_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十八条（节选）　县级以上人民政府及其农业农村等有关行政主管部门，应当建立现代农业园区信息服务平台，
建立或设立事项
-/
def check_959e08de7261_28 : Rule := ⟨.establish, "县级以上人民政府及其农业农村等有关行政主管部门，", "现代农业园区信息服务平台"⟩
theorem rule_959e08de7261_28 (e : Evidence) :
    review check_959e08de7261_28 e = .missing ↔ gap check_959e08de7261_28 e :=
  gap_iff check_959e08de7261_28 e
example : tests check_959e08de7261_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府及其有关部门应当完善再生资源回收利用体系，
健全或完善事项
-/
def check_8c4495325ef9_36 : Rule := ⟨.improve, "设区的市、县（市、区）人民政府及其有关部门", "再生资源回收利用体系"⟩
theorem rule_8c4495325ef9_36 (e : Evidence) :
    review check_8c4495325ef9_36 e = .missing ↔ gap check_8c4495325ef9_36 e :=
  gap_iff check_8c4495325ef9_36 e
example : tests check_8c4495325ef9_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第四十五条（节选）　设区的市、县（市、区）人民政府应当建立生活垃圾收集、运输、处理应急机制。
建立或设立事项
-/
def check_8c4495325ef9_45 : Rule := ⟨.establish, "设区的市、县（市、区）人民政府", "生活垃圾收集、运输、处理应急机制"⟩
theorem rule_8c4495325ef9_45 (e : Evidence) :
    review check_8c4495325ef9_45 e = .missing ↔ gap check_8c4495325ef9_45 e :=
  gap_iff check_8c4495325ef9_45 e
example : tests check_8c4495325ef9_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十一条（节选）　畜禽定点屠宰厂（场）应当建立畜禽产品可追溯制度，
建立或设立事项
-/
def check_68a00af2e0b4_31 : Rule := ⟨.establish, "畜禽定点屠宰厂（场）", "畜禽产品可追溯制度"⟩
theorem rule_68a00af2e0b4_31 (e : Evidence) :
    review check_68a00af2e0b4_31 e = .missing ↔ gap check_68a00af2e0b4_31 e :=
  gap_iff check_68a00af2e0b4_31 e
example : tests check_68a00af2e0b4_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十四条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当建立健全知识产权人才队伍建设长效机制，
建立与健全事项
-/
def check_4c67cd539f8b_24 : Rule := ⟨.both, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "知识产权人才队伍建设长效机制"⟩
theorem rule_4c67cd539f8b_24 (e : Evidence) :
    review check_4c67cd539f8b_24 e = .missing ↔ gap check_4c67cd539f8b_24 e :=
  gap_iff check_4c67cd539f8b_24 e
example : tests check_4c67cd539f8b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十一条（节选）　文字、视听、音乐、美术等作品的网络服务提供者应当建立健全互联网著作权保护机制，
建立与健全事项
-/
def check_4c67cd539f8b_41 : Rule := ⟨.both, "文字、视听、音乐、美术等作品的网络服务提供者", "互联网著作权保护机制"⟩
theorem rule_4c67cd539f8b_41 (e : Evidence) :
    review check_4c67cd539f8b_41 e = .missing ↔ gap check_4c67cd539f8b_41 e :=
  gap_iff check_4c67cd539f8b_41 e
example : tests check_4c67cd539f8b_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第九条（节选）　榆林市、神木市人民政府应当将石峁遗址保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e26d9d33de57_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "榆林市、神木市人民政府", "石峁遗址保护工作"⟩
theorem rule_e26d9d33de57_9 (e : Evidence) :
    review check_e26d9d33de57_9 e = .missing ↔ gap check_e26d9d33de57_9 e :=
  gap_iff check_e26d9d33de57_9 e
example : tests check_e26d9d33de57_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十四条（节选）　县级以上有关部门应当建立健全行业信用管理制度和行业信用记录，
建立与健全事项
-/
def check_4f2315f8572f_14 : Rule := ⟨.both, "县级以上有关部门", "行业信用管理制度和行业信用记录"⟩
theorem rule_4f2315f8572f_14 (e : Evidence) :
    review check_4f2315f8572f_14 e = .missing ↔ gap check_4f2315f8572f_14 e :=
  gap_iff check_4f2315f8572f_14 e
example : tests check_4f2315f8572f_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十二条（节选）　国家机关、企业事业单位应当建立科普教育制度，
建立或设立事项
-/
def check_e3264b2340ff_22 : Rule := ⟨.establish, "国家机关、企业事业单位", "科普教育制度"⟩
theorem rule_e3264b2340ff_22 (e : Evidence) :
    review check_e3264b2340ff_22 e = .missing ↔ gap check_e3264b2340ff_22 e :=
  gap_iff check_e3264b2340ff_22 e
example : tests check_e3264b2340ff_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第十七条（节选）　县级以上人力资源和社会保障行政部门及职业介绍服务机构，在组织劳务输出时，应当将艾滋病防治知识纳入有关培训教育内容，
纳入或列入事项
-/
def check_cd25b39cb4e5_17 : Rule := ⟨.includeIn "有关培训教育内容", "县级以上人力资源和社会保障行政部门及职业介绍服务机构，在组织劳务输出时，", "艾滋病防治知识"⟩
theorem rule_cd25b39cb4e5_17 (e : Evidence) :
    review check_cd25b39cb4e5_17 e = .missing ↔ gap check_cd25b39cb4e5_17 e :=
  gap_iff check_cd25b39cb4e5_17 e
example : tests check_cd25b39cb4e5_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三十条（节选）　承担健康体检的医疗卫生机构应当将艾滋病检测纳入公共场所服务人员健康检查的项目。
纳入或列入事项
-/
def check_cd25b39cb4e5_30 : Rule := ⟨.includeIn "公共场所服务人员健康检查的项目", "承担健康体检的医疗卫生机构", "艾滋病检测"⟩
theorem rule_cd25b39cb4e5_30 (e : Evidence) :
    review check_cd25b39cb4e5_30 e = .missing ↔ gap check_cd25b39cb4e5_30 e :=
  gap_iff check_cd25b39cb4e5_30 e
example : tests check_cd25b39cb4e5_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第三十五条（节选）　县级以上水利、发展改革、教育、工业和信息化、住房和城乡建设、农业农村等主管部门，应当建立节水信息共享机制。
建立或设立事项
-/
def check_d0ebfe740a93_35 : Rule := ⟨.establish, "县级以上水利、发展改革、教育、工业和信息化、住房和城乡建设、农业农村等主管部门，", "节水信息共享机制"⟩
theorem rule_d0ebfe740a93_35 (e : Evidence) :
    review check_d0ebfe740a93_35 e = .missing ↔ gap check_d0ebfe740a93_35 e :=
  gap_iff check_d0ebfe740a93_35 e
example : tests check_d0ebfe740a93_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第三十三条（节选）　学校、医院、商场、旅游景区等人员密集场所，应当建立地震预警信息接收和播发技术系统以及应急处置机制，
建立或设立事项
-/
def check_0e4ea36d8450_33 : Rule := ⟨.establish, "学校、医院、商场、旅游景区等人员密集场所，", "地震预警信息接收和播发技术系统以及应急处置机制"⟩
theorem rule_0e4ea36d8450_33 (e : Evidence) :
    review check_0e4ea36d8450_33 e = .missing ↔ gap check_0e4ea36d8450_33 e :=
  gap_iff check_0e4ea36d8450_33 e
example : tests check_0e4ea36d8450_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十八条（节选）　地震重点监视防御区的县级以上人民政府应当建立地震应急救援物资、应急处置装备和生活必需品的储备制度，
建立或设立事项
-/
def check_0e4ea36d8450_48 : Rule := ⟨.establish, "地震重点监视防御区的县级以上人民政府", "地震应急救援物资、应急处置装备和生活必需品的储备制度"⟩
theorem rule_0e4ea36d8450_48 (e : Evidence) :
    review check_0e4ea36d8450_48 e = .missing ↔ gap check_0e4ea36d8450_48 e :=
  gap_iff check_0e4ea36d8450_48 e
example : tests check_0e4ea36d8450_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三十一条（节选）　县级以上文化主管部门对濒临消失的非物质文化遗产代表性项目应当制定抢救性保护方案，
制定文件
-/
def check_cd97ca87bbe7_31 : Rule := ⟨.formulate, "县级以上文化主管部门对濒临消失的非物质文化遗产代表性项目", "抢救性保护方案"⟩
theorem rule_cd97ca87bbe7_31 (e : Evidence) :
    review check_cd97ca87bbe7_31 e = .missing ↔ gap check_cd97ca87bbe7_31 e :=
  gap_iff check_cd97ca87bbe7_31 e
example : tests check_cd97ca87bbe7_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第二十七条（节选）　县级以上人民代表大会批准的预算在执行中，依法需要调整的，本级人民政府应当编制预算调整方案，
编制文件
-/
def check_6fa6cdae210a_27 : Rule := ⟨.compile, "县级以上人民代表大会批准的预算在执行中，依法需要调整的，本级人民政府", "预算调整方案"⟩
theorem rule_6fa6cdae210a_27 (e : Evidence) :
    review check_6fa6cdae210a_27 e = .missing ↔ gap check_6fa6cdae210a_27 e :=
  gap_iff check_6fa6cdae210a_27 e
example : tests check_6fa6cdae210a_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第四十条（节选）　县（市、区）市场监督管理部门应当建立食品小作坊、小餐饮和食品摊贩生产经营者食品安全信用档案，
建立或设立事项
-/
def check_24bcf4fbd2f5_40 : Rule := ⟨.establish, "县（市、区）市场监督管理部门", "食品小作坊、小餐饮和食品摊贩生产经营者食品安全信用档案"⟩
theorem rule_24bcf4fbd2f5_40 (e : Evidence) :
    review check_24bcf4fbd2f5_40 e = .missing ↔ gap check_24bcf4fbd2f5_40 e :=
  gap_iff check_24bcf4fbd2f5_40 e
example : tests check_24bcf4fbd2f5_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四条（节选）　县级以上人民政府应当将饮用水水源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0d6822fc71dd_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "饮用水水源保护工作"⟩
theorem rule_0d6822fc71dd_4 (e : Evidence) :
    review check_0d6822fc71dd_4 e = .missing ↔ gap check_0d6822fc71dd_4 e :=
  gap_iff check_0d6822fc71dd_4 e
example : tests check_0d6822fc71dd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第八条（节选）　省、延安市、黄陵县人民政府应当将黄帝陵保护、管理和文化传承利用经费纳入财政预算。
纳入或列入事项
-/
def check_8a1329c7f4f4_8 : Rule := ⟨.includeIn "财政预算", "省、延安市、黄陵县人民政府", "黄帝陵保护、管理和文化传承利用经费"⟩
theorem rule_8a1329c7f4f4_8 (e : Evidence) :
    review check_8a1329c7f4f4_8 e = .missing ↔ gap check_8a1329c7f4f4_8 e :=
  gap_iff check_8a1329c7f4f4_8 e
example : tests check_8a1329c7f4f4_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
