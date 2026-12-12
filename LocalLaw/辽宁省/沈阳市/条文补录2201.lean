import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十六条（节选）　历史建筑的认定标准和程序，由市人民政府制定并公布。
制定编制主体
-/
def check_cdd50cb917f6_16 : Rule := ⟨"历史建筑的认定标准和程序，", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_cdd50cb917f6_16 (e : Evidence) :
    review check_cdd50cb917f6_16 e = .missing ↔ gap check_cdd50cb917f6_16 e :=
  gap_iff check_cdd50cb917f6_16 e
example : tests check_cdd50cb917f6_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第七条（节选）　公路用地的具体范围，依法按照管理权限，由县级以上人民政府确定。
决定审批主体
-/
def check_1dd93ce1ee1b_7 : Rule := ⟨"公路用地的具体范围，依法按照管理权限，", "县级以上人民政府", .decide, "确定", false, false⟩
theorem rule_1dd93ce1ee1b_7 (e : Evidence) :
    review check_1dd93ce1ee1b_7 e = .missing ↔ gap check_1dd93ce1ee1b_7 e :=
  gap_iff check_1dd93ce1ee1b_7 e
example : tests check_1dd93ce1ee1b_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十三条（节选）　收费的具体标准由市人民政府依法确定。
决定审批主体
-/
def check_c11c48ceb4c5_13 : Rule := ⟨"收费的具体标准", "市人民政府", .decide, "确定", true, false⟩
theorem rule_c11c48ceb4c5_13 (e : Evidence) :
    review check_c11c48ceb4c5_13 e = .missing ↔ gap check_c11c48ceb4c5_13 e :=
  gap_iff check_c11c48ceb4c5_13 e
example : tests check_c11c48ceb4c5_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十二条（节选）　主席团提出的地方性法规案，由市人民代表大会会议审议。
决定审批主体
-/
def check_cbc36c1f145c_22 : Rule := ⟨"主席团提出的地方性法规案，", "市人民代表大会会议", .decide, "审议", false, false⟩
theorem rule_cbc36c1f145c_22 (e : Evidence) :
    review check_cbc36c1f145c_22 e = .missing ↔ gap check_cbc36c1f145c_22 e :=
  gap_iff check_cbc36c1f145c_22 e
example : tests check_cbc36c1f145c_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团审议。
决定审批主体
-/
def check_cbc36c1f145c_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_cbc36c1f145c_26 (e : Evidence) :
    review check_cbc36c1f145c_26 e = .missing ↔ gap check_cbc36c1f145c_26 e :=
  gap_iff check_cbc36c1f145c_26 e
example : tests check_cbc36c1f145c_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第六十条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_cbc36c1f145c_60 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_cbc36c1f145c_60 (e : Evidence) :
    review check_cbc36c1f145c_60 e = .missing ↔ gap check_cbc36c1f145c_60 e :=
  gap_iff check_cbc36c1f145c_60 e
example : tests check_cbc36c1f145c_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第七条（节选）　其他镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_3b41a35a9a30_7 : Rule := ⟨"其他镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_3b41a35a9a30_7 (e : Evidence) :
    review check_3b41a35a9a30_7 e = .missing ↔ gap check_3b41a35a9a30_7 e :=
  gap_iff check_3b41a35a9a30_7 e
example : tests check_3b41a35a9a30_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第九条（节选）　应急备用水源由城市公共供水单位负责改造、运行和维护，
办理管理主体
-/
def check_f2d8f4d6441a_9 : Rule := ⟨"应急备用水源", "城市公共供水单位", .administer, "负责改造、运行和维护", false, false⟩
theorem rule_f2d8f4d6441a_9 (e : Evidence) :
    review check_f2d8f4d6441a_9 e = .missing ↔ gap check_f2d8f4d6441a_9 e :=
  gap_iff check_f2d8f4d6441a_9 e
example : tests check_f2d8f4d6441a_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十三条（节选）　城市公共供水设施以结算水表为界，结算水表用水端以前的城市公共供水设施（含水表），由城市公共供水单位负责维护；
办理管理主体
-/
def check_f2d8f4d6441a_23 : Rule := ⟨"城市公共供水设施以结算水表为界，结算水表用水端以前的城市公共供水设施（含水表），", "城市公共供水单位", .administer, "负责维护", false, false⟩
theorem rule_f2d8f4d6441a_23 (e : Evidence) :
    review check_f2d8f4d6441a_23 e = .missing ↔ gap check_f2d8f4d6441a_23 e :=
  gap_iff check_f2d8f4d6441a_23 e
example : tests check_f2d8f4d6441a_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四条（节选）　市容和环境卫生责任区管理责任人不明确的，由上一级市容和环境卫生主管部门确定。
决定审批主体
-/
def check_2f130a0cf90e_4 : Rule := ⟨"市容和环境卫生责任区管理责任人不明确的，", "上一级市容和环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_2f130a0cf90e_4 (e : Evidence) :
    review check_2f130a0cf90e_4 e = .missing ↔ gap check_2f130a0cf90e_4 e :=
  gap_iff check_2f130a0cf90e_4 e
example : tests check_2f130a0cf90e_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十四条（节选）　经批准拆除环境卫生设施后不需还建的，由建设单位给予权属单位补偿，
办理管理主体
-/
def check_2f130a0cf90e_44 : Rule := ⟨"经批准拆除环境卫生设施后不需还建的，", "建设单位给予权属单位", .administer, "补偿", false, false⟩
theorem rule_2f130a0cf90e_44 (e : Evidence) :
    review check_2f130a0cf90e_44 e = .missing ↔ gap check_2f130a0cf90e_44 e :=
  gap_iff check_2f130a0cf90e_44 e
example : tests check_2f130a0cf90e_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三十条（节选）　排水泵站、污水（泥）处理厂的保护用地范围由规划土地主管部门确定。
决定审批主体
-/
def check_e391dbe112de_30 : Rule := ⟨"排水泵站、污水（泥）处理厂的保护用地范围", "规划土地主管部门", .decide, "确定", false, false⟩
theorem rule_e391dbe112de_30 (e : Evidence) :
    review check_e391dbe112de_30 e = .missing ↔ gap check_e391dbe112de_30 e :=
  gap_iff check_e391dbe112de_30 e
example : tests check_e391dbe112de_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十八条（节选）　城市绿化养护技术规范由市城市绿化主管部门制定，
制定编制主体
-/
def check_a1efe5e31b9a_28 : Rule := ⟨"城市绿化养护技术规范", "市城市绿化主管部门", .prepare, "制定", false, false⟩
theorem rule_a1efe5e31b9a_28 (e : Evidence) :
    review check_a1efe5e31b9a_28 e = .missing ↔ gap check_a1efe5e31b9a_28 e :=
  gap_iff check_a1efe5e31b9a_28 e
example : tests check_a1efe5e31b9a_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十三条（节选）　移植所需费用由移植单位承担。
办理管理主体
-/
def check_a1efe5e31b9a_43 : Rule := ⟨"移植所需费用", "移植单位", .administer, "承担", false, false⟩
theorem rule_a1efe5e31b9a_43 (e : Evidence) :
    review check_a1efe5e31b9a_43 e = .missing ↔ gap check_a1efe5e31b9a_43 e :=
  gap_iff check_a1efe5e31b9a_43 e
example : tests check_a1efe5e31b9a_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十七条（节选）　保修期内出现工程质量问题，由有关责任单位负责保修。
办理管理主体
-/
def check_986a460e49dd_17 : Rule := ⟨"保修期内出现工程质量问题，", "有关责任单位", .administer, "负责保修", false, false⟩
theorem rule_986a460e49dd_17 (e : Evidence) :
    review check_986a460e49dd_17 e = .missing ↔ gap check_986a460e49dd_17 e :=
  gap_iff check_986a460e49dd_17 e
example : tests check_986a460e49dd_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十一条（节选）　单位投资兴建的城市道路，由产权单位负责养护、维修。
办理管理主体
-/
def check_986a460e49dd_21 : Rule := ⟨"单位投资兴建的城市道路，", "产权单位", .administer, "负责养护、维修", false, false⟩
theorem rule_986a460e49dd_21 (e : Evidence) :
    review check_986a460e49dd_21 e = .missing ↔ gap check_986a460e49dd_21 e :=
  gap_iff check_986a460e49dd_21 e
example : tests check_986a460e49dd_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第二十三条（节选）　建设项目生成的具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_0126f2501054_23 : Rule := ⟨"建设项目生成的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0126f2501054_23 (e : Evidence) :
    review check_0126f2501054_23 e = .missing ↔ gap check_0126f2501054_23 e :=
  gap_iff check_0126f2501054_23 e
example : tests check_0126f2501054_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第十条（节选）　表及表前的工业热力设施，由工业热力经营单位负责；
办理管理主体
-/
def check_e37fe7aefd50_10 : Rule := ⟨"表及表前的工业热力设施，", "工业热力经营单位", .administer, "负责", false, false⟩
theorem rule_e37fe7aefd50_10 (e : Evidence) :
    review check_e37fe7aefd50_10 e = .missing ↔ gap check_e37fe7aefd50_10 e :=
  gap_iff check_e37fe7aefd50_10 e
example : tests check_e37fe7aefd50_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二十条（节选）　基金的具体管理办法，由市人民政府制定。
制定编制主体
-/
def check_9eb3f11d76c3_20 : Rule := ⟨"基金的具体管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9eb3f11d76c3_20 (e : Evidence) :
    review check_9eb3f11d76c3_20 e = .missing ↔ gap check_9eb3f11d76c3_20 e :=
  gap_iff check_9eb3f11d76c3_20 e
example : tests check_9eb3f11d76c3_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二十一条（节选）　奖励的具体办法，由市人民政府制定。
制定编制主体
-/
def check_9eb3f11d76c3_21 : Rule := ⟨"奖励的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9eb3f11d76c3_21 (e : Evidence) :
    review check_9eb3f11d76c3_21 e = .missing ↔ gap check_9eb3f11d76c3_21 e :=
  gap_iff check_9eb3f11d76c3_21 e
example : tests check_9eb3f11d76c3_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十条（节选）　部门档案馆的设置，由市档案行政管理部门统筹规划，
组织实施主体
-/
def check_f70145dd7620_10 : Rule := ⟨"部门档案馆的设置，", "市档案行政管理部门", .organize, "统筹规划", false, false⟩
theorem rule_f70145dd7620_10 (e : Evidence) :
    review check_f70145dd7620_10 e = .missing ↔ gap check_f70145dd7620_10 e :=
  gap_iff check_f70145dd7620_10 e
example : tests check_f70145dd7620_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十六条（节选）　综合档案馆收集档案范围的规定，由市档案行政管理部门制定并公布实施。
制定编制主体
-/
def check_f70145dd7620_16 : Rule := ⟨"综合档案馆收集档案范围的规定，", "市档案行政管理部门", .prepare, "制定并公布实施", false, false⟩
theorem rule_f70145dd7620_16 (e : Evidence) :
    review check_f70145dd7620_16 e = .missing ↔ gap check_f70145dd7620_16 e :=
  gap_iff check_f70145dd7620_16 e
example : tests check_f70145dd7620_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十一条（节选）　供热工程费的收取办法，由市人民政府依法制定。
制定编制主体
-/
def check_8bc4ec1029c8_11 : Rule := ⟨"供热工程费的收取办法，", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_8bc4ec1029c8_11 (e : Evidence) :
    review check_8bc4ec1029c8_11 e = .missing ↔ gap check_8bc4ec1029c8_11 e :=
  gap_iff check_8bc4ec1029c8_11 e
example : tests check_8bc4ec1029c8_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十二条（节选）　建设单位与物业买受人约定减免物业服务费的，减免费用由建设单位承担。
办理管理主体
-/
def check_81d0ef21968e_12 : Rule := ⟨"建设单位与物业买受人约定减免物业服务费的，减免费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_81d0ef21968e_12 (e : Evidence) :
    review check_81d0ef21968e_12 e = .missing ↔ gap check_81d0ef21968e_12 e :=
  gap_iff check_81d0ef21968e_12 e
example : tests check_81d0ef21968e_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十七条（节选）　擅自将科普场所改作他用的，由科普工作主管部门责令限期改正；
责令改正主体
-/
def check_8911e70accc4_37 : Rule := ⟨"擅自将科普场所改作他用的，", "科普工作主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_8911e70accc4_37 (e : Evidence) :
    review check_8911e70accc4_37 e = .missing ↔ gap check_8911e70accc4_37 e :=
  gap_iff check_8911e70accc4_37 e
example : tests check_8911e70accc4_37 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
