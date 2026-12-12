import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第八条（节选）　市、区县（自治县）有关行政主管部门应当建立标准研制与科技创新、产业发展融合机制。
建立或设立事项
-/
def check_3439c55e06f6_8 : Rule := ⟨.establish, "市、区县（自治县）有关行政主管部门", "标准研制与科技创新、产业发展融合机制"⟩
theorem rule_3439c55e06f6_8 (e : Evidence) :
    review check_3439c55e06f6_8 e = .missing ↔ gap check_3439c55e06f6_8 e :=
  gap_iff check_3439c55e06f6_8 e
example : tests check_3439c55e06f6_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十八条（节选）　档案馆应当制定档案收集范围细则和工作方案。
制定文件
-/
def check_c2fc4ef72123_18 : Rule := ⟨.formulate, "档案馆", "档案收集范围细则和工作方案"⟩
theorem rule_c2fc4ef72123_18 (e : Evidence) :
    review check_c2fc4ef72123_18 e = .missing ↔ gap check_c2fc4ef72123_18 e :=
  gap_iff check_c2fc4ef72123_18 e
example : tests check_c2fc4ef72123_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十二条（节选）　档案馆以及机关、团体、企业事业单位和其他组织应当健全档案数字资源安全管理制度，
健全或完善事项
-/
def check_c2fc4ef72123_42 : Rule := ⟨.improve, "档案馆以及机关、团体、企业事业单位和其他组织", "档案数字资源安全管理制度"⟩
theorem rule_c2fc4ef72123_42 (e : Evidence) :
    review check_c2fc4ef72123_42 e = .missing ↔ gap check_c2fc4ef72123_42 e :=
  gap_iff check_c2fc4ef72123_42 e
example : tests check_c2fc4ef72123_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十五条（节选）　档案主管部门与其他相关主管部门应当建立执法协作机制，
建立或设立事项
-/
def check_c2fc4ef72123_45 : Rule := ⟨.establish, "档案主管部门与其他相关主管部门", "执法协作机制"⟩
theorem rule_c2fc4ef72123_45 (e : Evidence) :
    review check_c2fc4ef72123_45 e = .missing ↔ gap check_c2fc4ef72123_45 e :=
  gap_iff check_c2fc4ef72123_45 e
example : tests check_c2fc4ef72123_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十七条（节选）　教育主管部门和教育机构应当将森林防火纳入消防知识教育的内容。
纳入或列入事项
-/
def check_d4537728a74d_17 : Rule := ⟨.includeIn "消防知识教育的内容", "教育主管部门和教育机构", "森林防火"⟩
theorem rule_d4537728a74d_17 (e : Evidence) :
    review check_d4537728a74d_17 e = .missing ↔ gap check_d4537728a74d_17 e :=
  gap_iff check_d4537728a74d_17 e
example : tests check_d4537728a74d_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第八条（节选）　市、区县（自治县）人民政府应当建立和完善残疾预防和残疾人康复服务体系，
建立与健全事项
-/
def check_f2bf49c1e2d0_8 : Rule := ⟨.both, "市、区县（自治县）人民政府", "残疾预防和残疾人康复服务体系"⟩
theorem rule_f2bf49c1e2d0_8 (e : Evidence) :
    review check_f2bf49c1e2d0_8 e = .missing ↔ gap check_f2bf49c1e2d0_8 e :=
  gap_iff check_f2bf49c1e2d0_8 e
example : tests check_f2bf49c1e2d0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当建立和完善残疾人康复救助制度，
建立与健全事项
-/
def check_f2bf49c1e2d0_11 : Rule := ⟨.both, "市、区县（自治县）人民政府", "残疾人康复救助制度"⟩
theorem rule_f2bf49c1e2d0_11 (e : Evidence) :
    review check_f2bf49c1e2d0_11 e = .missing ↔ gap check_f2bf49c1e2d0_11 e :=
  gap_iff check_f2bf49c1e2d0_11 e
example : tests check_f2bf49c1e2d0_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_f2bf49c1e2d0_14 : Rule := ⟨.includeIn "教育事业发展总体规划和教育发展评价考核体系", "市、区县（自治县）人民政府", "残疾人教育"⟩
theorem rule_f2bf49c1e2d0_14 (e : Evidence) :
    review check_f2bf49c1e2d0_14 e = .missing ↔ gap check_f2bf49c1e2d0_14 e :=
  gap_iff check_f2bf49c1e2d0_14 e
example : tests check_f2bf49c1e2d0_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十五条（节选）　市、区县（自治县）人民政府和教育主管部门应当将具有接受普通教育能力的残疾儿童、少年纳入普通教育机构实施学前教育和义务教育，
纳入或列入事项
-/
def check_f2bf49c1e2d0_15 : Rule := ⟨.includeIn "普通教育机构实施学前教育和义务教育", "市、区县（自治县）人民政府和教育主管部门", "具有接受普通教育能力的残疾儿童、少年"⟩
theorem rule_f2bf49c1e2d0_15 (e : Evidence) :
    review check_f2bf49c1e2d0_15 e = .missing ↔ gap check_f2bf49c1e2d0_15 e :=
  gap_iff check_f2bf49c1e2d0_15 e
example : tests check_f2bf49c1e2d0_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十八条（节选）　市、区县（自治县）人民政府应当将民办特殊教育机构中接受义务教育的学生纳入免费义务教育体系。
纳入或列入事项
-/
def check_f2bf49c1e2d0_18 : Rule := ⟨.includeIn "免费义务教育体系", "市、区县（自治县）人民政府", "民办特殊教育机构中接受义务教育的学生"⟩
theorem rule_f2bf49c1e2d0_18 (e : Evidence) :
    review check_f2bf49c1e2d0_18 e = .missing ↔ gap check_f2bf49c1e2d0_18 e :=
  gap_iff check_f2bf49c1e2d0_18 e
example : tests check_f2bf49c1e2d0_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十二条（节选）　人力资源和社会保障部门应当将用人单位按比例安排残疾人就业情况纳入劳动保障监察范围，
纳入或列入事项
-/
def check_f2bf49c1e2d0_22 : Rule := ⟨.includeIn "劳动保障监察范围", "人力资源和社会保障部门", "用人单位按比例安排残疾人就业情况"⟩
theorem rule_f2bf49c1e2d0_22 (e : Evidence) :
    review check_f2bf49c1e2d0_22 e = .missing ↔ gap check_f2bf49c1e2d0_22 e :=
  gap_iff check_f2bf49c1e2d0_22 e
example : tests check_f2bf49c1e2d0_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十四条（节选）　区县（自治县）人民政府应当将农村贫困残疾人家庭优先纳入住房补助和农村危房改造范围；
纳入或列入事项
-/
def check_f2bf49c1e2d0_34 : Rule := ⟨.includeIn "住房补助和农村危房改造范围", "区县（自治县）人民政府", "农村贫困残疾人家庭优先"⟩
theorem rule_f2bf49c1e2d0_34 (e : Evidence) :
    review check_f2bf49c1e2d0_34 e = .missing ↔ gap check_f2bf49c1e2d0_34 e :=
  gap_iff check_f2bf49c1e2d0_34 e
example : tests check_f2bf49c1e2d0_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十四条（节选）　有关区县（自治县）人民政府应当制定民用机场净空保护管理规定，
制定文件
-/
def check_aeaff8dfa986_34 : Rule := ⟨.formulate, "有关区县（自治县）人民政府", "民用机场净空保护管理规定"⟩
theorem rule_aeaff8dfa986_34 (e : Evidence) :
    review check_aeaff8dfa986_34 e = .missing ↔ gap check_aeaff8dfa986_34 e :=
  gap_iff check_aeaff8dfa986_34 e
example : tests check_aeaff8dfa986_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十八条（节选）　市、区县（自治县）人民政府及其相关部门应当将机场集疏运体系建设纳入城乡规划、综合交通规划，
纳入或列入事项
-/
def check_aeaff8dfa986_48 : Rule := ⟨.includeIn "城乡规划、综合交通规划", "市、区县（自治县）人民政府及其相关部门", "机场集疏运体系建设"⟩
theorem rule_aeaff8dfa986_48 (e : Evidence) :
    review check_aeaff8dfa986_48 e = .missing ↔ gap check_aeaff8dfa986_48 e :=
  gap_iff check_aeaff8dfa986_48 e
example : tests check_aeaff8dfa986_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十三条（节选）　市、区县（自治县）人民政府应当建立民用航空发展统筹协调机制，
建立或设立事项
-/
def check_aeaff8dfa986_53 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "民用航空发展统筹协调机制"⟩
theorem rule_aeaff8dfa986_53 (e : Evidence) :
    review check_aeaff8dfa986_53 e = .missing ↔ gap check_aeaff8dfa986_53 e :=
  gap_iff check_aeaff8dfa986_53 e
example : tests check_aeaff8dfa986_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十九条（节选）　市、区县（自治县）人民政府应当建立健全科技创新体系，
建立与健全事项
-/
def check_b9136bcbbbc2_29 : Rule := ⟨.both, "市、区县（自治县）人民政府", "科技创新体系"⟩
theorem rule_b9136bcbbbc2_29 (e : Evidence) :
    review check_b9136bcbbbc2_29 e = .missing ↔ gap check_b9136bcbbbc2_29 e :=
  gap_iff check_b9136bcbbbc2_29 e
example : tests check_b9136bcbbbc2_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十条（节选）　市、区县（自治县）人民政府及其有关部门应当完善民营经济组织服务体系，
健全或完善事项
-/
def check_b9136bcbbbc2_40 : Rule := ⟨.improve, "市、区县（自治县）人民政府及其有关部门", "民营经济组织服务体系"⟩
theorem rule_b9136bcbbbc2_40 (e : Evidence) :
    review check_b9136bcbbbc2_40 e = .missing ↔ gap check_b9136bcbbbc2_40 e :=
  gap_iff check_b9136bcbbbc2_40 e
example : tests check_b9136bcbbbc2_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十三条（节选）　市、区县（自治县）人民政府应当建立健全民营经济发展激励制度，
建立与健全事项
-/
def check_b9136bcbbbc2_43 : Rule := ⟨.both, "市、区县（自治县）人民政府", "民营经济发展激励制度"⟩
theorem rule_b9136bcbbbc2_43 (e : Evidence) :
    review check_b9136bcbbbc2_43 e = .missing ↔ gap check_b9136bcbbbc2_43 e :=
  gap_iff check_b9136bcbbbc2_43 e
example : tests check_b9136bcbbbc2_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十六条（节选）　市、区县（自治县）气象主管机构及其所属的气象台站应当完善灾害性天气的监测预报系统，
健全或完善事项
-/
def check_655ed2704514_16 : Rule := ⟨.improve, "市、区县（自治县）气象主管机构及其所属的气象台站", "灾害性天气的监测预报系统"⟩
theorem rule_655ed2704514_16 (e : Evidence) :
    review check_655ed2704514_16 e = .missing ↔ gap check_655ed2704514_16 e :=
  gap_iff check_655ed2704514_16 e
example : tests check_655ed2704514_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二十条（节选）　市、区县（自治县）人民政府及有关部门应当建立健全气象灾害预警信息传播机制，
建立与健全事项
-/
def check_655ed2704514_20 : Rule := ⟨.both, "市、区县（自治县）人民政府及有关部门", "气象灾害预警信息传播机制"⟩
theorem rule_655ed2704514_20 (e : Evidence) :
    review check_655ed2704514_20 e = .missing ↔ gap check_655ed2704514_20 e :=
  gap_iff check_655ed2704514_20 e
example : tests check_655ed2704514_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十八条（节选）　港口、码头等重要公共场所应当建立公共安全视频图像信息系统。
建立或设立事项
-/
def check_52985f94780a_18 : Rule := ⟨.establish, "港口、码头等重要公共场所", "公共安全视频图像信息系统"⟩
theorem rule_52985f94780a_18 (e : Evidence) :
    review check_52985f94780a_18 e = .missing ↔ gap check_52985f94780a_18 e :=
  gap_iff check_52985f94780a_18 e
example : tests check_52985f94780a_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三条（节选）　市、区县（自治县）人民政府应当将水文事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_0a720ed8e961_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区县（自治县）人民政府", "水文事业"⟩
theorem rule_0a720ed8e961_3 (e : Evidence) :
    review check_0a720ed8e961_3 e = .missing ↔ gap check_0a720ed8e961_3 e :=
  gap_iff check_0a720ed8e961_3 e
example : tests check_0a720ed8e961_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将水生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a2ce1adef102_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "水生态环境保护工作"⟩
theorem rule_a2ce1adef102_4 (e : Evidence) :
    review check_a2ce1adef102_4 e = .missing ↔ gap check_a2ce1adef102_4 e :=
  gap_iff check_a2ce1adef102_4 e
example : tests check_a2ce1adef102_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十三条（节选）　市、区县（自治县）水行政主管部门应当建立用水单位监控名录，
建立或设立事项
-/
def check_53a67d8c3adb_33 : Rule := ⟨.establish, "市、区县（自治县）水行政主管部门", "用水单位监控名录"⟩
theorem rule_53a67d8c3adb_33 (e : Evidence) :
    review check_53a67d8c3adb_33 e = .missing ↔ gap check_53a67d8c3adb_33 e :=
  gap_iff check_53a67d8c3adb_33 e
example : tests check_53a67d8c3adb_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十五条（节选）　船舶所有者、经营者、管理者以及有关作业活动单位，应当建立健全船舶污染防治责任制度，
建立与健全事项
-/
def check_fe14586dbbc0_15 : Rule := ⟨.both, "船舶所有者、经营者、管理者以及有关作业活动单位，", "船舶污染防治责任制度"⟩
theorem rule_fe14586dbbc0_15 (e : Evidence) :
    review check_fe14586dbbc0_15 e = .missing ↔ gap check_fe14586dbbc0_15 e :=
  gap_iff check_fe14586dbbc0_15 e
example : tests check_fe14586dbbc0_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将河道规划、保护、治理和利用纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d67616795869_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区县（自治县）人民政府", "河道规划、保护、治理和利用"⟩
theorem rule_d67616795869_4 (e : Evidence) :
    review check_d67616795869_4 e = .missing ↔ gap check_d67616795869_4 e :=
  gap_iff check_d67616795869_4 e
example : tests check_d67616795869_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十四条（节选）　市、区县（自治县）河长办公室应当建立经济信息、规划自然资源、生态环境、住房城乡建设、城市管理、交通、水利、农业农村、应急、大数据应用发展、气象等部门涉河涉污数据资源共建共享机制，
建立或设立事项
-/
def check_f39c581669da_24 : Rule := ⟨.establish, "市、区县（自治县）河长办公室", "经济信息、规划自然资源、生态环境、住房城乡建设、城市管理、交通、水利、农业农村、应急、大数据应用发展、气象等部门涉河涉污数据资源共建共享机制"⟩
theorem rule_f39c581669da_24 (e : Evidence) :
    review check_f39c581669da_24 e = .missing ↔ gap check_f39c581669da_24 e :=
  gap_iff check_f39c581669da_24 e
example : tests check_f39c581669da_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十八条（节选）　跨区县（自治县）、乡镇（街道）的河流，流经的区县（自治县）、乡镇（街道）应当建立联防联控机制，
建立或设立事项
-/
def check_f39c581669da_28 : Rule := ⟨.establish, "跨区县（自治县）、乡镇（街道）的河流，流经的区县（自治县）、乡镇（街道）", "联防联控机制"⟩
theorem rule_f39c581669da_28 (e : Evidence) :
    review check_f39c581669da_28 e = .missing ↔ gap check_f39c581669da_28 e :=
  gap_iff check_f39c581669da_28 e
example : tests check_f39c581669da_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第三十条（节选）　市、区县（自治县）应当将河长履职情况、河长制实施情况纳入督查内容。
纳入或列入事项
-/
def check_f39c581669da_30 : Rule := ⟨.includeIn "督查内容", "市、区县（自治县）", "河长履职情况、河长制实施情况"⟩
theorem rule_f39c581669da_30 (e : Evidence) :
    review check_f39c581669da_30 e = .missing ↔ gap check_f39c581669da_30 e :=
  gap_iff check_f39c581669da_30 e
example : tests check_f39c581669da_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第三十一条（节选）　市、区县（自治县）应当建立和完善河长制考核制度，
建立与健全事项
-/
def check_f39c581669da_31 : Rule := ⟨.both, "市、区县（自治县）", "河长制考核制度"⟩
theorem rule_f39c581669da_31 (e : Evidence) :
    review check_f39c581669da_31 e = .missing ↔ gap check_f39c581669da_31 e :=
  gap_iff check_f39c581669da_31 e
example : tests check_f39c581669da_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十三条（节选）　市、区县（自治县）规划自然资源主管部门应当建立健全应急测绘保障机制，
建立与健全事项
-/
def check_df27ece25c7e_23 : Rule := ⟨.both, "市、区县（自治县）规划自然资源主管部门", "应急测绘保障机制"⟩
theorem rule_df27ece25c7e_23 (e : Evidence) :
    review check_df27ece25c7e_23 e = .missing ↔ gap check_df27ece25c7e_23 e :=
  gap_iff check_df27ece25c7e_23 e
example : tests check_df27ece25c7e_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十条（节选）　施工单位应当制定消防安全管理制度，
制定文件
-/
def check_e044c29a15fc_30 : Rule := ⟨.formulate, "施工单位", "消防安全管理制度"⟩
theorem rule_e044c29a15fc_30 (e : Evidence) :
    review check_e044c29a15fc_30 e = .missing ↔ gap check_e044c29a15fc_30 e :=
  gap_iff check_e044c29a15fc_30 e
example : tests check_e044c29a15fc_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十五条（节选）　消防救援机构、住房城乡建设、公安、市场监管等有关部门应当建立消防安全信息通报和执法协作机制。
建立或设立事项
-/
def check_e044c29a15fc_65 : Rule := ⟨.establish, "消防救援机构、住房城乡建设、公安、市场监管等有关部门", "消防安全信息通报和执法协作机制"⟩
theorem rule_e044c29a15fc_65 (e : Evidence) :
    review check_e044c29a15fc_65 e = .missing ↔ gap check_e044c29a15fc_65 e :=
  gap_iff check_e044c29a15fc_65 e
example : tests check_e044c29a15fc_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第三条（节选）　市、区县（自治县）人民政府应当将港口发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cc0e1a55e400_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "港口发展"⟩
theorem rule_cc0e1a55e400_3 (e : Evidence) :
    review check_cc0e1a55e400_3 e = .missing ↔ gap check_cc0e1a55e400_3 e :=
  gap_iff check_cc0e1a55e400_3 e
example : tests check_cc0e1a55e400_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第七条（节选）　本市实行湿地保护目标责任制，市、区县（自治县）人民政府应当将湿地保护纳入综合绩效评价内容，
纳入或列入事项
-/
def check_9640681e89ec_7 : Rule := ⟨.includeIn "综合绩效评价内容", "本市实行湿地保护目标责任制，市、区县（自治县）人民政府", "湿地保护"⟩
theorem rule_9640681e89ec_7 (e : Evidence) :
    review check_9640681e89ec_7 e = .missing ↔ gap check_9640681e89ec_7 e :=
  gap_iff check_9640681e89ec_7 e
example : tests check_9640681e89ec_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第三条（节选）　市、区县（自治县）人民政府应当将物业管理纳入现代服务业发展规划和社会治理体系，
纳入或列入事项
-/
def check_53b44a05d5c7_3 : Rule := ⟨.includeIn "现代服务业发展规划和社会治理体系", "市、区县（自治县）人民政府", "物业管理"⟩
theorem rule_53b44a05d5c7_3 (e : Evidence) :
    review check_53b44a05d5c7_3 e = .missing ↔ gap check_53b44a05d5c7_3 e :=
  gap_iff check_53b44a05d5c7_3 e
example : tests check_53b44a05d5c7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十二条（节选）　特种设备安全监督管理部门应当制定年度监督检查计划，
制定文件
-/
def check_27101f8a98b3_42 : Rule := ⟨.formulate, "特种设备安全监督管理部门", "年度监督检查计划"⟩
theorem rule_27101f8a98b3_42 (e : Evidence) :
    review check_27101f8a98b3_42 e = .missing ↔ gap check_27101f8a98b3_42 e :=
  gap_iff check_27101f8a98b3_42 e
example : tests check_27101f8a98b3_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第四条（节选）　市人民政府应当建立献血工作协调机制，
建立或设立事项
-/
def check_fb96d22bf72a_4 : Rule := ⟨.establish, "市人民政府", "献血工作协调机制"⟩
theorem rule_fb96d22bf72a_4 (e : Evidence) :
    review check_fb96d22bf72a_4 e = .missing ↔ gap check_fb96d22bf72a_4 e :=
  gap_iff check_fb96d22bf72a_4 e
example : tests check_fb96d22bf72a_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三十三条（节选）　血站应当建立健全财务管理制度，
建立与健全事项
-/
def check_fb96d22bf72a_33 : Rule := ⟨.both, "血站", "财务管理制度"⟩
theorem rule_fb96d22bf72a_33 (e : Evidence) :
    review check_fb96d22bf72a_33 e = .missing ↔ gap check_fb96d22bf72a_33 e :=
  gap_iff check_fb96d22bf72a_33 e
example : tests check_fb96d22bf72a_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当将生态环境保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_35b3ceb95a12_12 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "生态环境保护工作"⟩
theorem rule_35b3ceb95a12_12 (e : Evidence) :
    review check_35b3ceb95a12_12 e = .missing ↔ gap check_35b3ceb95a12_12 e :=
  gap_iff check_35b3ceb95a12_12 e
example : tests check_35b3ceb95a12_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十二条（节选）　市、区县（自治县）人民政府应当建立生态环境风险防范体系，
建立或设立事项
-/
def check_35b3ceb95a12_82 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "生态环境风险防范体系"⟩
theorem rule_35b3ceb95a12_82 (e : Evidence) :
    review check_35b3ceb95a12_82 e = .missing ↔ gap check_35b3ceb95a12_82 e :=
  gap_iff check_35b3ceb95a12_82 e
example : tests check_35b3ceb95a12_82 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十六条（节选）　公务员主管部门、人力资源和社会保障部门应当将生态文明教育分别纳入公务员培训体系和事业单位工作人员培训体系。
纳入或列入事项
-/
def check_37dd5b3ab33a_16 : Rule := ⟨.includeIn "公务员培训体系和事业单位工作人员培训体系", "公务员主管部门、人力资源和社会保障部门", "生态文明教育分别"⟩
theorem rule_37dd5b3ab33a_16 (e : Evidence) :
    review check_37dd5b3ab33a_16 e = .missing ↔ gap check_37dd5b3ab33a_16 e :=
  gap_iff check_37dd5b3ab33a_16 e
example : tests check_37dd5b3ab33a_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十三条（节选）　企业和其他生产经营者应当将生态文明教育纳入职工教育培训计划，
纳入或列入事项
-/
def check_37dd5b3ab33a_23 : Rule := ⟨.includeIn "职工教育培训计划", "企业和其他生产经营者", "生态文明教育"⟩
theorem rule_37dd5b3ab33a_23 (e : Evidence) :
    review check_37dd5b3ab33a_23 e = .missing ↔ gap check_37dd5b3ab33a_23 e :=
  gap_iff check_37dd5b3ab33a_23 e
example : tests check_37dd5b3ab33a_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将生活垃圾管理所需经费纳入本级预算，
纳入或列入事项
-/
def check_087a2ec4ec71_6 : Rule := ⟨.includeIn "本级预算", "市、区县（自治县）人民政府", "生活垃圾管理所需经费"⟩
theorem rule_087a2ec4ec71_6 (e : Evidence) :
    review check_087a2ec4ec71_6 e = .missing ↔ gap check_087a2ec4ec71_6 e :=
  gap_iff check_087a2ec4ec71_6 e
example : tests check_087a2ec4ec71_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第七条（节选）　街道办事处、乡镇人民政府应当将生活垃圾管理纳入基层社会治理工作，
纳入或列入事项
-/
def check_087a2ec4ec71_7 : Rule := ⟨.includeIn "基层社会治理工作", "街道办事处、乡镇人民政府", "生活垃圾管理"⟩
theorem rule_087a2ec4ec71_7 (e : Evidence) :
    review check_087a2ec4ec71_7 e = .missing ↔ gap check_087a2ec4ec71_7 e :=
  gap_iff check_087a2ec4ec71_7 e
example : tests check_087a2ec4ec71_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第八条（节选）　环境卫生、再生资源、物业管理、电子商务、餐饮、酒店、旅游、交通运输、物流等行业协会应当将生活垃圾源头减量、分类工作纳入行业自律规范、行业培训和行业评价，
纳入或列入事项
-/
def check_087a2ec4ec71_8 : Rule := ⟨.includeIn "行业自律规范、行业培训和行业评价", "环境卫生、再生资源、物业管理、电子商务、餐饮、酒店、旅游、交通运输、物流等行业协会", "生活垃圾源头减量、分类工作"⟩
theorem rule_087a2ec4ec71_8 (e : Evidence) :
    review check_087a2ec4ec71_8 e = .missing ↔ gap check_087a2ec4ec71_8 e :=
  gap_iff check_087a2ec4ec71_8 e
example : tests check_087a2ec4ec71_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十二条（节选）　市、区县（自治县）、街道（乡镇）、村（社区）应当建立生活垃圾清扫保洁制度，
建立或设立事项
-/
def check_087a2ec4ec71_32 : Rule := ⟨.establish, "市、区县（自治县）、街道（乡镇）、村（社区）", "生活垃圾清扫保洁制度"⟩
theorem rule_087a2ec4ec71_32 (e : Evidence) :
    review check_087a2ec4ec71_32 e = .missing ↔ gap check_087a2ec4ec71_32 e :=
  gap_iff check_087a2ec4ec71_32 e
example : tests check_087a2ec4ec71_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五十二条（节选）　城市管理、市场监管、农业农村等部门应当将厨余垃圾的处理和流向纳入日常监督管理范围；
纳入或列入事项
-/
def check_087a2ec4ec71_52 : Rule := ⟨.includeIn "日常监督管理范围", "城市管理、市场监管、农业农村等部门", "厨余垃圾的处理和流向"⟩
theorem rule_087a2ec4ec71_52 (e : Evidence) :
    review check_087a2ec4ec71_52 e = .missing ↔ gap check_087a2ec4ec71_52 e :=
  gap_iff check_087a2ec4ec71_52 e
example : tests check_087a2ec4ec71_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第七条（节选）　市、区县（自治县）人民政府应当将矛盾纠纷多元化解工作纳入国民经济和社会发展规划、法治政府建设规划，
纳入或列入事项
-/
def check_1200e13e8daf_7 : Rule := ⟨.includeIn "国民经济和社会发展规划、法治政府建设规划", "市、区县（自治县）人民政府", "矛盾纠纷多元化解工作"⟩
theorem rule_1200e13e8daf_7 (e : Evidence) :
    review check_1200e13e8daf_7 e = .missing ↔ gap check_1200e13e8daf_7 e :=
  gap_iff check_1200e13e8daf_7 e
example : tests check_1200e13e8daf_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十条（节选）　人民团体、企业事业单位、社会组织和其他组织，应当建立健全内部矛盾纠纷化解机制。
建立与健全事项
-/
def check_1200e13e8daf_10 : Rule := ⟨.both, "人民团体、企业事业单位、社会组织和其他组织，", "内部矛盾纠纷化解机制"⟩
theorem rule_1200e13e8daf_10 (e : Evidence) :
    review check_1200e13e8daf_10 e = .missing ↔ gap check_1200e13e8daf_10 e :=
  gap_iff check_1200e13e8daf_10 e
example : tests check_1200e13e8daf_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十五条（节选）　金融、生态环境、食品、药品、旅游、互联网、快递物流、物业服务、劳动争议、知识产权、城市管理、医疗等重点领域行业主管部门应当建立健全监测预警和应急处置机制，
建立与健全事项
-/
def check_1200e13e8daf_15 : Rule := ⟨.both, "金融、生态环境、食品、药品、旅游、互联网、快递物流、物业服务、劳动争议、知识产权、城市管理、医疗等重点领域行业主管部门", "监测预警和应急处置机制"⟩
theorem rule_1200e13e8daf_15 (e : Evidence) :
    review check_1200e13e8daf_15 e = .missing ↔ gap check_1200e13e8daf_15 e :=
  gap_iff check_1200e13e8daf_15 e
example : tests check_1200e13e8daf_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十七条（节选）　市、区县（自治县）人民政府以及发展改革、市场监管、人民银行等部门应当建立健全社会信用体系建设协调机制，
建立与健全事项
-/
def check_1200e13e8daf_17 : Rule := ⟨.both, "市、区县（自治县）人民政府以及发展改革、市场监管、人民银行等部门", "社会信用体系建设协调机制"⟩
theorem rule_1200e13e8daf_17 (e : Evidence) :
    review check_1200e13e8daf_17 e = .missing ↔ gap check_1200e13e8daf_17 e :=
  gap_iff check_1200e13e8daf_17 e
example : tests check_1200e13e8daf_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十八条（节选）　市、区县（自治县）人民政府应当建立健全社会心理服务体系和心理危机干预机制。
建立与健全事项
-/
def check_1200e13e8daf_18 : Rule := ⟨.both, "市、区县（自治县）人民政府", "社会心理服务体系和心理危机干预机制"⟩
theorem rule_1200e13e8daf_18 (e : Evidence) :
    review check_1200e13e8daf_18 e = .missing ↔ gap check_1200e13e8daf_18 e :=
  gap_iff check_1200e13e8daf_18 e
example : tests check_1200e13e8daf_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十七条（节选）　市、区县（自治县）、乡镇（街道）应当将矛盾纠纷多元化解工作纳入平安建设考核，
纳入或列入事项
-/
def check_1200e13e8daf_37 : Rule := ⟨.includeIn "平安建设考核", "市、区县（自治县）、乡镇（街道）", "矛盾纠纷多元化解工作"⟩
theorem rule_1200e13e8daf_37 (e : Evidence) :
    review check_1200e13e8daf_37 e = .missing ↔ gap check_1200e13e8daf_37 e :=
  gap_iff check_1200e13e8daf_37 e
example : tests check_1200e13e8daf_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第二十八条（节选）　市场监督管理、知识产权部门应当建立健全商标保护制度，
建立与健全事项
-/
def check_cadb0a146849_28 : Rule := ⟨.both, "市场监督管理、知识产权部门", "商标保护制度"⟩
theorem rule_cadb0a146849_28 (e : Evidence) :
    review check_cadb0a146849_28 e = .missing ↔ gap check_cadb0a146849_28 e :=
  gap_iff check_cadb0a146849_28 e
example : tests check_cadb0a146849_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十五条（节选）　企业、高等学校、科研机构等应当建立健全知识产权内部管理和保护制度，
建立与健全事项
-/
def check_cadb0a146849_35 : Rule := ⟨.both, "企业、高等学校、科研机构等", "知识产权内部管理和保护制度"⟩
theorem rule_cadb0a146849_35 (e : Evidence) :
    review check_cadb0a146849_35 e = .missing ↔ gap check_cadb0a146849_35 e :=
  gap_iff check_cadb0a146849_35 e
example : tests check_cadb0a146849_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_380fb232551f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "社会信用体系建设"⟩
theorem rule_380fb232551f_4 (e : Evidence) :
    review check_380fb232551f_4 e = .missing ↔ gap check_380fb232551f_4 e :=
  gap_iff check_380fb232551f_4 e
example : tests check_380fb232551f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十一条（节选）　公共信用服务机构应当建立异议处理档案。
建立或设立事项
-/
def check_380fb232551f_41 : Rule := ⟨.establish, "公共信用服务机构", "异议处理档案"⟩
theorem rule_380fb232551f_41 (e : Evidence) :
    review check_380fb232551f_41 e = .missing ↔ gap check_380fb232551f_41 e :=
  gap_iff check_380fb232551f_41 e
example : tests check_380fb232551f_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第八条（节选）　公安、司法行政、工商、卫生、食品药品监督管理、安全生产监督管理、海关、邮政等部门应当建立禁毒协调合作机制和信息共享制度。
建立或设立事项
-/
def check_ed1e06f43f4a_8 : Rule := ⟨.establish, "公安、司法行政、工商、卫生、食品药品监督管理、安全生产监督管理、海关、邮政等部门", "禁毒协调合作机制和信息共享制度"⟩
theorem rule_ed1e06f43f4a_8 (e : Evidence) :
    review check_ed1e06f43f4a_8 e = .missing ↔ gap check_ed1e06f43f4a_8 e :=
  gap_iff check_ed1e06f43f4a_8 e
example : tests check_ed1e06f43f4a_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第十四条（节选）　交通运输、铁路、民用航空管理等部门应当将禁毒知识纳入对旅客宣传的内容。
纳入或列入事项
-/
def check_ed1e06f43f4a_14 : Rule := ⟨.includeIn "对旅客宣传的内容", "交通运输、铁路、民用航空管理等部门", "禁毒知识"⟩
theorem rule_ed1e06f43f4a_14 (e : Evidence) :
    review check_ed1e06f43f4a_14 e = .missing ↔ gap check_ed1e06f43f4a_14 e :=
  gap_iff check_ed1e06f43f4a_14 e
example : tests check_ed1e06f43f4a_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将种子工作经费列入本级财政预算，
纳入或列入事项
-/
def check_a6e075c21a58_4 : Rule := ⟨.includeIn "本级财政预算", "市、区县（自治县）人民政府", "种子工作经费"⟩
theorem rule_a6e075c21a58_4 (e : Evidence) :
    review check_a6e075c21a58_4 e = .missing ↔ gap check_a6e075c21a58_4 e :=
  gap_iff check_a6e075c21a58_4 e
example : tests check_a6e075c21a58_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十六条（节选）　有关部门应当建立健全国有企业及其负责人的科技创新考核制度，
建立与健全事项
-/
def check_5d8cb914bc4c_26 : Rule := ⟨.both, "有关部门", "国有企业及其负责人的科技创新考核制度"⟩
theorem rule_5d8cb914bc4c_26 (e : Evidence) :
    review check_5d8cb914bc4c_26 e = .missing ↔ gap check_5d8cb914bc4c_26 e :=
  gap_iff check_5d8cb914bc4c_26 e
example : tests check_5d8cb914bc4c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十一条（节选）　市、区县（自治县）人民政府应当建立健全科技创新人才服务制度，
建立与健全事项
-/
def check_5d8cb914bc4c_41 : Rule := ⟨.both, "市、区县（自治县）人民政府", "科技创新人才服务制度"⟩
theorem rule_5d8cb914bc4c_41 (e : Evidence) :
    review check_5d8cb914bc4c_41 e = .missing ↔ gap check_5d8cb914bc4c_41 e :=
  gap_iff check_5d8cb914bc4c_41 e
example : tests check_5d8cb914bc4c_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十三条（节选）　市人民政府应当建立财政基础研究项目资金稳定增长机制，
建立或设立事项
-/
def check_5d8cb914bc4c_53 : Rule := ⟨.establish, "市人民政府", "财政基础研究项目资金稳定增长机制"⟩
theorem rule_5d8cb914bc4c_53 (e : Evidence) :
    review check_5d8cb914bc4c_53 e = .missing ↔ gap check_5d8cb914bc4c_53 e :=
  gap_iff check_5d8cb914bc4c_53 e
example : tests check_5d8cb914bc4c_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十七条（节选）　市、区县（自治县）科学技术行政部门应当建立财政科研项目管理机制，
建立或设立事项
-/
def check_5d8cb914bc4c_57 : Rule := ⟨.establish, "市、区县（自治县）科学技术行政部门", "财政科研项目管理机制"⟩
theorem rule_5d8cb914bc4c_57 (e : Evidence) :
    review check_5d8cb914bc4c_57 e = .missing ↔ gap check_5d8cb914bc4c_57 e :=
  gap_iff check_5d8cb914bc4c_57 e
example : tests check_5d8cb914bc4c_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将突发事件应对工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_423c1931157d_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "突发事件应对工作"⟩
theorem rule_423c1931157d_6 (e : Evidence) :
    review check_423c1931157d_6 e = .missing ↔ gap check_423c1931157d_6 e :=
  gap_iff check_423c1931157d_6 e
example : tests check_423c1931157d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十二条（节选）　市、区县（自治县）人民政府及有关部门应当将安全韧性要求纳入国土空间规划等规划，
纳入或列入事项
-/
def check_423c1931157d_22 : Rule := ⟨.includeIn "国土空间规划等规划", "市、区县（自治县）人民政府及有关部门", "安全韧性要求"⟩
theorem rule_423c1931157d_22 (e : Evidence) :
    review check_423c1931157d_22 e = .missing ↔ gap check_423c1931157d_22 e :=
  gap_iff check_423c1931157d_22 e
example : tests check_423c1931157d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十四条（节选）　市、区县（自治县）人民政府应当完善能源储备制度，
健全或完善事项
-/
def check_423c1931157d_34 : Rule := ⟨.improve, "市、区县（自治县）人民政府", "能源储备制度"⟩
theorem rule_423c1931157d_34 (e : Evidence) :
    review check_423c1931157d_34 e = .missing ↔ gap check_423c1931157d_34 e :=
  gap_iff check_423c1931157d_34 e
example : tests check_423c1931157d_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十九条（节选）　市、区县（自治县）人民政府及其有关部门应当建立健全突发事件专家咨询论证制度，
建立与健全事项
-/
def check_423c1931157d_39 : Rule := ⟨.both, "市、区县（自治县）人民政府及其有关部门", "突发事件专家咨询论证制度"⟩
theorem rule_423c1931157d_39 (e : Evidence) :
    review check_423c1931157d_39 e = .missing ↔ gap check_423c1931157d_39 e :=
  gap_iff check_423c1931157d_39 e
example : tests check_423c1931157d_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十八条（节选）　区县（自治县）人民政府应当建立健全直达村、社区、网格的临灾预警叫应、应急响应和避险转移的协同机制，
建立与健全事项
-/
def check_423c1931157d_48 : Rule := ⟨.both, "区县（自治县）人民政府", "直达村、社区、网格的临灾预警叫应、应急响应和避险转移的协同机制"⟩
theorem rule_423c1931157d_48 (e : Evidence) :
    review check_423c1931157d_48 e = .missing ↔ gap check_423c1931157d_48 e :=
  gap_iff check_423c1931157d_48 e
example : tests check_423c1931157d_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十三条（节选）　卫生健康部门应当建立突发事件心理危机干预专业队伍，
建立或设立事项
-/
def check_a2c7177e9fd0_13 : Rule := ⟨.establish, "卫生健康部门", "突发事件心理危机干预专业队伍"⟩
theorem rule_a2c7177e9fd0_13 (e : Evidence) :
    review check_a2c7177e9fd0_13 e = .missing ↔ gap check_a2c7177e9fd0_13 e :=
  gap_iff check_a2c7177e9fd0_13 e
example : tests check_a2c7177e9fd0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十三条（节选）　民政、卫生健康等部门应当建立精神障碍康复转介机制，
建立或设立事项
-/
def check_a2c7177e9fd0_33 : Rule := ⟨.establish, "民政、卫生健康等部门", "精神障碍康复转介机制"⟩
theorem rule_a2c7177e9fd0_33 (e : Evidence) :
    review check_a2c7177e9fd0_33 e = .missing ↔ gap check_a2c7177e9fd0_33 e :=
  gap_iff check_a2c7177e9fd0_33 e
example : tests check_a2c7177e9fd0_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将红色资源保护传承纳入本级国民经济和社会发展规划以及政府目标责任考核，
纳入或列入事项
-/
def check_460a103c8bc2_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划以及政府目标责任考核", "市、区县（自治县）人民政府", "红色资源保护传承"⟩
theorem rule_460a103c8bc2_4 (e : Evidence) :
    review check_460a103c8bc2_4 e = .missing ↔ gap check_460a103c8bc2_4 e :=
  gap_iff check_460a103c8bc2_4 e
example : tests check_460a103c8bc2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当建立完善红色资源的保护传承支持机制，
建立与健全事项
-/
def check_460a103c8bc2_19 : Rule := ⟨.both, "市、区县（自治县）人民政府", "红色资源的保护传承支持机制"⟩
theorem rule_460a103c8bc2_19 (e : Evidence) :
    review check_460a103c8bc2_19 e = .missing ↔ gap check_460a103c8bc2_19 e :=
  gap_iff check_460a103c8bc2_19 e
example : tests check_460a103c8bc2_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十五条（节选）　市、区县（自治县）人民政府应当将养老服务设施建设用地纳入土地利用总体规划和年度计划，
纳入或列入事项
-/
def check_829fc067c267_35 : Rule := ⟨.includeIn "土地利用总体规划和年度计划", "市、区县（自治县）人民政府", "养老服务设施建设用地"⟩
theorem rule_829fc067c267_35 (e : Evidence) :
    review check_829fc067c267_35 e = .missing ↔ gap check_829fc067c267_35 e :=
  gap_iff check_829fc067c267_35 e
example : tests check_829fc067c267_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十条（节选）　市、区县（自治县）人民政府有关部门应当建立老年人专业人才信息库，
建立或设立事项
-/
def check_829fc067c267_60 : Rule := ⟨.establish, "市、区县（自治县）人民政府有关部门", "老年人专业人才信息库"⟩
theorem rule_829fc067c267_60 (e : Evidence) :
    review check_829fc067c267_60 e = .missing ↔ gap check_829fc067c267_60 e :=
  gap_iff check_829fc067c267_60 e
example : tests check_829fc067c267_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第十八条（节选）　用人单位应当建立健全劳动安全卫生责任制，
建立与健全事项
-/
def check_a8a6f7291199_18 : Rule := ⟨.both, "用人单位", "劳动安全卫生责任制"⟩
theorem rule_a8a6f7291199_18 (e : Evidence) :
    review check_a8a6f7291199_18 e = .missing ↔ gap check_a8a6f7291199_18 e :=
  gap_iff check_a8a6f7291199_18 e
example : tests check_a8a6f7291199_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十二条（节选）　各级人力资源和社会保障行政部门与同级工会应当建立劳动保障监察与工会劳动保障监督的协作制度，
建立或设立事项
-/
def check_a8a6f7291199_42 : Rule := ⟨.establish, "各级人力资源和社会保障行政部门与同级工会", "劳动保障监察与工会劳动保障监督的协作制度"⟩
theorem rule_a8a6f7291199_42 (e : Evidence) :
    review check_a8a6f7291199_42 e = .missing ↔ gap check_a8a6f7291199_42 e :=
  gap_iff check_a8a6f7291199_42 e
example : tests check_a8a6f7291199_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十六条（节选）　河道、水库上下游涉及多个区县（自治县）的，相关区县（自治县）人民政府及其有关部门应当建立水情监测预警信息共享机制，
建立或设立事项
-/
def check_7204e72cd1df_16 : Rule := ⟨.establish, "河道、水库上下游涉及多个区县（自治县）的，相关区县（自治县）人民政府及其有关部门", "水情监测预警信息共享机制"⟩
theorem rule_7204e72cd1df_16 (e : Evidence) :
    review check_7204e72cd1df_16 e = .missing ↔ gap check_7204e72cd1df_16 e :=
  gap_iff check_7204e72cd1df_16 e
example : tests check_7204e72cd1df_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第四条（节选）　市、区县（自治县）人民政府应当将船舶污染防治纳入生态环境保护规划，
纳入或列入事项
-/
def check_f2ca92bce3e8_4 : Rule := ⟨.includeIn "生态环境保护规划", "市、区县（自治县）人民政府", "船舶污染防治"⟩
theorem rule_f2ca92bce3e8_4 (e : Evidence) :
    review check_f2ca92bce3e8_4 e = .missing ↔ gap check_f2ca92bce3e8_4 e :=
  gap_iff check_f2ca92bce3e8_4 e
example : tests check_f2ca92bce3e8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第六条（节选）　船舶所有人、经营人、管理人以及有关作业活动单位，应当建立健全船舶污染防治责任制度，
建立与健全事项
-/
def check_f2ca92bce3e8_6 : Rule := ⟨.both, "船舶所有人、经营人、管理人以及有关作业活动单位，", "船舶污染防治责任制度"⟩
theorem rule_f2ca92bce3e8_6 (e : Evidence) :
    review check_f2ca92bce3e8_6 e = .missing ↔ gap check_f2ca92bce3e8_6 e :=
  gap_iff check_f2ca92bce3e8_6 e
example : tests check_f2ca92bce3e8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第二十二条（节选）　妇联、残联、红十字会应当将艾滋病防治的宣传教育纳入妇女儿童和残疾人工作内容，
纳入或列入事项
-/
def check_bf2be12d91e4_22 : Rule := ⟨.includeIn "妇女儿童和残疾人工作内容", "妇联、残联、红十字会", "艾滋病防治的宣传教育"⟩
theorem rule_bf2be12d91e4_22 (e : Evidence) :
    review check_bf2be12d91e4_22 e = .missing ↔ gap check_bf2be12d91e4_22 e :=
  gap_iff check_bf2be12d91e4_22 e
example : tests check_bf2be12d91e4_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第九条（节选）　行政执法主体应当建立岗位执法责任制度，
建立或设立事项
-/
def check_a1cf67ed8b99_9 : Rule := ⟨.establish, "行政执法主体", "岗位执法责任制度"⟩
theorem rule_a1cf67ed8b99_9 (e : Evidence) :
    review check_a1cf67ed8b99_9 e = .missing ↔ gap check_a1cf67ed8b99_9 e :=
  gap_iff check_a1cf67ed8b99_9 e
example : tests check_a1cf67ed8b99_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十四条（节选）　行政执法主体应当建立执法检查制度，
建立或设立事项
-/
def check_a1cf67ed8b99_14 : Rule := ⟨.establish, "行政执法主体", "执法检查制度"⟩
theorem rule_a1cf67ed8b99_14 (e : Evidence) :
    review check_a1cf67ed8b99_14 e = .missing ↔ gap check_a1cf67ed8b99_14 e :=
  gap_iff check_a1cf67ed8b99_14 e
example : tests check_a1cf67ed8b99_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十五条（节选）　行政执法主体应当建立行政执法考核制度。
建立或设立事项
-/
def check_a1cf67ed8b99_15 : Rule := ⟨.establish, "行政执法主体", "行政执法考核制度"⟩
theorem rule_a1cf67ed8b99_15 (e : Evidence) :
    review check_a1cf67ed8b99_15 e = .missing ↔ gap check_a1cf67ed8b99_15 e :=
  gap_iff check_a1cf67ed8b99_15 e
example : tests check_a1cf67ed8b99_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第十六条（节选）　行政执法主体应当建立健全本单位行政执法过错责任追究制度，
建立与健全事项
-/
def check_a1cf67ed8b99_16 : Rule := ⟨.both, "行政执法主体", "本单位行政执法过错责任追究制度"⟩
theorem rule_a1cf67ed8b99_16 (e : Evidence) :
    review check_a1cf67ed8b99_16 e = .missing ↔ gap check_a1cf67ed8b99_16 e :=
  gap_iff check_a1cf67ed8b99_16 e
example : tests check_a1cf67ed8b99_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将见义勇为人员奖励和保护经费纳入本级政府预算。
纳入或列入事项
-/
def check_96d0ed89e8f3_6 : Rule := ⟨.includeIn "本级政府预算", "市、区县（自治县）人民政府", "见义勇为人员奖励和保护经费"⟩
theorem rule_96d0ed89e8f3_6 (e : Evidence) :
    review check_96d0ed89e8f3_6 e = .missing ↔ gap check_96d0ed89e8f3_6 e :=
  gap_iff check_96d0ed89e8f3_6 e
example : tests check_96d0ed89e8f3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三条（节选）　市、区县（自治县）人民政府应当将邮政业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_579a902cfc87_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（自治县）人民政府", "邮政业发展"⟩
theorem rule_579a902cfc87_3 (e : Evidence) :
    review check_579a902cfc87_3 e = .missing ↔ gap check_579a902cfc87_3 e :=
  gap_iff check_579a902cfc87_3 e
example : tests check_579a902cfc87_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当将邮政设施的布局和建设纳入国土空间规划，
纳入或列入事项
-/
def check_579a902cfc87_11 : Rule := ⟨.includeIn "国土空间规划", "市、区县（自治县）人民政府", "邮政设施的布局和建设"⟩
theorem rule_579a902cfc87_11 (e : Evidence) :
    review check_579a902cfc87_11 e = .missing ↔ gap check_579a902cfc87_11 e :=
  gap_iff check_579a902cfc87_11 e
example : tests check_579a902cfc87_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五条（节选）　市、铁路沿线区县（自治县）人民政府应当将铁路安全管理工作纳入当地安全生产和平安建设范围；
纳入或列入事项
-/
def check_a86ce9b2de09_5 : Rule := ⟨.includeIn "当地安全生产和平安建设范围", "市、铁路沿线区县（自治县）人民政府", "铁路安全管理工作"⟩
theorem rule_a86ce9b2de09_5 (e : Evidence) :
    review check_a86ce9b2de09_5 e = .missing ↔ gap check_a86ce9b2de09_5 e :=
  gap_iff check_a86ce9b2de09_5 e
example : tests check_a86ce9b2de09_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三十一条（节选）　市、区县（自治县）人民政府及其有关部门、铁路安全监管部门、铁路运输企业应当建立铁路沿线自然灾害风险防范协调机制，
建立或设立事项
-/
def check_a86ce9b2de09_31 : Rule := ⟨.establish, "市、区县（自治县）人民政府及其有关部门、铁路安全监管部门、铁路运输企业", "铁路沿线自然灾害风险防范协调机制"⟩
theorem rule_a86ce9b2de09_31 (e : Evidence) :
    review check_a86ce9b2de09_31 e = .missing ↔ gap check_a86ce9b2de09_31 e :=
  gap_iff check_a86ce9b2de09_31 e
example : tests check_a86ce9b2de09_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十六条（节选）　有防汛抗旱任务的乡镇人民政府、街道办事处应当编制防汛抗旱应急预案，
编制文件
-/
def check_fc6ab9ce9327_16 : Rule := ⟨.compile, "有防汛抗旱任务的乡镇人民政府、街道办事处", "防汛抗旱应急预案"⟩
theorem rule_fc6ab9ce9327_16 (e : Evidence) :
    review check_fc6ab9ce9327_16 e = .missing ↔ gap check_fc6ab9ce9327_16 e :=
  gap_iff check_fc6ab9ce9327_16 e
example : tests check_fc6ab9ce9327_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十条（节选）　本市应当建立地震烈度速报系统和地震灾害预警系统。
建立或设立事项
-/
def check_552d0ab6a9d8_10 : Rule := ⟨.establish, "本市", "地震烈度速报系统和地震灾害预警系统"⟩
theorem rule_552d0ab6a9d8_10 (e : Evidence) :
    review check_552d0ab6a9d8_10 e = .missing ↔ gap check_552d0ab6a9d8_10 e :=
  gap_iff check_552d0ab6a9d8_10 e
example : tests check_552d0ab6a9d8_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十八条（节选）　市、区县（自治县）人民政府应当建立本行政区域的地震应急指挥系统和地震灾情速报网络，
建立或设立事项
-/
def check_552d0ab6a9d8_28 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "本行政区域的地震应急指挥系统和地震灾情速报网络"⟩
theorem rule_552d0ab6a9d8_28 (e : Evidence) :
    review check_552d0ab6a9d8_28 e = .missing ↔ gap check_552d0ab6a9d8_28 e :=
  gap_iff check_552d0ab6a9d8_28 e
example : tests check_552d0ab6a9d8_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十条（节选）　市、区县（自治县）人民政府应当建立青年创业信息发布机制，
建立或设立事项
-/
def check_ea51b41c1ea1_10 : Rule := ⟨.establish, "市、区县（自治县）人民政府", "青年创业信息发布机制"⟩
theorem rule_ea51b41c1ea1_10 (e : Evidence) :
    review check_ea51b41c1ea1_10 e = .missing ↔ gap check_ea51b41c1ea1_10 e :=
  gap_iff check_ea51b41c1ea1_10 e
example : tests check_ea51b41c1ea1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十五条（节选）　市、区县（自治县）知识产权主管部门应当建立健全知识产权公共服务体系，
建立与健全事项
-/
def check_ea51b41c1ea1_15 : Rule := ⟨.both, "市、区县（自治县）知识产权主管部门", "知识产权公共服务体系"⟩
theorem rule_ea51b41c1ea1_15 (e : Evidence) :
    review check_ea51b41c1ea1_15 e = .missing ↔ gap check_ea51b41c1ea1_15 e :=
  gap_iff check_ea51b41c1ea1_15 e
example : tests check_ea51b41c1ea1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第五条（节选）　市、区县（自治县）人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_004e049e1fa0_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区县（自治县）人民政府", "非物质文化遗产保护、保存工作"⟩
theorem rule_004e049e1fa0_5 (e : Evidence) :
    review check_004e049e1fa0_5 e = .missing ↔ gap check_004e049e1fa0_5 e :=
  gap_iff check_004e049e1fa0_5 e
example : tests check_004e049e1fa0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第八条（节选）　市、区县（自治县）人民政府应当将非物质文化遗产保护、保存经费列入本级财政预算。
纳入或列入事项
-/
def check_004e049e1fa0_8 : Rule := ⟨.includeIn "本级财政预算", "市、区县（自治县）人民政府", "非物质文化遗产保护、保存经费"⟩
theorem rule_004e049e1fa0_8 (e : Evidence) :
    review check_004e049e1fa0_8 e = .missing ↔ gap check_004e049e1fa0_8 e :=
  gap_iff check_004e049e1fa0_8 e
example : tests check_004e049e1fa0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第四十一条（节选）　食品药品监督管理部门应当建立食品小作坊和食品摊贩食品安全信用档案，
建立或设立事项
-/
def check_979be1d2888f_41 : Rule := ⟨.establish, "食品药品监督管理部门", "食品小作坊和食品摊贩食品安全信用档案"⟩
theorem rule_979be1d2888f_41 (e : Evidence) :
    review check_979be1d2888f_41 e = .missing ↔ gap check_979be1d2888f_41 e :=
  gap_iff check_979be1d2888f_41 e
example : tests check_979be1d2888f_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
