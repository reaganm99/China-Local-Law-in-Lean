import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十四条（节选）　市、县（市、区）人大常委会应当建立健全人大代表联络站考核评优和激励制度，
建立与健全事项
-/
def check_599152f2ac93_24 : Rule := ⟨.both, "市、县（市、区）人大常委会", "人大代表联络站考核评优和激励制度"⟩
theorem rule_599152f2ac93_24 (e : Evidence) :
    review check_599152f2ac93_24 e = .missing ↔ gap check_599152f2ac93_24 e :=
  gap_iff check_599152f2ac93_24 e
example : tests check_599152f2ac93_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十四条（节选）　市、县（市、区）人民政府和人民法院应当建立企业破产财产处置联动机制，
建立或设立事项
-/
def check_99ca78556179_24 : Rule := ⟨.establish, "市、县（市、区）人民政府和人民法院", "企业破产财产处置联动机制"⟩
theorem rule_99ca78556179_24 (e : Evidence) :
    review check_99ca78556179_24 e = .missing ↔ gap check_99ca78556179_24 e :=
  gap_iff check_99ca78556179_24 e
example : tests check_99ca78556179_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当将南孔文化人才建设纳入人才队伍建设规划，
纳入或列入事项
-/
def check_a7216d840af1_38 : Rule := ⟨.includeIn "人才队伍建设规划", "市、县（市、区）人民政府及其有关部门", "南孔文化人才建设"⟩
theorem rule_a7216d840af1_38 (e : Evidence) :
    review check_a7216d840af1_38 e = .missing ↔ gap check_a7216d840af1_38 e :=
  gap_iff check_a7216d840af1_38 e
example : tests check_a7216d840af1_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十一条（节选）　围棋赛事活动主办方和承办方应当建立赛事组织机制，
建立或设立事项
-/
def check_1c458dddcc82_31 : Rule := ⟨.establish, "围棋赛事活动主办方和承办方", "赛事组织机制"⟩
theorem rule_1c458dddcc82_31 (e : Evidence) :
    review check_1c458dddcc82_31 e = .missing ↔ gap check_1c458dddcc82_31 e :=
  gap_iff check_1c458dddcc82_31 e
example : tests check_1c458dddcc82_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立以产业生态化和生态产业化为主体的生态经济体系，
建立或设立事项
-/
def check_6479b605db2b_19 : Rule := ⟨.establish, "市、县（市、区）人民政府", "以产业生态化和生态产业化为主体的生态经济体系"⟩
theorem rule_6479b605db2b_19 (e : Evidence) :
    review check_6479b605db2b_19 e = .missing ↔ gap check_6479b605db2b_19 e :=
  gap_iff check_6479b605db2b_19 e
example : tests check_6479b605db2b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立科学完备的市容和环境卫生基础设施体系、专业作业服务体系和智慧管理体系。
建立或设立事项
-/
def check_982e4f2c8726_3 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科学完备的市容和环境卫生基础设施体系、专业作业服务体系和智慧管理体系"⟩
theorem rule_982e4f2c8726_3 (e : Evidence) :
    review check_982e4f2c8726_3 e = .missing ↔ gap check_982e4f2c8726_3 e :=
  gap_iff check_982e4f2c8726_3 e
example : tests check_982e4f2c8726_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将海绵城市建设管理情况纳入城市体检指标体系，
纳入或列入事项
-/
def check_bf81089d071e_29 : Rule := ⟨.includeIn "城市体检指标体系", "市、县（市、区）人民政府", "海绵城市建设管理情况"⟩
theorem rule_bf81089d071e_29 (e : Evidence) :
    review check_bf81089d071e_29 e = .missing ↔ gap check_bf81089d071e_29 e :=
  gap_iff check_bf81089d071e_29 e
example : tests check_bf81089d071e_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第八条（节选）　市、县（市、区）特种设备安全监督管理部门应当建立电梯安全信息监管系统，
建立或设立事项
-/
def check_3bfcc3faa787_8 : Rule := ⟨.establish, "市、县（市、区）特种设备安全监督管理部门", "电梯安全信息监管系统"⟩
theorem rule_3bfcc3faa787_8 (e : Evidence) :
    review check_3bfcc3faa787_8 e = .missing ↔ gap check_3bfcc3faa787_8 e :=
  gap_iff check_3bfcc3faa787_8 e
example : tests check_3bfcc3faa787_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十三条（节选）　年综合能源消费总量一千吨标准煤以上的用能单位，以及国家机关、事业单位等公共机构，应当设立单位碳账户。
建立或设立事项
-/
def check_4d16a80d1738_13 : Rule := ⟨.establish, "年综合能源消费总量一千吨标准煤以上的用能单位，以及国家机关、事业单位等公共机构，", "单位碳账户"⟩
theorem rule_4d16a80d1738_13 (e : Evidence) :
    review check_4d16a80d1738_13 e = .missing ↔ gap check_4d16a80d1738_13 e :=
  gap_iff check_4d16a80d1738_13 e
example : tests check_4d16a80d1738_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十六条（节选）　科学技术、财政等主管部门应当健全财政资助的科技项目经费管理使用制度，
健全或完善事项
-/
def check_0cd8da420cc0_26 : Rule := ⟨.improve, "科学技术、财政等主管部门", "财政资助的科技项目经费管理使用制度"⟩
theorem rule_0cd8da420cc0_26 (e : Evidence) :
    review check_0cd8da420cc0_26 e = .missing ↔ gap check_0cd8da420cc0_26 e :=
  gap_iff check_0cd8da420cc0_26 e
example : tests check_0cd8da420cc0_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定校企合作激励政策，
制定文件
-/
def check_0bf9c85e0836_15 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "校企合作激励政策"⟩
theorem rule_0bf9c85e0836_15 (e : Evidence) :
    review check_0bf9c85e0836_15 e = .missing ↔ gap check_0bf9c85e0836_15 e :=
  gap_iff check_0bf9c85e0836_15 e
example : tests check_0bf9c85e0836_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
