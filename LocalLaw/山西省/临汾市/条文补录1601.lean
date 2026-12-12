import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十五条（节选）　县（市、区）人民政府应当将农村生活污水治理专项规划纳入城乡规划，
纳入或列入事项
-/
def check_d2161f2e7789_25 : Rule := ⟨.includeIn "城乡规划", "县（市、区）人民政府", "农村生活污水治理专项规划"⟩
theorem rule_d2161f2e7789_25 (e : Evidence) :
    review check_d2161f2e7789_25 e = .missing ↔ gap check_d2161f2e7789_25 e :=
  gap_iff check_d2161f2e7789_25 e
example : tests check_d2161f2e7789_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十一条（节选）　县（市、区）、乡（镇）人民政府应当制定鼓励措施，
制定文件
-/
def check_d2161f2e7789_31 : Rule := ⟨.formulate, "县（市、区）、乡（镇）人民政府", "鼓励措施"⟩
theorem rule_d2161f2e7789_31 (e : Evidence) :
    review check_d2161f2e7789_31 e = .missing ↔ gap check_d2161f2e7789_31 e :=
  gap_iff check_d2161f2e7789_31 e
example : tests check_d2161f2e7789_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将公共交通系统的建设规划纳入城市总体规划，
纳入或列入事项
-/
def check_d442be7e0010_34 : Rule := ⟨.includeIn "城市总体规划", "市、县（市、区）人民政府", "公共交通系统的建设规划"⟩
theorem rule_d442be7e0010_34 (e : Evidence) :
    review check_d442be7e0010_34 e = .missing ↔ gap check_d442be7e0010_34 e :=
  gap_iff check_d442be7e0010_34 e
example : tests check_d442be7e0010_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十一条（节选）　生态环境主管部门、公安机关和交通运输主管部门应当建立信息和数据共享机制。
建立或设立事项
-/
def check_d442be7e0010_41 : Rule := ⟨.establish, "生态环境主管部门、公安机关和交通运输主管部门", "信息和数据共享机制"⟩
theorem rule_d442be7e0010_41 (e : Evidence) :
    review check_d442be7e0010_41 e = .missing ↔ gap check_d442be7e0010_41 e :=
  gap_iff check_d442be7e0010_41 e
example : tests check_d442be7e0010_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十六条（节选）　市、县（市、区）人民政府应当制定重污染天气应急预案，
制定文件
-/
def check_d442be7e0010_56 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "重污染天气应急预案"⟩
theorem rule_d442be7e0010_56 (e : Evidence) :
    review check_d442be7e0010_56 e = .missing ↔ gap check_d442be7e0010_56 e :=
  gap_iff check_d442be7e0010_56 e
example : tests check_d442be7e0010_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f2d790909ac1_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_f2d790909ac1_5 (e : Evidence) :
    review check_f2d790909ac1_5 e = .missing ↔ gap check_f2d790909ac1_5 e :=
  gap_iff check_f2d790909ac1_5 e
example : tests check_f2d790909ac1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第七条（节选）　学校等各类教育机构应当将文明行为纳入教育、教学内容，
纳入或列入事项
-/
def check_f2d790909ac1_7 : Rule := ⟨.includeIn "教育、教学内容", "学校等各类教育机构", "文明行为"⟩
theorem rule_f2d790909ac1_7 (e : Evidence) :
    review check_f2d790909ac1_7 e = .missing ↔ gap check_f2d790909ac1_7 e :=
  gap_iff check_f2d790909ac1_7 e
example : tests check_f2d790909ac1_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十八条（节选）　市、县（市、区）精神文明建设工作机构应当将文明行为促进工作纳入文明城市创建工作，
纳入或列入事项
-/
def check_f2d790909ac1_38 : Rule := ⟨.includeIn "文明城市创建工作", "市、县（市、区）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_f2d790909ac1_38 (e : Evidence) :
    review check_f2d790909ac1_38 e = .missing ↔ gap check_f2d790909ac1_38 e :=
  gap_iff check_f2d790909ac1_38 e
example : tests check_f2d790909ac1_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十条（节选）　国家机关、企业事业单位、社会团体以及其他组织应当将文明行为规范纳入本单位职业规范要求和入职培训、岗位培训内容。
纳入或列入事项
-/
def check_f2d790909ac1_40 : Rule := ⟨.includeIn "本单位职业规范要求和入职培训、岗位培训内容", "国家机关、企业事业单位、社会团体以及其他组织", "文明行为规范"⟩
theorem rule_f2d790909ac1_40 (e : Evidence) :
    review check_f2d790909ac1_40 e = .missing ↔ gap check_f2d790909ac1_40 e :=
  gap_iff check_f2d790909ac1_40 e
example : tests check_f2d790909ac1_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十条（节选）　管理机构应当建立建筑消防设施值班、巡查、检测、维修、保养、建档等制度，
建立或设立事项
-/
def check_ba257292c685_30 : Rule := ⟨.establish, "管理机构", "建筑消防设施值班、巡查、检测、维修、保养、建档等制度"⟩
theorem rule_ba257292c685_30 (e : Evidence) :
    review check_ba257292c685_30 e = .missing ↔ gap check_ba257292c685_30 e :=
  gap_iff check_ba257292c685_30 e
example : tests check_ba257292c685_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当将消防安全纳入文物建筑旅游资源保护和开发专项规划。
纳入或列入事项
-/
def check_ba257292c685_35 : Rule := ⟨.includeIn "文物建筑旅游资源保护和开发专项规划", "市、县（市、区）人民政府", "消防安全"⟩
theorem rule_ba257292c685_35 (e : Evidence) :
    review check_ba257292c685_35 e = .missing ↔ gap check_ba257292c685_35 e :=
  gap_iff check_ba257292c685_35 e
example : tests check_ba257292c685_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第九条（节选）　市、县（市、区）人民政府应当将燃煤污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_80641606b31d_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "燃煤污染防治工作"⟩
theorem rule_80641606b31d_9 (e : Evidence) :
    review check_80641606b31d_9 e = .missing ↔ gap check_80641606b31d_9 e :=
  gap_iff check_80641606b31d_9 e
example : tests check_80641606b31d_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第七条（节选）　学校应当将电动自行车的交通安全和消防安全教育纳入法治宣传教育内容。
纳入或列入事项
-/
def check_b2dfcd624314_7 : Rule := ⟨.includeIn "法治宣传教育内容", "学校", "电动自行车的交通安全和消防安全教育"⟩
theorem rule_b2dfcd624314_7 (e : Evidence) :
    review check_b2dfcd624314_7 e = .missing ↔ gap check_b2dfcd624314_7 e :=
  gap_iff check_b2dfcd624314_7 e
example : tests check_b2dfcd624314_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第二十九条（节选）　交通运输部门应当将互联网电动自行车停放、充电场所建设纳入城市公共交通专项规划；
纳入或列入事项
-/
def check_b2dfcd624314_29 : Rule := ⟨.includeIn "城市公共交通专项规划", "交通运输部门", "互联网电动自行车停放、充电场所建设"⟩
theorem rule_b2dfcd624314_29 (e : Evidence) :
    review check_b2dfcd624314_29 e = .missing ↔ gap check_b2dfcd624314_29 e :=
  gap_iff check_b2dfcd624314_29 e
example : tests check_b2dfcd624314_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将红色文化资源的利用纳入旅游发展规划，
纳入或列入事项
-/
def check_91d93685b12e_23 : Rule := ⟨.includeIn "旅游发展规划", "市、县（市、区）人民政府", "红色文化资源的利用"⟩
theorem rule_91d93685b12e_23 (e : Evidence) :
    review check_91d93685b12e_23 e = .missing ↔ gap check_91d93685b12e_23 e :=
  gap_iff check_91d93685b12e_23 e
example : tests check_91d93685b12e_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十四条（节选）　市、县（市、区）人民政府教育部门、各级各类学校应当将红色文化资源纳入教育教学内容，
纳入或列入事项
-/
def check_91d93685b12e_24 : Rule := ⟨.includeIn "教育教学内容", "市、县（市、区）人民政府教育部门、各级各类学校", "红色文化资源"⟩
theorem rule_91d93685b12e_24 (e : Evidence) :
    review check_91d93685b12e_24 e = .missing ↔ gap check_91d93685b12e_24 e :=
  gap_iff check_91d93685b12e_24 e
example : tests check_91d93685b12e_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第五条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_b15b918371c3_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "非物质文化遗产保护、保存工作"⟩
theorem rule_b15b918371c3_5 (e : Evidence) :
    review check_b15b918371c3_5 e = .missing ↔ gap check_b15b918371c3_5 e :=
  gap_iff check_b15b918371c3_5 e
example : tests check_b15b918371c3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立地方非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_b15b918371c3_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "地方非物质文化遗产代表性项目名录"⟩
theorem rule_b15b918371c3_7 (e : Evidence) :
    review check_b15b918371c3_7 e = .missing ↔ gap check_b15b918371c3_7 e :=
  gap_iff check_b15b918371c3_7 e
example : tests check_b15b918371c3_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护目标责任制和考核评价制度。
建立或设立事项
-/
def check_95c4083e6d74_26 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源保护目标责任制和考核评价制度"⟩
theorem rule_95c4083e6d74_26 (e : Evidence) :
    review check_95c4083e6d74_26 e = .missing ↔ gap check_95c4083e6d74_26 e :=
  gap_iff check_95c4083e6d74_26 e
example : tests check_95c4083e6d74_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
