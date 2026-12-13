import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第八条（节选）　省自贸试验区议事协调机构负责研究制定推进自贸试验区建设战略决策，
分工和事项分别核对
-/
def check_113d7b3ae463_8 : Rule :=
  ⟨"省自贸试验区议事协调机构", "", .responsible, none, "研究制定推进自贸试验区建设战略决策"⟩
theorem rule_113d7b3ae463_8 (e : Evidence) :
    review check_113d7b3ae463_8 e = .matched ↔ confirmed check_113d7b3ae463_8 e :=
  matched_iff check_113d7b3ae463_8 e
example : tests check_113d7b3ae463_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十条（节选）　各片区管理机构承担片区的规划建设、经济管理等具体事务，
分工和事项分别核对
-/
def check_113d7b3ae463_10 : Rule :=
  ⟨"各片区管理机构", "", .undertake, none, "片区的规划建设、经济管理等具体事务"⟩
theorem rule_113d7b3ae463_10 (e : Evidence) :
    review check_113d7b3ae463_10 e = .matched ↔ confirmed check_113d7b3ae463_10 e :=
  matched_iff check_113d7b3ae463_10 e
example : tests check_113d7b3ae463_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十三条（节选）　常务委员会法制工作机构负责编制立法规划草案和立法计划草案，
分工和事项分别核对
-/
def check_56ec4f7d4708_23 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划草案和立法计划草案"⟩
theorem rule_56ec4f7d4708_23 (e : Evidence) :
    review check_56ec4f7d4708_23 e = .matched ↔ confirmed check_56ec4f7d4708_23 e :=
  matched_iff check_56ec4f7d4708_23 e
example : tests check_56ec4f7d4708_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第三条（节选）　县级以上农业行政主管部门负责本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务，
分工和明示地域核对
-/
def check_6d6745983cbc_3 : Rule :=
  ⟨"县级以上农业行政主管部门", "", .responsible, (some "本行政区域内"), "农民专业合作社建设和发展的综合指导、扶持、服务"⟩
theorem rule_6d6745983cbc_3 (e : Evidence) :
    review check_6d6745983cbc_3 e = .matched ↔ confirmed check_6d6745983cbc_3 e :=
  matched_iff check_6d6745983cbc_3 e
example : tests check_6d6745983cbc_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第四条（节选）　县以上水行政主管部门负责管理本行政区域内的农田水利工作，
分工和事项分别核对
-/
def check_342de8a767b8_4 : Rule :=
  ⟨"县以上水行政主管部门", "", .responsible, none, "管理本行政区域内的农田水利工作"⟩
theorem rule_342de8a767b8_4 (e : Evidence) :
    review check_342de8a767b8_4 e = .matched ↔ confirmed check_342de8a767b8_4 e :=
  matched_iff check_342de8a767b8_4 e
example : tests check_342de8a767b8_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第十四条（节选）　省人民代表大会常务委员会大兴安岭地区工作委员会承担大兴安岭地区行政公署、大兴安岭地区监察委员会、大兴安岭地区中级人民法院、省人民检察院大兴安岭分院制定的规范性文件的备案审查工作。
分工和事项分别核对
-/
def check_f488c3c61add_14 : Rule :=
  ⟨"省人民代表大会常务委员会大兴安岭地区工作委员会", "", .undertake, none, "大兴安岭地区行政公署、大兴安岭地区监察委员会、大兴安岭地区中级人民法院、省人民检察院大兴安岭分院制定的规范性文件的备案审查工作"⟩
theorem rule_f488c3c61add_14 (e : Evidence) :
    review check_f488c3c61add_14 e = .matched ↔ confirmed check_f488c3c61add_14 e :=
  matched_iff check_f488c3c61add_14 e
example : tests check_f488c3c61add_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五条（节选）　省住房和城乡建设行政主管部门负责本省供热管理工作，
分工和事项分别核对
-/
def check_4e963ceef32e_5 : Rule :=
  ⟨"省住房和城乡建设行政主管部门", "", .responsible, none, "本省供热管理工作"⟩
theorem rule_4e963ceef32e_5 (e : Evidence) :
    review check_4e963ceef32e_5 e = .matched ↔ confirmed check_4e963ceef32e_5 e :=
  matched_iff check_4e963ceef32e_5 e
example : tests check_4e963ceef32e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第六条（节选）　省人民政府住房和城乡建设主管部门主管全省的房地产开发监督管理工作，
分工和明示地域核对
-/
def check_cd1a5c8936f2_6 : Rule :=
  ⟨"省人民政府住房和城乡建设主管部门", "", .inCharge, (some "全省的"), "房地产开发监督管理工作"⟩
theorem rule_cd1a5c8936f2_6 (e : Evidence) :
    review check_cd1a5c8936f2_6 e = .matched ↔ confirmed check_cd1a5c8936f2_6 e :=
  matched_iff check_cd1a5c8936f2_6 e
example : tests check_cd1a5c8936f2_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第五条（节选）　省水行政主管部门依法负责全省水资源的统一管理和监督工作，
分工和明示地域核对
-/
def check_abb45b412ec9_5 : Rule :=
  ⟨"省水行政主管部门", "依法", .responsible, (some "全省"), "水资源的统一管理和监督工作"⟩
theorem rule_abb45b412ec9_5 (e : Evidence) :
    review check_abb45b412ec9_5 e = .matched ↔ confirmed check_abb45b412ec9_5 e :=
  matched_iff check_abb45b412ec9_5 e
example : tests check_abb45b412ec9_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十八条（节选）　县级以上人民政府防汛指挥机构负责向社会发布汛情公告，
分工和事项分别核对
-/
def check_d2e42380659c_28 : Rule :=
  ⟨"县级以上人民政府防汛指挥机构", "", .responsible, none, "向社会发布汛情公告"⟩
theorem rule_d2e42380659c_28 (e : Evidence) :
    review check_d2e42380659c_28 e = .matched ↔ confirmed check_d2e42380659c_28 e :=
  matched_iff check_d2e42380659c_28 e
example : tests check_d2e42380659c_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第五条（节选）　县级以上教育督导机构承担本行政区域的教育督导实施工作，
分工和明示地域核对
-/
def check_48947e66ee34_5 : Rule :=
  ⟨"县级以上教育督导机构", "", .undertake, (some "本行政区域的"), "教育督导实施工作"⟩
theorem rule_48947e66ee34_5 (e : Evidence) :
    review check_48947e66ee34_5 e = .matched ↔ confirmed check_48947e66ee34_5 e :=
  matched_iff check_48947e66ee34_5 e
example : tests check_48947e66ee34_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第六条（节选）　县级以上精神文明建设指导委员会负责组织实施本条例。
分工和事项分别核对
-/
def check_199f3cada03f_6 : Rule :=
  ⟨"县级以上精神文明建设指导委员会", "", .responsible, none, "组织实施本条例"⟩
theorem rule_199f3cada03f_6 (e : Evidence) :
    review check_199f3cada03f_6 e = .matched ↔ confirmed check_199f3cada03f_6 e :=
  matched_iff check_199f3cada03f_6 e
example : tests check_199f3cada03f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第三十七条（节选）　法律援助志愿者招募单位负责对申请人进行审核，
分工和事项分别核对
-/
def check_f3f7af0b30d0_37 : Rule :=
  ⟨"法律援助志愿者招募单位", "", .responsible, none, "对申请人进行审核"⟩
theorem rule_f3f7af0b30d0_37 (e : Evidence) :
    review check_f3f7af0b30d0_37 e = .matched ↔ confirmed check_f3f7af0b30d0_37 e :=
  matched_iff check_f3f7af0b30d0_37 e
example : tests check_f3f7af0b30d0_37 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_b3b514684164_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_b3b514684164_4 (e : Evidence) :
    review check_b3b514684164_4 e = .matched ↔ confirmed check_b3b514684164_4 e :=
  matched_iff check_b3b514684164_4 e
example : tests check_b3b514684164_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十一条（节选）　司法行政机关负责指导人民调解工作，
分工和事项分别核对
-/
def check_982cf178c284_11 : Rule :=
  ⟨"司法行政机关", "", .responsible, none, "指导人民调解工作"⟩
theorem rule_982cf178c284_11 (e : Evidence) :
    review check_982cf178c284_11 e = .matched ↔ confirmed check_982cf178c284_11 e :=
  matched_iff check_982cf178c284_11 e
example : tests check_982cf178c284_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十二条（节选）　人民政府法制工作机构负责本级人民政府行政调解、行政裁决的综合协调和指导工作，
分工和事项分别核对
-/
def check_982cf178c284_12 : Rule :=
  ⟨"人民政府法制工作机构", "", .responsible, none, "本级人民政府行政调解、行政裁决的综合协调和指导工作"⟩
theorem rule_982cf178c284_12 (e : Evidence) :
    review check_982cf178c284_12 e = .matched ↔ confirmed check_982cf178c284_12 e :=
  matched_iff check_982cf178c284_12 e
example : tests check_982cf178c284_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第四条（节选）　县级以上人民政府财政部门负责税收保障监督和协调工作，
分工和事项分别核对
-/
def check_edb296c1ed6e_4 : Rule :=
  ⟨"县级以上人民政府财政部门", "", .responsible, none, "税收保障监督和协调工作"⟩
theorem rule_edb296c1ed6e_4 (e : Evidence) :
    review check_edb296c1ed6e_4 e = .matched ↔ confirmed check_edb296c1ed6e_4 e :=
  matched_iff check_edb296c1ed6e_4 e
example : tests check_edb296c1ed6e_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十五条（节选）　省农业农村行政主管部门负责指导高标准农田建设工作，
分工和事项分别核对
-/
def check_cb770fcd9e39_15 : Rule :=
  ⟨"省农业农村行政主管部门", "", .responsible, none, "指导高标准农田建设工作"⟩
theorem rule_cb770fcd9e39_15 (e : Evidence) :
    review check_cb770fcd9e39_15 e = .matched ↔ confirmed check_cb770fcd9e39_15 e :=
  matched_iff check_cb770fcd9e39_15 e
example : tests check_cb770fcd9e39_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第四条（节选）　省交通运输主管部门主管本省航道工作，
分工和事项分别核对
-/
def check_05babb19b552_4 : Rule :=
  ⟨"省交通运输主管部门", "", .inCharge, none, "本省航道工作"⟩
theorem rule_05babb19b552_4 (e : Evidence) :
    review check_05babb19b552_4 e = .matched ↔ confirmed check_05babb19b552_4 e :=
  matched_iff check_05babb19b552_4 e
example : tests check_05babb19b552_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的行政执法和行政执法监督工作，
分工和明示地域核对
-/
def check_ab04127999c6_4 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, (some "本行政区域内的"), "行政执法和行政执法监督工作"⟩
theorem rule_ab04127999c6_4 (e : Evidence) :
    review check_ab04127999c6_4 e = .matched ↔ confirmed check_ab04127999c6_4 e :=
  matched_iff check_ab04127999c6_4 e
example : tests check_ab04127999c6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十四条（节选）　县级以上人民政府负责法制工作的机构在行政执法监督工作中，
分工和事项分别核对
-/
def check_ab04127999c6_34 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "法制工作的机构在行政执法监督工作中"⟩
theorem rule_ab04127999c6_34 (e : Evidence) :
    review check_ab04127999c6_34 e = .matched ↔ confirmed check_ab04127999c6_34 e :=
  matched_iff check_ab04127999c6_34 e
example : tests check_ab04127999c6_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三条（节选）　县级以上人民政府负责组织实施本条例，
分工和事项分别核对
-/
def check_5c0b07f7e66c_3 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "组织实施本条例"⟩
theorem rule_5c0b07f7e66c_3 (e : Evidence) :
    review check_5c0b07f7e66c_3 e = .matched ↔ confirmed check_5c0b07f7e66c_3 e :=
  matched_iff check_5c0b07f7e66c_3 e
example : tests check_5c0b07f7e66c_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第二十一条（节选）　县级以上人民政府负责项目审批的部门，
分工和事项分别核对
-/
def check_8120980145dc_21 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "项目审批的部门"⟩
theorem rule_8120980145dc_21 (e : Evidence) :
    review check_8120980145dc_21 e = .matched ↔ confirmed check_8120980145dc_21 e :=
  matched_iff check_8120980145dc_21 e
example : tests check_8120980145dc_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四条（节选）　省交通运输行政主管部门负责全省高速公路的管理，
分工和明示地域核对
-/
def check_41a05fc83c29_4 : Rule :=
  ⟨"省交通运输行政主管部门", "", .responsible, (some "全省"), "高速公路的管理"⟩
theorem rule_41a05fc83c29_4 (e : Evidence) :
    review check_41a05fc83c29_4 e = .matched ↔ confirmed check_41a05fc83c29_4 e :=
  matched_iff check_41a05fc83c29_4 e
example : tests check_41a05fc83c29_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
