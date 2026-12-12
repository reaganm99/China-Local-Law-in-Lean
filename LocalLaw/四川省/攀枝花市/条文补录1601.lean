import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第四条（节选）　市人民政府应当建立自然保护区生态环境联合保护机制。
建立或设立事项
-/
def check_b63c04058019_4 : Rule := ⟨.establish, "市人民政府", "自然保护区生态环境联合保护机制"⟩
theorem rule_b63c04058019_4 (e : Evidence) :
    review check_b63c04058019_4 e = .missing ↔ gap check_b63c04058019_4 e :=
  gap_iff check_b63c04058019_4 e
example : tests check_b63c04058019_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第四条（节选）　市、县（区）人民政府应当将噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_c131f019448e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、县（区）人民政府", "噪声污染防治工作"⟩
theorem rule_c131f019448e_4 (e : Evidence) :
    review check_c131f019448e_4 e = .missing ↔ gap check_c131f019448e_4 e :=
  gap_iff check_c131f019448e_4 e
example : tests check_c131f019448e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第五条（节选）　市、县（区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f6dbdcda5567_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_f6dbdcda5567_5 (e : Evidence) :
    review check_f6dbdcda5567_5 e = .missing ↔ gap check_f6dbdcda5567_5 e :=
  gap_iff check_f6dbdcda5567_5 e
example : tests check_f6dbdcda5567_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十四条（节选）　市、县（区）人民政府应当建立建筑垃圾分类处理制度，
建立或设立事项
-/
def check_f6dbdcda5567_34 : Rule := ⟨.establish, "市、县（区）人民政府", "建筑垃圾分类处理制度"⟩
theorem rule_f6dbdcda5567_34 (e : Evidence) :
    review check_f6dbdcda5567_34 e = .missing ↔ gap check_f6dbdcda5567_34 e :=
  gap_iff check_f6dbdcda5567_34 e
example : tests check_f6dbdcda5567_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_541bb13ef9fa_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_541bb13ef9fa_5 (e : Evidence) :
    review check_541bb13ef9fa_5 e = .missing ↔ gap check_541bb13ef9fa_5 e :=
  gap_iff check_541bb13ef9fa_5 e
example : tests check_541bb13ef9fa_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十六条（节选）　有关部门应当建立志愿者规范管理和激励等制度，
建立或设立事项
-/
def check_541bb13ef9fa_26 : Rule := ⟨.establish, "有关部门", "志愿者规范管理和激励等制度"⟩
theorem rule_541bb13ef9fa_26 (e : Evidence) :
    review check_541bb13ef9fa_26 e = .missing ↔ gap check_541bb13ef9fa_26 e :=
  gap_iff check_541bb13ef9fa_26 e
example : tests check_541bb13ef9fa_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十二条（节选）　窗口服务行业应当制定优质服务标准和行业规范，
制定文件
-/
def check_541bb13ef9fa_32 : Rule := ⟨.formulate, "窗口服务行业", "优质服务标准和行业规范"⟩
theorem rule_541bb13ef9fa_32 (e : Evidence) :
    review check_541bb13ef9fa_32 e = .missing ↔ gap check_541bb13ef9fa_32 e :=
  gap_iff check_541bb13ef9fa_32 e
example : tests check_541bb13ef9fa_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十三条（节选）　国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织应当将文明行为规范纳入本单位培训内容。
纳入或列入事项
-/
def check_541bb13ef9fa_33 : Rule := ⟨.includeIn "本单位培训内容", "国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织", "文明行为规范"⟩
theorem rule_541bb13ef9fa_33 (e : Evidence) :
    review check_541bb13ef9fa_33 e = .missing ↔ gap check_541bb13ef9fa_33 e :=
  gap_iff check_541bb13ef9fa_33 e
example : tests check_541bb13ef9fa_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，
纳入或列入事项
-/
def check_c23d817f35af_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度工作计划", "市、县（区）、乡（镇）人民政府", "森林草原防灭火基础设施建设"⟩
theorem rule_c23d817f35af_5 (e : Evidence) :
    review check_c23d817f35af_5 e = .missing ↔ gap check_c23d817f35af_5 e :=
  gap_iff check_c23d817f35af_5 e
example : tests check_c23d817f35af_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第八条（节选）　县（区）人民政府应当建立有奖举报和报告制度。
建立或设立事项
-/
def check_c23d817f35af_8 : Rule := ⟨.establish, "县（区）人民政府", "有奖举报和报告制度"⟩
theorem rule_c23d817f35af_8 (e : Evidence) :
    review check_c23d817f35af_8 e = .missing ↔ gap check_c23d817f35af_8 e :=
  gap_iff check_c23d817f35af_8 e
example : tests check_c23d817f35af_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十一条（节选）　教育主管部门和教育机构应当将森林草原防火纳入消防知识教育的内容。
纳入或列入事项
-/
def check_c23d817f35af_31 : Rule := ⟨.includeIn "消防知识教育的内容", "教育主管部门和教育机构", "森林草原防火"⟩
theorem rule_c23d817f35af_31 (e : Evidence) :
    review check_c23d817f35af_31 e = .missing ↔ gap check_c23d817f35af_31 e :=
  gap_iff check_c23d817f35af_31 e
example : tests check_c23d817f35af_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
