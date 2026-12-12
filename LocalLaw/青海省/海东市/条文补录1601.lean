import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第四条（节选）　市、县（区）人民政府应当将乡村旅游发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_63da0db82e1a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "乡村旅游发展"⟩
theorem rule_63da0db82e1a_4 (e : Evidence) :
    review check_63da0db82e1a_4 e = .missing ↔ gap check_63da0db82e1a_4 e :=
  gap_iff check_63da0db82e1a_4 e
example : tests check_63da0db82e1a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第八条（节选）　市、县（区）人民政府应当编制乡村旅游发展规划，
编制文件
-/
def check_63da0db82e1a_8 : Rule := ⟨.compile, "市、县（区）人民政府", "乡村旅游发展规划"⟩
theorem rule_63da0db82e1a_8 (e : Evidence) :
    review check_63da0db82e1a_8 e = .missing ↔ gap check_63da0db82e1a_8 e :=
  gap_iff check_63da0db82e1a_8 e
example : tests check_63da0db82e1a_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十九条（节选）　乡村旅游景点应当建立规范的旅游解说系统，
建立或设立事项
-/
def check_63da0db82e1a_29 : Rule := ⟨.establish, "乡村旅游景点", "规范的旅游解说系统"⟩
theorem rule_63da0db82e1a_29 (e : Evidence) :
    review check_63da0db82e1a_29 e = .missing ↔ gap check_63da0db82e1a_29 e :=
  gap_iff check_63da0db82e1a_29 e
example : tests check_63da0db82e1a_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第五条（节选）　市、县（区）人民政府应当将义务植树工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_6ff530eceab7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "义务植树工作"⟩
theorem rule_6ff530eceab7_5 (e : Evidence) :
    review check_6ff530eceab7_5 e = .missing ↔ gap check_6ff530eceab7_5 e :=
  gap_iff check_6ff530eceab7_5 e
example : tests check_6ff530eceab7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十四条（节选）　市、县（区）林草行政主管部门应当建立义务植树电子登记卡制度。
建立或设立事项
-/
def check_6ff530eceab7_14 : Rule := ⟨.establish, "市、县（区）林草行政主管部门", "义务植树电子登记卡制度"⟩
theorem rule_6ff530eceab7_14 (e : Evidence) :
    review check_6ff530eceab7_14 e = .missing ↔ gap check_6ff530eceab7_14 e :=
  gap_iff check_6ff530eceab7_14 e
example : tests check_6ff530eceab7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第五条（节选）　市、县（区）人民政府应当将城市管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_acc75c4018f7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市管理"⟩
theorem rule_acc75c4018f7_5 (e : Evidence) :
    review check_acc75c4018f7_5 e = .missing ↔ gap check_acc75c4018f7_5 e :=
  gap_iff check_acc75c4018f7_5 e
example : tests check_acc75c4018f7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十四条（节选）　市、县（区）人民政府应当制定相应的城市管理突发事件应急预案，
制定文件
-/
def check_acc75c4018f7_14 : Rule := ⟨.formulate, "市、县（区）人民政府", "相应的城市管理突发事件应急预案"⟩
theorem rule_acc75c4018f7_14 (e : Evidence) :
    review check_acc75c4018f7_14 e = .missing ↔ gap check_acc75c4018f7_14 e :=
  gap_iff check_acc75c4018f7_14 e
example : tests check_acc75c4018f7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十八条（节选）　城市管理主管部门和有关部门应当建立巡查制度，
建立或设立事项
-/
def check_acc75c4018f7_48 : Rule := ⟨.establish, "城市管理主管部门和有关部门", "巡查制度"⟩
theorem rule_acc75c4018f7_48 (e : Evidence) :
    review check_acc75c4018f7_48 e = .missing ↔ gap check_acc75c4018f7_48 e :=
  gap_iff check_acc75c4018f7_48 e
example : tests check_acc75c4018f7_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四条（节选）　市、县（区）应当建立党委、政府主要负责人共同负责的基层社会治理领导机构，
建立或设立事项
-/
def check_f0e6ee2ddbb1_4 : Rule := ⟨.establish, "市、县（区）", "党委、政府主要负责人共同负责的基层社会治理领导机构"⟩
theorem rule_f0e6ee2ddbb1_4 (e : Evidence) :
    review check_f0e6ee2ddbb1_4 e = .missing ↔ gap check_f0e6ee2ddbb1_4 e :=
  gap_iff check_f0e6ee2ddbb1_4 e
example : tests check_f0e6ee2ddbb1_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第五条（节选）　市、县（区）人民政府应当将基层社会治理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f0e6ee2ddbb1_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "基层社会治理"⟩
theorem rule_f0e6ee2ddbb1_5 (e : Evidence) :
    review check_f0e6ee2ddbb1_5 e = .missing ↔ gap check_f0e6ee2ddbb1_5 e :=
  gap_iff check_f0e6ee2ddbb1_5 e
example : tests check_f0e6ee2ddbb1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十三条（节选）　市、县（区）人民政府应当将社区公共场所建设纳入县（区）、乡镇国土空间总体规划和村庄规划；
纳入或列入事项
-/
def check_f0e6ee2ddbb1_13 : Rule := ⟨.includeIn "县（区）、乡镇国土空间总体规划和村庄规划", "市、县（区）人民政府", "社区公共场所建设"⟩
theorem rule_f0e6ee2ddbb1_13 (e : Evidence) :
    review check_f0e6ee2ddbb1_13 e = .missing ↔ gap check_f0e6ee2ddbb1_13 e :=
  gap_iff check_f0e6ee2ddbb1_13 e
example : tests check_f0e6ee2ddbb1_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十一条（节选）　市、县（区）人民政府及其相关部门应当健全完善市、县（区）、乡镇和街道办事处、社区四级网格化管理服务系统。
健全或完善事项
-/
def check_f0e6ee2ddbb1_21 : Rule := ⟨.improve, "市、县（区）人民政府及其相关部门", "完善市、县（区）、乡镇和街道办事处、社区四级网格化管理服务系统"⟩
theorem rule_f0e6ee2ddbb1_21 (e : Evidence) :
    review check_f0e6ee2ddbb1_21 e = .missing ↔ gap check_f0e6ee2ddbb1_21 e :=
  gap_iff check_f0e6ee2ddbb1_21 e
example : tests check_f0e6ee2ddbb1_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十条（节选）　社区应当建立健全联系群众和主动帮扶机制，
建立与健全事项
-/
def check_f0e6ee2ddbb1_40 : Rule := ⟨.both, "社区", "联系群众和主动帮扶机制"⟩
theorem rule_f0e6ee2ddbb1_40 (e : Evidence) :
    review check_f0e6ee2ddbb1_40 e = .missing ↔ gap check_f0e6ee2ddbb1_40 e :=
  gap_iff check_f0e6ee2ddbb1_40 e
example : tests check_f0e6ee2ddbb1_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第五条（节选）　市、县（区）人民政府应当将平安建设纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_f044ec505346_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（区）人民政府", "平安建设"⟩
theorem rule_f044ec505346_5 (e : Evidence) :
    review check_f044ec505346_5 e = .missing ↔ gap check_f044ec505346_5 e :=
  gap_iff check_f044ec505346_5 e
example : tests check_f044ec505346_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门，乡镇人民政府、街道办事处应当建立健全重大决策风险评估机制。
建立与健全事项
-/
def check_f044ec505346_9 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门，乡镇人民政府、街道办事处", "重大决策风险评估机制"⟩
theorem rule_f044ec505346_9 (e : Evidence) :
    review check_f044ec505346_9 e = .missing ↔ gap check_f044ec505346_9 e :=
  gap_iff check_f044ec505346_9 e
example : tests check_f044ec505346_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门，乡镇人民政府和街道办事处应当建立健全社会风险研判和预测预警制度，
建立与健全事项
-/
def check_f044ec505346_10 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门，乡镇人民政府和街道办事处", "社会风险研判和预测预警制度"⟩
theorem rule_f044ec505346_10 (e : Evidence) :
    review check_f044ec505346_10 e = .missing ↔ gap check_f044ec505346_10 e :=
  gap_iff check_f044ec505346_10 e
example : tests check_f044ec505346_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十四条（节选）　市、县（区）人民政府应当将河湟文化保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_1d37096abfea_14 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "河湟文化保护工作"⟩
theorem rule_1d37096abfea_14 (e : Evidence) :
    review check_1d37096abfea_14 e = .missing ↔ gap check_1d37096abfea_14 e :=
  gap_iff check_1d37096abfea_14 e
example : tests check_1d37096abfea_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立河湟文化传承机制，
建立或设立事项
-/
def check_1d37096abfea_31 : Rule := ⟨.establish, "市、县（区）人民政府", "河湟文化传承机制"⟩
theorem rule_1d37096abfea_31 (e : Evidence) :
    review check_1d37096abfea_31 e = .missing ↔ gap check_1d37096abfea_31 e :=
  gap_iff check_1d37096abfea_31 e
example : tests check_1d37096abfea_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第四条（节选）　市、县（区）人民政府应当将爱国卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_872408d1a3ee_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "爱国卫生工作"⟩
theorem rule_872408d1a3ee_4 (e : Evidence) :
    review check_872408d1a3ee_4 e = .missing ↔ gap check_872408d1a3ee_4 e :=
  gap_iff check_872408d1a3ee_4 e
example : tests check_872408d1a3ee_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十条（节选）　市、县（区）人民政府体育主管部门应当健全全民健身公共服务体系，
健全或完善事项
-/
def check_872408d1a3ee_20 : Rule := ⟨.improve, "市、县（区）人民政府体育主管部门", "全民健身公共服务体系"⟩
theorem rule_872408d1a3ee_20 (e : Evidence) :
    review check_872408d1a3ee_20 e = .missing ↔ gap check_872408d1a3ee_20 e :=
  gap_iff check_872408d1a3ee_20 e
example : tests check_872408d1a3ee_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十条（节选）　市、区人民政府应当制定相应的城市管理突发事件应急预案，
制定文件
-/
def check_bb8826a2bb84_30 : Rule := ⟨.formulate, "市、区人民政府", "相应的城市管理突发事件应急预案"⟩
theorem rule_bb8826a2bb84_30 (e : Evidence) :
    review check_bb8826a2bb84_30 e = .missing ↔ gap check_bb8826a2bb84_30 e :=
  gap_iff check_bb8826a2bb84_30 e
example : tests check_bb8826a2bb84_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十七条（节选）　国家机关和使用财政资金的其他组织，应当建立绿色采购制度，
建立或设立事项
-/
def check_bb8826a2bb84_37 : Rule := ⟨.establish, "国家机关和使用财政资金的其他组织，", "绿色采购制度"⟩
theorem rule_bb8826a2bb84_37 (e : Evidence) :
    review check_bb8826a2bb84_37 e = .missing ↔ gap check_bb8826a2bb84_37 e :=
  gap_iff check_bb8826a2bb84_37 e
example : tests check_bb8826a2bb84_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十一条（节选）　市、区人民政府应当建立绿色宜居城市建设目标责任制和考核评价制度，
建立或设立事项
-/
def check_bb8826a2bb84_41 : Rule := ⟨.establish, "市、区人民政府", "绿色宜居城市建设目标责任制和考核评价制度"⟩
theorem rule_bb8826a2bb84_41 (e : Evidence) :
    review check_bb8826a2bb84_41 e = .missing ↔ gap check_bb8826a2bb84_41 e :=
  gap_iff check_bb8826a2bb84_41 e
example : tests check_bb8826a2bb84_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十二条（节选）　市、区人民政府应当建立绿色宜居城市建设评估机制，
建立或设立事项
-/
def check_bb8826a2bb84_42 : Rule := ⟨.establish, "市、区人民政府", "绿色宜居城市建设评估机制"⟩
theorem rule_bb8826a2bb84_42 (e : Evidence) :
    review check_bb8826a2bb84_42 e = .missing ↔ gap check_bb8826a2bb84_42 e :=
  gap_iff check_bb8826a2bb84_42 e
example : tests check_bb8826a2bb84_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十一条（节选）　村口应当设立地名标识。
建立或设立事项
-/
def check_8935f8495fab_11 : Rule := ⟨.establish, "村口", "地名标识"⟩
theorem rule_8935f8495fab_11 (e : Evidence) :
    review check_8935f8495fab_11 e = .missing ↔ gap check_8935f8495fab_11 e :=
  gap_iff check_8935f8495fab_11 e
example : tests check_8935f8495fab_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十五条（节选）　村卫生室应当建立统一、规范的村民健康档案，
建立或设立事项
-/
def check_8935f8495fab_15 : Rule := ⟨.establish, "村卫生室", "统一、规范的村民健康档案"⟩
theorem rule_8935f8495fab_15 (e : Evidence) :
    review check_8935f8495fab_15 e = .missing ↔ gap check_8935f8495fab_15 e :=
  gap_iff check_8935f8495fab_15 e
example : tests check_8935f8495fab_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十六条（节选）　市、县（区）、乡（镇）人民政府应当建立美丽乡村建设经费多元化投入机制，
建立或设立事项
-/
def check_8935f8495fab_46 : Rule := ⟨.establish, "市、县（区）、乡（镇）人民政府", "美丽乡村建设经费多元化投入机制"⟩
theorem rule_8935f8495fab_46 (e : Evidence) :
    review check_8935f8495fab_46 e = .missing ↔ gap check_8935f8495fab_46 e :=
  gap_iff check_8935f8495fab_46 e
example : tests check_8935f8495fab_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
