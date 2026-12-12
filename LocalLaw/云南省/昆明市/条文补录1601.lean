import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第五条（节选）　市、县（市、区）人民政府应当把中小学、幼儿园的规划和建设纳入国民经济和社会发展规划、城乡规划，
纳入或列入事项
-/
def check_2bcc2f292a39_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、城乡规划", "市、县（市、区）人民政府", "中小学、幼儿园的规划和建设"⟩
theorem rule_2bcc2f292a39_5 (e : Evidence) :
    review check_2bcc2f292a39_5 e = .missing ↔ gap check_2bcc2f292a39_5 e :=
  gap_iff check_2bcc2f292a39_5 e
example : tests check_2bcc2f292a39_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三条（节选）　市、县（市、区）人民政府应当将学生体质健康促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_72f7661f52a4_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "学生体质健康促进工作"⟩
theorem rule_72f7661f52a4_3 (e : Evidence) :
    review check_72f7661f52a4_3 e = .missing ↔ gap check_72f7661f52a4_3 e :=
  gap_iff check_72f7661f52a4_3 e
example : tests check_72f7661f52a4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立和完善学生营养干预机制，
建立与健全事项
-/
def check_72f7661f52a4_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "学生营养干预机制"⟩
theorem rule_72f7661f52a4_19 (e : Evidence) :
    review check_72f7661f52a4_19 e = .missing ↔ gap check_72f7661f52a4_19 e :=
  gap_iff check_72f7661f52a4_19 e
example : tests check_72f7661f52a4_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当将学生体质健康促进工作所需经费纳入财政预算，
纳入或列入事项
-/
def check_72f7661f52a4_31 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "学生体质健康促进工作所需经费"⟩
theorem rule_72f7661f52a4_31 (e : Evidence) :
    review check_72f7661f52a4_31 e = .missing ↔ gap check_72f7661f52a4_31 e :=
  gap_iff check_72f7661f52a4_31 e
example : tests check_72f7661f52a4_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第三条（节选）　市、县（市、区）人民政府应当将公园的规划和建设纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_e033b96895f6_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "公园的规划和建设"⟩
theorem rule_e033b96895f6_3 (e : Evidence) :
    review check_e033b96895f6_3 e = .missing ↔ gap check_e033b96895f6_3 e :=
  gap_iff check_e033b96895f6_3 e
example : tests check_e033b96895f6_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将养老服务工作纳入国民经济和社会发展规划、乡村振兴规划，
纳入或列入事项
-/
def check_314241a8136c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、乡村振兴规划", "市、县（市、区）人民政府", "养老服务工作"⟩
theorem rule_314241a8136c_4 (e : Evidence) :
    review check_314241a8136c_4 e = .missing ↔ gap check_314241a8136c_4 e :=
  gap_iff check_314241a8136c_4 e
example : tests check_314241a8136c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十九条（节选）　医疗保障部门应当将符合条件的家庭病床、安宁疗护、居家养老等产生的医疗和护理费用纳入基本医疗保险和长期护理保险支付范围。
纳入或列入事项
-/
def check_314241a8136c_19 : Rule := ⟨.includeIn "基本医疗保险和长期护理保险支付范围", "医疗保障部门", "符合条件的家庭病床、安宁疗护、居家养老等产生的医疗和护理费用"⟩
theorem rule_314241a8136c_19 (e : Evidence) :
    review check_314241a8136c_19 e = .missing ↔ gap check_314241a8136c_19 e :=
  gap_iff check_314241a8136c_19 e
example : tests check_314241a8136c_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当制定促进医疗卫生、健康养生与养老服务结合发展的政策措施，
制定文件
-/
def check_314241a8136c_29 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "促进医疗卫生、健康养生与养老服务结合发展的政策措施"⟩
theorem rule_314241a8136c_29 (e : Evidence) :
    review check_314241a8136c_29 e = .missing ↔ gap check_314241a8136c_29 e :=
  gap_iff check_314241a8136c_29 e
example : tests check_314241a8136c_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立健全养老服务财政补贴制度。
建立与健全事项
-/
def check_314241a8136c_39 : Rule := ⟨.both, "市、县（市、区）人民政府", "养老服务财政补贴制度"⟩
theorem rule_314241a8136c_39 (e : Evidence) :
    review check_314241a8136c_39 e = .missing ↔ gap check_314241a8136c_39 e :=
  gap_iff check_314241a8136c_39 e
example : tests check_314241a8136c_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当将养老服务工作纳入本级绩效考核体系，
纳入或列入事项
-/
def check_314241a8136c_44 : Rule := ⟨.includeIn "本级绩效考核体系", "市、县（市、区）人民政府", "养老服务工作"⟩
theorem rule_314241a8136c_44 (e : Evidence) :
    review check_314241a8136c_44 e = .missing ↔ gap check_314241a8136c_44 e :=
  gap_iff check_314241a8136c_44 e
example : tests check_314241a8136c_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第五条（节选）　市、县（市、区）人民政府应当将再生资源回收工作纳入本地区国民经济和社会发展规划，
纳入或列入事项
-/
def check_95439ec4bd5f_5 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划", "市、县（市、区）人民政府", "再生资源回收工作"⟩
theorem rule_95439ec4bd5f_5 (e : Evidence) :
    review check_95439ec4bd5f_5 e = .missing ↔ gap check_95439ec4bd5f_5 e :=
  gap_iff check_95439ec4bd5f_5 e
example : tests check_95439ec4bd5f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十九条（节选）　分拣中心、集散市场等再生资源回收经营场所开办者应当建立内部管理制度和经营者档案，
建立或设立事项
-/
def check_95439ec4bd5f_29 : Rule := ⟨.establish, "分拣中心、集散市场等再生资源回收经营场所开办者", "内部管理制度和经营者档案"⟩
theorem rule_95439ec4bd5f_29 (e : Evidence) :
    review check_95439ec4bd5f_29 e = .missing ↔ gap check_95439ec4bd5f_29 e :=
  gap_iff check_95439ec4bd5f_29 e
example : tests check_95439ec4bd5f_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十二条（节选）　人大街道工委应当建立健全会议、代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等制度，
建立与健全事项
-/
def check_40cac6144dfc_12 : Rule := ⟨.both, "人大街道工委", "会议、代表活动、代表联系群众、代表接待选民、代表向选民报告履职情况等制度"⟩
theorem rule_40cac6144dfc_12 (e : Evidence) :
    review check_40cac6144dfc_12 e = .missing ↔ gap check_40cac6144dfc_12 e :=
  gap_iff check_40cac6144dfc_12 e
example : tests check_40cac6144dfc_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第七条（节选）　市、县（市、区）人民政府应当将历史文化名城的保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1fb030bb8a9d_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "历史文化名城的保护"⟩
theorem rule_1fb030bb8a9d_7 (e : Evidence) :
    review check_1fb030bb8a9d_7 e = .missing ↔ gap check_1fb030bb8a9d_7 e :=
  gap_iff check_1fb030bb8a9d_7 e
example : tests check_1fb030bb8a9d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第四条（节选）　市、县（市、区）人民政府对本行政区域内的地下水保护和管理负责，应当将地下水保护、管理和利用纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_f8648c4fb3c6_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府对本行政区域内的地下水保护和管理负责，", "地下水保护、管理和利用"⟩
theorem rule_f8648c4fb3c6_4 (e : Evidence) :
    review check_f8648c4fb3c6_4 e = .missing ↔ gap check_f8648c4fb3c6_4 e :=
  gap_iff check_f8648c4fb3c6_4 e
example : tests check_f8648c4fb3c6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十九条（节选）　市城乡规划主管部门应当制定城市天际线管理的相关规定，
制定文件
-/
def check_56aa018d56cd_19 : Rule := ⟨.formulate, "市城乡规划主管部门", "城市天际线管理的相关规定"⟩
theorem rule_56aa018d56cd_19 (e : Evidence) :
    review check_56aa018d56cd_19 e = .missing ↔ gap check_56aa018d56cd_19 e :=
  gap_iff check_56aa018d56cd_19 e
example : tests check_56aa018d56cd_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十八条（节选）　城市供水单位应当制定年度老旧管网更新改造实施方案，
制定文件
-/
def check_bc9b53592022_28 : Rule := ⟨.formulate, "城市供水单位", "年度老旧管网更新改造实施方案"⟩
theorem rule_bc9b53592022_28 (e : Evidence) :
    review check_bc9b53592022_28 e = .missing ↔ gap check_bc9b53592022_28 e :=
  gap_iff check_bc9b53592022_28 e
example : tests check_bc9b53592022_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第八条（节选）　与建设项目同步实施的城市地下管线工程，应当编制地下管线综合设计方案。
编制文件
-/
def check_7ada2b8e38d2_8 : Rule := ⟨.compile, "与建设项目同步实施的城市地下管线工程，", "地下管线综合设计方案"⟩
theorem rule_7ada2b8e38d2_8 (e : Evidence) :
    review check_7ada2b8e38d2_8 e = .missing ↔ gap check_7ada2b8e38d2_8 e :=
  gap_iff check_7ada2b8e38d2_8 e
example : tests check_7ada2b8e38d2_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十四条（节选）　城市地下管线的行政管理部门和地下管线权属、使用单位，应当制定地下管线安全应急处置预案。
制定文件
-/
def check_7ada2b8e38d2_24 : Rule := ⟨.formulate, "城市地下管线的行政管理部门和地下管线权属、使用单位，", "地下管线安全应急处置预案"⟩
theorem rule_7ada2b8e38d2_24 (e : Evidence) :
    review check_7ada2b8e38d2_24 e = .missing ↔ gap check_7ada2b8e38d2_24 e :=
  gap_iff check_7ada2b8e38d2_24 e
example : tests check_7ada2b8e38d2_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二十九条（节选）　城市管线权属、使用单位应当建立专业管线信息系统，
建立或设立事项
-/
def check_7ada2b8e38d2_29 : Rule := ⟨.establish, "城市管线权属、使用单位", "专业管线信息系统"⟩
theorem rule_7ada2b8e38d2_29 (e : Evidence) :
    review check_7ada2b8e38d2_29 e = .missing ↔ gap check_7ada2b8e38d2_29 e :=
  gap_iff check_7ada2b8e38d2_29 e
example : tests check_7ada2b8e38d2_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市市容和环境卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b2c1eed80d09_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市市容和环境卫生工作"⟩
theorem rule_b2c1eed80d09_4 (e : Evidence) :
    review check_b2c1eed80d09_4 e = .missing ↔ gap check_b2c1eed80d09_4 e :=
  gap_iff check_b2c1eed80d09_4 e
example : tests check_b2c1eed80d09_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十五条（节选）　市、县（市、区）人民政府和开发（度假）区管委会应当建立健全城市管理综合行政执法协调机制，
建立与健全事项
-/
def check_e0b7f11ad147_25 : Rule := ⟨.both, "市、县（市、区）人民政府和开发（度假）区管委会", "城市管理综合行政执法协调机制"⟩
theorem rule_e0b7f11ad147_25 (e : Evidence) :
    review check_e0b7f11ad147_25 e = .missing ↔ gap check_e0b7f11ad147_25 e :=
  gap_iff check_e0b7f11ad147_25 e
example : tests check_e0b7f11ad147_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十一条（节选）　新建、改建、扩建建设项目应当制定节约用水措施方案，
制定文件
-/
def check_07a174633bef_21 : Rule := ⟨.formulate, "新建、改建、扩建建设项目", "节约用水措施方案"⟩
theorem rule_07a174633bef_21 (e : Evidence) :
    review check_07a174633bef_21 e = .missing ↔ gap check_07a174633bef_21 e :=
  gap_iff check_07a174633bef_21 e
example : tests check_07a174633bef_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四十三条（节选）　再生水利用设施的产权单位或运营管理单位应当建立健全再生水管理制度和工作规程，
建立与健全事项
-/
def check_07a174633bef_43 : Rule := ⟨.both, "再生水利用设施的产权单位或运营管理单位", "再生水管理制度和工作规程"⟩
theorem rule_07a174633bef_43 (e : Evidence) :
    review check_07a174633bef_43 e = .missing ↔ gap check_07a174633bef_43 e :=
  gap_iff check_07a174633bef_43 e
example : tests check_07a174633bef_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当制定城市道路重大事故应急预案，
制定文件
-/
def check_683f3652a228_21 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "城市道路重大事故应急预案"⟩
theorem rule_683f3652a228_21 (e : Evidence) :
    review check_683f3652a228_21 e = .missing ↔ gap check_683f3652a228_21 e :=
  gap_iff check_683f3652a228_21 e
example : tests check_683f3652a228_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四条（节选）　市、县（市、区）人民政府应当把城镇绿化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9068056a7dfd_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城镇绿化"⟩
theorem rule_9068056a7dfd_4 (e : Evidence) :
    review check_9068056a7dfd_4 e = .missing ↔ gap check_9068056a7dfd_4 e :=
  gap_iff check_9068056a7dfd_4 e
example : tests check_9068056a7dfd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当将城镇绿化建设、管养经费纳入本级财政预算。
纳入或列入事项
-/
def check_9068056a7dfd_16 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "城镇绿化建设、管养经费"⟩
theorem rule_9068056a7dfd_16 (e : Evidence) :
    review check_9068056a7dfd_16 e = .missing ↔ gap check_9068056a7dfd_16 e :=
  gap_iff check_9068056a7dfd_16 e
example : tests check_9068056a7dfd_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十八条（节选）　市、县（市、区）绿化行政管理部门应当建立数字化管理体系，
建立或设立事项
-/
def check_9068056a7dfd_38 : Rule := ⟨.establish, "市、县（市、区）绿化行政管理部门", "数字化管理体系"⟩
theorem rule_9068056a7dfd_38 (e : Evidence) :
    review check_9068056a7dfd_38 e = .missing ↔ gap check_9068056a7dfd_38 e :=
  gap_iff check_9068056a7dfd_38 e
example : tests check_9068056a7dfd_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2de1d706e95b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_2de1d706e95b_4 (e : Evidence) :
    review check_2de1d706e95b_4 e = .missing ↔ gap check_2de1d706e95b_4 e :=
  gap_iff check_2de1d706e95b_4 e
example : tests check_2de1d706e95b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十四条（节选）　对具备条件的新建各类工业园区，应当将集中供热纳入建设项目。
纳入或列入事项
-/
def check_2de1d706e95b_24 : Rule := ⟨.includeIn "建设项目", "对具备条件的新建各类工业园区，", "集中供热"⟩
theorem rule_2de1d706e95b_24 (e : Evidence) :
    review check_2de1d706e95b_24 e = .missing ↔ gap check_2de1d706e95b_24 e :=
  gap_iff check_2de1d706e95b_24 e
example : tests check_2de1d706e95b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十七条（节选）　施工单位应当建立劳动者身份信息、劳动考勤、工资结算等用工管理台账。
建立或设立事项
-/
def check_3aa9a383fe68_17 : Rule := ⟨.establish, "施工单位", "劳动者身份信息、劳动考勤、工资结算等用工管理台账"⟩
theorem rule_3aa9a383fe68_17 (e : Evidence) :
    review check_3aa9a383fe68_17 e = .missing ↔ gap check_3aa9a383fe68_17 e :=
  gap_iff check_3aa9a383fe68_17 e
example : tests check_3aa9a383fe68_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立完善工资支付监控机制、失信联合惩戒机制、欠薪预警系统和应急保障制度。
建立与健全事项
-/
def check_3aa9a383fe68_32 : Rule := ⟨.both, "市、县（市、区）人民政府", "工资支付监控机制、失信联合惩戒机制、欠薪预警系统和应急保障制度"⟩
theorem rule_3aa9a383fe68_32 (e : Evidence) :
    review check_3aa9a383fe68_32 e = .missing ↔ gap check_3aa9a383fe68_32 e :=
  gap_iff check_3aa9a383fe68_32 e
example : tests check_3aa9a383fe68_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第四条（节选）　市、县（市、区）人民政府应当将区域性国际中心城市建设工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_fde551179e24_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市、区）人民政府", "区域性国际中心城市建设工作"⟩
theorem rule_fde551179e24_4 (e : Evidence) :
    review check_fde551179e24_4 e = .missing ↔ gap check_fde551179e24_4 e :=
  gap_iff check_fde551179e24_4 e
example : tests check_fde551179e24_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第五条（节选）　市、县（市、区）人民政府应当将志愿服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1c29325dfb70_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "志愿服务工作"⟩
theorem rule_1c29325dfb70_5 (e : Evidence) :
    review check_1c29325dfb70_5 e = .missing ↔ gap check_1c29325dfb70_5 e :=
  gap_iff check_1c29325dfb70_5 e
example : tests check_1c29325dfb70_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十七条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_7299504fe63b_17 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_7299504fe63b_17 (e : Evidence) :
    review check_7299504fe63b_17 e = .missing ↔ gap check_7299504fe63b_17 e :=
  gap_iff check_7299504fe63b_17 e
example : tests check_7299504fe63b_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十八条（节选）　市、县（市、区）精神文明建设工作机构应当将文明行为促进工作纳入城市文明指数测评体系和文明单位评选内容，
纳入或列入事项
-/
def check_7299504fe63b_18 : Rule := ⟨.includeIn "城市文明指数测评体系和文明单位评选内容", "市、县（市、区）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_7299504fe63b_18 (e : Evidence) :
    review check_7299504fe63b_18 e = .missing ↔ gap check_7299504fe63b_18 e :=
  gap_iff check_7299504fe63b_18 e
example : tests check_7299504fe63b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，应当完善办事流程，
健全或完善事项
-/
def check_7299504fe63b_24 : Rule := ⟨.improve, "市、县（市、区）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，", "办事流程"⟩
theorem rule_7299504fe63b_24 (e : Evidence) :
    review check_7299504fe63b_24 e = .missing ↔ gap check_7299504fe63b_24 e :=
  gap_iff check_7299504fe63b_24 e
example : tests check_7299504fe63b_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十六条（节选）　教育、公安、民政、生态环境、住房城乡建设、交通运输、卫生健康、文化旅游、滇管、市场监管和城管综合执法等有关行政部门，应当完善检查监督、投诉举报、奖励惩戒等文明行为促进工作机制，
健全或完善事项
-/
def check_7299504fe63b_26 : Rule := ⟨.improve, "教育、公安、民政、生态环境、住房城乡建设、交通运输、卫生健康、文化旅游、滇管、市场监管和城管综合执法等有关行政部门，", "检查监督、投诉举报、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_7299504fe63b_26 (e : Evidence) :
    review check_7299504fe63b_26 e = .missing ↔ gap check_7299504fe63b_26 e :=
  gap_iff check_7299504fe63b_26 e
example : tests check_7299504fe63b_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第七条（节选）　市、县(市)区人民政府应当将文物保护事业纳入本级国民经济和社会发展规划；
纳入或列入事项
-/
def check_1205c19a06f3_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县(市)区人民政府", "文物保护事业"⟩
theorem rule_1205c19a06f3_7 (e : Evidence) :
    review check_1205c19a06f3_7 e = .missing ↔ gap check_1205c19a06f3_7 e :=
  gap_iff check_1205c19a06f3_7 e
example : tests check_1205c19a06f3_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第二十四条（节选）　旅游景区、景点应当设立旅游服务质量管理和旅游投诉机构，
建立或设立事项
-/
def check_16951e37d460_24 : Rule := ⟨.establish, "旅游景区、景点", "旅游服务质量管理和旅游投诉机构"⟩
theorem rule_16951e37d460_24 (e : Evidence) :
    review check_16951e37d460_24 e = .missing ↔ gap check_16951e37d460_24 e :=
  gap_iff check_16951e37d460_24 e
example : tests check_16951e37d460_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第五条（节选）　市、县（市、区）人民政府应当将档案事业建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_89fe06818301_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "档案事业建设"⟩
theorem rule_89fe06818301_5 (e : Evidence) :
    review check_89fe06818301_5 e = .missing ↔ gap check_89fe06818301_5 e :=
  gap_iff check_89fe06818301_5 e
example : tests check_89fe06818301_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第八条（节选）　国家综合档案馆应当设立专业档案库，
建立或设立事项
-/
def check_89fe06818301_8 : Rule := ⟨.establish, "国家综合档案馆", "专业档案库"⟩
theorem rule_89fe06818301_8 (e : Evidence) :
    review check_89fe06818301_8 e = .missing ↔ gap check_89fe06818301_8 e :=
  gap_iff check_89fe06818301_8 e
example : tests check_89fe06818301_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十条（节选）　市、县（市、区）人民政府教育行政部门应当建立健全残疾学生、贫困残疾人家庭学生的助学机制，
建立与健全事项
-/
def check_dce70bc5af7f_10 : Rule := ⟨.both, "市、县（市、区）人民政府教育行政部门", "残疾学生、贫困残疾人家庭学生的助学机制"⟩
theorem rule_dce70bc5af7f_10 (e : Evidence) :
    review check_dce70bc5af7f_10 e = .missing ↔ gap check_dce70bc5af7f_10 e :=
  gap_iff check_dce70bc5af7f_10 e
example : tests check_dce70bc5af7f_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第四条（节选）　市、县（市、区）人民政府应当将民营经济发展促进工作纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_f4e1f81339bd_4 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县（市、区）人民政府", "民营经济发展促进工作"⟩
theorem rule_f4e1f81339bd_4 (e : Evidence) :
    review check_f4e1f81339bd_4 e = .missing ↔ gap check_f4e1f81339bd_4 e :=
  gap_iff check_f4e1f81339bd_4 e
example : tests check_f4e1f81339bd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十五条（节选）　市、县（市、区）人民政府应当建立健全政府性融资担保体系，
建立与健全事项
-/
def check_f4e1f81339bd_15 : Rule := ⟨.both, "市、县（市、区）人民政府", "政府性融资担保体系"⟩
theorem rule_f4e1f81339bd_15 (e : Evidence) :
    review check_f4e1f81339bd_15 e = .missing ↔ gap check_f4e1f81339bd_15 e :=
  gap_iff check_f4e1f81339bd_15 e
example : tests check_f4e1f81339bd_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十八条（节选）　市、县（市、区）人民政府及相关部门应当建立技术创新体系以及科技资源共享服务平台，
建立或设立事项
-/
def check_f4e1f81339bd_18 : Rule := ⟨.establish, "市、县（市、区）人民政府及相关部门", "技术创新体系以及科技资源共享服务平台"⟩
theorem rule_f4e1f81339bd_18 (e : Evidence) :
    review check_f4e1f81339bd_18 e = .missing ↔ gap check_f4e1f81339bd_18 e :=
  gap_iff check_f4e1f81339bd_18 e
example : tests check_f4e1f81339bd_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十条（节选）　市、县（市、区）人民政府应当完善民营经济组织职称评审机制，
健全或完善事项
-/
def check_f4e1f81339bd_20 : Rule := ⟨.improve, "市、县（市、区）人民政府", "民营经济组织职称评审机制"⟩
theorem rule_f4e1f81339bd_20 (e : Evidence) :
    review check_f4e1f81339bd_20 e = .missing ↔ gap check_f4e1f81339bd_20 e :=
  gap_iff check_f4e1f81339bd_20 e
example : tests check_f4e1f81339bd_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第九条（节选）　公安机关应当建立完善流动人口信息网上申报登记系统，
建立与健全事项
-/
def check_3ea0235e0099_9 : Rule := ⟨.both, "公安机关", "流动人口信息网上申报登记系统"⟩
theorem rule_3ea0235e0099_9 (e : Evidence) :
    review check_3ea0235e0099_9 e = .missing ↔ gap check_3ea0235e0099_9 e :=
  gap_iff check_3ea0235e0099_9 e
example : tests check_3ea0235e0099_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三条（节选）　市、县（市、区）人民政府应当将消防工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_30b2145e9465_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "消防工作"⟩
theorem rule_30b2145e9465_3 (e : Evidence) :
    review check_30b2145e9465_3 e = .missing ↔ gap check_30b2145e9465_3 e :=
  gap_iff check_30b2145e9465_3 e
example : tests check_30b2145e9465_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立灭火应急救援装备和物资储备制度，
建立或设立事项
-/
def check_30b2145e9465_39 : Rule := ⟨.establish, "市、县（市、区）人民政府", "灭火应急救援装备和物资储备制度"⟩
theorem rule_30b2145e9465_39 (e : Evidence) :
    review check_30b2145e9465_39 e = .missing ↔ gap check_30b2145e9465_39 e :=
  gap_iff check_30b2145e9465_39 e
example : tests check_30b2145e9465_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十四条（节选）　国家综合性消防救援队、政府专职消防队应当制定辖区消防安全重点单位、重大危险源灭火救援预案，
制定文件
-/
def check_30b2145e9465_44 : Rule := ⟨.formulate, "国家综合性消防救援队、政府专职消防队", "辖区消防安全重点单位、重大危险源灭火救援预案"⟩
theorem rule_30b2145e9465_44 (e : Evidence) :
    review check_30b2145e9465_44 e = .missing ↔ gap check_30b2145e9465_44 e :=
  gap_iff check_30b2145e9465_44 e
example : tests check_30b2145e9465_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十八条（节选）　教育体育、人力资源和社会保障等部门应当将消防安全知识纳入中小学安全教育内容和职业培训内容，
纳入或列入事项
-/
def check_30b2145e9465_48 : Rule := ⟨.includeIn "中小学安全教育内容和职业培训内容", "教育体育、人力资源和社会保障等部门", "消防安全知识"⟩
theorem rule_30b2145e9465_48 (e : Evidence) :
    review check_30b2145e9465_48 e = .missing ↔ gap check_30b2145e9465_48 e :=
  gap_iff check_30b2145e9465_48 e
example : tests check_30b2145e9465_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十六条（节选）　民族事务行政主管部门和其他行政管理部门应当建立定期联系协调机制，
建立或设立事项
-/
def check_9134a8b2eaa8_26 : Rule := ⟨.establish, "民族事务行政主管部门和其他行政管理部门", "定期联系协调机制"⟩
theorem rule_9134a8b2eaa8_26 (e : Evidence) :
    review check_9134a8b2eaa8_26 e = .missing ↔ gap check_9134a8b2eaa8_26 e :=
  gap_iff check_9134a8b2eaa8_26 e
example : tests check_9134a8b2eaa8_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第十二条（节选）　机关、企业事业单位、人民团体和社会组织应当建立卫生管理制度，
建立或设立事项
-/
def check_52a38d29d67c_12 : Rule := ⟨.establish, "机关、企业事业单位、人民团体和社会组织", "卫生管理制度"⟩
theorem rule_52a38d29d67c_12 (e : Evidence) :
    review check_52a38d29d67c_12 e = .missing ↔ gap check_52a38d29d67c_12 e :=
  gap_iff check_52a38d29d67c_12 e
example : tests check_52a38d29d67c_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十八条（节选）　爱国卫生工作实行年度目标责任制，市、县（市、区）人民政府应当将爱国卫生工作纳入政府绩效考核的内容。
纳入或列入事项
-/
def check_52a38d29d67c_38 : Rule := ⟨.includeIn "政府绩效考核的内容", "爱国卫生工作实行年度目标责任制，市、县（市、区）人民政府", "爱国卫生工作"⟩
theorem rule_52a38d29d67c_38 (e : Evidence) :
    review check_52a38d29d67c_38 e = .missing ↔ gap check_52a38d29d67c_38 e :=
  gap_iff check_52a38d29d67c_38 e
example : tests check_52a38d29d67c_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第四十条（节选）　市、县（市、区）、乡（镇）、街道办事处爱卫会应当建立健全爱国卫生工作监督投诉、举报、曝光制度，
建立与健全事项
-/
def check_52a38d29d67c_40 : Rule := ⟨.both, "市、县（市、区）、乡（镇）、街道办事处爱卫会", "爱国卫生工作监督投诉、举报、曝光制度"⟩
theorem rule_52a38d29d67c_40 (e : Evidence) :
    review check_52a38d29d67c_40 e = .missing ↔ gap check_52a38d29d67c_40 e :=
  gap_iff check_52a38d29d67c_40 e
example : tests check_52a38d29d67c_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第五条（节选）　市场监管、文化和旅游、卫生健康、教育体育、工业和信息化、商务、交通运输、住房城乡建设、城市管理等行政管理部门以及消防救援机构，应当建立健全信息共享和执法联动机制，
建立与健全事项
-/
def check_d2131391aadc_5 : Rule := ⟨.both, "市场监管、文化和旅游、卫生健康、教育体育、工业和信息化、商务、交通运输、住房城乡建设、城市管理等行政管理部门以及消防救援机构，", "信息共享和执法联动机制"⟩
theorem rule_d2131391aadc_5 (e : Evidence) :
    review check_d2131391aadc_5 e = .missing ↔ gap check_d2131391aadc_5 e :=
  gap_iff check_d2131391aadc_5 e
example : tests check_d2131391aadc_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十六条（节选）　市、县（市、区）人民政府和开发（度假）区管委会应当建立生产、流通、消费等领域的生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_8e05d4791ce3_16 : Rule := ⟨.establish, "市、县（市、区）人民政府和开发（度假）区管委会", "生产、流通、消费等领域的生活垃圾源头减量工作机制"⟩
theorem rule_8e05d4791ce3_16 (e : Evidence) :
    review check_8e05d4791ce3_16 e = .missing ↔ gap check_8e05d4791ce3_16 e :=
  gap_iff check_8e05d4791ce3_16 e
example : tests check_8e05d4791ce3_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十一条（节选）　商场、超市、展销会、农贸市场等经营生猪产品的，应当建立生猪产品质量安全管理制度，
建立或设立事项
-/
def check_a2b58e7ec9d4_31 : Rule := ⟨.establish, "商场、超市、展销会、农贸市场等经营生猪产品的，", "生猪产品质量安全管理制度"⟩
theorem rule_a2b58e7ec9d4_31 (e : Evidence) :
    review check_a2b58e7ec9d4_31 e = .missing ↔ gap check_a2b58e7ec9d4_31 e :=
  gap_iff check_a2b58e7ec9d4_31 e
example : tests check_a2b58e7ec9d4_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立生猪屠宰监管联动机制，
建立或设立事项
-/
def check_a2b58e7ec9d4_32 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生猪屠宰监管联动机制"⟩
theorem rule_a2b58e7ec9d4_32 (e : Evidence) :
    review check_a2b58e7ec9d4_32 e = .missing ↔ gap check_a2b58e7ec9d4_32 e :=
  gap_iff check_a2b58e7ec9d4_32 e
example : tests check_a2b58e7ec9d4_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第五条（节选）　市、县（市、区）人民政府应当将知识产权促进与保护工作纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_6932ab7639aa_5 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县（市、区）人民政府", "知识产权促进与保护工作"⟩
theorem rule_6932ab7639aa_5 (e : Evidence) :
    review check_6932ab7639aa_5 e = .missing ↔ gap check_6932ab7639aa_5 e :=
  gap_iff check_6932ab7639aa_5 e
example : tests check_6932ab7639aa_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全激励保障机制，
建立与健全事项
-/
def check_6932ab7639aa_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "激励保障机制"⟩
theorem rule_6932ab7639aa_8 (e : Evidence) :
    review check_6932ab7639aa_8 e = .missing ↔ gap check_6932ab7639aa_8 e :=
  gap_iff check_6932ab7639aa_8 e
example : tests check_6932ab7639aa_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第二十六条（节选）　知识产权行政管理部门应当建立知识产权诚信档案，
建立或设立事项
-/
def check_6932ab7639aa_26 : Rule := ⟨.establish, "知识产权行政管理部门", "知识产权诚信档案"⟩
theorem rule_6932ab7639aa_26 (e : Evidence) :
    review check_6932ab7639aa_26 e = .missing ↔ gap check_6932ab7639aa_26 e :=
  gap_iff check_6932ab7639aa_26 e
example : tests check_6932ab7639aa_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立独生子女家庭老年人扶助制度，
建立或设立事项
-/
def check_5e3c948f57b0_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "独生子女家庭老年人扶助制度"⟩
theorem rule_5e3c948f57b0_22 (e : Evidence) :
    review check_5e3c948f57b0_22 e = .missing ↔ gap check_5e3c948f57b0_22 e :=
  gap_iff check_5e3c948f57b0_22 e
example : tests check_5e3c948f57b0_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当编制城乡养老服务设施规划，
编制文件
-/
def check_5e3c948f57b0_34 : Rule := ⟨.compile, "市、县（市、区）人民政府", "城乡养老服务设施规划"⟩
theorem rule_5e3c948f57b0_34 (e : Evidence) :
    review check_5e3c948f57b0_34 e = .missing ↔ gap check_5e3c948f57b0_34 e :=
  gap_iff check_5e3c948f57b0_34 e
example : tests check_5e3c948f57b0_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十条（节选）　市、县（市、区）人民政府应当将老年人权益保障工作纳入部门考核内容，
纳入或列入事项
-/
def check_5e3c948f57b0_50 : Rule := ⟨.includeIn "部门考核内容", "市、县（市、区）人民政府", "老年人权益保障工作"⟩
theorem rule_5e3c948f57b0_50 (e : Evidence) :
    review check_5e3c948f57b0_50 e = .missing ↔ gap check_5e3c948f57b0_50 e :=
  gap_iff check_5e3c948f57b0_50 e
example : tests check_5e3c948f57b0_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第七条（节选）　市、县（市、区）人民政府应当把节能专项资金和工作经费列入年度财政预算。
纳入或列入事项
-/
def check_961704906fb9_7 : Rule := ⟨.includeIn "年度财政预算", "市、县（市、区）人民政府", "节能专项资金和工作经费"⟩
theorem rule_961704906fb9_7 (e : Evidence) :
    review check_961704906fb9_7 e = .missing ↔ gap check_961704906fb9_7 e :=
  gap_iff check_961704906fb9_7 e
example : tests check_961704906fb9_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十九条（节选）　市、县（市、区）统计部门应当建立健全能源统计制度、统计指标体系，
建立与健全事项
-/
def check_961704906fb9_19 : Rule := ⟨.both, "市、县（市、区）统计部门", "能源统计制度、统计指标体系"⟩
theorem rule_961704906fb9_19 (e : Evidence) :
    review check_961704906fb9_19 e = .missing ↔ gap check_961704906fb9_19 e :=
  gap_iff check_961704906fb9_19 e
example : tests check_961704906fb9_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十条（节选）　人力资源社会保障行政主管部门应当将非物质文化遗产人才培养纳入全市人才培养计划。
纳入或列入事项
-/
def check_7574ffbe1e09_10 : Rule := ⟨.includeIn "全市人才培养计划", "人力资源社会保障行政主管部门", "非物质文化遗产人才培养"⟩
theorem rule_7574ffbe1e09_10 (e : Evidence) :
    review check_7574ffbe1e09_10 e = .missing ↔ gap check_7574ffbe1e09_10 e :=
  gap_iff check_7574ffbe1e09_10 e
example : tests check_7574ffbe1e09_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十一条（节选）　市、县（市、区）文化行政主管部门应当建立专家咨询、评审机制，
建立或设立事项
-/
def check_7574ffbe1e09_11 : Rule := ⟨.establish, "市、县（市、区）文化行政主管部门", "专家咨询、评审机制"⟩
theorem rule_7574ffbe1e09_11 (e : Evidence) :
    review check_7574ffbe1e09_11 e = .missing ↔ gap check_7574ffbe1e09_11 e :=
  gap_iff check_7574ffbe1e09_11 e
example : tests check_7574ffbe1e09_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十七条（节选）　市、县（市、区）文化行政主管部门应当建立非物质文化遗产保护评估制度，
建立或设立事项
-/
def check_7574ffbe1e09_17 : Rule := ⟨.establish, "市、县（市、区）文化行政主管部门", "非物质文化遗产保护评估制度"⟩
theorem rule_7574ffbe1e09_17 (e : Evidence) :
    review check_7574ffbe1e09_17 e = .missing ↔ gap check_7574ffbe1e09_17 e :=
  gap_iff check_7574ffbe1e09_17 e
example : tests check_7574ffbe1e09_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当将非物质文化遗产收藏、展示、研究和传承等设施场所建设纳入本级公共文化发展专项规划。
纳入或列入事项
-/
def check_7574ffbe1e09_22 : Rule := ⟨.includeIn "本级公共文化发展专项规划", "市、县（市、区）人民政府", "非物质文化遗产收藏、展示、研究和传承等设施场所建设"⟩
theorem rule_7574ffbe1e09_22 (e : Evidence) :
    review check_7574ffbe1e09_22 e = .missing ↔ gap check_7574ffbe1e09_22 e :=
  gap_iff check_7574ffbe1e09_22 e
example : tests check_7574ffbe1e09_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第七条（节选）　市、县（市、区）应当建立预防职务犯罪工作领导协调机制，
建立或设立事项
-/
def check_42ecadf79dfa_7 : Rule := ⟨.establish, "市、县（市、区）", "预防职务犯罪工作领导协调机制"⟩
theorem rule_42ecadf79dfa_7 (e : Evidence) :
    review check_42ecadf79dfa_7 e = .missing ↔ gap check_42ecadf79dfa_7 e :=
  gap_iff check_42ecadf79dfa_7 e
example : tests check_42ecadf79dfa_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第八条（节选）　市、县（市、区）人民政府应当将预防职务犯罪工作经费列入财政预算。
纳入或列入事项
-/
def check_42ecadf79dfa_8 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "预防职务犯罪工作经费"⟩
theorem rule_42ecadf79dfa_8 (e : Evidence) :
    review check_42ecadf79dfa_8 e = .missing ↔ gap check_42ecadf79dfa_8 e :=
  gap_iff check_42ecadf79dfa_8 e
example : tests check_42ecadf79dfa_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十一条（节选）　国家工作人员教育培训机构应当将预防职务犯罪列入教育培训内容。
纳入或列入事项
-/
def check_42ecadf79dfa_21 : Rule := ⟨.includeIn "教育培训内容", "国家工作人员教育培训机构", "预防职务犯罪"⟩
theorem rule_42ecadf79dfa_21 (e : Evidence) :
    review check_42ecadf79dfa_21 e = .missing ↔ gap check_42ecadf79dfa_21 e :=
  gap_iff check_42ecadf79dfa_21 e
example : tests check_42ecadf79dfa_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第二十条（节选）　管委会应当建立畅通、高效的行政管理投诉机制，
建立或设立事项
-/
def check_673143c14a88_20 : Rule := ⟨.establish, "管委会", "畅通、高效的行政管理投诉机制"⟩
theorem rule_673143c14a88_20 (e : Evidence) :
    review check_673143c14a88_20 e = .missing ↔ gap check_673143c14a88_20 e :=
  gap_iff check_673143c14a88_20 e
example : tests check_673143c14a88_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十一条（节选）　管委会应当建立畅通、高效的行政管理投诉受理机制。
建立或设立事项
-/
def check_757eb7f43d28_11 : Rule := ⟨.establish, "管委会", "畅通、高效的行政管理投诉受理机制"⟩
theorem rule_757eb7f43d28_11 (e : Evidence) :
    review check_757eb7f43d28_11 e = .missing ↔ gap check_757eb7f43d28_11 e :=
  gap_iff check_757eb7f43d28_11 e
example : tests check_757eb7f43d28_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十二条（节选）　管委会应当建立科技成果转化平台，
建立或设立事项
-/
def check_6603e1f86389_12 : Rule := ⟨.establish, "管委会", "科技成果转化平台"⟩
theorem rule_6603e1f86389_12 (e : Evidence) :
    review check_6603e1f86389_12 e = .missing ↔ gap check_6603e1f86389_12 e :=
  gap_iff check_6603e1f86389_12 e
example : tests check_6603e1f86389_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
