import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第八条（节选）　市人民政府、榕城区人民政府应当设立揭阳古城保护专项资金，
建立或设立事项
-/
def check_be9b879c95b4_8 : Rule := ⟨.establish, "市人民政府、榕城区人民政府", "揭阳古城保护专项资金"⟩
theorem rule_be9b879c95b4_8 (e : Evidence) :
    review check_be9b879c95b4_8 e = .missing ↔ gap check_be9b879c95b4_8 e :=
  gap_iff check_be9b879c95b4_8 e
example : tests check_be9b879c95b4_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十六条（节选）　市人民政府公安机关交通管理部门应当制定古城交通优化方案，
制定文件
-/
def check_be9b879c95b4_36 : Rule := ⟨.formulate, "市人民政府公安机关交通管理部门", "古城交通优化方案"⟩
theorem rule_be9b879c95b4_36 (e : Evidence) :
    review check_be9b879c95b4_36 e = .missing ↔ gap check_be9b879c95b4_36 e :=
  gap_iff check_be9b879c95b4_36 e
example : tests check_be9b879c95b4_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第六十三条（节选）　县（市、区）人民政府、乡镇人民政府（街道办事处）应当建立和完善多元化物业管理纠纷调解处理机制；
建立与健全事项
-/
def check_a0526a89e243_63 : Rule := ⟨.both, "县（市、区）人民政府、乡镇人民政府（街道办事处）", "多元化物业管理纠纷调解处理机制"⟩
theorem rule_a0526a89e243_63 (e : Evidence) :
    review check_a0526a89e243_63 e = .missing ↔ gap check_a0526a89e243_63 e :=
  gap_iff check_a0526a89e243_63 e
example : tests check_a0526a89e243_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第六条（节选）　市、县（市、区）人民政府应当将义务植树工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1c6400d2e016_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "义务植树工作"⟩
theorem rule_1c6400d2e016_6 (e : Evidence) :
    review check_1c6400d2e016_6 e = .missing ↔ gap check_1c6400d2e016_6 e :=
  gap_iff check_1c6400d2e016_6 e
example : tests check_1c6400d2e016_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十四条（节选）　市、县（市、区）绿化委员会应当建立和完善全民义务植树登记制度，
建立与健全事项
-/
def check_1c6400d2e016_14 : Rule := ⟨.both, "市、县（市、区）绿化委员会", "全民义务植树登记制度"⟩
theorem rule_1c6400d2e016_14 (e : Evidence) :
    review check_1c6400d2e016_14 e = .missing ↔ gap check_1c6400d2e016_14 e :=
  gap_iff check_1c6400d2e016_14 e
example : tests check_1c6400d2e016_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第三条（节选）　市、县（市、区）人民政府应当将全民阅读促进工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_83cae6f57241_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "全民阅读促进工作"⟩
theorem rule_83cae6f57241_3 (e : Evidence) :
    review check_83cae6f57241_3 e = .missing ↔ gap check_83cae6f57241_3 e :=
  gap_iff check_83cae6f57241_3 e
example : tests check_83cae6f57241_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第八条（节选）　市、县级公共图书馆应当完善数字化、网络化服务和配送体系，
健全或完善事项
-/
def check_83cae6f57241_8 : Rule := ⟨.improve, "市、县级公共图书馆", "数字化、网络化服务和配送体系"⟩
theorem rule_83cae6f57241_8 (e : Evidence) :
    review check_83cae6f57241_8 e = .missing ↔ gap check_83cae6f57241_8 e :=
  gap_iff check_83cae6f57241_8 e
example : tests check_83cae6f57241_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立全民阅读激励机制，
建立或设立事项
-/
def check_83cae6f57241_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "全民阅读激励机制"⟩
theorem rule_83cae6f57241_22 (e : Evidence) :
    review check_83cae6f57241_22 e = .missing ↔ gap check_83cae6f57241_22 e :=
  gap_iff check_83cae6f57241_22 e
example : tests check_83cae6f57241_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将全民阅读基本公共服务所需经费列入公共文化服务经费，
纳入或列入事项
-/
def check_83cae6f57241_23 : Rule := ⟨.includeIn "公共文化服务经费", "市、县（市、区）人民政府", "全民阅读基本公共服务所需经费"⟩
theorem rule_83cae6f57241_23 (e : Evidence) :
    review check_83cae6f57241_23 e = .missing ↔ gap check_83cae6f57241_23 e :=
  gap_iff check_83cae6f57241_23 e
example : tests check_83cae6f57241_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当建立健全生活垃圾管理信息公开制度，
建立与健全事项
-/
def check_f77949ce1559_42 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾管理信息公开制度"⟩
theorem rule_f77949ce1559_42 (e : Evidence) :
    review check_f77949ce1559_42 e = .missing ↔ gap check_f77949ce1559_42 e :=
  gap_iff check_f77949ce1559_42 e
example : tests check_f77949ce1559_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第二十四条（节选）　干部教育培训机构应当将红色文化教育纳入教学必修课程，
纳入或列入事项
-/
def check_07b05795941d_24 : Rule := ⟨.includeIn "教学必修课程", "干部教育培训机构", "红色文化教育"⟩
theorem rule_07b05795941d_24 (e : Evidence) :
    review check_07b05795941d_24 e = .missing ↔ gap check_07b05795941d_24 e :=
  gap_iff check_07b05795941d_24 e
example : tests check_07b05795941d_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第九条（节选）　市人民政府应当制定河（库）长制的具体实施方案，
制定文件
-/
def check_ff3fc6fe5f77_9 : Rule := ⟨.formulate, "市人民政府", "河（库）长制的具体实施方案"⟩
theorem rule_ff3fc6fe5f77_9 (e : Evidence) :
    review check_ff3fc6fe5f77_9 e = .missing ↔ gap check_ff3fc6fe5f77_9 e :=
  gap_iff check_ff3fc6fe5f77_9 e
example : tests check_ff3fc6fe5f77_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第十三条（节选）　拟定和实施普法规划、组织公职人员培训以及开展中小学校和幼儿园教育，应当将重点流域水环境保护知识纳入培训和教育内容，
纳入或列入事项
-/
def check_ff3fc6fe5f77_13 : Rule := ⟨.includeIn "培训和教育内容", "拟定和实施普法规划、组织公职人员培训以及开展中小学校和幼儿园教育，", "重点流域水环境保护知识"⟩
theorem rule_ff3fc6fe5f77_13 (e : Evidence) :
    review check_ff3fc6fe5f77_13 e = .missing ↔ gap check_ff3fc6fe5f77_13 e :=
  gap_iff check_ff3fc6fe5f77_13 e
example : tests check_ff3fc6fe5f77_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
