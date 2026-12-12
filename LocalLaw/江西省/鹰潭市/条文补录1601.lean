import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第六条（节选）　市、区（市）人民政府（管委会）应当将信江饮用水水源保护工作纳入目标管理考核，
纳入或列入事项
-/
def check_b61346a612a5_6 : Rule := ⟨.includeIn "目标管理考核", "市、区（市）人民政府（管委会）", "信江饮用水水源保护工作"⟩
theorem rule_b61346a612a5_6 (e : Evidence) :
    review check_b61346a612a5_6 e = .missing ↔ gap check_b61346a612a5_6 e :=
  gap_iff check_b61346a612a5_6 e
example : tests check_b61346a612a5_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第七条（节选）　市、区（市）人民政府（管委会）应当建立信江饮用水水源保护补偿机制，
建立或设立事项
-/
def check_b61346a612a5_7 : Rule := ⟨.establish, "市、区（市）人民政府（管委会）", "信江饮用水水源保护补偿机制"⟩
theorem rule_b61346a612a5_7 (e : Evidence) :
    review check_b61346a612a5_7 e = .missing ↔ gap check_b61346a612a5_7 e :=
  gap_iff check_b61346a612a5_7 e
example : tests check_b61346a612a5_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十三条（节选）　国家机关、企业事业单位、社会团体和其他组织应当将文明行为规范纳入职业规范要求和人员任职培训、岗位培训内容。
纳入或列入事项
-/
def check_5847a1d72e0f_23 : Rule := ⟨.includeIn "职业规范要求和人员任职培训、岗位培训内容", "国家机关、企业事业单位、社会团体和其他组织", "文明行为规范"⟩
theorem rule_5847a1d72e0f_23 (e : Evidence) :
    review check_5847a1d72e0f_23 e = .missing ↔ gap check_5847a1d72e0f_23 e :=
  gap_iff check_5847a1d72e0f_23 e
example : tests check_5847a1d72e0f_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第四条（节选）　市、区（市）人民政府是海绵城市规划建设管理的责任主体，应当将海绵城市规划建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d0f5bd8db979_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府是海绵城市规划建设管理的责任主体，", "海绵城市规划建设管理工作"⟩
theorem rule_d0f5bd8db979_4 (e : Evidence) :
    review check_d0f5bd8db979_4 e = .missing ↔ gap check_d0f5bd8db979_4 e :=
  gap_iff check_d0f5bd8db979_4 e
example : tests check_d0f5bd8db979_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十五条（节选）　市、区（市）人民政府及其有关部门应当将海绵城市数据纳入数字城市管理信息平台，
纳入或列入事项
-/
def check_d0f5bd8db979_15 : Rule := ⟨.includeIn "数字城市管理信息平台", "市、区（市）人民政府及其有关部门", "海绵城市数据"⟩
theorem rule_d0f5bd8db979_15 (e : Evidence) :
    review check_d0f5bd8db979_15 e = .missing ↔ gap check_d0f5bd8db979_15 e :=
  gap_iff check_d0f5bd8db979_15 e
example : tests check_d0f5bd8db979_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
