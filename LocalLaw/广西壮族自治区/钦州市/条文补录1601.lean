import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第四条（节选）　市、区人民政府应当将绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e36e2f459f74_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "绿化建设"⟩
theorem rule_e36e2f459f74_4 (e : Evidence) :
    review check_e36e2f459f74_4 e = .missing ↔ gap check_e36e2f459f74_4 e :=
  gap_iff check_e36e2f459f74_4 e
example : tests check_e36e2f459f74_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十七条（节选）　市人民政府应当建立健全钦州传统村落定期评估和退出机制，
建立与健全事项
-/
def check_7e4f1afb9755_27 : Rule := ⟨.both, "市人民政府", "钦州传统村落定期评估和退出机制"⟩
theorem rule_7e4f1afb9755_27 (e : Evidence) :
    review check_7e4f1afb9755_27 e = .missing ↔ gap check_7e4f1afb9755_27 e :=
  gap_iff check_7e4f1afb9755_27 e
example : tests check_7e4f1afb9755_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第三十条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的交通疏导方案，
制定文件
-/
def check_4110ab6fce75_30 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的交通疏导方案"⟩
theorem rule_4110ab6fce75_30 (e : Evidence) :
    review check_4110ab6fce75_30 e = .missing ↔ gap check_4110ab6fce75_30 e :=
  gap_iff check_4110ab6fce75_30 e
example : tests check_4110ab6fce75_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第四条（节选）　市、县（区）人民政府应当将城市市容和环境卫生事业所需经费纳入年度预算。
纳入或列入事项
-/
def check_b837ab368e97_4 : Rule := ⟨.includeIn "年度预算", "市、县（区）人民政府", "城市市容和环境卫生事业所需经费"⟩
theorem rule_b837ab368e97_4 (e : Evidence) :
    review check_b837ab368e97_4 e = .missing ↔ gap check_b837ab368e97_4 e :=
  gap_iff check_b837ab368e97_4 e
example : tests check_b837ab368e97_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第八条（节选）　市、县（区）人民政府应当将绩效管理经费列入本级预算。
纳入或列入事项
-/
def check_92d9d18e5196_8 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "绩效管理经费"⟩
theorem rule_92d9d18e5196_8 (e : Evidence) :
    review check_92d9d18e5196_8 e = .missing ↔ gap check_92d9d18e5196_8 e :=
  gap_iff check_92d9d18e5196_8 e
example : tests check_92d9d18e5196_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第十五条（节选）　绩效管理工作机构、考评单位、责任单位应当建立绩效监测工作机制，
建立或设立事项
-/
def check_92d9d18e5196_15 : Rule := ⟨.establish, "绩效管理工作机构、考评单位、责任单位", "绩效监测工作机制"⟩
theorem rule_92d9d18e5196_15 (e : Evidence) :
    review check_92d9d18e5196_15 e = .missing ↔ gap check_92d9d18e5196_15 e :=
  gap_iff check_92d9d18e5196_15 e
example : tests check_92d9d18e5196_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第五条（节选）　市人民政府应当将青年水闸东西干渠管理利用纳入本行政区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_47ceeebc13d5_5 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划", "市人民政府", "青年水闸东西干渠管理利用"⟩
theorem rule_47ceeebc13d5_5 (e : Evidence) :
    review check_47ceeebc13d5_5 e = .missing ↔ gap check_47ceeebc13d5_5 e :=
  gap_iff check_47ceeebc13d5_5 e
example : tests check_47ceeebc13d5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十四条（节选）　市、县（区）环境保护主管部门应当建立健全饮用水水源保护区常规监测和巡查制度。
建立与健全事项
-/
def check_6f5d7de4f754_24 : Rule := ⟨.both, "市、县（区）环境保护主管部门", "饮用水水源保护区常规监测和巡查制度"⟩
theorem rule_6f5d7de4f754_24 (e : Evidence) :
    review check_6f5d7de4f754_24 e = .missing ↔ gap check_6f5d7de4f754_24 e :=
  gap_iff check_6f5d7de4f754_24 e
example : tests check_6f5d7de4f754_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
