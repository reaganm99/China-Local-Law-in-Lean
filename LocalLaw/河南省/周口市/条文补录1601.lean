import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第二十五条（节选）　有条件的县（市）、区人民政府及其有关部门应当将中医药企业纳入产业园区建设规划，
纳入或列入事项
-/
def check_672dc4b1f792_25 : Rule := ⟨.includeIn "产业园区建设规划", "有条件的县（市）、区人民政府及其有关部门", "中医药企业"⟩
theorem rule_672dc4b1f792_25 (e : Evidence) :
    review check_672dc4b1f792_25 e = .missing ↔ gap check_672dc4b1f792_25 e :=
  gap_iff check_672dc4b1f792_25 e
example : tests check_672dc4b1f792_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第七条（节选）　市、县（市、区）人民政府应当将城市市容和环境卫生管理纳入城市智能化信息平台，
纳入或列入事项
-/
def check_36b59f62c8a6_7 : Rule := ⟨.includeIn "城市智能化信息平台", "市、县（市、区）人民政府", "城市市容和环境卫生管理"⟩
theorem rule_36b59f62c8a6_7 (e : Evidence) :
    review check_36b59f62c8a6_7 e = .missing ↔ gap check_36b59f62c8a6_7 e :=
  gap_iff check_36b59f62c8a6_7 e
example : tests check_36b59f62c8a6_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十九条（节选）　餐饮服务经营者和国家机关、企业事业单位食堂等餐厨垃圾产生单位应当建立餐厨垃圾处置管理制度，
建立或设立事项
-/
def check_36b59f62c8a6_39 : Rule := ⟨.establish, "餐饮服务经营者和国家机关、企业事业单位食堂等餐厨垃圾产生单位", "餐厨垃圾处置管理制度"⟩
theorem rule_36b59f62c8a6_39 (e : Evidence) :
    review check_36b59f62c8a6_39 e = .missing ↔ gap check_36b59f62c8a6_39 e :=
  gap_iff check_36b59f62c8a6_39 e
example : tests check_36b59f62c8a6_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其生态环境、农业农村、自然资源和规划等部门应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_d287388a737c_32 : Rule := ⟨.formulate, "市、县（市、区）人民政府及其生态环境、农业农村、自然资源和规划等部门", "农药、化肥减量计划和措施"⟩
theorem rule_d287388a737c_32 (e : Evidence) :
    review check_d287388a737c_32 e = .missing ↔ gap check_d287388a737c_32 e :=
  gap_iff check_d287388a737c_32 e
example : tests check_d287388a737c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十三条（节选）　市、县（市）、区人民政府应当建立健全政府兜底供养服务体系，
建立与健全事项
-/
def check_c46b76b7736f_23 : Rule := ⟨.both, "市、县（市）、区人民政府", "政府兜底供养服务体系"⟩
theorem rule_c46b76b7736f_23 (e : Evidence) :
    review check_c46b76b7736f_23 e = .missing ↔ gap check_c46b76b7736f_23 e :=
  gap_iff check_c46b76b7736f_23 e
example : tests check_c46b76b7736f_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十四条（节选）　市、县（市）、区人民政府应当建立覆盖城乡社区的养老顾问网络，
建立或设立事项
-/
def check_c46b76b7736f_24 : Rule := ⟨.establish, "市、县（市）、区人民政府", "覆盖城乡社区的养老顾问网络"⟩
theorem rule_c46b76b7736f_24 (e : Evidence) :
    review check_c46b76b7736f_24 e = .missing ↔ gap check_c46b76b7736f_24 e :=
  gap_iff check_c46b76b7736f_24 e
example : tests check_c46b76b7736f_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当建立居家社区养老服务资金保障制度，
建立或设立事项
-/
def check_c46b76b7736f_29 : Rule := ⟨.establish, "市、县（市）、区人民政府", "居家社区养老服务资金保障制度"⟩
theorem rule_c46b76b7736f_29 (e : Evidence) :
    review check_c46b76b7736f_29 e = .missing ↔ gap check_c46b76b7736f_29 e :=
  gap_iff check_c46b76b7736f_29 e
example : tests check_c46b76b7736f_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第三十条（节选）　市、县（市）、区人民政府应当将居家社区养老服务人才队伍建设纳入人才教育培训规划，
纳入或列入事项
-/
def check_c46b76b7736f_30 : Rule := ⟨.includeIn "人才教育培训规划", "市、县（市）、区人民政府", "居家社区养老服务人才队伍建设"⟩
theorem rule_c46b76b7736f_30 (e : Evidence) :
    review check_c46b76b7736f_30 e = .missing ↔ gap check_c46b76b7736f_30 e :=
  gap_iff check_c46b76b7736f_30 e
example : tests check_c46b76b7736f_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第八条（节选）　窗口单位和服务行业应当制定文明服务规范，
制定文件
-/
def check_eb4b1286092b_8 : Rule := ⟨.formulate, "窗口单位和服务行业", "文明服务规范"⟩
theorem rule_eb4b1286092b_8 (e : Evidence) :
    review check_eb4b1286092b_8 e = .missing ↔ gap check_eb4b1286092b_8 e :=
  gap_iff check_eb4b1286092b_8 e
example : tests check_eb4b1286092b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_eb4b1286092b_23 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_eb4b1286092b_23 (e : Evidence) :
    review check_eb4b1286092b_23 e = .missing ↔ gap check_eb4b1286092b_23 e :=
  gap_iff check_eb4b1286092b_23 e
example : tests check_eb4b1286092b_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第五条（节选）　市、县（市、区）人民政府应当将港口和航道发展纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d8893af754f2_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "港口和航道发展"⟩
theorem rule_d8893af754f2_5 (e : Evidence) :
    review check_d8893af754f2_5 e = .missing ↔ gap check_d8893af754f2_5 e :=
  gap_iff check_d8893af754f2_5 e
example : tests check_d8893af754f2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当把港口和航道建设发展纳入国民经济和社会发展规划以及综合交通运输发展体系，
纳入或列入事项
-/
def check_d8893af754f2_11 : Rule := ⟨.includeIn "国民经济和社会发展规划以及综合交通运输发展体系", "市、县（市、区）人民政府", "港口和航道建设发展"⟩
theorem rule_d8893af754f2_11 (e : Evidence) :
    review check_d8893af754f2_11 e = .missing ↔ gap check_d8893af754f2_11 e :=
  gap_iff check_d8893af754f2_11 e
example : tests check_d8893af754f2_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立航道通航水位协调机制。
建立或设立事项
-/
def check_d8893af754f2_32 : Rule := ⟨.establish, "市、县（市、区）人民政府", "航道通航水位协调机制"⟩
theorem rule_d8893af754f2_32 (e : Evidence) :
    review check_d8893af754f2_32 e = .missing ↔ gap check_d8893af754f2_32 e :=
  gap_iff check_d8893af754f2_32 e
example : tests check_d8893af754f2_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第四条（节选）　市、县（市）、区人民政府应当将高标准农田建设和保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_04415d1bb956_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "高标准农田建设和保护"⟩
theorem rule_04415d1bb956_4 (e : Evidence) :
    review check_04415d1bb956_4 e = .missing ↔ gap check_04415d1bb956_4 e :=
  gap_iff check_04415d1bb956_4 e
example : tests check_04415d1bb956_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第二十二条（节选）　县（市）、区人民政府应当建立健全日常管护和专项维护相结合的高标准农田运营管护机制，
建立与健全事项
-/
def check_04415d1bb956_22 : Rule := ⟨.both, "县（市）、区人民政府", "日常管护和专项维护相结合的高标准农田运营管护机制"⟩
theorem rule_04415d1bb956_22 (e : Evidence) :
    review check_04415d1bb956_22 e = .missing ↔ gap check_04415d1bb956_22 e :=
  gap_iff check_04415d1bb956_22 e
example : tests check_04415d1bb956_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十六条（节选）　市、县人民政府应当建立、完善包括财政投资、经营主体投资、信贷投资、社会投资和利用外资等在内的多层次、多渠道、多元化农高区投融资体系。
建立与健全事项
-/
def check_35dabc10bc83_36 : Rule := ⟨.both, "市、县人民政府", "包括财政投资、经营主体投资、信贷投资、社会投资和利用外资等在内的多层次、多渠道、多元化农高区投融资体系"⟩
theorem rule_35dabc10bc83_36 (e : Evidence) :
    review check_35dabc10bc83_36 e = .missing ↔ gap check_35dabc10bc83_36 e :=
  gap_iff check_35dabc10bc83_36 e
example : tests check_35dabc10bc83_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
