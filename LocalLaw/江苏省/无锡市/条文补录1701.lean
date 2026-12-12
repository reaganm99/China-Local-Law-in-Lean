import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十九条（节选）　市、县级市、区人民政府及其教育行政部门应当加强特殊教育学校（班）建设，
加强工作
-/
def check_823bd5d3c5d8_19 : Rule := ⟨"市、县级市、区人民政府及其教育行政部门", .strengthen, "特殊教育学校（班）建设"⟩
theorem rule_823bd5d3c5d8_19 (e : Evidence) :
    review check_823bd5d3c5d8_19 e = .missing ↔ gap check_823bd5d3c5d8_19 e :=
  gap_iff check_823bd5d3c5d8_19 e
example : tests check_823bd5d3c5d8_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十六条（节选）　市、县级市、区人民政府及其教育行政部门应当加强校长队伍建设，
加强工作
-/
def check_823bd5d3c5d8_26 : Rule := ⟨"市、县级市、区人民政府及其教育行政部门", .strengthen, "校长队伍建设"⟩
theorem rule_823bd5d3c5d8_26 (e : Evidence) :
    review check_823bd5d3c5d8_26 e = .missing ↔ gap check_823bd5d3c5d8_26 e :=
  gap_iff check_823bd5d3c5d8_26 e
example : tests check_823bd5d3c5d8_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第二十九条（节选）　市、县级市、区教育行政部门应当加强教育科研机构和队伍建设，
加强工作
-/
def check_823bd5d3c5d8_29 : Rule := ⟨"市、县级市、区教育行政部门", .strengthen, "教育科研机构和队伍建设"⟩
theorem rule_823bd5d3c5d8_29 (e : Evidence) :
    review check_823bd5d3c5d8_29 e = .missing ↔ gap check_823bd5d3c5d8_29 e :=
  gap_iff check_823bd5d3c5d8_29 e
example : tests check_823bd5d3c5d8_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第九条（节选）　市、县级市、区人民政府及其有关部门应当加强优化营商环境的法律、法规、规章和政策措施的宣传，
加强工作
-/
def check_fdb5285a6d90_9 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "优化营商环境的法律、法规、规章和政策措施的宣传"⟩
theorem rule_fdb5285a6d90_9 (e : Evidence) :
    review check_fdb5285a6d90_9 e = .missing ↔ gap check_fdb5285a6d90_9 e :=
  gap_iff check_fdb5285a6d90_9 e
example : tests check_fdb5285a6d90_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十条（节选）　市、县级市、区人民政府应当加强建设生态环境优美、城市文明典范、社会平安稳定、公共服务完善，
加强工作
-/
def check_fdb5285a6d90_60 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "建设生态环境优美、城市文明典范、社会平安稳定、公共服务完善"⟩
theorem rule_fdb5285a6d90_60 (e : Evidence) :
    review check_fdb5285a6d90_60 e = .missing ↔ gap check_fdb5285a6d90_60 e :=
  gap_iff check_fdb5285a6d90_60 e
example : tests check_fdb5285a6d90_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十条（节选）　市、县级市、区人民政府及其有关部门应当加强对世界文化遗产的保护和发掘力度，
加强工作
-/
def check_fdb5285a6d90_70 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "对世界文化遗产的保护和发掘力度"⟩
theorem rule_fdb5285a6d90_70 (e : Evidence) :
    review check_fdb5285a6d90_70 e = .missing ↔ gap check_fdb5285a6d90_70 e :=
  gap_iff check_fdb5285a6d90_70 e
example : tests check_fdb5285a6d90_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第七条（节选）　市、县级市、区人民政府及其有关部门应当加强对低空经济发展的宣传引导，
加强工作
-/
def check_87fabaf35add_7 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "对低空经济发展的宣传引导"⟩
theorem rule_87fabaf35add_7 (e : Evidence) :
    review check_87fabaf35add_7 e = .missing ↔ gap check_87fabaf35add_7 e :=
  gap_iff check_87fabaf35add_7 e
example : tests check_87fabaf35add_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十条（节选）　市、县级市、区人民政府及其有关部门应当加强低空经济领域知识产权保护，
加强工作
-/
def check_87fabaf35add_40 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "低空经济领域知识产权保护"⟩
theorem rule_87fabaf35add_40 (e : Evidence) :
    review check_87fabaf35add_40 e = .missing ↔ gap check_87fabaf35add_40 e :=
  gap_iff check_87fabaf35add_40 e
example : tests check_87fabaf35add_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第七条（节选）　市、县级市、区人民政府及其有关部门应当组织开展供水和节约用水的宣传教育，
组织开展活动
-/
def check_6c0c2b241c1d_7 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .organizeConduct, "供水和节约用水的宣传教育"⟩
theorem rule_6c0c2b241c1d_7 (e : Evidence) :
    review check_6c0c2b241c1d_7 e = .missing ↔ gap check_6c0c2b241c1d_7 e :=
  gap_iff check_6c0c2b241c1d_7 e
example : tests check_6c0c2b241c1d_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对公共交通事业的领导，
加强工作
-/
def check_2d1b19d5a5cd_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对公共交通事业的领导"⟩
theorem rule_2d1b19d5a5cd_4 (e : Evidence) :
    review check_2d1b19d5a5cd_4 e = .missing ↔ gap check_2d1b19d5a5cd_4 e :=
  gap_iff check_2d1b19d5a5cd_4 e
example : tests check_2d1b19d5a5cd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十条（节选）　交通运输、公安等有关部门以及公共交通经营企业应当加强安全乘车和安全应急知识宣传。
加强工作
-/
def check_2d1b19d5a5cd_40 : Rule := ⟨"交通运输、公安等有关部门以及公共交通经营企业", .strengthen, "安全乘车和安全应急知识宣传"⟩
theorem rule_2d1b19d5a5cd_40 (e : Evidence) :
    review check_2d1b19d5a5cd_40 e = .missing ↔ gap check_2d1b19d5a5cd_40 e :=
  gap_iff check_2d1b19d5a5cd_40 e
example : tests check_2d1b19d5a5cd_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对公路工作的组织领导，
加强工作
-/
def check_583625fa1c80_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对公路工作的组织领导"⟩
theorem rule_583625fa1c80_4 (e : Evidence) :
    review check_583625fa1c80_4 e = .missing ↔ gap check_583625fa1c80_4 e :=
  gap_iff check_583625fa1c80_4 e
example : tests check_583625fa1c80_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十九条（节选）　交通运输、公安等部门应当加强公路超限超载运输治理信息化建设，
加强工作
-/
def check_583625fa1c80_59 : Rule := ⟨"交通运输、公安等部门", .strengthen, "公路超限超载运输治理信息化建设"⟩
theorem rule_583625fa1c80_59 (e : Evidence) :
    review check_583625fa1c80_59 e = .missing ↔ gap check_583625fa1c80_59 e :=
  gap_iff check_583625fa1c80_59 e
example : tests check_583625fa1c80_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十六条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_277a9dd402aa_56 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_277a9dd402aa_56 (e : Evidence) :
    review check_277a9dd402aa_56 e = .missing ↔ gap check_277a9dd402aa_56 e :=
  gap_iff check_277a9dd402aa_56 e
example : tests check_277a9dd402aa_56 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十六条（节选）　市、县级市、区人民政府应当加强财政、金融、产业、区域、土地、投资、就业、消费等政策对发展规划实施的保障和支撑；
加强工作
-/
def check_f20523b276f8_26 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "财政、金融、产业、区域、土地、投资、就业、消费等政策对发展规划实施的保障和支撑"⟩
theorem rule_f20523b276f8_26 (e : Evidence) :
    review check_f20523b276f8_26 e = .missing ↔ gap check_f20523b276f8_26 e :=
  gap_iff check_f20523b276f8_26 e
example : tests check_f20523b276f8_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十八条（节选）　市、县级市、区人民政府应当加强对发展规划、专项规划、区域规划实施情况的动态监测、中期评估和总结评估。
加强工作
-/
def check_f20523b276f8_28 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对发展规划、专项规划、区域规划实施情况的动态监测、中期评估和总结评估"⟩
theorem rule_f20523b276f8_28 (e : Evidence) :
    review check_f20523b276f8_28 e = .missing ↔ gap check_f20523b276f8_28 e :=
  gap_iff check_f20523b276f8_28 e
example : tests check_f20523b276f8_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第十五条（节选）　传统村落所在地的县级市、区人民政府应当组织编制与村庄规划等相关规划相衔接的传统村落保护发展规划，
组织活动
-/
def check_11cef00b7965_15 : Rule := ⟨"传统村落所在地的县级市、区人民政府", .organize, "编制与村庄规划等相关规划相衔接的传统村落保护发展规划"⟩
theorem rule_11cef00b7965_15 (e : Evidence) :
    review check_11cef00b7965_15 e = .missing ↔ gap check_11cef00b7965_15 e :=
  gap_iff check_11cef00b7965_15 e
example : tests check_11cef00b7965_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第二十五条（节选）　市、县级市、区人民政府应当加强农村路灯及控制终端等道路照明设施建设，
加强工作
-/
def check_11cef00b7965_25 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "农村路灯及控制终端等道路照明设施建设"⟩
theorem rule_11cef00b7965_25 (e : Evidence) :
    review check_11cef00b7965_25 e = .missing ↔ gap check_11cef00b7965_25 e :=
  gap_iff check_11cef00b7965_25 e
example : tests check_11cef00b7965_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第八条（节选）　市、县级市人民政府应当组织城市绿化行政主管部门和自然资源规划行政主管部门等共同编制和论证城市绿化规划，
组织活动
-/
def check_de93a6ce8d7a_8 : Rule := ⟨"市、县级市人民政府", .organize, "城市绿化行政主管部门和自然资源规划行政主管部门等共同编制和论证城市绿化规划"⟩
theorem rule_de93a6ce8d7a_8 (e : Evidence) :
    review check_de93a6ce8d7a_8 e = .missing ↔ gap check_de93a6ce8d7a_8 e :=
  gap_iff check_de93a6ce8d7a_8 e
example : tests check_de93a6ce8d7a_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第四条（节选）　市、宜兴市人民政府应当加强对宜兴紫砂保护工作的组织领导，
加强工作
-/
def check_922c826c40d6_4 : Rule := ⟨"市、宜兴市人民政府", .strengthen, "对宜兴紫砂保护工作的组织领导"⟩
theorem rule_922c826c40d6_4 (e : Evidence) :
    review check_922c826c40d6_4 e = .missing ↔ gap check_922c826c40d6_4 e :=
  gap_iff check_922c826c40d6_4 e
example : tests check_922c826c40d6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十七条（节选）　市、县级市、区人民政府应当组织开展居家老年人能力综合评估工作，
组织开展活动
-/
def check_61d4f2868fa2_37 : Rule := ⟨"市、县级市、区人民政府", .organizeConduct, "居家老年人能力综合评估工作"⟩
theorem rule_61d4f2868fa2_37 (e : Evidence) :
    review check_61d4f2868fa2_37 e = .missing ↔ gap check_61d4f2868fa2_37 e :=
  gap_iff check_61d4f2868fa2_37 e
example : tests check_61d4f2868fa2_37 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十五条（节选）　居家养老服务机构应当加强居家养老服务从业人员专业技能培训和职业道德教育。
加强工作
-/
def check_61d4f2868fa2_45 : Rule := ⟨"居家养老服务机构", .strengthen, "居家养老服务从业人员专业技能培训和职业道德教育"⟩
theorem rule_61d4f2868fa2_45 (e : Evidence) :
    review check_61d4f2868fa2_45 e = .missing ↔ gap check_61d4f2868fa2_45 e :=
  gap_iff check_61d4f2868fa2_45 e
example : tests check_61d4f2868fa2_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十九条（节选）　市、县级市、区人民政府应当加强城市管理信息化建设，
加强工作
-/
def check_c19bf90261c5_39 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "城市管理信息化建设"⟩
theorem rule_c19bf90261c5_39 (e : Evidence) :
    review check_c19bf90261c5_39 e = .missing ↔ gap check_c19bf90261c5_39 e :=
  gap_iff check_c19bf90261c5_39 e
example : tests check_c19bf90261c5_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第四十五条（节选）　市容环卫作业服务企业应当加强职工待遇保障，
加强工作
-/
def check_c19bf90261c5_45 : Rule := ⟨"市容环卫作业服务企业", .strengthen, "职工待遇保障"⟩
theorem rule_c19bf90261c5_45 (e : Evidence) :
    review check_c19bf90261c5_45 e = .missing ↔ gap check_c19bf90261c5_45 e :=
  gap_iff check_c19bf90261c5_45 e
example : tests check_c19bf90261c5_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十五条（节选）　市城市管理部门应当加强建筑垃圾监管服务信息平台建设，
加强工作
-/
def check_48608b8dc31b_35 : Rule := ⟨"市城市管理部门", .strengthen, "建筑垃圾监管服务信息平台建设"⟩
theorem rule_48608b8dc31b_35 (e : Evidence) :
    review check_48608b8dc31b_35 e = .missing ↔ gap check_48608b8dc31b_35 e :=
  gap_iff check_48608b8dc31b_35 e
example : tests check_48608b8dc31b_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三条（节选）　市、县级市、区人民政府应当加强对建设工程质量管理工作的领导，
加强工作
-/
def check_baea46f1855e_3 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对建设工程质量管理工作的领导"⟩
theorem rule_baea46f1855e_3 (e : Evidence) :
    review check_baea46f1855e_3 e = .missing ↔ gap check_baea46f1855e_3 e :=
  gap_iff check_baea46f1855e_3 e
example : tests check_baea46f1855e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十一条（节选）　建设单位应当组织相关单位对维修质量进行检查和验收。
组织活动
-/
def check_baea46f1855e_51 : Rule := ⟨"建设单位", .organize, "相关单位对维修质量进行检查和验收"⟩
theorem rule_baea46f1855e_51 (e : Evidence) :
    review check_baea46f1855e_51 e = .missing ↔ gap check_baea46f1855e_51 e :=
  gap_iff check_baea46f1855e_51 e
example : tests check_baea46f1855e_51 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十条（节选）　市、县级市、区人民代表大会常务委员会应当加强工作统筹，
加强工作
-/
def check_c940665d0840_10 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", .strengthen, "工作统筹"⟩
theorem rule_c940665d0840_10 (e : Evidence) :
    review check_c940665d0840_10 e = .missing ↔ gap check_c940665d0840_10 e :=
  gap_iff check_c940665d0840_10 e
example : tests check_c940665d0840_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十二条（节选）　市、县级市、区人民代表大会常务委员会应当加强对本级人民政府有关开发区预算决算的审查监督和国有资产管理情况、政府债务管理情况的监督。
加强工作
-/
def check_c940665d0840_12 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", .strengthen, "对本级人民政府有关开发区预算决算的审查监督和国有资产管理情况、政府债务管理情况的监督"⟩
theorem rule_c940665d0840_12 (e : Evidence) :
    review check_c940665d0840_12 e = .missing ↔ gap check_c940665d0840_12 e :=
  gap_iff check_c940665d0840_12 e
example : tests check_c940665d0840_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十五条（节选）　市、县级市、区人民代表大会常务委员会应当加强开发区内的代表工作，
加强工作
-/
def check_c940665d0840_15 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", .strengthen, "开发区内的代表工作"⟩
theorem rule_c940665d0840_15 (e : Evidence) :
    review check_c940665d0840_15 e = .missing ↔ gap check_c940665d0840_15 e :=
  gap_iff check_c940665d0840_15 e
example : tests check_c940665d0840_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第二十一条（节选）　市、县级市、区人民代表大会常务委员会应当加强涉及开发区的代表建议、批评、意见办理工作，
加强工作
-/
def check_c940665d0840_21 : Rule := ⟨"市、县级市、区人民代表大会常务委员会", .strengthen, "涉及开发区的代表建议、批评、意见办理工作"⟩
theorem rule_c940665d0840_21 (e : Evidence) :
    review check_c940665d0840_21 e = .missing ↔ gap check_c940665d0840_21 e :=
  gap_iff check_c940665d0840_21 e
example : tests check_c940665d0840_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第四条（节选）　市、县级市、区人民政府应当加强房屋安全管理的组织领导，
加强工作
-/
def check_f073d67d341c_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "房屋安全管理的组织领导"⟩
theorem rule_f073d67d341c_4 (e : Evidence) :
    review check_f073d67d341c_4 e = .missing ↔ gap check_f073d67d341c_4 e :=
  gap_iff check_f073d67d341c_4 e
example : tests check_f073d67d341c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十一条（节选）　市、县级市住房城乡建设部门应当加强对房屋安全鉴定单位的监督管理。
加强工作
-/
def check_f073d67d341c_21 : Rule := ⟨"市、县级市住房城乡建设部门", .strengthen, "对房屋安全鉴定单位的监督管理"⟩
theorem rule_f073d67d341c_21 (e : Evidence) :
    review check_f073d67d341c_21 e = .missing ↔ gap check_f073d67d341c_21 e :=
  gap_iff check_f073d67d341c_21 e
example : tests check_f073d67d341c_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十二条（节选）　各级排水行政主管部门应当加强排水设施建设的工程质量监督。
加强工作
-/
def check_949201351e5f_12 : Rule := ⟨"各级排水行政主管部门", .strengthen, "排水设施建设的工程质量监督"⟩
theorem rule_949201351e5f_12 (e : Evidence) :
    review check_949201351e5f_12 e = .missing ↔ gap check_949201351e5f_12 e :=
  gap_iff check_949201351e5f_12 e
example : tests check_949201351e5f_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_a851c0dc8868_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_a851c0dc8868_4 (e : Evidence) :
    review check_a851c0dc8868_4 e = .missing ↔ gap check_a851c0dc8868_4 e :=
  gap_iff check_a851c0dc8868_4 e
example : tests check_a851c0dc8868_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十三条（节选）　市、县级市、区人民政府及其有关部门应当加强数字技术领域知识产权保护，
加强工作
-/
def check_0274cc242b2c_13 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "数字技术领域知识产权保护"⟩
theorem rule_0274cc242b2c_13 (e : Evidence) :
    review check_0274cc242b2c_13 e = .missing ↔ gap check_0274cc242b2c_13 e :=
  gap_iff check_0274cc242b2c_13 e
example : tests check_0274cc242b2c_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对数据工作的领导，
加强工作
-/
def check_e2b87a45285a_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_e2b87a45285a_4 (e : Evidence) :
    review check_e2b87a45285a_4 e = .missing ↔ gap check_e2b87a45285a_4 e :=
  gap_iff check_e2b87a45285a_4 e
example : tests check_e2b87a45285a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第三十六条（节选）　市场监管、城市管理、农业、卫生等行政主管部门应当加强协调配合，
加强工作
-/
def check_f8e4ccbfedfb_36 : Rule := ⟨"市场监管、城市管理、农业、卫生等行政主管部门", .strengthen, "协调配合"⟩
theorem rule_f8e4ccbfedfb_36 (e : Evidence) :
    review check_f8e4ccbfedfb_36 e = .missing ↔ gap check_f8e4ccbfedfb_36 e :=
  gap_iff check_f8e4ccbfedfb_36 e
example : tests check_f8e4ccbfedfb_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四条（节选）　市、县级市、区人民政府应当加强旅游业发展的组织和领导，
加强工作
-/
def check_f83dc4fde213_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "旅游业发展的组织和领导"⟩
theorem rule_f83dc4fde213_4 (e : Evidence) :
    review check_f83dc4fde213_4 e = .missing ↔ gap check_f83dc4fde213_4 e :=
  gap_iff check_f83dc4fde213_4 e
example : tests check_f83dc4fde213_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第五条（节选）　市、县级市、区人民政府应当加强对旅游工作的组织领导，
加强工作
-/
def check_59f5b49100cd_5 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对旅游工作的组织领导"⟩
theorem rule_59f5b49100cd_5 (e : Evidence) :
    review check_59f5b49100cd_5 e = .missing ↔ gap check_59f5b49100cd_5 e :=
  gap_iff check_59f5b49100cd_5 e
example : tests check_59f5b49100cd_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对档案工作的领导，
加强工作
-/
def check_494774c1e335_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对档案工作的领导"⟩
theorem rule_494774c1e335_4 (e : Evidence) :
    review check_494774c1e335_4 e = .missing ↔ gap check_494774c1e335_4 e :=
  gap_iff check_494774c1e335_4 e
example : tests check_494774c1e335_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第十三条（节选）　医疗机构应当加强新生儿残疾筛查工作，
加强工作
-/
def check_cd04728146cd_13 : Rule := ⟨"医疗机构", .strengthen, "新生儿残疾筛查工作"⟩
theorem rule_cd04728146cd_13 (e : Evidence) :
    review check_cd04728146cd_13 e = .missing ↔ gap check_cd04728146cd_13 e :=
  gap_iff check_cd04728146cd_13 e
example : tests check_cd04728146cd_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十八条（节选）　市、县级市、区人民政府应当组织水利、自然资源规划、生态环境、交通运输、农业农村等部门，
组织活动
-/
def check_163d6b0a7b41_48 : Rule := ⟨"市、县级市、区人民政府", .organize, "水利、自然资源规划、生态环境、交通运输、农业农村等部门"⟩
theorem rule_163d6b0a7b41_48 (e : Evidence) :
    review check_163d6b0a7b41_48 e = .missing ↔ gap check_163d6b0a7b41_48 e :=
  gap_iff check_163d6b0a7b41_48 e
example : tests check_163d6b0a7b41_48 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对水资源节约利用工作的领导，
加强工作
-/
def check_27c77244cd8b_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对水资源节约利用工作的领导"⟩
theorem rule_27c77244cd8b_4 (e : Evidence) :
    review check_27c77244cd8b_4 e = .missing ↔ gap check_27c77244cd8b_4 e :=
  gap_iff check_27c77244cd8b_4 e
example : tests check_27c77244cd8b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十一条（节选）　利用地下水的单位和个人应当加强地下水取水工程管理，
加强工作
-/
def check_27c77244cd8b_21 : Rule := ⟨"利用地下水的单位和个人", .strengthen, "地下水取水工程管理"⟩
theorem rule_27c77244cd8b_21 (e : Evidence) :
    review check_27c77244cd8b_21 e = .missing ↔ gap check_27c77244cd8b_21 e :=
  gap_iff check_27c77244cd8b_21 e
example : tests check_27c77244cd8b_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对河道管理工作的领导，
加强工作
-/
def check_5aba2b9d4b26_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对河道管理工作的领导"⟩
theorem rule_5aba2b9d4b26_4 (e : Evidence) :
    review check_5aba2b9d4b26_4 e = .missing ↔ gap check_5aba2b9d4b26_4 e :=
  gap_iff check_5aba2b9d4b26_4 e
example : tests check_5aba2b9d4b26_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第十三条（节选）　市、县级市、区人民政府应当加强水网建设，
加强工作
-/
def check_5aba2b9d4b26_13 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "水网建设"⟩
theorem rule_5aba2b9d4b26_13 (e : Evidence) :
    review check_5aba2b9d4b26_13 e = .missing ↔ gap check_5aba2b9d4b26_13 e :=
  gap_iff check_5aba2b9d4b26_13 e
example : tests check_5aba2b9d4b26_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十一条（节选）　市、县级市、区人民政府及其相关部门应当加强涉河历史文化遗产的保护，
加强工作
-/
def check_5aba2b9d4b26_41 : Rule := ⟨"市、县级市、区人民政府及其相关部门", .strengthen, "涉河历史文化遗产的保护"⟩
theorem rule_5aba2b9d4b26_41 (e : Evidence) :
    review check_5aba2b9d4b26_41 e = .missing ↔ gap check_5aba2b9d4b26_41 e :=
  gap_iff check_5aba2b9d4b26_41 e
example : tests check_5aba2b9d4b26_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三条（节选）　市、县级市人民政府应当加强对测绘工作的领导，
加强工作
-/
def check_e4502911af3b_3 : Rule := ⟨"市、县级市人民政府", .strengthen, "对测绘工作的领导"⟩
theorem rule_e4502911af3b_3 (e : Evidence) :
    review check_e4502911af3b_3 e = .missing ↔ gap check_e4502911af3b_3 e :=
  gap_iff check_e4502911af3b_3 e
example : tests check_e4502911af3b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第四条（节选）　市、县级市、区人民政府应当加强海绵城市建设领导，
加强工作
-/
def check_7af869af640b_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "海绵城市建设领导"⟩
theorem rule_7af869af640b_4 (e : Evidence) :
    review check_7af869af640b_4 e = .missing ↔ gap check_7af869af640b_4 e :=
  gap_iff check_7af869af640b_4 e
example : tests check_7af869af640b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第五条（节选）　市、县级市、区人民政府应当加强湿地保护工作的领导，
加强工作
-/
def check_11af47361a40_5 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "湿地保护工作的领导"⟩
theorem rule_11af47361a40_5 (e : Evidence) :
    review check_11af47361a40_5 e = .missing ↔ gap check_11af47361a40_5 e :=
  gap_iff check_11af47361a40_5 e
example : tests check_11af47361a40_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_4034f05c8b82_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_4034f05c8b82_4 (e : Evidence) :
    review check_4034f05c8b82_4 e = .missing ↔ gap check_4034f05c8b82_4 e :=
  gap_iff check_4034f05c8b82_4 e
example : tests check_4034f05c8b82_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对献血工作的领导，
加强工作
-/
def check_9dd445fd9ce9_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对献血工作的领导"⟩
theorem rule_9dd445fd9ce9_4 (e : Evidence) :
    review check_9dd445fd9ce9_4 e = .missing ↔ gap check_9dd445fd9ce9_4 e :=
  gap_iff check_9dd445fd9ce9_4 e
example : tests check_9dd445fd9ce9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三条（节选）　市、县级市、区人民政府应当加强对电梯安全监督管理工作的领导，
加强工作
-/
def check_899c1a097606_3 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对电梯安全监督管理工作的领导"⟩
theorem rule_899c1a097606_3 (e : Evidence) :
    review check_899c1a097606_3 e = .missing ↔ gap check_899c1a097606_3 e :=
  gap_iff check_899c1a097606_3 e
example : tests check_899c1a097606_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第四条（节选）　市、县级市、区人民政府应当加强对知识产权促进和保护工作的领导，
加强工作
-/
def check_dbbea5e914b4_4 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对知识产权促进和保护工作的领导"⟩
theorem rule_dbbea5e914b4_4 (e : Evidence) :
    review check_dbbea5e914b4_4 e = .missing ↔ gap check_dbbea5e914b4_4 e :=
  gap_iff check_dbbea5e914b4_4 e
example : tests check_dbbea5e914b4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十三条（节选）　市、县级市、区人民政府应当组织市场监管、农业农村等部门制定本行政区域的食品安全年度监督管理计划，
组织活动
-/
def check_db966d46a0bc_13 : Rule := ⟨"市、县级市、区人民政府", .organize, "市场监管、农业农村等部门制定本行政区域的食品安全年度监督管理计划"⟩
theorem rule_db966d46a0bc_13 (e : Evidence) :
    review check_db966d46a0bc_13 e = .missing ↔ gap check_db966d46a0bc_13 e :=
  gap_iff check_db966d46a0bc_13 e
example : tests check_db966d46a0bc_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十七条（节选）　市、县级市、区人民政府应当加强公益性、行业性和新型社会组织建设，
加强工作
-/
def check_db966d46a0bc_67 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "公益性、行业性和新型社会组织建设"⟩
theorem rule_db966d46a0bc_67 (e : Evidence) :
    review check_db966d46a0bc_67 e = .missing ↔ gap check_db966d46a0bc_67 e :=
  gap_iff check_db966d46a0bc_67 e
example : tests check_db966d46a0bc_67 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十五条（节选）　市、县级市、区人民政府应当加强科技孵化载体建设，
加强工作
-/
def check_89eadd110cc4_45 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "科技孵化载体建设"⟩
theorem rule_89eadd110cc4_45 (e : Evidence) :
    review check_89eadd110cc4_45 e = .missing ↔ gap check_89eadd110cc4_45 e :=
  gap_iff check_89eadd110cc4_45 e
example : tests check_89eadd110cc4_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第八条（节选）　市、县级市、区人民政府及其有关部门应当组织开展多种形式的精神卫生宣传工作，
组织开展活动
-/
def check_e19c0cc1029a_8 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .organizeConduct, "多种形式的精神卫生宣传工作"⟩
theorem rule_e19c0cc1029a_8 (e : Evidence) :
    review check_e19c0cc1029a_8 e = .missing ↔ gap check_e19c0cc1029a_8 e :=
  gap_iff check_e19c0cc1029a_8 e
example : tests check_e19c0cc1029a_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十条（节选）　人力资源社会保障、教育等部门应当加强对职业培训机构利用互联网技术开展线上培训的监管，
加强工作
-/
def check_1b9d89d6a25f_20 : Rule := ⟨"人力资源社会保障、教育等部门", .strengthen, "对职业培训机构利用互联网技术开展线上培训的监管"⟩
theorem rule_1b9d89d6a25f_20 (e : Evidence) :
    review check_1b9d89d6a25f_20 e = .missing ↔ gap check_1b9d89d6a25f_20 e :=
  gap_iff check_1b9d89d6a25f_20 e
example : tests check_1b9d89d6a25f_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第五条（节选）　市、县级市、区人民政府应当加强对锡剧保护传承工作的领导，
加强工作
-/
def check_dfae19bd5462_5 : Rule := ⟨"市、县级市、区人民政府", .strengthen, "对锡剧保护传承工作的领导"⟩
theorem rule_dfae19bd5462_5 (e : Evidence) :
    review check_dfae19bd5462_5 e = .missing ↔ gap check_dfae19bd5462_5 e :=
  gap_iff check_dfae19bd5462_5 e
example : tests check_dfae19bd5462_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第二十条（节选）　市、县级市、区人民政府及其有关部门应当加强锡剧传播推广，
加强工作
-/
def check_dfae19bd5462_20 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .strengthen, "锡剧传播推广"⟩
theorem rule_dfae19bd5462_20 (e : Evidence) :
    review check_dfae19bd5462_20 e = .missing ↔ gap check_dfae19bd5462_20 e :=
  gap_iff check_dfae19bd5462_20 e
example : tests check_dfae19bd5462_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十二条（节选）　检察机关和监察、审计、建设等部门应当加强对重大建设项目预防职务犯罪工作的指导，
加强工作
-/
def check_5aa3f0165e47_22 : Rule := ⟨"检察机关和监察、审计、建设等部门", .strengthen, "对重大建设项目预防职务犯罪工作的指导"⟩
theorem rule_5aa3f0165e47_22 (e : Evidence) :
    review check_5aa3f0165e47_22 e = .missing ↔ gap check_5aa3f0165e47_22 e :=
  gap_iff check_5aa3f0165e47_22 e
example : tests check_5aa3f0165e47_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
