import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第十条（节选）　县级以上人民政府应当加强革命老区美丽乡村建设，
加强工作
-/
def check_29a923e2d56e_10 : Rule := ⟨"县级以上人民政府", .strengthen, "革命老区美丽乡村建设"⟩
theorem rule_29a923e2d56e_10 (e : Evidence) :
    review check_29a923e2d56e_10 e = .missing ↔ gap check_29a923e2d56e_10 e :=
  gap_iff check_29a923e2d56e_10 e
example : tests check_29a923e2d56e_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十条（节选）　乡镇人民政府应当组织村民委员会以及村道沿线的单位和个人做好本行政区域内农村公路路产路权的保护；
组织活动
-/
def check_77511b143c63_40 : Rule := ⟨"乡镇人民政府", .organize, "村民委员会以及村道沿线的单位和个人做好本行政区域内农村公路路产路权的保护"⟩
theorem rule_77511b143c63_40 (e : Evidence) :
    review check_77511b143c63_40 e = .missing ↔ gap check_77511b143c63_40 e :=
  gap_iff check_77511b143c63_40 e
example : tests check_77511b143c63_40 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第十九条（节选）　备案审查工作机构、相关专门委员会和常务委员会工作机构应当加强沟通协作，
加强工作
-/
def check_b59bc37483d7_19 : Rule := ⟨"备案审查工作机构、相关专门委员会和常务委员会工作机构", .strengthen, "沟通协作"⟩
theorem rule_b59bc37483d7_19 (e : Evidence) :
    review check_b59bc37483d7_19 e = .missing ↔ gap check_b59bc37483d7_19 e :=
  gap_iff check_b59bc37483d7_19 e
example : tests check_b59bc37483d7_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第二十三条（节选）　县级以上人民政府应当加强地下水超采区的节水管理，
加强工作
-/
def check_49950c55d872_23 : Rule := ⟨"县级以上人民政府", .strengthen, "地下水超采区的节水管理"⟩
theorem rule_49950c55d872_23 (e : Evidence) :
    review check_49950c55d872_23 e = .missing ↔ gap check_49950c55d872_23 e :=
  gap_iff check_49950c55d872_23 e
example : tests check_49950c55d872_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十八条（节选）　市、县人民政府城镇供水行政主管部门、卫生行政主管部门应当加强对二次供水活动的监督管理。
加强工作
-/
def check_d8df6690cc69_18 : Rule := ⟨"市、县人民政府城镇供水行政主管部门、卫生行政主管部门", .strengthen, "对二次供水活动的监督管理"⟩
theorem rule_d8df6690cc69_18 (e : Evidence) :
    review check_d8df6690cc69_18 e = .missing ↔ gap check_d8df6690cc69_18 e :=
  gap_iff check_d8df6690cc69_18 e
example : tests check_d8df6690cc69_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十条（节选）　市、县人民政府应当组织发展改革、建设、城乡规划、水、卫生、国土资源、环境保护等行政主管部门编制城镇供水水源开发利用规划。
组织活动
-/
def check_d8df6690cc69_20 : Rule := ⟨"市、县人民政府", .organize, "发展改革、建设、城乡规划、水、卫生、国土资源、环境保护等行政主管部门编制城镇供水水源开发利用规划"⟩
theorem rule_d8df6690cc69_20 (e : Evidence) :
    review check_d8df6690cc69_20 e = .missing ↔ gap check_d8df6690cc69_20 e :=
  gap_iff check_d8df6690cc69_20 e
example : tests check_d8df6690cc69_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五条（节选）　县级以上人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_685a58746ce8_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_685a58746ce8_5 (e : Evidence) :
    review check_685a58746ce8_5 e = .missing ↔ gap check_685a58746ce8_5 e :=
  gap_iff check_685a58746ce8_5 e
example : tests check_685a58746ce8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第二十条（节选）　各级人民政府应当加强乡村医疗卫生人才队伍建设，
加强工作
-/
def check_2a24444358fe_20 : Rule := ⟨"各级人民政府", .strengthen, "乡村医疗卫生人才队伍建设"⟩
theorem rule_2a24444358fe_20 (e : Evidence) :
    review check_2a24444358fe_20 e = .missing ↔ gap check_2a24444358fe_20 e :=
  gap_iff check_2a24444358fe_20 e
example : tests check_2a24444358fe_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第十一条（节选）　学校应当开展生活垃圾分类以及其他固体废物污染环境防治知识普及和教育。
开展活动
-/
def check_0f9032ecef29_11 : Rule := ⟨"学校", .conduct, "生活垃圾分类以及其他固体废物污染环境防治知识普及和教育"⟩
theorem rule_0f9032ecef29_11 (e : Evidence) :
    review check_0f9032ecef29_11 e = .missing ↔ gap check_0f9032ecef29_11 e :=
  gap_iff check_0f9032ecef29_11 e
example : tests check_0f9032ecef29_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十七条（节选）　矿山企业应当加强对废物贮存设施和废弃矿场的管理，
加强工作
-/
def check_f81f171ae96c_17 : Rule := ⟨"矿山企业", .strengthen, "对废物贮存设施和废弃矿场的管理"⟩
theorem rule_f81f171ae96c_17 (e : Evidence) :
    review check_f81f171ae96c_17 e = .missing ↔ gap check_f81f171ae96c_17 e :=
  gap_iff check_f81f171ae96c_17 e
example : tests check_f81f171ae96c_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十四条（节选）　省、设区的市人民政府生态环境主管部门应当加强畜禽养殖污染防治的统一监督管理，
加强工作
-/
def check_f81f171ae96c_24 : Rule := ⟨"省、设区的市人民政府生态环境主管部门", .strengthen, "畜禽养殖污染防治的统一监督管理"⟩
theorem rule_f81f171ae96c_24 (e : Evidence) :
    review check_f81f171ae96c_24 e = .missing ↔ gap check_f81f171ae96c_24 e :=
  gap_iff check_f81f171ae96c_24 e
example : tests check_f81f171ae96c_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第八条（节选）　国家机关、群团组织、基层群众性自治组织应当开展男女平等基本国策和保障妇女合法权益的宣传教育和公益活动。
开展活动
-/
def check_a8e4bc7c704c_8 : Rule := ⟨"国家机关、群团组织、基层群众性自治组织", .conduct, "男女平等基本国策和保障妇女合法权益的宣传教育和公益活动"⟩
theorem rule_a8e4bc7c704c_8 (e : Evidence) :
    review check_a8e4bc7c704c_8 e = .missing ↔ gap check_a8e4bc7c704c_8 e :=
  gap_iff check_a8e4bc7c704c_8 e
example : tests check_a8e4bc7c704c_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十四条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强红色档案保护工作，
加强工作
-/
def check_2e0a6486a30a_14 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .strengthen, "红色档案保护工作"⟩
theorem rule_2e0a6486a30a_14 (e : Evidence) :
    review check_2e0a6486a30a_14 e = .missing ↔ gap check_2e0a6486a30a_14 e :=
  gap_iff check_2e0a6486a30a_14 e
example : tests check_2e0a6486a30a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十六条（节选）　机关、团体、企业事业单位和其他组织应当加强科技创新策源地、新兴产业聚集地、改革开放新高地、经济社会发展全面绿色转型区建设档案以及其他对经济社会发展有重要影响的事项档案的收集、整理和归档。
加强工作
-/
def check_2e0a6486a30a_16 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "科技创新策源地、新兴产业聚集地、改革开放新高地、经济社会发展全面绿色转型区建设档案以及其他对经济社会发展有重要影响的事项档案的收集、整理和归档"⟩
theorem rule_2e0a6486a30a_16 (e : Evidence) :
    review check_2e0a6486a30a_16 e = .missing ↔ gap check_2e0a6486a30a_16 e :=
  gap_iff check_2e0a6486a30a_16 e
example : tests check_2e0a6486a30a_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十八条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强对徽州文化、长江文化、淮河文化、大运河文化和黄梅戏文化档案的开发利用，
加强工作
-/
def check_2e0a6486a30a_18 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .strengthen, "对徽州文化、长江文化、淮河文化、大运河文化和黄梅戏文化档案的开发利用"⟩
theorem rule_2e0a6486a30a_18 (e : Evidence) :
    review check_2e0a6486a30a_18 e = .missing ↔ gap check_2e0a6486a30a_18 e :=
  gap_iff check_2e0a6486a30a_18 e
example : tests check_2e0a6486a30a_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十九条（节选）　机关、团体、企业事业单位和其他组织应当加强建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档。
加强工作
-/
def check_2e0a6486a30a_19 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档"⟩
theorem rule_2e0a6486a30a_19 (e : Evidence) :
    review check_2e0a6486a30a_19 e = .missing ↔ gap check_2e0a6486a30a_19 e :=
  gap_iff check_2e0a6486a30a_19 e
example : tests check_2e0a6486a30a_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十六条（节选）　县级以上档案主管部门应当加强统筹协调，
加强工作
-/
def check_2e0a6486a30a_26 : Rule := ⟨"县级以上档案主管部门", .strengthen, "统筹协调"⟩
theorem rule_2e0a6486a30a_26 (e : Evidence) :
    review check_2e0a6486a30a_26 e = .missing ↔ gap check_2e0a6486a30a_26 e :=
  gap_iff check_2e0a6486a30a_26 e
example : tests check_2e0a6486a30a_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三条（节选）　各级人民政府应当加强对母婴保健工作的领导，
加强工作
-/
def check_69b69d4a2061_3 : Rule := ⟨"各级人民政府", .strengthen, "对母婴保健工作的领导"⟩
theorem rule_69b69d4a2061_3 (e : Evidence) :
    review check_69b69d4a2061_3 e = .missing ↔ gap check_69b69d4a2061_3 e :=
  gap_iff check_69b69d4a2061_3 e
example : tests check_69b69d4a2061_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第六条（节选）　各级人民政府和县级以上人民政府有关部门应当加强野生动物保护的宣传教育和科学知识普及工作；
加强工作
-/
def check_ef072dd92fd9_6 : Rule := ⟨"各级人民政府和县级以上人民政府有关部门", .strengthen, "野生动物保护的宣传教育和科学知识普及工作"⟩
theorem rule_ef072dd92fd9_6 (e : Evidence) :
    review check_ef072dd92fd9_6 e = .missing ↔ gap check_ef072dd92fd9_6 e :=
  gap_iff check_ef072dd92fd9_6 e
example : tests check_ef072dd92fd9_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十四条（节选）　市政设施主管部门应当加强对市政设施养护、维修的监督检查，
加强工作
-/
def check_e721475e534e_24 : Rule := ⟨"市政设施主管部门", .strengthen, "对市政设施养护、维修的监督检查"⟩
theorem rule_e721475e534e_24 (e : Evidence) :
    review check_e721475e534e_24 e = .missing ↔ gap check_e721475e534e_24 e :=
  gap_iff check_e721475e534e_24 e
example : tests check_e721475e534e_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第四条（节选）　各级人民政府应当加强对抗旱工作的领导，
加强工作
-/
def check_38276d6bed22_4 : Rule := ⟨"各级人民政府", .strengthen, "对抗旱工作的领导"⟩
theorem rule_38276d6bed22_4 (e : Evidence) :
    review check_38276d6bed22_4 e = .missing ↔ gap check_38276d6bed22_4 e :=
  gap_iff check_38276d6bed22_4 e
example : tests check_38276d6bed22_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第四条（节选）　上级人民政府教育督导委员会应当加强对下级人民政府教育督导委员会的指导和管理。
加强工作
-/
def check_96c7bb66ac1e_4 : Rule := ⟨"上级人民政府教育督导委员会", .strengthen, "对下级人民政府教育督导委员会的指导和管理"⟩
theorem rule_96c7bb66ac1e_4 (e : Evidence) :
    review check_96c7bb66ac1e_4 e = .missing ↔ gap check_96c7bb66ac1e_4 e :=
  gap_iff check_96c7bb66ac1e_4 e
example : tests check_96c7bb66ac1e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第八条（节选）　教育督导机构应当加强对督学实施督导活动的管理，
加强工作
-/
def check_96c7bb66ac1e_8 : Rule := ⟨"教育督导机构", .strengthen, "对督学实施督导活动的管理"⟩
theorem rule_96c7bb66ac1e_8 (e : Evidence) :
    review check_96c7bb66ac1e_8 e = .missing ↔ gap check_96c7bb66ac1e_8 e :=
  gap_iff check_96c7bb66ac1e_8 e
example : tests check_96c7bb66ac1e_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十条（节选）　无线电管理机构应当加强对无线电发射设备型号核准证取得、销售备案等的监督检查。
加强工作
-/
def check_679c8df46a00_30 : Rule := ⟨"无线电管理机构", .strengthen, "对无线电发射设备型号核准证取得、销售备案等的监督检查"⟩
theorem rule_679c8df46a00_30 (e : Evidence) :
    review check_679c8df46a00_30 e = .missing ↔ gap check_679c8df46a00_30 e :=
  gap_iff check_679c8df46a00_30 e
example : tests check_679c8df46a00_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织应当开展民族团结宣传教育活动。
开展活动
-/
def check_0c2e78fc951c_6 : Rule := ⟨"国家机关、企业事业单位和其他组织", .conduct, "民族团结宣传教育活动"⟩
theorem rule_0c2e78fc951c_6 (e : Evidence) :
    review check_0c2e78fc951c_6 e = .missing ↔ gap check_0c2e78fc951c_6 e :=
  gap_iff check_0c2e78fc951c_6 e
example : tests check_0c2e78fc951c_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第六条（节选）　县级以上气象主管机构、有关部门应当开展气候资源开发利用和保护法律法规、政策及相关知识的宣传，
开展活动
-/
def check_5c471251fbd6_6 : Rule := ⟨"县级以上气象主管机构、有关部门", .conduct, "气候资源开发利用和保护法律法规、政策及相关知识的宣传"⟩
theorem rule_5c471251fbd6_6 (e : Evidence) :
    review check_5c471251fbd6_6 e = .missing ↔ gap check_5c471251fbd6_6 e :=
  gap_iff check_5c471251fbd6_6 e
example : tests check_5c471251fbd6_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门应当加强对水工程安全的监督管理，
加强工作
-/
def check_8c4a1da34f05_11 : Rule := ⟨"县级以上人民政府水行政主管部门", .strengthen, "对水工程安全的监督管理"⟩
theorem rule_8c4a1da34f05_11 (e : Evidence) :
    review check_8c4a1da34f05_11 e = .missing ↔ gap check_8c4a1da34f05_11 e :=
  gap_iff check_8c4a1da34f05_11 e
example : tests check_8c4a1da34f05_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织应当开展科普工作。
开展活动
-/
def check_253f3f6f4997_4 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织和其他组织", .conduct, "科普工作"⟩
theorem rule_253f3f6f4997_4 (e : Evidence) :
    review check_253f3f6f4997_4 e = .missing ↔ gap check_253f3f6f4997_4 e :=
  gap_iff check_253f3f6f4997_4 e
example : tests check_253f3f6f4997_4 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十条（节选）　科学技术协会应当组织开展群众性、社会性、经常性的科普活动，
组织开展活动
-/
def check_253f3f6f4997_10 : Rule := ⟨"科学技术协会", .organizeConduct, "群众性、社会性、经常性的科普活动"⟩
theorem rule_253f3f6f4997_10 (e : Evidence) :
    review check_253f3f6f4997_10 e = .missing ↔ gap check_253f3f6f4997_10 e :=
  gap_iff check_253f3f6f4997_10 e
example : tests check_253f3f6f4997_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十五条（节选）　影视生产、发行和放映机构应当加强科普影视作品的制作、发行和放映；
加强工作
-/
def check_253f3f6f4997_25 : Rule := ⟨"影视生产、发行和放映机构", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_253f3f6f4997_25 (e : Evidence) :
    review check_253f3f6f4997_25 e = .missing ↔ gap check_253f3f6f4997_25 e :=
  gap_iff check_253f3f6f4997_25 e
example : tests check_253f3f6f4997_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第九条（节选）　县级以上宣传、党史研究、档案、文化和旅游、退役军人事务等部门应当组织开展红色资源专项调查和征集、抢救工作，
组织开展活动
-/
def check_e62c607305a7_9 : Rule := ⟨"县级以上宣传、党史研究、档案、文化和旅游、退役军人事务等部门", .organizeConduct, "红色资源专项调查和征集、抢救工作"⟩
theorem rule_e62c607305a7_9 (e : Evidence) :
    review check_e62c607305a7_9 e = .missing ↔ gap check_e62c607305a7_9 e :=
  gap_iff check_e62c607305a7_9 e
example : tests check_e62c607305a7_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第二十四条（节选）　县级以上人民政府有关部门应当加强城市节约用电管理，
加强工作
-/
def check_2b082d3eb167_24 : Rule := ⟨"县级以上人民政府有关部门", .strengthen, "城市节约用电管理"⟩
theorem rule_2b082d3eb167_24 (e : Evidence) :
    review check_2b082d3eb167_24 e = .missing ↔ gap check_2b082d3eb167_24 e :=
  gap_iff check_2b082d3eb167_24 e
example : tests check_2b082d3eb167_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第四十一条（节选）　邮政管理部门应当加强邮政行业安全运行的监测预警，
加强工作
-/
def check_38ca8aab94c8_41 : Rule := ⟨"邮政管理部门", .strengthen, "邮政行业安全运行的监测预警"⟩
theorem rule_38ca8aab94c8_41 (e : Evidence) :
    review check_38ca8aab94c8_41 e = .missing ↔ gap check_38ca8aab94c8_41 e :=
  gap_iff check_38ca8aab94c8_41 e
example : tests check_38ca8aab94c8_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第九条（节选）　各级人民政府、有关部门和单位应当加强铁路安全宣传教育，
加强工作
-/
def check_312269b9ddcc_9 : Rule := ⟨"各级人民政府、有关部门和单位", .strengthen, "铁路安全宣传教育"⟩
theorem rule_312269b9ddcc_9 (e : Evidence) :
    review check_312269b9ddcc_9 e = .missing ↔ gap check_312269b9ddcc_9 e :=
  gap_iff check_312269b9ddcc_9 e
example : tests check_312269b9ddcc_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十五条（节选）　沿江县级以上人民政府应当加强对利用船舶非法转移和倾倒固体废物行为的联防联控。
加强工作
-/
def check_a0207cd7bf41_15 : Rule := ⟨"沿江县级以上人民政府", .strengthen, "对利用船舶非法转移和倾倒固体废物行为的联防联控"⟩
theorem rule_a0207cd7bf41_15 (e : Evidence) :
    review check_a0207cd7bf41_15 e = .missing ↔ gap check_a0207cd7bf41_15 e :=
  gap_iff check_a0207cd7bf41_15 e
example : tests check_a0207cd7bf41_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十二条（节选）　地震重点监视防御区和郯庐断裂带沿线地区的县级以上人民政府应当加强防震减灾工作，
加强工作
-/
def check_ef08af2fbc0a_12 : Rule := ⟨"地震重点监视防御区和郯庐断裂带沿线地区的县级以上人民政府", .strengthen, "防震减灾工作"⟩
theorem rule_ef08af2fbc0a_12 (e : Evidence) :
    review check_ef08af2fbc0a_12 e = .missing ↔ gap check_ef08af2fbc0a_12 e :=
  gap_iff check_ef08af2fbc0a_12 e
example : tests check_ef08af2fbc0a_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十二条（节选）　省人民政府地震工作主管部门和住房城乡建设、国土资源、水利、交通等部门应当组织有关专家开展地震活动对相关建设工程破坏机理的调查评估，
组织活动
-/
def check_ef08af2fbc0a_32 : Rule := ⟨"省人民政府地震工作主管部门和住房城乡建设、国土资源、水利、交通等部门", .organize, "有关专家开展地震活动对相关建设工程破坏机理的调查评估"⟩
theorem rule_ef08af2fbc0a_32 (e : Evidence) :
    review check_ef08af2fbc0a_32 e = .missing ↔ gap check_ef08af2fbc0a_32 e :=
  gap_iff check_ef08af2fbc0a_32 e
example : tests check_ef08af2fbc0a_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三十六条（节选）　非煤矿山行业主管部门应当加强备案管理工作，
加强工作
-/
def check_9a6a6185dab3_36 : Rule := ⟨"非煤矿山行业主管部门", .strengthen, "备案管理工作"⟩
theorem rule_9a6a6185dab3_36 (e : Evidence) :
    review check_9a6a6185dab3_36 e = .missing ↔ gap check_9a6a6185dab3_36 e :=
  gap_iff check_9a6a6185dab3_36 e
example : tests check_9a6a6185dab3_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
