import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十条（节选）　金坛区人民政府应当建立三星村遗址保护补偿机制，
建立或设立事项
-/
def check_2b711e4313dd_10 : Rule := ⟨.establish, "金坛区人民政府", "三星村遗址保护补偿机制"⟩
theorem rule_2b711e4313dd_10 (e : Evidence) :
    review check_2b711e4313dd_10 e = .missing ↔ gap check_2b711e4313dd_10 e :=
  gap_iff check_2b711e4313dd_10 e
example : tests check_2b711e4313dd_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十条（节选）　工业和信息化、科学技术等部门应当建立完善产业链供需对接平台和常态化工作机制，
建立与健全事项
-/
def check_1b1079f1390b_10 : Rule := ⟨.both, "工业和信息化、科学技术等部门", "产业链供需对接平台和常态化工作机制"⟩
theorem rule_1b1079f1390b_10 (e : Evidence) :
    review check_1b1079f1390b_10 e = .missing ↔ gap check_1b1079f1390b_10 e :=
  gap_iff check_1b1079f1390b_10 e
example : tests check_1b1079f1390b_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十七条（节选）　各地区、各有关部门应当建立政务服务兜底服务机制，
建立或设立事项
-/
def check_1b1079f1390b_27 : Rule := ⟨.establish, "各地区、各有关部门", "政务服务兜底服务机制"⟩
theorem rule_1b1079f1390b_27 (e : Evidence) :
    review check_1b1079f1390b_27 e = .missing ↔ gap check_1b1079f1390b_27 e :=
  gap_iff check_1b1079f1390b_27 e
example : tests check_1b1079f1390b_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十条（节选）　市、县级市（区）人民政府及其有关部门应当建立完善惠企政策免申即享和资金拨付直达快享机制，
建立与健全事项
-/
def check_1b1079f1390b_30 : Rule := ⟨.both, "市、县级市（区）人民政府及其有关部门", "惠企政策免申即享和资金拨付直达快享机制"⟩
theorem rule_1b1079f1390b_30 (e : Evidence) :
    review check_1b1079f1390b_30 e = .missing ↔ gap check_1b1079f1390b_30 e :=
  gap_iff check_1b1079f1390b_30 e
example : tests check_1b1079f1390b_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十四条（节选）　商务、海关、交通运输、海事、边检等部门和单位应当建立协同协调机制，
建立或设立事项
-/
def check_1b1079f1390b_34 : Rule := ⟨.establish, "商务、海关、交通运输、海事、边检等部门和单位", "协同协调机制"⟩
theorem rule_1b1079f1390b_34 (e : Evidence) :
    review check_1b1079f1390b_34 e = .missing ↔ gap check_1b1079f1390b_34 e :=
  gap_iff check_1b1079f1390b_34 e
example : tests check_1b1079f1390b_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十六条（节选）　市、县级市（区）人民政府及其有关部门应当建立投资项目招引签约、项目推进、项目服务协同工作机制，
建立或设立事项
-/
def check_1b1079f1390b_36 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门", "投资项目招引签约、项目推进、项目服务协同工作机制"⟩
theorem rule_1b1079f1390b_36 (e : Evidence) :
    review check_1b1079f1390b_36 e = .missing ↔ gap check_1b1079f1390b_36 e :=
  gap_iff check_1b1079f1390b_36 e
example : tests check_1b1079f1390b_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十六条（节选）　行政机关、司法机关应当建立健全异地执法协助制度；
建立与健全事项
-/
def check_1b1079f1390b_56 : Rule := ⟨.both, "行政机关、司法机关", "异地执法协助制度"⟩
theorem rule_1b1079f1390b_56 (e : Evidence) :
    review check_1b1079f1390b_56 e = .missing ↔ gap check_1b1079f1390b_56 e :=
  gap_iff check_1b1079f1390b_56 e
example : tests check_1b1079f1390b_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第七条（节选）　市、县级市（区）物业管理主管部门应当建立培训制度，
建立或设立事项
-/
def check_b8e68550ffb2_7 : Rule := ⟨.establish, "市、县级市（区）物业管理主管部门", "培训制度"⟩
theorem rule_b8e68550ffb2_7 (e : Evidence) :
    review check_b8e68550ffb2_7 e = .missing ↔ gap check_b8e68550ffb2_7 e :=
  gap_iff check_b8e68550ffb2_7 e
example : tests check_b8e68550ffb2_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十五条（节选）　县级市（区）物业管理主管部门应当建立本辖区内物业管理参与主体的信用档案，
建立或设立事项
-/
def check_b8e68550ffb2_65 : Rule := ⟨.establish, "县级市（区）物业管理主管部门", "本辖区内物业管理参与主体的信用档案"⟩
theorem rule_b8e68550ffb2_65 (e : Evidence) :
    review check_b8e68550ffb2_65 e = .missing ↔ gap check_b8e68550ffb2_65 e :=
  gap_iff check_b8e68550ffb2_65 e
example : tests check_b8e68550ffb2_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第七十八条（节选）　对未实行物业管理的老旧住宅小区，县级市（区）人民政府应当制定综合整治和更新改造年度计划，
制定文件
-/
def check_b8e68550ffb2_78 : Rule := ⟨.formulate, "对未实行物业管理的老旧住宅小区，县级市（区）人民政府", "综合整治和更新改造年度计划"⟩
theorem rule_b8e68550ffb2_78 (e : Evidence) :
    review check_b8e68550ffb2_78 e = .missing ↔ gap check_b8e68550ffb2_78 e :=
  gap_iff check_b8e68550ffb2_78 e
example : tests check_b8e68550ffb2_78 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十八条（节选）　市、县级市（区）人民政府及其有关部门应当制定出台促进智能制造发展的激励政策和措施，
制定文件
-/
def check_d736eb92c986_38 : Rule := ⟨.formulate, "市、县级市（区）人民政府及其有关部门", "出台促进智能制造发展的激励政策和措施"⟩
theorem rule_d736eb92c986_38 (e : Evidence) :
    review check_d736eb92c986_38 e = .missing ↔ gap check_d736eb92c986_38 e :=
  gap_iff check_d736eb92c986_38 e
example : tests check_d736eb92c986_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十一条（节选）　儿童友好社区建设纳入儿童友好城市建设规划，相关部门应当制定完善有关建设、评价、验收的标准规范。
制定文件
-/
def check_d3c245e3de8e_21 : Rule := ⟨.formulate, "儿童友好社区建设纳入儿童友好城市建设规划，相关部门", "完善有关建设、评价、验收的标准规范"⟩
theorem rule_d3c245e3de8e_21 (e : Evidence) :
    review check_d3c245e3de8e_21 e = .missing ↔ gap check_d3c245e3de8e_21 e :=
  gap_iff check_d3c245e3de8e_21 e
example : tests check_d3c245e3de8e_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十一条（节选）　公共汽车客运经营企业应当建立运营车辆安全管理制度，
建立或设立事项
-/
def check_f610e5a9c0ba_41 : Rule := ⟨.establish, "公共汽车客运经营企业", "运营车辆安全管理制度"⟩
theorem rule_f610e5a9c0ba_41 (e : Evidence) :
    review check_f610e5a9c0ba_41 e = .missing ↔ gap check_f610e5a9c0ba_41 e :=
  gap_iff check_f610e5a9c0ba_41 e
example : tests check_f610e5a9c0ba_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第三条（节选）　街道办事处、镇人民政府应当将养犬管理工作纳入城乡网格化服务管理，
纳入或列入事项
-/
def check_c36c09a03563_3 : Rule := ⟨.includeIn "城乡网格化服务管理", "街道办事处、镇人民政府", "养犬管理工作"⟩
theorem rule_c36c09a03563_3 (e : Evidence) :
    review check_c36c09a03563_3 e = .missing ↔ gap check_c36c09a03563_3 e :=
  gap_iff check_c36c09a03563_3 e
example : tests check_c36c09a03563_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十四条（节选）　法制工作委员会应当制定立法规划编制工作方案，
制定文件
-/
def check_35f278c2ae71_14 : Rule := ⟨.formulate, "法制工作委员会", "立法规划编制工作方案"⟩
theorem rule_35f278c2ae71_14 (e : Evidence) :
    review check_35f278c2ae71_14 e = .missing ↔ gap check_35f278c2ae71_14 e :=
  gap_iff check_35f278c2ae71_14 e
example : tests check_35f278c2ae71_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四十五条（节选）　市、县级市（区）人民政府教育督导机构应当将劳动教育纳入教育督导体系，
纳入或列入事项
-/
def check_7164a3c0e01f_45 : Rule := ⟨.includeIn "教育督导体系", "市、县级市（区）人民政府教育督导机构", "劳动教育"⟩
theorem rule_7164a3c0e01f_45 (e : Evidence) :
    review check_7164a3c0e01f_45 e = .missing ↔ gap check_7164a3c0e01f_45 e :=
  gap_iff check_7164a3c0e01f_45 e
example : tests check_7164a3c0e01f_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四十六条（节选）　市、县级市（区）精神文明建设工作机构应当将劳动教育纳入群众性精神文明创建活动和未成年人思想道德建设工作体系，
纳入或列入事项
-/
def check_7164a3c0e01f_46 : Rule := ⟨.includeIn "群众性精神文明创建活动和未成年人思想道德建设工作体系", "市、县级市（区）精神文明建设工作机构", "劳动教育"⟩
theorem rule_7164a3c0e01f_46 (e : Evidence) :
    review check_7164a3c0e01f_46 e = .missing ↔ gap check_7164a3c0e01f_46 e :=
  gap_iff check_7164a3c0e01f_46 e
example : tests check_7164a3c0e01f_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第六条（节选）　市、辖市（区）人民政府应当设立历史文化名城保护专项资金，
建立或设立事项
-/
def check_b939f66f4944_6 : Rule := ⟨.establish, "市、辖市（区）人民政府", "历史文化名城保护专项资金"⟩
theorem rule_b939f66f4944_6 (e : Evidence) :
    review check_b939f66f4944_6 e = .missing ↔ gap check_b939f66f4944_6 e :=
  gap_iff check_b939f66f4944_6 e
example : tests check_b939f66f4944_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第四条（节选）　市、辖市（区）人民政府应当将城市绿化工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_262b98132db9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、辖市（区）人民政府", "城市绿化工作"⟩
theorem rule_262b98132db9_4 (e : Evidence) :
    review check_262b98132db9_4 e = .missing ↔ gap check_262b98132db9_4 e :=
  gap_iff check_262b98132db9_4 e
example : tests check_262b98132db9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十二条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全医养结合的工作机制，
建立与健全事项
-/
def check_6849e1409f67_32 : Rule := ⟨.both, "市、县级市（区）人民政府及其有关部门", "医养结合的工作机制"⟩
theorem rule_6849e1409f67_32 (e : Evidence) :
    review check_6849e1409f67_32 e = .missing ↔ gap check_6849e1409f67_32 e :=
  gap_iff check_6849e1409f67_32 e
example : tests check_6849e1409f67_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十七条（节选）　市、县级市（区）人民政府及其有关部门应当制定整合照护扶持政策，
制定文件
-/
def check_6849e1409f67_37 : Rule := ⟨.formulate, "市、县级市（区）人民政府及其有关部门", "整合照护扶持政策"⟩
theorem rule_6849e1409f67_37 (e : Evidence) :
    review check_6849e1409f67_37 e = .missing ↔ gap check_6849e1409f67_37 e :=
  gap_iff check_6849e1409f67_37 e
example : tests check_6849e1409f67_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当建立政府购买居家养老服务制度，
建立或设立事项
-/
def check_6849e1409f67_42 : Rule := ⟨.establish, "市、县级市（区）人民政府", "政府购买居家养老服务制度"⟩
theorem rule_6849e1409f67_42 (e : Evidence) :
    review check_6849e1409f67_42 e = .missing ↔ gap check_6849e1409f67_42 e :=
  gap_iff check_6849e1409f67_42 e
example : tests check_6849e1409f67_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当建立消防安全形势定期分析评估制度，
建立或设立事项
-/
def check_245a87d91a38_43 : Rule := ⟨.establish, "市、县级市（区）人民政府", "消防安全形势定期分析评估制度"⟩
theorem rule_245a87d91a38_43 (e : Evidence) :
    review check_245a87d91a38_43 e = .missing ↔ gap check_245a87d91a38_43 e :=
  gap_iff check_245a87d91a38_43 e
example : tests check_245a87d91a38_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第四条（节选）　市、县级市（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_7972025b1b45_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县级市（区）人民政府", "文明行为促进工作"⟩
theorem rule_7972025b1b45_4 (e : Evidence) :
    review check_7972025b1b45_4 e = .missing ↔ gap check_7972025b1b45_4 e :=
  gap_iff check_7972025b1b45_4 e
example : tests check_7972025b1b45_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十五条（节选）　市、县级市（区）人民政府和精神文明建设指导机构应当建立健全工作联动机制，
建立与健全事项
-/
def check_7972025b1b45_15 : Rule := ⟨.both, "市、县级市（区）人民政府和精神文明建设指导机构", "工作联动机制"⟩
theorem rule_7972025b1b45_15 (e : Evidence) :
    review check_7972025b1b45_15 e = .missing ↔ gap check_7972025b1b45_15 e :=
  gap_iff check_7972025b1b45_15 e
example : tests check_7972025b1b45_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十七条（节选）　市、县级市（区）人民政府及其有关部门应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_5e1a84009411_47 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门", "畅通有效的政企沟通机制"⟩
theorem rule_5e1a84009411_47 (e : Evidence) :
    review check_5e1a84009411_47 e = .missing ↔ gap check_5e1a84009411_47 e :=
  gap_iff check_5e1a84009411_47 e
example : tests check_5e1a84009411_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四条（节选）　市、辖市（区）人民政府应当将旅游业发展纳入国民经济和社会发展规划及年度计划；
纳入或列入事项
-/
def check_e3a47bcb1548_4 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、辖市（区）人民政府", "旅游业发展"⟩
theorem rule_e3a47bcb1548_4 (e : Evidence) :
    review check_e3a47bcb1548_4 e = .missing ↔ gap check_e3a47bcb1548_4 e :=
  gap_iff check_e3a47bcb1548_4 e
example : tests check_e3a47bcb1548_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十一条（节选）　有关部门和旅游资源开发者应当制定旅游资源保护方案，
制定文件
-/
def check_e3a47bcb1548_11 : Rule := ⟨.formulate, "有关部门和旅游资源开发者", "旅游资源保护方案"⟩
theorem rule_e3a47bcb1548_11 (e : Evidence) :
    review check_e3a47bcb1548_11 e = .missing ↔ gap check_e3a47bcb1548_11 e :=
  gap_iff check_e3a47bcb1548_11 e
example : tests check_e3a47bcb1548_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十三条（节选）　市、辖市（区）人民政府应当制定扶持政策，
制定文件
-/
def check_e3a47bcb1548_13 : Rule := ⟨.formulate, "市、辖市（区）人民政府", "扶持政策"⟩
theorem rule_e3a47bcb1548_13 (e : Evidence) :
    review check_e3a47bcb1548_13 e = .missing ↔ gap check_e3a47bcb1548_13 e :=
  gap_iff check_e3a47bcb1548_13 e
example : tests check_e3a47bcb1548_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第三十三条（节选）　市、辖市（区）人民政府应当将旅游厕所纳入本市旅游发展规划及其他相关规划，
纳入或列入事项
-/
def check_e3a47bcb1548_33 : Rule := ⟨.includeIn "本市旅游发展规划及其他相关规划", "市、辖市（区）人民政府", "旅游厕所"⟩
theorem rule_e3a47bcb1548_33 (e : Evidence) :
    review check_e3a47bcb1548_33 e = .missing ↔ gap check_e3a47bcb1548_33 e :=
  gap_iff check_e3a47bcb1548_33 e
example : tests check_e3a47bcb1548_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十八条（节选）　市、辖市（区）人民政府应当建立假日旅游预警制度和旅游警示信息发布制度。
建立或设立事项
-/
def check_e3a47bcb1548_48 : Rule := ⟨.establish, "市、辖市（区）人民政府", "假日旅游预警制度和旅游警示信息发布制度"⟩
theorem rule_e3a47bcb1548_48 (e : Evidence) :
    review check_e3a47bcb1548_48 e = .missing ↔ gap check_e3a47bcb1548_48 e :=
  gap_iff check_e3a47bcb1548_48 e
example : tests check_e3a47bcb1548_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十三条（节选）　市、县级市（区）人民政府应当建立湿地生态补水协调机制，
建立或设立事项
-/
def check_16696d088346_23 : Rule := ⟨.establish, "市、县级市（区）人民政府", "湿地生态补水协调机制"⟩
theorem rule_16696d088346_23 (e : Evidence) :
    review check_16696d088346_23 e = .missing ↔ gap check_16696d088346_23 e :=
  gap_iff check_16696d088346_23 e
example : tests check_16696d088346_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十条（节选）　市、相关县级市（区）人民政府应当制定本市域内滆湖、长荡湖水生态系统修复方案，
制定文件
-/
def check_16696d088346_30 : Rule := ⟨.formulate, "市、相关县级市（区）人民政府", "本市域内滆湖、长荡湖水生态系统修复方案"⟩
theorem rule_16696d088346_30 (e : Evidence) :
    review check_16696d088346_30 e = .missing ↔ gap check_16696d088346_30 e :=
  gap_iff check_16696d088346_30 e
example : tests check_16696d088346_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当制定实施计划，
制定文件
-/
def check_16696d088346_38 : Rule := ⟨.formulate, "市、县级市（区）人民政府", "实施计划"⟩
theorem rule_16696d088346_38 (e : Evidence) :
    review check_16696d088346_38 e = .missing ↔ gap check_16696d088346_38 e :=
  gap_iff check_16696d088346_38 e
example : tests check_16696d088346_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十六条（节选）　市、县级市（区）人民政府应当健全本区域内湖泊、水库水体蓝藻水华暴发应急机制，
健全或完善事项
-/
def check_16696d088346_46 : Rule := ⟨.improve, "市、县级市（区）人民政府", "本区域内湖泊、水库水体蓝藻水华暴发应急机制"⟩
theorem rule_16696d088346_46 (e : Evidence) :
    review check_16696d088346_46 e = .missing ↔ gap check_16696d088346_46 e :=
  gap_iff check_16696d088346_46 e
example : tests check_16696d088346_46 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十八条（节选）　新建、改建、扩建工业园区应当编制再生水利用方案，
编制文件
-/
def check_16696d088346_48 : Rule := ⟨.compile, "新建、改建、扩建工业园区", "再生水利用方案"⟩
theorem rule_16696d088346_48 (e : Evidence) :
    review check_16696d088346_48 e = .missing ↔ gap check_16696d088346_48 e :=
  gap_iff check_16696d088346_48 e
example : tests check_16696d088346_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十一条（节选）　市生态环境主管部门应当建立全市统一的水生态环境监控信息大数据平台，
建立或设立事项
-/
def check_16696d088346_51 : Rule := ⟨.establish, "市生态环境主管部门", "全市统一的水生态环境监控信息大数据平台"⟩
theorem rule_16696d088346_51 (e : Evidence) :
    review check_16696d088346_51 e = .missing ↔ gap check_16696d088346_51 e :=
  gap_iff check_16696d088346_51 e
example : tests check_16696d088346_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十八条（节选）　市、县级市（区）人民政府是河道长效管护的责任主体，应当建立健全河道管护机制，
建立与健全事项
-/
def check_9009cfd5370c_28 : Rule := ⟨.both, "市、县级市（区）人民政府是河道长效管护的责任主体，", "河道管护机制"⟩
theorem rule_9009cfd5370c_28 (e : Evidence) :
    review check_9009cfd5370c_28 e = .missing ↔ gap check_9009cfd5370c_28 e :=
  gap_iff check_9009cfd5370c_28 e
example : tests check_9009cfd5370c_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四十条（节选）　市、县级市（区）人民政府应当建立河长制工作考核评价制度，
建立或设立事项
-/
def check_9009cfd5370c_40 : Rule := ⟨.establish, "市、县级市（区）人民政府", "河长制工作考核评价制度"⟩
theorem rule_9009cfd5370c_40 (e : Evidence) :
    review check_9009cfd5370c_40 e = .missing ↔ gap check_9009cfd5370c_40 e :=
  gap_iff check_9009cfd5370c_40 e
example : tests check_9009cfd5370c_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十五条（节选）　环境卫生、物业服务、再生资源、环境保护、住宿餐饮、家政服务、电子商务、快递、旅游等有关行业协会，应当制定行业自律规范，
制定文件
-/
def check_677d81819e91_45 : Rule := ⟨.formulate, "环境卫生、物业服务、再生资源、环境保护、住宿餐饮、家政服务、电子商务、快递、旅游等有关行业协会，", "行业自律规范"⟩
theorem rule_677d81819e91_45 (e : Evidence) :
    review check_677d81819e91_45 e = .missing ↔ gap check_677d81819e91_45 e :=
  gap_iff check_677d81819e91_45 e
example : tests check_677d81819e91_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十七条（节选）　城市管理、发展改革、商务、生态环境等部门，应当建立生活垃圾分类管理信息共享制度。
建立或设立事项
-/
def check_677d81819e91_47 : Rule := ⟨.establish, "城市管理、发展改革、商务、生态环境等部门，", "生活垃圾分类管理信息共享制度"⟩
theorem rule_677d81819e91_47 (e : Evidence) :
    review check_677d81819e91_47 e = .missing ↔ gap check_677d81819e91_47 e :=
  gap_iff check_677d81819e91_47 e
example : tests check_677d81819e91_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十八条（节选）　市、县级市（区）人民政府应当建立生活垃圾管理综合考核制度，
建立或设立事项
-/
def check_677d81819e91_48 : Rule := ⟨.establish, "市、县级市（区）人民政府", "生活垃圾管理综合考核制度"⟩
theorem rule_677d81819e91_48 (e : Evidence) :
    review check_677d81819e91_48 e = .missing ↔ gap check_677d81819e91_48 e :=
  gap_iff check_677d81819e91_48 e
example : tests check_677d81819e91_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第四十七条（节选）　市、辖市（区）人民政府应当设立电梯安全应急救援专项资金，
建立或设立事项
-/
def check_31a59af7b458_47 : Rule := ⟨.establish, "市、辖市（区）人民政府", "电梯安全应急救援专项资金"⟩
theorem rule_31a59af7b458_47 (e : Evidence) :
    review check_31a59af7b458_47 e = .missing ↔ gap check_31a59af7b458_47 e :=
  gap_iff check_31a59af7b458_47 e
example : tests check_31a59af7b458_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十九条（节选）　市、县级市（区）人民政府应当完善科技成果评价机制，
健全或完善事项
-/
def check_b13862ed2e0b_19 : Rule := ⟨.improve, "市、县级市（区）人民政府", "科技成果评价机制"⟩
theorem rule_b13862ed2e0b_19 (e : Evidence) :
    review check_b13862ed2e0b_19 e = .missing ↔ gap check_b13862ed2e0b_19 e :=
  gap_iff check_b13862ed2e0b_19 e
example : tests check_b13862ed2e0b_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十三条（节选）　市、县级市（区）人民政府及其有关部门应当完善科技型中小微企业服务体系，
健全或完善事项
-/
def check_b13862ed2e0b_23 : Rule := ⟨.improve, "市、县级市（区）人民政府及其有关部门", "科技型中小微企业服务体系"⟩
theorem rule_b13862ed2e0b_23 (e : Evidence) :
    review check_b13862ed2e0b_23 e = .missing ↔ gap check_b13862ed2e0b_23 e :=
  gap_iff check_b13862ed2e0b_23 e
example : tests check_b13862ed2e0b_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十四条（节选）　市、县级市（区）人民政府应当建立完善支持产学研合作的机制，
建立与健全事项
-/
def check_b13862ed2e0b_24 : Rule := ⟨.both, "市、县级市（区）人民政府", "支持产学研合作的机制"⟩
theorem rule_b13862ed2e0b_24 (e : Evidence) :
    review check_b13862ed2e0b_24 e = .missing ↔ gap check_b13862ed2e0b_24 e :=
  gap_iff check_b13862ed2e0b_24 e
example : tests check_b13862ed2e0b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十五条（节选）　市、县级市（区）人民政府应当建立符合人才成长规律长期稳定的青年科技人才支持和培养机制。
建立或设立事项
-/
def check_b13862ed2e0b_35 : Rule := ⟨.establish, "市、县级市（区）人民政府", "符合人才成长规律长期稳定的青年科技人才支持和培养机制"⟩
theorem rule_b13862ed2e0b_35 (e : Evidence) :
    review check_b13862ed2e0b_35 e = .missing ↔ gap check_b13862ed2e0b_35 e :=
  gap_iff check_b13862ed2e0b_35 e
example : tests check_b13862ed2e0b_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当完善一站式人才服务平台，
健全或完善事项
-/
def check_b13862ed2e0b_42 : Rule := ⟨.improve, "市、县级市（区）人民政府", "一站式人才服务平台"⟩
theorem rule_b13862ed2e0b_42 (e : Evidence) :
    review check_b13862ed2e0b_42 e = .missing ↔ gap check_b13862ed2e0b_42 e :=
  gap_iff check_b13862ed2e0b_42 e
example : tests check_b13862ed2e0b_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十五条（节选）　市人民政府应当建立完善工作推进机制，
建立与健全事项
-/
def check_b13862ed2e0b_45 : Rule := ⟨.both, "市人民政府", "工作推进机制"⟩
theorem rule_b13862ed2e0b_45 (e : Evidence) :
    review check_b13862ed2e0b_45 e = .missing ↔ gap check_b13862ed2e0b_45 e :=
  gap_iff check_b13862ed2e0b_45 e
example : tests check_b13862ed2e0b_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十三条（节选）　市、县级市（区）人民政府应当建立健全科技信贷风险分担和补偿机制。
建立与健全事项
-/
def check_b13862ed2e0b_53 : Rule := ⟨.both, "市、县级市（区）人民政府", "科技信贷风险分担和补偿机制"⟩
theorem rule_b13862ed2e0b_53 (e : Evidence) :
    review check_b13862ed2e0b_53 e = .missing ↔ gap check_b13862ed2e0b_53 e :=
  gap_iff check_b13862ed2e0b_53 e
example : tests check_b13862ed2e0b_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十六条（节选）　市人民政府及其有关部门应当建立科技创新金融服务平台，
建立或设立事项
-/
def check_b13862ed2e0b_56 : Rule := ⟨.establish, "市人民政府及其有关部门", "科技创新金融服务平台"⟩
theorem rule_b13862ed2e0b_56 (e : Evidence) :
    review check_b13862ed2e0b_56 e = .missing ↔ gap check_b13862ed2e0b_56 e :=
  gap_iff check_b13862ed2e0b_56 e
example : tests check_b13862ed2e0b_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第七十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_b13862ed2e0b_71 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门", "畅通有效的政企沟通机制"⟩
theorem rule_b13862ed2e0b_71 (e : Evidence) :
    review check_b13862ed2e0b_71 e = .missing ↔ gap check_b13862ed2e0b_71 e :=
  gap_iff check_b13862ed2e0b_71 e
example : tests check_b13862ed2e0b_71 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第七十四条（节选）　市、县级市（区）人民政府及其有关部门应当建立科技创新容错机制，
建立或设立事项
-/
def check_b13862ed2e0b_74 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门", "科技创新容错机制"⟩
theorem rule_b13862ed2e0b_74 (e : Evidence) :
    review check_b13862ed2e0b_74 e = .missing ↔ gap check_b13862ed2e0b_74 e :=
  gap_iff check_b13862ed2e0b_74 e
example : tests check_b13862ed2e0b_74 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第十五条（节选）　市、县级市（区）人民政府及其有关部门和镇人民政府（街道办事处）、园区管理机构应当建立租赁厂房信息共享机制，
建立或设立事项
-/
def check_ea3d823dac28_15 : Rule := ⟨.establish, "市、县级市（区）人民政府及其有关部门和镇人民政府（街道办事处）、园区管理机构", "租赁厂房信息共享机制"⟩
theorem rule_ea3d823dac28_15 (e : Evidence) :
    review check_ea3d823dac28_15 e = .missing ↔ gap check_ea3d823dac28_15 e :=
  gap_iff check_ea3d823dac28_15 e
example : tests check_ea3d823dac28_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第二十一条（节选）　在控制保护区内进行第二十条所列活动，轨道交通经营单位认为作业可能危害轨道交通设施安全的，建设（作业）单位应当制定轨道交通设施保护方案，
制定文件
-/
def check_29712bb6cde3_21 : Rule := ⟨.formulate, "在控制保护区内进行第二十条所列活动，轨道交通经营单位认为作业可能危害轨道交通设施安全的，建设（作业）单位", "轨道交通设施保护方案"⟩
theorem rule_29712bb6cde3_21 (e : Evidence) :
    review check_29712bb6cde3_21 e = .missing ↔ gap check_29712bb6cde3_21 e :=
  gap_iff check_29712bb6cde3_21 e
example : tests check_29712bb6cde3_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六条（节选）　学校应当建立道路交通安全相关管理制度，
建立或设立事项
-/
def check_924585373bff_6 : Rule := ⟨.establish, "学校", "道路交通安全相关管理制度"⟩
theorem rule_924585373bff_6 (e : Evidence) :
    review check_924585373bff_6 e = .missing ↔ gap check_924585373bff_6 e :=
  gap_iff check_924585373bff_6 e
example : tests check_924585373bff_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第十条（节选）　新建、改建和扩建道路，道路建设单位应当编制道路交通组织设计方案。
编制文件
-/
def check_924585373bff_10 : Rule := ⟨.compile, "新建、改建和扩建道路，道路建设单位", "道路交通组织设计方案"⟩
theorem rule_924585373bff_10 (e : Evidence) :
    review check_924585373bff_10 e = .missing ↔ gap check_924585373bff_10 e :=
  gap_iff check_924585373bff_10 e
example : tests check_924585373bff_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十四条（节选）　公安机关交通管理、交通运输、城市管理、应急管理等主管部门应当建立道路交通安全管理信息共享机制。
建立或设立事项
-/
def check_924585373bff_54 : Rule := ⟨.establish, "公安机关交通管理、交通运输、城市管理、应急管理等主管部门", "道路交通安全管理信息共享机制"⟩
theorem rule_924585373bff_54 (e : Evidence) :
    review check_924585373bff_54 e = .missing ↔ gap check_924585373bff_54 e :=
  gap_iff check_924585373bff_54 e
example : tests check_924585373bff_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十四条（节选）　市、县级市（区）人民政府应当将锡剧惠民演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_ed37d0668b9d_14 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县级市（区）人民政府", "锡剧惠民演出"⟩
theorem rule_ed37d0668b9d_14 (e : Evidence) :
    review check_ed37d0668b9d_14 e = .missing ↔ gap check_ed37d0668b9d_14 e :=
  gap_iff check_ed37d0668b9d_14 e
example : tests check_ed37d0668b9d_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
