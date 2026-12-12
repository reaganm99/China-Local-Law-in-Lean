import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_5754e60f6ea6_40 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_5754e60f6ea6_40 (e : Evidence) :
    review check_5754e60f6ea6_40 e = .missing ↔ gap check_5754e60f6ea6_40 e :=
  gap_iff check_5754e60f6ea6_40 e
example : tests check_5754e60f6ea6_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
原文节选
第十七条（节选）　市人民政府、市监察委员会和有关县（市、区）人民政府、监察委员会应当建立合成生物制造产业招商引资、投资融资、科技创新等容错机制，
建立或设立事项
-/
def check_3db92d1e9ae2_17 : Rule := ⟨.establish, "市人民政府、市监察委员会和有关县（市、区）人民政府、监察委员会", "合成生物制造产业招商引资、投资融资、科技创新等容错机制"⟩
theorem rule_3db92d1e9ae2_17 (e : Evidence) :
    review check_3db92d1e9ae2_17 e = .missing ↔ gap check_3db92d1e9ae2_17 e :=
  gap_iff check_3db92d1e9ae2_17 e
example : tests check_3db92d1e9ae2_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第四条（节选）　市、县（市、区）人民政府领导本行政区域内农村村民住房建设管理工作，应当将村庄规划和农村住房建设图集编制、集中居住区公共配套设施建设、奖励和补助、执法管理等经费纳入本级财政预算。
纳入或列入事项
-/
def check_b4cd5f3e43f3_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府领导本行政区域内农村村民住房建设管理工作，", "村庄规划和农村住房建设图集编制、集中居住区公共配套设施建设、奖励和补助、执法管理等经费"⟩
theorem rule_b4cd5f3e43f3_4 (e : Evidence) :
    review check_b4cd5f3e43f3_4 e = .missing ↔ gap check_b4cd5f3e43f3_4 e :=
  gap_iff check_b4cd5f3e43f3_4 e
example : tests check_b4cd5f3e43f3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第六条（节选）　村民委员会应当建立日常巡查制度，
建立或设立事项
-/
def check_b4cd5f3e43f3_6 : Rule := ⟨.establish, "村民委员会", "日常巡查制度"⟩
theorem rule_b4cd5f3e43f3_6 (e : Evidence) :
    review check_b4cd5f3e43f3_6 e = .missing ↔ gap check_b4cd5f3e43f3_6 e :=
  gap_iff check_b4cd5f3e43f3_6 e
example : tests check_b4cd5f3e43f3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第六条（节选）　市、区人民政府（管理委员会）应当建立和完善城市河湖环境保护财政投入机制，
建立与健全事项
-/
def check_9be2a5f6bec0_6 : Rule := ⟨.both, "市、区人民政府（管理委员会）", "城市河湖环境保护财政投入机制"⟩
theorem rule_9be2a5f6bec0_6 (e : Evidence) :
    review check_9be2a5f6bec0_6 e = .missing ↔ gap check_9be2a5f6bec0_6 e :=
  gap_iff check_9be2a5f6bec0_6 e
example : tests check_9be2a5f6bec0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第二条（节选）　市、县（市、区）人民政府对本行政区域内的大气环境质量负责，应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cb3c27fdc79d_2 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府对本行政区域内的大气环境质量负责，", "大气污染防治工作"⟩
theorem rule_cb3c27fdc79d_2 (e : Evidence) :
    review check_cb3c27fdc79d_2 e = .missing ↔ gap check_cb3c27fdc79d_2 e :=
  gap_iff check_cb3c27fdc79d_2 e
example : tests check_cb3c27fdc79d_2 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十四条（节选）　市、县（市、区）精神文明建设指导委员会应当建立文明行为记录制度，
建立或设立事项
-/
def check_4abf8979d4ce_14 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导委员会", "文明行为记录制度"⟩
theorem rule_4abf8979d4ce_14 (e : Evidence) :
    review check_4abf8979d4ce_14 e = .missing ↔ gap check_4abf8979d4ce_14 e :=
  gap_iff check_4abf8979d4ce_14 e
example : tests check_4abf8979d4ce_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十五条（节选）　市、县（市、区）精神文明建设指导委员会应当建立文明行为表彰奖励和帮扶制度，
建立或设立事项
-/
def check_4abf8979d4ce_15 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导委员会", "文明行为表彰奖励和帮扶制度"⟩
theorem rule_4abf8979d4ce_15 (e : Evidence) :
    review check_4abf8979d4ce_15 e = .missing ↔ gap check_4abf8979d4ce_15 e :=
  gap_iff check_4abf8979d4ce_15 e
example : tests check_4abf8979d4ce_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第二十七条（节选）　生态环境部门应当将生活垃圾焚烧发电厂、填埋场、餐厨垃圾处理场等处理场所纳入重点排污单位名录；
纳入或列入事项
-/
def check_b9067eec8956_27 : Rule := ⟨.includeIn "重点排污单位名录", "生态环境部门", "生活垃圾焚烧发电厂、填埋场、餐厨垃圾处理场等处理场所"⟩
theorem rule_b9067eec8956_27 (e : Evidence) :
    review check_b9067eec8956_27 e = .missing ↔ gap check_b9067eec8956_27 e :=
  gap_iff check_b9067eec8956_27 e
example : tests check_b9067eec8956_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
