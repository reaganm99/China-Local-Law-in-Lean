import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第十四条（节选）　市、县（区）人民政府应当建立健全统一、规范、高效的人力资源市场体系，
建立与健全事项
-/
def check_5888c4d61225_14 : Rule := ⟨.both, "市、县（区）人民政府", "统一、规范、高效的人力资源市场体系"⟩
theorem rule_5888c4d61225_14 (e : Evidence) :
    review check_5888c4d61225_14 e = .missing ↔ gap check_5888c4d61225_14 e :=
  gap_iff check_5888c4d61225_14 e
example : tests check_5888c4d61225_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当建立智能传感产业新技术、新产品、新模式和首台套重大技术装备、首批次新材料、首版次软件等优质产品培育、推荐认证和示范应用推广机制，
建立或设立事项
-/
def check_7617de8bee8e_14 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "智能传感产业新技术、新产品、新模式和首台套重大技术装备、首批次新材料、首版次软件等优质产品培育、推荐认证和示范应用推广机制"⟩
theorem rule_7617de8bee8e_14 (e : Evidence) :
    review check_7617de8bee8e_14 e = .missing ↔ gap check_7617de8bee8e_14 e :=
  gap_iff check_7617de8bee8e_14 e
example : tests check_7617de8bee8e_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第十五条（节选）　农药经营者和农药包装废弃物村级回收点、集中贮存点应当建立农药包装废弃物回收台账，
建立或设立事项
-/
def check_2746e1b58431_15 : Rule := ⟨.establish, "农药经营者和农药包装废弃物村级回收点、集中贮存点", "农药包装废弃物回收台账"⟩
theorem rule_2746e1b58431_15 (e : Evidence) :
    review check_2746e1b58431_15 e = .missing ↔ gap check_2746e1b58431_15 e :=
  gap_iff check_2746e1b58431_15 e
example : tests check_2746e1b58431_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第六条（节选）　市、县、区人民政府应当将生活垃圾管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d3ef94b8b963_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县、区人民政府", "生活垃圾管理"⟩
theorem rule_d3ef94b8b963_6 (e : Evidence) :
    review check_d3ef94b8b963_6 e = .missing ↔ gap check_d3ef94b8b963_6 e :=
  gap_iff check_d3ef94b8b963_6 e
example : tests check_d3ef94b8b963_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十九条（节选）　市、县区人民政府应当建立城市管理行政执法部门和有关行政管理部门的执法联动机制。
建立或设立事项
-/
def check_4f39c0c07268_19 : Rule := ⟨.establish, "市、县区人民政府", "城市管理行政执法部门和有关行政管理部门的执法联动机制"⟩
theorem rule_4f39c0c07268_19 (e : Evidence) :
    review check_4f39c0c07268_19 e = .missing ↔ gap check_4f39c0c07268_19 e :=
  gap_iff check_4f39c0c07268_19 e
example : tests check_4f39c0c07268_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第三条（节选）　市、县（区）人民政府应当将绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_28538618fb8a_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "绿化建设"⟩
theorem rule_28538618fb8a_3 (e : Evidence) :
    review check_28538618fb8a_3 e = .missing ↔ gap check_28538618fb8a_3 e :=
  gap_iff check_28538618fb8a_3 e
example : tests check_28538618fb8a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第六条（节选）　市、县（区）人民政府应当将居家养老服务发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6bc60f43a4a2_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "居家养老服务发展"⟩
theorem rule_6bc60f43a4a2_6 (e : Evidence) :
    review check_6bc60f43a4a2_6 e = .missing ↔ gap check_6bc60f43a4a2_6 e :=
  gap_iff check_6bc60f43a4a2_6 e
example : tests check_6bc60f43a4a2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十五条（节选）　市、县（区）人民政府应当将居家养老服务人才培养纳入人才培养规划，
纳入或列入事项
-/
def check_6bc60f43a4a2_25 : Rule := ⟨.includeIn "人才培养规划", "市、县（区）人民政府", "居家养老服务人才培养"⟩
theorem rule_6bc60f43a4a2_25 (e : Evidence) :
    review check_6bc60f43a4a2_25 e = .missing ↔ gap check_6bc60f43a4a2_25 e :=
  gap_iff check_6bc60f43a4a2_25 e
example : tests check_6bc60f43a4a2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第七条（节选）　国家机关、群团组织、企事业单位和其他社会组织应当将文明行为规范纳入职业道德教育，
纳入或列入事项
-/
def check_21fdee3ac3dc_7 : Rule := ⟨.includeIn "职业道德教育", "国家机关、群团组织、企事业单位和其他社会组织", "文明行为规范"⟩
theorem rule_21fdee3ac3dc_7 (e : Evidence) :
    review check_21fdee3ac3dc_7 e = .missing ↔ gap check_21fdee3ac3dc_7 e :=
  gap_iff check_21fdee3ac3dc_7 e
example : tests check_21fdee3ac3dc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十六条（节选）　市、县、区人民政府应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_21fdee3ac3dc_36 : Rule := ⟨.both, "市、县、区人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_21fdee3ac3dc_36 (e : Evidence) :
    review check_21fdee3ac3dc_36 e = .missing ↔ gap check_21fdee3ac3dc_36 e :=
  gap_iff check_21fdee3ac3dc_36 e
example : tests check_21fdee3ac3dc_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第五条（节选）　市、县、区人民政府应当将非物质文化遗产工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_c1217b4f2188_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县、区人民政府", "非物质文化遗产工作"⟩
theorem rule_c1217b4f2188_5 (e : Evidence) :
    review check_c1217b4f2188_5 e = .missing ↔ gap check_c1217b4f2188_5 e :=
  gap_iff check_c1217b4f2188_5 e
example : tests check_c1217b4f2188_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第二十六条（节选）　市、县、区人民政府文化行政主管部门应当建立数据库和数字化保护系统平台，
建立或设立事项
-/
def check_c1217b4f2188_26 : Rule := ⟨.establish, "市、县、区人民政府文化行政主管部门", "数据库和数字化保护系统平台"⟩
theorem rule_c1217b4f2188_26 (e : Evidence) :
    review check_c1217b4f2188_26 e = .missing ↔ gap check_c1217b4f2188_26 e :=
  gap_iff check_c1217b4f2188_26 e
example : tests check_c1217b4f2188_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十六条（节选）　电梯维护保养单位应当建立二十四小时值班制度，
建立或设立事项
-/
def check_ec22b26bd359_26 : Rule := ⟨.establish, "电梯维护保养单位", "二十四小时值班制度"⟩
theorem rule_ec22b26bd359_26 (e : Evidence) :
    review check_ec22b26bd359_26 e = .missing ↔ gap check_ec22b26bd359_26 e :=
  gap_iff check_ec22b26bd359_26 e
example : tests check_ec22b26bd359_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
