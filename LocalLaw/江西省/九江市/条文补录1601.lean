import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十二条（节选）　市、县（市）人民政府应当设立历史建筑保护专家委员会。
建立或设立事项
-/
def check_7f35c026810a_12 : Rule := ⟨.establish, "市、县（市）人民政府", "历史建筑保护专家委员会"⟩
theorem rule_7f35c026810a_12 (e : Evidence) :
    review check_7f35c026810a_12 e = .missing ↔ gap check_7f35c026810a_12 e :=
  gap_iff check_7f35c026810a_12 e
example : tests check_7f35c026810a_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全危险废物污染环境应急处理机制。
建立与健全事项
-/
def check_d6def982a399_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "危险废物污染环境应急处理机制"⟩
theorem rule_d6def982a399_19 (e : Evidence) :
    review check_d6def982a399_19 e = .missing ↔ gap check_d6def982a399_19 e :=
  gap_iff check_d6def982a399_19 e
example : tests check_d6def982a399_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立健全塑料污染全链条治理体系，
建立与健全事项
-/
def check_d6def982a399_23 : Rule := ⟨.both, "市、县（市、区）人民政府", "塑料污染全链条治理体系"⟩
theorem rule_d6def982a399_23 (e : Evidence) :
    review check_d6def982a399_23 e = .missing ↔ gap check_d6def982a399_23 e :=
  gap_iff check_d6def982a399_23 e
example : tests check_d6def982a399_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第五条（节选）　市、区人民政府应当将城市管理列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_61f000019b6e_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市管理"⟩
theorem rule_61f000019b6e_5 (e : Evidence) :
    review check_61f000019b6e_5 e = .missing ↔ gap check_61f000019b6e_5 e :=
  gap_iff check_61f000019b6e_5 e
example : tests check_61f000019b6e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立城市湖泊水质恶化源头倒查机制。
建立或设立事项
-/
def check_a29c84314523_18 : Rule := ⟨.establish, "市、县（市、区）人民政府", "城市湖泊水质恶化源头倒查机制"⟩
theorem rule_a29c84314523_18 (e : Evidence) :
    review check_a29c84314523_18 e = .missing ↔ gap check_a29c84314523_18 e :=
  gap_iff check_a29c84314523_18 e
example : tests check_a29c84314523_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第三条（节选）　市、县（市、区）人民政府应当将城市绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f39c8fc309c3_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化建设"⟩
theorem rule_f39c8fc309c3_3 (e : Evidence) :
    review check_f39c8fc309c3_3 e = .missing ↔ gap check_f39c8fc309c3_3 e :=
  gap_iff check_f39c8fc309c3_3 e
example : tests check_f39c8fc309c3_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第二十七条（节选）　教育主管部门、各级各类学校应当将文明行为纳入教育、教学内容，
纳入或列入事项
-/
def check_d3719e2a9378_27 : Rule := ⟨.includeIn "教育、教学内容", "教育主管部门、各级各类学校", "文明行为"⟩
theorem rule_d3719e2a9378_27 (e : Evidence) :
    review check_d3719e2a9378_27 e = .missing ↔ gap check_d3719e2a9378_27 e :=
  gap_iff check_d3719e2a9378_27 e
example : tests check_d3719e2a9378_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第七条（节选）　市、县（市、区）人民政府应当将国有纯公益性水利工程、国有准公益性水利工程公益性功能部分的管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_100dfc0d8cc8_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "国有纯公益性水利工程、国有准公益性水利工程公益性功能部分的管理经费"⟩
theorem rule_100dfc0d8cc8_7 (e : Evidence) :
    review check_100dfc0d8cc8_7 e = .missing ↔ gap check_100dfc0d8cc8_7 e :=
  gap_iff check_100dfc0d8cc8_7 e
example : tests check_100dfc0d8cc8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第八条（节选）　水利工程建设单位在制定新建水利工程建设方案的同时，应当制定水利工程管理方案。
制定文件
-/
def check_100dfc0d8cc8_8 : Rule := ⟨.formulate, "水利工程建设单位在制定新建水利工程建设方案的同时，", "水利工程管理方案"⟩
theorem rule_100dfc0d8cc8_8 (e : Evidence) :
    review check_100dfc0d8cc8_8 e = .missing ↔ gap check_100dfc0d8cc8_8 e :=
  gap_iff check_100dfc0d8cc8_8 e
example : tests check_100dfc0d8cc8_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第四十五条（节选）　物业服务人、业主委员会、物业管理委员会应当建立信息公开制度，
建立或设立事项
-/
def check_5bcb7bb5ae93_45 : Rule := ⟨.establish, "物业服务人、业主委员会、物业管理委员会", "信息公开制度"⟩
theorem rule_5bcb7bb5ae93_45 (e : Evidence) :
    review check_5bcb7bb5ae93_45 e = .missing ↔ gap check_5bcb7bb5ae93_45 e :=
  gap_iff check_5bcb7bb5ae93_45 e
example : tests check_5bcb7bb5ae93_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
