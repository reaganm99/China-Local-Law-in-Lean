import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十四条（节选）　乌江流域县级以上人民政府负责划定河道、湖泊管理范围，
分工和事项分别核对
-/
def check_560d0390d2af_14 : Rule :=
  ⟨"乌江流域县级以上人民政府", "", .responsible, none, "划定河道、湖泊管理范围"⟩
theorem rule_560d0390d2af_14 (e : Evidence) :
    review check_560d0390d2af_14 e = .matched ↔ confirmed check_560d0390d2af_14 e :=
  matched_iff check_560d0390d2af_14 e
example : tests check_560d0390d2af_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第四十六条（节选）　乌江流域县级以上人民政府负责本行政区域内磷石膏污染防治工作，
分工和明示地域核对
-/
def check_560d0390d2af_46 : Rule :=
  ⟨"乌江流域县级以上人民政府", "", .responsible, (some "本行政区域内"), "磷石膏污染防治工作"⟩
theorem rule_560d0390d2af_46 (e : Evidence) :
    review check_560d0390d2af_46 e = .matched ↔ confirmed check_560d0390d2af_46 e :=
  matched_iff check_560d0390d2af_46 e
example : tests check_560d0390d2af_46 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十五条（节选）　法定产品质量监督检验机构承担产品质量的监督检验、公证性评价检验，
分工和事项分别核对
-/
def check_aa7ebbb6ff91_15 : Rule :=
  ⟨"法定产品质量监督检验机构", "", .undertake, none, "产品质量的监督检验、公证性评价检验"⟩
theorem rule_aa7ebbb6ff91_15 (e : Evidence) :
    review check_aa7ebbb6ff91_15 e = .matched ↔ confirmed check_aa7ebbb6ff91_15 e :=
  matched_iff check_aa7ebbb6ff91_15 e
example : tests check_aa7ebbb6ff91_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十五条（节选）　自治州的县级人民政府组织编制城乡、土地等方面的规划，
分工和事项分别核对
-/
def check_35fdb7b54d77_15 : Rule :=
  ⟨"自治州的县级人民政府", "", .organize, none, "编制城乡、土地等方面的规划"⟩
theorem rule_35fdb7b54d77_15 (e : Evidence) :
    review check_35fdb7b54d77_15 e = .matched ↔ confirmed check_35fdb7b54d77_15 e :=
  matched_iff check_35fdb7b54d77_15 e
example : tests check_35fdb7b54d77_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第七条（节选）　县级农业行政部门负责乡、镇农业技术推广机构的政策、业务指导和人员、资产、财务管理，
分工和事项分别核对
-/
def check_84fb2e1917f4_7 : Rule :=
  ⟨"县级农业行政部门", "", .responsible, none, "乡、镇农业技术推广机构的政策、业务指导和人员、资产、财务管理"⟩
theorem rule_84fb2e1917f4_7 (e : Evidence) :
    review check_84fb2e1917f4_7 e = .matched ↔ confirmed check_84fb2e1917f4_7 e :=
  matched_iff check_84fb2e1917f4_7 e
example : tests check_84fb2e1917f4_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第六条（节选）　省人民政府负责全省大数据安全保障工作，
分工和明示地域核对
-/
def check_a29264758ec6_6 : Rule :=
  ⟨"省人民政府", "", .responsible, (some "全省"), "大数据安全保障工作"⟩
theorem rule_a29264758ec6_6 (e : Evidence) :
    review check_a29264758ec6_6 e = .matched ↔ confirmed check_a29264758ec6_6 e :=
  matched_iff check_a29264758ec6_6 e
example : tests check_a29264758ec6_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第五条（节选）　各级基层群众自治指导监督部门负责指导和监督城市基层群众自治工作。
分工和事项分别核对
-/
def check_39e9a4982da2_5 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督城市基层群众自治工作"⟩
theorem rule_39e9a4982da2_5 (e : Evidence) :
    review check_39e9a4982da2_5 e = .matched ↔ confirmed check_39e9a4982da2_5 e :=
  matched_iff check_39e9a4982da2_5 e
example : tests check_39e9a4982da2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第六条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，
分工和事项分别核对
-/
def check_8c87335f528a_6 : Rule :=
  ⟨"县级以上人民政府妇女儿童工作委员会", "", .responsible, none, "组织、协调、指导、督促有关部门做好妇女权益的保障工作"⟩
theorem rule_8c87335f528a_6 (e : Evidence) :
    review check_8c87335f528a_6 e = .matched ↔ confirmed check_8c87335f528a_6 e :=
  matched_iff check_8c87335f528a_6 e
example : tests check_8c87335f528a_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第五条（节选）　各级基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
分工和事项分别核对
-/
def check_9c33de8baf07_5 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督农村基层群众自治工作"⟩
theorem rule_9c33de8baf07_5 (e : Evidence) :
    review check_9c33de8baf07_5 e = .matched ↔ confirmed check_9c33de8baf07_5 e :=
  matched_iff check_9c33de8baf07_5 e
example : tests check_9c33de8baf07_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第四条（节选）　县级以上人民政府人力资源和社会保障部门具体负责本行政区域的促进就业工作，
分工和明示地域核对
-/
def check_4517c8e3a9c4_4 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "具体", .responsible, (some "本行政区域的"), "促进就业工作"⟩
theorem rule_4517c8e3a9c4_4 (e : Evidence) :
    review check_4517c8e3a9c4_4 e = .matched ↔ confirmed check_4517c8e3a9c4_4 e :=
  matched_iff check_4517c8e3a9c4_4 e
example : tests check_4517c8e3a9c4_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第五条（节选）　省人民政府教育行政部门主管全省教师工作。
分工和明示地域核对
-/
def check_94309a0da2f0_5 : Rule :=
  ⟨"省人民政府教育行政部门", "", .inCharge, (some "全省"), "教师工作"⟩
theorem rule_94309a0da2f0_5 (e : Evidence) :
    review check_94309a0da2f0_5 e = .matched ↔ confirmed check_94309a0da2f0_5 e :=
  matched_iff check_94309a0da2f0_5 e
example : tests check_94309a0da2f0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第四条（节选）　市州和县级人民政府负责本行政区域内数据流通交易促进工作，
分工和明示地域核对
-/
def check_10153274ecca_4 : Rule :=
  ⟨"市州和县级人民政府", "", .responsible, (some "本行政区域内"), "数据流通交易促进工作"⟩
theorem rule_10153274ecca_4 (e : Evidence) :
    review check_10153274ecca_4 e = .matched ↔ confirmed check_10153274ecca_4 e :=
  matched_iff check_10153274ecca_4 e
example : tests check_10153274ecca_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十四条（节选）　县级以上人民政府统一负责旅游安全工作，
分工和事项分别核对
-/
def check_c368abf7ef45_54 : Rule :=
  ⟨"县级以上人民政府", "统一", .responsible, none, "旅游安全工作"⟩
theorem rule_c368abf7ef45_54 (e : Evidence) :
    review check_c368abf7ef45_54 e = .matched ↔ confirmed check_c368abf7ef45_54 e :=
  matched_iff check_c368abf7ef45_54 e
example : tests check_c368abf7ef45_54 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十一条（节选）　各级教育行政主管部门负责本行政区域内幼儿园、中小学、中等职业学校家庭教育指导管理工作，
分工和明示地域核对
-/
def check_fa3cc8e38677_21 : Rule :=
  ⟨"各级教育行政主管部门", "", .responsible, (some "本行政区域内"), "幼儿园、中小学、中等职业学校家庭教育指导管理工作"⟩
theorem rule_fa3cc8e38677_21 (e : Evidence) :
    review check_fa3cc8e38677_21 e = .matched ↔ confirmed check_fa3cc8e38677_21 e :=
  matched_iff check_fa3cc8e38677_21 e
example : tests check_fa3cc8e38677_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第五条（节选）　村（居）民委员会负责组织村（居）民开展乡村清洁工作，
分工和事项分别核对
-/
def check_11dd5901e280_5 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "组织村（居）民开展乡村清洁工作"⟩
theorem rule_11dd5901e280_5 (e : Evidence) :
    review check_11dd5901e280_5 e = .matched ↔ confirmed check_11dd5901e280_5 e :=
  matched_iff check_11dd5901e280_5 e
example : tests check_11dd5901e280_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第四条（节选）　省人民政府林业行政部门主管全省林业工作。
分工和明示地域核对
-/
def check_b2061f3dfb25_4 : Rule :=
  ⟨"省人民政府林业行政部门", "", .inCharge, (some "全省"), "林业工作"⟩
theorem rule_b2061f3dfb25_4 (e : Evidence) :
    review check_b2061f3dfb25_4 e = .matched ↔ confirmed check_b2061f3dfb25_4 e :=
  matched_iff check_b2061f3dfb25_4 e
example : tests check_b2061f3dfb25_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第五条（节选）　县级以上人民政府教育行政部门主管本行政区域内的民办教育工作。
分工和明示地域核对
-/
def check_eaf112ff735c_5 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "", .inCharge, (some "本行政区域内的"), "民办教育工作"⟩
theorem rule_eaf112ff735c_5 (e : Evidence) :
    review check_eaf112ff735c_5 e = .matched ↔ confirmed check_eaf112ff735c_5 e :=
  matched_iff check_eaf112ff735c_5 e
example : tests check_eaf112ff735c_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第九条（节选）　机场所在地县级以上人民政府应当负责机场地区供电、供水、供气、交通、通信等基础设施的配套建设及有效衔接。
分工和事项分别核对
-/
def check_c16980c9bd82_9 : Rule :=
  ⟨"机场所在地县级以上人民政府", "应当", .responsible, none, "机场地区供电、供水、供气、交通、通信等基础设施的配套建设及有效衔接"⟩
theorem rule_c16980c9bd82_9 (e : Evidence) :
    review check_c16980c9bd82_9 e = .matched ↔ confirmed check_c16980c9bd82_9 e :=
  matched_iff check_c16980c9bd82_9 e
example : tests check_c16980c9bd82_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二十二条（节选）　县级以上气象主管机构负责对本行政区域内气候资源的监测、分析和评价，
分工和事项分别核对
-/
def check_f284913e1242_22 : Rule :=
  ⟨"县级以上气象主管机构", "", .responsible, none, "对本行政区域内气候资源的监测、分析和评价"⟩
theorem rule_f284913e1242_22 (e : Evidence) :
    review check_f284913e1242_22 e = .matched ↔ confirmed check_f284913e1242_22 e :=
  matched_iff check_f284913e1242_22 e
example : tests check_f284913e1242_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第二十六条（节选）　县级以上气象主管机构负责雷电灾害的防御、调查和鉴定，
分工和事项分别核对
-/
def check_4b4f544c5e69_26 : Rule :=
  ⟨"县级以上气象主管机构", "", .responsible, none, "雷电灾害的防御、调查和鉴定"⟩
theorem rule_4b4f544c5e69_26 (e : Evidence) :
    review check_4b4f544c5e69_26 e = .matched ↔ confirmed check_4b4f544c5e69_26 e :=
  matched_iff check_4b4f544c5e69_26 e
example : tests check_4b4f544c5e69_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第六条（节选）　县级以上人民代表大会常务委员会预算审查监督有关工作机构协助本级人民代表大会财政经济委员会依法进行预算审查监督。
分工和事项分别核对
-/
def check_143ab9313683_6 : Rule :=
  ⟨"县级以上人民代表大会常务委员会预算审查监督有关工作机构", "", .assist, none, "本级人民代表大会财政经济委员会依法进行预算审查监督"⟩
theorem rule_143ab9313683_6 (e : Evidence) :
    review check_143ab9313683_6 e = .matched ↔ confirmed check_143ab9313683_6 e :=
  matched_iff check_143ab9313683_6 e
example : tests check_143ab9313683_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第五条（节选）　省人民政府发展改革行政主管部门负责全省高新技术产业发展工作，
分工和明示地域核对
-/
def check_bb0aaecca007_5 : Rule :=
  ⟨"省人民政府发展改革行政主管部门", "", .responsible, (some "全省"), "高新技术产业发展工作"⟩
theorem rule_bb0aaecca007_5 (e : Evidence) :
    review check_bb0aaecca007_5 e = .matched ↔ confirmed check_bb0aaecca007_5 e :=
  matched_iff check_bb0aaecca007_5 e
example : tests check_bb0aaecca007_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
