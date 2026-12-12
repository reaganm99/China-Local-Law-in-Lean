import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四条（节选）　市、县级人民政府应当将农村生活环境保护管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b4f1c5c264b9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "农村生活环境保护管理工作"⟩
theorem rule_b4f1c5c264b9_4 (e : Evidence) :
    review check_b4f1c5c264b9_4 e = .missing ↔ gap check_b4f1c5c264b9_4 e :=
  gap_iff check_b4f1c5c264b9_4 e
example : tests check_b4f1c5c264b9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十九条（节选）　市人民政府及其生态环境主管部门、南广河流域县级人民政府和其他负有生态环境保护监督管理职责的部门，应当建立和完善南广河流域生态环境监测信息共享、风险报告和预警、应急机制。
建立与健全事项
-/
def check_3e0cae0666fa_29 : Rule := ⟨.both, "市人民政府及其生态环境主管部门、南广河流域县级人民政府和其他负有生态环境保护监督管理职责的部门，", "南广河流域生态环境监测信息共享、风险报告和预警、应急机制"⟩
theorem rule_3e0cae0666fa_29 (e : Evidence) :
    review check_3e0cae0666fa_29 e = .missing ↔ gap check_3e0cae0666fa_29 e :=
  gap_iff check_3e0cae0666fa_29 e
example : tests check_3e0cae0666fa_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第二十六条（节选）　道路改造、绿地改造、城市更新等项目，应当制定树木保护方案，
制定文件
-/
def check_861b96fa9ff0_26 : Rule := ⟨.formulate, "道路改造、绿地改造、城市更新等项目，", "树木保护方案"⟩
theorem rule_861b96fa9ff0_26 (e : Evidence) :
    review check_861b96fa9ff0_26 e = .missing ↔ gap check_861b96fa9ff0_26 e :=
  gap_iff check_861b96fa9ff0_26 e
example : tests check_861b96fa9ff0_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第四条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_614c6c0a2801_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_614c6c0a2801_4 (e : Evidence) :
    review check_614c6c0a2801_4 e = .missing ↔ gap check_614c6c0a2801_4 e :=
  gap_iff check_614c6c0a2801_4 e
example : tests check_614c6c0a2801_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十一条（节选）　市、县级人民政府城市管理行政主管部门应当建立停车综合管理服务平台，
建立或设立事项
-/
def check_2cebf5a3fb07_21 : Rule := ⟨.establish, "市、县级人民政府城市管理行政主管部门", "停车综合管理服务平台"⟩
theorem rule_2cebf5a3fb07_21 (e : Evidence) :
    review check_2cebf5a3fb07_21 e = .missing ↔ gap check_2cebf5a3fb07_21 e :=
  gap_iff check_2cebf5a3fb07_21 e
example : tests check_2cebf5a3fb07_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第三十九条（节选）　李庄古镇保护范围内进行影视摄制、举办大型群众性活动等，其组织者应当制定保护方案和安全应急预案，
制定文件
-/
def check_d25f127fa427_39 : Rule := ⟨.formulate, "李庄古镇保护范围内进行影视摄制、举办大型群众性活动等，其组织者", "保护方案和安全应急预案"⟩
theorem rule_d25f127fa427_39 (e : Evidence) :
    review check_d25f127fa427_39 e = .missing ↔ gap check_d25f127fa427_39 e :=
  gap_iff check_d25f127fa427_39 e
example : tests check_d25f127fa427_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十条（节选）　市、县级人民政府有关主管部门应当将海绵城市建设相关要求和内容纳入国土空间总体规划、详细规划以及城市更新、道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划，
纳入或列入事项
-/
def check_bc812ecb41d5_10 : Rule := ⟨.includeIn "国土空间总体规划、详细规划以及城市更新、道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划", "市、县级人民政府有关主管部门", "海绵城市建设相关要求和内容"⟩
theorem rule_bc812ecb41d5_10 (e : Evidence) :
    review check_bc812ecb41d5_10 e = .missing ↔ gap check_bc812ecb41d5_10 e :=
  gap_iff check_bc812ecb41d5_10 e
example : tests check_bc812ecb41d5_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十七条（节选）　市、县级人民政府住房城乡建设、水行政等主管部门应当将海绵城市建设内容纳入建设工程质量监督范围，
纳入或列入事项
-/
def check_bc812ecb41d5_17 : Rule := ⟨.includeIn "建设工程质量监督范围", "市、县级人民政府住房城乡建设、水行政等主管部门", "海绵城市建设内容"⟩
theorem rule_bc812ecb41d5_17 (e : Evidence) :
    review check_bc812ecb41d5_17 e = .missing ↔ gap check_bc812ecb41d5_17 e :=
  gap_iff check_bc812ecb41d5_17 e
example : tests check_bc812ecb41d5_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十条（节选）　快递、外卖等服务企业和互联网电动自行车租赁企业应当将落实道路交通安全、停放充电消防安全相关要求纳入企业管理制度、考核指标、平台算法等的重要内容，
纳入或列入事项
-/
def check_9c7c73fd3ca0_20 : Rule := ⟨.includeIn "企业管理制度、考核指标、平台算法等的重要内容", "快递、外卖等服务企业和互联网电动自行车租赁企业", "落实道路交通安全、停放充电消防安全相关要求"⟩
theorem rule_9c7c73fd3ca0_20 (e : Evidence) :
    review check_9c7c73fd3ca0_20 e = .missing ↔ gap check_9c7c73fd3ca0_20 e :=
  gap_iff check_9c7c73fd3ca0_20 e
example : tests check_9c7c73fd3ca0_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第二十七条（节选）　市、县级人民政府文化旅游主管部门和酒类产业主管部门应当建立白酒传统酿造技艺代表人档案，
建立或设立事项
-/
def check_bfd71880517c_27 : Rule := ⟨.establish, "市、县级人民政府文化旅游主管部门和酒类产业主管部门", "白酒传统酿造技艺代表人档案"⟩
theorem rule_bfd71880517c_27 (e : Evidence) :
    review check_bfd71880517c_27 e = .missing ↔ gap check_bfd71880517c_27 e :=
  gap_iff check_bfd71880517c_27 e
example : tests check_bfd71880517c_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第五条（节选）　市人民政府应当建立协调机制，
建立或设立事项
-/
def check_17c773133541_5 : Rule := ⟨.establish, "市人民政府", "协调机制"⟩
theorem rule_17c773133541_5 (e : Evidence) :
    review check_17c773133541_5 e = .missing ↔ gap check_17c773133541_5 e :=
  gap_iff check_17c773133541_5 e
example : tests check_17c773133541_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第五条（节选）　市、县级人民政府应当将茶文化保护所需经费列入本级预算，
纳入或列入事项
-/
def check_e092c89d0bea_5 : Rule := ⟨.includeIn "本级预算", "市、县级人民政府", "茶文化保护所需经费"⟩
theorem rule_e092c89d0bea_5 (e : Evidence) :
    review check_e092c89d0bea_5 e = .missing ↔ gap check_e092c89d0bea_5 e :=
  gap_iff check_e092c89d0bea_5 e
example : tests check_e092c89d0bea_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第八条（节选）　市、县级人民政府应当将违法建设治理工作经费纳入本级预算。
纳入或列入事项
-/
def check_dbf9364c4ded_8 : Rule := ⟨.includeIn "本级预算", "市、县级人民政府", "违法建设治理工作经费"⟩
theorem rule_dbf9364c4ded_8 (e : Evidence) :
    review check_dbf9364c4ded_8 e = .missing ↔ gap check_dbf9364c4ded_8 e :=
  gap_iff check_dbf9364c4ded_8 e
example : tests check_dbf9364c4ded_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
