import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第五条（节选）　市、县（区）人民政府应当建立健全优化营商环境工作机制，
建立与健全事项
-/
def check_d487ee24f5d7_5 : Rule := ⟨.both, "市、县（区）人民政府", "优化营商环境工作机制"⟩
theorem rule_d487ee24f5d7_5 (e : Evidence) :
    review check_d487ee24f5d7_5 e = .missing ↔ gap check_d487ee24f5d7_5 e :=
  gap_iff check_d487ee24f5d7_5 e
example : tests check_d487ee24f5d7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十八条（节选）　市、县（区）应当将优化营商环境工作纳入年度综合考核指标体系，
纳入或列入事项
-/
def check_d487ee24f5d7_38 : Rule := ⟨.includeIn "年度综合考核指标体系", "市、县（区）", "优化营商环境工作"⟩
theorem rule_d487ee24f5d7_38 (e : Evidence) :
    review check_d487ee24f5d7_38 e = .missing ↔ gap check_d487ee24f5d7_38 e :=
  gap_iff check_d487ee24f5d7_38 e
example : tests check_d487ee24f5d7_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十六条（节选）　市、县（区）人民政府应当完善连接市县（区）、旅游聚集区、交通集散枢纽的便捷交通网络，
健全或完善事项
-/
def check_f15b0f499e32_16 : Rule := ⟨.improve, "市、县（区）人民政府", "连接市县（区）、旅游聚集区、交通集散枢纽的便捷交通网络"⟩
theorem rule_f15b0f499e32_16 (e : Evidence) :
    review check_f15b0f499e32_16 e = .missing ↔ gap check_f15b0f499e32_16 e :=
  gap_iff check_f15b0f499e32_16 e
example : tests check_f15b0f499e32_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十七条（节选）　市、县（区）人民政府应当完善自驾旅游服务保障体系，
健全或完善事项
-/
def check_f15b0f499e32_37 : Rule := ⟨.improve, "市、县（区）人民政府", "自驾旅游服务保障体系"⟩
theorem rule_f15b0f499e32_37 (e : Evidence) :
    review check_f15b0f499e32_37 e = .missing ↔ gap check_f15b0f499e32_37 e :=
  gap_iff check_f15b0f499e32_37 e
example : tests check_f15b0f499e32_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十条（节选）　市、县（区）人民政府应当建立健全旅游突发事件应急救援体系，
建立与健全事项
-/
def check_f15b0f499e32_40 : Rule := ⟨.both, "市、县（区）人民政府", "旅游突发事件应急救援体系"⟩
theorem rule_f15b0f499e32_40 (e : Evidence) :
    review check_f15b0f499e32_40 e = .missing ↔ gap check_f15b0f499e32_40 e :=
  gap_iff check_f15b0f499e32_40 e
example : tests check_f15b0f499e32_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第四条（节选）　市、县（区）人民政府应当将南北山绿化建设和管护资金纳入年度财政预算。
纳入或列入事项
-/
def check_3a6084630615_4 : Rule := ⟨.includeIn "年度财政预算", "市、县（区）人民政府", "南北山绿化建设和管护资金"⟩
theorem rule_3a6084630615_4 (e : Evidence) :
    review check_3a6084630615_4 e = .missing ↔ gap check_3a6084630615_4 e :=
  gap_iff check_3a6084630615_4 e
example : tests check_3a6084630615_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第五条（节选）　市、县（区）人民政府应当将发展城市供水用水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5dca7e863091_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "发展城市供水用水事业"⟩
theorem rule_5dca7e863091_5 (e : Evidence) :
    review check_5dca7e863091_5 e = .missing ↔ gap check_5dca7e863091_5 e :=
  gap_iff check_5dca7e863091_5 e
example : tests check_5dca7e863091_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第五条（节选）　市、县（区）人民政府应当将建筑垃圾管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d62f32ccbf35_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "建筑垃圾管理工作"⟩
theorem rule_d62f32ccbf35_5 (e : Evidence) :
    review check_d62f32ccbf35_5 e = .missing ↔ gap check_d62f32ccbf35_5 e :=
  gap_iff check_d62f32ccbf35_5 e
example : tests check_d62f32ccbf35_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第二十六条（节选）　市、县（区）建筑垃圾主管部门应当建立建筑垃圾全过程管理制度，
建立或设立事项
-/
def check_d62f32ccbf35_26 : Rule := ⟨.establish, "市、县（区）建筑垃圾主管部门", "建筑垃圾全过程管理制度"⟩
theorem rule_d62f32ccbf35_26 (e : Evidence) :
    review check_d62f32ccbf35_26 e = .missing ↔ gap check_d62f32ccbf35_26 e :=
  gap_iff check_d62f32ccbf35_26 e
example : tests check_d62f32ccbf35_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十五条（节选）　城市管理、市场监督管理等部门应当建立健全停车管理投诉举报制度，
建立与健全事项
-/
def check_a19eb95e29a2_25 : Rule := ⟨.both, "城市管理、市场监督管理等部门", "停车管理投诉举报制度"⟩
theorem rule_a19eb95e29a2_25 (e : Evidence) :
    review check_a19eb95e29a2_25 e = .missing ↔ gap check_a19eb95e29a2_25 e :=
  gap_iff check_a19eb95e29a2_25 e
example : tests check_a19eb95e29a2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第六条（节选）　市、县（区）人民政府应当将村庄规划编制管理所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_b75d8a82e50c_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "村庄规划编制管理所需经费"⟩
theorem rule_b75d8a82e50c_6 (e : Evidence) :
    review check_b75d8a82e50c_6 e = .missing ↔ gap check_b75d8a82e50c_6 e :=
  gap_iff check_b75d8a82e50c_6 e
example : tests check_b75d8a82e50c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第七条（节选）　市、县（区）人民政府应当将民族团结进步工作所需经费列入同级财政预算。
纳入或列入事项
-/
def check_aab9b8466081_7 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "民族团结进步工作所需经费"⟩
theorem rule_aab9b8466081_7 (e : Evidence) :
    review check_aab9b8466081_7 e = .missing ↔ gap check_aab9b8466081_7 e :=
  gap_iff check_aab9b8466081_7 e
example : tests check_aab9b8466081_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第八条（节选）　市、县（区）人民政府应当建立健全民族团结进步工作考核评价制度，
建立与健全事项
-/
def check_aab9b8466081_8 : Rule := ⟨.both, "市、县（区）人民政府", "民族团结进步工作考核评价制度"⟩
theorem rule_aab9b8466081_8 (e : Evidence) :
    review check_aab9b8466081_8 e = .missing ↔ gap check_aab9b8466081_8 e :=
  gap_iff check_aab9b8466081_8 e
example : tests check_aab9b8466081_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立和完善医疗卫生健康、创业就业、社会保障体系，
建立与健全事项
-/
def check_aab9b8466081_21 : Rule := ⟨.both, "市、县（区）人民政府", "医疗卫生健康、创业就业、社会保障体系"⟩
theorem rule_aab9b8466081_21 (e : Evidence) :
    review check_aab9b8466081_21 e = .missing ↔ gap check_aab9b8466081_21 e :=
  gap_iff check_aab9b8466081_21 e
example : tests check_aab9b8466081_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十九条（节选）　市、县（区）人民政府应当制定健康城镇建设规划和实施方案，
制定文件
-/
def check_89b5bd1e1f8d_19 : Rule := ⟨.formulate, "市、县（区）人民政府", "健康城镇建设规划和实施方案"⟩
theorem rule_89b5bd1e1f8d_19 (e : Evidence) :
    review check_89b5bd1e1f8d_19 e = .missing ↔ gap check_89b5bd1e1f8d_19 e :=
  gap_iff check_89b5bd1e1f8d_19 e
example : tests check_89b5bd1e1f8d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十八条（节选）　医疗卫生机构、学校、宾馆、商场、车站等人员聚集场所和农贸市场、食品生产经营场所、建筑工地、公共厕所、垃圾处理厂等易孳生病媒生物场所，应当建立健全病媒生物预防控制制度，
建立与健全事项
-/
def check_89b5bd1e1f8d_28 : Rule := ⟨.both, "医疗卫生机构、学校、宾馆、商场、车站等人员聚集场所和农贸市场、食品生产经营场所、建筑工地、公共厕所、垃圾处理厂等易孳生病媒生物场所，", "病媒生物预防控制制度"⟩
theorem rule_89b5bd1e1f8d_28 (e : Evidence) :
    review check_89b5bd1e1f8d_28 e = .missing ↔ gap check_89b5bd1e1f8d_28 e :=
  gap_iff check_89b5bd1e1f8d_28 e
example : tests check_89b5bd1e1f8d_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四条（节选）　市、县（区）人民政府应当将物业服务纳入现代服务业发展规划、社区建设和社区管理体系；
纳入或列入事项
-/
def check_6ce3c5d2fad8_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区管理体系", "市、县（区）人民政府", "物业服务"⟩
theorem rule_6ce3c5d2fad8_4 (e : Evidence) :
    review check_6ce3c5d2fad8_4 e = .missing ↔ gap check_6ce3c5d2fad8_4 e :=
  gap_iff check_6ce3c5d2fad8_4 e
example : tests check_6ce3c5d2fad8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第四条（节选）　市、县（区）人民政府应当将绿化事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_e4e2300e5ea0_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "绿化事业"⟩
theorem rule_e4e2300e5ea0_4 (e : Evidence) :
    review check_e4e2300e5ea0_4 e = .missing ↔ gap check_e4e2300e5ea0_4 e :=
  gap_iff check_e4e2300e5ea0_4 e
example : tests check_e4e2300e5ea0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十四条（节选）　市、县（区）网格化服务管理工作主管部门应当建立联席会议制度，
建立或设立事项
-/
def check_03d3aea62d63_24 : Rule := ⟨.establish, "市、县（区）网格化服务管理工作主管部门", "联席会议制度"⟩
theorem rule_03d3aea62d63_24 (e : Evidence) :
    review check_03d3aea62d63_24 e = .missing ↔ gap check_03d3aea62d63_24 e :=
  gap_iff check_03d3aea62d63_24 e
example : tests check_03d3aea62d63_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
