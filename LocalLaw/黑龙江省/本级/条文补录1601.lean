import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十二条（节选）　自贸试验区应当完善外商投资服务体系，
健全或完善事项
-/
def check_113d7b3ae463_22 : Rule := ⟨.improve, "自贸试验区", "外商投资服务体系"⟩
theorem rule_113d7b3ae463_22 (e : Evidence) :
    review check_113d7b3ae463_22 e = .missing ↔ gap check_113d7b3ae463_22 e :=
  gap_iff check_113d7b3ae463_22 e
example : tests check_113d7b3ae463_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十三条（节选）　自贸试验区应当建立企业境外投资安全风险预警和应急保障机制，
建立或设立事项
-/
def check_113d7b3ae463_23 : Rule := ⟨.establish, "自贸试验区", "企业境外投资安全风险预警和应急保障机制"⟩
theorem rule_113d7b3ae463_23 (e : Evidence) :
    review check_113d7b3ae463_23 e = .missing ↔ gap check_113d7b3ae463_23 e :=
  gap_iff check_113d7b3ae463_23 e
example : tests check_113d7b3ae463_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十四条（节选）　省人民政府和各片区所在地设区的市的人民政府及有关部门应当制定政策措施，
制定文件
-/
def check_113d7b3ae463_24 : Rule := ⟨.formulate, "省人民政府和各片区所在地设区的市的人民政府及有关部门", "政策措施"⟩
theorem rule_113d7b3ae463_24 (e : Evidence) :
    review check_113d7b3ae463_24 e = .missing ↔ gap check_113d7b3ae463_24 e :=
  gap_iff check_113d7b3ae463_24 e
example : tests check_113d7b3ae463_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十五条（节选）　省财政部门和各片区所在地设区的市的财政部门应当建立符合自贸试验区发展实际的财政转移支付机制，
建立或设立事项
-/
def check_113d7b3ae463_45 : Rule := ⟨.establish, "省财政部门和各片区所在地设区的市的财政部门", "符合自贸试验区发展实际的财政转移支付机制"⟩
theorem rule_113d7b3ae463_45 (e : Evidence) :
    review check_113d7b3ae463_45 e = .missing ↔ gap check_113d7b3ae463_45 e :=
  gap_iff check_113d7b3ae463_45 e
example : tests check_113d7b3ae463_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第五十三条（节选）　省、设区的市级人民政府应当建立中医药科技创新激励制度。
建立或设立事项
-/
def check_ff926fcc50f5_53 : Rule := ⟨.establish, "省、设区的市级人民政府", "中医药科技创新激励制度"⟩
theorem rule_ff926fcc50f5_53 (e : Evidence) :
    review check_ff926fcc50f5_53 e = .missing ↔ gap check_ff926fcc50f5_53 e :=
  gap_iff check_ff926fcc50f5_53 e
example : tests check_ff926fcc50f5_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十一条（节选）　地区人大工委与地区行政公署、地区监察委员会、地区中级人民法院、地区检察分院应当建立完善沟通协调机制，
建立与健全事项
-/
def check_4327833460a0_11 : Rule := ⟨.both, "地区人大工委与地区行政公署、地区监察委员会、地区中级人民法院、地区检察分院", "沟通协调机制"⟩
theorem rule_4327833460a0_11 (e : Evidence) :
    review check_4327833460a0_11 e = .missing ↔ gap check_4327833460a0_11 e :=
  gap_iff check_4327833460a0_11 e
example : tests check_4327833460a0_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第六条（节选）　职工人数不足100人的企业、事业单位应当建立职工大会制度，
建立或设立事项
-/
def check_6093593b1cdf_6 : Rule := ⟨.establish, "职工人数不足100人的企业、事业单位", "职工大会制度"⟩
theorem rule_6093593b1cdf_6 (e : Evidence) :
    review check_6093593b1cdf_6 e = .missing ↔ gap check_6093593b1cdf_6 e :=
  gap_iff check_6093593b1cdf_6 e
example : tests check_6093593b1cdf_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十八条（节选）　省包联企业工作专班应当建立健全问题诉求直达、台账管理、转办协调、难题会办、定期调研、沟通反馈、总结报告等工作制度，
建立与健全事项
-/
def check_d525f3e32ae3_18 : Rule := ⟨.both, "省包联企业工作专班", "问题诉求直达、台账管理、转办协调、难题会办、定期调研、沟通反馈、总结报告等工作制度"⟩
theorem rule_d525f3e32ae3_18 (e : Evidence) :
    review check_d525f3e32ae3_18 e = .missing ↔ gap check_d525f3e32ae3_18 e :=
  gap_iff check_d525f3e32ae3_18 e
example : tests check_d525f3e32ae3_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十一条（节选）　省包联企业工作专班应当建立省市县协调联动的难题会办机制，
建立或设立事项
-/
def check_d525f3e32ae3_21 : Rule := ⟨.establish, "省包联企业工作专班", "省市县协调联动的难题会办机制"⟩
theorem rule_d525f3e32ae3_21 (e : Evidence) :
    review check_d525f3e32ae3_21 e = .missing ↔ gap check_d525f3e32ae3_21 e :=
  gap_iff check_d525f3e32ae3_21 e
example : tests check_d525f3e32ae3_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十二条（节选）　省包联企业工作专班应当健全省市县协同的督导机制，
健全或完善事项
-/
def check_d525f3e32ae3_22 : Rule := ⟨.improve, "省包联企业工作专班", "省市县协同的督导机制"⟩
theorem rule_d525f3e32ae3_22 (e : Evidence) :
    review check_d525f3e32ae3_22 e = .missing ↔ gap check_d525f3e32ae3_22 e :=
  gap_iff check_d525f3e32ae3_22 e
example : tests check_d525f3e32ae3_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十四条（节选）　县级以上人民政府应当建立项目落地保障机制和承诺办结制度，
建立或设立事项
-/
def check_d525f3e32ae3_24 : Rule := ⟨.establish, "县级以上人民政府", "项目落地保障机制和承诺办结制度"⟩
theorem rule_d525f3e32ae3_24 (e : Evidence) :
    review check_d525f3e32ae3_24 e = .missing ↔ gap check_d525f3e32ae3_24 e :=
  gap_iff check_d525f3e32ae3_24 e
example : tests check_d525f3e32ae3_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第二十六条（节选）　县级以上人民政府和有关部门应当完善容缺受理服务机制，
健全或完善事项
-/
def check_d525f3e32ae3_26 : Rule := ⟨.improve, "县级以上人民政府和有关部门", "容缺受理服务机制"⟩
theorem rule_d525f3e32ae3_26 (e : Evidence) :
    review check_d525f3e32ae3_26 e = .missing ↔ gap check_d525f3e32ae3_26 e :=
  gap_iff check_d525f3e32ae3_26 e
example : tests check_d525f3e32ae3_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第五十条（节选）　县级以上人民政府及其派出机构和有关部门处置未按期有效解决事项，应当将综合性工作方案纳入容错纠错免责台账，
纳入或列入事项
-/
def check_d525f3e32ae3_50 : Rule := ⟨.includeIn "容错纠错免责台账", "县级以上人民政府及其派出机构和有关部门处置未按期有效解决事项，", "综合性工作方案"⟩
theorem rule_d525f3e32ae3_50 (e : Evidence) :
    review check_d525f3e32ae3_50 e = .missing ↔ gap check_d525f3e32ae3_50 e :=
  gap_iff check_d525f3e32ae3_50 e
example : tests check_d525f3e32ae3_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十五条（节选）　县级以上营商环境主管部门应当建立特邀监督员制度，
建立或设立事项
-/
def check_d525f3e32ae3_85 : Rule := ⟨.establish, "县级以上营商环境主管部门", "特邀监督员制度"⟩
theorem rule_d525f3e32ae3_85 (e : Evidence) :
    review check_d525f3e32ae3_85 e = .missing ↔ gap check_d525f3e32ae3_85 e :=
  gap_iff check_d525f3e32ae3_85 e
example : tests check_d525f3e32ae3_85 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十四条（节选）　维修资金管理部门应当建立维修资金管理系统，
建立或设立事项
-/
def check_e2ed5c52b1e0_64 : Rule := ⟨.establish, "维修资金管理部门", "维修资金管理系统"⟩
theorem rule_e2ed5c52b1e0_64 (e : Evidence) :
    review check_e2ed5c52b1e0_64 e = .missing ↔ gap check_e2ed5c52b1e0_64 e :=
  gap_iff check_e2ed5c52b1e0_64 e
example : tests check_e2ed5c52b1e0_64 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当建立健全政企常态化沟通机制，
建立与健全事项
-/
def check_579466a734db_11 : Rule := ⟨.both, "县级以上人民政府及其有关部门", "政企常态化沟通机制"⟩
theorem rule_579466a734db_11 (e : Evidence) :
    review check_579466a734db_11 e = .missing ↔ gap check_579466a734db_11 e :=
  gap_iff check_579466a734db_11 e
example : tests check_579466a734db_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十六条（节选）　县级以上人民政府应当建立和完善以市场主体和社会公众满意度为导向的发展环境评估制度，
建立与健全事项
-/
def check_579466a734db_56 : Rule := ⟨.both, "县级以上人民政府", "以市场主体和社会公众满意度为导向的发展环境评估制度"⟩
theorem rule_579466a734db_56 (e : Evidence) :
    review check_579466a734db_56 e = .missing ↔ gap check_579466a734db_56 e :=
  gap_iff check_579466a734db_56 e
example : tests check_579466a734db_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十五条（节选）　水泥、预拌混凝土和预拌砂浆生产企业应当建立健全质量控制体系，
建立与健全事项
-/
def check_7511d632e827_25 : Rule := ⟨.both, "水泥、预拌混凝土和预拌砂浆生产企业", "质量控制体系"⟩
theorem rule_7511d632e827_25 (e : Evidence) :
    review check_7511d632e827_25 e = .missing ↔ gap check_7511d632e827_25 e :=
  gap_iff check_7511d632e827_25 e
example : tests check_7511d632e827_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三十条（节选）　公安机关应当将因公（工）受伤辅警、烈士家属和因公（工）殉职辅警家属纳入慰问范围。
纳入或列入事项
-/
def check_1c05df9149d2_30 : Rule := ⟨.includeIn "慰问范围", "公安机关", "因公（工）受伤辅警、烈士家属和因公（工）殉职辅警家属"⟩
theorem rule_1c05df9149d2_30 (e : Evidence) :
    review check_1c05df9149d2_30 e = .missing ↔ gap check_1c05df9149d2_30 e :=
  gap_iff check_1c05df9149d2_30 e
example : tests check_1c05df9149d2_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十七条（节选）　各级人民政府应当建立政府投资为主、多渠道筹措为辅、社会各界共同参与的农村公路建设、养护和管理资金筹措机制；
建立或设立事项
-/
def check_9f51e910a6a9_37 : Rule := ⟨.establish, "各级人民政府", "政府投资为主、多渠道筹措为辅、社会各界共同参与的农村公路建设、养护和管理资金筹措机制"⟩
theorem rule_9f51e910a6a9_37 (e : Evidence) :
    review check_9f51e910a6a9_37 e = .missing ↔ gap check_9f51e910a6a9_37 e :=
  gap_iff check_9f51e910a6a9_37 e
example : tests check_9f51e910a6a9_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第八条（节选）　工商行政管理部门对备案的合同文本，应当建立公开查阅制度，
建立或设立事项
-/
def check_89e90b813dbc_8 : Rule := ⟨.establish, "工商行政管理部门对备案的合同文本，", "公开查阅制度"⟩
theorem rule_89e90b813dbc_8 (e : Evidence) :
    review check_89e90b813dbc_8 e = .missing ↔ gap check_89e90b813dbc_8 e :=
  gap_iff check_89e90b813dbc_8 e
example : tests check_89e90b813dbc_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十八条（节选）　新区管委会应当建立和完善知识产权风险预警机制，
建立与健全事项
-/
def check_f25e31399f35_18 : Rule := ⟨.both, "新区管委会", "知识产权风险预警机制"⟩
theorem rule_f25e31399f35_18 (e : Evidence) :
    review check_f25e31399f35_18 e = .missing ↔ gap check_f25e31399f35_18 e :=
  gap_iff check_f25e31399f35_18 e
example : tests check_f25e31399f35_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十六条（节选）　新区管委会应当建立招商引资合作及利益分享机制，
建立或设立事项
-/
def check_f25e31399f35_26 : Rule := ⟨.establish, "新区管委会", "招商引资合作及利益分享机制"⟩
theorem rule_f25e31399f35_26 (e : Evidence) :
    review check_f25e31399f35_26 e = .missing ↔ gap check_f25e31399f35_26 e :=
  gap_iff check_f25e31399f35_26 e
example : tests check_f25e31399f35_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十九条（节选）　新区管委会应当制定扶持政策，
制定文件
-/
def check_f25e31399f35_29 : Rule := ⟨.formulate, "新区管委会", "扶持政策"⟩
theorem rule_f25e31399f35_29 (e : Evidence) :
    review check_f25e31399f35_29 e = .missing ↔ gap check_f25e31399f35_29 e :=
  gap_iff check_f25e31399f35_29 e
example : tests check_f25e31399f35_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十七条（节选）　新区管委会应当制定相关政策，
制定文件
-/
def check_f25e31399f35_37 : Rule := ⟨.formulate, "新区管委会", "相关政策"⟩
theorem rule_f25e31399f35_37 (e : Evidence) :
    review check_f25e31399f35_37 e = .missing ↔ gap check_f25e31399f35_37 e :=
  gap_iff check_f25e31399f35_37 e
example : tests check_f25e31399f35_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十一条（节选）　新区管委会应当建立项目落地保障机制和承诺办结制度，
建立或设立事项
-/
def check_f25e31399f35_41 : Rule := ⟨.establish, "新区管委会", "项目落地保障机制和承诺办结制度"⟩
theorem rule_f25e31399f35_41 (e : Evidence) :
    review check_f25e31399f35_41 e = .missing ↔ gap check_f25e31399f35_41 e :=
  gap_iff check_f25e31399f35_41 e
example : tests check_f25e31399f35_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十五条（节选）　新区管委会应当制定人才发展规划以及人才引进、培养、使用、流动、评价和激励的政策措施，
制定文件
-/
def check_f25e31399f35_45 : Rule := ⟨.formulate, "新区管委会", "人才发展规划以及人才引进、培养、使用、流动、评价和激励的政策措施"⟩
theorem rule_f25e31399f35_45 (e : Evidence) :
    review check_f25e31399f35_45 e = .missing ↔ gap check_f25e31399f35_45 e :=
  gap_iff check_f25e31399f35_45 e
example : tests check_f25e31399f35_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十三条（节选）　新区管委会应当建立调解、行政裁决、行政复议、仲裁、诉讼相衔接的纠纷解决机制，
建立或设立事项
-/
def check_f25e31399f35_53 : Rule := ⟨.establish, "新区管委会", "调解、行政裁决、行政复议、仲裁、诉讼相衔接的纠纷解决机制"⟩
theorem rule_f25e31399f35_53 (e : Evidence) :
    review check_f25e31399f35_53 e = .missing ↔ gap check_f25e31399f35_53 e :=
  gap_iff check_f25e31399f35_53 e
example : tests check_f25e31399f35_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五十七条（节选）　新区管委会应当完善市场主体信用制度，
健全或完善事项
-/
def check_f25e31399f35_57 : Rule := ⟨.improve, "新区管委会", "市场主体信用制度"⟩
theorem rule_f25e31399f35_57 (e : Evidence) :
    review check_f25e31399f35_57 e = .missing ↔ gap check_f25e31399f35_57 e :=
  gap_iff check_f25e31399f35_57 e
example : tests check_f25e31399f35_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十五条（节选）　干部教育培训机构应当将哲学社会科学普及纳入培训计划，
纳入或列入事项
-/
def check_0f36afe8b8b3_25 : Rule := ⟨.includeIn "培训计划", "干部教育培训机构", "哲学社会科学普及"⟩
theorem rule_0f36afe8b8b3_25 (e : Evidence) :
    review check_0f36afe8b8b3_25 e = .missing ↔ gap check_0f36afe8b8b3_25 e :=
  gap_iff check_0f36afe8b8b3_25 e
example : tests check_0f36afe8b8b3_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三十九条（节选）　县级以上社科联应当建立健全哲学社会科学普及工作激励机制和成果评价机制，
建立与健全事项
-/
def check_0f36afe8b8b3_39 : Rule := ⟨.both, "县级以上社科联", "哲学社会科学普及工作激励机制和成果评价机制"⟩
theorem rule_0f36afe8b8b3_39 (e : Evidence) :
    review check_0f36afe8b8b3_39 e = .missing ↔ gap check_0f36afe8b8b3_39 e :=
  gap_iff check_0f36afe8b8b3_39 e
example : tests check_0f36afe8b8b3_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十一条（节选）　供热单位应当建立用户室内温度定期抽样测温制度，
建立或设立事项
-/
def check_4e963ceef32e_31 : Rule := ⟨.establish, "供热单位", "用户室内温度定期抽样测温制度"⟩
theorem rule_4e963ceef32e_31 (e : Evidence) :
    review check_4e963ceef32e_31 e = .missing ↔ gap check_4e963ceef32e_31 e :=
  gap_iff check_4e963ceef32e_31 e
example : tests check_4e963ceef32e_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十条（节选）　市、县人民政府应当建立健全燃气数字化信息监督管理和燃气安全事故应急救援体系。
建立与健全事项
-/
def check_0a5e361c8c30_30 : Rule := ⟨.both, "市、县人民政府", "燃气数字化信息监督管理和燃气安全事故应急救援体系"⟩
theorem rule_0a5e361c8c30_30 (e : Evidence) :
    review check_0a5e361c8c30_30 e = .missing ↔ gap check_0a5e361c8c30_30 e :=
  gap_iff check_0a5e361c8c30_30 e
example : tests check_0a5e361c8c30_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四条（节选）　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_97badc8bd6e7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "大气污染防治工作"⟩
theorem rule_97badc8bd6e7_4 (e : Evidence) :
    review check_97badc8bd6e7_4 e = .missing ↔ gap check_97badc8bd6e7_4 e :=
  gap_iff check_97badc8bd6e7_4 e
example : tests check_97badc8bd6e7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十九条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当建立大气环境违法行为通报制度，
建立或设立事项
-/
def check_97badc8bd6e7_19 : Rule := ⟨.establish, "生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", "大气环境违法行为通报制度"⟩
theorem rule_97badc8bd6e7_19 (e : Evidence) :
    review check_97badc8bd6e7_19 e = .missing ↔ gap check_97badc8bd6e7_19 e :=
  gap_iff check_97badc8bd6e7_19 e
example : tests check_97badc8bd6e7_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十三条（节选）　重点区域内设区的市级人民政府和县级人民政府，应当制定煤炭消费总量控制和煤质种类结构控制方案，
制定文件
-/
def check_97badc8bd6e7_53 : Rule := ⟨.formulate, "重点区域内设区的市级人民政府和县级人民政府，", "煤炭消费总量控制和煤质种类结构控制方案"⟩
theorem rule_97badc8bd6e7_53 (e : Evidence) :
    review check_97badc8bd6e7_53 e = .missing ↔ gap check_97badc8bd6e7_53 e :=
  gap_iff check_97badc8bd6e7_53 e
example : tests check_97badc8bd6e7_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十九条（节选）　设区的市级以上人民政府和可能发生重污染天气的县级人民政府，应当制定重污染天气应对预案，
制定文件
-/
def check_97badc8bd6e7_59 : Rule := ⟨.formulate, "设区的市级以上人民政府和可能发生重污染天气的县级人民政府，", "重污染天气应对预案"⟩
theorem rule_97badc8bd6e7_59 (e : Evidence) :
    review check_97badc8bd6e7_59 e = .missing ↔ gap check_97badc8bd6e7_59 e :=
  gap_iff check_97badc8bd6e7_59 e
example : tests check_97badc8bd6e7_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十九条（节选）　宗教活动场所应当建立健全安全管理制度，
建立与健全事项
-/
def check_38e54e2cbd06_29 : Rule := ⟨.both, "宗教活动场所", "安全管理制度"⟩
theorem rule_38e54e2cbd06_29 (e : Evidence) :
    review check_38e54e2cbd06_29 e = .missing ↔ gap check_38e54e2cbd06_29 e :=
  gap_iff check_38e54e2cbd06_29 e
example : tests check_38e54e2cbd06_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第四条（节选）　县级以上人民政府应当将发展气象事业纳入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_7e0b5c96dda3_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "县级以上人民政府", "发展气象事业"⟩
theorem rule_7e0b5c96dda3_4 (e : Evidence) :
    review check_7e0b5c96dda3_4 e = .missing ↔ gap check_7e0b5c96dda3_4 e :=
  gap_iff check_7e0b5c96dda3_4 e
example : tests check_7e0b5c96dda3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第六条（节选）　省人民政府应当制定水资源管理考核办法，
制定文件
-/
def check_abb45b412ec9_6 : Rule := ⟨.formulate, "省人民政府", "水资源管理考核办法"⟩
theorem rule_abb45b412ec9_6 (e : Evidence) :
    review check_abb45b412ec9_6 e = .missing ↔ gap check_abb45b412ec9_6 e :=
  gap_iff check_abb45b412ec9_6 e
example : tests check_abb45b412ec9_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十六条（节选）　新建、改建、扩建建设项目，应当制订节水措施方案，
制定文件
-/
def check_abb45b412ec9_36 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节水措施方案"⟩
theorem rule_abb45b412ec9_36 (e : Evidence) :
    review check_abb45b412ec9_36 e = .missing ↔ gap check_abb45b412ec9_36 e :=
  gap_iff check_abb45b412ec9_36 e
example : tests check_abb45b412ec9_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十九条（节选）　县级以上人民政府应当建立健全部门协同监管机制，
建立与健全事项
-/
def check_fce799a30c2e_39 : Rule := ⟨.both, "县级以上人民政府", "部门协同监管机制"⟩
theorem rule_fce799a30c2e_39 (e : Evidence) :
    review check_fce799a30c2e_39 e = .missing ↔ gap check_fce799a30c2e_39 e :=
  gap_iff check_fce799a30c2e_39 e
example : tests check_fce799a30c2e_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十九条（节选）　地方各级工会应当建立经费审查委员会。
建立或设立事项
-/
def check_d15cef4cd80c_29 : Rule := ⟨.establish, "地方各级工会", "经费审查委员会"⟩
theorem rule_d15cef4cd80c_29 (e : Evidence) :
    review check_d15cef4cd80c_29 e = .missing ↔ gap check_d15cef4cd80c_29 e :=
  gap_iff check_d15cef4cd80c_29 e
example : tests check_d15cef4cd80c_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十三条（节选）　勘察、设计单位应当建立健全勘察、设计质量保证体系和质量责任制，
建立与健全事项
-/
def check_c2c080fa5a85_23 : Rule := ⟨.both, "勘察、设计单位", "勘察、设计质量保证体系和质量责任制"⟩
theorem rule_c2c080fa5a85_23 (e : Evidence) :
    review check_c2c080fa5a85_23 e = .missing ↔ gap check_c2c080fa5a85_23 e :=
  gap_iff check_c2c080fa5a85_23 e
example : tests check_c2c080fa5a85_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十九条（节选）　县级以上人民政府应当建立服务专班和首席服务员工作机制，
建立或设立事项
-/
def check_bd7007b3b854_19 : Rule := ⟨.establish, "县级以上人民政府", "服务专班和首席服务员工作机制"⟩
theorem rule_bd7007b3b854_19 (e : Evidence) :
    review check_bd7007b3b854_19 e = .missing ↔ gap check_bd7007b3b854_19 e :=
  gap_iff check_bd7007b3b854_19 e
example : tests check_bd7007b3b854_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第三十六条（节选）　县级以上教育督导机构应当建立健全教育督导核查、复查制度，
建立与健全事项
-/
def check_48947e66ee34_36 : Rule := ⟨.both, "县级以上教育督导机构", "教育督导核查、复查制度"⟩
theorem rule_48947e66ee34_36 (e : Evidence) :
    review check_48947e66ee34_36 e = .missing ↔ gap check_48947e66ee34_36 e :=
  gap_iff check_48947e66ee34_36 e
example : tests check_48947e66ee34_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制和档案安全管理责任制度，
建立与健全事项
-/
def check_ed81c7c294a7_46 : Rule := ⟨.both, "档案馆和机关、团体、企业事业单位以及其他组织", "档案安全工作机制和档案安全管理责任制度"⟩
theorem rule_ed81c7c294a7_46 (e : Evidence) :
    review check_ed81c7c294a7_46 e = .missing ↔ gap check_ed81c7c294a7_46 e :=
  gap_iff check_ed81c7c294a7_46 e
example : tests check_ed81c7c294a7_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十七条（节选）　县级以上教育、人力资源和社会保障行政部门应当建立民办学校信息公示和信用档案制度，
建立或设立事项
-/
def check_22f965fc617c_47 : Rule := ⟨.establish, "县级以上教育、人力资源和社会保障行政部门", "民办学校信息公示和信用档案制度"⟩
theorem rule_22f965fc617c_47 (e : Evidence) :
    review check_22f965fc617c_47 e = .missing ↔ gap check_22f965fc617c_47 e :=
  gap_iff check_22f965fc617c_47 e
example : tests check_22f965fc617c_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第六十条（节选）　县级以上人民政府及有关部门、司法机关应当建立健全对民营经济组织创新成果的知识产权保护机制和纠纷应对指导机制，
建立与健全事项
-/
def check_ed5cd00fb3b2_60 : Rule := ⟨.both, "县级以上人民政府及有关部门、司法机关", "对民营经济组织创新成果的知识产权保护机制和纠纷应对指导机制"⟩
theorem rule_ed5cd00fb3b2_60 (e : Evidence) :
    review check_ed5cd00fb3b2_60 e = .missing ↔ gap check_ed5cd00fb3b2_60 e :=
  gap_iff check_ed5cd00fb3b2_60 e
example : tests check_ed5cd00fb3b2_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第六十八条（节选）　司法行政部门应当建立涉企行政执法诉求沟通机制，
建立或设立事项
-/
def check_ed5cd00fb3b2_68 : Rule := ⟨.establish, "司法行政部门", "涉企行政执法诉求沟通机制"⟩
theorem rule_ed5cd00fb3b2_68 (e : Evidence) :
    review check_ed5cd00fb3b2_68 e = .missing ↔ gap check_ed5cd00fb3b2_68 e :=
  gap_iff check_ed5cd00fb3b2_68 e
example : tests check_ed5cd00fb3b2_68 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十二条（节选）　水上搜救指挥中心应当建立健全水上突发事件的预报、预警、预防制度，
建立与健全事项
-/
def check_918676760e8d_12 : Rule := ⟨.both, "水上搜救指挥中心", "水上突发事件的预报、预警、预防制度"⟩
theorem rule_918676760e8d_12 (e : Evidence) :
    review check_918676760e8d_12 e = .missing ↔ gap check_918676760e8d_12 e :=
  gap_iff check_918676760e8d_12 e
example : tests check_918676760e8d_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十五条（节选）　畜禽定点屠宰厂（场）应当建立信息报送制度，
建立或设立事项
-/
def check_3ad135230c5a_25 : Rule := ⟨.establish, "畜禽定点屠宰厂（场）", "信息报送制度"⟩
theorem rule_3ad135230c5a_25 (e : Evidence) :
    review check_3ad135230c5a_25 e = .missing ↔ gap check_3ad135230c5a_25 e :=
  gap_iff check_3ad135230c5a_25 e
example : tests check_3ad135230c5a_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三十三条（节选）　展览会、博览会、交易会等展会的主办方应当制定展会知识产权保护规则，
制定文件
-/
def check_7035628d2f11_33 : Rule := ⟨.formulate, "展览会、博览会、交易会等展会的主办方", "展会知识产权保护规则"⟩
theorem rule_7035628d2f11_33 (e : Evidence) :
    review check_7035628d2f11_33 e = .missing ↔ gap check_7035628d2f11_33 e :=
  gap_iff check_7035628d2f11_33 e
example : tests check_7035628d2f11_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十三条（节选）　文化、新闻出版广电部门应当把社会治安综合治理和法制宣传教育纳入工作计划，
纳入或列入事项
-/
def check_ee201675896d_23 : Rule := ⟨.includeIn "工作计划", "文化、新闻出版广电部门", "社会治安综合治理和法制宣传教育"⟩
theorem rule_ee201675896d_23 (e : Evidence) :
    review check_ee201675896d_23 e = .missing ↔ gap check_ee201675896d_23 e :=
  gap_iff check_ee201675896d_23 e
example : tests check_ee201675896d_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第八条（节选）　人民法院应当建立健全诉讼与和解、调解、行政裁决、行政复议、公证、仲裁等非诉讼纠纷化解渠道相衔接的工作制度，
建立与健全事项
-/
def check_982cf178c284_8 : Rule := ⟨.both, "人民法院", "诉讼与和解、调解、行政裁决、行政复议、公证、仲裁等非诉讼纠纷化解渠道相衔接的工作制度"⟩
theorem rule_982cf178c284_8 (e : Evidence) :
    review check_982cf178c284_8 e = .missing ↔ gap check_982cf178c284_8 e :=
  gap_iff check_982cf178c284_8 e
example : tests check_982cf178c284_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十九条（节选）　村民委员会、社区居民委员会应当健全人民调解组织，
健全或完善事项
-/
def check_982cf178c284_19 : Rule := ⟨.improve, "村民委员会、社区居民委员会", "人民调解组织"⟩
theorem rule_982cf178c284_19 (e : Evidence) :
    review check_982cf178c284_19 e = .missing ↔ gap check_982cf178c284_19 e :=
  gap_iff check_982cf178c284_19 e
example : tests check_982cf178c284_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第十五条（节选）　图书、电子、音像出版部门应当将青少年科普读物纳入出版计划，
纳入或列入事项
-/
def check_5fb3084b58f7_15 : Rule := ⟨.includeIn "出版计划", "图书、电子、音像出版部门", "青少年科普读物"⟩
theorem rule_5fb3084b58f7_15 (e : Evidence) :
    review check_5fb3084b58f7_15 e = .missing ↔ gap check_5fb3084b58f7_15 e :=
  gap_iff check_5fb3084b58f7_15 e
example : tests check_5fb3084b58f7_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十条（节选）　利用财政性资金和国有资本引进重大技术、装备的企业、高等学校、科学技术研究开发机构，应当制定消化、吸收和再创新方案，
制定文件
-/
def check_93e5f2919bfa_10 : Rule := ⟨.formulate, "利用财政性资金和国有资本引进重大技术、装备的企业、高等学校、科学技术研究开发机构，", "消化、吸收和再创新方案"⟩
theorem rule_93e5f2919bfa_10 (e : Evidence) :
    review check_93e5f2919bfa_10 e = .missing ↔ gap check_93e5f2919bfa_10 e :=
  gap_iff check_93e5f2919bfa_10 e
example : tests check_93e5f2919bfa_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十九条（节选）　省和有条件的市级人民政府应当制定相关政策，
制定文件
-/
def check_93e5f2919bfa_19 : Rule := ⟨.formulate, "省和有条件的市级人民政府", "相关政策"⟩
theorem rule_93e5f2919bfa_19 (e : Evidence) :
    review check_93e5f2919bfa_19 e = .missing ↔ gap check_93e5f2919bfa_19 e :=
  gap_iff check_93e5f2919bfa_19 e
example : tests check_93e5f2919bfa_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十四条（节选）　省和市级人民政府应当建立有利于促进科学技术创新、成果转化的技术职称评定制度，
建立或设立事项
-/
def check_93e5f2919bfa_44 : Rule := ⟨.establish, "省和市级人民政府", "有利于促进科学技术创新、成果转化的技术职称评定制度"⟩
theorem rule_93e5f2919bfa_44 (e : Evidence) :
    review check_93e5f2919bfa_44 e = .missing ↔ gap check_93e5f2919bfa_44 e :=
  gap_iff check_93e5f2919bfa_44 e
example : tests check_93e5f2919bfa_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第二十五条（节选）　公共供水企业应当建立公共供水管网漏损监测预警系统。
建立或设立事项
-/
def check_98188cfec13d_25 : Rule := ⟨.establish, "公共供水企业", "公共供水管网漏损监测预警系统"⟩
theorem rule_98188cfec13d_25 (e : Evidence) :
    review check_98188cfec13d_25 e = .missing ↔ gap check_98188cfec13d_25 e :=
  gap_iff check_98188cfec13d_25 e
example : tests check_98188cfec13d_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第二十七条（节选）　新建、扩建、改建建设项目，应当制订节水措施方案，
制定文件
-/
def check_98188cfec13d_27 : Rule := ⟨.formulate, "新建、扩建、改建建设项目，", "节水措施方案"⟩
theorem rule_98188cfec13d_27 (e : Evidence) :
    review check_98188cfec13d_27 e = .missing ↔ gap check_98188cfec13d_27 e :=
  gap_iff check_98188cfec13d_27 e
example : tests check_98188cfec13d_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三十八条（节选）　县级以上人民政府应当建立节约用水监督管理工作机制，
建立或设立事项
-/
def check_98188cfec13d_38 : Rule := ⟨.establish, "县级以上人民政府", "节约用水监督管理工作机制"⟩
theorem rule_98188cfec13d_38 (e : Evidence) :
    review check_98188cfec13d_38 e = .missing ↔ gap check_98188cfec13d_38 e :=
  gap_iff check_98188cfec13d_38 e
example : tests check_98188cfec13d_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十四条（节选）　人民法院应当健全诉调程序衔接、调解协议效力确认等工作机制。
健全或完善事项
-/
def check_018ffe94b876_34 : Rule := ⟨.improve, "人民法院", "诉调程序衔接、调解协议效力确认等工作机制"⟩
theorem rule_018ffe94b876_34 (e : Evidence) :
    review check_018ffe94b876_34 e = .missing ↔ gap check_018ffe94b876_34 e :=
  gap_iff check_018ffe94b876_34 e
example : tests check_018ffe94b876_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第四条（节选）　省人民政府和边境所在地设区的市级、县级人民政府应当将边境管理相关工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_745591c921d2_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "省人民政府和边境所在地设区的市级、县级人民政府", "边境管理相关工作"⟩
theorem rule_745591c921d2_4 (e : Evidence) :
    review check_745591c921d2_4 e = .missing ↔ gap check_745591c921d2_4 e :=
  gap_iff check_745591c921d2_4 e
example : tests check_745591c921d2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十四条（节选）　公安机关交通管理、交通运输、气象部门应当建立道路管理协作机制和灾害性天气监测预警发布系统，
建立或设立事项
-/
def check_d3f68cd1e21b_14 : Rule := ⟨.establish, "公安机关交通管理、交通运输、气象部门", "道路管理协作机制和灾害性天气监测预警发布系统"⟩
theorem rule_d3f68cd1e21b_14 (e : Evidence) :
    review check_d3f68cd1e21b_14 e = .missing ↔ gap check_d3f68cd1e21b_14 e :=
  gap_iff check_d3f68cd1e21b_14 e
example : tests check_d3f68cd1e21b_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十三条（节选）　邮政管理机构应当建立健全监督检查制度，
建立与健全事项
-/
def check_1189bf0ba1b8_43 : Rule := ⟨.both, "邮政管理机构", "监督检查制度"⟩
theorem rule_1189bf0ba1b8_43 (e : Evidence) :
    review check_1189bf0ba1b8_43 e = .missing ↔ gap check_1189bf0ba1b8_43 e :=
  gap_iff check_1189bf0ba1b8_43 e
example : tests check_1189bf0ba1b8_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十八条（节选）　野生药材资源保护区应当建立保护组织，
建立或设立事项
-/
def check_37a3203e9b91_18 : Rule := ⟨.establish, "野生药材资源保护区", "保护组织"⟩
theorem rule_37a3203e9b91_18 (e : Evidence) :
    review check_37a3203e9b91_18 e = .missing ↔ gap check_37a3203e9b91_18 e :=
  gap_iff check_37a3203e9b91_18 e
example : tests check_37a3203e9b91_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第七条（节选）　省人民政府和沙化土地所在地区的市、县人民政府应当将防沙治沙纳入国民经济和社会发展规划及年度计划。
纳入或列入事项
-/
def check_f772b2d3d01d_7 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "省人民政府和沙化土地所在地区的市、县人民政府", "防沙治沙"⟩
theorem rule_f772b2d3d01d_7 (e : Evidence) :
    review check_f772b2d3d01d_7 e = .missing ↔ gap check_f772b2d3d01d_7 e :=
  gap_iff check_f772b2d3d01d_7 e
example : tests check_f772b2d3d01d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十八条（节选）　沙化土地所在地区的县级人民政府，应当制定植被管护制度，
制定文件
-/
def check_f772b2d3d01d_38 : Rule := ⟨.formulate, "沙化土地所在地区的县级人民政府，", "植被管护制度"⟩
theorem rule_f772b2d3d01d_38 (e : Evidence) :
    review check_f772b2d3d01d_38 e = .missing ↔ gap check_f772b2d3d01d_38 e :=
  gap_iff check_f772b2d3d01d_38 e
example : tests check_f772b2d3d01d_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十条（节选）　县级以上教育行政部门应当将防震减灾知识教育纳入地方课程，
纳入或列入事项
-/
def check_8120980145dc_30 : Rule := ⟨.includeIn "地方课程", "县级以上教育行政部门", "防震减灾知识教育"⟩
theorem rule_8120980145dc_30 (e : Evidence) :
    review check_8120980145dc_30 e = .missing ↔ gap check_8120980145dc_30 e :=
  gap_iff check_8120980145dc_30 e
example : tests check_8120980145dc_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十四条（节选）　教育主管部门应当将具有本地特色的非物质文化遗产知识纳入中小学校教育教学内容，
纳入或列入事项
-/
def check_6ca64c738f2d_24 : Rule := ⟨.includeIn "中小学校教育教学内容", "教育主管部门", "具有本地特色的非物质文化遗产知识"⟩
theorem rule_6ca64c738f2d_24 (e : Evidence) :
    review check_6ca64c738f2d_24 e = .missing ↔ gap check_6ca64c738f2d_24 e :=
  gap_iff check_6ca64c738f2d_24 e
example : tests check_6ca64c738f2d_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第三十二条（节选）　党校（行政学院）应当将红色文化、东北抗联精神纳入课程和培训内容。
纳入或列入事项
-/
def check_1c689c164d0a_32 : Rule := ⟨.includeIn "课程和培训内容", "党校（行政学院）", "红色文化、东北抗联精神"⟩
theorem rule_1c689c164d0a_32 (e : Evidence) :
    review check_1c689c164d0a_32 e = .missing ↔ gap check_1c689c164d0a_32 e :=
  gap_iff check_1c689c164d0a_32 e
example : tests check_1c689c164d0a_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五条（节选）　县级以上人民政府应当将食品安全工作纳入本级国民经济和社会发展规划、政府年度工作目标考核；
纳入或列入事项
-/
def check_0060519ef94d_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、政府年度工作目标考核", "县级以上人民政府", "食品安全工作"⟩
theorem rule_0060519ef94d_5 (e : Evidence) :
    review check_0060519ef94d_5 e = .missing ↔ gap check_0060519ef94d_5 e :=
  gap_iff check_0060519ef94d_5 e
example : tests check_0060519ef94d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十六条（节选）　食品、食品添加剂、食品相关产品生产者应当建立出厂检验留样制度。
建立或设立事项
-/
def check_0060519ef94d_36 : Rule := ⟨.establish, "食品、食品添加剂、食品相关产品生产者", "出厂检验留样制度"⟩
theorem rule_0060519ef94d_36 (e : Evidence) :
    review check_0060519ef94d_36 e = .missing ↔ gap check_0060519ef94d_36 e :=
  gap_iff check_0060519ef94d_36 e
example : tests check_0060519ef94d_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四十九条（节选）　市场监督管理、通信管理、网信等部门应当建立监管协作和信息共享机制。
建立或设立事项
-/
def check_0060519ef94d_49 : Rule := ⟨.establish, "市场监督管理、通信管理、网信等部门", "监管协作和信息共享机制"⟩
theorem rule_0060519ef94d_49 (e : Evidence) :
    review check_0060519ef94d_49 e = .missing ↔ gap check_0060519ef94d_49 e :=
  gap_iff check_0060519ef94d_49 e
example : tests check_0060519ef94d_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十二条（节选）　县级以上人民政府应当制定绿色食品和有机食品产业发展规划；
制定文件
-/
def check_0060519ef94d_62 : Rule := ⟨.formulate, "县级以上人民政府", "绿色食品和有机食品产业发展规划"⟩
theorem rule_0060519ef94d_62 (e : Evidence) :
    review check_0060519ef94d_62 e = .missing ↔ gap check_0060519ef94d_62 e :=
  gap_iff check_0060519ef94d_62 e
example : tests check_0060519ef94d_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四条（节选）　黑土地保护利用应当建立健全党委领导、政府主导、部门协同、属地负责、农业生产经营者实施、社会参与的机制。
建立与健全事项
-/
def check_66727f392d76_4 : Rule := ⟨.both, "黑土地保护利用", "党委领导、政府主导、部门协同、属地负责、农业生产经营者实施、社会参与的机制"⟩
theorem rule_66727f392d76_4 (e : Evidence) :
    review check_66727f392d76_4 e = .missing ↔ gap check_66727f392d76_4 e :=
  gap_iff check_66727f392d76_4 e
example : tests check_66727f392d76_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
