import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第五条（节选）　市和区、县（市）人民政府应当把历史文化名城保护纳入本级经济和社会发展规划；
纳入或列入事项
-/
def check_cdd50cb917f6_5 : Rule := ⟨.includeIn "本级经济和社会发展规划", "市和区、县（市）人民政府", "历史文化名城保护"⟩
theorem rule_cdd50cb917f6_5 (e : Evidence) :
    review check_cdd50cb917f6_5 e = .missing ↔ gap check_cdd50cb917f6_5 e :=
  gap_iff check_cdd50cb917f6_5 e
example : tests check_cdd50cb917f6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第四条（节选）　市和区、县（市）人民政府应当将实施义务教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2f77d31f0e78_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "实施义务教育"⟩
theorem rule_2f77d31f0e78_4 (e : Evidence) :
    review check_2f77d31f0e78_4 e = .missing ↔ gap check_2f77d31f0e78_4 e :=
  gap_iff check_2f77d31f0e78_4 e
example : tests check_2f77d31f0e78_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第五条（节选）　市和区、县（市）人民政府应当将义务教育经费纳入财政预算，
纳入或列入事项
-/
def check_2f77d31f0e78_5 : Rule := ⟨.includeIn "财政预算", "市和区、县（市）人民政府", "义务教育经费"⟩
theorem rule_2f77d31f0e78_5 (e : Evidence) :
    review check_2f77d31f0e78_5 e = .missing ↔ gap check_2f77d31f0e78_5 e :=
  gap_iff check_2f77d31f0e78_5 e
example : tests check_2f77d31f0e78_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第六条（节选）　市和区、县（市）人民政府应当建立义务教育经费审计制度，
建立或设立事项
-/
def check_2f77d31f0e78_6 : Rule := ⟨.establish, "市和区、县（市）人民政府", "义务教育经费审计制度"⟩
theorem rule_2f77d31f0e78_6 (e : Evidence) :
    review check_2f77d31f0e78_6 e = .missing ↔ gap check_2f77d31f0e78_6 e :=
  gap_iff check_2f77d31f0e78_6 e
example : tests check_2f77d31f0e78_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十条（节选）　市和区、县（市）人力资源和社会保障主管部门应当建立健全人力资源服务体制机制；
建立与健全事项
-/
def check_1374f146715e_20 : Rule := ⟨.both, "市和区、县（市）人力资源和社会保障主管部门", "人力资源服务体制机制"⟩
theorem rule_1374f146715e_20 (e : Evidence) :
    review check_1374f146715e_20 e = .missing ↔ gap check_1374f146715e_20 e :=
  gap_iff check_1374f146715e_20 e
example : tests check_1374f146715e_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十三条（节选）　本市应当建立健全外商投资服务体系，
建立与健全事项
-/
def check_1374f146715e_23 : Rule := ⟨.both, "本市", "外商投资服务体系"⟩
theorem rule_1374f146715e_23 (e : Evidence) :
    review check_1374f146715e_23 e = .missing ↔ gap check_1374f146715e_23 e :=
  gap_iff check_1374f146715e_23 e
example : tests check_1374f146715e_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十五条（节选）　市和区、县（市）有关主管部门应当建立政务服务事项容缺受理服务机制，
建立或设立事项
-/
def check_1374f146715e_35 : Rule := ⟨.establish, "市和区、县（市）有关主管部门", "政务服务事项容缺受理服务机制"⟩
theorem rule_1374f146715e_35 (e : Evidence) :
    review check_1374f146715e_35 e = .missing ↔ gap check_1374f146715e_35 e :=
  gap_iff check_1374f146715e_35 e
example : tests check_1374f146715e_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十五条（节选）　市和区、县（市）人民政府及其有关主管部门应当建立健全有关营商环境的举报投诉制度，
建立与健全事项
-/
def check_1374f146715e_45 : Rule := ⟨.both, "市和区、县（市）人民政府及其有关主管部门", "有关营商环境的举报投诉制度"⟩
theorem rule_1374f146715e_45 (e : Evidence) :
    review check_1374f146715e_45 e = .missing ↔ gap check_1374f146715e_45 e :=
  gap_iff check_1374f146715e_45 e
example : tests check_1374f146715e_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十六条（节选）　市和区、县（市）营商环境建设主管部门应当建立营商环境监督员制度，
建立或设立事项
-/
def check_1374f146715e_46 : Rule := ⟨.establish, "市和区、县（市）营商环境建设主管部门", "营商环境监督员制度"⟩
theorem rule_1374f146715e_46 (e : Evidence) :
    review check_1374f146715e_46 e = .missing ↔ gap check_1374f146715e_46 e :=
  gap_iff check_1374f146715e_46 e
example : tests check_1374f146715e_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十八条（节选）　市和区、县（市）人民政府及其有关主管部门应当编制监管事项清单，
编制文件
-/
def check_1374f146715e_48 : Rule := ⟨.compile, "市和区、县（市）人民政府及其有关主管部门", "监管事项清单"⟩
theorem rule_1374f146715e_48 (e : Evidence) :
    review check_1374f146715e_48 e = .missing ↔ gap check_1374f146715e_48 e :=
  gap_iff check_1374f146715e_48 e
example : tests check_1374f146715e_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第四十九条（节选）　市和区、县（市）人民政府及其有关主管部门应当完善包容审慎监管机制，
健全或完善事项
-/
def check_1374f146715e_49 : Rule := ⟨.improve, "市和区、县（市）人民政府及其有关主管部门", "包容审慎监管机制"⟩
theorem rule_1374f146715e_49 (e : Evidence) :
    review check_1374f146715e_49 e = .missing ↔ gap check_1374f146715e_49 e :=
  gap_iff check_1374f146715e_49 e
example : tests check_1374f146715e_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十二条（节选）　市和区、县（市）人民政府及其有关主管部门应当完善知识产权保护机制，
健全或完善事项
-/
def check_1374f146715e_52 : Rule := ⟨.improve, "市和区、县（市）人民政府及其有关主管部门", "知识产权保护机制"⟩
theorem rule_1374f146715e_52 (e : Evidence) :
    review check_1374f146715e_52 e = .missing ↔ gap check_1374f146715e_52 e :=
  gap_iff check_1374f146715e_52 e
example : tests check_1374f146715e_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十六条（节选）　市和区、县（市）有关主管部门以及人民法院、人民检察院、仲裁机构等单位应当建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制，
建立或设立事项
-/
def check_1374f146715e_56 : Rule := ⟨.establish, "市和区、县（市）有关主管部门以及人民法院、人民检察院、仲裁机构等单位", "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接的多元化纠纷解决机制"⟩
theorem rule_1374f146715e_56 (e : Evidence) :
    review check_1374f146715e_56 e = .missing ↔ gap check_1374f146715e_56 e :=
  gap_iff check_1374f146715e_56 e
example : tests check_1374f146715e_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三条（节选）　市和区、县（市）人民政府应当将中小企业发展纳入本行政区域内的国民经济和社会发展规划，
纳入或列入事项
-/
def check_47043b4c55d2_3 : Rule := ⟨.includeIn "本行政区域内的国民经济和社会发展规划", "市和区、县（市）人民政府", "中小企业发展"⟩
theorem rule_47043b4c55d2_3 (e : Evidence) :
    review check_47043b4c55d2_3 e = .missing ↔ gap check_47043b4c55d2_3 e :=
  gap_iff check_47043b4c55d2_3 e
example : tests check_47043b4c55d2_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十二条（节选）　市和区、县（市）人民政府应当建立金融机构与中小企业沟通协调制度。
建立或设立事项
-/
def check_47043b4c55d2_12 : Rule := ⟨.establish, "市和区、县（市）人民政府", "金融机构与中小企业沟通协调制度"⟩
theorem rule_47043b4c55d2_12 (e : Evidence) :
    review check_47043b4c55d2_12 e = .missing ↔ gap check_47043b4c55d2_12 e :=
  gap_iff check_47043b4c55d2_12 e
example : tests check_47043b4c55d2_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十三条（节选）　市和区、县（市）人民政府应当建立和完善中小企业服务机构，
建立与健全事项
-/
def check_47043b4c55d2_33 : Rule := ⟨.both, "市和区、县（市）人民政府", "中小企业服务机构"⟩
theorem rule_47043b4c55d2_33 (e : Evidence) :
    review check_47043b4c55d2_33 e = .missing ↔ gap check_47043b4c55d2_33 e :=
  gap_iff check_47043b4c55d2_33 e
example : tests check_47043b4c55d2_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十四条（节选）　市和区、县（市）人民政府及其有关部门应当建立中小企业高层次人才信息库和人才培训制度，
建立或设立事项
-/
def check_47043b4c55d2_34 : Rule := ⟨.establish, "市和区、县（市）人民政府及其有关部门", "中小企业高层次人才信息库和人才培训制度"⟩
theorem rule_47043b4c55d2_34 (e : Evidence) :
    review check_47043b4c55d2_34 e = .missing ↔ gap check_47043b4c55d2_34 e :=
  gap_iff check_47043b4c55d2_34 e
example : tests check_47043b4c55d2_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第五条（节选）　市和区、县（市）人民政府应当将公共体育设施建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e2642e249346_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和区、县（市）人民政府", "公共体育设施建设"⟩
theorem rule_e2642e249346_5 (e : Evidence) :
    review check_e2642e249346_5 e = .missing ↔ gap check_e2642e249346_5 e :=
  gap_iff check_e2642e249346_5 e
example : tests check_e2642e249346_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第六条（节选）　市和区、县（市）人民政府应当将再生资源回收利用工作纳入本地区国民经济和社会发展规划，
纳入或列入事项
-/
def check_66861cdfde92_6 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划", "市和区、县（市）人民政府", "再生资源回收利用工作"⟩
theorem rule_66861cdfde92_6 (e : Evidence) :
    review check_66861cdfde92_6 e = .missing ↔ gap check_66861cdfde92_6 e :=
  gap_iff check_66861cdfde92_6 e
example : tests check_66861cdfde92_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十八条（节选）　市和区、县（市）人民政府应当将农田水利设施建设、运行、维护等方面所需政府投入资金纳入本级财政预算。
纳入或列入事项
-/
def check_3bf5821a4a0a_18 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "农田水利设施建设、运行、维护等方面所需政府投入资金"⟩
theorem rule_3bf5821a4a0a_18 (e : Evidence) :
    review check_3bf5821a4a0a_18 e = .missing ↔ gap check_3bf5821a4a0a_18 e :=
  gap_iff check_3bf5821a4a0a_18 e
example : tests check_3bf5821a4a0a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十九条（节选）　起草地方性法规草案，起草单位应当建立工作责任制度。
建立或设立事项
-/
def check_cbc36c1f145c_19 : Rule := ⟨.establish, "起草地方性法规草案，起草单位", "工作责任制度"⟩
theorem rule_cbc36c1f145c_19 (e : Evidence) :
    review check_cbc36c1f145c_19 e = .missing ↔ gap check_cbc36c1f145c_19 e :=
  gap_iff check_cbc36c1f145c_19 e
example : tests check_cbc36c1f145c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十条（节选）　市人民政府对于需要进行调整的计划，应当编制调整方案。
编制文件
-/
def check_aec289d514b4_10 : Rule := ⟨.compile, "市人民政府对于需要进行调整的计划，", "调整方案"⟩
theorem rule_aec289d514b4_10 (e : Evidence) :
    review check_aec289d514b4_10 e = .missing ↔ gap check_aec289d514b4_10 e :=
  gap_iff check_aec289d514b4_10 e
example : tests check_aec289d514b4_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十六条（节选）　市建设、交通、公安等主管部门应当将地铁建设安全、运营安全纳入重点指导、监督和检查范围，
纳入或列入事项
-/
def check_7cf88e5d32b3_36 : Rule := ⟨.includeIn "重点指导、监督和检查范围", "市建设、交通、公安等主管部门", "地铁建设安全、运营安全"⟩
theorem rule_7cf88e5d32b3_36 (e : Evidence) :
    review check_7cf88e5d32b3_36 e = .missing ↔ gap check_7cf88e5d32b3_36 e :=
  gap_iff check_7cf88e5d32b3_36 e
example : tests check_7cf88e5d32b3_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十四条（节选）　地铁建设单位、运营单位应当制定地铁建设、运营突发事件应急处置方案，
制定文件
-/
def check_7cf88e5d32b3_44 : Rule := ⟨.formulate, "地铁建设单位、运营单位", "地铁建设、运营突发事件应急处置方案"⟩
theorem rule_7cf88e5d32b3_44 (e : Evidence) :
    review check_7cf88e5d32b3_44 e = .missing ↔ gap check_7cf88e5d32b3_44 e :=
  gap_iff check_7cf88e5d32b3_44 e
example : tests check_7cf88e5d32b3_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十七条（节选）　市和区、县（市）以及乡、镇人民政府和城乡规划主管部门应当建立城乡规划工作的公众参与制度。
建立或设立事项
-/
def check_3b41a35a9a30_37 : Rule := ⟨.establish, "市和区、县（市）以及乡、镇人民政府和城乡规划主管部门", "城乡规划工作的公众参与制度"⟩
theorem rule_3b41a35a9a30_37 (e : Evidence) :
    review check_3b41a35a9a30_37 e = .missing ↔ gap check_3b41a35a9a30_37 e :=
  gap_iff check_3b41a35a9a30_37 e
example : tests check_3b41a35a9a30_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十条（节选）　市城市供水主管部门、城市管理综合行政执法部门和城市公共供水单位，应当建立日常巡查制度，
建立或设立事项
-/
def check_f2d8f4d6441a_30 : Rule := ⟨.establish, "市城市供水主管部门、城市管理综合行政执法部门和城市公共供水单位，", "日常巡查制度"⟩
theorem rule_f2d8f4d6441a_30 (e : Evidence) :
    review check_f2d8f4d6441a_30 e = .missing ↔ gap check_f2d8f4d6441a_30 e :=
  gap_iff check_f2d8f4d6441a_30 e
example : tests check_f2d8f4d6441a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三十二条（节选）　城市地下空间建设项目的所有人、使用人以及其他负有管理维护责任的单位和个人，应当制定突发事件应急预案，
制定文件
-/
def check_bb6f50f8b131_32 : Rule := ⟨.formulate, "城市地下空间建设项目的所有人、使用人以及其他负有管理维护责任的单位和个人，", "突发事件应急预案"⟩
theorem rule_bb6f50f8b131_32 (e : Evidence) :
    review check_bb6f50f8b131_32 e = .missing ↔ gap check_bb6f50f8b131_32 e :=
  gap_iff check_bb6f50f8b131_32 e
example : tests check_bb6f50f8b131_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十三条（节选）　市容和环境卫生主管部门应当制定公共信息栏设置的规划和标准。
制定文件
-/
def check_2f130a0cf90e_23 : Rule := ⟨.formulate, "市容和环境卫生主管部门", "公共信息栏设置的规划和标准"⟩
theorem rule_2f130a0cf90e_23 (e : Evidence) :
    review check_2f130a0cf90e_23 e = .missing ↔ gap check_2f130a0cf90e_23 e :=
  gap_iff check_2f130a0cf90e_23 e
example : tests check_2f130a0cf90e_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第六十六条（节选）　市容和环境卫生主管部门与行政执法部门应当建立工作联系制度，
建立或设立事项
-/
def check_2f130a0cf90e_66 : Rule := ⟨.establish, "市容和环境卫生主管部门与行政执法部门", "工作联系制度"⟩
theorem rule_2f130a0cf90e_66 (e : Evidence) :
    review check_2f130a0cf90e_66 e = .missing ↔ gap check_2f130a0cf90e_66 e :=
  gap_iff check_2f130a0cf90e_66 e
example : tests check_2f130a0cf90e_66 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十条（节选）　建设系统各专业部门，应当建立健全城建档案管理制度，
建立与健全事项
-/
def check_0567c9cbefc0_10 : Rule := ⟨.both, "建设系统各专业部门，", "城建档案管理制度"⟩
theorem rule_0567c9cbefc0_10 (e : Evidence) :
    review check_0567c9cbefc0_10 e = .missing ↔ gap check_0567c9cbefc0_10 e :=
  gap_iff check_0567c9cbefc0_10 e
example : tests check_0567c9cbefc0_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十二条（节选）　市和区、县（市）人民政府应当将城建档案信息化建设纳入信息化发展规划，
纳入或列入事项
-/
def check_0567c9cbefc0_32 : Rule := ⟨.includeIn "信息化发展规划", "市和区、县（市）人民政府", "城建档案信息化建设"⟩
theorem rule_0567c9cbefc0_32 (e : Evidence) :
    review check_0567c9cbefc0_32 e = .missing ↔ gap check_0567c9cbefc0_32 e :=
  gap_iff check_0567c9cbefc0_32 e
example : tests check_0567c9cbefc0_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第五条（节选）　市和区、县（市）人民政府应当将城市社区建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d4a0d6f40023_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "城市社区建设"⟩
theorem rule_d4a0d6f40023_5 (e : Evidence) :
    review check_d4a0d6f40023_5 e = .missing ↔ gap check_d4a0d6f40023_5 e :=
  gap_iff check_d4a0d6f40023_5 e
example : tests check_d4a0d6f40023_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十一条（节选）　市和区、县（市）人民政府应当将城市社区综合服务设施建设纳入国土空间规划，
纳入或列入事项
-/
def check_d4a0d6f40023_11 : Rule := ⟨.includeIn "国土空间规划", "市和区、县（市）人民政府", "城市社区综合服务设施建设"⟩
theorem rule_d4a0d6f40023_11 (e : Evidence) :
    review check_d4a0d6f40023_11 e = .missing ↔ gap check_d4a0d6f40023_11 e :=
  gap_iff check_d4a0d6f40023_11 e
example : tests check_d4a0d6f40023_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十七条（节选）　区、县（市）人民政府以及街道办事处应当完善应急队伍运行机制，
健全或完善事项
-/
def check_d4a0d6f40023_27 : Rule := ⟨.improve, "区、县（市）人民政府以及街道办事处", "应急队伍运行机制"⟩
theorem rule_d4a0d6f40023_27 (e : Evidence) :
    review check_d4a0d6f40023_27 e = .missing ↔ gap check_d4a0d6f40023_27 e :=
  gap_iff check_d4a0d6f40023_27 e
example : tests check_d4a0d6f40023_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三十七条（节选）　市和区、县（市）城市绿化主管部门应当建立健全城市绿化管理信息系统，
建立与健全事项
-/
def check_a1efe5e31b9a_37 : Rule := ⟨.both, "市和区、县（市）城市绿化主管部门", "城市绿化管理信息系统"⟩
theorem rule_a1efe5e31b9a_37 (e : Evidence) :
    review check_a1efe5e31b9a_37 e = .missing ↔ gap check_a1efe5e31b9a_37 e :=
  gap_iff check_a1efe5e31b9a_37 e
example : tests check_a1efe5e31b9a_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当建立政府统筹、部门协同、信息共享、一个窗口受理、一张表单申报、并联审批、注重监管、绩效评估的建设项目审批管理机制。
建立或设立事项
-/
def check_0126f2501054_24 : Rule := ⟨.establish, "市和区、县（市）人民政府", "政府统筹、部门协同、信息共享、一个窗口受理、一张表单申报、并联审批、注重监管、绩效评估的建设项目审批管理机制"⟩
theorem rule_0126f2501054_24 (e : Evidence) :
    review check_0126f2501054_24 e = .missing ↔ gap check_0126f2501054_24 e :=
  gap_iff check_0126f2501054_24 e
example : tests check_0126f2501054_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第三十二条（节选）　审批部门应当编制随机抽查事项清单，
编制文件
-/
def check_0126f2501054_32 : Rule := ⟨.compile, "审批部门", "随机抽查事项清单"⟩
theorem rule_0126f2501054_32 (e : Evidence) :
    review check_0126f2501054_32 e = .missing ↔ gap check_0126f2501054_32 e :=
  gap_iff check_0126f2501054_32 e
example : tests check_0126f2501054_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十条（节选）　市和区、县（市）人民政府应当将大气环境质量改善目标、大气污染防治重点任务完成情况纳入考核内容，
纳入或列入事项
-/
def check_98dd6e7f29af_20 : Rule := ⟨.includeIn "考核内容", "市和区、县（市）人民政府", "大气环境质量改善目标、大气污染防治重点任务完成情况"⟩
theorem rule_98dd6e7f29af_20 (e : Evidence) :
    review check_98dd6e7f29af_20 e = .missing ↔ gap check_98dd6e7f29af_20 e :=
  gap_iff check_98dd6e7f29af_20 e
example : tests check_98dd6e7f29af_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当建立实施非道路移动机械编码登记制度，
建立或设立事项
-/
def check_98dd6e7f29af_31 : Rule := ⟨.establish, "市和区、县（市）人民政府", "实施非道路移动机械编码登记制度"⟩
theorem rule_98dd6e7f29af_31 (e : Evidence) :
    review check_98dd6e7f29af_31 e = .missing ↔ gap check_98dd6e7f29af_31 e :=
  gap_iff check_98dd6e7f29af_31 e
example : tests check_98dd6e7f29af_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第六条（节选）　市和区、县（市）人民政府应当将幼儿园布局纳入城乡规划，
纳入或列入事项
-/
def check_7cc8d1f1f843_6 : Rule := ⟨.includeIn "城乡规划", "市和区、县（市）人民政府", "幼儿园布局"⟩
theorem rule_7cc8d1f1f843_6 (e : Evidence) :
    review check_7cc8d1f1f843_6 e = .missing ↔ gap check_7cc8d1f1f843_6 e :=
  gap_iff check_7cc8d1f1f843_6 e
example : tests check_7cc8d1f1f843_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当将学前教育经费纳入本级财政预算。
纳入或列入事项
-/
def check_7cc8d1f1f843_24 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "学前教育经费"⟩
theorem rule_7cc8d1f1f843_24 (e : Evidence) :
    review check_7cc8d1f1f843_24 e = .missing ↔ gap check_7cc8d1f1f843_24 e :=
  gap_iff check_7cc8d1f1f843_24 e
example : tests check_7cc8d1f1f843_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十八条（节选）　市和区、县（市）人民政府应当建立学前教育督导工作制度，
建立或设立事项
-/
def check_7cc8d1f1f843_28 : Rule := ⟨.establish, "市和区、县（市）人民政府", "学前教育督导工作制度"⟩
theorem rule_7cc8d1f1f843_28 (e : Evidence) :
    review check_7cc8d1f1f843_28 e = .missing ↔ gap check_7cc8d1f1f843_28 e :=
  gap_iff check_7cc8d1f1f843_28 e
example : tests check_7cc8d1f1f843_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十九条（节选）　市和区、县（市）教育行政部门应当建立幼儿园质量评估监测体系和分级管理制度，
建立或设立事项
-/
def check_7cc8d1f1f843_29 : Rule := ⟨.establish, "市和区、县（市）教育行政部门", "幼儿园质量评估监测体系和分级管理制度"⟩
theorem rule_7cc8d1f1f843_29 (e : Evidence) :
    review check_7cc8d1f1f843_29 e = .missing ↔ gap check_7cc8d1f1f843_29 e :=
  gap_iff check_7cc8d1f1f843_29 e
example : tests check_7cc8d1f1f843_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十条（节选）　市和区、县（市）教育行政部门应当建立幼儿园教师培训制度，
建立或设立事项
-/
def check_7cc8d1f1f843_30 : Rule := ⟨.establish, "市和区、县（市）教育行政部门", "幼儿园教师培训制度"⟩
theorem rule_7cc8d1f1f843_30 (e : Evidence) :
    review check_7cc8d1f1f843_30 e = .missing ↔ gap check_7cc8d1f1f843_30 e :=
  gap_iff check_7cc8d1f1f843_30 e
example : tests check_7cc8d1f1f843_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第七条（节选）　市和区、县（市）人民政府应当建立和完善安全生产责任制度和考核制度。
建立与健全事项
-/
def check_0d54bd2d8dd6_7 : Rule := ⟨.both, "市和区、县（市）人民政府", "安全生产责任制度和考核制度"⟩
theorem rule_0d54bd2d8dd6_7 (e : Evidence) :
    review check_0d54bd2d8dd6_7 e = .missing ↔ gap check_0d54bd2d8dd6_7 e :=
  gap_iff check_0d54bd2d8dd6_7 e
example : tests check_0d54bd2d8dd6_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第八条（节选）　市和区、县（市）人民政府应当建立健全安全生产工作协调机制，
建立与健全事项
-/
def check_0d54bd2d8dd6_8 : Rule := ⟨.both, "市和区、县（市）人民政府", "安全生产工作协调机制"⟩
theorem rule_0d54bd2d8dd6_8 (e : Evidence) :
    review check_0d54bd2d8dd6_8 e = .missing ↔ gap check_0d54bd2d8dd6_8 e :=
  gap_iff check_0d54bd2d8dd6_8 e
example : tests check_0d54bd2d8dd6_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十二条（节选）　市和区、县（市）人民政府应当将安全生产专业技术服务纳入现代服务业发展规划，
纳入或列入事项
-/
def check_0d54bd2d8dd6_12 : Rule := ⟨.includeIn "现代服务业发展规划", "市和区、县（市）人民政府", "安全生产专业技术服务"⟩
theorem rule_0d54bd2d8dd6_12 (e : Evidence) :
    review check_0d54bd2d8dd6_12 e = .missing ↔ gap check_0d54bd2d8dd6_12 e :=
  gap_iff check_0d54bd2d8dd6_12 e
example : tests check_0d54bd2d8dd6_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十六条（节选）　生产经营单位应当建立安全生产的投入保障、宣传教育和培训、安全风险分级管控、事故隐患排查治理、应急救援、危险作业管理、变更管理、发包（出租）管理等安全生产规章制度，
建立或设立事项
-/
def check_0d54bd2d8dd6_16 : Rule := ⟨.establish, "生产经营单位", "安全生产的投入保障、宣传教育和培训、安全风险分级管控、事故隐患排查治理、应急救援、危险作业管理、变更管理、发包（出租）管理等安全生产规章制度"⟩
theorem rule_0d54bd2d8dd6_16 (e : Evidence) :
    review check_0d54bd2d8dd6_16 e = .missing ↔ gap check_0d54bd2d8dd6_16 e :=
  gap_iff check_0d54bd2d8dd6_16 e
example : tests check_0d54bd2d8dd6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十二条（节选）　市和区、县（市）文化旅游主管部门应当完善覆盖城乡的公共文化设施网络，
健全或完善事项
-/
def check_cc39fc899056_22 : Rule := ⟨.improve, "市和区、县（市）文化旅游主管部门", "覆盖城乡的公共文化设施网络"⟩
theorem rule_cc39fc899056_22 (e : Evidence) :
    review check_cc39fc899056_22 e = .missing ↔ gap check_cc39fc899056_22 e :=
  gap_iff check_cc39fc899056_22 e
example : tests check_cc39fc899056_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十五条（节选）　市和区、县（市）民政部门应当制定居家养老服务行业的相关制度；
制定文件
-/
def check_cc39fc899056_25 : Rule := ⟨.formulate, "市和区、县（市）民政部门", "居家养老服务行业的相关制度"⟩
theorem rule_cc39fc899056_25 (e : Evidence) :
    review check_cc39fc899056_25 e = .missing ↔ gap check_cc39fc899056_25 e :=
  gap_iff check_cc39fc899056_25 e
example : tests check_cc39fc899056_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第四条（节选）　市和区、县（市）建设主管部门应当建立市政工程项目信息管理制度，
建立或设立事项
-/
def check_62c7126ac2c4_4 : Rule := ⟨.establish, "市和区、县（市）建设主管部门", "市政工程项目信息管理制度"⟩
theorem rule_62c7126ac2c4_4 (e : Evidence) :
    review check_62c7126ac2c4_4 e = .missing ↔ gap check_62c7126ac2c4_4 e :=
  gap_iff check_62c7126ac2c4_4 e
example : tests check_62c7126ac2c4_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十四条（节选）　施工单位对市政工程施工质量负责，应当建立健全市政工程质量管理制度和质量保证体系。
建立与健全事项
-/
def check_62c7126ac2c4_14 : Rule := ⟨.both, "施工单位对市政工程施工质量负责，", "市政工程质量管理制度和质量保证体系"⟩
theorem rule_62c7126ac2c4_14 (e : Evidence) :
    review check_62c7126ac2c4_14 e = .missing ↔ gap check_62c7126ac2c4_14 e :=
  gap_iff check_62c7126ac2c4_14 e
example : tests check_62c7126ac2c4_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十四条（节选）　市和区、县（市）建设主管部门以及其他有关部门应当完善市政工程质量投诉和纠纷协调处理机制，
健全或完善事项
-/
def check_62c7126ac2c4_24 : Rule := ⟨.improve, "市和区、县（市）建设主管部门以及其他有关部门", "市政工程质量投诉和纠纷协调处理机制"⟩
theorem rule_62c7126ac2c4_24 (e : Evidence) :
    review check_62c7126ac2c4_24 e = .missing ↔ gap check_62c7126ac2c4_24 e :=
  gap_iff check_62c7126ac2c4_24 e
example : tests check_62c7126ac2c4_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十九条（节选）　市和区、县（市）建设主管部门应当建立守信激励和失信惩戒机制，
建立或设立事项
-/
def check_8c80b917b285_29 : Rule := ⟨.establish, "市和区、县（市）建设主管部门", "守信激励和失信惩戒机制"⟩
theorem rule_8c80b917b285_29 (e : Evidence) :
    review check_8c80b917b285_29 e = .missing ↔ gap check_8c80b917b285_29 e :=
  gap_iff check_8c80b917b285_29 e
example : tests check_8c80b917b285_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十四条（节选）　市和区、县（市）建设主管部门应当制定建筑市场主体行政检查方案，
制定文件
-/
def check_8c80b917b285_34 : Rule := ⟨.formulate, "市和区、县（市）建设主管部门", "建筑市场主体行政检查方案"⟩
theorem rule_8c80b917b285_34 (e : Evidence) :
    review check_8c80b917b285_34 e = .missing ↔ gap check_8c80b917b285_34 e :=
  gap_iff check_8c80b917b285_34 e
example : tests check_8c80b917b285_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第四条（节选）　市和区、县（市）人民政府应当将政务数据资源共享开放工作所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_b0fc2a046ba2_4 : Rule := ⟨.includeIn "同级财政预算", "市和区、县（市）人民政府", "政务数据资源共享开放工作所需经费"⟩
theorem rule_b0fc2a046ba2_4 (e : Evidence) :
    review check_b0fc2a046ba2_4 e = .missing ↔ gap check_b0fc2a046ba2_4 e :=
  gap_iff check_b0fc2a046ba2_4 e
example : tests check_b0fc2a046ba2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十八条（节选）　市和区、县（市）教育主管部门以及教育机构应当将文明行为教育纳入教育教学内容，
纳入或列入事项
-/
def check_4d4d502c67ce_28 : Rule := ⟨.includeIn "教育教学内容", "市和区、县（市）教育主管部门以及教育机构", "文明行为教育"⟩
theorem rule_4d4d502c67ce_28 (e : Evidence) :
    review check_4d4d502c67ce_28 e = .missing ↔ gap check_4d4d502c67ce_28 e :=
  gap_iff check_4d4d502c67ce_28 e
example : tests check_4d4d502c67ce_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第九条（节选）　市和区、县（市）自然资源主管部门应当编制林地保护利用专项规划，
编制文件
-/
def check_ea5a2d1917e1_9 : Rule := ⟨.compile, "市和区、县（市）自然资源主管部门", "林地保护利用专项规划"⟩
theorem rule_ea5a2d1917e1_9 (e : Evidence) :
    review check_ea5a2d1917e1_9 e = .missing ↔ gap check_ea5a2d1917e1_9 e :=
  gap_iff check_ea5a2d1917e1_9 e
example : tests check_ea5a2d1917e1_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十二条（节选）　市和区、县（市）、乡（镇）人民政府应当将新植林地、未成林造林地的封育抚育、补植补造纳入年度生产计划，
纳入或列入事项
-/
def check_ea5a2d1917e1_12 : Rule := ⟨.includeIn "年度生产计划", "市和区、县（市）、乡（镇）人民政府", "新植林地、未成林造林地的封育抚育、补植补造"⟩
theorem rule_ea5a2d1917e1_12 (e : Evidence) :
    review check_ea5a2d1917e1_12 e = .missing ↔ gap check_ea5a2d1917e1_12 e :=
  gap_iff check_ea5a2d1917e1_12 e
example : tests check_ea5a2d1917e1_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第五条（节选）　市、县（含县级市，下同）、区人民政府领导本行政区域内的档案工作，应当把档案事业的建设列入国民经济和社会发展计划，
纳入或列入事项
-/
def check_f70145dd7620_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（含县级市，下同）、区人民政府领导本行政区域内的档案工作，", "档案事业的建设"⟩
theorem rule_f70145dd7620_5 (e : Evidence) :
    review check_f70145dd7620_5 e = .missing ↔ gap check_f70145dd7620_5 e :=
  gap_iff check_f70145dd7620_5 e
example : tests check_f70145dd7620_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第五条（节选）　市和区、县（市）人民政府应当将残疾人事业所需经费纳入同级财政预算，
纳入或列入事项
-/
def check_b8507bae058c_5 : Rule := ⟨.includeIn "同级财政预算", "市和区、县（市）人民政府", "残疾人事业所需经费"⟩
theorem rule_b8507bae058c_5 (e : Evidence) :
    review check_b8507bae058c_5 e = .missing ↔ gap check_b8507bae058c_5 e :=
  gap_iff check_b8507bae058c_5 e
example : tests check_b8507bae058c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第八条（节选）　市和区、县（市）人民政府应当建立残疾儿童康复救助制度。
建立或设立事项
-/
def check_b8507bae058c_8 : Rule := ⟨.establish, "市和区、县（市）人民政府", "残疾儿童康复救助制度"⟩
theorem rule_b8507bae058c_8 (e : Evidence) :
    review check_b8507bae058c_8 e = .missing ↔ gap check_b8507bae058c_8 e :=
  gap_iff check_b8507bae058c_8 e
example : tests check_b8507bae058c_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十二条（节选）　市和区、县（市）人民政府应当将残疾人教育纳入全民教育发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_b8507bae058c_12 : Rule := ⟨.includeIn "全民教育发展总体规划和教育发展评价考核体系", "市和区、县（市）人民政府", "残疾人教育"⟩
theorem rule_b8507bae058c_12 (e : Evidence) :
    review check_b8507bae058c_12 e = .missing ↔ gap check_b8507bae058c_12 e :=
  gap_iff check_b8507bae058c_12 e
example : tests check_b8507bae058c_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第五条（节选）　市和区、县（市）人民政府应当设立民用建筑节能专项资金，
建立或设立事项
-/
def check_55810b30d087_5 : Rule := ⟨.establish, "市和区、县（市）人民政府", "民用建筑节能专项资金"⟩
theorem rule_55810b30d087_5 (e : Evidence) :
    review check_55810b30d087_5 e = .missing ↔ gap check_55810b30d087_5 e :=
  gap_iff check_55810b30d087_5 e
example : tests check_55810b30d087_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四条（节选）　市和区、县（市）人民政府应当将水环境保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_f52b376657da_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "水环境保护工作"⟩
theorem rule_f52b376657da_4 (e : Evidence) :
    review check_f52b376657da_4 e = .missing ↔ gap check_f52b376657da_4 e :=
  gap_iff check_f52b376657da_4 e
example : tests check_f52b376657da_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五条（节选）　市和区、县（市）人民政府应当建立河（湖、库）长制工作考核机制，
建立或设立事项
-/
def check_f52b376657da_5 : Rule := ⟨.establish, "市和区、县（市）人民政府", "河（湖、库）长制工作考核机制"⟩
theorem rule_f52b376657da_5 (e : Evidence) :
    review check_f52b376657da_5 e = .missing ↔ gap check_f52b376657da_5 e :=
  gap_iff check_f52b376657da_5 e
example : tests check_f52b376657da_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十四条（节选）　市和区、县（市）人民政府应当建立农村生活垃圾污染环境的防治体系，
建立或设立事项
-/
def check_f52b376657da_54 : Rule := ⟨.establish, "市和区、县（市）人民政府", "农村生活垃圾污染环境的防治体系"⟩
theorem rule_f52b376657da_54 (e : Evidence) :
    review check_f52b376657da_54 e = .missing ↔ gap check_f52b376657da_54 e :=
  gap_iff check_f52b376657da_54 e
example : tests check_f52b376657da_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第五条（节选）　市和区、县（市）人民政府是海绵城市建设的责任主体，应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a94f6905ce35_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府是海绵城市建设的责任主体，", "海绵城市建设"⟩
theorem rule_a94f6905ce35_5 (e : Evidence) :
    review check_a94f6905ce35_5 e = .missing ↔ gap check_a94f6905ce35_5 e :=
  gap_iff check_a94f6905ce35_5 e
example : tests check_a94f6905ce35_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十八条（节选）　市和区、县（市）建设主管部门应当将海绵城市建设纳入建设工程质量监督管理范围。
纳入或列入事项
-/
def check_a94f6905ce35_18 : Rule := ⟨.includeIn "建设工程质量监督管理范围", "市和区、县（市）建设主管部门", "海绵城市建设"⟩
theorem rule_a94f6905ce35_18 (e : Evidence) :
    review check_a94f6905ce35_18 e = .missing ↔ gap check_a94f6905ce35_18 e :=
  gap_iff check_a94f6905ce35_18 e
example : tests check_a94f6905ce35_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十一条（节选）　海绵城市设施运行维护单位应当建立健全管理制度，
建立与健全事项
-/
def check_a94f6905ce35_21 : Rule := ⟨.both, "海绵城市设施运行维护单位", "管理制度"⟩
theorem rule_a94f6905ce35_21 (e : Evidence) :
    review check_a94f6905ce35_21 e = .missing ↔ gap check_a94f6905ce35_21 e :=
  gap_iff check_a94f6905ce35_21 e
example : tests check_a94f6905ce35_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十八条（节选）　单位燃气用户应当建立、健全安全管理制度，
建立与健全事项
-/
def check_0c4013472330_28 : Rule := ⟨.both, "单位燃气用户", "安全管理制度"⟩
theorem rule_0c4013472330_28 (e : Evidence) :
    review check_0c4013472330_28 e = .missing ↔ gap check_0c4013472330_28 e :=
  gap_iff check_0c4013472330_28 e
example : tests check_0c4013472330_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第五条（节选）　市和区、县（市）人民政府应当将电梯应急救援纳入本级政府突发事件应急救援体系，
纳入或列入事项
-/
def check_14b30ad9922a_5 : Rule := ⟨.includeIn "本级政府突发事件应急救援体系", "市和区、县（市）人民政府", "电梯应急救援"⟩
theorem rule_14b30ad9922a_5 (e : Evidence) :
    review check_14b30ad9922a_5 e = .missing ↔ gap check_14b30ad9922a_5 e :=
  gap_iff check_14b30ad9922a_5 e
example : tests check_14b30ad9922a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十条（节选）　市和区、县（市）市场监督管理部门应当制定年度电梯安全监督检查计划，
制定文件
-/
def check_14b30ad9922a_30 : Rule := ⟨.formulate, "市和区、县（市）市场监督管理部门", "年度电梯安全监督检查计划"⟩
theorem rule_14b30ad9922a_30 (e : Evidence) :
    review check_14b30ad9922a_30 e = .missing ↔ gap check_14b30ad9922a_30 e :=
  gap_iff check_14b30ad9922a_30 e
example : tests check_14b30ad9922a_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十六条（节选）　市和区、县（市）人民政府应当建立健全住宅电梯综合治理督办制度，
建立与健全事项
-/
def check_14b30ad9922a_36 : Rule := ⟨.both, "市和区、县（市）人民政府", "住宅电梯综合治理督办制度"⟩
theorem rule_14b30ad9922a_36 (e : Evidence) :
    review check_14b30ad9922a_36 e = .missing ↔ gap check_14b30ad9922a_36 e :=
  gap_iff check_14b30ad9922a_36 e
example : tests check_14b30ad9922a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第五条（节选）　市和区、县（市）人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7964b1f8de6f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "社会信用体系建设"⟩
theorem rule_7964b1f8de6f_5 (e : Evidence) :
    review check_7964b1f8de6f_5 e = .missing ↔ gap check_7964b1f8de6f_5 e :=
  gap_iff check_7964b1f8de6f_5 e
example : tests check_7964b1f8de6f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第九条（节选）　市、区、县（市）人民政府应当建立科普工作联席会议制度，
建立或设立事项
-/
def check_8911e70accc4_9 : Rule := ⟨.establish, "市、区、县（市）人民政府", "科普工作联席会议制度"⟩
theorem rule_8911e70accc4_9 (e : Evidence) :
    review check_8911e70accc4_9 e = .missing ↔ gap check_8911e70accc4_9 e :=
  gap_iff check_8911e70accc4_9 e
example : tests check_8911e70accc4_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第七条（节选）　本市应当建立健全科技安全工作机制，
建立与健全事项
-/
def check_c66ead70a2b7_7 : Rule := ⟨.both, "本市", "科技安全工作机制"⟩
theorem rule_c66ead70a2b7_7 (e : Evidence) :
    review check_c66ead70a2b7_7 e = .missing ↔ gap check_c66ead70a2b7_7 e :=
  gap_iff check_c66ead70a2b7_7 e
example : tests check_c66ead70a2b7_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十七条（节选）　对国有企业及其负责人的考核，应当将技术创新投入、创新能力建设、创新成效等情况纳入考核范围。
纳入或列入事项
-/
def check_c66ead70a2b7_27 : Rule := ⟨.includeIn "考核范围", "对国有企业及其负责人的考核，", "技术创新投入、创新能力建设、创新成效等情况"⟩
theorem rule_c66ead70a2b7_27 (e : Evidence) :
    review check_c66ead70a2b7_27 e = .missing ↔ gap check_c66ead70a2b7_27 e :=
  gap_iff check_c66ead70a2b7_27 e
example : tests check_c66ead70a2b7_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当建立多元化、多层次科学技术投入体系，
建立或设立事项
-/
def check_c66ead70a2b7_48 : Rule := ⟨.establish, "市和区、县（市）人民政府", "多元化、多层次科学技术投入体系"⟩
theorem rule_c66ead70a2b7_48 (e : Evidence) :
    review check_c66ead70a2b7_48 e = .missing ↔ gap check_c66ead70a2b7_48 e :=
  gap_iff check_c66ead70a2b7_48 e
example : tests check_c66ead70a2b7_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十九条（节选）　市和区、县（市）人民政府应当建立财政性科学技术资金稳步增长机制，
建立或设立事项
-/
def check_c66ead70a2b7_49 : Rule := ⟨.establish, "市和区、县（市）人民政府", "财政性科学技术资金稳步增长机制"⟩
theorem rule_c66ead70a2b7_49 (e : Evidence) :
    review check_c66ead70a2b7_49 e = .missing ↔ gap check_c66ead70a2b7_49 e :=
  gap_iff check_c66ead70a2b7_49 e
example : tests check_c66ead70a2b7_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十一条（节选）　市和区、县（市）人民政府应当建立支持科学技术进步工作的容错免责机制，
建立或设立事项
-/
def check_c66ead70a2b7_51 : Rule := ⟨.establish, "市和区、县（市）人民政府", "支持科学技术进步工作的容错免责机制"⟩
theorem rule_c66ead70a2b7_51 (e : Evidence) :
    review check_c66ead70a2b7_51 e = .missing ↔ gap check_c66ead70a2b7_51 e :=
  gap_iff check_c66ead70a2b7_51 e
example : tests check_c66ead70a2b7_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第五十三条（节选）　市和区、县（市）人民政府应当完善重大科学技术决策咨询制度。
健全或完善事项
-/
def check_c66ead70a2b7_53 : Rule := ⟨.improve, "市和区、县（市）人民政府", "重大科学技术决策咨询制度"⟩
theorem rule_c66ead70a2b7_53 (e : Evidence) :
    review check_c66ead70a2b7_53 e = .missing ↔ gap check_c66ead70a2b7_53 e :=
  gap_iff check_c66ead70a2b7_53 e
example : tests check_c66ead70a2b7_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第六条（节选）　市和区、县（市）人民政府应当将耕地质量保护纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_cc8bf1ee6755_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "耕地质量保护"⟩
theorem rule_cc8bf1ee6755_6 (e : Evidence) :
    review check_cc8bf1ee6755_6 e = .missing ↔ gap check_cc8bf1ee6755_6 e :=
  gap_iff check_cc8bf1ee6755_6 e
example : tests check_cc8bf1ee6755_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十四条（节选）　市和区、县（市）农业农村、自然资源等主管部门应当建立耕地质量管理信息系统，
建立或设立事项
-/
def check_cc8bf1ee6755_24 : Rule := ⟨.establish, "市和区、县（市）农业农村、自然资源等主管部门", "耕地质量管理信息系统"⟩
theorem rule_cc8bf1ee6755_24 (e : Evidence) :
    review check_cc8bf1ee6755_24 e = .missing ↔ gap check_cc8bf1ee6755_24 e :=
  gap_iff check_cc8bf1ee6755_24 e
example : tests check_cc8bf1ee6755_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十九条（节选）　市和区、县（市）安全生产监督管理部门应当建立有毒有害作业场所职业病危害监测预警系统，
建立或设立事项
-/
def check_2510e7210ace_29 : Rule := ⟨.establish, "市和区、县（市）安全生产监督管理部门", "有毒有害作业场所职业病危害监测预警系统"⟩
theorem rule_2510e7210ace_29 (e : Evidence) :
    review check_2510e7210ace_29 e = .missing ↔ gap check_2510e7210ace_29 e :=
  gap_iff check_2510e7210ace_29 e
example : tests check_2510e7210ace_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第五条（节选）　市和区、县（市）人民政府应当将邮政业发展纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b4208d65eeef_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和区、县（市）人民政府", "邮政业发展"⟩
theorem rule_b4208d65eeef_5 (e : Evidence) :
    review check_b4208d65eeef_5 e = .missing ↔ gap check_b4208d65eeef_5 e :=
  gap_iff check_b4208d65eeef_5 e
example : tests check_b4208d65eeef_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第八条（节选）　市和区、县（市）人民政府应当将院前医疗急救网络的设置纳入区域卫生发展规划和国土空间规划。
纳入或列入事项
-/
def check_12142d42b192_8 : Rule := ⟨.includeIn "区域卫生发展规划和国土空间规划", "市和区、县（市）人民政府", "院前医疗急救网络的设置"⟩
theorem rule_12142d42b192_8 (e : Evidence) :
    review check_12142d42b192_8 e = .missing ↔ gap check_12142d42b192_8 e :=
  gap_iff check_12142d42b192_8 e
example : tests check_12142d42b192_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
