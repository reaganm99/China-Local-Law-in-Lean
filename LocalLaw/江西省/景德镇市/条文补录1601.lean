import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十七条（节选）　市、县（市、区）人民政府市容和环境卫生主管部门应当建立和完善生活垃圾分类全流程监督管理信息系统和生活垃圾分类收集、运输和处理服务单位的信用档案。
建立与健全事项
-/
def check_b059d200837b_37 : Rule := ⟨.both, "市、县（市、区）人民政府市容和环境卫生主管部门", "生活垃圾分类全流程监督管理信息系统和生活垃圾分类收集、运输和处理服务单位的信用档案"⟩
theorem rule_b059d200837b_37 (e : Evidence) :
    review check_b059d200837b_37 e = .missing ↔ gap check_b059d200837b_37 e :=
  gap_iff check_b059d200837b_37 e
example : tests check_b059d200837b_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第十九条（节选）　市、县（市、区）人民政府以及有关部门应当建立文明行为表彰、奖励制度，
建立或设立事项
-/
def check_1a007cf594d0_19 : Rule := ⟨.establish, "市、县（市、区）人民政府以及有关部门", "文明行为表彰、奖励制度"⟩
theorem rule_1a007cf594d0_19 (e : Evidence) :
    review check_1a007cf594d0_19 e = .missing ↔ gap check_1a007cf594d0_19 e :=
  gap_iff check_1a007cf594d0_19 e
example : tests check_1a007cf594d0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十六条（节选）　教育、公安、民政、生态环境、交通运输、水利、商务、文化广电新闻出版旅游、卫生健康、林业、市场监管、体育、城市管理等部门，应当完善日常巡查制度，
健全或完善事项
-/
def check_1a007cf594d0_26 : Rule := ⟨.improve, "教育、公安、民政、生态环境、交通运输、水利、商务、文化广电新闻出版旅游、卫生健康、林业、市场监管、体育、城市管理等部门，", "日常巡查制度"⟩
theorem rule_1a007cf594d0_26 (e : Evidence) :
    review check_1a007cf594d0_26 e = .missing ↔ gap check_1a007cf594d0_26 e :=
  gap_iff check_1a007cf594d0_26 e
example : tests check_1a007cf594d0_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第五条（节选）　学校应当将道路交通安全教育纳入法制教育的内容。
纳入或列入事项
-/
def check_25e421d70eb8_5 : Rule := ⟨.includeIn "法制教育的内容", "学校", "道路交通安全教育"⟩
theorem rule_25e421d70eb8_5 (e : Evidence) :
    review check_25e421d70eb8_5 e = .missing ↔ gap check_25e421d70eb8_5 e :=
  gap_iff check_25e421d70eb8_5 e
example : tests check_25e421d70eb8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第八条（节选）　公安机关交通管理部门应当建立交通警察路面巡查制度，
建立或设立事项
-/
def check_25e421d70eb8_8 : Rule := ⟨.establish, "公安机关交通管理部门", "交通警察路面巡查制度"⟩
theorem rule_25e421d70eb8_8 (e : Evidence) :
    review check_25e421d70eb8_8 e = .missing ↔ gap check_25e421d70eb8_8 e :=
  gap_iff check_25e421d70eb8_8 e
example : tests check_25e421d70eb8_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十八条（节选）　列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人应当建立生产、使用档案，
建立或设立事项
-/
def check_1b8a3df69929_18 : Rule := ⟨.establish, "列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人", "生产、使用档案"⟩
theorem rule_1b8a3df69929_18 (e : Evidence) :
    review check_1b8a3df69929_18 e = .missing ↔ gap check_1b8a3df69929_18 e :=
  gap_iff check_1b8a3df69929_18 e
example : tests check_1b8a3df69929_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当制定支持陶瓷文化产业集聚发展措施，
制定文件
-/
def check_1b8a3df69929_37 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "支持陶瓷文化产业集聚发展措施"⟩
theorem rule_1b8a3df69929_37 (e : Evidence) :
    review check_1b8a3df69929_37 e = .missing ↔ gap check_1b8a3df69929_37 e :=
  gap_iff check_1b8a3df69929_37 e
example : tests check_1b8a3df69929_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第四条（节选）　市、浮梁县人民政府应当将风景名胜区的保护、利用和管理纳入本级国民经济与社会发展规划，
纳入或列入事项
-/
def check_c261f9d6802e_4 : Rule := ⟨.includeIn "本级国民经济与社会发展规划", "市、浮梁县人民政府", "风景名胜区的保护、利用和管理"⟩
theorem rule_c261f9d6802e_4 (e : Evidence) :
    review check_c261f9d6802e_4 e = .missing ↔ gap check_c261f9d6802e_4 e :=
  gap_iff check_c261f9d6802e_4 e
example : tests check_c261f9d6802e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十条（节选）　风景名胜区管委会应当建立健全安全保障制度，
建立与健全事项
-/
def check_c261f9d6802e_30 : Rule := ⟨.both, "风景名胜区管委会", "安全保障制度"⟩
theorem rule_c261f9d6802e_30 (e : Evidence) :
    review check_c261f9d6802e_30 e = .missing ↔ gap check_c261f9d6802e_30 e :=
  gap_iff check_c261f9d6802e_30 e
example : tests check_c261f9d6802e_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
