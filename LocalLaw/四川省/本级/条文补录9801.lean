import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十六条（节选）　《母婴保健法》及本实施办法规定的母婴保健服务项目的收费标准，由省人民政府物价、卫生行政部门共同制定。
办理事项与权限核对
-/
def check_9d360930a176_46 : Rule :=
  ⟨"《母婴保健法》及本实施办法规定的母婴保健服务项目的收费标准，", "省人民政府物价、卫生行政部门", none, "共同制定", false⟩
theorem rule_9d360930a176_46 (e : Evidence) :
    review check_9d360930a176_46 e = seen check_9d360930a176_46 ↔
    e.scope check_9d360930a176_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9d360930a176_46.principal = .yes ∧ e.competent check_9d360930a176_46.principal check_9d360930a176_46.act = .yes ∧
    partnerStatus check_9d360930a176_46 e = .yes ∧ e.recorded check_9d360930a176_46.act = .yes :=
  seen_iff check_9d360930a176_46 e
example : tests check_9d360930a176_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第六条（节选）　在防沙治沙工作及其科学研究、技术推广中做出显著成绩的单位和个人，由县级以上地方人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_5b0557a60770_6 : Rule :=
  ⟨"在防沙治沙工作及其科学研究、技术推广中做出显著成绩的单位和个人，", "县级以上地方人民政府", none, "给予表彰和奖励", false⟩
theorem rule_5b0557a60770_6 (e : Evidence) :
    review check_5b0557a60770_6 e = seen check_5b0557a60770_6 ↔
    e.scope check_5b0557a60770_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5b0557a60770_6.principal = .yes ∧ e.competent check_5b0557a60770_6.principal check_5b0557a60770_6.act = .yes ∧
    partnerStatus check_5b0557a60770_6 e = .yes ∧ e.recorded check_5b0557a60770_6.act = .yes :=
  seen_iff check_5b0557a60770_6 e
example : tests check_5b0557a60770_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十七条（节选）　汛情由县级以上防汛指挥机构通过电视、广播、报纸等新闻媒体以及其他有效途径，及时向社会发布。
办理事项与权限核对
-/
def check_45377f78dd0a_17 : Rule :=
  ⟨"汛情", "县级以上防汛指挥机构", none, "通过电视、广播、报纸等新闻媒体以及其他有效途径，及时向社会发布", false⟩
theorem rule_45377f78dd0a_17 (e : Evidence) :
    review check_45377f78dd0a_17 e = seen check_45377f78dd0a_17 ↔
    e.scope check_45377f78dd0a_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_45377f78dd0a_17.principal = .yes ∧ e.competent check_45377f78dd0a_17.principal check_45377f78dd0a_17.act = .yes ∧
    partnerStatus check_45377f78dd0a_17 e = .yes ∧ e.recorded check_45377f78dd0a_17.act = .yes :=
  seen_iff check_45377f78dd0a_17 e
example : tests check_45377f78dd0a_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十六条（节选）　常务委员会全体会议听取报告后，由分组会议、联组会议进行审议。
办理事项与权限核对
-/
def check_ccd1be703674_36 : Rule :=
  ⟨"常务委员会全体会议听取报告后，", "分组会议、联组会议", none, "进行审议", false⟩
theorem rule_ccd1be703674_36 (e : Evidence) :
    review check_ccd1be703674_36 e = seen check_ccd1be703674_36 ↔
    e.scope check_ccd1be703674_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ccd1be703674_36.principal = .yes ∧ e.competent check_ccd1be703674_36.principal check_ccd1be703674_36.act = .yes ∧
    partnerStatus check_ccd1be703674_36 e = .yes ∧ e.recorded check_ccd1be703674_36.act = .yes :=
  seen_iff check_ccd1be703674_36 e
example : tests check_ccd1be703674_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十六条（节选）　按照建设规划与居民住宅区配套的体育健身设施，其建设和维护费用由设施的产权所有人负责。
办理事项与权限核对
-/
def check_b9927828a38e_26 : Rule :=
  ⟨"按照建设规划与居民住宅区配套的体育健身设施，其建设和维护费用", "设施的产权所有人", none, "负责", false⟩
theorem rule_b9927828a38e_26 (e : Evidence) :
    review check_b9927828a38e_26 e = seen check_b9927828a38e_26 ↔
    e.scope check_b9927828a38e_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b9927828a38e_26.principal = .yes ∧ e.competent check_b9927828a38e_26.principal check_b9927828a38e_26.act = .yes ∧
    partnerStatus check_b9927828a38e_26 e = .yes ∧ e.recorded check_b9927828a38e_26.act = .yes :=
  seen_iff check_b9927828a38e_26 e
example : tests check_b9927828a38e_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十七条（节选）　集体经济组织和个人投资建设的农村机电提灌站，由县级人民政府农业机械主管部门进行产权登记，并发给产权证书。
办理事项与权限核对
-/
def check_b6471b7a2ca4_17 : Rule :=
  ⟨"集体经济组织和个人投资建设的农村机电提灌站，", "县级人民政府农业机械主管部门", none, "进行产权登记，并发给产权证书", false⟩
theorem rule_b6471b7a2ca4_17 (e : Evidence) :
    review check_b6471b7a2ca4_17 e = seen check_b6471b7a2ca4_17 ↔
    e.scope check_b6471b7a2ca4_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b6471b7a2ca4_17.principal = .yes ∧ e.competent check_b6471b7a2ca4_17.principal check_b6471b7a2ca4_17.act = .yes ∧
    partnerStatus check_b6471b7a2ca4_17 e = .yes ∧ e.recorded check_b6471b7a2ca4_17.act = .yes :=
  seen_iff check_b6471b7a2ca4_17 e
example : tests check_b6471b7a2ca4_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十六条（节选）　附图和附件由发证机关根据有关法律、法规、标准规定和工程实际情况制定。
办理事项与权限核对
-/
def check_8797dac80494_36 : Rule :=
  ⟨"附图和附件", "发证机关", none, "根据有关法律、法规、标准规定和工程实际情况制定", false⟩
theorem rule_8797dac80494_36 (e : Evidence) :
    review check_8797dac80494_36 e = seen check_8797dac80494_36 ↔
    e.scope check_8797dac80494_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8797dac80494_36.principal = .yes ∧ e.competent check_8797dac80494_36.principal check_8797dac80494_36.act = .yes ∧
    partnerStatus check_8797dac80494_36 e = .yes ∧ e.recorded check_8797dac80494_36.act = .yes :=
  seen_iff check_8797dac80494_36 e
example : tests check_8797dac80494_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十四条（节选）　乡、民族乡、镇人民代表大会选举或者表决通过的本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，本级人民代表大会代表资格审查委员会主任委员、副主任委员、委员的宪法宣誓仪式，由本级人民代表大会主席团组织。
办理事项与权限核对
-/
def check_26a56d2cdbd4_14 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会选举或者表决通过的本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，本级人民代表大会代表资格审查委员会主任委员、副主任委员、委员的宪法宣誓仪式，", "本级人民代表大会主席团", none, "组织", false⟩
theorem rule_26a56d2cdbd4_14 (e : Evidence) :
    review check_26a56d2cdbd4_14 e = seen check_26a56d2cdbd4_14 ↔
    e.scope check_26a56d2cdbd4_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_26a56d2cdbd4_14.principal = .yes ∧ e.competent check_26a56d2cdbd4_14.principal check_26a56d2cdbd4_14.act = .yes ∧
    partnerStatus check_26a56d2cdbd4_14 e = .yes ∧ e.recorded check_26a56d2cdbd4_14.act = .yes :=
  seen_iff check_26a56d2cdbd4_14 e
example : tests check_26a56d2cdbd4_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十一条（节选）　用人单位不依法参加工伤保险的，由有关部门按照规定纳入诚信档案。
办理事项与权限核对
-/
def check_0b3ea3538ae3_41 : Rule :=
  ⟨"用人单位不依法参加工伤保险的，", "有关部门", none, "按照规定纳入诚信档案", false⟩
theorem rule_0b3ea3538ae3_41 (e : Evidence) :
    review check_0b3ea3538ae3_41 e = seen check_0b3ea3538ae3_41 ↔
    e.scope check_0b3ea3538ae3_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b3ea3538ae3_41.principal = .yes ∧ e.competent check_0b3ea3538ae3_41.principal check_0b3ea3538ae3_41.act = .yes ∧
    partnerStatus check_0b3ea3538ae3_41 e = .yes ∧ e.recorded check_0b3ea3538ae3_41.act = .yes :=
  seen_iff check_0b3ea3538ae3_41 e
example : tests check_0b3ea3538ae3_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十条（节选）　技术价款、技术交易服务费由当事人协商确定。
办理事项与权限核对
-/
def check_fa9f1e9728de_10 : Rule :=
  ⟨"技术价款、技术交易服务费", "当事人", none, "协商确定", false⟩
theorem rule_fa9f1e9728de_10 (e : Evidence) :
    review check_fa9f1e9728de_10 e = seen check_fa9f1e9728de_10 ↔
    e.scope check_fa9f1e9728de_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fa9f1e9728de_10.principal = .yes ∧ e.competent check_fa9f1e9728de_10.principal check_fa9f1e9728de_10.act = .yes ∧
    partnerStatus check_fa9f1e9728de_10 e = .yes ∧ e.recorded check_fa9f1e9728de_10.act = .yes :=
  seen_iff check_fa9f1e9728de_10 e
example : tests check_fa9f1e9728de_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十五条（节选）　学校、幼儿园周边范围的具体界定办法，由相关省级行业主管部门制定。
办理事项与权限核对
-/
def check_fc14fff78fca_55 : Rule :=
  ⟨"学校、幼儿园周边范围的具体界定办法，", "相关省级行业主管部门", none, "制定", false⟩
theorem rule_fc14fff78fca_55 (e : Evidence) :
    review check_fc14fff78fca_55 e = seen check_fc14fff78fca_55 ↔
    e.scope check_fc14fff78fca_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fc14fff78fca_55.principal = .yes ∧ e.competent check_fc14fff78fca_55.principal check_fc14fff78fca_55.act = .yes ∧
    partnerStatus check_fc14fff78fca_55 e = .yes ∧ e.recorded check_fc14fff78fca_55.act = .yes :=
  seen_iff check_fc14fff78fca_55 e
example : tests check_fc14fff78fca_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四十九条（节选）　一个物业服务区域由一个物业服务人提供物业服务。
办理事项与权限核对
-/
def check_c3961b007c34_49 : Rule :=
  ⟨"一个物业服务区域", "一个物业服务人", none, "提供物业服务", false⟩
theorem rule_c3961b007c34_49 (e : Evidence) :
    review check_c3961b007c34_49 e = seen check_c3961b007c34_49 ↔
    e.scope check_c3961b007c34_49.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c3961b007c34_49.principal = .yes ∧ e.competent check_c3961b007c34_49.principal check_c3961b007c34_49.act = .yes ∧
    partnerStatus check_c3961b007c34_49 e = .yes ∧ e.recorded check_c3961b007c34_49.act = .yes :=
  seen_iff check_c3961b007c34_49 e
example : tests check_c3961b007c34_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十二条（节选）　县级以上承担红色资源保护传承指导工作的机构会同有关部门，根据调查情况，按照认定标准和认定办法，拟订本级红色资源名录，向社会公示征求意见后，由本级人民政府核定公布。
办理事项与权限核对
-/
def check_0896c3aaf8a9_12 : Rule :=
  ⟨"县级以上承担红色资源保护传承指导工作的机构会同有关部门，根据调查情况，按照认定标准和认定办法，拟订本级红色资源名录，向社会公示征求意见后，", "本级人民政府", none, "核定公布", false⟩
theorem rule_0896c3aaf8a9_12 (e : Evidence) :
    review check_0896c3aaf8a9_12 e = seen check_0896c3aaf8a9_12 ↔
    e.scope check_0896c3aaf8a9_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0896c3aaf8a9_12.principal = .yes ∧ e.competent check_0896c3aaf8a9_12.principal check_0896c3aaf8a9_12.act = .yes ∧
    partnerStatus check_0896c3aaf8a9_12 e = .yes ∧ e.recorded check_0896c3aaf8a9_12.act = .yes :=
  seen_iff check_0896c3aaf8a9_12 e
example : tests check_0896c3aaf8a9_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十一条（节选）　因弄虚作假、提供不真实统计资料骗取荣誉称号、物质奖励或者职务晋升的，由人民政府统计机构提请做出有关决定的单位或者其上级单位、监察机关取消其荣誉称号、追缴获得的物质利益或者撤销其晋升的职务。
办理事项与权限核对
-/
def check_931a7814ace7_41 : Rule :=
  ⟨"因弄虚作假、提供不真实统计资料骗取荣誉称号、物质奖励或者职务晋升的，", "人民政府统计机构", none, "提请做出有关决定的单位或者其上级单位、监察机关取消其荣誉称号、追缴获得的物质利益或者撤销其晋升的职务", false⟩
theorem rule_931a7814ace7_41 (e : Evidence) :
    review check_931a7814ace7_41 e = seen check_931a7814ace7_41 ↔
    e.scope check_931a7814ace7_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_931a7814ace7_41.principal = .yes ∧ e.competent check_931a7814ace7_41.principal check_931a7814ace7_41.act = .yes ∧
    partnerStatus check_931a7814ace7_41 e = .yes ∧ e.recorded check_931a7814ace7_41.act = .yes :=
  seen_iff check_931a7814ace7_41 e
example : tests check_931a7814ace7_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第八条（节选）　在绿化工作中做出显著成绩的单位和个人，由人民政府给予表彰或者奖励。
办理事项与权限核对
-/
def check_1da57659e7a6_8 : Rule :=
  ⟨"在绿化工作中做出显著成绩的单位和个人，", "人民政府", none, "给予表彰或者奖励", false⟩
theorem rule_1da57659e7a6_8 (e : Evidence) :
    review check_1da57659e7a6_8 e = seen check_1da57659e7a6_8 ↔
    e.scope check_1da57659e7a6_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1da57659e7a6_8.principal = .yes ∧ e.competent check_1da57659e7a6_8.principal check_1da57659e7a6_8.act = .yes ∧
    partnerStatus check_1da57659e7a6_8 e = .yes ∧ e.recorded check_1da57659e7a6_8.act = .yes :=
  seen_iff check_1da57659e7a6_8 e
example : tests check_1da57659e7a6_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第七十条（节选）　道路运输证件、客运标志牌由道路运输管理机构按照国务院交通运输行政主管部门和省道路运输管理机构的规定制作、发放和管理。
办理事项与权限核对
-/
def check_64d4165d6897_70 : Rule :=
  ⟨"道路运输证件、客运标志牌", "道路运输管理机构", none, "按照国务院交通运输行政主管部门和省道路运输管理机构的规定制作、发放和管理", false⟩
theorem rule_64d4165d6897_70 (e : Evidence) :
    review check_64d4165d6897_70 e = seen check_64d4165d6897_70 ↔
    e.scope check_64d4165d6897_70.context = .yes ∧ e.linked = .yes ∧
    e.actor check_64d4165d6897_70.principal = .yes ∧ e.competent check_64d4165d6897_70.principal check_64d4165d6897_70.act = .yes ∧
    partnerStatus check_64d4165d6897_70 e = .yes ∧ e.recorded check_64d4165d6897_70.act = .yes :=
  seen_iff check_64d4165d6897_70 e
example : tests check_64d4165d6897_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第七十一条（节选）　对农业机械维修、安全监理、技术检测及拖拉机驾驶人员培训、考核等的管理，由农业机械化主管部门依照有关法律法规执行。
办理事项与权限核对
-/
def check_64d4165d6897_71 : Rule :=
  ⟨"对农业机械维修、安全监理、技术检测及拖拉机驾驶人员培训、考核等的管理，", "农业机械化主管部门", none, "依照有关法律法规执行", false⟩
theorem rule_64d4165d6897_71 (e : Evidence) :
    review check_64d4165d6897_71 e = seen check_64d4165d6897_71 ↔
    e.scope check_64d4165d6897_71.context = .yes ∧ e.linked = .yes ∧
    e.actor check_64d4165d6897_71.principal = .yes ∧ e.competent check_64d4165d6897_71.principal check_64d4165d6897_71.act = .yes ∧
    partnerStatus check_64d4165d6897_71 e = .yes ∧ e.recorded check_64d4165d6897_71.act = .yes :=
  seen_iff check_64d4165d6897_71 e
example : tests check_64d4165d6897_71 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第四条（节选）　都江堰水利工程的建设和维护经费保障制度由省人民政府水行政主管部门会同财政主管部门按照有关规定另行制定。
会同办理事项与权限核对
-/
def check_5cd03b01ac95_4 : Rule :=
  ⟨"都江堰水利工程的建设和维护经费保障制度", "省人民政府水行政主管部门", some "财政主管部门", "按照有关规定另行制定", false⟩
theorem rule_5cd03b01ac95_4 (e : Evidence) :
    review check_5cd03b01ac95_4 e = seen check_5cd03b01ac95_4 ↔
    e.scope check_5cd03b01ac95_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5cd03b01ac95_4.principal = .yes ∧ e.competent check_5cd03b01ac95_4.principal check_5cd03b01ac95_4.act = .yes ∧
    partnerStatus check_5cd03b01ac95_4 e = .yes ∧ e.recorded check_5cd03b01ac95_4.act = .yes :=
  seen_iff check_5cd03b01ac95_4 e
example : tests check_5cd03b01ac95_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第六条（节选）　上列重点保护地区林木的间伐，由省林业行政主管部门审查批准。
办理事项与权限核对
-/
def check_7a3dcbde77b3_6 : Rule :=
  ⟨"上列重点保护地区林木的间伐，", "省林业行政主管部门", none, "审查批准", false⟩
theorem rule_7a3dcbde77b3_6 (e : Evidence) :
    review check_7a3dcbde77b3_6 e = seen check_7a3dcbde77b3_6 ↔
    e.scope check_7a3dcbde77b3_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7a3dcbde77b3_6.principal = .yes ∧ e.competent check_7a3dcbde77b3_6.principal check_7a3dcbde77b3_6.act = .yes ∧
    partnerStatus check_7a3dcbde77b3_6 e = .yes ∧ e.recorded check_7a3dcbde77b3_6.act = .yes :=
  seen_iff check_7a3dcbde77b3_6 e
example : tests check_7a3dcbde77b3_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十一条（节选）　金沙江下游、嘉陵江流域等水土保持重点防治区，由县级以上人民政府按照国家统一规划负责组织进行治理。
办理事项与权限核对
-/
def check_7a3dcbde77b3_11 : Rule :=
  ⟨"金沙江下游、嘉陵江流域等水土保持重点防治区，", "县级以上人民政府", none, "按照国家统一规划负责组织进行治理", false⟩
theorem rule_7a3dcbde77b3_11 (e : Evidence) :
    review check_7a3dcbde77b3_11 e = seen check_7a3dcbde77b3_11 ↔
    e.scope check_7a3dcbde77b3_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7a3dcbde77b3_11.principal = .yes ∧ e.competent check_7a3dcbde77b3_11.principal check_7a3dcbde77b3_11.act = .yes ∧
    partnerStatus check_7a3dcbde77b3_11 e = .yes ∧ e.recorded check_7a3dcbde77b3_11.act = .yes :=
  seen_iff check_7a3dcbde77b3_11 e
example : tests check_7a3dcbde77b3_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十七条（节选）　实行分成的非税收入，按照就地缴款、分级划解、及时结算的原则，由财政部门通过非税收入账户体系划解、结算。
办理事项与权限核对
-/
def check_9285a0a8458d_27 : Rule :=
  ⟨"实行分成的非税收入，按照就地缴款、分级划解、及时结算的原则，", "财政部门", none, "通过非税收入账户体系划解、结算", false⟩
theorem rule_9285a0a8458d_27 (e : Evidence) :
    review check_9285a0a8458d_27 e = seen check_9285a0a8458d_27 ↔
    e.scope check_9285a0a8458d_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9285a0a8458d_27.principal = .yes ∧ e.competent check_9285a0a8458d_27.principal check_9285a0a8458d_27.act = .yes ∧
    partnerStatus check_9285a0a8458d_27 e = .yes ∧ e.recorded check_9285a0a8458d_27.act = .yes :=
  seen_iff check_9285a0a8458d_27 e
example : tests check_9285a0a8458d_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第六条（节选）　专项资金具体管理和使用办法由管委会制定。
办理事项与权限核对
-/
def check_98d30541d00d_6 : Rule :=
  ⟨"专项资金具体管理和使用办法", "管委会", none, "制定", false⟩
theorem rule_98d30541d00d_6 (e : Evidence) :
    review check_98d30541d00d_6 e = seen check_98d30541d00d_6 ↔
    e.scope check_98d30541d00d_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_98d30541d00d_6.principal = .yes ∧ e.competent check_98d30541d00d_6.principal check_98d30541d00d_6.act = .yes ∧
    partnerStatus check_98d30541d00d_6 e = .yes ∧ e.recorded check_98d30541d00d_6.act = .yes :=
  seen_iff check_98d30541d00d_6 e
example : tests check_98d30541d00d_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
