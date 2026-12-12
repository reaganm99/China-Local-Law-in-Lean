import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第四条（节选）　市、县（区）人民政府应当将政府投资建设的中小学校、幼儿园建设资金纳入本级财政预算，
纳入或列入事项
-/
def check_2e9d104412a2_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "政府投资建设的中小学校、幼儿园建设资金"⟩
theorem rule_2e9d104412a2_4 (e : Evidence) :
    review check_2e9d104412a2_4 e = .missing ↔ gap check_2e9d104412a2_4 e :=
  gap_iff check_2e9d104412a2_4 e
example : tests check_2e9d104412a2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十七条（节选）　中小学校幼儿园应当建立陪餐制度，
建立或设立事项
-/
def check_1074fba9df06_17 : Rule := ⟨.establish, "中小学校幼儿园", "陪餐制度"⟩
theorem rule_1074fba9df06_17 (e : Evidence) :
    review check_1074fba9df06_17 e = .missing ↔ gap check_1074fba9df06_17 e :=
  gap_iff check_1074fba9df06_17 e
example : tests check_1074fba9df06_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十条（节选）　市、县（区）人民政府人力资源管理部门应当建立就业服务体系和应急保障体系，
建立或设立事项
-/
def check_d031c4f9c2b2_10 : Rule := ⟨.establish, "市、县（区）人民政府人力资源管理部门", "就业服务体系和应急保障体系"⟩
theorem rule_d031c4f9c2b2_10 (e : Evidence) :
    review check_d031c4f9c2b2_10 e = .missing ↔ gap check_d031c4f9c2b2_10 e :=
  gap_iff check_d031c4f9c2b2_10 e
example : tests check_d031c4f9c2b2_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四条（节选）　市、县、区人民政府应当把城市供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_065526bfbc6a_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县、区人民政府", "城市供水事业"⟩
theorem rule_065526bfbc6a_4 (e : Evidence) :
    review check_065526bfbc6a_4 e = .missing ↔ gap check_065526bfbc6a_4 e :=
  gap_iff check_065526bfbc6a_4 e
example : tests check_065526bfbc6a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第六条（节选）　市、县、区人民政府应当建立城市供水安全保障体系和城市供水应急机制，
建立或设立事项
-/
def check_065526bfbc6a_6 : Rule := ⟨.establish, "市、县、区人民政府", "城市供水安全保障体系和城市供水应急机制"⟩
theorem rule_065526bfbc6a_6 (e : Evidence) :
    review check_065526bfbc6a_6 e = .missing ↔ gap check_065526bfbc6a_6 e :=
  gap_iff check_065526bfbc6a_6 e
example : tests check_065526bfbc6a_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十九条（节选）　市、县人民政府应当建立城市公共汽车客运成本规制及补贴补偿机制。
建立或设立事项
-/
def check_a33f5a33cc2b_19 : Rule := ⟨.establish, "市、县人民政府", "城市公共汽车客运成本规制及补贴补偿机制"⟩
theorem rule_a33f5a33cc2b_19 (e : Evidence) :
    review check_a33f5a33cc2b_19 e = .missing ↔ gap check_a33f5a33cc2b_19 e :=
  gap_iff check_a33f5a33cc2b_19 e
example : tests check_a33f5a33cc2b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十一条（节选）　市、县（区）人民政府应当将市容环境卫生工作纳入数字化城市管理系统，
纳入或列入事项
-/
def check_6e0584873b33_41 : Rule := ⟨.includeIn "数字化城市管理系统", "市、县（区）人民政府", "市容环境卫生工作"⟩
theorem rule_6e0584873b33_41 (e : Evidence) :
    review check_6e0584873b33_41 e = .missing ↔ gap check_6e0584873b33_41 e :=
  gap_iff check_6e0584873b33_41 e
example : tests check_6e0584873b33_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十三条（节选）　城市管理综合执法部门应当建立市容环境卫生诚信评价制度，
建立或设立事项
-/
def check_6e0584873b33_43 : Rule := ⟨.establish, "城市管理综合执法部门", "市容环境卫生诚信评价制度"⟩
theorem rule_6e0584873b33_43 (e : Evidence) :
    review check_6e0584873b33_43 e = .missing ↔ gap check_6e0584873b33_43 e :=
  gap_iff check_6e0584873b33_43 e
example : tests check_6e0584873b33_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十八条（节选）　新建、改建、扩建工程建设项目应当将附属绿化工程费用纳入投资预算。
纳入或列入事项
-/
def check_7b62e7946981_18 : Rule := ⟨.includeIn "投资预算", "新建、改建、扩建工程建设项目", "附属绿化工程费用"⟩
theorem rule_7b62e7946981_18 (e : Evidence) :
    review check_7b62e7946981_18 e = .missing ↔ gap check_7b62e7946981_18 e :=
  gap_iff check_7b62e7946981_18 e
example : tests check_7b62e7946981_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十二条（节选）　市、县（区）人民政府及其农业农村、林业等部门应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_814908832c88_32 : Rule := ⟨.formulate, "市、县（区）人民政府及其农业农村、林业等部门", "农药、化肥减量计划和措施"⟩
theorem rule_814908832c88_32 (e : Evidence) :
    review check_814908832c88_32 e = .missing ↔ gap check_814908832c88_32 e :=
  gap_iff check_814908832c88_32 e
example : tests check_814908832c88_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十三条（节选）　市、县（区）人民政府应当制定鼓励政策，
制定文件
-/
def check_814908832c88_33 : Rule := ⟨.formulate, "市、县（区）人民政府", "鼓励政策"⟩
theorem rule_814908832c88_33 (e : Evidence) :
    review check_814908832c88_33 e = .missing ↔ gap check_814908832c88_33 e :=
  gap_iff check_814908832c88_33 e
example : tests check_814908832c88_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第四条（节选）　市、相关县（区）人民政府应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5feb71f4ca71_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、相关县（区）人民政府", "山体保护工作"⟩
theorem rule_5feb71f4ca71_4 (e : Evidence) :
    review check_5feb71f4ca71_4 e = .missing ↔ gap check_5feb71f4ca71_4 e :=
  gap_iff check_5feb71f4ca71_4 e
example : tests check_5feb71f4ca71_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第八条（节选）　市政设施的规划、建设、养护、维修等管理活动应当建立健全信息公开和公众参与制度，
建立与健全事项
-/
def check_6bfc63f50cca_8 : Rule := ⟨.both, "市政设施的规划、建设、养护、维修等管理活动", "信息公开和公众参与制度"⟩
theorem rule_6bfc63f50cca_8 (e : Evidence) :
    review check_6bfc63f50cca_8 e = .missing ↔ gap check_6bfc63f50cca_8 e :=
  gap_iff check_6bfc63f50cca_8 e
example : tests check_6bfc63f50cca_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第七条（节选）　市、县（区）人民政府燃气主管部门应当建立投诉和举报制度，
建立或设立事项
-/
def check_7a125f218c58_7 : Rule := ⟨.establish, "市、县（区）人民政府燃气主管部门", "投诉和举报制度"⟩
theorem rule_7a125f218c58_7 (e : Evidence) :
    review check_7a125f218c58_7 e = .missing ↔ gap check_7a125f218c58_7 e :=
  gap_iff check_7a125f218c58_7 e
example : tests check_7a125f218c58_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
