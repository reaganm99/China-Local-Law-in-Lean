import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第三条（节选）　市、县（市、区）人民政府应当将传统村落保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d9d0476b263e_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "传统村落保护"⟩
theorem rule_d9d0476b263e_3 (e : Evidence) :
    review check_d9d0476b263e_3 e = .missing ↔ gap check_d9d0476b263e_3 e :=
  gap_iff check_d9d0476b263e_3 e
example : tests check_d9d0476b263e_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第十九条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立传统建筑工匠和传承人名录，
建立或设立事项
-/
def check_d9d0476b263e_19 : Rule := ⟨.establish, "市、县（市、区）人民政府住房和城乡建设主管部门", "传统建筑工匠和传承人名录"⟩
theorem rule_d9d0476b263e_19 (e : Evidence) :
    review check_d9d0476b263e_19 e = .missing ↔ gap check_d9d0476b263e_19 e :=
  gap_iff check_d9d0476b263e_19 e
example : tests check_d9d0476b263e_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第二条（节选）　市、县（市、区）人民政府应当将快递业发展纳入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_9aa399e23cf7_2 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "快递业发展"⟩
theorem rule_9aa399e23cf7_2 (e : Evidence) :
    review check_9aa399e23cf7_2 e = .missing ↔ gap check_9aa399e23cf7_2 e :=
  gap_iff check_9aa399e23cf7_2 e
example : tests check_9aa399e23cf7_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第七条（节选）　市、县（市、区）人民政府应当将城市公园规划、建设和管理纳入国民经济和社会发展规划、计划。
纳入或列入事项
-/
def check_946653ca0774_7 : Rule := ⟨.includeIn "国民经济和社会发展规划、计划", "市、县（市、区）人民政府", "城市公园规划、建设和管理"⟩
theorem rule_946653ca0774_7 (e : Evidence) :
    review check_946653ca0774_7 e = .missing ↔ gap check_946653ca0774_7 e :=
  gap_iff check_946653ca0774_7 e
example : tests check_946653ca0774_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4aadcdb051c4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_4aadcdb051c4_4 (e : Evidence) :
    review check_4aadcdb051c4_4 e = .missing ↔ gap check_4aadcdb051c4_4 e :=
  gap_iff check_4aadcdb051c4_4 e
example : tests check_4aadcdb051c4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第二条（节选）　县（市、区）人民政府、乡镇人民政府、街道办事处应当建立矛盾纠纷日常排查制度，
建立或设立事项
-/
def check_a5249065f86b_2 : Rule := ⟨.establish, "县（市、区）人民政府、乡镇人民政府、街道办事处", "矛盾纠纷日常排查制度"⟩
theorem rule_a5249065f86b_2 (e : Evidence) :
    review check_a5249065f86b_2 e = .missing ↔ gap check_a5249065f86b_2 e :=
  gap_iff check_a5249065f86b_2 e
example : tests check_a5249065f86b_2 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第四条（节选）　市、县（市、区）人民政府、乡镇人民政府、街道办事处应当建立一站式社会矛盾纠纷调处中心，
建立或设立事项
-/
def check_a5249065f86b_4 : Rule := ⟨.establish, "市、县（市、区）人民政府、乡镇人民政府、街道办事处", "一站式社会矛盾纠纷调处中心"⟩
theorem rule_a5249065f86b_4 (e : Evidence) :
    review check_a5249065f86b_4 e = .missing ↔ gap check_a5249065f86b_4 e :=
  gap_iff check_a5249065f86b_4 e
example : tests check_a5249065f86b_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第二十条（节选）　市、县（市、区）应当建立健全道德模范、身边好人、优秀志愿者、见义勇为等先进典型的表彰机制。
建立与健全事项
-/
def check_14cdf8b422bc_20 : Rule := ⟨.both, "市、县（市、区）", "道德模范、身边好人、优秀志愿者、见义勇为等先进典型的表彰机制"⟩
theorem rule_14cdf8b422bc_20 (e : Evidence) :
    review check_14cdf8b422bc_20 e = .missing ↔ gap check_14cdf8b422bc_20 e :=
  gap_iff check_14cdf8b422bc_20 e
example : tests check_14cdf8b422bc_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第二十条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_30470bf9a6cb_20 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_30470bf9a6cb_20 (e : Evidence) :
    review check_30470bf9a6cb_20 e = .missing ↔ gap check_30470bf9a6cb_20 e :=
  gap_iff check_30470bf9a6cb_20 e
example : tests check_30470bf9a6cb_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第六条（节选）　农村村庄一般应当编制村庄规划。
编制文件
-/
def check_b4ed4de3f226_6 : Rule := ⟨.compile, "农村村庄一般", "村庄规划"⟩
theorem rule_b4ed4de3f226_6 (e : Evidence) :
    review check_b4ed4de3f226_6 e = .missing ↔ gap check_b4ed4de3f226_6 e :=
  gap_iff check_b4ed4de3f226_6 e
example : tests check_b4ed4de3f226_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十八条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当建立农村建筑工匠名录，
建立或设立事项
-/
def check_b4ed4de3f226_18 : Rule := ⟨.establish, "县（市、区）人民政府住房和城乡建设主管部门", "农村建筑工匠名录"⟩
theorem rule_b4ed4de3f226_18 (e : Evidence) :
    review check_b4ed4de3f226_18 e = .missing ↔ gap check_b4ed4de3f226_18 e :=
  gap_iff check_b4ed4de3f226_18 e
example : tests check_b4ed4de3f226_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立民政、公安、卫生健康、人力资源和社会保障等部门之间人口死亡信息共享机制。
建立或设立事项
-/
def check_433680f31ddc_3 : Rule := ⟨.establish, "市、县（市、区）人民政府", "民政、公安、卫生健康、人力资源和社会保障等部门之间人口死亡信息共享机制"⟩
theorem rule_433680f31ddc_3 (e : Evidence) :
    review check_433680f31ddc_3 e = .missing ↔ gap check_433680f31ddc_3 e :=
  gap_iff check_433680f31ddc_3 e
example : tests check_433680f31ddc_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立节地生态安葬奖励机制，
建立或设立事项
-/
def check_433680f31ddc_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "节地生态安葬奖励机制"⟩
theorem rule_433680f31ddc_7 (e : Evidence) :
    review check_433680f31ddc_7 e = .missing ↔ gap check_433680f31ddc_7 e :=
  gap_iff check_433680f31ddc_7 e
example : tests check_433680f31ddc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十四条（节选）　市、县（市、区）人民政府医疗保障主管部门应当将符合条件的医疗机构纳入基本医疗保险定点医疗机构范围，
纳入或列入事项
-/
def check_64dc73caf45f_14 : Rule := ⟨.includeIn "基本医疗保险定点医疗机构范围", "市、县（市、区）人民政府医疗保障主管部门", "符合条件的医疗机构"⟩
theorem rule_64dc73caf45f_14 (e : Evidence) :
    review check_64dc73caf45f_14 e = .missing ↔ gap check_64dc73caf45f_14 e :=
  gap_iff check_64dc73caf45f_14 e
example : tests check_64dc73caf45f_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第四条（节选）　市、县（市、区）人民政府文物行政部门应当建立非国有不可移动革命文物的所有人、使用人联络制度，
建立或设立事项
-/
def check_632cbe3493c1_4 : Rule := ⟨.establish, "市、县（市、区）人民政府文物行政部门", "非国有不可移动革命文物的所有人、使用人联络制度"⟩
theorem rule_632cbe3493c1_4 (e : Evidence) :
    review check_632cbe3493c1_4 e = .missing ↔ gap check_632cbe3493c1_4 e :=
  gap_iff check_632cbe3493c1_4 e
example : tests check_632cbe3493c1_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第六条（节选）　市、县（市、区）文物行政部门应当建立革命文物安全风险等级评估等管理制度，
建立或设立事项
-/
def check_632cbe3493c1_6 : Rule := ⟨.establish, "市、县（市、区）文物行政部门", "革命文物安全风险等级评估等管理制度"⟩
theorem rule_632cbe3493c1_6 (e : Evidence) :
    review check_632cbe3493c1_6 e = .missing ↔ gap check_632cbe3493c1_6 e :=
  gap_iff check_632cbe3493c1_6 e
example : tests check_632cbe3493c1_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第六条（节选）　市、规划区域内县级人民政府（管理委员会）应当建立统一的城市管理工作标准和考核体系，
建立或设立事项
-/
def check_fc8c8d485acb_6 : Rule := ⟨.establish, "市、规划区域内县级人民政府（管理委员会）", "统一的城市管理工作标准和考核体系"⟩
theorem rule_fc8c8d485acb_6 (e : Evidence) :
    review check_fc8c8d485acb_6 e = .missing ↔ gap check_fc8c8d485acb_6 e :=
  gap_iff check_fc8c8d485acb_6 e
example : tests check_fc8c8d485acb_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
