import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三条（节选）　县级以上人民政府应当将住宅小区物业管理纳入基层社会治理体系和现代服务业发展规划，
纳入或列入事项
-/
def check_e2d60c21cc54_3 : Rule := ⟨.includeIn "基层社会治理体系和现代服务业发展规划", "县级以上人民政府", "住宅小区物业管理"⟩
theorem rule_e2d60c21cc54_3 (e : Evidence) :
    review check_e2d60c21cc54_3 e = .missing ↔ gap check_e2d60c21cc54_3 e :=
  gap_iff check_e2d60c21cc54_3 e
example : tests check_e2d60c21cc54_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第三十六条（节选）　市、市辖区人民政府应当将城区滨江风貌管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6fdaed2cfb66_36 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、市辖区人民政府", "城区滨江风貌管理工作"⟩
theorem rule_6fdaed2cfb66_36 (e : Evidence) :
    review check_6fdaed2cfb66_36 e = .missing ↔ gap check_6fdaed2cfb66_36 e :=
  gap_iff check_6fdaed2cfb66_36 e
example : tests check_6fdaed2cfb66_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第九条（节选）　扬尘污染防治责任主体应当建立扬尘污染防治管理制度，
建立或设立事项
-/
def check_31de57e66cc9_9 : Rule := ⟨.establish, "扬尘污染防治责任主体", "扬尘污染防治管理制度"⟩
theorem rule_31de57e66cc9_9 (e : Evidence) :
    review check_31de57e66cc9_9 e = .missing ↔ gap check_31de57e66cc9_9 e :=
  gap_iff check_31de57e66cc9_9 e
example : tests check_31de57e66cc9_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十七条（节选）　县级以上精神文明建设指导委员会及其工作机构，县级以上人民政府及其有关主管部门应当建立健全文明行为促进工作机制，
建立与健全事项
-/
def check_ac409b269bea_27 : Rule := ⟨.both, "县级以上精神文明建设指导委员会及其工作机构，县级以上人民政府及其有关主管部门", "文明行为促进工作机制"⟩
theorem rule_ac409b269bea_27 (e : Evidence) :
    review check_ac409b269bea_27 e = .missing ↔ gap check_ac409b269bea_27 e :=
  gap_iff check_ac409b269bea_27 e
example : tests check_ac409b269bea_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第三十三条（节选）　县级以上人民政府教育主管部门和学校、幼儿园应当将文明行为培养纳入教育教学内容，
纳入或列入事项
-/
def check_ac409b269bea_33 : Rule := ⟨.includeIn "教育教学内容", "县级以上人民政府教育主管部门和学校、幼儿园", "文明行为培养"⟩
theorem rule_ac409b269bea_33 (e : Evidence) :
    review check_ac409b269bea_33 e = .missing ↔ gap check_ac409b269bea_33 e :=
  gap_iff check_ac409b269bea_33 e
example : tests check_ac409b269bea_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第六条（节选）　电动自行车销售商应当建立进货台账和实名制销售台账，
建立或设立事项
-/
def check_86e94c4effaf_6 : Rule := ⟨.establish, "电动自行车销售商", "进货台账和实名制销售台账"⟩
theorem rule_86e94c4effaf_6 (e : Evidence) :
    review check_86e94c4effaf_6 e = .missing ↔ gap check_86e94c4effaf_6 e :=
  gap_iff check_86e94c4effaf_6 e
example : tests check_86e94c4effaf_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第四条（节选）　县级以上人民政府应当制定非物质文化遗产总体保护规划，
制定文件
-/
def check_66c0ca4d7260_4 : Rule := ⟨.formulate, "县级以上人民政府", "非物质文化遗产总体保护规划"⟩
theorem rule_66c0ca4d7260_4 (e : Evidence) :
    review check_66c0ca4d7260_4 e = .missing ↔ gap check_66c0ca4d7260_4 e :=
  gap_iff check_66c0ca4d7260_4 e
example : tests check_66c0ca4d7260_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
