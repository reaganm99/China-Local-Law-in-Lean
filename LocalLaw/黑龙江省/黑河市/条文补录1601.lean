import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十四条（节选）　学校、幼儿园应当将反餐饮浪费纳入教育教学内容，
纳入或列入事项
-/
def check_4bab1cb1801d_14 : Rule := ⟨.includeIn "教育教学内容", "学校、幼儿园", "反餐饮浪费"⟩
theorem rule_4bab1cb1801d_14 (e : Evidence) :
    review check_4bab1cb1801d_14 e = .missing ↔ gap check_4bab1cb1801d_14 e :=
  gap_iff check_4bab1cb1801d_14 e
example : tests check_4bab1cb1801d_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十一条（节选）　市、县（市、区）人民政府有关部门应当建立反餐饮浪费协作联动机制，
建立或设立事项
-/
def check_4bab1cb1801d_21 : Rule := ⟨.establish, "市、县（市、区）人民政府有关部门", "反餐饮浪费协作联动机制"⟩
theorem rule_4bab1cb1801d_21 (e : Evidence) :
    review check_4bab1cb1801d_21 e = .missing ↔ gap check_4bab1cb1801d_21 e :=
  gap_iff check_4bab1cb1801d_21 e
example : tests check_4bab1cb1801d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四条（节选）　市、县（市、区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_0667f4dd3dec_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "市容和环境卫生事业"⟩
theorem rule_0667f4dd3dec_4 (e : Evidence) :
    review check_0667f4dd3dec_4 e = .missing ↔ gap check_0667f4dd3dec_4 e :=
  gap_iff check_0667f4dd3dec_4 e
example : tests check_0667f4dd3dec_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b6d9d8eb846f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_b6d9d8eb846f_5 (e : Evidence) :
    review check_b6d9d8eb846f_5 e = .missing ↔ gap check_b6d9d8eb846f_5 e :=
  gap_iff check_b6d9d8eb846f_5 e
example : tests check_b6d9d8eb846f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全文明行为激励机制，
建立与健全事项
-/
def check_b6d9d8eb846f_27 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "文明行为激励机制"⟩
theorem rule_b6d9d8eb846f_27 (e : Evidence) :
    review check_b6d9d8eb846f_27 e = .missing ↔ gap check_b6d9d8eb846f_27 e :=
  gap_iff check_b6d9d8eb846f_27 e
example : tests check_b6d9d8eb846f_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十二条（节选）　网格联动部门、网格服务单位应当建立专业网格员队伍，
建立或设立事项
-/
def check_0b076f2f1946_22 : Rule := ⟨.establish, "网格联动部门、网格服务单位", "专业网格员队伍"⟩
theorem rule_0b076f2f1946_22 (e : Evidence) :
    review check_0b076f2f1946_22 e = .missing ↔ gap check_0b076f2f1946_22 e :=
  gap_iff check_0b076f2f1946_22 e
example : tests check_0b076f2f1946_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当将网格化管理服务工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_0b076f2f1946_25 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "网格化管理服务工作经费"⟩
theorem rule_0b076f2f1946_25 (e : Evidence) :
    review check_0b076f2f1946_25 e = .missing ↔ gap check_0b076f2f1946_25 e :=
  gap_iff check_0b076f2f1946_25 e
example : tests check_0b076f2f1946_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第三条（节选）　市、县（市、区）人民政府是本行政区域内饮用水水源保护的责任主体，应当将饮用水水源保护纳入国民经济和社会发展规划、环境保护规划，
纳入或列入事项
-/
def check_a86f8e2c5bfa_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、环境保护规划", "市、县（市、区）人民政府是本行政区域内饮用水水源保护的责任主体，", "饮用水水源保护"⟩
theorem rule_a86f8e2c5bfa_3 (e : Evidence) :
    review check_a86f8e2c5bfa_3 e = .missing ↔ gap check_a86f8e2c5bfa_3 e :=
  gap_iff check_a86f8e2c5bfa_3 e
example : tests check_a86f8e2c5bfa_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立饮用水水源水质监测信息系统，
建立或设立事项
-/
def check_a86f8e2c5bfa_19 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源水质监测信息系统"⟩
theorem rule_a86f8e2c5bfa_19 (e : Evidence) :
    review check_a86f8e2c5bfa_19 e = .missing ↔ gap check_a86f8e2c5bfa_19 e :=
  gap_iff check_a86f8e2c5bfa_19 e
example : tests check_a86f8e2c5bfa_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护协调联动、信息共享等机制，
建立或设立事项
-/
def check_a86f8e2c5bfa_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源保护协调联动、信息共享等机制"⟩
theorem rule_a86f8e2c5bfa_20 (e : Evidence) :
    review check_a86f8e2c5bfa_20 e = .missing ↔ gap check_a86f8e2c5bfa_20 e :=
  gap_iff check_a86f8e2c5bfa_20 e
example : tests check_a86f8e2c5bfa_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
