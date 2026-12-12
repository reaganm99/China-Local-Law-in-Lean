import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十三条（节选）　废旧地膜回收利用企业、回收网点应当建立回收台账，
建立或设立事项
-/
def check_011a6b502191_13 : Rule := ⟨.establish, "废旧地膜回收利用企业、回收网点", "回收台账"⟩
theorem rule_011a6b502191_13 (e : Evidence) :
    review check_011a6b502191_13 e = .missing ↔ gap check_011a6b502191_13 e :=
  gap_iff check_011a6b502191_13 e
example : tests check_011a6b502191_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第十五条（节选）　市、旗县级人民政府应当将地膜污染防治纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_011a6b502191_15 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县级人民政府", "地膜污染防治"⟩
theorem rule_011a6b502191_15 (e : Evidence) :
    review check_011a6b502191_15 e = .missing ↔ gap check_011a6b502191_15 e :=
  gap_iff check_011a6b502191_15 e
example : tests check_011a6b502191_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十一条（节选）　市、旗县人民政府相关部门应当建立日常巡查制度，
建立或设立事项
-/
def check_4e29d5ce8ad7_41 : Rule := ⟨.establish, "市、旗县人民政府相关部门", "日常巡查制度"⟩
theorem rule_4e29d5ce8ad7_41 (e : Evidence) :
    review check_4e29d5ce8ad7_41 e = .missing ↔ gap check_4e29d5ce8ad7_41 e :=
  gap_iff check_4e29d5ce8ad7_41 e
example : tests check_4e29d5ce8ad7_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十三条（节选）　市、旗县级人民政府城市园林绿化主管部门应当建立健全城市园林绿化信息数据库及信息管理系统。
建立与健全事项
-/
def check_3b4c1bf9b062_33 : Rule := ⟨.both, "市、旗县级人民政府城市园林绿化主管部门", "城市园林绿化信息数据库及信息管理系统"⟩
theorem rule_3b4c1bf9b062_33 (e : Evidence) :
    review check_3b4c1bf9b062_33 e = .missing ↔ gap check_3b4c1bf9b062_33 e :=
  gap_iff check_3b4c1bf9b062_33 e
example : tests check_3b4c1bf9b062_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十五条（节选）　市、旗县级人民政府城市园林绿化主管部门应当建立日常巡查机制，
建立或设立事项
-/
def check_3b4c1bf9b062_35 : Rule := ⟨.establish, "市、旗县级人民政府城市园林绿化主管部门", "日常巡查机制"⟩
theorem rule_3b4c1bf9b062_35 (e : Evidence) :
    review check_3b4c1bf9b062_35 e = .missing ↔ gap check_3b4c1bf9b062_35 e :=
  gap_iff check_3b4c1bf9b062_35 e
example : tests check_3b4c1bf9b062_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第六条（节选）　教育行政部门应当将生活垃圾分类相关知识纳入中小学、幼儿园和其他教育机构的教育内容，
纳入或列入事项
-/
def check_233a3a071395_6 : Rule := ⟨.includeIn "中小学、幼儿园和其他教育机构的教育内容", "教育行政部门", "生活垃圾分类相关知识"⟩
theorem rule_233a3a071395_6 (e : Evidence) :
    review check_233a3a071395_6 e = .missing ↔ gap check_233a3a071395_6 e :=
  gap_iff check_233a3a071395_6 e
example : tests check_233a3a071395_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十六条（节选）　市、旗县级人民政府生活垃圾主管部门应当建立和完善生活垃圾分类监督检查制度，
建立与健全事项
-/
def check_233a3a071395_26 : Rule := ⟨.both, "市、旗县级人民政府生活垃圾主管部门", "生活垃圾分类监督检查制度"⟩
theorem rule_233a3a071395_26 (e : Evidence) :
    review check_233a3a071395_26 e = .missing ↔ gap check_233a3a071395_26 e :=
  gap_iff check_233a3a071395_26 e
example : tests check_233a3a071395_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第二十七条（节选）　市、旗县级人民政府生活垃圾主管部门应当建立全链条信用记录制度，
建立或设立事项
-/
def check_233a3a071395_27 : Rule := ⟨.establish, "市、旗县级人民政府生活垃圾主管部门", "全链条信用记录制度"⟩
theorem rule_233a3a071395_27 (e : Evidence) :
    review check_233a3a071395_27 e = .missing ↔ gap check_233a3a071395_27 e :=
  gap_iff check_233a3a071395_27 e
example : tests check_233a3a071395_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第五条（节选）　市、旗县级人民政府应当将物业管理纳入城市管理工作体系和综合目标责任制考核体系，
纳入或列入事项
-/
def check_2220f4bfd8f0_5 : Rule := ⟨.includeIn "城市管理工作体系和综合目标责任制考核体系", "市、旗县级人民政府", "物业管理"⟩
theorem rule_2220f4bfd8f0_5 (e : Evidence) :
    review check_2220f4bfd8f0_5 e = .missing ↔ gap check_2220f4bfd8f0_5 e :=
  gap_iff check_2220f4bfd8f0_5 e
example : tests check_2220f4bfd8f0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第四条（节选）　市、旗县级人民政府应当建立政府主导、部门监管、单位施治、公众参与、综合治理的工作机制。
建立或设立事项
-/
def check_0caaa235db99_4 : Rule := ⟨.establish, "市、旗县级人民政府", "政府主导、部门监管、单位施治、公众参与、综合治理的工作机制"⟩
theorem rule_0caaa235db99_4 (e : Evidence) :
    review check_0caaa235db99_4 e = .missing ↔ gap check_0caaa235db99_4 e :=
  gap_iff check_0caaa235db99_4 e
example : tests check_0caaa235db99_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第七条（节选）　见义勇为基金会应当建立见义勇为人员信息档案，
建立或设立事项
-/
def check_9905b1f4c055_7 : Rule := ⟨.establish, "见义勇为基金会", "见义勇为人员信息档案"⟩
theorem rule_9905b1f4c055_7 (e : Evidence) :
    review check_9905b1f4c055_7 e = .missing ↔ gap check_9905b1f4c055_7 e :=
  gap_iff check_9905b1f4c055_7 e
example : tests check_9905b1f4c055_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
