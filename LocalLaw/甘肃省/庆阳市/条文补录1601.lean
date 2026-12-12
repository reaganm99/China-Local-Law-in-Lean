import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三十三条（节选）　公安机关应当制定活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_75c11ec3df8f_33 : Rule := ⟨.formulate, "公安机关", "活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_75c11ec3df8f_33 (e : Evidence) :
    review check_75c11ec3df8f_33 e = .missing ↔ gap check_75c11ec3df8f_33 e :=
  gap_iff check_75c11ec3df8f_33 e
example : tests check_75c11ec3df8f_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四条（节选）　市、县（区）人民政府应当将物业管理纳入城乡建设与管理和现代服务业发展规划、社区建设和社区治理体系，
纳入或列入事项
-/
def check_e39cb1f0f207_4 : Rule := ⟨.includeIn "城乡建设与管理和现代服务业发展规划、社区建设和社区治理体系", "市、县（区）人民政府", "物业管理"⟩
theorem rule_e39cb1f0f207_4 (e : Evidence) :
    review check_e39cb1f0f207_4 e = .missing ↔ gap check_e39cb1f0f207_4 e :=
  gap_iff check_e39cb1f0f207_4 e
example : tests check_e39cb1f0f207_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十二条（节选）　市、县（区）人民政府应当将淤地坝工程防汛纳入地方防汛责任体系，
纳入或列入事项
-/
def check_56798317ad8d_12 : Rule := ⟨.includeIn "地方防汛责任体系", "市、县（区）人民政府", "淤地坝工程防汛"⟩
theorem rule_56798317ad8d_12 (e : Evidence) :
    review check_56798317ad8d_12 e = .missing ↔ gap check_56798317ad8d_12 e :=
  gap_iff check_56798317ad8d_12 e
example : tests check_56798317ad8d_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第十七条（节选）　在董志塬沟头、塬边开办可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_56798317ad8d_17 : Rule := ⟨.compile, "在董志塬沟头、塬边开办可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_56798317ad8d_17 (e : Evidence) :
    review check_56798317ad8d_17 e = .missing ↔ gap check_56798317ad8d_17 e :=
  gap_iff check_56798317ad8d_17 e
example : tests check_56798317ad8d_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立董志塬农耕文化遗产目录，
建立或设立事项
-/
def check_56798317ad8d_27 : Rule := ⟨.establish, "市、县（区）人民政府", "董志塬农耕文化遗产目录"⟩
theorem rule_56798317ad8d_27 (e : Evidence) :
    review check_56798317ad8d_27 e = .missing ↔ gap check_56798317ad8d_27 e :=
  gap_iff check_56798317ad8d_27 e
example : tests check_56798317ad8d_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十九条（节选）　市、县（区）人民政府应当将董志塬保护工作纳入对相关部门和下一级人民政府考核的内容，
纳入或列入事项
-/
def check_56798317ad8d_39 : Rule := ⟨.includeIn "对相关部门和下一级人民政府考核的内容", "市、县（区）人民政府", "董志塬保护工作"⟩
theorem rule_56798317ad8d_39 (e : Evidence) :
    review check_56798317ad8d_39 e = .missing ↔ gap check_56798317ad8d_39 e :=
  gap_iff check_56798317ad8d_39 e
example : tests check_56798317ad8d_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
