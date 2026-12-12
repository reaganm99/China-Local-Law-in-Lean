import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第九条（节选）　市、姑苏区人民政府应当建立健全苏州国家历史文化名城保护工作重大事项听证制度。
建立与健全事项
-/
def check_f0485f73fb01_9 : Rule := ⟨.both, "市、姑苏区人民政府", "苏州国家历史文化名城保护工作重大事项听证制度"⟩
theorem rule_f0485f73fb01_9 (e : Evidence) :
    review check_f0485f73fb01_9 e = .missing ↔ gap check_f0485f73fb01_9 e :=
  gap_iff check_f0485f73fb01_9 e
example : tests check_f0485f73fb01_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十条（节选）　市、姑苏区人民政府应当将苏州国家历史文化名城的基础设施规划、建设、运行、维护、管理费用和苏州国家历史文化名城保护专项资金纳入财政预算。
纳入或列入事项
-/
def check_f0485f73fb01_10 : Rule := ⟨.includeIn "财政预算", "市、姑苏区人民政府", "苏州国家历史文化名城的基础设施规划、建设、运行、维护、管理费用和苏州国家历史文化名城保护专项资金"⟩
theorem rule_f0485f73fb01_10 (e : Evidence) :
    review check_f0485f73fb01_10 e = .missing ↔ gap check_f0485f73fb01_10 e :=
  gap_iff check_f0485f73fb01_10 e
example : tests check_f0485f73fb01_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第七条（节选）　市、县级市（区）人民政府应当将学生心理健康工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fc0418839e1d_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市（区）人民政府", "学生心理健康工作"⟩
theorem rule_fc0418839e1d_7 (e : Evidence) :
    review check_fc0418839e1d_7 e = .missing ↔ gap check_fc0418839e1d_7 e :=
  gap_iff check_fc0418839e1d_7 e
example : tests check_fc0418839e1d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第二十七条（节选）　县级市（区）人民政府应当建立健全城乡统筹的生活垃圾收运处置体系，
建立与健全事项
-/
def check_c2dd2bc45fb5_27 : Rule := ⟨.both, "县级市（区）人民政府", "城乡统筹的生活垃圾收运处置体系"⟩
theorem rule_c2dd2bc45fb5_27 (e : Evidence) :
    review check_c2dd2bc45fb5_27 e = .missing ↔ gap check_c2dd2bc45fb5_27 e :=
  gap_iff check_c2dd2bc45fb5_27 e
example : tests check_c2dd2bc45fb5_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第二十九条（节选）　市、县级市（区）人民政府及其有关部门应当完善人工智能应用场景培育和开放机制，
健全或完善事项
-/
def check_0bcad175eeac_29 : Rule := ⟨.improve, "市、县级市（区）人民政府及其有关部门", "人工智能应用场景培育和开放机制"⟩
theorem rule_0bcad175eeac_29 (e : Evidence) :
    review check_0bcad175eeac_29 e = .missing ↔ gap check_0bcad175eeac_29 e :=
  gap_iff check_0bcad175eeac_29 e
example : tests check_0bcad175eeac_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二十一条（节选）　对交办的代表议案，有关机关、组织应当制定办理方案，
制定文件
-/
def check_7041f0cb600a_21 : Rule := ⟨.formulate, "对交办的代表议案，有关机关、组织", "办理方案"⟩
theorem rule_7041f0cb600a_21 (e : Evidence) :
    review check_7041f0cb600a_21 e = .missing ↔ gap check_7041f0cb600a_21 e :=
  gap_iff check_7041f0cb600a_21 e
example : tests check_7041f0cb600a_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全应急供应链智慧分级响应和联防联控机制，
建立与健全事项
-/
def check_2395f509a9ed_31 : Rule := ⟨.both, "市、县级市（区）人民政府及其有关部门", "应急供应链智慧分级响应和联防联控机制"⟩
theorem rule_2395f509a9ed_31 (e : Evidence) :
    review check_2395f509a9ed_31 e = .missing ↔ gap check_2395f509a9ed_31 e :=
  gap_iff check_2395f509a9ed_31 e
example : tests check_2395f509a9ed_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十三条（节选）　依据《中华人民共和国行政处罚法》的规定，推行市场主体免罚轻罚清单制度，有关部门应当完善相关领域轻微违法行为不予行政处罚和一般违法行为从轻减轻行政处罚事项清单。
健全或完善事项
-/
def check_2395f509a9ed_53 : Rule := ⟨.improve, "依据《中华人民共和国行政处罚法》的规定，推行市场主体免罚轻罚清单制度，有关部门", "相关领域轻微违法行为不予行政处罚和一般违法行为从轻减轻行政处罚事项清单"⟩
theorem rule_2395f509a9ed_53 (e : Evidence) :
    review check_2395f509a9ed_53 e = .missing ↔ gap check_2395f509a9ed_53 e :=
  gap_iff check_2395f509a9ed_53 e
example : tests check_2395f509a9ed_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第六条（节选）　市、县级市（区）人民政府应当建立低空经济专家论证咨询机制，
建立或设立事项
-/
def check_5960372a926a_6 : Rule := ⟨.establish, "市、县级市（区）人民政府", "低空经济专家论证咨询机制"⟩
theorem rule_5960372a926a_6 (e : Evidence) :
    review check_5960372a926a_6 e = .missing ↔ gap check_5960372a926a_6 e :=
  gap_iff check_5960372a926a_6 e
example : tests check_5960372a926a_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十六条（节选）　发展和改革、科技、工业和信息化等部门应当完善以市场为主导、企业为主体、产学研用深度融合的技术创新体系，
健全或完善事项
-/
def check_5960372a926a_16 : Rule := ⟨.improve, "发展和改革、科技、工业和信息化等部门", "以市场为主导、企业为主体、产学研用深度融合的技术创新体系"⟩
theorem rule_5960372a926a_16 (e : Evidence) :
    review check_5960372a926a_16 e = .missing ↔ gap check_5960372a926a_16 e :=
  gap_iff check_5960372a926a_16 e
example : tests check_5960372a926a_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四十八条（节选）　低空基础设施的建设、运营主体应当建立低空基础设施的安全管理体系，
建立或设立事项
-/
def check_5960372a926a_48 : Rule := ⟨.establish, "低空基础设施的建设、运营主体", "低空基础设施的安全管理体系"⟩
theorem rule_5960372a926a_48 (e : Evidence) :
    review check_5960372a926a_48 e = .missing ↔ gap check_5960372a926a_48 e :=
  gap_iff check_5960372a926a_48 e
example : tests check_5960372a926a_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十条（节选）　对配套设施不齐全、环境较差的老旧住宅区，市、县级市（区）人民政府应当制定改造规划和年度实施计划，
制定文件
-/
def check_fe2ad679a073_60 : Rule := ⟨.formulate, "对配套设施不齐全、环境较差的老旧住宅区，市、县级市（区）人民政府", "改造规划和年度实施计划"⟩
theorem rule_fe2ad679a073_60 (e : Evidence) :
    review check_fe2ad679a073_60 e = .missing ↔ gap check_fe2ad679a073_60 e :=
  gap_iff check_fe2ad679a073_60 e
example : tests check_fe2ad679a073_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十五条（节选）　市、县级市（区）人民政府应当完善政府购买公交服务机制，
健全或完善事项
-/
def check_b348a4d7de94_45 : Rule := ⟨.improve, "市、县级市（区）人民政府", "政府购买公交服务机制"⟩
theorem rule_b348a4d7de94_45 (e : Evidence) :
    review check_b348a4d7de94_45 e = .missing ↔ gap check_b348a4d7de94_45 e :=
  gap_iff check_b348a4d7de94_45 e
example : tests check_b348a4d7de94_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第五条（节选）　市、县级市（区）交通运输、公安等行政主管部门应当制定公路突发事件应急预案，
制定文件
-/
def check_730129860432_5 : Rule := ⟨.formulate, "市、县级市（区）交通运输、公安等行政主管部门", "公路突发事件应急预案"⟩
theorem rule_730129860432_5 (e : Evidence) :
    review check_730129860432_5 e = .missing ↔ gap check_730129860432_5 e :=
  gap_iff check_730129860432_5 e
example : tests check_730129860432_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十二条（节选）　公路中修、大修工程，公路养护作业单位应当制定施工作业方案，
制定文件
-/
def check_730129860432_12 : Rule := ⟨.formulate, "公路中修、大修工程，公路养护作业单位", "施工作业方案"⟩
theorem rule_730129860432_12 (e : Evidence) :
    review check_730129860432_12 e = .missing ↔ gap check_730129860432_12 e :=
  gap_iff check_730129860432_12 e
example : tests check_730129860432_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十七条（节选）　公路所在地人民政府应当将公路用地范围外两侧绿化纳入本地绿化计划，
纳入或列入事项
-/
def check_730129860432_17 : Rule := ⟨.includeIn "本地绿化计划", "公路所在地人民政府", "公路用地范围外两侧绿化"⟩
theorem rule_730129860432_17 (e : Evidence) :
    review check_730129860432_17 e = .missing ↔ gap check_730129860432_17 e :=
  gap_iff check_730129860432_17 e
example : tests check_730129860432_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第四条（节选）　市、县级市（区）人民政府应当建立房屋租赁信息服务与监管平台，
建立或设立事项
-/
def check_04ff206d1311_4 : Rule := ⟨.establish, "市、县级市（区）人民政府", "房屋租赁信息服务与监管平台"⟩
theorem rule_04ff206d1311_4 (e : Evidence) :
    review check_04ff206d1311_4 e = .missing ↔ gap check_04ff206d1311_4 e :=
  gap_iff check_04ff206d1311_4 e
example : tests check_04ff206d1311_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第六条（节选）　镇人民政府、街道办事处应当建立流动人口和出租房屋综合管理机制，
建立或设立事项
-/
def check_04ff206d1311_6 : Rule := ⟨.establish, "镇人民政府、街道办事处", "流动人口和出租房屋综合管理机制"⟩
theorem rule_04ff206d1311_6 (e : Evidence) :
    review check_04ff206d1311_6 e = .missing ↔ gap check_04ff206d1311_6 e :=
  gap_iff check_04ff206d1311_6 e
example : tests check_04ff206d1311_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第十九条（节选）　姑苏区人民政府应当建立古城墙安全监测系统，
建立或设立事项
-/
def check_1c723a84d3c9_19 : Rule := ⟨.establish, "姑苏区人民政府", "古城墙安全监测系统"⟩
theorem rule_1c723a84d3c9_19 (e : Evidence) :
    review check_1c723a84d3c9_19 e = .missing ↔ gap check_1c723a84d3c9_19 e :=
  gap_iff check_1c723a84d3c9_19 e
example : tests check_1c723a84d3c9_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第五条（节选）　市、县级市（区）人民政府应当将古村落保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4b4dd3722bfd_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市（区）人民政府", "古村落保护"⟩
theorem rule_4b4dd3722bfd_5 (e : Evidence) :
    review check_4b4dd3722bfd_5 e = .missing ↔ gap check_4b4dd3722bfd_5 e :=
  gap_iff check_4b4dd3722bfd_5 e
example : tests check_4b4dd3722bfd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十九条（节选）　市、县级市（区）人民政府应当建立健全市容环卫管理工作考核评价制度。
建立与健全事项
-/
def check_de15729894bf_39 : Rule := ⟨.both, "市、县级市（区）人民政府", "市容环卫管理工作考核评价制度"⟩
theorem rule_de15729894bf_39 (e : Evidence) :
    review check_de15729894bf_39 e = .missing ↔ gap check_de15729894bf_39 e :=
  gap_iff check_de15729894bf_39 e
example : tests check_de15729894bf_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第三条（节选）　市、县级市（区）人民政府应当把城市绿化工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_9df9532956e3_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、县级市（区）人民政府", "城市绿化工作"⟩
theorem rule_9df9532956e3_3 (e : Evidence) :
    review check_9df9532956e3_3 e = .missing ↔ gap check_9df9532956e3_3 e :=
  gap_iff check_9df9532956e3_3 e
example : tests check_9df9532956e3_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第四条（节选）　县级市、区人民政府和镇人民政府、街道办事处应当健全基层法治建设工作机制，
健全或完善事项
-/
def check_e1b40d7d1d8a_4 : Rule := ⟨.improve, "县级市、区人民政府和镇人民政府、街道办事处", "基层法治建设工作机制"⟩
theorem rule_e1b40d7d1d8a_4 (e : Evidence) :
    review check_e1b40d7d1d8a_4 e = .missing ↔ gap check_e1b40d7d1d8a_4 e :=
  gap_iff check_e1b40d7d1d8a_4 e
example : tests check_e1b40d7d1d8a_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十五条（节选）　监察机关、审判机关、检察机关、公安机关、司法行政机关应当健全公正司法体制机制，
健全或完善事项
-/
def check_e1b40d7d1d8a_25 : Rule := ⟨.improve, "监察机关、审判机关、检察机关、公安机关、司法行政机关", "公正司法体制机制"⟩
theorem rule_e1b40d7d1d8a_25 (e : Evidence) :
    review check_e1b40d7d1d8a_25 e = .missing ↔ gap check_e1b40d7d1d8a_25 e :=
  gap_iff check_e1b40d7d1d8a_25 e
example : tests check_e1b40d7d1d8a_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十条（节选）　监察机关、审判机关、检察机关、公安机关、司法行政机关，以及其他有关部门和单位应当健全以案普法长效机制，
健全或完善事项
-/
def check_e1b40d7d1d8a_30 : Rule := ⟨.improve, "监察机关、审判机关、检察机关、公安机关、司法行政机关，以及其他有关部门和单位", "以案普法长效机制"⟩
theorem rule_e1b40d7d1d8a_30 (e : Evidence) :
    review check_e1b40d7d1d8a_30 e = .missing ↔ gap check_e1b40d7d1d8a_30 e :=
  gap_iff check_e1b40d7d1d8a_30 e
example : tests check_e1b40d7d1d8a_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十七条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当健全法治志愿服务体系，
健全或完善事项
-/
def check_e1b40d7d1d8a_37 : Rule := ⟨.improve, "县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处", "法治志愿服务体系"⟩
theorem rule_e1b40d7d1d8a_37 (e : Evidence) :
    review check_e1b40d7d1d8a_37 e = .missing ↔ gap check_e1b40d7d1d8a_37 e :=
  gap_iff check_e1b40d7d1d8a_37 e
example : tests check_e1b40d7d1d8a_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第七条（节选）　市、区人民政府应当建立健全大运河文化保护传承利用重大决策专家论证、咨询制度。
建立与健全事项
-/
def check_f080900bd144_7 : Rule := ⟨.both, "市、区人民政府", "大运河文化保护传承利用重大决策专家论证、咨询制度"⟩
theorem rule_f080900bd144_7 (e : Evidence) :
    review check_f080900bd144_7 e = .missing ↔ gap check_f080900bd144_7 e :=
  gap_iff check_f080900bd144_7 e
example : tests check_f080900bd144_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第八条（节选）　市、区人民政府及其有关部门应当建立健全志愿服务工作平台，
建立与健全事项
-/
def check_f080900bd144_8 : Rule := ⟨.both, "市、区人民政府及其有关部门", "志愿服务工作平台"⟩
theorem rule_f080900bd144_8 (e : Evidence) :
    review check_f080900bd144_8 e = .missing ↔ gap check_f080900bd144_8 e :=
  gap_iff check_f080900bd144_8 e
example : tests check_f080900bd144_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十七条（节选）　负有安全生产监督管理职责的部门应当建立安全生产权力清单、责任清单和负面清单，
建立或设立事项
-/
def check_a9176b608e05_27 : Rule := ⟨.establish, "负有安全生产监督管理职责的部门", "安全生产权力清单、责任清单和负面清单"⟩
theorem rule_a9176b608e05_27 (e : Evidence) :
    review check_a9176b608e05_27 e = .missing ↔ gap check_a9176b608e05_27 e :=
  gap_iff check_a9176b608e05_27 e
example : tests check_a9176b608e05_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十九条（节选）　负有安全生产监督管理职责的部门应当完善举报的受理、处置流程，
健全或完善事项
-/
def check_a9176b608e05_39 : Rule := ⟨.improve, "负有安全生产监督管理职责的部门", "举报的受理、处置流程"⟩
theorem rule_a9176b608e05_39 (e : Evidence) :
    review check_a9176b608e05_39 e = .missing ↔ gap check_a9176b608e05_39 e :=
  gap_iff check_a9176b608e05_39 e
example : tests check_a9176b608e05_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第二十六条（节选）　市、县级市（区）人民政府应当将客运出租汽车综合服务区、候客泊位、停靠点、充电桩等配套设施纳入城市基础设施相关规划。
纳入或列入事项
-/
def check_b777bb285ffe_26 : Rule := ⟨.includeIn "城市基础设施相关规划", "市、县级市（区）人民政府", "客运出租汽车综合服务区、候客泊位、停靠点、充电桩等配套设施"⟩
theorem rule_b777bb285ffe_26 (e : Evidence) :
    review check_b777bb285ffe_26 e = .missing ↔ gap check_b777bb285ffe_26 e :=
  gap_iff check_b777bb285ffe_26 e
example : tests check_b777bb285ffe_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第二十一条（节选）　市和县级市（区）人民政府应当健全志愿服务激励机制，
健全或完善事项
-/
def check_1eea07e43284_21 : Rule := ⟨.improve, "市和县级市（区）人民政府", "志愿服务激励机制"⟩
theorem rule_1eea07e43284_21 (e : Evidence) :
    review check_1eea07e43284_21 e = .missing ↔ gap check_1eea07e43284_21 e :=
  gap_iff check_1eea07e43284_21 e
example : tests check_1eea07e43284_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十七条（节选）　市、县级市（区）人民政府及其有关部门应当健全信访工作机制，
健全或完善事项
-/
def check_9dab65973c46_17 : Rule := ⟨.improve, "市、县级市（区）人民政府及其有关部门", "信访工作机制"⟩
theorem rule_9dab65973c46_17 (e : Evidence) :
    review check_9dab65973c46_17 e = .missing ↔ gap check_9dab65973c46_17 e :=
  gap_iff check_9dab65973c46_17 e
example : tests check_9dab65973c46_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十九条（节选）　公安、交通运输、商务、文化广电和旅游、市场监督管理、地方金融管理、邮政管理等部门，应当健全协同配合机制，
健全或完善事项
-/
def check_9dab65973c46_19 : Rule := ⟨.improve, "公安、交通运输、商务、文化广电和旅游、市场监督管理、地方金融管理、邮政管理等部门，", "协同配合机制"⟩
theorem rule_9dab65973c46_19 (e : Evidence) :
    review check_9dab65973c46_19 e = .missing ↔ gap check_9dab65973c46_19 e :=
  gap_iff check_9dab65973c46_19 e
example : tests check_9dab65973c46_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十四条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全社会心理疏导、危机干预机制，
建立与健全事项
-/
def check_9dab65973c46_24 : Rule := ⟨.both, "市、县级市（区）人民政府及其有关部门", "社会心理疏导、危机干预机制"⟩
theorem rule_9dab65973c46_24 (e : Evidence) :
    review check_9dab65973c46_24 e = .missing ↔ gap check_9dab65973c46_24 e :=
  gap_iff check_9dab65973c46_24 e
example : tests check_9dab65973c46_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十八条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全预防和化解经济安全风险的制度机制，
建立与健全事项
-/
def check_9dab65973c46_28 : Rule := ⟨.both, "市、县级市（区）人民政府及其有关部门", "预防和化解经济安全风险的制度机制"⟩
theorem rule_9dab65973c46_28 (e : Evidence) :
    review check_9dab65973c46_28 e = .missing ↔ gap check_9dab65973c46_28 e :=
  gap_iff check_9dab65973c46_28 e
example : tests check_9dab65973c46_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第十六条（节选）　市、县级市（区）人民政府应当将应急慈善活动纳入突发事件应对体系，
纳入或列入事项
-/
def check_e5161a844eab_16 : Rule := ⟨.includeIn "突发事件应对体系", "市、县级市（区）人民政府", "应急慈善活动"⟩
theorem rule_e5161a844eab_16 (e : Evidence) :
    review check_e5161a844eab_16 e = .missing ↔ gap check_e5161a844eab_16 e :=
  gap_iff check_e5161a844eab_16 e
example : tests check_e5161a844eab_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四条（节选）　镇人民政府、街道办事处应当建立房屋使用安全常态化、网格化巡查制度，
建立或设立事项
-/
def check_5d58f81c4c83_4 : Rule := ⟨.establish, "镇人民政府、街道办事处", "房屋使用安全常态化、网格化巡查制度"⟩
theorem rule_5d58f81c4c83_4 (e : Evidence) :
    review check_5d58f81c4c83_4 e = .missing ↔ gap check_5d58f81c4c83_4 e :=
  gap_iff check_5d58f81c4c83_4 e
example : tests check_5d58f81c4c83_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第七条（节选）　市、县级市（区）人民政府应当将房屋使用安全管理工作经费纳入财政预算，
纳入或列入事项
-/
def check_5d58f81c4c83_7 : Rule := ⟨.includeIn "财政预算", "市、县级市（区）人民政府", "房屋使用安全管理工作经费"⟩
theorem rule_5d58f81c4c83_7 (e : Evidence) :
    review check_5d58f81c4c83_7 e = .missing ↔ gap check_5d58f81c4c83_7 e :=
  gap_iff check_5d58f81c4c83_7 e
example : tests check_5d58f81c4c83_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二十七条（节选）　市、县级市（区）住房城乡建设部门应当建立房屋使用安全普查制度，
建立或设立事项
-/
def check_5d58f81c4c83_27 : Rule := ⟨.establish, "市、县级市（区）住房城乡建设部门", "房屋使用安全普查制度"⟩
theorem rule_5d58f81c4c83_27 (e : Evidence) :
    review check_5d58f81c4c83_27 e = .missing ↔ gap check_5d58f81c4c83_27 e :=
  gap_iff check_5d58f81c4c83_27 e
example : tests check_5d58f81c4c83_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当建立房屋使用安全应急抢险救援组织体系，
建立或设立事项
-/
def check_5d58f81c4c83_38 : Rule := ⟨.establish, "市、县级市（区）人民政府", "房屋使用安全应急抢险救援组织体系"⟩
theorem rule_5d58f81c4c83_38 (e : Evidence) :
    review check_5d58f81c4c83_38 e = .missing ↔ gap check_5d58f81c4c83_38 e :=
  gap_iff check_5d58f81c4c83_38 e
example : tests check_5d58f81c4c83_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十二条（节选）　教育督导机构应当建立统一管理、多方参与的教育评估监测机制，
建立或设立事项
-/
def check_841d0bc83b42_12 : Rule := ⟨.establish, "教育督导机构", "统一管理、多方参与的教育评估监测机制"⟩
theorem rule_841d0bc83b42_12 (e : Evidence) :
    review check_841d0bc83b42_12 e = .missing ↔ gap check_841d0bc83b42_12 e :=
  gap_iff check_841d0bc83b42_12 e
example : tests check_841d0bc83b42_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四十五条（节选）　市、县级市（区）人民政府及其有关部门应当将数据领域人才纳入人才支持政策体系，
纳入或列入事项
-/
def check_d4fabcc0b2f3_45 : Rule := ⟨.includeIn "人才支持政策体系", "市、县级市（区）人民政府及其有关部门", "数据领域人才"⟩
theorem rule_d4fabcc0b2f3_45 (e : Evidence) :
    review check_d4fabcc0b2f3_45 e = .missing ↔ gap check_d4fabcc0b2f3_45 e :=
  gap_iff check_d4fabcc0b2f3_45 e
example : tests check_d4fabcc0b2f3_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十条（节选）　市、县级市（区）人民政府及其市场监督管理等部门应当建立知识产权快速维权体系，
建立或设立事项
-/
def check_d4fabcc0b2f3_50 : Rule := ⟨.establish, "市、县级市（区）人民政府及其市场监督管理等部门", "知识产权快速维权体系"⟩
theorem rule_d4fabcc0b2f3_50 (e : Evidence) :
    review check_d4fabcc0b2f3_50 e = .missing ↔ gap check_d4fabcc0b2f3_50 e :=
  gap_iff check_d4fabcc0b2f3_50 e
example : tests check_d4fabcc0b2f3_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第四条（节选）　文明行为促进工作应当建立党委统一领导、政府主导推动、部门分工负责、社会协同推进、公众共同参与的工作机制。
建立或设立事项
-/
def check_92cac1c3cecb_4 : Rule := ⟨.establish, "文明行为促进工作", "党委统一领导、政府主导推动、部门分工负责、社会协同推进、公众共同参与的工作机制"⟩
theorem rule_92cac1c3cecb_4 (e : Evidence) :
    review check_92cac1c3cecb_4 e = .missing ↔ gap check_92cac1c3cecb_4 e :=
  gap_iff check_92cac1c3cecb_4 e
example : tests check_92cac1c3cecb_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第五条（节选）　市、县级市（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_92cac1c3cecb_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县级市（区）人民政府", "文明行为促进工作"⟩
theorem rule_92cac1c3cecb_5 (e : Evidence) :
    review check_92cac1c3cecb_5 e = .missing ↔ gap check_92cac1c3cecb_5 e :=
  gap_iff check_92cac1c3cecb_5 e
example : tests check_92cac1c3cecb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十二条（节选）　教育部门、各级各类学校及其他教育机构应当将文明行为规范纳入教育教学内容和德育工作考核，
纳入或列入事项
-/
def check_92cac1c3cecb_32 : Rule := ⟨.includeIn "教育教学内容和德育工作考核", "教育部门、各级各类学校及其他教育机构", "文明行为规范"⟩
theorem rule_92cac1c3cecb_32 (e : Evidence) :
    review check_92cac1c3cecb_32 e = .missing ↔ gap check_92cac1c3cecb_32 e :=
  gap_iff check_92cac1c3cecb_32 e
example : tests check_92cac1c3cecb_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十五条（节选）　经营快递业务的企业应当建立道路交通安全管理制度，
建立或设立事项
-/
def check_92cac1c3cecb_35 : Rule := ⟨.establish, "经营快递业务的企业", "道路交通安全管理制度"⟩
theorem rule_92cac1c3cecb_35 (e : Evidence) :
    review check_92cac1c3cecb_35 e = .missing ↔ gap check_92cac1c3cecb_35 e :=
  gap_iff check_92cac1c3cecb_35 e
example : tests check_92cac1c3cecb_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十条（节选）　市、县级市（区）人民政府应当制定智能车联网发展促进政策，
制定文件
-/
def check_e722230d3549_10 : Rule := ⟨.formulate, "市、县级市（区）人民政府", "智能车联网发展促进政策"⟩
theorem rule_e722230d3549_10 (e : Evidence) :
    review check_e722230d3549_10 e = .missing ↔ gap check_e722230d3549_10 e :=
  gap_iff check_e722230d3549_10 e
example : tests check_e722230d3549_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十九条（节选）　市、县级市（区）人民政府应当建立和完善智能车联网产业人才引进、评价与激励机制，
建立与健全事项
-/
def check_e722230d3549_19 : Rule := ⟨.both, "市、县级市（区）人民政府", "智能车联网产业人才引进、评价与激励机制"⟩
theorem rule_e722230d3549_19 (e : Evidence) :
    review check_e722230d3549_19 e = .missing ↔ gap check_e722230d3549_19 e :=
  gap_iff check_e722230d3549_19 e
example : tests check_e722230d3549_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十条（节选）　市工业和信息化、公安、交通运输等部门应当建立联合工作机制，
建立或设立事项
-/
def check_e722230d3549_30 : Rule := ⟨.establish, "市工业和信息化、公安、交通运输等部门", "联合工作机制"⟩
theorem rule_e722230d3549_30 (e : Evidence) :
    review check_e722230d3549_30 e = .missing ↔ gap check_e722230d3549_30 e :=
  gap_iff check_e722230d3549_30 e
example : tests check_e722230d3549_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十八条（节选）　市、县级市（区）人民政府以及有关部门应当建立健全网络、数据、个人信息、车辆运行、应用服务等方面的智能车联网安全保障体系。
建立与健全事项
-/
def check_e722230d3549_38 : Rule := ⟨.both, "市、县级市（区）人民政府以及有关部门", "网络、数据、个人信息、车辆运行、应用服务等方面的智能车联网安全保障体系"⟩
theorem rule_e722230d3549_38 (e : Evidence) :
    review check_e722230d3549_38 e = .missing ↔ gap check_e722230d3549_38 e :=
  gap_iff check_e722230d3549_38 e
example : tests check_e722230d3549_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十条（节选）　档案馆（室）应当建立健全档案管理制度，
建立与健全事项
-/
def check_3bcc3d766935_30 : Rule := ⟨.both, "档案馆（室）", "档案管理制度"⟩
theorem rule_3bcc3d766935_30 (e : Evidence) :
    review check_3bcc3d766935_30 e = .missing ↔ gap check_3bcc3d766935_30 e :=
  gap_iff check_3bcc3d766935_30 e
example : tests check_3bcc3d766935_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第三十一条（节选）　市人民政府应当建立跨县重要河道断面水质交接责任制，
建立或设立事项
-/
def check_11feb2690c8f_31 : Rule := ⟨.establish, "市人民政府", "跨县重要河道断面水质交接责任制"⟩
theorem rule_11feb2690c8f_31 (e : Evidence) :
    review check_11feb2690c8f_31 e = .missing ↔ gap check_11feb2690c8f_31 e :=
  gap_iff check_11feb2690c8f_31 e
example : tests check_11feb2690c8f_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十六条（节选）　镇人民政府、街道办事处应当将湿地保护纳入基层网格化管理，
纳入或列入事项
-/
def check_e1a12cb1528a_26 : Rule := ⟨.includeIn "基层网格化管理", "镇人民政府、街道办事处", "湿地保护"⟩
theorem rule_e1a12cb1528a_26 (e : Evidence) :
    review check_e1a12cb1528a_26 e = .missing ↔ gap check_e1a12cb1528a_26 e :=
  gap_iff check_e1a12cb1528a_26 e
example : tests check_e1a12cb1528a_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第六条（节选）　市、县级市（区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_bf401be61809_6 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、县级市（区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_bf401be61809_6 (e : Evidence) :
    review check_bf401be61809_6 e = .missing ↔ gap check_bf401be61809_6 e :=
  gap_iff check_bf401be61809_6 e
example : tests check_bf401be61809_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十七条（节选）　机关、企事业单位、社会团体和其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入本系统、本单位日常教育、管理和考评内容。
纳入或列入事项
-/
def check_bf401be61809_37 : Rule := ⟨.includeIn "本系统、本单位日常教育、管理和考评内容", "机关、企事业单位、社会团体和其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_bf401be61809_37 (e : Evidence) :
    review check_bf401be61809_37 e = .missing ↔ gap check_bf401be61809_37 e :=
  gap_iff check_bf401be61809_37 e
example : tests check_bf401be61809_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当建立生活垃圾分类管理综合考核制度，
建立或设立事项
-/
def check_bf401be61809_43 : Rule := ⟨.establish, "市、县级市（区）人民政府", "生活垃圾分类管理综合考核制度"⟩
theorem rule_bf401be61809_43 (e : Evidence) :
    review check_bf401be61809_43 e = .missing ↔ gap check_bf401be61809_43 e :=
  gap_iff check_bf401be61809_43 e
example : tests check_bf401be61809_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十四条（节选）　本市开展经国家、省批准的群众性精神文明创建活动和卫生创建活动，应当将生活垃圾分类管理相关情况纳入考核范围。
纳入或列入事项
-/
def check_bf401be61809_44 : Rule := ⟨.includeIn "考核范围", "本市开展经国家、省批准的群众性精神文明创建活动和卫生创建活动，", "生活垃圾分类管理相关情况"⟩
theorem rule_bf401be61809_44 (e : Evidence) :
    review check_bf401be61809_44 e = .missing ↔ gap check_bf401be61809_44 e :=
  gap_iff check_bf401be61809_44 e
example : tests check_bf401be61809_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十七条（节选）　实行新市民积分管理的地区，应当将非本市户籍公民在生活垃圾分类管理受到表扬、奖励的情况纳入积分管理。
纳入或列入事项
-/
def check_bf401be61809_47 : Rule := ⟨.includeIn "积分管理", "实行新市民积分管理的地区，", "非本市户籍公民在生活垃圾分类管理受到表扬、奖励的情况"⟩
theorem rule_bf401be61809_47 (e : Evidence) :
    review check_bf401be61809_47 e = .missing ↔ gap check_bf401be61809_47 e :=
  gap_iff check_bf401be61809_47 e
example : tests check_bf401be61809_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第三十五条（节选）　市、县级市（区）人民政府应当建立电梯应急救援体系，
建立或设立事项
-/
def check_e4260a4354b5_35 : Rule := ⟨.establish, "市、县级市（区）人民政府", "电梯应急救援体系"⟩
theorem rule_e4260a4354b5_35 (e : Evidence) :
    review check_e4260a4354b5_35 e = .missing ↔ gap check_e4260a4354b5_35 e :=
  gap_iff check_e4260a4354b5_35 e
example : tests check_e4260a4354b5_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当将知识产权人才纳入人才计划体系，
纳入或列入事项
-/
def check_8b84fdd07b63_29 : Rule := ⟨.includeIn "人才计划体系", "市、县级市（区）人民政府", "知识产权人才"⟩
theorem rule_8b84fdd07b63_29 (e : Evidence) :
    review check_8b84fdd07b63_29 e = .missing ↔ gap check_8b84fdd07b63_29 e :=
  gap_iff check_8b84fdd07b63_29 e
example : tests check_8b84fdd07b63_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十五条（节选）　市、县级市（区）人民政府应当建立科技信贷风险补偿机制和知识产权质押融资风险补偿机制，
建立或设立事项
-/
def check_89dce6e46fe9_45 : Rule := ⟨.establish, "市、县级市（区）人民政府", "科技信贷风险补偿机制和知识产权质押融资风险补偿机制"⟩
theorem rule_89dce6e46fe9_45 (e : Evidence) :
    review check_89dce6e46fe9_45 e = .missing ↔ gap check_89dce6e46fe9_45 e :=
  gap_iff check_89dce6e46fe9_45 e
example : tests check_89dce6e46fe9_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十二条（节选）　市、县级市（区）人民政府应当建立健全知识产权风险预警机制。
建立与健全事项
-/
def check_89dce6e46fe9_52 : Rule := ⟨.both, "市、县级市（区）人民政府", "知识产权风险预警机制"⟩
theorem rule_89dce6e46fe9_52 (e : Evidence) :
    review check_89dce6e46fe9_52 e = .missing ↔ gap check_89dce6e46fe9_52 e :=
  gap_iff check_89dce6e46fe9_52 e
example : tests check_89dce6e46fe9_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第二十五条（节选）　卫生健康、民政等部门应当制定扶持政策，
制定文件
-/
def check_d5bf01dbb330_25 : Rule := ⟨.formulate, "卫生健康、民政等部门", "扶持政策"⟩
theorem rule_d5bf01dbb330_25 (e : Evidence) :
    review check_d5bf01dbb330_25 e = .missing ↔ gap check_d5bf01dbb330_25 e :=
  gap_iff check_d5bf01dbb330_25 e
example : tests check_d5bf01dbb330_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第十二条（节选）　市、县级市（区）人民政府应当将终身学习促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_20e22f94e454_12 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县级市（区）人民政府", "终身学习促进工作"⟩
theorem rule_20e22f94e454_12 (e : Evidence) :
    review check_20e22f94e454_12 e = .missing ↔ gap check_20e22f94e454_12 e :=
  gap_iff check_20e22f94e454_12 e
example : tests check_20e22f94e454_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第三十九条（节选）　教育、人力资源和社会保障、工会等部门和单位应当制定鼓励在职人员参加教育培训的有关制度。
制定文件
-/
def check_20e22f94e454_39 : Rule := ⟨.formulate, "教育、人力资源和社会保障、工会等部门和单位", "鼓励在职人员参加教育培训的有关制度"⟩
theorem rule_20e22f94e454_39 (e : Evidence) :
    review check_20e22f94e454_39 e = .missing ↔ gap check_20e22f94e454_39 e :=
  gap_iff check_20e22f94e454_39 e
example : tests check_20e22f94e454_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第四十条（节选）　市、县级市（区）人民政府应当建立健全终身学习激励机制，
建立与健全事项
-/
def check_20e22f94e454_40 : Rule := ⟨.both, "市、县级市（区）人民政府", "终身学习激励机制"⟩
theorem rule_20e22f94e454_40 (e : Evidence) :
    review check_20e22f94e454_40 e = .missing ↔ gap check_20e22f94e454_40 e :=
  gap_iff check_20e22f94e454_40 e
example : tests check_20e22f94e454_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十五条（节选）　新建、改建、扩建建设项目，应当制订节约用水措施方案，
制定文件
-/
def check_768ada05973f_15 : Rule := ⟨.formulate, "新建、改建、扩建建设项目，", "节约用水措施方案"⟩
theorem rule_768ada05973f_15 (e : Evidence) :
    review check_768ada05973f_15 e = .missing ↔ gap check_768ada05973f_15 e :=
  gap_iff check_768ada05973f_15 e
example : tests check_768ada05973f_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第四条（节选）　市和常熟市、昆山市、相城区、姑苏区人民政府以及苏州工业园区管理委员会应当将阳澄湖水源水质保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_82c769c05924_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和常熟市、昆山市、相城区、姑苏区人民政府以及苏州工业园区管理委员会", "阳澄湖水源水质保护工作"⟩
theorem rule_82c769c05924_4 (e : Evidence) :
    review check_82c769c05924_4 e = .missing ↔ gap check_82c769c05924_4 e :=
  gap_iff check_82c769c05924_4 e
example : tests check_82c769c05924_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第五条（节选）　市、县级市（区）人民政府应当将非物质文化遗产保护工作纳入国民经济和社会发展规划以及城乡规划，
纳入或列入事项
-/
def check_188240b1d970_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及城乡规划", "市、县级市（区）人民政府", "非物质文化遗产保护工作"⟩
theorem rule_188240b1d970_5 (e : Evidence) :
    review check_188240b1d970_5 e = .missing ↔ gap check_188240b1d970_5 e :=
  gap_iff check_188240b1d970_5 e
example : tests check_188240b1d970_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十五条（节选）　市、县级市（区）人民政府应当建立非物质文化遗产项目记忆名录。
建立或设立事项
-/
def check_188240b1d970_15 : Rule := ⟨.establish, "市、县级市（区）人民政府", "非物质文化遗产项目记忆名录"⟩
theorem rule_188240b1d970_15 (e : Evidence) :
    review check_188240b1d970_15 e = .missing ↔ gap check_188240b1d970_15 e :=
  gap_iff check_188240b1d970_15 e
example : tests check_188240b1d970_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
