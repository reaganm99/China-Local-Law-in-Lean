import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第十九条（节选）　热源单位、供热单位应当建立安全生产责任制，
建立或设立事项
-/
def check_16409ff17925_19 : Rule := ⟨.establish, "热源单位、供热单位", "安全生产责任制"⟩
theorem rule_16409ff17925_19 (e : Evidence) :
    review check_16409ff17925_19 e = .missing ↔ gap check_16409ff17925_19 e :=
  gap_iff check_16409ff17925_19 e
example : tests check_16409ff17925_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第十四条（节选）　行政村应当编制村域规划，
编制文件
-/
def check_2022ca70e534_14 : Rule := ⟨.compile, "行政村", "村域规划"⟩
theorem rule_2022ca70e534_14 (e : Evidence) :
    review check_2022ca70e534_14 e = .missing ↔ gap check_2022ca70e534_14 e :=
  gap_iff check_2022ca70e534_14 e
example : tests check_2022ca70e534_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十六条（节选）　新建、改建、扩建的大型民用建筑等重大建设项目，建设单位应当编制交通影响评价报告，
编制文件
-/
def check_2022ca70e534_26 : Rule := ⟨.compile, "新建、改建、扩建的大型民用建筑等重大建设项目，建设单位", "交通影响评价报告"⟩
theorem rule_2022ca70e534_26 (e : Evidence) :
    review check_2022ca70e534_26 e = .missing ↔ gap check_2022ca70e534_26 e :=
  gap_iff check_2022ca70e534_26 e
example : tests check_2022ca70e534_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四十条（节选）　城乡规划委员会应当制定工作规则。
制定文件
-/
def check_2022ca70e534_40 : Rule := ⟨.formulate, "城乡规划委员会", "工作规则"⟩
theorem rule_2022ca70e534_40 (e : Evidence) :
    review check_2022ca70e534_40 e = .missing ↔ gap check_2022ca70e534_40 e :=
  gap_iff check_2022ca70e534_40 e
example : tests check_2022ca70e534_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第十一条（节选）　各级人民政府及有关部门应当建立健全重大决策社会稳定风险评估机制，
建立与健全事项
-/
def check_8818c79ee13a_11 : Rule := ⟨.both, "各级人民政府及有关部门", "重大决策社会稳定风险评估机制"⟩
theorem rule_8818c79ee13a_11 (e : Evidence) :
    review check_8818c79ee13a_11 e = .missing ↔ gap check_8818c79ee13a_11 e :=
  gap_iff check_8818c79ee13a_11 e
example : tests check_8818c79ee13a_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十条（节选）　人民检察院应当建立健全检调对接机制，
建立与健全事项
-/
def check_8818c79ee13a_20 : Rule := ⟨.both, "人民检察院", "检调对接机制"⟩
theorem rule_8818c79ee13a_20 (e : Evidence) :
    review check_8818c79ee13a_20 e = .missing ↔ gap check_8818c79ee13a_20 e :=
  gap_iff check_8818c79ee13a_20 e
example : tests check_8818c79ee13a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十七条（节选）　市、县（区）人民政府应当建立文明行为记录制度，
建立或设立事项
-/
def check_4000e221409e_27 : Rule := ⟨.establish, "市、县（区）人民政府", "文明行为记录制度"⟩
theorem rule_4000e221409e_27 (e : Evidence) :
    review check_4000e221409e_27 e = .missing ↔ gap check_4000e221409e_27 e :=
  gap_iff check_4000e221409e_27 e
example : tests check_4000e221409e_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十二条（节选）　学校应当将文明行为规范纳入学校法治和德育范围，
纳入或列入事项
-/
def check_4000e221409e_32 : Rule := ⟨.includeIn "学校法治和德育范围", "学校", "文明行为规范"⟩
theorem rule_4000e221409e_32 (e : Evidence) :
    review check_4000e221409e_32 e = .missing ↔ gap check_4000e221409e_32 e :=
  gap_iff check_4000e221409e_32 e
example : tests check_4000e221409e_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十八条（节选）　管委会应当建立企业环境信用评价和生态环境违法信息公示制度，
建立或设立事项
-/
def check_8682d7e20e7c_18 : Rule := ⟨.establish, "管委会", "企业环境信用评价和生态环境违法信息公示制度"⟩
theorem rule_8682d7e20e7c_18 (e : Evidence) :
    review check_8682d7e20e7c_18 e = .missing ↔ gap check_8682d7e20e7c_18 e :=
  gap_iff check_8682d7e20e7c_18 e
example : tests check_8682d7e20e7c_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第三十三条（节选）　管委会应当建立生态环境保护监测系统，
建立或设立事项
-/
def check_8682d7e20e7c_33 : Rule := ⟨.establish, "管委会", "生态环境保护监测系统"⟩
theorem rule_8682d7e20e7c_33 (e : Evidence) :
    review check_8682d7e20e7c_33 e = .missing ↔ gap check_8682d7e20e7c_33 e :=
  gap_iff check_8682d7e20e7c_33 e
example : tests check_8682d7e20e7c_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
