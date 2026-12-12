import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第五条（节选）　街道办事处、乡镇人民政府应当建立住宅小区物业管理联席会议制度，
建立或设立事项
-/
def check_da7643d3e17b_5 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "住宅小区物业管理联席会议制度"⟩
theorem rule_da7643d3e17b_5 (e : Evidence) :
    review check_da7643d3e17b_5 e = .missing ↔ gap check_da7643d3e17b_5 e :=
  gap_iff check_da7643d3e17b_5 e
example : tests check_da7643d3e17b_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十七条（节选）　县（市、区）人民政府应当建立健全以财政投入为主、多渠道筹措为辅的农村公路养护资金保障制度，
建立与健全事项
-/
def check_755d4a1cd18f_27 : Rule := ⟨.both, "县（市、区）人民政府", "以财政投入为主、多渠道筹措为辅的农村公路养护资金保障制度"⟩
theorem rule_755d4a1cd18f_27 (e : Evidence) :
    review check_755d4a1cd18f_27 e = .missing ↔ gap check_755d4a1cd18f_27 e :=
  gap_iff check_755d4a1cd18f_27 e
example : tests check_755d4a1cd18f_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三条（节选）　市、县（市）人民政府确定需要编制规划的村庄应当编制村庄规划，
编制文件
-/
def check_1e8de67a4b4a_3 : Rule := ⟨.compile, "市、县（市）人民政府确定需要编制规划的村庄", "村庄规划"⟩
theorem rule_1e8de67a4b4a_3 (e : Evidence) :
    review check_1e8de67a4b4a_3 e = .missing ↔ gap check_1e8de67a4b4a_3 e :=
  gap_iff check_1e8de67a4b4a_3 e
example : tests check_1e8de67a4b4a_3 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第八条（节选）　市、县（市）人民政府应当设立城乡规划委员会。
建立或设立事项
-/
def check_1e8de67a4b4a_8 : Rule := ⟨.establish, "市、县（市）人民政府", "城乡规划委员会"⟩
theorem rule_1e8de67a4b4a_8 (e : Evidence) :
    review check_1e8de67a4b4a_8 e = .missing ↔ gap check_1e8de67a4b4a_8 e :=
  gap_iff check_1e8de67a4b4a_8 e
example : tests check_1e8de67a4b4a_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十三条（节选）　城乡规划主管部门和相关执法机构，以及镇（乡）人民政府、街道办事处应当建立健全日常巡查、检查制度，
建立与健全事项
-/
def check_1e8de67a4b4a_53 : Rule := ⟨.both, "城乡规划主管部门和相关执法机构，以及镇（乡）人民政府、街道办事处", "日常巡查、检查制度"⟩
theorem rule_1e8de67a4b4a_53 (e : Evidence) :
    review check_1e8de67a4b4a_53 e = .missing ↔ gap check_1e8de67a4b4a_53 e :=
  gap_iff check_1e8de67a4b4a_53 e
example : tests check_1e8de67a4b4a_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第九条（节选）　市、县（市、区）人民政府应当将城市综合管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_43dd72750018_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市综合管理工作"⟩
theorem rule_43dd72750018_9 (e : Evidence) :
    review check_43dd72750018_9 e = .missing ↔ gap check_43dd72750018_9 e :=
  gap_iff check_43dd72750018_9 e
example : tests check_43dd72750018_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立数字化城市综合管理平台，
建立或设立事项
-/
def check_43dd72750018_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "数字化城市综合管理平台"⟩
theorem rule_43dd72750018_10 (e : Evidence) :
    review check_43dd72750018_10 e = .missing ↔ gap check_43dd72750018_10 e :=
  gap_iff check_43dd72750018_10 e
example : tests check_43dd72750018_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市绿化纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_9a0586dae762_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_9a0586dae762_4 (e : Evidence) :
    review check_9a0586dae762_4 e = .missing ↔ gap check_9a0586dae762_4 e :=
  gap_iff check_9a0586dae762_4 e
example : tests check_9a0586dae762_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将府澴河流域保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8876d6ab3c17_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "府澴河流域保护工作"⟩
theorem rule_8876d6ab3c17_4 (e : Evidence) :
    review check_8876d6ab3c17_4 e = .missing ↔ gap check_8876d6ab3c17_4 e :=
  gap_iff check_8876d6ab3c17_4 e
example : tests check_8876d6ab3c17_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十条（节选）　府澴河流域新建、扩建、改建的建设项目需要取用水的，应当制定节水措施方案，
制定文件
-/
def check_8876d6ab3c17_20 : Rule := ⟨.formulate, "府澴河流域新建、扩建、改建的建设项目需要取用水的，", "节水措施方案"⟩
theorem rule_8876d6ab3c17_20 (e : Evidence) :
    review check_8876d6ab3c17_20 e = .missing ↔ gap check_8876d6ab3c17_20 e :=
  gap_iff check_8876d6ab3c17_20 e
example : tests check_8876d6ab3c17_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十条（节选）　黑臭水体治理完成后，市、县（市、区）人民政府应当建立长效管理机制，
建立或设立事项
-/
def check_8876d6ab3c17_30 : Rule := ⟨.establish, "黑臭水体治理完成后，市、县（市、区）人民政府", "长效管理机制"⟩
theorem rule_8876d6ab3c17_30 (e : Evidence) :
    review check_8876d6ab3c17_30 e = .missing ↔ gap check_8876d6ab3c17_30 e :=
  gap_iff check_8876d6ab3c17_30 e
example : tests check_8876d6ab3c17_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f8042fac423a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_f8042fac423a_5 (e : Evidence) :
    review check_f8042fac423a_5 e = .missing ↔ gap check_f8042fac423a_5 e :=
  gap_iff check_f8042fac423a_5 e
example : tests check_f8042fac423a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第二十条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构应当建立健全文明行为促进工作机制，
建立与健全事项
-/
def check_f8042fac423a_20 : Rule := ⟨.both, "市、县（市、区）精神文明建设指导委员会及其办事机构", "文明行为促进工作机制"⟩
theorem rule_f8042fac423a_20 (e : Evidence) :
    review check_f8042fac423a_20 e = .missing ↔ gap check_f8042fac423a_20 e :=
  gap_iff check_f8042fac423a_20 e
example : tests check_f8042fac423a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第二十二条（节选）　市、县（市、区）精神文明建设指导委员会办事机构应当制定完善市民公约，
制定文件
-/
def check_f8042fac423a_22 : Rule := ⟨.formulate, "市、县（市、区）精神文明建设指导委员会办事机构", "完善市民公约"⟩
theorem rule_f8042fac423a_22 (e : Evidence) :
    review check_f8042fac423a_22 e = .missing ↔ gap check_f8042fac423a_22 e :=
  gap_iff check_f8042fac423a_22 e
example : tests check_f8042fac423a_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第四条（节选）　市、县（市、区）人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f565945dc484_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设"⟩
theorem rule_f565945dc484_4 (e : Evidence) :
    review check_f565945dc484_4 e = .missing ↔ gap check_f565945dc484_4 e :=
  gap_iff check_f565945dc484_4 e
example : tests check_f565945dc484_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将海绵城市建设管理工作纳入政府绩效考核体系。
纳入或列入事项
-/
def check_f565945dc484_28 : Rule := ⟨.includeIn "政府绩效考核体系", "市、县（市、区）人民政府", "海绵城市建设管理工作"⟩
theorem rule_f565945dc484_28 (e : Evidence) :
    review check_f565945dc484_28 e = .missing ↔ gap check_f565945dc484_28 e :=
  gap_iff check_f565945dc484_28 e
example : tests check_f565945dc484_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第五条（节选）　学校应当将电动自行车交通安全和消防安全教育纳入安全教育内容。
纳入或列入事项
-/
def check_7637e0731276_5 : Rule := ⟨.includeIn "安全教育内容", "学校", "电动自行车交通安全和消防安全教育"⟩
theorem rule_7637e0731276_5 (e : Evidence) :
    review check_7637e0731276_5 e = .missing ↔ gap check_7637e0731276_5 e :=
  gap_iff check_7637e0731276_5 e
example : tests check_7637e0731276_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立饮用水水源水质监测预警预报和水质、水量信息管理系统，
建立或设立事项
-/
def check_0e4efea901d2_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源水质监测预警预报和水质、水量信息管理系统"⟩
theorem rule_0e4efea901d2_25 (e : Evidence) :
    review check_0e4efea901d2_25 e = .missing ↔ gap check_0e4efea901d2_25 e :=
  gap_iff check_0e4efea901d2_25 e
example : tests check_0e4efea901d2_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将孝感麻糖米酒生产经营的监督管理纳入本行政区域内的食品安全年度监督管理计划，
纳入或列入事项
-/
def check_7a7881f19f3e_23 : Rule := ⟨.includeIn "本行政区域内的食品安全年度监督管理计划", "市、县（市、区）人民政府", "孝感麻糖米酒生产经营的监督管理"⟩
theorem rule_7a7881f19f3e_23 (e : Evidence) :
    review check_7a7881f19f3e_23 e = .missing ↔ gap check_7a7881f19f3e_23 e :=
  gap_iff check_7a7881f19f3e_23 e
example : tests check_7a7881f19f3e_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
