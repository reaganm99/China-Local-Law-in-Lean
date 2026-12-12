import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十九条（节选）　市12345热线工作机构应当建立健全12345热线数据分析制度，
建立与健全事项
-/
def check_fd39b590c43e_29 : Rule := ⟨.both, "市12345热线工作机构", "12345热线数据分析制度"⟩
theorem rule_fd39b590c43e_29 (e : Evidence) :
    review check_fd39b590c43e_29 e = .missing ↔ gap check_fd39b590c43e_29 e :=
  gap_iff check_fd39b590c43e_29 e
example : tests check_fd39b590c43e_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立优化营商环境工作激励机制，
建立或设立事项
-/
def check_a219ed69cdee_5 : Rule := ⟨.establish, "市、县（市、区）人民政府", "优化营商环境工作激励机制"⟩
theorem rule_a219ed69cdee_5 (e : Evidence) :
    review check_a219ed69cdee_5 e = .missing ↔ gap check_a219ed69cdee_5 e :=
  gap_iff check_a219ed69cdee_5 e
example : tests check_a219ed69cdee_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十二条（节选）　市、县（市、区）人民政府应当完善知识产权公共服务平台，
健全或完善事项
-/
def check_a219ed69cdee_12 : Rule := ⟨.improve, "市、县（市、区）人民政府", "知识产权公共服务平台"⟩
theorem rule_a219ed69cdee_12 (e : Evidence) :
    review check_a219ed69cdee_12 e = .missing ↔ gap check_a219ed69cdee_12 e :=
  gap_iff check_a219ed69cdee_12 e
example : tests check_a219ed69cdee_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当完善公平竞争审查制度，
健全或完善事项
-/
def check_a219ed69cdee_32 : Rule := ⟨.improve, "市、县（市、区）人民政府", "公平竞争审查制度"⟩
theorem rule_a219ed69cdee_32 (e : Evidence) :
    review check_a219ed69cdee_32 e = .missing ↔ gap check_a219ed69cdee_32 e :=
  gap_iff check_a219ed69cdee_32 e
example : tests check_a219ed69cdee_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第五条（节选）　市、县（市、区）人民政府应当制定天然气等清洁能源替代燃煤供热的规划，
制定文件
-/
def check_b895a1a5951d_5 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "天然气等清洁能源替代燃煤供热的规划"⟩
theorem rule_b895a1a5951d_5 (e : Evidence) :
    review check_b895a1a5951d_5 e = .missing ↔ gap check_b895a1a5951d_5 e :=
  gap_iff check_b895a1a5951d_5 e
example : tests check_b895a1a5951d_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立城市绿化领导协调机制，
建立或设立事项
-/
def check_4dd4e4997210_4 : Rule := ⟨.establish, "市、县（市、区）人民政府", "城市绿化领导协调机制"⟩
theorem rule_4dd4e4997210_4 (e : Evidence) :
    review check_4dd4e4997210_4 e = .missing ↔ gap check_4dd4e4997210_4 e :=
  gap_iff check_4dd4e4997210_4 e
example : tests check_4dd4e4997210_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十五条（节选）　县（市、区）人民政府应当制定畜禽养殖污染综合整治方案，
制定文件
-/
def check_141d49870ee7_15 : Rule := ⟨.formulate, "县（市、区）人民政府", "畜禽养殖污染综合整治方案"⟩
theorem rule_141d49870ee7_15 (e : Evidence) :
    review check_141d49870ee7_15 e = .missing ↔ gap check_141d49870ee7_15 e :=
  gap_iff check_141d49870ee7_15 e
example : tests check_141d49870ee7_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十七条（节选）　达不到改造、提升要求的，应当制定搬迁计划，
制定文件
-/
def check_141d49870ee7_17 : Rule := ⟨.formulate, "达不到改造、提升要求的，", "搬迁计划"⟩
theorem rule_141d49870ee7_17 (e : Evidence) :
    review check_141d49870ee7_17 e = .missing ↔ gap check_141d49870ee7_17 e :=
  gap_iff check_141d49870ee7_17 e
example : tests check_141d49870ee7_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立全市统一、分级管理的智慧养老服务管理平台，
建立或设立事项
-/
def check_00a3dc253861_23 : Rule := ⟨.establish, "市、县（市、区）人民政府", "全市统一、分级管理的智慧养老服务管理平台"⟩
theorem rule_00a3dc253861_23 (e : Evidence) :
    review check_00a3dc253861_23 e = .missing ↔ gap check_00a3dc253861_23 e :=
  gap_iff check_00a3dc253861_23 e
example : tests check_00a3dc253861_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第三条（节选）　市、县（市、区）人民政府应当将快递业发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_3b5399f23622_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "快递业发展"⟩
theorem rule_3b5399f23622_3 (e : Evidence) :
    review check_3b5399f23622_3 e = .missing ↔ gap check_3b5399f23622_3 e :=
  gap_iff check_3b5399f23622_3 e
example : tests check_3b5399f23622_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十条（节选）　市、县（市、区）人民政府应当将乡村寄递物流体系建设纳入公共基础设施建设范围，
纳入或列入事项
-/
def check_3b5399f23622_10 : Rule := ⟨.includeIn "公共基础设施建设范围", "市、县（市、区）人民政府", "乡村寄递物流体系建设"⟩
theorem rule_3b5399f23622_10 (e : Evidence) :
    review check_3b5399f23622_10 e = .missing ↔ gap check_3b5399f23622_10 e :=
  gap_iff check_3b5399f23622_10 e
example : tests check_3b5399f23622_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十条（节选）　市、县（市、区）应当建立新时代文明实践活动体系，
建立或设立事项
-/
def check_13f2540452ed_30 : Rule := ⟨.establish, "市、县（市、区）", "新时代文明实践活动体系"⟩
theorem rule_13f2540452ed_30 (e : Evidence) :
    review check_13f2540452ed_30 e = .missing ↔ gap check_13f2540452ed_30 e :=
  gap_iff check_13f2540452ed_30 e
example : tests check_13f2540452ed_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十一条（节选）　市、县（市、区）精神文明建设工作机构应当健全完善潍坊好人、道德模范等先进人物的举荐、评选、宣传等制度，
健全或完善事项
-/
def check_13f2540452ed_31 : Rule := ⟨.improve, "市、县（市、区）精神文明建设工作机构", "完善潍坊好人、道德模范等先进人物的举荐、评选、宣传等制度"⟩
theorem rule_13f2540452ed_31 (e : Evidence) :
    review check_13f2540452ed_31 e = .missing ↔ gap check_13f2540452ed_31 e :=
  gap_iff check_13f2540452ed_31 e
example : tests check_13f2540452ed_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第五条（节选）　市、县（市、区）人民政府应当设立文物保护委员会。
建立或设立事项
-/
def check_5ff8c5397f83_5 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文物保护委员会"⟩
theorem rule_5ff8c5397f83_5 (e : Evidence) :
    review check_5ff8c5397f83_5 e = .missing ↔ gap check_5ff8c5397f83_5 e :=
  gap_iff check_5ff8c5397f83_5 e
example : tests check_5ff8c5397f83_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第五条（节选）　市、沿海县级市人民政府应当将海岸带保护、利用与管理纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_52b38420a9d9_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、沿海县级市人民政府", "海岸带保护、利用与管理"⟩
theorem rule_52b38420a9d9_5 (e : Evidence) :
    review check_52b38420a9d9_5 e = .missing ↔ gap check_52b38420a9d9_5 e :=
  gap_iff check_52b38420a9d9_5 e
example : tests check_52b38420a9d9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第九条（节选）　市、沿海县级市人民政府应当建立海岸带保护跨区域、跨部门综合执法和日常巡查机制，
建立或设立事项
-/
def check_52b38420a9d9_9 : Rule := ⟨.establish, "市、沿海县级市人民政府", "海岸带保护跨区域、跨部门综合执法和日常巡查机制"⟩
theorem rule_52b38420a9d9_9 (e : Evidence) :
    review check_52b38420a9d9_9 e = .missing ↔ gap check_52b38420a9d9_9 e :=
  gap_iff check_52b38420a9d9_9 e
example : tests check_52b38420a9d9_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十三条（节选）　市、沿海县级人民政府应当建立联合执法机制，
建立或设立事项
-/
def check_ffb29b320ede_23 : Rule := ⟨.establish, "市、沿海县级人民政府", "联合执法机制"⟩
theorem rule_ffb29b320ede_23 (e : Evidence) :
    review check_ffb29b320ede_23 e = .missing ↔ gap check_ffb29b320ede_23 e :=
  gap_iff check_ffb29b320ede_23 e
example : tests check_ffb29b320ede_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第四条（节选）　市、县（市、区）人民政府应当将海绵城市建设工作纳入国民经济和社会发展规划和年度计划，
纳入或列入事项
-/
def check_4d56495935c9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划和年度计划", "市、县（市、区）人民政府", "海绵城市建设工作"⟩
theorem rule_4d56495935c9_4 (e : Evidence) :
    review check_4d56495935c9_4 e = .missing ↔ gap check_4d56495935c9_4 e :=
  gap_iff check_4d56495935c9_4 e
example : tests check_4d56495935c9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第八条（节选）　市、县（市）人民政府相关主管部门应当将海绵城市建设有关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、生态环境保护等相关专项规划，
纳入或列入事项
-/
def check_4d56495935c9_8 : Rule := ⟨.includeIn "国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、生态环境保护等相关专项规划", "市、县（市）人民政府相关主管部门", "海绵城市建设有关要求和内容"⟩
theorem rule_4d56495935c9_8 (e : Evidence) :
    review check_4d56495935c9_8 e = .missing ↔ gap check_4d56495935c9_8 e :=
  gap_iff check_4d56495935c9_8 e
example : tests check_4d56495935c9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十四条（节选）　市、县（市、区）人民政府住房城乡建设主管部门应当将海绵城市建设内容纳入建设工程质量监督范围，
纳入或列入事项
-/
def check_4d56495935c9_24 : Rule := ⟨.includeIn "建设工程质量监督范围", "市、县（市、区）人民政府住房城乡建设主管部门", "海绵城市建设内容"⟩
theorem rule_4d56495935c9_24 (e : Evidence) :
    review check_4d56495935c9_24 e = .missing ↔ gap check_4d56495935c9_24 e :=
  gap_iff check_4d56495935c9_24 e
example : tests check_4d56495935c9_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三条（节选）　市、县（市、区）人民政府应当将消防工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_7e65bc0b89c6_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、县（市、区）人民政府", "消防工作"⟩
theorem rule_7e65bc0b89c6_3 (e : Evidence) :
    review check_7e65bc0b89c6_3 e = .missing ↔ gap check_7e65bc0b89c6_3 e :=
  gap_iff check_7e65bc0b89c6_3 e
example : tests check_7e65bc0b89c6_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当建立完善灭火应急救援装备和物资储备、调拨和紧急配送机制，
建立与健全事项
-/
def check_7e65bc0b89c6_38 : Rule := ⟨.both, "市、县（市、区）人民政府", "灭火应急救援装备和物资储备、调拨和紧急配送机制"⟩
theorem rule_7e65bc0b89c6_38 (e : Evidence) :
    review check_7e65bc0b89c6_38 e = .missing ↔ gap check_7e65bc0b89c6_38 e :=
  gap_iff check_7e65bc0b89c6_38 e
example : tests check_7e65bc0b89c6_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立物业管理综合协调工作机制，
建立或设立事项
-/
def check_979647aa11db_4 : Rule := ⟨.establish, "市、县（市、区）人民政府", "物业管理综合协调工作机制"⟩
theorem rule_979647aa11db_4 (e : Evidence) :
    review check_979647aa11db_4 e = .missing ↔ gap check_979647aa11db_4 e :=
  gap_iff check_979647aa11db_4 e
example : tests check_979647aa11db_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第五条（节选）　镇人民政府（街道办事处）应当将电梯安全纳入安全生产检查范围，
纳入或列入事项
-/
def check_fc4a37c559f5_5 : Rule := ⟨.includeIn "安全生产检查范围", "镇人民政府（街道办事处）", "电梯安全"⟩
theorem rule_fc4a37c559f5_5 (e : Evidence) :
    review check_fc4a37c559f5_5 e = .missing ↔ gap check_fc4a37c559f5_5 e :=
  gap_iff check_fc4a37c559f5_5 e
example : tests check_fc4a37c559f5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第九条（节选）　市、县（市、区）人民政府应当将剧毒、高毒农药监督管理经费、储备相关费用和应对突发性、大规模病、虫、草、鼠害的费用列入本级财政预算。
纳入或列入事项
-/
def check_0f345feee653_9 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "剧毒、高毒农药监督管理经费、储备相关费用和应对突发性、大规模病、虫、草、鼠害的费用"⟩
theorem rule_0f345feee653_9 (e : Evidence) :
    review check_0f345feee653_9 e = .missing ↔ gap check_0f345feee653_9 e :=
  gap_iff check_0f345feee653_9 e
example : tests check_0f345feee653_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立和完善农产品质量安全检测体系。
建立与健全事项
-/
def check_0f345feee653_26 : Rule := ⟨.both, "市、县（市、区）人民政府", "农产品质量安全检测体系"⟩
theorem rule_0f345feee653_26 (e : Evidence) :
    review check_0f345feee653_26 e = .missing ↔ gap check_0f345feee653_26 e :=
  gap_iff check_0f345feee653_26 e
example : tests check_0f345feee653_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第五条（节选）　市、县（市、区）人民政府应当将红色文化资源保护工作经费列入本级财政预算，
纳入或列入事项
-/
def check_0aed0c475d80_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "红色文化资源保护工作经费"⟩
theorem rule_0aed0c475d80_5 (e : Evidence) :
    review check_0aed0c475d80_5 e = .missing ↔ gap check_0aed0c475d80_5 e :=
  gap_iff check_0aed0c475d80_5 e
example : tests check_0aed0c475d80_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立红色文化资源保护专家咨询机制，
建立或设立事项
-/
def check_0aed0c475d80_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "红色文化资源保护专家咨询机制"⟩
theorem rule_0aed0c475d80_6 (e : Evidence) :
    review check_0aed0c475d80_6 e = .missing ↔ gap check_0aed0c475d80_6 e :=
  gap_iff check_0aed0c475d80_6 e
example : tests check_0aed0c475d80_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第五条（节选）　市、县（市、区）人民政府应当将风筝文化产业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_167b85096c28_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "风筝文化产业发展"⟩
theorem rule_167b85096c28_5 (e : Evidence) :
    review check_167b85096c28_5 e = .missing ↔ gap check_167b85096c28_5 e :=
  gap_iff check_167b85096c28_5 e
example : tests check_167b85096c28_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
