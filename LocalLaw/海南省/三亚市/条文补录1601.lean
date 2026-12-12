import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第十一条（节选）　市、区人民政府应当将乡村民宿工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_c97512fdbe0e_11 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "乡村民宿工作所需经费"⟩
theorem rule_c97512fdbe0e_11 (e : Evidence) :
    review check_c97512fdbe0e_11 e = .missing ↔ gap check_c97512fdbe0e_11 e :=
  gap_iff check_c97512fdbe0e_11 e
example : tests check_c97512fdbe0e_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第五条（节选）　市、区人民政府应当将公园事业发展列入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e0227a6c11db_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "公园事业发展"⟩
theorem rule_e0227a6c11db_5 (e : Evidence) :
    review check_e0227a6c11db_5 e = .missing ↔ gap check_e0227a6c11db_5 e :=
  gap_iff check_e0227a6c11db_5 e
example : tests check_e0227a6c11db_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十三条（节选）　开展区域协同立法，应当建立健全工作机制，
建立与健全事项
-/
def check_f499fe853f4c_13 : Rule := ⟨.both, "开展区域协同立法，", "工作机制"⟩
theorem rule_f499fe853f4c_13 (e : Evidence) :
    review check_f499fe853f4c_13 e = .missing ↔ gap check_f499fe853f4c_13 e :=
  gap_iff check_f499fe853f4c_13 e
example : tests check_f499fe853f4c_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十九条（节选）　对采矿、取土等活动造成破坏的土地，应当制定生态恢复计划，
制定文件
-/
def check_b054d8ec9ad5_19 : Rule := ⟨.formulate, "对采矿、取土等活动造成破坏的土地，", "生态恢复计划"⟩
theorem rule_b054d8ec9ad5_19 (e : Evidence) :
    review check_b054d8ec9ad5_19 e = .missing ↔ gap check_b054d8ec9ad5_19 e :=
  gap_iff check_b054d8ec9ad5_19 e
example : tests check_b054d8ec9ad5_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十三条（节选）　市、区人民政府应当将文明行为促进工作纳入网格化管理体系，
纳入或列入事项
-/
def check_0dba877a5a9f_13 : Rule := ⟨.includeIn "网格化管理体系", "市、区人民政府", "文明行为促进工作"⟩
theorem rule_0dba877a5a9f_13 (e : Evidence) :
    review check_0dba877a5a9f_13 e = .missing ↔ gap check_0dba877a5a9f_13 e :=
  gap_iff check_0dba877a5a9f_13 e
example : tests check_0dba877a5a9f_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十五条（节选）　市、区人民政府应当建立健全旅游市场综合监管整治工作机制，
建立与健全事项
-/
def check_0dba877a5a9f_15 : Rule := ⟨.both, "市、区人民政府", "旅游市场综合监管整治工作机制"⟩
theorem rule_0dba877a5a9f_15 (e : Evidence) :
    review check_0dba877a5a9f_15 e = .missing ↔ gap check_0dba877a5a9f_15 e :=
  gap_iff check_0dba877a5a9f_15 e
example : tests check_0dba877a5a9f_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第五条（节选）　市、区人民政府应当把爱国卫生工作纳入国民经济和社会发展规划及年度工作计划，
纳入或列入事项
-/
def check_d457c7ee24ad_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度工作计划", "市、区人民政府", "爱国卫生工作"⟩
theorem rule_d457c7ee24ad_5 (e : Evidence) :
    review check_d457c7ee24ad_5 e = .missing ↔ gap check_d457c7ee24ad_5 e :=
  gap_iff check_d457c7ee24ad_5 e
example : tests check_d457c7ee24ad_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十一条（节选）　机关、企事业单位、其他组织和村（居）民委员会等应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_d457c7ee24ad_31 : Rule := ⟨.establish, "机关、企事业单位、其他组织和村（居）民委员会等", "日常的病媒生物预防控制制度"⟩
theorem rule_d457c7ee24ad_31 (e : Evidence) :
    review check_d457c7ee24ad_31 e = .missing ↔ gap check_d457c7ee24ad_31 e :=
  gap_iff check_d457c7ee24ad_31 e
example : tests check_d457c7ee24ad_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十七条（节选）　市、区人民政府应当将爱国卫生工作管理信息纳入数字化城市管理信息系统，
纳入或列入事项
-/
def check_d457c7ee24ad_37 : Rule := ⟨.includeIn "数字化城市管理信息系统", "市、区人民政府", "爱国卫生工作管理信息"⟩
theorem rule_d457c7ee24ad_37 (e : Evidence) :
    review check_d457c7ee24ad_37 e = .missing ↔ gap check_d457c7ee24ad_37 e :=
  gap_iff check_d457c7ee24ad_37 e
example : tests check_d457c7ee24ad_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第十六条（节选）　确需举办的，举办者应当制订活动安全工作方案和相应安全保障措施，
制定文件
-/
def check_0ceddbb4cf84_16 : Rule := ⟨.formulate, "确需举办的，举办者", "活动安全工作方案和相应安全保障措施"⟩
theorem rule_0ceddbb4cf84_16 (e : Evidence) :
    review check_0ceddbb4cf84_16 e = .missing ↔ gap check_0ceddbb4cf84_16 e :=
  gap_iff check_0ceddbb4cf84_16 e
example : tests check_0ceddbb4cf84_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
