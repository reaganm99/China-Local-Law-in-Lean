import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十四条（节选）　徽州古城保护范围内各级文物保护单位，应当编制专项保护规划和保护方案，
编制文件
-/
def check_e00c3f7fa86a_14 : Rule := ⟨.compile, "徽州古城保护范围内各级文物保护单位，", "专项保护规划和保护方案"⟩
theorem rule_e00c3f7fa86a_14 (e : Evidence) :
    review check_e00c3f7fa86a_14 e = .missing ↔ gap check_e00c3f7fa86a_14 e :=
  gap_iff check_e00c3f7fa86a_14 e
example : tests check_e00c3f7fa86a_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十五条（节选）　徽州古城保护范围内的城墙以及遗迹、遗址，应当编制专项保护规划，
编制文件
-/
def check_e00c3f7fa86a_15 : Rule := ⟨.compile, "徽州古城保护范围内的城墙以及遗迹、遗址，", "专项保护规划"⟩
theorem rule_e00c3f7fa86a_15 (e : Evidence) :
    review check_e00c3f7fa86a_15 e = .missing ↔ gap check_e00c3f7fa86a_15 e :=
  gap_iff check_e00c3f7fa86a_15 e
example : tests check_e00c3f7fa86a_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第六条（节选）　市、县（区）人民政府应当建立优化营商环境工作考核与激励机制，
建立或设立事项
-/
def check_8c9207a71c16_6 : Rule := ⟨.establish, "市、县（区）人民政府", "优化营商环境工作考核与激励机制"⟩
theorem rule_8c9207a71c16_6 (e : Evidence) :
    review check_8c9207a71c16_6 e = .missing ↔ gap check_8c9207a71c16_6 e :=
  gap_iff check_8c9207a71c16_6 e
example : tests check_8c9207a71c16_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第十五条（节选）　人力资源和社会保障部门应当完善企业用工供需对接平台，
健全或完善事项
-/
def check_8c9207a71c16_15 : Rule := ⟨.improve, "人力资源和社会保障部门", "企业用工供需对接平台"⟩
theorem rule_8c9207a71c16_15 (e : Evidence) :
    review check_8c9207a71c16_15 e = .missing ↔ gap check_8c9207a71c16_15 e :=
  gap_iff check_8c9207a71c16_15 e
example : tests check_8c9207a71c16_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立拖欠账款行为防范和治理机制，
建立或设立事项
-/
def check_8c9207a71c16_21 : Rule := ⟨.establish, "市、县（区）人民政府", "拖欠账款行为防范和治理机制"⟩
theorem rule_8c9207a71c16_21 (e : Evidence) :
    review check_8c9207a71c16_21 e = .missing ↔ gap check_8c9207a71c16_21 e :=
  gap_iff check_8c9207a71c16_21 e
example : tests check_8c9207a71c16_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第二十条（节选）　农药经营者应当制定农药安全事故处置方案。
制定文件
-/
def check_d8cbff785e51_20 : Rule := ⟨.formulate, "农药经营者", "农药安全事故处置方案"⟩
theorem rule_d8cbff785e51_20 (e : Evidence) :
    review check_d8cbff785e51_20 e = .missing ↔ gap check_d8cbff785e51_20 e :=
  gap_iff check_d8cbff785e51_20 e
example : tests check_d8cbff785e51_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第三条（节选）　市、县（区）人民政府应当将非物质文化遗产保护、保存工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d51081f77de1_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "非物质文化遗产保护、保存工作"⟩
theorem rule_d51081f77de1_3 (e : Evidence) :
    review check_d51081f77de1_3 e = .missing ↔ gap check_d51081f77de1_3 e :=
  gap_iff check_d51081f77de1_3 e
example : tests check_d51081f77de1_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十二条（节选）　市、县（区）人民政府文化和旅游主管部门应当制定本级代表性项目和代表性传承人认定与管理办法，
制定文件
-/
def check_d51081f77de1_12 : Rule := ⟨.formulate, "市、县（区）人民政府文化和旅游主管部门", "本级代表性项目和代表性传承人认定与管理办法"⟩
theorem rule_d51081f77de1_12 (e : Evidence) :
    review check_d51081f77de1_12 e = .missing ↔ gap check_d51081f77de1_12 e :=
  gap_iff check_d51081f77de1_12 e
example : tests check_d51081f77de1_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十五条（节选）　市、县（区）人民政府应当建立记录性保护清单。
建立或设立事项
-/
def check_d51081f77de1_15 : Rule := ⟨.establish, "市、县（区）人民政府", "记录性保护清单"⟩
theorem rule_d51081f77de1_15 (e : Evidence) :
    review check_d51081f77de1_15 e = .missing ↔ gap check_d51081f77de1_15 e :=
  gap_iff check_d51081f77de1_15 e
example : tests check_d51081f77de1_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十六条（节选）　文化和旅游主管部门应当制定抢救性保护方案，
制定文件
-/
def check_d51081f77de1_16 : Rule := ⟨.formulate, "文化和旅游主管部门", "抢救性保护方案"⟩
theorem rule_d51081f77de1_16 (e : Evidence) :
    review check_d51081f77de1_16 e = .missing ↔ gap check_d51081f77de1_16 e :=
  gap_iff check_d51081f77de1_16 e
example : tests check_d51081f77de1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十八条（节选）　市、县（区）人民政府应当建立生产性保护清单，
建立或设立事项
-/
def check_d51081f77de1_18 : Rule := ⟨.establish, "市、县（区）人民政府", "生产性保护清单"⟩
theorem rule_d51081f77de1_18 (e : Evidence) :
    review check_d51081f77de1_18 e = .missing ↔ gap check_d51081f77de1_18 e :=
  gap_iff check_d51081f77de1_18 e
example : tests check_d51081f77de1_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第七条（节选）　市、县（区）人民政府应当编制古建筑保护规划。
编制文件
-/
def check_3fbcb742542d_7 : Rule := ⟨.compile, "市、县（区）人民政府", "古建筑保护规划"⟩
theorem rule_3fbcb742542d_7 (e : Evidence) :
    review check_3fbcb742542d_7 e = .missing ↔ gap check_3fbcb742542d_7 e :=
  gap_iff check_3fbcb742542d_7 e
example : tests check_3fbcb742542d_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十九条（节选）　古建筑使用人应当制定古建筑利用方案，
制定文件
-/
def check_3fbcb742542d_19 : Rule := ⟨.formulate, "古建筑使用人", "古建筑利用方案"⟩
theorem rule_3fbcb742542d_19 (e : Evidence) :
    review check_3fbcb742542d_19 e = .missing ↔ gap check_3fbcb742542d_19 e :=
  gap_iff check_3fbcb742542d_19 e
example : tests check_3fbcb742542d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_96bf4bd3dc1d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_96bf4bd3dc1d_5 (e : Evidence) :
    review check_96bf4bd3dc1d_5 e = .missing ↔ gap check_96bf4bd3dc1d_5 e :=
  gap_iff check_96bf4bd3dc1d_5 e
example : tests check_96bf4bd3dc1d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第八条（节选）　国家机关、群团组织、企事业单位和其他社会组织应当将文明行为规范纳入职业道德教育，
纳入或列入事项
-/
def check_96bf4bd3dc1d_8 : Rule := ⟨.includeIn "职业道德教育", "国家机关、群团组织、企事业单位和其他社会组织", "文明行为规范"⟩
theorem rule_96bf4bd3dc1d_8 (e : Evidence) :
    review check_96bf4bd3dc1d_8 e = .missing ↔ gap check_96bf4bd3dc1d_8 e :=
  gap_iff check_96bf4bd3dc1d_8 e
example : tests check_96bf4bd3dc1d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十八条（节选）　市、县（区）人民政府及相关部门应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_96bf4bd3dc1d_18 : Rule := ⟨.both, "市、县（区）人民政府及相关部门", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_96bf4bd3dc1d_18 (e : Evidence) :
    review check_96bf4bd3dc1d_18 e = .missing ↔ gap check_96bf4bd3dc1d_18 e :=
  gap_iff check_96bf4bd3dc1d_18 e
example : tests check_96bf4bd3dc1d_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第七条（节选）　市、县（区）人民政府应当将民宿发展纳入文化和旅游发展规划，
纳入或列入事项
-/
def check_2b9aee0fd7bf_7 : Rule := ⟨.includeIn "文化和旅游发展规划", "市、县（区）人民政府", "民宿发展"⟩
theorem rule_2b9aee0fd7bf_7 (e : Evidence) :
    review check_2b9aee0fd7bf_7 e = .missing ↔ gap check_2b9aee0fd7bf_7 e :=
  gap_iff check_2b9aee0fd7bf_7 e
example : tests check_2b9aee0fd7bf_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第八条（节选）　市、县（区）人民政府应当将民宿工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_2b9aee0fd7bf_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "民宿工作所需经费"⟩
theorem rule_2b9aee0fd7bf_8 (e : Evidence) :
    review check_2b9aee0fd7bf_8 e = .missing ↔ gap check_2b9aee0fd7bf_8 e :=
  gap_iff check_2b9aee0fd7bf_8 e
example : tests check_2b9aee0fd7bf_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
