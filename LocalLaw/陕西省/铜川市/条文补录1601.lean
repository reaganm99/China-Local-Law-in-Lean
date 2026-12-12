import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第十三条（节选）　中医医疗机构应当将中医药信息化建设纳入医院建设规划，
纳入或列入事项
-/
def check_f2ddba0326f9_13 : Rule := ⟨.includeIn "医院建设规划", "中医医疗机构", "中医药信息化建设"⟩
theorem rule_f2ddba0326f9_13 (e : Evidence) :
    review check_f2ddba0326f9_13 e = .missing ↔ gap check_f2ddba0326f9_13 e :=
  gap_iff check_f2ddba0326f9_13 e
example : tests check_f2ddba0326f9_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第三条（节选）　市、县（区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_4b13ea9cd0e2_3 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（区）人民政府", "大气污染防治工作"⟩
theorem rule_4b13ea9cd0e2_3 (e : Evidence) :
    review check_4b13ea9cd0e2_3 e = .missing ↔ gap check_4b13ea9cd0e2_3 e :=
  gap_iff check_4b13ea9cd0e2_3 e
example : tests check_4b13ea9cd0e2_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十条（节选）　市、县（区）人民政府应当将河道整治、防汛抢险、维修养护、保洁、保护管理、生态修复等所需经费纳入财政预算。
纳入或列入事项
-/
def check_a8855950f0cf_10 : Rule := ⟨.includeIn "财政预算", "市、县（区）人民政府", "河道整治、防汛抢险、维修养护、保洁、保护管理、生态修复等所需经费"⟩
theorem rule_a8855950f0cf_10 (e : Evidence) :
    review check_a8855950f0cf_10 e = .missing ↔ gap check_a8855950f0cf_10 e :=
  gap_iff check_a8855950f0cf_10 e
example : tests check_a8855950f0cf_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第六条（节选）　市、县（区）人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_68bf4bd9a833_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "海绵城市建设"⟩
theorem rule_68bf4bd9a833_6 (e : Evidence) :
    review check_68bf4bd9a833_6 e = .missing ↔ gap check_68bf4bd9a833_6 e :=
  gap_iff check_68bf4bd9a833_6 e
example : tests check_68bf4bd9a833_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第五条（节选）　市、县（区）人民政府应当将耀州窑陶瓷发展促进工作所需经费列入本级财政预算。
纳入或列入事项
-/
def check_5f837c21fe33_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "耀州窑陶瓷发展促进工作所需经费"⟩
theorem rule_5f837c21fe33_5 (e : Evidence) :
    review check_5f837c21fe33_5 e = .missing ↔ gap check_5f837c21fe33_5 e :=
  gap_iff check_5f837c21fe33_5 e
example : tests check_5f837c21fe33_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当建立耀州窑陶瓷发展促进工作相关的意见征集和投诉举报制度，
建立或设立事项
-/
def check_5f837c21fe33_21 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "耀州窑陶瓷发展促进工作相关的意见征集和投诉举报制度"⟩
theorem rule_5f837c21fe33_21 (e : Evidence) :
    review check_5f837c21fe33_21 e = .missing ↔ gap check_5f837c21fe33_21 e :=
  gap_iff check_5f837c21fe33_21 e
example : tests check_5f837c21fe33_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第六条（节选）　市、区（县）人民政府应当将本行政区域内照金革命旧址保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0b59817a509b_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "本行政区域内照金革命旧址保护工作"⟩
theorem rule_0b59817a509b_6 (e : Evidence) :
    review check_0b59817a509b_6 e = .missing ↔ gap check_0b59817a509b_6 e :=
  gap_iff check_0b59817a509b_6 e
example : tests check_0b59817a509b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二十八条（节选）　市、区（县）人民政府应当将照金革命旧址利用纳入旅游发展规划，
纳入或列入事项
-/
def check_0b59817a509b_28 : Rule := ⟨.includeIn "旅游发展规划", "市、区（县）人民政府", "照金革命旧址利用"⟩
theorem rule_0b59817a509b_28 (e : Evidence) :
    review check_0b59817a509b_28 e = .missing ↔ gap check_0b59817a509b_28 e :=
  gap_iff check_0b59817a509b_28 e
example : tests check_0b59817a509b_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第四条（节选）　市、县（区）人民政府应当将饮用水水源地保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7cbd50ff406f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "饮用水水源地保护工作"⟩
theorem rule_7cbd50ff406f_4 (e : Evidence) :
    review check_7cbd50ff406f_4 e = .missing ↔ gap check_7cbd50ff406f_4 e :=
  gap_iff check_7cbd50ff406f_4 e
example : tests check_7cbd50ff406f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第五条（节选）　县（区）人民政府应当制定分散式饮用水水源地保护方案，
制定文件
-/
def check_7cbd50ff406f_5 : Rule := ⟨.formulate, "县（区）人民政府", "分散式饮用水水源地保护方案"⟩
theorem rule_7cbd50ff406f_5 (e : Evidence) :
    review check_7cbd50ff406f_5 e = .missing ↔ gap check_7cbd50ff406f_5 e :=
  gap_iff check_7cbd50ff406f_5 e
example : tests check_7cbd50ff406f_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第五条（节选）　市、宜君县人民政府应当将魏长城保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_81a53972a5c9_5 : Rule := ⟨.includeIn "本级财政预算", "市、宜君县人民政府", "魏长城保护经费"⟩
theorem rule_81a53972a5c9_5 (e : Evidence) :
    review check_81a53972a5c9_5 e = .missing ↔ gap check_81a53972a5c9_5 e :=
  gap_iff check_81a53972a5c9_5 e
example : tests check_81a53972a5c9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十三条（节选）　市、宜君县人民政府及其文物主管部门应当建立魏长城保护管理、传承利用相关的意见征集和投诉举报制度，
建立或设立事项
-/
def check_81a53972a5c9_23 : Rule := ⟨.establish, "市、宜君县人民政府及其文物主管部门", "魏长城保护管理、传承利用相关的意见征集和投诉举报制度"⟩
theorem rule_81a53972a5c9_23 (e : Evidence) :
    review check_81a53972a5c9_23 e = .missing ↔ gap check_81a53972a5c9_23 e :=
  gap_iff check_81a53972a5c9_23 e
example : tests check_81a53972a5c9_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
