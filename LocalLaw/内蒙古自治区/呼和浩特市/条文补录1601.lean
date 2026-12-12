import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第四条（节选）　市人民政府和新城区、回民区、玉泉区、赛罕区人民政府应当将环城水带保护工作纳入本级国民经济和社会发展规划、流域综合治理和统筹发展规划，
纳入或列入事项
-/
def check_40258fe1ead0_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、流域综合治理和统筹发展规划", "市人民政府和新城区、回民区、玉泉区、赛罕区人民政府", "环城水带保护工作"⟩
theorem rule_40258fe1ead0_4 (e : Evidence) :
    review check_40258fe1ead0_4 e = .missing ↔ gap check_40258fe1ead0_4 e :=
  gap_iff check_40258fe1ead0_4 e
example : tests check_40258fe1ead0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十六条（节选）　负责起草地方性法规草案的部门、单位和起草小组，应当制定工作计划，
制定文件
-/
def check_6d9f1df4566d_16 : Rule := ⟨.formulate, "负责起草地方性法规草案的部门、单位和起草小组，", "工作计划"⟩
theorem rule_6d9f1df4566d_16 (e : Evidence) :
    review check_6d9f1df4566d_16 e = .missing ↔ gap check_6d9f1df4566d_16 e :=
  gap_iff check_6d9f1df4566d_16 e
example : tests check_6d9f1df4566d_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第五条（节选）　市、旗县区人民政府应当将发展中医药事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_12f800b63261_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县区人民政府", "发展中医药事业"⟩
theorem rule_12f800b63261_5 (e : Evidence) :
    review check_12f800b63261_5 e = .missing ↔ gap check_12f800b63261_5 e :=
  gap_iff check_12f800b63261_5 e
example : tests check_12f800b63261_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第五条（节选）　市、旗县区人民政府应当将再生水利用设施建设资金列入财政预算，
纳入或列入事项
-/
def check_f939f8f6d0f4_5 : Rule := ⟨.includeIn "财政预算", "市、旗县区人民政府", "再生水利用设施建设资金"⟩
theorem rule_f939f8f6d0f4_5 (e : Evidence) :
    review check_f939f8f6d0f4_5 e = .missing ↔ gap check_f939f8f6d0f4_5 e :=
  gap_iff check_f939f8f6d0f4_5 e
example : tests check_f939f8f6d0f4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十条（节选）　市、旗县区人民政府文物、公安、民政、住房和城乡建设、交通运输等主管部门应当将博物馆标识纳入路标、路牌、公共交通、地图、卫星导航等城市标识系统。
纳入或列入事项
-/
def check_088866b86a31_20 : Rule := ⟨.includeIn "路标、路牌、公共交通、地图、卫星导航等城市标识系统", "市、旗县区人民政府文物、公安、民政、住房和城乡建设、交通运输等主管部门", "博物馆标识"⟩
theorem rule_088866b86a31_20 (e : Evidence) :
    review check_088866b86a31_20 e = .missing ↔ gap check_088866b86a31_20 e :=
  gap_iff check_088866b86a31_20 e
example : tests check_088866b86a31_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十八条（节选）　市、旗县区人民政府应当将国有博物馆的正常运行经费列入本级财政预算。
纳入或列入事项
-/
def check_088866b86a31_28 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "国有博物馆的正常运行经费"⟩
theorem rule_088866b86a31_28 (e : Evidence) :
    review check_088866b86a31_28 e = .missing ↔ gap check_088866b86a31_28 e :=
  gap_iff check_088866b86a31_28 e
example : tests check_088866b86a31_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
原文节选
第十条（节选）　负责培训国家机关工作人员的教育机构，应当将国防教育纳入培训计划，
纳入或列入事项
-/
def check_e3b179dc95d2_10 : Rule := ⟨.includeIn "培训计划", "负责培训国家机关工作人员的教育机构，", "国防教育"⟩
theorem rule_e3b179dc95d2_10 (e : Evidence) :
    review check_e3b179dc95d2_10 e = .missing ↔ gap check_e3b179dc95d2_10 e :=
  gap_iff check_e3b179dc95d2_10 e
example : tests check_e3b179dc95d2_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十四条（节选）　价格主管部门应当完善供热成本监审制度，
健全或完善事项
-/
def check_56ef24c27cfe_34 : Rule := ⟨.improve, "价格主管部门", "供热成本监审制度"⟩
theorem rule_56ef24c27cfe_34 (e : Evidence) :
    review check_56ef24c27cfe_34 e = .missing ↔ gap check_56ef24c27cfe_34 e :=
  gap_iff check_56ef24c27cfe_34 e
example : tests check_56ef24c27cfe_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第八条（节选）　市人民政府应当建立城市公共汽车客运成本费用评价制度、政策性亏损评估制度，
建立或设立事项
-/
def check_207b63113ee8_8 : Rule := ⟨.establish, "市人民政府", "城市公共汽车客运成本费用评价制度、政策性亏损评估制度"⟩
theorem rule_207b63113ee8_8 (e : Evidence) :
    review check_207b63113ee8_8 e = .missing ↔ gap check_207b63113ee8_8 e :=
  gap_iff check_207b63113ee8_8 e
example : tests check_207b63113ee8_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第六条（节选）　市、区人民政府应当将城市排水基础设施建设、改造纳入城市基础设施建设计划，
纳入或列入事项
-/
def check_8b736f9ce5ff_6 : Rule := ⟨.includeIn "城市基础设施建设计划", "市、区人民政府", "城市排水基础设施建设、改造"⟩
theorem rule_8b736f9ce5ff_6 (e : Evidence) :
    review check_8b736f9ce5ff_6 e = .missing ↔ gap check_8b736f9ce5ff_6 e :=
  gap_iff check_8b736f9ce5ff_6 e
example : tests check_8b736f9ce5ff_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第八条（节选）　市、区人民政府应当将发展城市排水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8b736f9ce5ff_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "发展城市排水事业"⟩
theorem rule_8b736f9ce5ff_8 (e : Evidence) :
    review check_8b736f9ce5ff_8 e = .missing ↔ gap check_8b736f9ce5ff_8 e :=
  gap_iff check_8b736f9ce5ff_8 e
example : tests check_8b736f9ce5ff_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四条（节选）　市、区人民政府应当把城市绿化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e4c762e9c138_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市绿化"⟩
theorem rule_e4c762e9c138_4 (e : Evidence) :
    review check_e4c762e9c138_4 e = .missing ↔ gap check_e4c762e9c138_4 e :=
  gap_iff check_e4c762e9c138_4 e
example : tests check_e4c762e9c138_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第五条（节选）　市和旗县区人民政府应当建立经费保障机制，
建立或设立事项
-/
def check_e87c20c9ba9e_5 : Rule := ⟨.establish, "市和旗县区人民政府", "经费保障机制"⟩
theorem rule_e87c20c9ba9e_5 (e : Evidence) :
    review check_e87c20c9ba9e_5 e = .missing ↔ gap check_e87c20c9ba9e_5 e :=
  gap_iff check_e87c20c9ba9e_5 e
example : tests check_e87c20c9ba9e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第四条（节选）　市和旗县区人民政府应当将大气污染防治工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_27e40f54ab2c_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市和旗县区人民政府", "大气污染防治工作"⟩
theorem rule_27e40f54ab2c_4 (e : Evidence) :
    review check_27e40f54ab2c_4 e = .missing ↔ gap check_27e40f54ab2c_4 e :=
  gap_iff check_27e40f54ab2c_4 e
example : tests check_27e40f54ab2c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第六条（节选）　市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府应当将大青山前坡生态保护经费列入本级财政预算，
纳入或列入事项
-/
def check_ccca55c5d98f_6 : Rule := ⟨.includeIn "本级财政预算", "市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府", "大青山前坡生态保护经费"⟩
theorem rule_ccca55c5d98f_6 (e : Evidence) :
    review check_ccca55c5d98f_6 e = .missing ↔ gap check_ccca55c5d98f_6 e :=
  gap_iff check_ccca55c5d98f_6 e
example : tests check_ccca55c5d98f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十三条（节选）　市、旗县区人民政府与同级工会应当建立联席会议制度，
建立或设立事项
-/
def check_267bdf562330_13 : Rule := ⟨.establish, "市、旗县区人民政府与同级工会", "联席会议制度"⟩
theorem rule_267bdf562330_13 (e : Evidence) :
    review check_267bdf562330_13 e = .missing ↔ gap check_267bdf562330_13 e :=
  gap_iff check_267bdf562330_13 e
example : tests check_267bdf562330_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十七条（节选）　工会应当建立独立银行账户。
建立或设立事项
-/
def check_267bdf562330_27 : Rule := ⟨.establish, "工会", "独立银行账户"⟩
theorem rule_267bdf562330_27 (e : Evidence) :
    review check_267bdf562330_27 e = .missing ↔ gap check_267bdf562330_27 e :=
  gap_iff check_267bdf562330_27 e
example : tests check_267bdf562330_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十四条（节选）　市、旗县区人民政府应当建立健全覆盖全民、贯穿全程、辐射全域、便捷高效的全方位公共就业服务体系。
建立与健全事项
-/
def check_b867e2a67988_24 : Rule := ⟨.both, "市、旗县区人民政府", "覆盖全民、贯穿全程、辐射全域、便捷高效的全方位公共就业服务体系"⟩
theorem rule_b867e2a67988_24 (e : Evidence) :
    review check_b867e2a67988_24 e = .missing ↔ gap check_b867e2a67988_24 e :=
  gap_iff check_b867e2a67988_24 e
example : tests check_b867e2a67988_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十五条（节选）　市、旗县区人民政府及其有关部门应当将个体经营、非全日制用工和新就业形态等灵活就业劳动者纳入就业公共服务范围，
纳入或列入事项
-/
def check_b867e2a67988_45 : Rule := ⟨.includeIn "就业公共服务范围", "市、旗县区人民政府及其有关部门", "个体经营、非全日制用工和新就业形态等灵活就业劳动者"⟩
theorem rule_b867e2a67988_45 (e : Evidence) :
    review check_b867e2a67988_45 e = .missing ↔ gap check_b867e2a67988_45 e :=
  gap_iff check_b867e2a67988_45 e
example : tests check_b867e2a67988_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十条（节选）　市、旗县区人民政府应当建立健全促进就业工作目标责任制，
建立与健全事项
-/
def check_b867e2a67988_50 : Rule := ⟨.both, "市、旗县区人民政府", "促进就业工作目标责任制"⟩
theorem rule_b867e2a67988_50 (e : Evidence) :
    review check_b867e2a67988_50 e = .missing ↔ gap check_b867e2a67988_50 e :=
  gap_iff check_b867e2a67988_50 e
example : tests check_b867e2a67988_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第五条（节选）　市、旗县区人民政府应当将房屋使用安全监督管理专项经费纳入财政预算，
纳入或列入事项
-/
def check_c6254c05db57_5 : Rule := ⟨.includeIn "财政预算", "市、旗县区人民政府", "房屋使用安全监督管理专项经费"⟩
theorem rule_c6254c05db57_5 (e : Evidence) :
    review check_c6254c05db57_5 e = .missing ↔ gap check_c6254c05db57_5 e :=
  gap_iff check_c6254c05db57_5 e
example : tests check_c6254c05db57_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三十三条（节选）　市、旗县区人民政府应当建立房屋使用安全应急抢险组织，
建立或设立事项
-/
def check_c6254c05db57_33 : Rule := ⟨.establish, "市、旗县区人民政府", "房屋使用安全应急抢险组织"⟩
theorem rule_c6254c05db57_33 (e : Evidence) :
    review check_c6254c05db57_33 e = .missing ↔ gap check_c6254c05db57_33 e :=
  gap_iff check_c6254c05db57_33 e
example : tests check_c6254c05db57_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三十九条（节选）　乡镇、街道办事处应当建立房屋使用安全管理投诉协调机制，
建立或设立事项
-/
def check_c6254c05db57_39 : Rule := ⟨.establish, "乡镇、街道办事处", "房屋使用安全管理投诉协调机制"⟩
theorem rule_c6254c05db57_39 (e : Evidence) :
    review check_c6254c05db57_39 e = .missing ↔ gap check_c6254c05db57_39 e :=
  gap_iff check_c6254c05db57_39 e
example : tests check_c6254c05db57_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十二条（节选）　承担公共服务职能的企事业单位，应当建立健全公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_31938b23826a_22 : Rule := ⟨.both, "承担公共服务职能的企事业单位，", "公共服务保障和应急处置等工作机制"⟩
theorem rule_31938b23826a_22 (e : Evidence) :
    review check_31938b23826a_22 e = .missing ↔ gap check_31938b23826a_22 e :=
  gap_iff check_31938b23826a_22 e
example : tests check_31938b23826a_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十二条（节选）　市接诉即办工作管理部门和承办单位应当建立健全12345热线信息安全保障机制，
建立与健全事项
-/
def check_31938b23826a_32 : Rule := ⟨.both, "市接诉即办工作管理部门和承办单位", "12345热线信息安全保障机制"⟩
theorem rule_31938b23826a_32 (e : Evidence) :
    review check_31938b23826a_32 e = .missing ↔ gap check_31938b23826a_32 e :=
  gap_iff check_31938b23826a_32 e
example : tests check_31938b23826a_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十四条（节选）　市接诉即办工作管理部门和各级承办单位应当建立接诉即办工作公开制度，
建立或设立事项
-/
def check_31938b23826a_34 : Rule := ⟨.establish, "市接诉即办工作管理部门和各级承办单位", "接诉即办工作公开制度"⟩
theorem rule_31938b23826a_34 (e : Evidence) :
    review check_31938b23826a_34 e = .missing ↔ gap check_31938b23826a_34 e :=
  gap_iff check_31938b23826a_34 e
example : tests check_31938b23826a_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第四条（节选）　市、旗县区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_693b3424b1c4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、旗县区人民政府", "文明行为促进工作"⟩
theorem rule_693b3424b1c4_4 (e : Evidence) :
    review check_693b3424b1c4_4 e = .missing ↔ gap check_693b3424b1c4_4 e :=
  gap_iff check_693b3424b1c4_4 e
example : tests check_693b3424b1c4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十一条（节选）　文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口服务行业应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_693b3424b1c4_31 : Rule := ⟨.formulate, "文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口服务行业", "职业道德规范和优质服务标准"⟩
theorem rule_693b3424b1c4_31 (e : Evidence) :
    review check_693b3424b1c4_31 e = .missing ↔ gap check_693b3424b1c4_31 e :=
  gap_iff check_693b3424b1c4_31 e
example : tests check_693b3424b1c4_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第五条（节选）　市、旗县区人民政府应当把旅游业的发展纳入本地区国民经济和社会发展计划，
纳入或列入事项
-/
def check_664afed4335e_5 : Rule := ⟨.includeIn "本地区国民经济和社会发展计划", "市、旗县区人民政府", "旅游业的发展"⟩
theorem rule_664afed4335e_5 (e : Evidence) :
    review check_664afed4335e_5 e = .missing ↔ gap check_664afed4335e_5 e :=
  gap_iff check_664afed4335e_5 e
example : tests check_664afed4335e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第六条（节选）　市、旗县区人民政府应当设立旅游发展专项资金，
建立或设立事项
-/
def check_664afed4335e_6 : Rule := ⟨.establish, "市、旗县区人民政府", "旅游发展专项资金"⟩
theorem rule_664afed4335e_6 (e : Evidence) :
    review check_664afed4335e_6 e = .missing ↔ gap check_664afed4335e_6 e :=
  gap_iff check_664afed4335e_6 e
example : tests check_664afed4335e_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第六条（节选）　市、旗县区人民政府应当将殡葬管理经费列入本级财政预算。
纳入或列入事项
-/
def check_8804e5c6d0ff_6 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "殡葬管理经费"⟩
theorem rule_8804e5c6d0ff_6 (e : Evidence) :
    review check_8804e5c6d0ff_6 e = .missing ↔ gap check_8804e5c6d0ff_6 e :=
  gap_iff check_8804e5c6d0ff_6 e
example : tests check_8804e5c6d0ff_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第九条（节选）　市、旗县区人民政府应当建立公众参与机制，
建立或设立事项
-/
def check_ca3361116b48_9 : Rule := ⟨.establish, "市、旗县区人民政府", "公众参与机制"⟩
theorem rule_ca3361116b48_9 (e : Evidence) :
    review check_ca3361116b48_9 e = .missing ↔ gap check_ca3361116b48_9 e :=
  gap_iff check_ca3361116b48_9 e
example : tests check_ca3361116b48_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第七条（节选）　市和旗、县、区人民政府及其燃气管理部门应当建立健全燃气安全监督管理制度，
建立与健全事项
-/
def check_88d370355f8e_7 : Rule := ⟨.both, "市和旗、县、区人民政府及其燃气管理部门", "燃气安全监督管理制度"⟩
theorem rule_88d370355f8e_7 (e : Evidence) :
    review check_88d370355f8e_7 e = .missing ↔ gap check_88d370355f8e_7 e :=
  gap_iff check_88d370355f8e_7 e
example : tests check_88d370355f8e_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十一条（节选）　市、有关旗县区人民政府及其发展改革、科学技术、工业和信息化、卫生健康、农牧、市场监督管理等部门应当建立健全生物制造科技成果转化服务体系，
建立与健全事项
-/
def check_e636eba15350_11 : Rule := ⟨.both, "市、有关旗县区人民政府及其发展改革、科学技术、工业和信息化、卫生健康、农牧、市场监督管理等部门", "生物制造科技成果转化服务体系"⟩
theorem rule_e636eba15350_11 (e : Evidence) :
    review check_e636eba15350_11 e = .missing ↔ gap check_e636eba15350_11 e :=
  gap_iff check_e636eba15350_11 e
example : tests check_e636eba15350_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第八条（节选）　市、旗县区人民政府应当将电动自行车消防安全管理工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_fd4f3347fa18_8 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "电动自行车消防安全管理工作经费"⟩
theorem rule_fd4f3347fa18_8 (e : Evidence) :
    review check_fd4f3347fa18_8 e = .missing ↔ gap check_fd4f3347fa18_8 e :=
  gap_iff check_fd4f3347fa18_8 e
example : tests check_fd4f3347fa18_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第七条（节选）　市、旗县区人民政府应当将社会治理纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_926fa9078f70_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、旗县区人民政府", "社会治理"⟩
theorem rule_926fa9078f70_7 (e : Evidence) :
    review check_926fa9078f70_7 e = .missing ↔ gap check_926fa9078f70_7 e :=
  gap_iff check_926fa9078f70_7 e
example : tests check_926fa9078f70_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十九条（节选）　网信部门与司法机关之间应当建立健全案件移送制度，
建立与健全事项
-/
def check_fd355c1b82ca_19 : Rule := ⟨.both, "网信部门与司法机关之间", "案件移送制度"⟩
theorem rule_fd355c1b82ca_19 (e : Evidence) :
    review check_fd355c1b82ca_19 e = .missing ↔ gap check_fd355c1b82ca_19 e :=
  gap_iff check_fd355c1b82ca_19 e
example : tests check_fd355c1b82ca_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第七条（节选）　市、旗县区人民政府应当将耕地污染防治经费列入本级财政预算，
纳入或列入事项
-/
def check_869544b9b7d2_7 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "耕地污染防治经费"⟩
theorem rule_869544b9b7d2_7 (e : Evidence) :
    review check_869544b9b7d2_7 e = .missing ↔ gap check_869544b9b7d2_7 e :=
  gap_iff check_869544b9b7d2_7 e
example : tests check_869544b9b7d2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十九条（节选）　市、区人民政府应当完善街道办事处经费保障机制，
健全或完善事项
-/
def check_f0d140b1bfe4_39 : Rule := ⟨.improve, "市、区人民政府", "街道办事处经费保障机制"⟩
theorem rule_f0d140b1bfe4_39 (e : Evidence) :
    review check_f0d140b1bfe4_39 e = .missing ↔ gap check_f0d140b1bfe4_39 e :=
  gap_iff check_f0d140b1bfe4_39 e
example : tests check_f0d140b1bfe4_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十二条（节选）　市、区人民政府应当将社区工作者队伍建设纳入本级人才建设规划，
纳入或列入事项
-/
def check_f0d140b1bfe4_42 : Rule := ⟨.includeIn "本级人才建设规划", "市、区人民政府", "社区工作者队伍建设"⟩
theorem rule_f0d140b1bfe4_42 (e : Evidence) :
    review check_f0d140b1bfe4_42 e = .missing ↔ gap check_f0d140b1bfe4_42 e :=
  gap_iff check_f0d140b1bfe4_42 e
example : tests check_f0d140b1bfe4_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十三条（节选）　区人民政府应当建立健全街道办事处工作考核评价制度，
建立与健全事项
-/
def check_f0d140b1bfe4_43 : Rule := ⟨.both, "区人民政府", "街道办事处工作考核评价制度"⟩
theorem rule_f0d140b1bfe4_43 (e : Evidence) :
    review check_f0d140b1bfe4_43 e = .missing ↔ gap check_f0d140b1bfe4_43 e :=
  gap_iff check_f0d140b1bfe4_43 e
example : tests check_f0d140b1bfe4_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第七条（节选）　市、长城所在地旗县区人民政府应当将长城保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_c3a324e72b22_7 : Rule := ⟨.includeIn "本级财政预算", "市、长城所在地旗县区人民政府", "长城保护经费"⟩
theorem rule_c3a324e72b22_7 (e : Evidence) :
    review check_c3a324e72b22_7 e = .missing ↔ gap check_c3a324e72b22_7 e :=
  gap_iff check_c3a324e72b22_7 e
example : tests check_c3a324e72b22_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第八条（节选）　市、长城所在地旗县区人民政府文物主管部门应当建立长城保护志愿者工作制度，
建立或设立事项
-/
def check_c3a324e72b22_8 : Rule := ⟨.establish, "市、长城所在地旗县区人民政府文物主管部门", "长城保护志愿者工作制度"⟩
theorem rule_c3a324e72b22_8 (e : Evidence) :
    review check_c3a324e72b22_8 e = .missing ↔ gap check_c3a324e72b22_8 e :=
  gap_iff check_c3a324e72b22_8 e
example : tests check_c3a324e72b22_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第六条（节选）　市、旗县区人民政府应当将院前医疗急救服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_46212efc5109_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县区人民政府", "院前医疗急救服务事业"⟩
theorem rule_46212efc5109_6 (e : Evidence) :
    review check_46212efc5109_6 e = .missing ↔ gap check_46212efc5109_6 e :=
  gap_iff check_46212efc5109_6 e
example : tests check_46212efc5109_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十三条（节选）　管委会应当建立安全风险评估论证机制，
建立或设立事项
-/
def check_0cf026b22bab_23 : Rule := ⟨.establish, "管委会", "安全风险评估论证机制"⟩
theorem rule_0cf026b22bab_23 (e : Evidence) :
    review check_0cf026b22bab_23 e = .missing ↔ gap check_0cf026b22bab_23 e :=
  gap_iff check_0cf026b22bab_23 e
example : tests check_0cf026b22bab_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十三条（节选）　开发区应当设立科技发展专项资金，
建立或设立事项
-/
def check_0cf026b22bab_33 : Rule := ⟨.establish, "开发区", "科技发展专项资金"⟩
theorem rule_0cf026b22bab_33 (e : Evidence) :
    review check_0cf026b22bab_33 e = .missing ↔ gap check_0cf026b22bab_33 e :=
  gap_iff check_0cf026b22bab_33 e
example : tests check_0cf026b22bab_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十七条（节选）　开发区应当建立和完善投资主体多元化、融资渠道多样化、资本管理市场化的运营机制。
建立与健全事项
-/
def check_0cf026b22bab_37 : Rule := ⟨.both, "开发区", "投资主体多元化、融资渠道多样化、资本管理市场化的运营机制"⟩
theorem rule_0cf026b22bab_37 (e : Evidence) :
    review check_0cf026b22bab_37 e = .missing ↔ gap check_0cf026b22bab_37 e :=
  gap_iff check_0cf026b22bab_37 e
example : tests check_0cf026b22bab_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十八条（节选）　管委会应当建立健全高水平良性招商引资机制，
建立与健全事项
-/
def check_0cf026b22bab_38 : Rule := ⟨.both, "管委会", "高水平良性招商引资机制"⟩
theorem rule_0cf026b22bab_38 (e : Evidence) :
    review check_0cf026b22bab_38 e = .missing ↔ gap check_0cf026b22bab_38 e :=
  gap_iff check_0cf026b22bab_38 e
example : tests check_0cf026b22bab_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第三十九条（节选）　管委会应当建立健全外商投资服务体系，
建立与健全事项
-/
def check_0cf026b22bab_39 : Rule := ⟨.both, "管委会", "外商投资服务体系"⟩
theorem rule_0cf026b22bab_39 (e : Evidence) :
    review check_0cf026b22bab_39 e = .missing ↔ gap check_0cf026b22bab_39 e :=
  gap_iff check_0cf026b22bab_39 e
example : tests check_0cf026b22bab_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十一条（节选）　管委会应当建立健全信息采集和统计制度，
建立与健全事项
-/
def check_0cf026b22bab_41 : Rule := ⟨.both, "管委会", "信息采集和统计制度"⟩
theorem rule_0cf026b22bab_41 (e : Evidence) :
    review check_0cf026b22bab_41 e = .missing ↔ gap check_0cf026b22bab_41 e :=
  gap_iff check_0cf026b22bab_41 e
example : tests check_0cf026b22bab_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十五条（节选）　管委会应当建立健全维权、投诉协调机制，
建立与健全事项
-/
def check_0cf026b22bab_45 : Rule := ⟨.both, "管委会", "维权、投诉协调机制"⟩
theorem rule_0cf026b22bab_45 (e : Evidence) :
    review check_0cf026b22bab_45 e = .missing ↔ gap check_0cf026b22bab_45 e :=
  gap_iff check_0cf026b22bab_45 e
example : tests check_0cf026b22bab_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十六条（节选）　管委会应当建立健全激励机制和创新容错机制。
建立与健全事项
-/
def check_0cf026b22bab_46 : Rule := ⟨.both, "管委会", "激励机制和创新容错机制"⟩
theorem rule_0cf026b22bab_46 (e : Evidence) :
    review check_0cf026b22bab_46 e = .missing ↔ gap check_0cf026b22bab_46 e :=
  gap_iff check_0cf026b22bab_46 e
example : tests check_0cf026b22bab_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
