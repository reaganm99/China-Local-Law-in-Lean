import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十六条（节选）　主席团会议由主席团常务主席召集并主持。
办理事项与权限核对
-/
def check_f58f26040028_16 : Rule :=
  ⟨"主席团会议", "主席团常务主席", none, "召集并主持", false⟩
theorem rule_f58f26040028_16 (e : Evidence) :
    review check_f58f26040028_16 e = seen check_f58f26040028_16 ↔
    e.scope check_f58f26040028_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f58f26040028_16.principal = .yes ∧ e.competent check_f58f26040028_16.principal check_f58f26040028_16.act = .yes ∧
    partnerStatus check_f58f26040028_16 e = .yes ∧ e.recorded check_f58f26040028_16.act = .yes :=
  seen_iff check_f58f26040028_16 e
example : tests check_f58f26040028_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第三十五条（节选）　职工方协商代表由行业工会组织或者区域内的工会组织选派。
办理事项与权限核对
-/
def check_1cd99d1303c2_35 : Rule :=
  ⟨"职工方协商代表", "行业工会", none, "组织或者区域内的工会组织选派", false⟩
theorem rule_1cd99d1303c2_35 (e : Evidence) :
    review check_1cd99d1303c2_35 e = seen check_1cd99d1303c2_35 ↔
    e.scope check_1cd99d1303c2_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1cd99d1303c2_35.principal = .yes ∧ e.competent check_1cd99d1303c2_35.principal check_1cd99d1303c2_35.act = .yes ∧
    partnerStatus check_1cd99d1303c2_35 e = .yes ∧ e.recorded check_1cd99d1303c2_35.act = .yes :=
  seen_iff check_1cd99d1303c2_35 e
example : tests check_1cd99d1303c2_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十一条（节选）　省道建设，由省人民政府和沿线各级人民政府共同组织筹集资金。
办理事项与权限核对
-/
def check_23b4da955db5_11 : Rule :=
  ⟨"省道建设，", "省人民政府和沿线各级人民政府", none, "共同组织筹集资金", false⟩
theorem rule_23b4da955db5_11 (e : Evidence) :
    review check_23b4da955db5_11 e = seen check_23b4da955db5_11 ↔
    e.scope check_23b4da955db5_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_23b4da955db5_11.principal = .yes ∧ e.competent check_23b4da955db5_11.principal check_23b4da955db5_11.act = .yes ∧
    partnerStatus check_23b4da955db5_11 e = .yes ∧ e.recorded check_23b4da955db5_11.act = .yes :=
  seen_iff check_23b4da955db5_11 e
example : tests check_23b4da955db5_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第六条（节选）　民营科技企业由其所在地的县级以上人民政府科技行政部门按照科技企业管理权限认定，并定期审核。
办理事项与权限核对
-/
def check_dbcb42a5546b_6 : Rule :=
  ⟨"民营科技企业", "其所在地的县级以上人民政府科技行政部门", none, "按照科技企业管理权限认定，并定期审核", false⟩
theorem rule_dbcb42a5546b_6 (e : Evidence) :
    review check_dbcb42a5546b_6 e = seen check_dbcb42a5546b_6 ↔
    e.scope check_dbcb42a5546b_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dbcb42a5546b_6.principal = .yes ∧ e.competent check_dbcb42a5546b_6.principal check_dbcb42a5546b_6.act = .yes ∧
    partnerStatus check_dbcb42a5546b_6 e = .yes ∧ e.recorded check_dbcb42a5546b_6.act = .yes :=
  seen_iff check_dbcb42a5546b_6 e
example : tests check_dbcb42a5546b_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第六条（节选）　宣誓仪式的组织方式，由省高级人民法院、省人民检察院确定并分别组织。
办理事项与权限核对
-/
def check_31696aa1c56c_6 : Rule :=
  ⟨"宣誓仪式的组织方式，", "省高级人民法院、省人民检察院", none, "确定并分别组织", false⟩
theorem rule_31696aa1c56c_6 (e : Evidence) :
    review check_31696aa1c56c_6 e = seen check_31696aa1c56c_6 ↔
    e.scope check_31696aa1c56c_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_31696aa1c56c_6.principal = .yes ∧ e.competent check_31696aa1c56c_6.principal check_31696aa1c56c_6.act = .yes ∧
    partnerStatus check_31696aa1c56c_6 e = .yes ∧ e.recorded check_31696aa1c56c_6.act = .yes :=
  seen_iff check_31696aa1c56c_6 e
example : tests check_31696aa1c56c_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第三十一条（节选）　房地产开发项目转让和商品房销售价格，由当事人协商议定。
办理事项与权限核对
-/
def check_05959a896a9e_31 : Rule :=
  ⟨"房地产开发项目转让和商品房销售价格，", "当事人", none, "协商议定", false⟩
theorem rule_05959a896a9e_31 (e : Evidence) :
    review check_05959a896a9e_31 e = seen check_05959a896a9e_31 ↔
    e.scope check_05959a896a9e_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_05959a896a9e_31.principal = .yes ∧ e.competent check_05959a896a9e_31.principal check_05959a896a9e_31.act = .yes ∧
    partnerStatus check_05959a896a9e_31 e = .yes ∧ e.recorded check_05959a896a9e_31.act = .yes :=
  seen_iff check_05959a896a9e_31 e
example : tests check_05959a896a9e_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十条（节选）　本省划定的基本农田数量，由省人民政府根据国家的要求和我省人口与社会经济发展需要确定。
办理事项与权限核对
-/
def check_f35c2731f1ab_10 : Rule :=
  ⟨"本省划定的基本农田数量，", "省人民政府", none, "根据国家的要求和我省人口与社会经济发展需要确定", false⟩
theorem rule_f35c2731f1ab_10 (e : Evidence) :
    review check_f35c2731f1ab_10 e = seen check_f35c2731f1ab_10 ↔
    e.scope check_f35c2731f1ab_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f35c2731f1ab_10.principal = .yes ∧ e.competent check_f35c2731f1ab_10.principal check_f35c2731f1ab_10.act = .yes ∧
    partnerStatus check_f35c2731f1ab_10 e = .yes ∧ e.recorded check_f35c2731f1ab_10.act = .yes :=
  seen_iff check_f35c2731f1ab_10 e
example : tests check_f35c2731f1ab_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三条（节选）　省人民代表大会的代表，由设区的市、济源市人民代表大会选举。
办理事项与权限核对
-/
def check_e172c3ca7463_3 : Rule :=
  ⟨"省人民代表大会的代表，", "设区的市、济源市人民代表大会", none, "选举", false⟩
theorem rule_e172c3ca7463_3 (e : Evidence) :
    review check_e172c3ca7463_3 e = seen check_e172c3ca7463_3 ↔
    e.scope check_e172c3ca7463_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e172c3ca7463_3.principal = .yes ∧ e.competent check_e172c3ca7463_3.principal check_e172c3ca7463_3.act = .yes ∧
    partnerStatus check_e172c3ca7463_3 e = .yes ∧ e.recorded check_e172c3ca7463_3.act = .yes :=
  seen_iff check_e172c3ca7463_3 e
example : tests check_e172c3ca7463_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十二条（节选）　村民委员会的选举，由村民选举委员会主持。
办理事项与权限核对
-/
def check_d0c5150030bb_12 : Rule :=
  ⟨"村民委员会的选举，", "村民", none, "选举委员会主持", false⟩
theorem rule_d0c5150030bb_12 (e : Evidence) :
    review check_d0c5150030bb_12 e = seen check_d0c5150030bb_12 ↔
    e.scope check_d0c5150030bb_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d0c5150030bb_12.principal = .yes ∧ e.competent check_d0c5150030bb_12.principal check_d0c5150030bb_12.act = .yes ∧
    partnerStatus check_d0c5150030bb_12 e = .yes ∧ e.recorded check_d0c5150030bb_12.act = .yes :=
  seen_iff check_d0c5150030bb_12 e
example : tests check_d0c5150030bb_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第四条（节选）　名誉会长和名誉副会长由同级红十字会理事会聘请。
办理事项与权限核对
-/
def check_43d84fba478b_4 : Rule :=
  ⟨"名誉会长和名誉副会长", "同级红十字会理事会", none, "聘请", false⟩
theorem rule_43d84fba478b_4 (e : Evidence) :
    review check_43d84fba478b_4 e = seen check_43d84fba478b_4 ↔
    e.scope check_43d84fba478b_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_43d84fba478b_4.principal = .yes ∧ e.competent check_43d84fba478b_4.principal check_43d84fba478b_4.act = .yes ∧
    partnerStatus check_43d84fba478b_4 e = .yes ∧ e.recorded check_43d84fba478b_4.act = .yes :=
  seen_iff check_43d84fba478b_4 e
example : tests check_43d84fba478b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十六条（节选）　城市防洪工程设施的建设和维护所需投资，由城市人民政府承担。
办理事项与权限核对
-/
def check_2c856d295ec0_36 : Rule :=
  ⟨"城市防洪工程设施的建设和维护所需投资，", "城市人民政府", none, "承担", false⟩
theorem rule_2c856d295ec0_36 (e : Evidence) :
    review check_2c856d295ec0_36 e = seen check_2c856d295ec0_36 ↔
    e.scope check_2c856d295ec0_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2c856d295ec0_36.principal = .yes ∧ e.competent check_2c856d295ec0_36.principal check_2c856d295ec0_36.act = .yes ∧
    partnerStatus check_2c856d295ec0_36 e = .yes ∧ e.recorded check_2c856d295ec0_36.act = .yes :=
  seen_iff check_2c856d295ec0_36 e
example : tests check_2c856d295ec0_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十五条（节选）　伤残津贴、供养亲属抚恤金、生活护理费由省社会保险行政部门根据职工平均工资和生活费用变化等情况适时调整。
办理事项与权限核对
-/
def check_8c347c7af640_45 : Rule :=
  ⟨"伤残津贴、供养亲属抚恤金、生活护理费", "省社会保险行政部门", none, "根据职工平均工资和生活费用变化等情况适时调整", false⟩
theorem rule_8c347c7af640_45 (e : Evidence) :
    review check_8c347c7af640_45 e = seen check_8c347c7af640_45 ↔
    e.scope check_8c347c7af640_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8c347c7af640_45.principal = .yes ∧ e.competent check_8c347c7af640_45.principal check_8c347c7af640_45.act = .yes ∧
    partnerStatus check_8c347c7af640_45 e = .yes ∧ e.recorded check_8c347c7af640_45.act = .yes :=
  seen_iff check_8c347c7af640_45 e
example : tests check_8c347c7af640_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第八条（节选）　潞简王墓保护区域分为保护范围和建设控制地带，其具体区域由省人民政府划定。
办理事项与权限核对
-/
def check_380f58847a3a_8 : Rule :=
  ⟨"潞简王墓保护区域分为保护范围和建设控制地带，其具体区域", "省人民政府", none, "划定", false⟩
theorem rule_380f58847a3a_8 (e : Evidence) :
    review check_380f58847a3a_8 e = seen check_380f58847a3a_8 ↔
    e.scope check_380f58847a3a_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_380f58847a3a_8.principal = .yes ∧ e.competent check_380f58847a3a_8.principal check_380f58847a3a_8.act = .yes ∧
    partnerStatus check_380f58847a3a_8 e = .yes ∧ e.recorded check_380f58847a3a_8.act = .yes :=
  seen_iff check_380f58847a3a_8 e
example : tests check_380f58847a3a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十四条（节选）　对检举、协助查处烟草专卖违法案件有功的单位或者个人，由烟草专卖行政主管部门给予奖励。
办理事项与权限核对
-/
def check_c80d7d012819_34 : Rule :=
  ⟨"对检举、协助查处烟草专卖违法案件有功的单位或者个人，", "烟草专卖行政主管部门", none, "给予奖励", false⟩
theorem rule_c80d7d012819_34 (e : Evidence) :
    review check_c80d7d012819_34 e = seen check_c80d7d012819_34 ↔
    e.scope check_c80d7d012819_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c80d7d012819_34.principal = .yes ∧ e.competent check_c80d7d012819_34.principal check_c80d7d012819_34.act = .yes ∧
    partnerStatus check_c80d7d012819_34 e = .yes ∧ e.recorded check_c80d7d012819_34.act = .yes :=
  seen_iff check_c80d7d012819_34 e
example : tests check_c80d7d012819_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二十三条（节选）　伪造、变造、买卖、转让省重点保护野生植物采集证和有关批准文件的，由有关部门依照相关法律、法规处理。
办理事项与权限核对
-/
def check_172c9066cf00_23 : Rule :=
  ⟨"伪造、变造、买卖、转让省重点保护野生植物采集证和有关批准文件的，", "有关部门", none, "依照相关法律、法规处理", false⟩
theorem rule_172c9066cf00_23 (e : Evidence) :
    review check_172c9066cf00_23 e = seen check_172c9066cf00_23 ↔
    e.scope check_172c9066cf00_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_172c9066cf00_23.principal = .yes ∧ e.competent check_172c9066cf00_23.principal check_172c9066cf00_23.act = .yes ∧
    partnerStatus check_172c9066cf00_23 e = .yes ∧ e.recorded check_172c9066cf00_23.act = .yes :=
  seen_iff check_172c9066cf00_23 e
example : tests check_172c9066cf00_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
