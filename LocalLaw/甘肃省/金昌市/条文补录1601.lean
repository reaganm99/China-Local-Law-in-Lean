import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第二十九条（节选）　犬只收容留检场所应当建立犬只领养制度，
建立或设立事项
-/
def check_2f4a81e183ee_29 : Rule := ⟨.establish, "犬只收容留检场所", "犬只领养制度"⟩
theorem rule_2f4a81e183ee_29 (e : Evidence) :
    review check_2f4a81e183ee_29 e = .missing ↔ gap check_2f4a81e183ee_29 e :=
  gap_iff check_2f4a81e183ee_29 e
example : tests check_2f4a81e183ee_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第四条（节选）　市、县（区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划及城市国土空间总体规划，
纳入或列入事项
-/
def check_70b5883bd33c_4 : Rule := ⟨.includeIn "国民经济和社会发展计划及城市国土空间总体规划", "市、县（区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_70b5883bd33c_4 (e : Evidence) :
    review check_70b5883bd33c_4 e = .missing ↔ gap check_70b5883bd33c_4 e :=
  gap_iff check_70b5883bd33c_4 e
example : tests check_70b5883bd33c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第五条（节选）　市、县（区）人民政府应当把生活垃圾源头减量和分类管理工作纳入本级国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_640436e9e365_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、生态环境保护规划", "市、县（区）人民政府", "生活垃圾源头减量和分类管理工作"⟩
theorem rule_640436e9e365_5 (e : Evidence) :
    review check_640436e9e365_5 e = .missing ↔ gap check_640436e9e365_5 e :=
  gap_iff check_640436e9e365_5 e
example : tests check_640436e9e365_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第五条（节选）　市、县（区）人民政府应当将市政公用设施经费列入同级财政预算。
纳入或列入事项
-/
def check_cf855e6c3864_5 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "市政公用设施经费"⟩
theorem rule_cf855e6c3864_5 (e : Evidence) :
    review check_cf855e6c3864_5 e = .missing ↔ gap check_cf855e6c3864_5 e :=
  gap_iff check_cf855e6c3864_5 e
example : tests check_cf855e6c3864_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门和组织，应当建立健全文明行为激励机制，
建立与健全事项
-/
def check_50a9c0b106b1_30 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门和组织，", "文明行为激励机制"⟩
theorem rule_50a9c0b106b1_30 (e : Evidence) :
    review check_50a9c0b106b1_30 e = .missing ↔ gap check_50a9c0b106b1_30 e :=
  gap_iff check_50a9c0b106b1_30 e
example : tests check_50a9c0b106b1_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十一条（节选）　市、县（区）应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_50a9c0b106b1_31 : Rule := ⟨.establish, "市、县（区）", "文明行为促进工作联席会议制度"⟩
theorem rule_50a9c0b106b1_31 (e : Evidence) :
    review check_50a9c0b106b1_31 e = .missing ↔ gap check_50a9c0b106b1_31 e :=
  gap_iff check_50a9c0b106b1_31 e
example : tests check_50a9c0b106b1_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
