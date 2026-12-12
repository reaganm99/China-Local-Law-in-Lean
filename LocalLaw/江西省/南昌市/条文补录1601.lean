import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第六条（节选）　市人民代表大会常务委员会备案审查工作机构（以下简称备案审查工作机构）应当建立健全规范性文件备案审查工作督查通报制度，
建立与健全事项
-/
def check_9c1d506c6f19_6 : Rule := ⟨.both, "市人民代表大会常务委员会备案审查工作机构（以下简称备案审查工作机构）", "规范性文件备案审查工作督查通报制度"⟩
theorem rule_9c1d506c6f19_6 (e : Evidence) :
    review check_9c1d506c6f19_6 e = .missing ↔ gap check_9c1d506c6f19_6 e :=
  gap_iff check_9c1d506c6f19_6 e
example : tests check_9c1d506c6f19_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第四条（节选）　市、县人民政府应当把促进发展新型墙体材料工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7bbd16edca40_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县人民政府", "促进发展新型墙体材料工作"⟩
theorem rule_7bbd16edca40_4 (e : Evidence) :
    review check_7bbd16edca40_4 e = .missing ↔ gap check_7bbd16edca40_4 e :=
  gap_iff check_7bbd16edca40_4 e
example : tests check_7bbd16edca40_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十五条（节选）　市、县人民政府财政主管部门应当将新型墙体材料管理机构经费纳入同级财政预算，
纳入或列入事项
-/
def check_7bbd16edca40_15 : Rule := ⟨.includeIn "同级财政预算", "市、县人民政府财政主管部门", "新型墙体材料管理机构经费"⟩
theorem rule_7bbd16edca40_15 (e : Evidence) :
    review check_7bbd16edca40_15 e = .missing ↔ gap check_7bbd16edca40_15 e :=
  gap_iff check_7bbd16edca40_15 e
example : tests check_7bbd16edca40_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第四条（节选）　市、县（区）人民政府应当将公园建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_448c2ac7e967_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "公园建设"⟩
theorem rule_448c2ac7e967_4 (e : Evidence) :
    review check_448c2ac7e967_4 e = .missing ↔ gap check_448c2ac7e967_4 e :=
  gap_iff check_448c2ac7e967_4 e
example : tests check_448c2ac7e967_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十八条（节选）　进贤县水行政主管部门应当建立日常巡查制度，
建立或设立事项
-/
def check_ec0337586ab5_28 : Rule := ⟨.establish, "进贤县水行政主管部门", "日常巡查制度"⟩
theorem rule_ec0337586ab5_28 (e : Evidence) :
    review check_ec0337586ab5_28 e = .missing ↔ gap check_ec0337586ab5_28 e :=
  gap_iff check_ec0337586ab5_28 e
example : tests check_ec0337586ab5_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第三十二条（节选）　市城市管理行政执法部门和县城乡规划主管部门应当建立日常巡查制度，
建立或设立事项
-/
def check_452da1ed019b_32 : Rule := ⟨.establish, "市城市管理行政执法部门和县城乡规划主管部门", "日常巡查制度"⟩
theorem rule_452da1ed019b_32 (e : Evidence) :
    review check_452da1ed019b_32 e = .missing ↔ gap check_452da1ed019b_32 e :=
  gap_iff check_452da1ed019b_32 e
example : tests check_452da1ed019b_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第五条（节选）　市、县人民政府应当将城市供水和节约用水纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_76fc65901529_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县人民政府", "城市供水和节约用水"⟩
theorem rule_76fc65901529_5 (e : Evidence) :
    review check_76fc65901529_5 e = .missing ↔ gap check_76fc65901529_5 e :=
  gap_iff check_76fc65901529_5 e
example : tests check_76fc65901529_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第九条（节选）　市、区人民政府应当将建筑垃圾综合利用项目列入科技发展规划和高新技术产业发展规划，
纳入或列入事项
-/
def check_d6e0ab594e11_9 : Rule := ⟨.includeIn "科技发展规划和高新技术产业发展规划", "市、区人民政府", "建筑垃圾综合利用项目"⟩
theorem rule_d6e0ab594e11_9 (e : Evidence) :
    review check_d6e0ab594e11_9 e = .missing ↔ gap check_d6e0ab594e11_9 e :=
  gap_iff check_d6e0ab594e11_9 e
example : tests check_d6e0ab594e11_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第三十条（节选）　城市管理、城市管理行政执法和公安机关交通管理等部门应当建立健全建筑垃圾处置的监督检查制度，
建立与健全事项
-/
def check_d6e0ab594e11_30 : Rule := ⟨.both, "城市管理、城市管理行政执法和公安机关交通管理等部门", "建筑垃圾处置的监督检查制度"⟩
theorem rule_d6e0ab594e11_30 (e : Evidence) :
    review check_d6e0ab594e11_30 e = .missing ↔ gap check_d6e0ab594e11_30 e :=
  gap_iff check_d6e0ab594e11_30 e
example : tests check_d6e0ab594e11_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十二条（节选）　城市道路主管部门应当制定城市道路重大事故应急预案，
制定文件
-/
def check_40c423ded152_22 : Rule := ⟨.formulate, "城市道路主管部门", "城市道路重大事故应急预案"⟩
theorem rule_40c423ded152_22 (e : Evidence) :
    review check_40c423ded152_22 e = .missing ↔ gap check_40c423ded152_22 e :=
  gap_iff check_40c423ded152_22 e
example : tests check_40c423ded152_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立长期护理保险制度，
建立或设立事项
-/
def check_4883b5fc2504_31 : Rule := ⟨.establish, "市、县（区）人民政府", "长期护理保险制度"⟩
theorem rule_4883b5fc2504_31 (e : Evidence) :
    review check_4883b5fc2504_31 e = .missing ↔ gap check_4883b5fc2504_31 e :=
  gap_iff check_4883b5fc2504_31 e
example : tests check_4883b5fc2504_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二十条（节选）　市、县（区）生态环境主管部门应当制定工业园区环境监测计划，
制定文件
-/
def check_6c695ef1562d_20 : Rule := ⟨.formulate, "市、县（区）生态环境主管部门", "工业园区环境监测计划"⟩
theorem rule_6c695ef1562d_20 (e : Evidence) :
    review check_6c695ef1562d_20 e = .missing ↔ gap check_6c695ef1562d_20 e :=
  gap_iff check_6c695ef1562d_20 e
example : tests check_6c695ef1562d_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第九条（节选）　县级以上地方工会、产业工会以及职工200人以上的基层工会应当设立工会劳动法律监督委员会。
建立或设立事项
-/
def check_e02a24ca1f51_9 : Rule := ⟨.establish, "县级以上地方工会、产业工会以及职工200人以上的基层工会", "工会劳动法律监督委员会"⟩
theorem rule_e02a24ca1f51_9 (e : Evidence) :
    review check_e02a24ca1f51_9 e = .missing ↔ gap check_e02a24ca1f51_9 e :=
  gap_iff check_e02a24ca1f51_9 e
example : tests check_e02a24ca1f51_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十六条（节选）　县、区人民政府应当建立抚恤补助金额与当地群众生活水平同步提高的增长机制和拥军优属保障资金增长的机制。
建立或设立事项
-/
def check_608bec242744_36 : Rule := ⟨.establish, "县、区人民政府", "抚恤补助金额与当地群众生活水平同步提高的增长机制和拥军优属保障资金增长的机制"⟩
theorem rule_608bec242744_36 (e : Evidence) :
    review check_608bec242744_36 e = .missing ↔ gap check_608bec242744_36 e :=
  gap_iff check_608bec242744_36 e
example : tests check_608bec242744_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十六条（节选）　市、县（区）人民政府发展改革等部门应当建立数字经济领域供需对接机制，
建立或设立事项
-/
def check_807617607413_56 : Rule := ⟨.establish, "市、县（区）人民政府发展改革等部门", "数字经济领域供需对接机制"⟩
theorem rule_807617607413_56 (e : Evidence) :
    review check_807617607413_56 e = .missing ↔ gap check_807617607413_56 e :=
  gap_iff check_807617607413_56 e
example : tests check_807617607413_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十七条（节选）　市、县（区）人民政府应当建立数字经济发展考核评价体系。
建立或设立事项
-/
def check_807617607413_67 : Rule := ⟨.establish, "市、县（区）人民政府", "数字经济发展考核评价体系"⟩
theorem rule_807617607413_67 (e : Evidence) :
    review check_807617607413_67 e = .missing ↔ gap check_807617607413_67 e :=
  gap_iff check_807617607413_67 e
example : tests check_807617607413_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十七条（节选）　市、县（区）精神文明建设指导委员会应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_ba6bf778f9ca_27 : Rule := ⟨.establish, "市、县（区）精神文明建设指导委员会", "文明行为促进工作联席会议制度"⟩
theorem rule_ba6bf778f9ca_27 (e : Evidence) :
    review check_ba6bf778f9ca_27 e = .missing ↔ gap check_ba6bf778f9ca_27 e :=
  gap_iff check_ba6bf778f9ca_27 e
example : tests check_ba6bf778f9ca_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十八条（节选）　市、县（区）人民政府应当将文明行为促进工作经费纳入本级年度财政预算，
纳入或列入事项
-/
def check_ba6bf778f9ca_28 : Rule := ⟨.includeIn "本级年度财政预算", "市、县（区）人民政府", "文明行为促进工作经费"⟩
theorem rule_ba6bf778f9ca_28 (e : Evidence) :
    review check_ba6bf778f9ca_28 e = .missing ↔ gap check_ba6bf778f9ca_28 e :=
  gap_iff check_ba6bf778f9ca_28 e
example : tests check_ba6bf778f9ca_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第九条（节选）　水行政主管部门应当编制地下水开发利用保护规划，
编制文件
-/
def check_05eb593f5e0d_9 : Rule := ⟨.compile, "水行政主管部门", "地下水开发利用保护规划"⟩
theorem rule_05eb593f5e0d_9 (e : Evidence) :
    review check_05eb593f5e0d_9 e = .missing ↔ gap check_05eb593f5e0d_9 e :=
  gap_iff check_05eb593f5e0d_9 e
example : tests check_05eb593f5e0d_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_41fd782ea5b0_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_41fd782ea5b0_4 (e : Evidence) :
    review check_41fd782ea5b0_4 e = .missing ↔ gap check_41fd782ea5b0_4 e :=
  gap_iff check_41fd782ea5b0_4 e
example : tests check_41fd782ea5b0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第五条（节选）　市、县（区）人民政府应当将消防站建设、消防装备建设、消防安全宣传教育、消防监督管理、灭火、应急救援、执勤训练等消防事业经费纳入财政预算。
纳入或列入事项
-/
def check_41fd782ea5b0_5 : Rule := ⟨.includeIn "财政预算", "市、县（区）人民政府", "消防站建设、消防装备建设、消防安全宣传教育、消防监督管理、灭火、应急救援、执勤训练等消防事业经费"⟩
theorem rule_41fd782ea5b0_5 (e : Evidence) :
    review check_41fd782ea5b0_5 e = .missing ↔ gap check_41fd782ea5b0_5 e :=
  gap_iff check_41fd782ea5b0_5 e
example : tests check_41fd782ea5b0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第十条（节选）　市、县、乡（镇）人民政府应当编制消防规划，
编制文件
-/
def check_41fd782ea5b0_10 : Rule := ⟨.compile, "市、县、乡（镇）人民政府", "消防规划"⟩
theorem rule_41fd782ea5b0_10 (e : Evidence) :
    review check_41fd782ea5b0_10 e = .missing ↔ gap check_41fd782ea5b0_10 e :=
  gap_iff check_41fd782ea5b0_10 e
example : tests check_41fd782ea5b0_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第四条（节选）　市、县（区）人民政府应当将爱国卫生工作纳入本级国民经济和社会发展规划以及政府考核内容。
纳入或列入事项
-/
def check_467c592e8ec3_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划以及政府考核内容", "市、县（区）人民政府", "爱国卫生工作"⟩
theorem rule_467c592e8ec3_4 (e : Evidence) :
    review check_467c592e8ec3_4 e = .missing ↔ gap check_467c592e8ec3_4 e :=
  gap_iff check_467c592e8ec3_4 e
example : tests check_467c592e8ec3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十一条（节选）　机关、团体、企业事业单位和其他组织应当建立健全卫生管理制度，
建立与健全事项
-/
def check_467c592e8ec3_11 : Rule := ⟨.both, "机关、团体、企业事业单位和其他组织", "卫生管理制度"⟩
theorem rule_467c592e8ec3_11 (e : Evidence) :
    review check_467c592e8ec3_11 e = .missing ↔ gap check_467c592e8ec3_11 e :=
  gap_iff check_467c592e8ec3_11 e
example : tests check_467c592e8ec3_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十九条（节选）　市、县（区）人民政府卫生健康主管部门应当建立健康影响评估制度，
建立或设立事项
-/
def check_467c592e8ec3_19 : Rule := ⟨.establish, "市、县（区）人民政府卫生健康主管部门", "健康影响评估制度"⟩
theorem rule_467c592e8ec3_19 (e : Evidence) :
    review check_467c592e8ec3_19 e = .missing ↔ gap check_467c592e8ec3_19 e :=
  gap_iff check_467c592e8ec3_19 e
example : tests check_467c592e8ec3_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第五条（节选）　有关行业、企业应当将粉煤灰综合利用列入技术改造目标。
纳入或列入事项
-/
def check_9c8449e245f8_5 : Rule := ⟨.includeIn "技术改造目标", "有关行业、企业", "粉煤灰综合利用"⟩
theorem rule_9c8449e245f8_5 (e : Evidence) :
    review check_9c8449e245f8_5 e = .missing ↔ gap check_9c8449e245f8_5 e :=
  gap_iff check_9c8449e245f8_5 e
example : tests check_9c8449e245f8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三条（节选）　市、县（区）人民政府应当将饮用水水源保护工作纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_acf80030145a_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（区）人民政府", "饮用水水源保护工作"⟩
theorem rule_acf80030145a_3 (e : Evidence) :
    review check_acf80030145a_3 e = .missing ↔ gap check_acf80030145a_3 e :=
  gap_iff check_acf80030145a_3 e
example : tests check_acf80030145a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_acf80030145a_29 : Rule := ⟨.both, "市、县（区）人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_acf80030145a_29 (e : Evidence) :
    review check_acf80030145a_29 e = .missing ↔ gap check_acf80030145a_29 e :=
  gap_iff check_acf80030145a_29 e
example : tests check_acf80030145a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第三十七条（节选）　市、县（区）人民政府应当建立健全饮用水水源保护部门联动机制。
建立与健全事项
-/
def check_acf80030145a_37 : Rule := ⟨.both, "市、县（区）人民政府", "饮用水水源保护部门联动机制"⟩
theorem rule_acf80030145a_37 (e : Evidence) :
    review check_acf80030145a_37 e = .missing ↔ gap check_acf80030145a_37 e :=
  gap_iff check_acf80030145a_37 e
example : tests check_acf80030145a_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
