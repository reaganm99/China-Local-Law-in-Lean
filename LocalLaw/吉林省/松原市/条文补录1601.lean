import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立科学合理的农村人居环境治理绩效考核机制，
建立或设立事项
-/
def check_9ba7285563b9_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科学合理的农村人居环境治理绩效考核机制"⟩
theorem rule_9ba7285563b9_17 (e : Evidence) :
    review check_9ba7285563b9_17 e = .missing ↔ gap check_9ba7285563b9_17 e :=
  gap_iff check_9ba7285563b9_17 e
example : tests check_9ba7285563b9_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全符合当地实际、方式多样的生活垃圾收运处置体系。
建立与健全事项
-/
def check_9ba7285563b9_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "符合当地实际、方式多样的生活垃圾收运处置体系"⟩
theorem rule_9ba7285563b9_19 (e : Evidence) :
    review check_9ba7285563b9_19 e = .missing ↔ gap check_9ba7285563b9_19 e :=
  gap_iff check_9ba7285563b9_19 e
example : tests check_9ba7285563b9_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第四条（节选）　市、县（市、区）人民政府应当将农村道路交通安全治理经费列入财政预算。
纳入或列入事项
-/
def check_76077ec60450_4 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "农村道路交通安全治理经费"⟩
theorem rule_76077ec60450_4 (e : Evidence) :
    review check_76077ec60450_4 e = .missing ↔ gap check_76077ec60450_4 e :=
  gap_iff check_76077ec60450_4 e
example : tests check_76077ec60450_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十四条（节选）　应当完善农村道路交通安全形势研判预警机制、新建改建道路安全风险评估机制、农村道路交通安全应急处置机制。
健全或完善事项
-/
def check_76077ec60450_24 : Rule := ⟨.improve, "", "农村道路交通安全形势研判预警机制、新建改建道路安全风险评估机制、农村道路交通安全应急处置机制"⟩
theorem rule_76077ec60450_24 (e : Evidence) :
    review check_76077ec60450_24 e = .missing ↔ gap check_76077ec60450_24 e :=
  gap_iff check_76077ec60450_24 e
example : tests check_76077ec60450_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第二十九条（节选）　住房和城乡建设部门以及公园和广场管理机构应当建立监督机制，
建立或设立事项
-/
def check_eabaa9c45c24_29 : Rule := ⟨.establish, "住房和城乡建设部门以及公园和广场管理机构", "监督机制"⟩
theorem rule_eabaa9c45c24_29 (e : Evidence) :
    review check_eabaa9c45c24_29 e = .missing ↔ gap check_eabaa9c45c24_29 e :=
  gap_iff check_eabaa9c45c24_29 e
example : tests check_eabaa9c45c24_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第四条（节选）　市、县（市）人民政府应当把城市绿化建设纳入国民经济和社会发展中长期规划和年度计划。
纳入或列入事项
-/
def check_30543a89d603_4 : Rule := ⟨.includeIn "国民经济和社会发展中长期规划和年度计划", "市、县（市）人民政府", "城市绿化建设"⟩
theorem rule_30543a89d603_4 (e : Evidence) :
    review check_30543a89d603_4 e = .missing ↔ gap check_30543a89d603_4 e :=
  gap_iff check_30543a89d603_4 e
example : tests check_30543a89d603_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第七条（节选）　市、县（市）人民政府应当将城市绿化建设、保护和管理费用列入年度财政预算。
纳入或列入事项
-/
def check_30543a89d603_7 : Rule := ⟨.includeIn "年度财政预算", "市、县（市）人民政府", "城市绿化建设、保护和管理费用"⟩
theorem rule_30543a89d603_7 (e : Evidence) :
    review check_30543a89d603_7 e = .missing ↔ gap check_30543a89d603_7 e :=
  gap_iff check_30543a89d603_7 e
example : tests check_30543a89d603_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第九条（节选）　市、县（市）人民政府应当建立城市绿化市场化运行机制和激励机制，
建立或设立事项
-/
def check_30543a89d603_9 : Rule := ⟨.establish, "市、县（市）人民政府", "城市绿化市场化运行机制和激励机制"⟩
theorem rule_30543a89d603_9 (e : Evidence) :
    review check_30543a89d603_9 e = .missing ↔ gap check_30543a89d603_9 e :=
  gap_iff check_30543a89d603_9 e
example : tests check_30543a89d603_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立健全文明促进工作目标责任制和考核制度，
建立与健全事项
-/
def check_6158e2e1cca6_22 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明促进工作目标责任制和考核制度"⟩
theorem rule_6158e2e1cca6_22 (e : Evidence) :
    review check_6158e2e1cca6_22 e = .missing ↔ gap check_6158e2e1cca6_22 e :=
  gap_iff check_6158e2e1cca6_22 e
example : tests check_6158e2e1cca6_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第五条（节选）　市人民政府是海绵城市建设的责任主体，应当将海绵城市建设和管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cf90b48eede3_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府是海绵城市建设的责任主体，", "海绵城市建设和管理工作"⟩
theorem rule_cf90b48eede3_5 (e : Evidence) :
    review check_cf90b48eede3_5 e = .missing ↔ gap check_cf90b48eede3_5 e :=
  gap_iff check_cf90b48eede3_5 e
example : tests check_cf90b48eede3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第九条（节选）　爱卫会应当建立委员会会议、工作报告、重大事项协调、监督考核和接受社会监督等制度，
建立或设立事项
-/
def check_a3af22f897c6_9 : Rule := ⟨.establish, "爱卫会", "委员会会议、工作报告、重大事项协调、监督考核和接受社会监督等制度"⟩
theorem rule_a3af22f897c6_9 (e : Evidence) :
    review check_a3af22f897c6_9 e = .missing ↔ gap check_a3af22f897c6_9 e :=
  gap_iff check_a3af22f897c6_9 e
example : tests check_a3af22f897c6_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将爱国卫生工作纳入政府绩效考核的内容，
纳入或列入事项
-/
def check_a3af22f897c6_29 : Rule := ⟨.includeIn "政府绩效考核的内容", "市、县（市、区）人民政府", "爱国卫生工作"⟩
theorem rule_a3af22f897c6_29 (e : Evidence) :
    review check_a3af22f897c6_29 e = .missing ↔ gap check_a3af22f897c6_29 e :=
  gap_iff check_a3af22f897c6_29 e
example : tests check_a3af22f897c6_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第八条（节选）　城乡结合部、人口密集的农村地区和其他有条件的地方，应当建立城乡一体的生活垃圾分类管理模式；
建立或设立事项
-/
def check_ce6447a3e0bb_8 : Rule := ⟨.establish, "城乡结合部、人口密集的农村地区和其他有条件的地方，", "城乡一体的生活垃圾分类管理模式"⟩
theorem rule_ce6447a3e0bb_8 (e : Evidence) :
    review check_ce6447a3e0bb_8 e = .missing ↔ gap check_ce6447a3e0bb_8 e :=
  gap_iff check_ce6447a3e0bb_8 e
example : tests check_ce6447a3e0bb_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十九条（节选）　市、县（市、区）城市管理主管部门应当建立生活垃圾分类收集、运输和处理服务企业的信用档案，
建立或设立事项
-/
def check_ce6447a3e0bb_29 : Rule := ⟨.establish, "市、县（市、区）城市管理主管部门", "生活垃圾分类收集、运输和处理服务企业的信用档案"⟩
theorem rule_ce6447a3e0bb_29 (e : Evidence) :
    review check_ce6447a3e0bb_29 e = .missing ↔ gap check_ce6447a3e0bb_29 e :=
  gap_iff check_ce6447a3e0bb_29 e
example : tests check_ce6447a3e0bb_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第五条（节选）　市、县（市、区）人民政府应当将饮用水水源保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_b01c60b5529a_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "饮用水水源保护"⟩
theorem rule_b01c60b5529a_5 (e : Evidence) :
    review check_b01c60b5529a_5 e = .missing ↔ gap check_b01c60b5529a_5 e :=
  gap_iff check_b01c60b5529a_5 e
example : tests check_b01c60b5529a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第六条（节选）　市、县（市、区）人民政府应当将饮用水水源保护方面的经费列入财政预算，
纳入或列入事项
-/
def check_b01c60b5529a_6 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "饮用水水源保护方面的经费"⟩
theorem rule_b01c60b5529a_6 (e : Evidence) :
    review check_b01c60b5529a_6 e = .missing ↔ gap check_b01c60b5529a_6 e :=
  gap_iff check_b01c60b5529a_6 e
example : tests check_b01c60b5529a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护补偿机制，
建立或设立事项
-/
def check_b01c60b5529a_26 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源保护补偿机制"⟩
theorem rule_b01c60b5529a_26 (e : Evidence) :
    review check_b01c60b5529a_26 e = .missing ↔ gap check_b01c60b5529a_26 e :=
  gap_iff check_b01c60b5529a_26 e
example : tests check_b01c60b5529a_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将饮用水地表水源环境保护工作纳入河长制管理，
纳入或列入事项
-/
def check_b01c60b5529a_29 : Rule := ⟨.includeIn "河长制管理", "市、县（市、区）人民政府", "饮用水地表水源环境保护工作"⟩
theorem rule_b01c60b5529a_29 (e : Evidence) :
    review check_b01c60b5529a_29 e = .missing ↔ gap check_b01c60b5529a_29 e :=
  gap_iff check_b01c60b5529a_29 e
example : tests check_b01c60b5529a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护工作联席会议制度。
建立或设立事项
-/
def check_b01c60b5529a_30 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源保护工作联席会议制度"⟩
theorem rule_b01c60b5529a_30 (e : Evidence) :
    review check_b01c60b5529a_30 e = .missing ↔ gap check_b01c60b5529a_30 e :=
  gap_iff check_b01c60b5529a_30 e
example : tests check_b01c60b5529a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
