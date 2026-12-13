import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十八条（节选）　代表建议、批评和意见由省人民代表大会常务委员会代表工作机构交承办单位研究办理并负责答复。
办理事项与权限核对
-/
def check_79caa0aa885c_18 : Rule :=
  ⟨"代表建议、批评和意见", "省人民代表大会常务委员会代表工作机构交承办单位", none, "研究办理并负责答复", false⟩
theorem rule_79caa0aa885c_18 (e : Evidence) :
    review check_79caa0aa885c_18 e = seen check_79caa0aa885c_18 ↔
    e.scope check_79caa0aa885c_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_79caa0aa885c_18.principal = .yes ∧ e.competent check_79caa0aa885c_18.principal check_79caa0aa885c_18.act = .yes ∧
    partnerStatus check_79caa0aa885c_18 e = .yes ∧ e.recorded check_79caa0aa885c_18.act = .yes :=
  seen_iff check_79caa0aa885c_18 e
example : tests check_79caa0aa885c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十八条（节选）　选举和表决结果由大会执行主席当场宣布。
办理事项与权限核对
-/
def check_c378060d1ceb_68 : Rule :=
  ⟨"选举和表决结果", "大会", none, "执行主席当场宣布", false⟩
theorem rule_c378060d1ceb_68 (e : Evidence) :
    review check_c378060d1ceb_68 e = seen check_c378060d1ceb_68 ↔
    e.scope check_c378060d1ceb_68.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c378060d1ceb_68.principal = .yes ∧ e.competent check_c378060d1ceb_68.principal check_c378060d1ceb_68.act = .yes ∧
    partnerStatus check_c378060d1ceb_68 e = .yes ∧ e.recorded check_c378060d1ceb_68.act = .yes :=
  seen_iff check_c378060d1ceb_68 e
example : tests check_c378060d1ceb_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第二十八条（节选）　企业工会负责人和企业法定代表人或者其委托人分别担任职工方和企业方首席代表，其他职工方代表经职工代表大会或者职工大会选举产生，其他企业方代表由企业根据议题确定。
办理事项与权限核对
-/
def check_4bce3ffa604a_28 : Rule :=
  ⟨"企业工会负责人和企业法定代表人或者其委托人分别担任职工方和企业方首席代表，其他职工方代表经职工代表大会或者职工大会选举产生，其他企业方代表", "企业", none, "根据议题确定", false⟩
theorem rule_4bce3ffa604a_28 (e : Evidence) :
    review check_4bce3ffa604a_28 e = seen check_4bce3ffa604a_28 ↔
    e.scope check_4bce3ffa604a_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4bce3ffa604a_28.principal = .yes ∧ e.competent check_4bce3ffa604a_28.principal check_4bce3ffa604a_28.act = .yes ∧
    partnerStatus check_4bce3ffa604a_28 e = .yes ∧ e.recorded check_4bce3ffa604a_28.act = .yes :=
  seen_iff check_4bce3ffa604a_28 e
example : tests check_4bce3ffa604a_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十四条（节选）　综合评价指标体系和评价办法，由省人民政府确定的部门制定。
办理事项与权限核对
-/
def check_75335300d542_34 : Rule :=
  ⟨"综合评价指标体系和评价办法，", "省人民政府", none, "确定的部门制定", false⟩
theorem rule_75335300d542_34 (e : Evidence) :
    review check_75335300d542_34 e = seen check_75335300d542_34 ↔
    e.scope check_75335300d542_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_75335300d542_34.principal = .yes ∧ e.competent check_75335300d542_34.principal check_75335300d542_34.act = .yes ∧
    partnerStatus check_75335300d542_34 e = .yes ∧ e.recorded check_75335300d542_34.act = .yes :=
  seen_iff check_75335300d542_34 e
example : tests check_75335300d542_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第七条（节选）　义务兵服现役期间，其家庭由当地人民政府按照规定发给优待金或者给予其他优待。
办理事项与权限核对
-/
def check_bf0e4d708f81_7 : Rule :=
  ⟨"义务兵服现役期间，其家庭", "当地人民政府", none, "按照规定发给优待金或者给予其他优待", false⟩
theorem rule_bf0e4d708f81_7 (e : Evidence) :
    review check_bf0e4d708f81_7 e = seen check_bf0e4d708f81_7 ↔
    e.scope check_bf0e4d708f81_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bf0e4d708f81_7.principal = .yes ∧ e.competent check_bf0e4d708f81_7.principal check_bf0e4d708f81_7.act = .yes ∧
    partnerStatus check_bf0e4d708f81_7 e = .yes ∧ e.recorded check_bf0e4d708f81_7.act = .yes :=
  seen_iff check_bf0e4d708f81_7 e
example : tests check_bf0e4d708f81_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第十一条（节选）　经费由本村集体经济负担,县、乡两级人民政府给予适当补助。
办理事项与权限核对
-/
def check_d911870738d1_11 : Rule :=
  ⟨"经费", "本村集体经济负担,县、乡两级人民政府", none, "给予适当补助", false⟩
theorem rule_d911870738d1_11 (e : Evidence) :
    review check_d911870738d1_11 e = seen check_d911870738d1_11 ↔
    e.scope check_d911870738d1_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d911870738d1_11.principal = .yes ∧ e.competent check_d911870738d1_11.principal check_d911870738d1_11.act = .yes ∧
    partnerStatus check_d911870738d1_11 e = .yes ∧ e.recorded check_d911870738d1_11.act = .yes :=
  seen_iff check_d911870738d1_11 e
example : tests check_d911870738d1_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十九条（节选）　用人单位实行承包经营的，由职工劳动关系所在单位承担工伤保险责任。
办理事项与权限核对
-/
def check_01e6c2befb13_29 : Rule :=
  ⟨"用人单位实行承包经营的，", "职工劳动关系所在单位", none, "承担工伤保险责任", false⟩
theorem rule_01e6c2befb13_29 (e : Evidence) :
    review check_01e6c2befb13_29 e = seen check_01e6c2befb13_29 ↔
    e.scope check_01e6c2befb13_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_01e6c2befb13_29.principal = .yes ∧ e.competent check_01e6c2befb13_29.principal check_01e6c2befb13_29.act = .yes ∧
    partnerStatus check_01e6c2befb13_29 e = .yes ∧ e.recorded check_01e6c2befb13_29.act = .yes :=
  seen_iff check_01e6c2befb13_29 e
example : tests check_01e6c2befb13_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十三条（节选）　用人单位未依法参加工伤保险或者未足额缴纳工伤保险费，其职工发生工伤的，由用人单位按照国家和省规定的工伤保险待遇项目和标准支付费用或者支付差额部分费用。
办理事项与权限核对
-/
def check_01e6c2befb13_33 : Rule :=
  ⟨"用人单位未依法参加工伤保险或者未足额缴纳工伤保险费，其职工发生工伤的，", "用人单位", none, "按照国家和省规定的工伤保险待遇项目和标准支付费用或者支付差额部分费用", false⟩
theorem rule_01e6c2befb13_33 (e : Evidence) :
    review check_01e6c2befb13_33 e = seen check_01e6c2befb13_33 ↔
    e.scope check_01e6c2befb13_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_01e6c2befb13_33.principal = .yes ∧ e.competent check_01e6c2befb13_33.principal check_01e6c2befb13_33.act = .yes ∧
    partnerStatus check_01e6c2befb13_33 e = .yes ∧ e.recorded check_01e6c2befb13_33.act = .yes :=
  seen_iff check_01e6c2befb13_33 e
example : tests check_01e6c2befb13_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第三条（节选）　纳入政府非税收入管理的具体项目目录，由省财政部门向社会公布。
办理事项与权限核对
-/
def check_bfbeabfd8dc9_3 : Rule :=
  ⟨"纳入政府非税收入管理的具体项目目录，", "省财政部门", none, "向社会公布", false⟩
theorem rule_bfbeabfd8dc9_3 (e : Evidence) :
    review check_bfbeabfd8dc9_3 e = seen check_bfbeabfd8dc9_3 ↔
    e.scope check_bfbeabfd8dc9_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bfbeabfd8dc9_3.principal = .yes ∧ e.competent check_bfbeabfd8dc9_3.principal check_bfbeabfd8dc9_3.act = .yes ∧
    partnerStatus check_bfbeabfd8dc9_3 e = .yes ∧ e.recorded check_bfbeabfd8dc9_3.act = .yes :=
  seen_iff check_bfbeabfd8dc9_3 e
example : tests check_bfbeabfd8dc9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第十八条（节选）　专职督学由县级以上人民政府根据教育督导工作需要任免。
办理事项与权限核对
-/
def check_2c00c8acf75e_18 : Rule :=
  ⟨"专职督学", "县级以上人民政府", none, "根据教育督导工作需要任免", false⟩
theorem rule_2c00c8acf75e_18 (e : Evidence) :
    review check_2c00c8acf75e_18 e = seen check_2c00c8acf75e_18 ↔
    e.scope check_2c00c8acf75e_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2c00c8acf75e_18.principal = .yes ∧ e.competent check_2c00c8acf75e_18.principal check_2c00c8acf75e_18.act = .yes ∧
    partnerStatus check_2c00c8acf75e_18 e = .yes ∧ e.recorded check_2c00c8acf75e_18.act = .yes :=
  seen_iff check_2c00c8acf75e_18 e
example : tests check_2c00c8acf75e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十九条（节选）　停课安排和停产、停工、停业的具体办法由县级以上人民政府制定。
办理事项与权限核对
-/
def check_97c2d006f5e4_29 : Rule :=
  ⟨"停课安排和停产、停工、停业的具体办法", "县级以上人民政府", none, "制定", false⟩
theorem rule_97c2d006f5e4_29 (e : Evidence) :
    review check_97c2d006f5e4_29 e = seen check_97c2d006f5e4_29 ↔
    e.scope check_97c2d006f5e4_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97c2d006f5e4_29.principal = .yes ∧ e.competent check_97c2d006f5e4_29.principal check_97c2d006f5e4_29.act = .yes ∧
    partnerStatus check_97c2d006f5e4_29 e = .yes ∧ e.recorded check_97c2d006f5e4_29.act = .yes :=
  seen_iff check_97c2d006f5e4_29 e
example : tests check_97c2d006f5e4_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第十二条（节选）　钱塘江、东西苕溪、甬江、椒江、瓯江、飞云江、鳌江的干流及其重要支流和京杭运河浙江境内段为省级河道，具体河段由省水行政主管部门划定。
办理事项与权限核对
-/
def check_0f4c5c2f849f_12 : Rule :=
  ⟨"钱塘江、东西苕溪、甬江、椒江、瓯江、飞云江、鳌江的干流及其重要支流和京杭运河浙江境内段为省级河道，具体河段", "省水行政主管部门", none, "划定", false⟩
theorem rule_0f4c5c2f849f_12 (e : Evidence) :
    review check_0f4c5c2f849f_12 e = seen check_0f4c5c2f849f_12 ↔
    e.scope check_0f4c5c2f849f_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0f4c5c2f849f_12.principal = .yes ∧ e.competent check_0f4c5c2f849f_12.principal check_0f4c5c2f849f_12.act = .yes ∧
    partnerStatus check_0f4c5c2f849f_12 e = .yes ∧ e.recorded check_0f4c5c2f849f_12.act = .yes :=
  seen_iff check_0f4c5c2f849f_12 e
example : tests check_0f4c5c2f849f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十六条（节选）　具体办法由省人民政府按照国家规定另行制定。
办理事项与权限核对
-/
def check_1ff1733f35b3_16 : Rule :=
  ⟨"具体办法", "省人民政府", none, "按照国家规定另行制定", false⟩
theorem rule_1ff1733f35b3_16 (e : Evidence) :
    review check_1ff1733f35b3_16 e = seen check_1ff1733f35b3_16 ↔
    e.scope check_1ff1733f35b3_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1ff1733f35b3_16.principal = .yes ∧ e.competent check_1ff1733f35b3_16.principal check_1ff1733f35b3_16.act = .yes ∧
    partnerStatus check_1ff1733f35b3_16 e = .yes ∧ e.recorded check_1ff1733f35b3_16.act = .yes :=
  seen_iff check_1ff1733f35b3_16 e
example : tests check_1ff1733f35b3_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十二条（节选）　1000千伏交流和800千伏直流以上的特高压电力线路保护区的宽度以及计算最大弧垂、最大风偏后的安全距离，由省电力管理部门按照国家相关技术规范确定。
办理事项与权限核对
-/
def check_db3c70e51283_62 : Rule :=
  ⟨"1000千伏交流和800千伏直流以上的特高压电力线路保护区的宽度以及计算最大弧垂、最大风偏后的安全距离，", "省电力管理部门", none, "按照国家相关技术规范确定", false⟩
theorem rule_db3c70e51283_62 (e : Evidence) :
    review check_db3c70e51283_62 e = seen check_db3c70e51283_62 ↔
    e.scope check_db3c70e51283_62.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db3c70e51283_62.principal = .yes ∧ e.competent check_db3c70e51283_62.principal check_db3c70e51283_62.act = .yes ∧
    partnerStatus check_db3c70e51283_62 e = .yes ∧ e.recorded check_db3c70e51283_62.act = .yes :=
  seen_iff check_db3c70e51283_62 e
example : tests check_db3c70e51283_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十一条（节选）　具体救助条件和标准，由县级以上人民政府确定、公布。
办理事项与权限核对
-/
def check_f99aa438d81a_41 : Rule :=
  ⟨"具体救助条件和标准，", "县级以上人民政府", none, "确定、公布", false⟩
theorem rule_f99aa438d81a_41 (e : Evidence) :
    review check_f99aa438d81a_41 e = seen check_f99aa438d81a_41 ↔
    e.scope check_f99aa438d81a_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f99aa438d81a_41.principal = .yes ∧ e.competent check_f99aa438d81a_41.principal check_f99aa438d81a_41.act = .yes ∧
    partnerStatus check_f99aa438d81a_41 e = .yes ∧ e.recorded check_f99aa438d81a_41.act = .yes :=
  seen_iff check_f99aa438d81a_41 e
example : tests check_f99aa438d81a_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十七条（节选）　参保人员因失业等原因中断缴纳基本养老保险费期间，不记个人账户，不计算个人缴费年限，其个人账户储存额由社会保险经办机构予以保留，并继续计息。
办理事项与权限核对
-/
def check_e81b1a594a42_27 : Rule :=
  ⟨"参保人员因失业等原因中断缴纳基本养老保险费期间，不记个人账户，不计算个人缴费年限，其个人账户储存额", "社会保险经办机构", none, "予以保留，并继续计息", false⟩
theorem rule_e81b1a594a42_27 (e : Evidence) :
    review check_e81b1a594a42_27 e = seen check_e81b1a594a42_27 ↔
    e.scope check_e81b1a594a42_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e81b1a594a42_27.principal = .yes ∧ e.competent check_e81b1a594a42_27.principal check_e81b1a594a42_27.act = .yes ∧
    partnerStatus check_e81b1a594a42_27 e = .yes ∧ e.recorded check_e81b1a594a42_27.act = .yes :=
  seen_iff check_e81b1a594a42_27 e
example : tests check_e81b1a594a42_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
