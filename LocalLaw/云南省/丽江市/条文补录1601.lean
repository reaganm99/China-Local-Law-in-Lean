import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第八条（节选）　乡村集贸市场、公共活动场所、食品生产经营、畜禽养殖、废品收购点、垃圾转运站、垃圾处理场、客栈、餐馆、超市、酒店等场所的经营管理者，应当制定环境卫生保洁和消杀工作制度，
制定文件
-/
def check_7f8750089561_8 : Rule := ⟨.formulate, "乡村集贸市场、公共活动场所、食品生产经营、畜禽养殖、废品收购点、垃圾转运站、垃圾处理场、客栈、餐馆、超市、酒店等场所的经营管理者，", "环境卫生保洁和消杀工作制度"⟩
theorem rule_7f8750089561_8 (e : Evidence) :
    review check_7f8750089561_8 e = .missing ↔ gap check_7f8750089561_8 e :=
  gap_iff check_7f8750089561_8 e
example : tests check_7f8750089561_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第十五条（节选）　各级人民政府应当建立政府主导、村（社区）集体经济组织投入、受益主体付费、社会资金参与的乡村清洁经费多元化投入机制，
建立或设立事项
-/
def check_7f8750089561_15 : Rule := ⟨.establish, "各级人民政府", "政府主导、村（社区）集体经济组织投入、受益主体付费、社会资金参与的乡村清洁经费多元化投入机制"⟩
theorem rule_7f8750089561_15 (e : Evidence) :
    review check_7f8750089561_15 e = .missing ↔ gap check_7f8750089561_15 e :=
  gap_iff check_7f8750089561_15 e
example : tests check_7f8750089561_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十五条（节选）　市、县（区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_8aaffd0a314c_15 : Rule := ⟨.establish, "市、县（区）人民政府", "涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制"⟩
theorem rule_8aaffd0a314c_15 (e : Evidence) :
    review check_8aaffd0a314c_15 e = .missing ↔ gap check_8aaffd0a314c_15 e :=
  gap_iff check_8aaffd0a314c_15 e
example : tests check_8aaffd0a314c_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十一条（节选）　市、县（区）人民政府应当将生活垃圾分类管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_8aaffd0a314c_31 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "生活垃圾分类管理经费"⟩
theorem rule_8aaffd0a314c_31 (e : Evidence) :
    review check_8aaffd0a314c_31 e = .missing ↔ gap check_8aaffd0a314c_31 e :=
  gap_iff check_8aaffd0a314c_31 e
example : tests check_8aaffd0a314c_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立和完善生活垃圾分类管理考核制度，
建立与健全事项
-/
def check_8aaffd0a314c_35 : Rule := ⟨.both, "市、县（区）人民政府", "生活垃圾分类管理考核制度"⟩
theorem rule_8aaffd0a314c_35 (e : Evidence) :
    review check_8aaffd0a314c_35 e = .missing ↔ gap check_8aaffd0a314c_35 e :=
  gap_iff check_8aaffd0a314c_35 e
example : tests check_8aaffd0a314c_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第四条（节选）　市、县（区）人民政府应当把城市管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_66e083786c55_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市管理"⟩
theorem rule_66e083786c55_4 (e : Evidence) :
    review check_66e083786c55_4 e = .missing ↔ gap check_66e083786c55_4 e :=
  gap_iff check_66e083786c55_4 e
example : tests check_66e083786c55_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第三十一条（节选）　市、县（区）人民政府应当编制城市绿地系统规划，
编制文件
-/
def check_66e083786c55_31 : Rule := ⟨.compile, "市、县（区）人民政府", "城市绿地系统规划"⟩
theorem rule_66e083786c55_31 (e : Evidence) :
    review check_66e083786c55_31 e = .missing ↔ gap check_66e083786c55_31 e :=
  gap_iff check_66e083786c55_31 e
example : tests check_66e083786c55_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十九条（节选）　市、县（区）人民政府公安、卫生健康、文化和旅游、城市管理等部门应当健全联合执法机制，
健全或完善事项
-/
def check_7e89b130f6b0_29 : Rule := ⟨.improve, "市、县（区）人民政府公安、卫生健康、文化和旅游、城市管理等部门", "联合执法机制"⟩
theorem rule_7e89b130f6b0_29 (e : Evidence) :
    review check_7e89b130f6b0_29 e = .missing ↔ gap check_7e89b130f6b0_29 e :=
  gap_iff check_7e89b130f6b0_29 e
example : tests check_7e89b130f6b0_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第四条（节选）　市、县（区）人民政府应当将旅游业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d62a4ddcdbe3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "旅游业发展"⟩
theorem rule_d62a4ddcdbe3_4 (e : Evidence) :
    review check_d62a4ddcdbe3_4 e = .missing ↔ gap check_d62a4ddcdbe3_4 e :=
  gap_iff check_d62a4ddcdbe3_4 e
example : tests check_d62a4ddcdbe3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立健全旅游市场秩序综合监管机制，
建立与健全事项
-/
def check_d62a4ddcdbe3_31 : Rule := ⟨.both, "市、县（区）人民政府", "旅游市场秩序综合监管机制"⟩
theorem rule_d62a4ddcdbe3_31 (e : Evidence) :
    review check_d62a4ddcdbe3_31 e = .missing ↔ gap check_d62a4ddcdbe3_31 e :=
  gap_iff check_d62a4ddcdbe3_31 e
example : tests check_d62a4ddcdbe3_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第八条（节选）　市、县（区）人民政府应当将漾弓江流域水生态环境保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_05e1837b6982_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "漾弓江流域水生态环境保护"⟩
theorem rule_05e1837b6982_8 (e : Evidence) :
    review check_05e1837b6982_8 e = .missing ↔ gap check_05e1837b6982_8 e :=
  gap_iff check_05e1837b6982_8 e
example : tests check_05e1837b6982_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第四条（节选）　市、县（区）人民政府负责本行政区域内的集中式饮用水水源地保护和管理，应当将集中式饮用水水源地保护纳入国民经济和社会发展规划、国土空间规划、水资源综合规划，
纳入或列入事项
-/
def check_c3ea6ddcb00c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划、水资源综合规划", "市、县（区）人民政府负责本行政区域内的集中式饮用水水源地保护和管理，", "集中式饮用水水源地保护"⟩
theorem rule_c3ea6ddcb00c_4 (e : Evidence) :
    review check_c3ea6ddcb00c_4 e = .missing ↔ gap check_c3ea6ddcb00c_4 e :=
  gap_iff check_c3ea6ddcb00c_4 e
example : tests check_c3ea6ddcb00c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
