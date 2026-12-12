import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十五条（节选）　自贸试验区应当完善以原油为主要品种的油气储备体系，
健全或完善事项
-/
def check_908c937e56f6_25 : Rule := ⟨.improve, "自贸试验区", "以原油为主要品种的油气储备体系"⟩
theorem rule_908c937e56f6_25 (e : Evidence) :
    review check_908c937e56f6_25 e = .missing ↔ gap check_908c937e56f6_25 e :=
  gap_iff check_908c937e56f6_25 e
example : tests check_908c937e56f6_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十一条（节选）　自贸试验区应当建立适应跨境电子商务贸易特点的海关、税务、外汇、邮政等管理制度，
建立或设立事项
-/
def check_908c937e56f6_31 : Rule := ⟨.establish, "自贸试验区", "适应跨境电子商务贸易特点的海关、税务、外汇、邮政等管理制度"⟩
theorem rule_908c937e56f6_31 (e : Evidence) :
    review check_908c937e56f6_31 e = .missing ↔ gap check_908c937e56f6_31 e :=
  gap_iff check_908c937e56f6_31 e
example : tests check_908c937e56f6_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十三条（节选）　自贸试验区应当完善市场采购贸易机制，
健全或完善事项
-/
def check_908c937e56f6_33 : Rule := ⟨.improve, "自贸试验区", "市场采购贸易机制"⟩
theorem rule_908c937e56f6_33 (e : Evidence) :
    review check_908c937e56f6_33 e = .missing ↔ gap check_908c937e56f6_33 e :=
  gap_iff check_908c937e56f6_33 e
example : tests check_908c937e56f6_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十四条（节选）　自贸试验区应当制定支持外贸综合服务发展的政策措施，
制定文件
-/
def check_908c937e56f6_34 : Rule := ⟨.formulate, "自贸试验区", "支持外贸综合服务发展的政策措施"⟩
theorem rule_908c937e56f6_34 (e : Evidence) :
    review check_908c937e56f6_34 e = .missing ↔ gap check_908c937e56f6_34 e :=
  gap_iff check_908c937e56f6_34 e
example : tests check_908c937e56f6_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第五十三条（节选）　自贸试验区应当建立完善关键零部件国际国内双回路供应政策体系，
建立与健全事项
-/
def check_908c937e56f6_53 : Rule := ⟨.both, "自贸试验区", "关键零部件国际国内双回路供应政策体系"⟩
theorem rule_908c937e56f6_53 (e : Evidence) :
    review check_908c937e56f6_53 e = .missing ↔ gap check_908c937e56f6_53 e :=
  gap_iff check_908c937e56f6_53 e
example : tests check_908c937e56f6_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十五条（节选）　自贸试验区应当完善综合监管体系，
健全或完善事项
-/
def check_908c937e56f6_65 : Rule := ⟨.improve, "自贸试验区", "综合监管体系"⟩
theorem rule_908c937e56f6_65 (e : Evidence) :
    review check_908c937e56f6_65 e = .missing ↔ gap check_908c937e56f6_65 e :=
  gap_iff check_908c937e56f6_65 e
example : tests check_908c937e56f6_65 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十八条（节选）　自贸试验区应当建立健全安全生产管理制度，
建立与健全事项
-/
def check_908c937e56f6_68 : Rule := ⟨.both, "自贸试验区", "安全生产管理制度"⟩
theorem rule_908c937e56f6_68 (e : Evidence) :
    review check_908c937e56f6_68 e = .missing ↔ gap check_908c937e56f6_68 e :=
  gap_iff check_908c937e56f6_68 e
example : tests check_908c937e56f6_68 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十九条（节选）　自贸试验区应当完善知识产权综合管理体制和知识产权公共服务体系，
健全或完善事项
-/
def check_908c937e56f6_69 : Rule := ⟨.improve, "自贸试验区", "知识产权综合管理体制和知识产权公共服务体系"⟩
theorem rule_908c937e56f6_69 (e : Evidence) :
    review check_908c937e56f6_69 e = .missing ↔ gap check_908c937e56f6_69 e :=
  gap_iff check_908c937e56f6_69 e
example : tests check_908c937e56f6_69 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第七十条（节选）　自贸试验区应当健全国际商事纠纷多元化解决机制，
健全或完善事项
-/
def check_908c937e56f6_70 : Rule := ⟨.improve, "自贸试验区", "国际商事纠纷多元化解决机制"⟩
theorem rule_908c937e56f6_70 (e : Evidence) :
    review check_908c937e56f6_70 e = .missing ↔ gap check_908c937e56f6_70 e :=
  gap_iff check_908c937e56f6_70 e
example : tests check_908c937e56f6_70 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十三条（节选）　义乌试验区应当完善流动人口动态管理机制，
健全或完善事项
-/
def check_f257573178d3_33 : Rule := ⟨.improve, "义乌试验区", "流动人口动态管理机制"⟩
theorem rule_f257573178d3_33 (e : Evidence) :
    review check_f257573178d3_33 e = .missing ↔ gap check_f257573178d3_33 e :=
  gap_iff check_f257573178d3_33 e
example : tests check_f257573178d3_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十五条（节选）　义乌试验区应当完善公共信用信息管理制度，
健全或完善事项
-/
def check_f257573178d3_35 : Rule := ⟨.improve, "义乌试验区", "公共信用信息管理制度"⟩
theorem rule_f257573178d3_35 (e : Evidence) :
    review check_f257573178d3_35 e = .missing ↔ gap check_f257573178d3_35 e :=
  gap_iff check_f257573178d3_35 e
example : tests check_f257573178d3_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第十五条（节选）　省卫生健康、中医药等部门应当完善中医药治未病服务体系，
健全或完善事项
-/
def check_baf7d672ccde_15 : Rule := ⟨.improve, "省卫生健康、中医药等部门", "中医药治未病服务体系"⟩
theorem rule_baf7d672ccde_15 (e : Evidence) :
    review check_baf7d672ccde_15 e = .missing ↔ gap check_baf7d672ccde_15 e :=
  gap_iff check_baf7d672ccde_15 e
example : tests check_baf7d672ccde_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第十八条（节选）　乡镇人民代表大会应当制定大会议事规则，
制定文件
-/
def check_9b4fa6d2f573_18 : Rule := ⟨.formulate, "乡镇人民代表大会", "大会议事规则"⟩
theorem rule_9b4fa6d2f573_18 (e : Evidence) :
    review check_9b4fa6d2f573_18 e = .missing ↔ gap check_9b4fa6d2f573_18 e :=
  gap_iff check_9b4fa6d2f573_18 e
example : tests check_9b4fa6d2f573_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十三条（节选）　主席团应当制定财政预算执行监督和决算监督制度，
制定文件
-/
def check_9b4fa6d2f573_33 : Rule := ⟨.formulate, "主席团", "财政预算执行监督和决算监督制度"⟩
theorem rule_9b4fa6d2f573_33 (e : Evidence) :
    review check_9b4fa6d2f573_33 e = .missing ↔ gap check_9b4fa6d2f573_33 e :=
  gap_iff check_9b4fa6d2f573_33 e
example : tests check_9b4fa6d2f573_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第六条（节选）　生产者应当建立健全产品质量管理制度，
建立与健全事项
-/
def check_1987789056d3_6 : Rule := ⟨.both, "生产者", "产品质量管理制度"⟩
theorem rule_1987789056d3_6 (e : Evidence) :
    review check_1987789056d3_6 e = .missing ↔ gap check_1987789056d3_6 e :=
  gap_iff check_1987789056d3_6 e
example : tests check_1987789056d3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十八条（节选）　对重点办理的代表建议、批评和意见，省人民代表大会有关专门委员会应当制定督办工作方案，
制定文件
-/
def check_79caa0aa885c_38 : Rule := ⟨.formulate, "对重点办理的代表建议、批评和意见，省人民代表大会有关专门委员会", "督办工作方案"⟩
theorem rule_79caa0aa885c_38 (e : Evidence) :
    review check_79caa0aa885c_38 e = .missing ↔ gap check_79caa0aa885c_38 e :=
  gap_iff check_79caa0aa885c_38 e
example : tests check_79caa0aa885c_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十一条（节选）　知识产权、市场监督管理、司法行政等部门和司法机关，应当建立健全登记信息共享、证据互认等协同机制，
建立与健全事项
-/
def check_fd3f4ddfd8a6_51 : Rule := ⟨.both, "知识产权、市场监督管理、司法行政等部门和司法机关，", "登记信息共享、证据互认等协同机制"⟩
theorem rule_fd3f4ddfd8a6_51 (e : Evidence) :
    review check_fd3f4ddfd8a6_51 e = .missing ↔ gap check_fd3f4ddfd8a6_51 e :=
  gap_iff check_fd3f4ddfd8a6_51 e
example : tests check_fd3f4ddfd8a6_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十九条（节选）　省财政、税务主管部门应当健全票据管理服务平台，
健全或完善事项
-/
def check_fd3f4ddfd8a6_59 : Rule := ⟨.improve, "省财政、税务主管部门", "票据管理服务平台"⟩
theorem rule_fd3f4ddfd8a6_59 (e : Evidence) :
    review check_fd3f4ddfd8a6_59 e = .missing ↔ gap check_fd3f4ddfd8a6_59 e :=
  gap_iff check_fd3f4ddfd8a6_59 e
example : tests check_fd3f4ddfd8a6_59 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十七条（节选）　人民法院、人民检察院应当建立公正高效的诉讼服务体系，
建立或设立事项
-/
def check_fd3f4ddfd8a6_87 : Rule := ⟨.establish, "人民法院、人民检察院", "公正高效的诉讼服务体系"⟩
theorem rule_fd3f4ddfd8a6_87 (e : Evidence) :
    review check_fd3f4ddfd8a6_87 e = .missing ↔ gap check_fd3f4ddfd8a6_87 e :=
  gap_iff check_fd3f4ddfd8a6_87 e
example : tests check_fd3f4ddfd8a6_87 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第二十九条（节选）　省经济和信息化、发展改革、科学技术等部门应当将符合条件的中小微企业产品纳入创新产品推荐目录，
纳入或列入事项
-/
def check_11feac31dc92_29 : Rule := ⟨.includeIn "创新产品推荐目录", "省经济和信息化、发展改革、科学技术等部门", "符合条件的中小微企业产品"⟩
theorem rule_11feac31dc92_29 (e : Evidence) :
    review check_11feac31dc92_29 e = .missing ↔ gap check_11feac31dc92_29 e :=
  gap_iff check_11feac31dc92_29 e
example : tests check_11feac31dc92_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第六十三条（节选）　省经济和信息化主管部门应当建立健全中小微企业发展环境评估指标体系，
建立与健全事项
-/
def check_11feac31dc92_63 : Rule := ⟨.both, "省经济和信息化主管部门", "中小微企业发展环境评估指标体系"⟩
theorem rule_11feac31dc92_63 (e : Evidence) :
    review check_11feac31dc92_63 e = .missing ↔ gap check_11feac31dc92_63 e :=
  gap_iff check_11feac31dc92_63 e
example : tests check_11feac31dc92_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十五条（节选）　水泥、预拌混凝土和预拌砂浆生产企业应当建立健全质量控制体系，
建立与健全事项
-/
def check_dfafabc849dc_15 : Rule := ⟨.both, "水泥、预拌混凝土和预拌砂浆生产企业", "质量控制体系"⟩
theorem rule_dfafabc849dc_15 (e : Evidence) :
    review check_dfafabc849dc_15 e = .missing ↔ gap check_dfafabc849dc_15 e :=
  gap_iff check_dfafabc849dc_15 e
example : tests check_dfafabc849dc_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第十四条（节选）　国家机关、企业事业单位和社会团体等应当建立健全全民健身活动组织，
建立与健全事项
-/
def check_b7d210d21da6_14 : Rule := ⟨.both, "国家机关、企业事业单位和社会团体等", "全民健身活动组织"⟩
theorem rule_b7d210d21da6_14 (e : Evidence) :
    review check_b7d210d21da6_14 e = .missing ↔ gap check_b7d210d21da6_14 e :=
  gap_iff check_b7d210d21da6_14 e
example : tests check_b7d210d21da6_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十条（节选）　公共数据主管部门、公共管理和服务机构应当建立健全数据全流程质量管控体系，
建立与健全事项
-/
def check_45e0a4ea979f_20 : Rule := ⟨.both, "公共数据主管部门、公共管理和服务机构", "数据全流程质量管控体系"⟩
theorem rule_45e0a4ea979f_20 (e : Evidence) :
    review check_45e0a4ea979f_20 e = .missing ↔ gap check_45e0a4ea979f_20 e :=
  gap_iff check_45e0a4ea979f_20 e
example : tests check_45e0a4ea979f_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第三条（节选）　各级人民政府是本行政区域公共文化服务的责任主体，应当将公共文化服务工作纳入政府目标责任考核。
纳入或列入事项
-/
def check_32640ccc1c9a_3 : Rule := ⟨.includeIn "政府目标责任考核", "各级人民政府是本行政区域公共文化服务的责任主体，", "公共文化服务工作"⟩
theorem rule_32640ccc1c9a_3 (e : Evidence) :
    review check_32640ccc1c9a_3 e = .missing ↔ gap check_32640ccc1c9a_3 e :=
  gap_iff check_32640ccc1c9a_3 e
example : tests check_32640ccc1c9a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十三条（节选）　公安机关应当建立健全辅警行为规范、考勤考核、奖励激励等管理制度，
建立与健全事项
-/
def check_27ae4f0e088d_33 : Rule := ⟨.both, "公安机关", "辅警行为规范、考勤考核、奖励激励等管理制度"⟩
theorem rule_27ae4f0e088d_33 (e : Evidence) :
    review check_27ae4f0e088d_33 e = .missing ↔ gap check_27ae4f0e088d_33 e :=
  gap_iff check_27ae4f0e088d_33 e
example : tests check_27ae4f0e088d_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第四条（节选）　县级以上人民政府应当将公益林建设、保护和管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2aee70f4b30d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "公益林建设、保护和管理"⟩
theorem rule_2aee70f4b30d_4 (e : Evidence) :
    review check_2aee70f4b30d_4 e = .missing ↔ gap check_2aee70f4b30d_4 e :=
  gap_iff check_2aee70f4b30d_4 e
example : tests check_2aee70f4b30d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十九条（节选）　受赠人应当建立捐赠财产使用管理制度，
建立或设立事项
-/
def check_2e8ccd247d08_19 : Rule := ⟨.establish, "受赠人", "捐赠财产使用管理制度"⟩
theorem rule_2e8ccd247d08_19 (e : Evidence) :
    review check_2e8ccd247d08_19 e = .missing ↔ gap check_2e8ccd247d08_19 e :=
  gap_iff check_2e8ccd247d08_19 e
example : tests check_2e8ccd247d08_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十七条（节选）　编制规划应当健全公众参与机制，
健全或完善事项
-/
def check_df5b44209454_17 : Rule := ⟨.improve, "编制规划", "公众参与机制"⟩
theorem rule_df5b44209454_17 (e : Evidence) :
    review check_df5b44209454_17 e = .missing ↔ gap check_df5b44209454_17 e :=
  gap_iff check_df5b44209454_17 e
example : tests check_df5b44209454_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十八条（节选）　编制规划应当健全专家咨询论证制度，
健全或完善事项
-/
def check_df5b44209454_18 : Rule := ⟨.improve, "编制规划", "专家咨询论证制度"⟩
theorem rule_df5b44209454_18 (e : Evidence) :
    review check_df5b44209454_18 e = .missing ↔ gap check_df5b44209454_18 e :=
  gap_iff check_df5b44209454_18 e
example : tests check_df5b44209454_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第四条（节选）　省、设区的市应当编制哲学社会科学发展专项规划，
编制文件
-/
def check_847150fa57fb_4 : Rule := ⟨.compile, "省、设区的市", "哲学社会科学发展专项规划"⟩
theorem rule_847150fa57fb_4 (e : Evidence) :
    review check_847150fa57fb_4 e = .missing ↔ gap check_847150fa57fb_4 e :=
  gap_iff check_847150fa57fb_4 e
example : tests check_847150fa57fb_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第十三条（节选）　省、设区的市人民政府生态环境、环境卫生、应急管理等主管部门，应当建立健全固体废物利用、处置调度机制，
建立与健全事项
-/
def check_309bb9be6370_13 : Rule := ⟨.both, "省、设区的市人民政府生态环境、环境卫生、应急管理等主管部门，", "固体废物利用、处置调度机制"⟩
theorem rule_309bb9be6370_13 (e : Evidence) :
    review check_309bb9be6370_13 e = .missing ↔ gap check_309bb9be6370_13 e :=
  gap_iff check_309bb9be6370_13 e
example : tests check_309bb9be6370_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十四条（节选）　国家工作人员的教育培训主管部门应当将国防教育纳入培训计划；
纳入或列入事项
-/
def check_f85d4123949c_14 : Rule := ⟨.includeIn "培训计划", "国家工作人员的教育培训主管部门", "国防教育"⟩
theorem rule_f85d4123949c_14 (e : Evidence) :
    review check_f85d4123949c_14 e = .missing ↔ gap check_f85d4123949c_14 e :=
  gap_iff check_f85d4123949c_14 e
example : tests check_f85d4123949c_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十条（节选）　省、设区的市地方金融监督管理（工作）部门应当建立地方金融组织信息公示制度，
建立或设立事项
-/
def check_2aa226d2ee0f_10 : Rule := ⟨.establish, "省、设区的市地方金融监督管理（工作）部门", "地方金融组织信息公示制度"⟩
theorem rule_2aa226d2ee0f_10 (e : Evidence) :
    review check_2aa226d2ee0f_10 e = .missing ↔ gap check_2aa226d2ee0f_10 e :=
  gap_iff check_2aa226d2ee0f_10 e
example : tests check_2aa226d2ee0f_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十七条（节选）　地方金融组织为债务性融资业务产品发行提供服务的，应当建立投资者适当性制度，
建立或设立事项
-/
def check_2aa226d2ee0f_17 : Rule := ⟨.establish, "地方金融组织为债务性融资业务产品发行提供服务的，", "投资者适当性制度"⟩
theorem rule_2aa226d2ee0f_17 (e : Evidence) :
    review check_2aa226d2ee0f_17 e = .missing ↔ gap check_2aa226d2ee0f_17 e :=
  gap_iff check_2aa226d2ee0f_17 e
example : tests check_2aa226d2ee0f_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第五条（节选）　城市、县人民政府应当建立健全城市景观风貌规划设计和管理的专家和社会公众参与制度。
建立与健全事项
-/
def check_13650b78b3d6_5 : Rule := ⟨.both, "城市、县人民政府", "城市景观风貌规划设计和管理的专家和社会公众参与制度"⟩
theorem rule_13650b78b3d6_5 (e : Evidence) :
    review check_13650b78b3d6_5 e = .missing ↔ gap check_13650b78b3d6_5 e :=
  gap_iff check_13650b78b3d6_5 e
example : tests check_13650b78b3d6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十二条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当建立大气环境违法行为通报制度，
建立或设立事项
-/
def check_54f0da2e9810_22 : Rule := ⟨.establish, "生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", "大气环境违法行为通报制度"⟩
theorem rule_54f0da2e9810_22 (e : Evidence) :
    review check_54f0da2e9810_22 e = .missing ↔ gap check_54f0da2e9810_22 e :=
  gap_iff check_54f0da2e9810_22 e
example : tests check_54f0da2e9810_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十三条（节选）　县级以上人民政府及其公安、民政等部门和人民法院、人民检察院等应当建立健全预防和制止家庭暴力工作机制，
建立与健全事项
-/
def check_a5c2b52a8d2a_43 : Rule := ⟨.both, "县级以上人民政府及其公安、民政等部门和人民法院、人民检察院等", "预防和制止家庭暴力工作机制"⟩
theorem rule_a5c2b52a8d2a_43 (e : Evidence) :
    review check_a5c2b52a8d2a_43 e = .missing ↔ gap check_a5c2b52a8d2a_43 e :=
  gap_iff check_a5c2b52a8d2a_43 e
example : tests check_a5c2b52a8d2a_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十八条（节选）　幼儿园应当建立幼儿园与家长联系的制度，
建立或设立事项
-/
def check_0c1cdcfae74b_38 : Rule := ⟨.establish, "幼儿园", "幼儿园与家长联系的制度"⟩
theorem rule_0c1cdcfae74b_38 (e : Evidence) :
    review check_0c1cdcfae74b_38 e = .missing ↔ gap check_0c1cdcfae74b_38 e :=
  gap_iff check_0c1cdcfae74b_38 e
example : tests check_0c1cdcfae74b_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第八条（节选）　宗教院校应当建立健全各项规章制度，
建立与健全事项
-/
def check_438661073c0e_8 : Rule := ⟨.both, "宗教院校", "各项规章制度"⟩
theorem rule_438661073c0e_8 (e : Evidence) :
    review check_438661073c0e_8 e = .missing ↔ gap check_438661073c0e_8 e :=
  gap_iff check_438661073c0e_8 e
example : tests check_438661073c0e_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十二条（节选）　各级地方总工会应当建立健全工会法律援助工作机制，
建立与健全事项
-/
def check_685ed0246023_22 : Rule := ⟨.both, "各级地方总工会", "工会法律援助工作机制"⟩
theorem rule_685ed0246023_22 (e : Evidence) :
    review check_685ed0246023_22 e = .missing ↔ gap check_685ed0246023_22 e :=
  gap_iff check_685ed0246023_22 e
example : tests check_685ed0246023_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十六条（节选）　工会应当建立联系广泛、服务职工的工作体系，
建立或设立事项
-/
def check_685ed0246023_26 : Rule := ⟨.establish, "工会", "联系广泛、服务职工的工作体系"⟩
theorem rule_685ed0246023_26 (e : Evidence) :
    review check_685ed0246023_26 e = .missing ↔ gap check_685ed0246023_26 e :=
  gap_iff check_685ed0246023_26 e
example : tests check_685ed0246023_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十条（节选）　国有企业、集体企业、事业单位应当建立以职工代表大会为基本形式的民主管理制度。
建立或设立事项
-/
def check_685ed0246023_30 : Rule := ⟨.establish, "国有企业、集体企业、事业单位", "以职工代表大会为基本形式的民主管理制度"⟩
theorem rule_685ed0246023_30 (e : Evidence) :
    review check_685ed0246023_30 e = .missing ↔ gap check_685ed0246023_30 e :=
  gap_iff check_685ed0246023_30 e
example : tests check_685ed0246023_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十一条（节选）　省、设区的市、县（市、区）应当建立健全劳动人事争议调处化解机制。
建立与健全事项
-/
def check_685ed0246023_31 : Rule := ⟨.both, "省、设区的市、县（市、区）", "劳动人事争议调处化解机制"⟩
theorem rule_685ed0246023_31 (e : Evidence) :
    review check_685ed0246023_31 e = .missing ↔ gap check_685ed0246023_31 e :=
  gap_iff check_685ed0246023_31 e
example : tests check_685ed0246023_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第七条（节选）　村民委员会应当设立人民调解委员会，
建立或设立事项
-/
def check_d911870738d1_7 : Rule := ⟨.establish, "村民委员会", "人民调解委员会"⟩
theorem rule_d911870738d1_7 (e : Evidence) :
    review check_d911870738d1_7 e = .missing ↔ gap check_d911870738d1_7 e :=
  gap_iff check_d911870738d1_7 e
example : tests check_d911870738d1_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十七条（节选）　村应当建立村务档案。
建立或设立事项
-/
def check_d911870738d1_37 : Rule := ⟨.establish, "村", "村务档案"⟩
theorem rule_d911870738d1_37 (e : Evidence) :
    review check_d911870738d1_37 e = .missing ↔ gap check_d911870738d1_37 e :=
  gap_iff check_d911870738d1_37 e
example : tests check_d911870738d1_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第九条（节选）　经营者提供可能危及人身安全的游乐服务的，应当建立安全管理制度和应急预案，
建立或设立事项
-/
def check_6e24f15f4f76_9 : Rule := ⟨.establish, "经营者提供可能危及人身安全的游乐服务的，", "安全管理制度和应急预案"⟩
theorem rule_6e24f15f4f76_9 (e : Evidence) :
    review check_6e24f15f4f76_9 e = .missing ↔ gap check_6e24f15f4f76_9 e :=
  gap_iff check_6e24f15f4f76_9 e
example : tests check_6e24f15f4f76_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十二条（节选）　矿山开采必须编制作业规程，
编制文件
-/
def check_faaa796157c7_12 : Rule := ⟨.compile, "矿山开采", "作业规程"⟩
theorem rule_faaa796157c7_12 (e : Evidence) :
    review check_faaa796157c7_12 e = .missing ↔ gap check_faaa796157c7_12 e :=
  gap_iff check_faaa796157c7_12 e
example : tests check_faaa796157c7_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十三条（节选）　矿山企业对地表陷落区、排土场、矸石山、尾矿库必须建立检查、维护制度。
建立或设立事项
-/
def check_faaa796157c7_23 : Rule := ⟨.establish, "矿山企业对地表陷落区、排土场、矸石山、尾矿库", "检查、维护制度"⟩
theorem rule_faaa796157c7_23 (e : Evidence) :
    review check_faaa796157c7_23 e = .missing ↔ gap check_faaa796157c7_23 e :=
  gap_iff check_faaa796157c7_23 e
example : tests check_faaa796157c7_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二十条（节选）　被审计单位以及有关主管机关、单位应当建立常态化审计数据报送机制，
建立或设立事项
-/
def check_0c47ceb99515_20 : Rule := ⟨.establish, "被审计单位以及有关主管机关、单位", "常态化审计数据报送机制"⟩
theorem rule_0c47ceb99515_20 (e : Evidence) :
    review check_0c47ceb99515_20 e = .missing ↔ gap check_0c47ceb99515_20 e :=
  gap_iff check_0c47ceb99515_20 e
example : tests check_0c47ceb99515_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三十七条（节选）　审计机关应当建立健全审计结果通报和公布制度，
建立与健全事项
-/
def check_0c47ceb99515_37 : Rule := ⟨.both, "审计机关", "审计结果通报和公布制度"⟩
theorem rule_0c47ceb99515_37 (e : Evidence) :
    review check_0c47ceb99515_37 e = .missing ↔ gap check_0c47ceb99515_37 e :=
  gap_iff check_0c47ceb99515_37 e
example : tests check_0c47ceb99515_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三十九条（节选）　县（市、区）应当建立健全社会治安综合治理机构运行管理机制，
建立与健全事项
-/
def check_444d655d7443_39 : Rule := ⟨.both, "县（市、区）", "社会治安综合治理机构运行管理机制"⟩
theorem rule_444d655d7443_39 (e : Evidence) :
    review check_444d655d7443_39 e = .missing ↔ gap check_444d655d7443_39 e :=
  gap_iff check_444d655d7443_39 e
example : tests check_444d655d7443_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十一条（节选）　广播电视台（站）应当建立健全播放节目的先审后播、重播重审的审查制度，
建立与健全事项
-/
def check_572cf33c114c_21 : Rule := ⟨.both, "广播电视台（站）", "播放节目的先审后播、重播重审的审查制度"⟩
theorem rule_572cf33c114c_21 (e : Evidence) :
    review check_572cf33c114c_21 e = .missing ↔ gap check_572cf33c114c_21 e :=
  gap_iff check_572cf33c114c_21 e
example : tests check_572cf33c114c_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府应当制定房屋使用安全应急处置预案，
制定文件
-/
def check_3386188d33d6_27 : Rule := ⟨.formulate, "设区的市、县（市、区）人民政府", "房屋使用安全应急处置预案"⟩
theorem rule_3386188d33d6_27 (e : Evidence) :
    review check_3386188d33d6_27 e = .missing ↔ gap check_3386188d33d6_27 e :=
  gap_iff check_3386188d33d6_27 e
example : tests check_3386188d33d6_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十条（节选）　新闻出版广播电视、民航、公众移动通信等设置、使用无线电台（站）较多的单位，应当建立健全无线电台（站）具体管理制度，
建立与健全事项
-/
def check_733d5bc98035_10 : Rule := ⟨.both, "新闻出版广播电视、民航、公众移动通信等设置、使用无线电台（站）较多的单位，", "无线电台（站）具体管理制度"⟩
theorem rule_733d5bc98035_10 (e : Evidence) :
    review check_733d5bc98035_10 e = .missing ↔ gap check_733d5bc98035_10 e :=
  gap_iff check_733d5bc98035_10 e
example : tests check_733d5bc98035_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十四条（节选）　学校、幼儿园应当建立以校长、园长为第一责任人的未成年人保护工作体系，
建立或设立事项
-/
def check_ccccba7c81f0_14 : Rule := ⟨.establish, "学校、幼儿园", "以校长、园长为第一责任人的未成年人保护工作体系"⟩
theorem rule_ccccba7c81f0_14 (e : Evidence) :
    review check_ccccba7c81f0_14 e = .missing ↔ gap check_ccccba7c81f0_14 e :=
  gap_iff check_ccccba7c81f0_14 e
example : tests check_ccccba7c81f0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三十一条（节选）　省、设区的市标准化主管部门应当建立地方标准实施信息反馈和评估机制，
建立或设立事项
-/
def check_93dc882ded32_31 : Rule := ⟨.establish, "省、设区的市标准化主管部门", "地方标准实施信息反馈和评估机制"⟩
theorem rule_93dc882ded32_31 (e : Evidence) :
    review check_93dc882ded32_31 e = .missing ↔ gap check_93dc882ded32_31 e :=
  gap_iff check_93dc882ded32_31 e
example : tests check_93dc882ded32_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十九条（节选）　国家档案馆应当建立档案数字资源存储、检测、备份、迁移、恢复等工作机制，
建立或设立事项
-/
def check_d499ecdbddb1_39 : Rule := ⟨.establish, "国家档案馆", "档案数字资源存储、检测、备份、迁移、恢复等工作机制"⟩
theorem rule_d499ecdbddb1_39 (e : Evidence) :
    review check_d499ecdbddb1_39 e = .missing ↔ gap check_d499ecdbddb1_39 e :=
  gap_iff check_d499ecdbddb1_39 e
example : tests check_d499ecdbddb1_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十条（节选）　森林跨行政区域的，毗邻的人民政府应当建立森林消防联防制度，
建立或设立事项
-/
def check_d5c92af4539d_10 : Rule := ⟨.establish, "森林跨行政区域的，毗邻的人民政府", "森林消防联防制度"⟩
theorem rule_d5c92af4539d_10 (e : Evidence) :
    review check_d5c92af4539d_10 e = .missing ↔ gap check_d5c92af4539d_10 e :=
  gap_iff check_d5c92af4539d_10 e
example : tests check_d5c92af4539d_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第十二条（节选）　省、市、县（市、区）应当建立公益性康复机构。
建立或设立事项
-/
def check_b8ea50ba8504_12 : Rule := ⟨.establish, "省、市、县（市、区）", "公益性康复机构"⟩
theorem rule_b8ea50ba8504_12 (e : Evidence) :
    review check_b8ea50ba8504_12 e = .missing ↔ gap check_b8ea50ba8504_12 e :=
  gap_iff check_b8ea50ba8504_12 e
example : tests check_b8ea50ba8504_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十九条（节选）　设区的市、县（市、区）、乡镇人民代表大会举行会议时，应当制定民生实事项目票决具体办法，
制定文件
-/
def check_c7aa86c76a68_19 : Rule := ⟨.formulate, "设区的市、县（市、区）、乡镇人民代表大会举行会议时，", "民生实事项目票决具体办法"⟩
theorem rule_c7aa86c76a68_19 (e : Evidence) :
    review check_c7aa86c76a68_19 e = .missing ↔ gap check_c7aa86c76a68_19 e :=
  gap_iff check_c7aa86c76a68_19 e
example : tests check_c7aa86c76a68_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十一条（节选）　设区的市、县（市、区）、乡镇人民政府应当建立健全民生实事项目实施情况评估制度和财政资金监督管理制度，
建立与健全事项
-/
def check_c7aa86c76a68_21 : Rule := ⟨.both, "设区的市、县（市、区）、乡镇人民政府", "民生实事项目实施情况评估制度和财政资金监督管理制度"⟩
theorem rule_c7aa86c76a68_21 (e : Evidence) :
    review check_c7aa86c76a68_21 e = .missing ↔ gap check_c7aa86c76a68_21 e :=
  gap_iff check_c7aa86c76a68_21 e
example : tests check_c7aa86c76a68_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十三条（节选）　设区的市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团应当将民生实事项目实施情况列入年度监督工作计划，
纳入或列入事项
-/
def check_c7aa86c76a68_23 : Rule := ⟨.includeIn "年度监督工作计划", "设区的市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团", "民生实事项目实施情况"⟩
theorem rule_c7aa86c76a68_23 (e : Evidence) :
    review check_c7aa86c76a68_23 e = .missing ↔ gap check_c7aa86c76a68_23 e :=
  gap_iff check_c7aa86c76a68_23 e
example : tests check_c7aa86c76a68_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十八条（节选）　县级以上气象主管机构及其所属的气象台站应当完善灾害性天气的监测、预报系统，
健全或完善事项
-/
def check_97c2d006f5e4_18 : Rule := ⟨.improve, "县级以上气象主管机构及其所属的气象台站", "灾害性天气的监测、预报系统"⟩
theorem rule_97c2d006f5e4_18 (e : Evidence) :
    review check_97c2d006f5e4_18 e = .missing ↔ gap check_97c2d006f5e4_18 e :=
  gap_iff check_97c2d006f5e4_18 e
example : tests check_97c2d006f5e4_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第十三条（节选）　具备条件的地区，公安机关和海事管理机构、交通运输主管部门应当建立相关信息共享机制。
建立或设立事项
-/
def check_b99909327e05_13 : Rule := ⟨.establish, "具备条件的地区，公安机关和海事管理机构、交通运输主管部门", "相关信息共享机制"⟩
theorem rule_b99909327e05_13 (e : Evidence) :
    review check_b99909327e05_13 e = .missing ↔ gap check_b99909327e05_13 e :=
  gap_iff check_b99909327e05_13 e
example : tests check_b99909327e05_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十五条（节选）　各级人民政府、水行政主管部门和其他水利工程主管部门应当建立健全监督检查制度，
建立与健全事项
-/
def check_5235ea733c1f_35 : Rule := ⟨.both, "各级人民政府、水行政主管部门和其他水利工程主管部门", "监督检查制度"⟩
theorem rule_5235ea733c1f_35 (e : Evidence) :
    review check_5235ea733c1f_35 e = .missing ↔ gap check_5235ea733c1f_35 e :=
  gap_iff check_5235ea733c1f_35 e
example : tests check_5235ea733c1f_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三十条（节选）　设区的市、县（市）人民政府应当将建设工程渣土专用处置场地的建设纳入城市市容环境卫生事业发展规划，
纳入或列入事项
-/
def check_db26658be02c_30 : Rule := ⟨.includeIn "城市市容环境卫生事业发展规划", "设区的市、县（市）人民政府", "建设工程渣土专用处置场地的建设"⟩
theorem rule_db26658be02c_30 (e : Evidence) :
    review check_db26658be02c_30 e = .missing ↔ gap check_db26658be02c_30 e :=
  gap_iff check_db26658be02c_30 e
example : tests check_db26658be02c_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第十七条（节选）　县级以上人民政府水行政主管部门及其直属的水文机构与自然资源、生态环境、交通运输、气象、电力等部门，应当建立水文信息、监测资料共享制度，
建立或设立事项
-/
def check_611dfddf80fa_17 : Rule := ⟨.establish, "县级以上人民政府水行政主管部门及其直属的水文机构与自然资源、生态环境、交通运输、气象、电力等部门，", "水文信息、监测资料共享制度"⟩
theorem rule_611dfddf80fa_17 (e : Evidence) :
    review check_611dfddf80fa_17 e = .missing ↔ gap check_611dfddf80fa_17 e :=
  gap_iff check_611dfddf80fa_17 e
example : tests check_611dfddf80fa_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十一条（节选）　排放工业废水的排污单位、城镇污水集中处理设施的运营单位应当建立水污染防治设施运行管理制度，
建立或设立事项
-/
def check_f995474ca4e9_41 : Rule := ⟨.establish, "排放工业废水的排污单位、城镇污水集中处理设施的运营单位", "水污染防治设施运行管理制度"⟩
theorem rule_f995474ca4e9_41 (e : Evidence) :
    review check_f995474ca4e9_41 e = .missing ↔ gap check_f995474ca4e9_41 e :=
  gap_iff check_f995474ca4e9_41 e
example : tests check_f995474ca4e9_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十六条（节选）　清淤疏浚工程应当制定作业方案，
制定文件
-/
def check_0f4c5c2f849f_36 : Rule := ⟨.formulate, "清淤疏浚工程", "作业方案"⟩
theorem rule_0f4c5c2f849f_36 (e : Evidence) :
    review check_0f4c5c2f849f_36 e = .missing ↔ gap check_0f4c5c2f849f_36 e :=
  gap_iff check_0f4c5c2f849f_36 e
example : tests check_0f4c5c2f849f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十七条（节选）　设区的市、县（市、区）水行政主管部门应当编制本行政区域内的河湖保洁实施方案，
编制文件
-/
def check_0f4c5c2f849f_37 : Rule := ⟨.compile, "设区的市、县（市、区）水行政主管部门", "本行政区域内的河湖保洁实施方案"⟩
theorem rule_0f4c5c2f849f_37 (e : Evidence) :
    review check_0f4c5c2f849f_37 e = .missing ↔ gap check_0f4c5c2f849f_37 e :=
  gap_iff check_0f4c5c2f849f_37 e
example : tests check_0f4c5c2f849f_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十九条（节选）　县级以上人民政府海洋主管部门应当建立海域使用情况监测、统计制度，
建立或设立事项
-/
def check_9f30a973ea2c_39 : Rule := ⟨.establish, "县级以上人民政府海洋主管部门", "海域使用情况监测、统计制度"⟩
theorem rule_9f30a973ea2c_39 (e : Evidence) :
    review check_9f30a973ea2c_39 e = .missing ↔ gap check_9f30a973ea2c_39 e :=
  gap_iff check_9f30a973ea2c_39 e
example : tests check_9f30a973ea2c_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十四条（节选）　海塘管理机构应当建立健全海塘日常维护、安全监测、应急处置等管理制度，
建立与健全事项
-/
def check_6ee22d207577_24 : Rule := ⟨.both, "海塘管理机构", "海塘日常维护、安全监测、应急处置等管理制度"⟩
theorem rule_6ee22d207577_24 (e : Evidence) :
    review check_6ee22d207577_24 e = .missing ↔ gap check_6ee22d207577_24 e :=
  gap_iff check_6ee22d207577_24 e
example : tests check_6ee22d207577_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十三条（节选）　省和沿海设区的市、县（市、区）人民政府应当建立健全海洋资源开发保护制度，
建立与健全事项
-/
def check_b83d6c81f783_43 : Rule := ⟨.both, "省和沿海设区的市、县（市、区）人民政府", "海洋资源开发保护制度"⟩
theorem rule_b83d6c81f783_43 (e : Evidence) :
    review check_b83d6c81f783_43 e = .missing ↔ gap check_b83d6c81f783_43 e :=
  gap_iff check_b83d6c81f783_43 e
example : tests check_b83d6c81f783_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十八条（节选）　沿海设区的市、县（市、区）人民政府应当建立外来物种联防联控机制，
建立或设立事项
-/
def check_b83d6c81f783_48 : Rule := ⟨.establish, "沿海设区的市、县（市、区）人民政府", "外来物种联防联控机制"⟩
theorem rule_b83d6c81f783_48 (e : Evidence) :
    review check_b83d6c81f783_48 e = .missing ↔ gap check_b83d6c81f783_48 e :=
  gap_iff check_b83d6c81f783_48 e
example : tests check_b83d6c81f783_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十二条（节选）　科技、司法行政等部门应当将消防知识和消防法律、法规纳入科普、普法教育内容。
纳入或列入事项
-/
def check_3c86310b273e_42 : Rule := ⟨.includeIn "科普、普法教育内容", "科技、司法行政等部门", "消防知识和消防法律、法规"⟩
theorem rule_3c86310b273e_42 (e : Evidence) :
    review check_3c86310b273e_42 e = .missing ↔ gap check_3c86310b273e_42 e :=
  gap_iff check_3c86310b273e_42 e
example : tests check_3c86310b273e_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第十二条（节选）　爱卫会应当建立委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立或设立事项
-/
def check_798d0aa54709_12 : Rule := ⟨.establish, "爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_798d0aa54709_12 (e : Evidence) :
    review check_798d0aa54709_12 e = .missing ↔ gap check_798d0aa54709_12 e :=
  gap_iff check_798d0aa54709_12 e
example : tests check_798d0aa54709_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十条（节选）　国家机关、社会组织、企业事业单位、居民委员会、村民委员会应当建立健全本单位、本区域内部卫生管理制度，
建立与健全事项
-/
def check_798d0aa54709_40 : Rule := ⟨.both, "国家机关、社会组织、企业事业单位、居民委员会、村民委员会", "本单位、本区域内部卫生管理制度"⟩
theorem rule_798d0aa54709_40 (e : Evidence) :
    review check_798d0aa54709_40 e = .missing ↔ gap check_798d0aa54709_40 e :=
  gap_iff check_798d0aa54709_40 e
example : tests check_798d0aa54709_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第三十一条（节选）　省、设区的市人民政府应当建立应对气候变化工作机制，
建立或设立事项
-/
def check_2f965052cd82_31 : Rule := ⟨.establish, "省、设区的市人民政府", "应对气候变化工作机制"⟩
theorem rule_2f965052cd82_31 (e : Evidence) :
    review check_2f965052cd82_31 e = .missing ↔ gap check_2f965052cd82_31 e :=
  gap_iff check_2f965052cd82_31 e
example : tests check_2f965052cd82_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十九条（节选）　省、设区的市、县（市、区）应当建立健全生态环境保护考核体系，
建立与健全事项
-/
def check_2f965052cd82_59 : Rule := ⟨.both, "省、设区的市、县（市、区）", "生态环境保护考核体系"⟩
theorem rule_2f965052cd82_59 (e : Evidence) :
    review check_2f965052cd82_59 e = .missing ↔ gap check_2f965052cd82_59 e :=
  gap_iff check_2f965052cd82_59 e
example : tests check_2f965052cd82_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第二十一条（节选）　市场监督管理、公安机关交通管理、交通运输、综合行政执法、消防救援等部门应当建立健全执法协作和信息共享机制，
建立与健全事项
-/
def check_a30362540735_21 : Rule := ⟨.both, "市场监督管理、公安机关交通管理、交通运输、综合行政执法、消防救援等部门", "执法协作和信息共享机制"⟩
theorem rule_a30362540735_21 (e : Evidence) :
    review check_a30362540735_21 e = .missing ↔ gap check_a30362540735_21 e :=
  gap_iff check_a30362540735_21 e
example : tests check_a30362540735_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十八条（节选）　文字、视听、音乐、美术等作品的网络服务提供者应当建立健全互联网著作权保护机制，
建立与健全事项
-/
def check_d649c9985651_38 : Rule := ⟨.both, "文字、视听、音乐、美术等作品的网络服务提供者", "互联网著作权保护机制"⟩
theorem rule_d649c9985651_38 (e : Evidence) :
    review check_d649c9985651_38 e = .missing ↔ gap check_d649c9985651_38 e :=
  gap_iff check_d649c9985651_38 e
example : tests check_d649c9985651_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十四条（节选）　省人民政府价格主管部门应当完善养老机构的服务收费定价机制。
健全或完善事项
-/
def check_cc537830a43c_24 : Rule := ⟨.improve, "省人民政府价格主管部门", "养老机构的服务收费定价机制"⟩
theorem rule_cc537830a43c_24 (e : Evidence) :
    review check_cc537830a43c_24 e = .missing ↔ gap check_cc537830a43c_24 e :=
  gap_iff check_cc537830a43c_24 e
example : tests check_cc537830a43c_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第四十九条（节选）　民政部门应当建立养老机构诚信档案，
建立或设立事项
-/
def check_cc537830a43c_49 : Rule := ⟨.establish, "民政部门", "养老机构诚信档案"⟩
theorem rule_cc537830a43c_49 (e : Evidence) :
    review check_cc537830a43c_49 e = .missing ↔ gap check_cc537830a43c_49 e :=
  gap_iff check_cc537830a43c_49 e
example : tests check_cc537830a43c_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十九条（节选）　县级以上人民政府民政部门应当建立社会救助家庭经济状况信息核对平台，
建立或设立事项
-/
def check_f99aa438d81a_49 : Rule := ⟨.establish, "县级以上人民政府民政部门", "社会救助家庭经济状况信息核对平台"⟩
theorem rule_f99aa438d81a_49 (e : Evidence) :
    review check_f99aa438d81a_49 e = .missing ↔ gap check_f99aa438d81a_49 e :=
  gap_iff check_f99aa438d81a_49 e
example : tests check_f99aa438d81a_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第十二条（节选）　交通运输、铁路、民航安全监督管理等部门和单位应当将禁毒知识纳入对旅客宣传的内容。
纳入或列入事项
-/
def check_45cded9256a2_12 : Rule := ⟨.includeIn "对旅客宣传的内容", "交通运输、铁路、民航安全监督管理等部门和单位", "禁毒知识"⟩
theorem rule_45cded9256a2_12 (e : Evidence) :
    review check_45cded9256a2_12 e = .missing ↔ gap check_45cded9256a2_12 e :=
  gap_iff check_45cded9256a2_12 e
example : tests check_45cded9256a2_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第十七条（节选）　宣传、新闻出版、网信、广播电视等主管部门应当将科普工作纳入精神文明建设规划，
纳入或列入事项
-/
def check_3d9c7892e2ec_17 : Rule := ⟨.includeIn "精神文明建设规划", "宣传、新闻出版、网信、广播电视等主管部门", "科普工作"⟩
theorem rule_3d9c7892e2ec_17 (e : Evidence) :
    review check_3d9c7892e2ec_17 e = .missing ↔ gap check_3d9c7892e2ec_17 e :=
  gap_iff check_3d9c7892e2ec_17 e
example : tests check_3d9c7892e2ec_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第四十三条（节选）　县级以上人民政府有关部门以及研究开发机构、高等学校、国有企业等单位应当完善青年科学技术人员培养机制，
健全或完善事项
-/
def check_84498656d85e_43 : Rule := ⟨.improve, "县级以上人民政府有关部门以及研究开发机构、高等学校、国有企业等单位", "青年科学技术人员培养机制"⟩
theorem rule_84498656d85e_43 (e : Evidence) :
    review check_84498656d85e_43 e = .missing ↔ gap check_84498656d85e_43 e :=
  gap_iff check_84498656d85e_43 e
example : tests check_84498656d85e_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十三条（节选）　县级以上红十字会应当建立健全红十字应急救援体系，
建立与健全事项
-/
def check_2f95ac4c9517_13 : Rule := ⟨.both, "县级以上红十字会", "红十字应急救援体系"⟩
theorem rule_2f95ac4c9517_13 (e : Evidence) :
    review check_2f95ac4c9517_13 e = .missing ↔ gap check_2f95ac4c9517_13 e :=
  gap_iff check_2f95ac4c9517_13 e
example : tests check_2f95ac4c9517_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十四条（节选）　县级以上红十字会应当建立健全红十字应急救护体系，
建立与健全事项
-/
def check_2f95ac4c9517_14 : Rule := ⟨.both, "县级以上红十字会", "红十字应急救护体系"⟩
theorem rule_2f95ac4c9517_14 (e : Evidence) :
    review check_2f95ac4c9517_14 e = .missing ↔ gap check_2f95ac4c9517_14 e :=
  gap_iff check_2f95ac4c9517_14 e
example : tests check_2f95ac4c9517_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十五条（节选）　县级以上红十字会应当建立健全红十字人道救助体系，
建立与健全事项
-/
def check_2f95ac4c9517_15 : Rule := ⟨.both, "县级以上红十字会", "红十字人道救助体系"⟩
theorem rule_2f95ac4c9517_15 (e : Evidence) :
    review check_2f95ac4c9517_15 e = .missing ↔ gap check_2f95ac4c9517_15 e :=
  gap_iff check_2f95ac4c9517_15 e
example : tests check_2f95ac4c9517_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十八条（节选）　县级以上红十字会应当建立健全红十字生命教育体系，
建立与健全事项
-/
def check_2f95ac4c9517_18 : Rule := ⟨.both, "县级以上红十字会", "红十字生命教育体系"⟩
theorem rule_2f95ac4c9517_18 (e : Evidence) :
    review check_2f95ac4c9517_18 e = .missing ↔ gap check_2f95ac4c9517_18 e :=
  gap_iff check_2f95ac4c9517_18 e
example : tests check_2f95ac4c9517_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十一条（节选）　教育等部门应当将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划，
纳入或列入事项
-/
def check_2f95ac4c9517_21 : Rule := ⟨.includeIn "未成年人思想道德建设和大学生思想政治教育的整体规划", "教育等部门", "红十字青少年工作"⟩
theorem rule_2f95ac4c9517_21 (e : Evidence) :
    review check_2f95ac4c9517_21 e = .missing ↔ gap check_2f95ac4c9517_21 e :=
  gap_iff check_2f95ac4c9517_21 e
example : tests check_2f95ac4c9517_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十三条（节选）　县级以上红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_2f95ac4c9517_43 : Rule := ⟨.both, "县级以上红十字会", "信息公开制度"⟩
theorem rule_2f95ac4c9517_43 (e : Evidence) :
    review check_2f95ac4c9517_43 e = .missing ↔ gap check_2f95ac4c9517_43 e :=
  gap_iff check_2f95ac4c9517_43 e
example : tests check_2f95ac4c9517_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第九条（节选）　县（市、区）人民政府应当编制乡镇、街道具体实施的综合行政执法事项目录清单，
编制文件
-/
def check_b411474446e1_9 : Rule := ⟨.compile, "县（市、区）人民政府", "乡镇、街道具体实施的综合行政执法事项目录清单"⟩
theorem rule_b411474446e1_9 (e : Evidence) :
    review check_b411474446e1_9 e = .missing ↔ gap check_b411474446e1_9 e :=
  gap_iff check_b411474446e1_9 e
example : tests check_b411474446e1_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十四条（节选）　开展联合执法的，发起的行政执法机关应当制定工作方案，
制定文件
-/
def check_b411474446e1_14 : Rule := ⟨.formulate, "开展联合执法的，发起的行政执法机关", "工作方案"⟩
theorem rule_b411474446e1_14 (e : Evidence) :
    review check_b411474446e1_14 e = .missing ↔ gap check_b411474446e1_14 e :=
  gap_iff check_b411474446e1_14 e
example : tests check_b411474446e1_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十五条（节选）　行政执法机关之间应当建立协作配合工作机制，
建立或设立事项
-/
def check_b411474446e1_15 : Rule := ⟨.establish, "行政执法机关之间", "协作配合工作机制"⟩
theorem rule_b411474446e1_15 (e : Evidence) :
    review check_b411474446e1_15 e = .missing ↔ gap check_b411474446e1_15 e :=
  gap_iff check_b411474446e1_15 e
example : tests check_b411474446e1_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十八条（节选）　省人民政府应当制定保障养老保险关系转移续接的具体办法。
制定文件
-/
def check_e81b1a594a42_28 : Rule := ⟨.formulate, "省人民政府", "保障养老保险关系转移续接的具体办法"⟩
theorem rule_e81b1a594a42_28 (e : Evidence) :
    review check_e81b1a594a42_28 e = .missing ↔ gap check_e81b1a594a42_28 e :=
  gap_iff check_e81b1a594a42_28 e
example : tests check_e81b1a594a42_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十四条（节选）　计量主管部门应当建立强制检定计量器具档案；
建立或设立事项
-/
def check_1bc26374fed5_34 : Rule := ⟨.establish, "计量主管部门", "强制检定计量器具档案"⟩
theorem rule_1bc26374fed5_34 (e : Evidence) :
    review check_1bc26374fed5_34 e = .missing ↔ gap check_1bc26374fed5_34 e :=
  gap_iff check_1bc26374fed5_34 e
example : tests check_1bc26374fed5_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第八条（节选）　县（市、区）和乡镇、街道的地方段长与对应的铁路段长，应当建立健全铁路沿线安全环境联合巡查制度，
建立与健全事项
-/
def check_e87d283d2616_8 : Rule := ⟨.both, "县（市、区）和乡镇、街道的地方段长与对应的铁路段长，", "铁路沿线安全环境联合巡查制度"⟩
theorem rule_e87d283d2616_8 (e : Evidence) :
    review check_e87d283d2616_8 e = .missing ↔ gap check_e87d283d2616_8 e :=
  gap_iff check_e87d283d2616_8 e
example : tests check_e87d283d2616_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十八条（节选）　对危险性较大的分部分项工程，铁路建设单位应当编制安全专项施工方案，
编制文件
-/
def check_e87d283d2616_18 : Rule := ⟨.compile, "对危险性较大的分部分项工程，铁路建设单位", "安全专项施工方案"⟩
theorem rule_e87d283d2616_18 (e : Evidence) :
    review check_e87d283d2616_18 e = .missing ↔ gap check_e87d283d2616_18 e :=
  gap_iff check_e87d283d2616_18 e
example : tests check_e87d283d2616_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十六条（节选）　铁路运输企业、公安机关、交通运输主管部门应当建立健全危及铁路行车安全紧急情形的报警处置机制，
建立与健全事项
-/
def check_e87d283d2616_36 : Rule := ⟨.both, "铁路运输企业、公安机关、交通运输主管部门", "危及铁路行车安全紧急情形的报警处置机制"⟩
theorem rule_e87d283d2616_36 (e : Evidence) :
    review check_e87d283d2616_36 e = .missing ↔ gap check_e87d283d2616_36 e :=
  gap_iff check_e87d283d2616_36 e
example : tests check_e87d283d2616_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十一条（节选）　交通不便的山区、海岛等院前医疗急救网络无法有效覆盖的地区，卫生健康主管部门应当建立健全巡回诊疗车（船）承担院前医疗急救任务的制度。
建立与健全事项
-/
def check_eadb481e1c82_11 : Rule := ⟨.both, "交通不便的山区、海岛等院前医疗急救网络无法有效覆盖的地区，卫生健康主管部门", "巡回诊疗车（船）承担院前医疗急救任务的制度"⟩
theorem rule_eadb481e1c82_11 (e : Evidence) :
    review check_eadb481e1c82_11 e = .missing ↔ gap check_eadb481e1c82_11 e :=
  gap_iff check_eadb481e1c82_11 e
example : tests check_eadb481e1c82_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府应当将急救点与具备条件的消防救援站、乡镇（街道）应急消防管理站融合建设纳入布局规划，
纳入或列入事项
-/
def check_eadb481e1c82_13 : Rule := ⟨.includeIn "布局规划", "设区的市、县（市、区）人民政府", "急救点与具备条件的消防救援站、乡镇（街道）应急消防管理站融合建设"⟩
theorem rule_eadb481e1c82_13 (e : Evidence) :
    review check_eadb481e1c82_13 e = .missing ↔ gap check_eadb481e1c82_13 e :=
  gap_iff check_eadb481e1c82_13 e
example : tests check_eadb481e1c82_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十八条（节选）　各级各类学校应当将急救知识和技能纳入教学内容，
纳入或列入事项
-/
def check_eadb481e1c82_28 : Rule := ⟨.includeIn "教学内容", "各级各类学校", "急救知识和技能"⟩
theorem rule_eadb481e1c82_28 (e : Evidence) :
    review check_eadb481e1c82_28 e = .missing ↔ gap check_eadb481e1c82_28 e :=
  gap_iff check_eadb481e1c82_28 e
example : tests check_eadb481e1c82_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十三条（节选）　县级以上人民政府应当制定非物质文化遗产普查计划，
制定文件
-/
def check_27d97e437ab1_13 : Rule := ⟨.formulate, "县级以上人民政府", "非物质文化遗产普查计划"⟩
theorem rule_27d97e437ab1_13 (e : Evidence) :
    review check_27d97e437ab1_13 e = .missing ↔ gap check_27d97e437ab1_13 e :=
  gap_iff check_27d97e437ab1_13 e
example : tests check_27d97e437ab1_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十五条（节选）　县（市、区）人民政府及有关部门应当制定移风易俗的倡导性标准和激励性措施，
制定文件
-/
def check_968e59c30dc9_55 : Rule := ⟨.formulate, "县（市、区）人民政府及有关部门", "移风易俗的倡导性标准和激励性措施"⟩
theorem rule_968e59c30dc9_55 (e : Evidence) :
    review check_968e59c30dc9_55 e = .missing ↔ gap check_968e59c30dc9_55 e :=
  gap_iff check_968e59c30dc9_55 e
example : tests check_968e59c30dc9_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十六条（节选）　设区的市、县（市、区）人民政府及有关部门应当建立健全公共文化服务体系，
建立与健全事项
-/
def check_968e59c30dc9_56 : Rule := ⟨.both, "设区的市、县（市、区）人民政府及有关部门", "公共文化服务体系"⟩
theorem rule_968e59c30dc9_56 (e : Evidence) :
    review check_968e59c30dc9_56 e = .missing ↔ gap check_968e59c30dc9_56 e :=
  gap_iff check_968e59c30dc9_56 e
example : tests check_968e59c30dc9_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第六十四条（节选）　各级人民政府和有关单位应当健全重大决策社会稳定风险评估机制，
健全或完善事项
-/
def check_968e59c30dc9_64 : Rule := ⟨.improve, "各级人民政府和有关单位", "重大决策社会稳定风险评估机制"⟩
theorem rule_968e59c30dc9_64 (e : Evidence) :
    review check_968e59c30dc9_64 e = .missing ↔ gap check_968e59c30dc9_64 e :=
  gap_iff check_968e59c30dc9_64 e
example : tests check_968e59c30dc9_64 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
