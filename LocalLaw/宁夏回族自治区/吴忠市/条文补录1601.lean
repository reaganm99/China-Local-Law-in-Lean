import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第九条（节选）　市、县级人民政府应当将城乡容貌和环境卫生治理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0ed34c737008_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城乡容貌和环境卫生治理工作"⟩
theorem rule_0ed34c737008_9 (e : Evidence) :
    review check_0ed34c737008_9 e = .missing ↔ gap check_0ed34c737008_9 e :=
  gap_iff check_0ed34c737008_9 e
example : tests check_0ed34c737008_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第六条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_04fb399c6b68_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_04fb399c6b68_6 (e : Evidence) :
    review check_04fb399c6b68_6 e = .missing ↔ gap check_04fb399c6b68_6 e :=
  gap_iff check_04fb399c6b68_6 e
example : tests check_04fb399c6b68_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十四条（节选）　金融、通讯、医疗、商贸、餐饮、住宿等服务行业应当制定行业服务规范，
制定文件
-/
def check_04fb399c6b68_34 : Rule := ⟨.formulate, "金融、通讯、医疗、商贸、餐饮、住宿等服务行业", "行业服务规范"⟩
theorem rule_04fb399c6b68_34 (e : Evidence) :
    review check_04fb399c6b68_34 e = .missing ↔ gap check_04fb399c6b68_34 e :=
  gap_iff check_04fb399c6b68_34 e
example : tests check_04fb399c6b68_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第六条（节选）　市、县级人民政府应当将村庄规划编制和管理经费纳入财政预算。
纳入或列入事项
-/
def check_d03d68c0bed9_6 : Rule := ⟨.includeIn "财政预算", "市、县级人民政府", "村庄规划编制和管理经费"⟩
theorem rule_d03d68c0bed9_6 (e : Evidence) :
    review check_d03d68c0bed9_6 e = .missing ↔ gap check_d03d68c0bed9_6 e :=
  gap_iff check_d03d68c0bed9_6 e
example : tests check_d03d68c0bed9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第十条（节选）　市、县级人民政府行业主管部门与气象主管机构应当建立极端天气预警信号传播联动机制，
建立或设立事项
-/
def check_bc29fc91a236_10 : Rule := ⟨.establish, "市、县级人民政府行业主管部门与气象主管机构", "极端天气预警信号传播联动机制"⟩
theorem rule_bc29fc91a236_10 (e : Evidence) :
    review check_bc29fc91a236_10 e = .missing ↔ gap check_bc29fc91a236_10 e :=
  gap_iff check_bc29fc91a236_10 e
example : tests check_bc29fc91a236_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第四条（节选）　市、县级人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_437c84a13893_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "海绵城市建设"⟩
theorem rule_437c84a13893_4 (e : Evidence) :
    review check_437c84a13893_4 e = .missing ↔ gap check_437c84a13893_4 e :=
  gap_iff check_437c84a13893_4 e
example : tests check_437c84a13893_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第六条（节选）　市、县级人民政府应当将市政公共海绵城市建设和运行维护资金纳入财政预算，
纳入或列入事项
-/
def check_437c84a13893_6 : Rule := ⟨.includeIn "财政预算", "市、县级人民政府", "市政公共海绵城市建设和运行维护资金"⟩
theorem rule_437c84a13893_6 (e : Evidence) :
    review check_437c84a13893_6 e = .missing ↔ gap check_437c84a13893_6 e :=
  gap_iff check_437c84a13893_6 e
example : tests check_437c84a13893_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第六条（节选）　市、县级人民政府应当将红色文化遗址保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_7dbe70dc532a_6 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "红色文化遗址保护经费"⟩
theorem rule_7dbe70dc532a_6 (e : Evidence) :
    review check_7dbe70dc532a_6 e = .missing ↔ gap check_7dbe70dc532a_6 e :=
  gap_iff check_7dbe70dc532a_6 e
example : tests check_7dbe70dc532a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十八条（节选）　市、县级人民政府文化行政主管部门应当建立红色文化遗址保护举报制度，
建立或设立事项
-/
def check_7dbe70dc532a_28 : Rule := ⟨.establish, "市、县级人民政府文化行政主管部门", "红色文化遗址保护举报制度"⟩
theorem rule_7dbe70dc532a_28 (e : Evidence) :
    review check_7dbe70dc532a_28 e = .missing ↔ gap check_7dbe70dc532a_28 e :=
  gap_iff check_7dbe70dc532a_28 e
example : tests check_7dbe70dc532a_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十二条（节选）　市、县级人民政府应当将红色文化遗址纳入全域旅游规划，
纳入或列入事项
-/
def check_7dbe70dc532a_32 : Rule := ⟨.includeIn "全域旅游规划", "市、县级人民政府", "红色文化遗址"⟩
theorem rule_7dbe70dc532a_32 (e : Evidence) :
    review check_7dbe70dc532a_32 e = .missing ↔ gap check_7dbe70dc532a_32 e :=
  gap_iff check_7dbe70dc532a_32 e
example : tests check_7dbe70dc532a_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
