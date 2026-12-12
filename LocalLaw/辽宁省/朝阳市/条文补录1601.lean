import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第八条（节选）　市、县、乡（镇）人民政府应当将乡村清洁工作所需经费列入同级财政预算，
纳入或列入事项
-/
def check_2d3b9e49639d_8 : Rule := ⟨.includeIn "同级财政预算", "市、县、乡（镇）人民政府", "乡村清洁工作所需经费"⟩
theorem rule_2d3b9e49639d_8 (e : Evidence) :
    review check_2d3b9e49639d_8 e = .missing ↔ gap check_2d3b9e49639d_8 e :=
  gap_iff check_2d3b9e49639d_8 e
example : tests check_2d3b9e49639d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十二条（节选）　市、县（市）区人民政府应当建立历史文化名城保护名录。
建立或设立事项
-/
def check_5a7a2972cd09_12 : Rule := ⟨.establish, "市、县（市）区人民政府", "历史文化名城保护名录"⟩
theorem rule_5a7a2972cd09_12 (e : Evidence) :
    review check_5a7a2972cd09_12 e = .missing ↔ gap check_5a7a2972cd09_12 e :=
  gap_iff check_5a7a2972cd09_12 e
example : tests check_5a7a2972cd09_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三条（节选）　市、县（市）区人民政府应当将城市供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_61d3247671f5_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "城市供热事业"⟩
theorem rule_61d3247671f5_3 (e : Evidence) :
    review check_61d3247671f5_3 e = .missing ↔ gap check_61d3247671f5_3 e :=
  gap_iff check_61d3247671f5_3 e
example : tests check_61d3247671f5_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第五条（节选）　市、县（市）区人民政府应当制定推进清洁供热实施方案，
制定文件
-/
def check_61d3247671f5_5 : Rule := ⟨.formulate, "市、县（市）区人民政府", "推进清洁供热实施方案"⟩
theorem rule_61d3247671f5_5 (e : Evidence) :
    review check_61d3247671f5_5 e = .missing ↔ gap check_61d3247671f5_5 e :=
  gap_iff check_61d3247671f5_5 e
example : tests check_61d3247671f5_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十五条（节选）　供热单位应当建立热用户室温检测记录，
建立或设立事项
-/
def check_61d3247671f5_25 : Rule := ⟨.establish, "供热单位", "热用户室温检测记录"⟩
theorem rule_61d3247671f5_25 (e : Evidence) :
    review check_61d3247671f5_25 e = .missing ↔ gap check_61d3247671f5_25 e :=
  gap_iff check_61d3247671f5_25 e
example : tests check_61d3247671f5_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第三条（节选）　市、县人民政府应当把城市绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b64c880e607e_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县人民政府", "城市绿化建设"⟩
theorem rule_b64c880e607e_3 (e : Evidence) :
    review check_b64c880e607e_3 e = .missing ↔ gap check_b64c880e607e_3 e :=
  gap_iff check_b64c880e607e_3 e
example : tests check_b64c880e607e_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第八条（节选）　窗口单位和服务行业应当制定文明服务标准，
制定文件
-/
def check_7584c1216666_8 : Rule := ⟨.formulate, "窗口单位和服务行业", "文明服务标准"⟩
theorem rule_7584c1216666_8 (e : Evidence) :
    review check_7584c1216666_8 e = .missing ↔ gap check_7584c1216666_8 e :=
  gap_iff check_7584c1216666_8 e
example : tests check_7584c1216666_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十一条（节选）　市、县（市）区人民政府应当建立文明行为促进工作考核评价制度，
建立或设立事项
-/
def check_7584c1216666_21 : Rule := ⟨.establish, "市、县（市）区人民政府", "文明行为促进工作考核评价制度"⟩
theorem rule_7584c1216666_21 (e : Evidence) :
    review check_7584c1216666_21 e = .missing ↔ gap check_7584c1216666_21 e :=
  gap_iff check_7584c1216666_21 e
example : tests check_7584c1216666_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第六条（节选）　市、县（市）区人民政府应当把生活垃圾源头减量和分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_56f412c2b1ac_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "生活垃圾源头减量和分类管理工作"⟩
theorem rule_56f412c2b1ac_6 (e : Evidence) :
    review check_56f412c2b1ac_6 e = .missing ↔ gap check_56f412c2b1ac_6 e :=
  gap_iff check_56f412c2b1ac_6 e
example : tests check_56f412c2b1ac_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立健全生活垃圾分类综合考核制度，
建立与健全事项
-/
def check_56f412c2b1ac_28 : Rule := ⟨.both, "市、县（市）区人民政府", "生活垃圾分类综合考核制度"⟩
theorem rule_56f412c2b1ac_28 (e : Evidence) :
    review check_56f412c2b1ac_28 e = .missing ↔ gap check_56f412c2b1ac_28 e :=
  gap_iff check_56f412c2b1ac_28 e
example : tests check_56f412c2b1ac_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第四条（节选）　矿山所在地的乡镇人民政府、街道办事处应当建立巡查制度，
建立或设立事项
-/
def check_727bdd820ceb_4 : Rule := ⟨.establish, "矿山所在地的乡镇人民政府、街道办事处", "巡查制度"⟩
theorem rule_727bdd820ceb_4 (e : Evidence) :
    review check_727bdd820ceb_4 e = .missing ↔ gap check_727bdd820ceb_4 e :=
  gap_iff check_727bdd820ceb_4 e
example : tests check_727bdd820ceb_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十一条（节选）　市、县人民政府应当将矿山生态修复工作纳入对其有关部门和下一级人民政府年度目标考核的重要内容。
纳入或列入事项
-/
def check_727bdd820ceb_21 : Rule := ⟨.includeIn "对其有关部门和下一级人民政府年度目标考核的重要内容", "市、县人民政府", "矿山生态修复工作"⟩
theorem rule_727bdd820ceb_21 (e : Evidence) :
    review check_727bdd820ceb_21 e = .missing ↔ gap check_727bdd820ceb_21 e :=
  gap_iff check_727bdd820ceb_21 e
example : tests check_727bdd820ceb_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十四条（节选）　市、县人民政府自然资源主管部门应当建立矿山生态修复信息共享平台，
建立或设立事项
-/
def check_727bdd820ceb_24 : Rule := ⟨.establish, "市、县人民政府自然资源主管部门", "矿山生态修复信息共享平台"⟩
theorem rule_727bdd820ceb_24 (e : Evidence) :
    review check_727bdd820ceb_24 e = .missing ↔ gap check_727bdd820ceb_24 e :=
  gap_iff check_727bdd820ceb_24 e
example : tests check_727bdd820ceb_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第五条（节选）　市、县（市）区人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a432044acb04_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "社会信用体系建设"⟩
theorem rule_a432044acb04_5 (e : Evidence) :
    review check_a432044acb04_5 e = .missing ↔ gap check_a432044acb04_5 e :=
  gap_iff check_a432044acb04_5 e
example : tests check_a432044acb04_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
