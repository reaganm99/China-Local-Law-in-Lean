import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立金华两头乌产业人才引育机制，
建立或设立事项
-/
def check_97f0a9cbc776_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "金华两头乌产业人才引育机制"⟩
theorem rule_97f0a9cbc776_22 (e : Evidence) :
    review check_97f0a9cbc776_22 e = .missing ↔ gap check_97f0a9cbc776_22 e :=
  gap_iff check_97f0a9cbc776_22 e
example : tests check_97f0a9cbc776_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全以研发投入强度、发明专利密度、新产品产值率等为核心的科技型中小微、高新技术、专精特新、科技领军等科技企业梯次培育机制。
建立与健全事项
-/
def check_c1dca7bc2f89_10 : Rule := ⟨.both, "市、县（市、区）人民政府", "以研发投入强度、发明专利密度、新产品产值率等为核心的科技型中小微、高新技术、专精特新、科技领军等科技企业梯次培育机制"⟩
theorem rule_c1dca7bc2f89_10 (e : Evidence) :
    review check_c1dca7bc2f89_10 e = .missing ↔ gap check_c1dca7bc2f89_10 e :=
  gap_iff check_c1dca7bc2f89_10 e
example : tests check_c1dca7bc2f89_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立统一的科技项目管理机制，
建立或设立事项
-/
def check_c1dca7bc2f89_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "统一的科技项目管理机制"⟩
theorem rule_c1dca7bc2f89_25 (e : Evidence) :
    review check_c1dca7bc2f89_25 e = .missing ↔ gap check_c1dca7bc2f89_25 e :=
  gap_iff check_c1dca7bc2f89_25 e
example : tests check_c1dca7bc2f89_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第四条（节选）　市、县（市、区）人民政府及其派出的开发区（园区）管理机构，应当将农村生活垃圾分类工作纳入国民经济与社会发展规划，
纳入或列入事项
-/
def check_d597e9f794cd_4 : Rule := ⟨.includeIn "国民经济与社会发展规划", "市、县（市、区）人民政府及其派出的开发区（园区）管理机构，", "农村生活垃圾分类工作"⟩
theorem rule_d597e9f794cd_4 (e : Evidence) :
    review check_d597e9f794cd_4 e = .missing ↔ gap check_d597e9f794cd_4 e :=
  gap_iff check_d597e9f794cd_4 e
example : tests check_d597e9f794cd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第八条（节选）　教育行政主管部门应当将生活垃圾分类知识纳入学校（幼儿园）教育内容，
纳入或列入事项
-/
def check_d597e9f794cd_8 : Rule := ⟨.includeIn "学校（幼儿园）教育内容", "教育行政主管部门", "生活垃圾分类知识"⟩
theorem rule_d597e9f794cd_8 (e : Evidence) :
    review check_d597e9f794cd_8 e = .missing ↔ gap check_d597e9f794cd_8 e :=
  gap_iff check_d597e9f794cd_8 e
example : tests check_d597e9f794cd_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市绿化纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_76c62f684cd1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_76c62f684cd1_4 (e : Evidence) :
    review check_76c62f684cd1_4 e = .missing ↔ gap check_76c62f684cd1_4 e :=
  gap_iff check_76c62f684cd1_4 e
example : tests check_76c62f684cd1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当设立婺剧保护传承发展专项资金，
建立或设立事项
-/
def check_cf9ac6fcf076_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "婺剧保护传承发展专项资金"⟩
theorem rule_cf9ac6fcf076_25 (e : Evidence) :
    review check_cf9ac6fcf076_25 e = .missing ↔ gap check_cf9ac6fcf076_25 e :=
  gap_iff check_cf9ac6fcf076_25 e
example : tests check_cf9ac6fcf076_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当将婺剧基础设施建设纳入公共文化设施建设规划，
纳入或列入事项
-/
def check_cf9ac6fcf076_26 : Rule := ⟨.includeIn "公共文化设施建设规划", "市、县（市、区）人民政府", "婺剧基础设施建设"⟩
theorem rule_cf9ac6fcf076_26 (e : Evidence) :
    review check_cf9ac6fcf076_26 e = .missing ↔ gap check_cf9ac6fcf076_26 e :=
  gap_iff check_cf9ac6fcf076_26 e
example : tests check_cf9ac6fcf076_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将婺剧演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_cf9ac6fcf076_27 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（市、区）人民政府", "婺剧演出"⟩
theorem rule_cf9ac6fcf076_27 (e : Evidence) :
    review check_cf9ac6fcf076_27 e = .missing ↔ gap check_cf9ac6fcf076_27 e :=
  gap_iff check_cf9ac6fcf076_27 e
example : tests check_cf9ac6fcf076_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立老年人能力评估制度，
建立或设立事项
-/
def check_1c4d12b4644d_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "老年人能力评估制度"⟩
theorem rule_1c4d12b4644d_17 (e : Evidence) :
    review check_1c4d12b4644d_17 e = .missing ↔ gap check_1c4d12b4644d_17 e :=
  gap_iff check_1c4d12b4644d_17 e
example : tests check_1c4d12b4644d_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将居家养老服务事业所需经费列入本级财政预算，
纳入或列入事项
-/
def check_1c4d12b4644d_28 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "居家养老服务事业所需经费"⟩
theorem rule_1c4d12b4644d_28 (e : Evidence) :
    review check_1c4d12b4644d_28 e = .missing ↔ gap check_1c4d12b4644d_28 e :=
  gap_iff check_1c4d12b4644d_28 e
example : tests check_1c4d12b4644d_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_801df106f9dd_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_801df106f9dd_5 (e : Evidence) :
    review check_801df106f9dd_5 e = .missing ↔ gap check_801df106f9dd_5 e :=
  gap_iff check_801df106f9dd_5 e
example : tests check_801df106f9dd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立文明行为表彰奖励和道德模范、优秀志愿者、见义勇为个人等文明行为先进人物的困难帮扶制度。
建立或设立事项
-/
def check_801df106f9dd_22 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为表彰奖励和道德模范、优秀志愿者、见义勇为个人等文明行为先进人物的困难帮扶制度"⟩
theorem rule_801df106f9dd_22 (e : Evidence) :
    review check_801df106f9dd_22 e = .missing ↔ gap check_801df106f9dd_22 e :=
  gap_iff check_801df106f9dd_22 e
example : tests check_801df106f9dd_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立和完善文明行为促进工作绩效考评制度。
建立与健全事项
-/
def check_801df106f9dd_23 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为促进工作绩效考评制度"⟩
theorem rule_801df106f9dd_23 (e : Evidence) :
    review check_801df106f9dd_23 e = .missing ↔ gap check_801df106f9dd_23 e :=
  gap_iff check_801df106f9dd_23 e
example : tests check_801df106f9dd_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十七条（节选）　教育主管部门和学校（幼儿园）应当将文明行为纳入教育、实践内容，
纳入或列入事项
-/
def check_801df106f9dd_27 : Rule := ⟨.includeIn "教育、实践内容", "教育主管部门和学校（幼儿园）", "文明行为"⟩
theorem rule_801df106f9dd_27 (e : Evidence) :
    review check_801df106f9dd_27 e = .missing ↔ gap check_801df106f9dd_27 e :=
  gap_iff check_801df106f9dd_27 e
example : tests check_801df106f9dd_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十八条（节选）　生态环境主管部门和水行政主管部门应当编制地下水环境监测规划，
编制文件
-/
def check_9e23f9250b2d_28 : Rule := ⟨.compile, "生态环境主管部门和水行政主管部门", "地下水环境监测规划"⟩
theorem rule_9e23f9250b2d_28 (e : Evidence) :
    review check_9e23f9250b2d_28 e = .missing ↔ gap check_9e23f9250b2d_28 e :=
  gap_iff check_9e23f9250b2d_28 e
example : tests check_9e23f9250b2d_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三十条（节选）　县（市、区）人民政府应当建立对饮用水水源保护区区域和江河、湖泊、水库上游地区以及有关生态保护区区域的水环境生态保护补偿机制。
建立或设立事项
-/
def check_9e23f9250b2d_30 : Rule := ⟨.establish, "县（市、区）人民政府", "对饮用水水源保护区区域和江河、湖泊、水库上游地区以及有关生态保护区区域的水环境生态保护补偿机制"⟩
theorem rule_9e23f9250b2d_30 (e : Evidence) :
    review check_9e23f9250b2d_30 e = .missing ↔ gap check_9e23f9250b2d_30 e :=
  gap_iff check_9e23f9250b2d_30 e
example : tests check_9e23f9250b2d_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第六条（节选）　市人民政府应当将市相关部门和县（市、区）人民政府的海绵城市建设工作纳入政府年度绩效考核，
纳入或列入事项
-/
def check_bc4afa78558e_6 : Rule := ⟨.includeIn "政府年度绩效考核", "市人民政府", "市相关部门和县（市、区）人民政府的海绵城市建设工作"⟩
theorem rule_bc4afa78558e_6 (e : Evidence) :
    review check_bc4afa78558e_6 e = .missing ↔ gap check_bc4afa78558e_6 e :=
  gap_iff check_bc4afa78558e_6 e
example : tests check_bc4afa78558e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第九条（节选）　新建城区应当制定海绵城市规划建设管控方案，
制定文件
-/
def check_bc4afa78558e_9 : Rule := ⟨.formulate, "新建城区", "海绵城市规划建设管控方案"⟩
theorem rule_bc4afa78558e_9 (e : Evidence) :
    review check_bc4afa78558e_9 e = .missing ↔ gap check_bc4afa78558e_9 e :=
  gap_iff check_bc4afa78558e_9 e
example : tests check_bc4afa78558e_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第七条（节选）　市、县（市、区）人民政府应当将金华火腿品牌纳入城市形象宣传内容，
纳入或列入事项
-/
def check_35b2ebe6b803_7 : Rule := ⟨.includeIn "城市形象宣传内容", "市、县（市、区）人民政府", "金华火腿品牌"⟩
theorem rule_35b2ebe6b803_7 (e : Evidence) :
    review check_35b2ebe6b803_7 e = .missing ↔ gap check_35b2ebe6b803_7 e :=
  gap_iff check_35b2ebe6b803_7 e
example : tests check_35b2ebe6b803_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业管理纳入现代服务业发展规划、基层治理体系和综合治理考核内容，
纳入或列入事项
-/
def check_9d30557dfcb1_4 : Rule := ⟨.includeIn "现代服务业发展规划、基层治理体系和综合治理考核内容", "市、县（市、区）人民政府", "物业管理"⟩
theorem rule_9d30557dfcb1_4 (e : Evidence) :
    review check_9d30557dfcb1_4 e = .missing ↔ gap check_9d30557dfcb1_4 e :=
  gap_iff check_9d30557dfcb1_4 e
example : tests check_9d30557dfcb1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第二十三条（节选）　市、轨道交通沿线县（市、区）人民政府及开发区管理机构应当建立公安、交通运输、应急管理、消防救援等部门以及轨道交通运营单位和社会力量多方参与的轨道交通公共安全协同防范体系和应急响应机制。
建立或设立事项
-/
def check_f0df844969d1_23 : Rule := ⟨.establish, "市、轨道交通沿线县（市、区）人民政府及开发区管理机构", "公安、交通运输、应急管理、消防救援等部门以及轨道交通运营单位和社会力量多方参与的轨道交通公共安全协同防范体系和应急响应机制"⟩
theorem rule_f0df844969d1_23 (e : Evidence) :
    review check_f0df844969d1_23 e = .missing ↔ gap check_f0df844969d1_23 e :=
  gap_iff check_f0df844969d1_23 e
example : tests check_f0df844969d1_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
