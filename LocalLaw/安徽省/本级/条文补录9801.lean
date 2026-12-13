import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三十一条（节选）　查处假冒专利行为由行为发生地县级以上人民政府管理专利工作的部门管辖。
办理事项与权限核对
-/
def check_f5980266d9bc_31 : Rule :=
  ⟨"查处假冒专利行为", "行为发生地县级以上人民政府", none, "管理专利工作的部门管辖", false⟩
theorem rule_f5980266d9bc_31 (e : Evidence) :
    review check_f5980266d9bc_31 e = seen check_f5980266d9bc_31 ↔
    e.scope check_f5980266d9bc_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5980266d9bc_31.principal = .yes ∧ e.competent check_f5980266d9bc_31.principal check_f5980266d9bc_31.act = .yes ∧
    partnerStatus check_f5980266d9bc_31 e = .yes ∧ e.recorded check_f5980266d9bc_31.act = .yes :=
  seen_iff check_f5980266d9bc_31 e
example : tests check_f5980266d9bc_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十五条（节选）　乡镇人民代表大会代表在会议期间对各方面工作提出的建议、批评和意见，由主席团交有关机关和组织研究处理并在规定的时间内答复。
办理事项与权限核对
-/
def check_c2c6ff74b783_15 : Rule :=
  ⟨"乡镇人民代表大会代表在会议期间对各方面工作提出的建议、批评和意见，", "主席团交有关机关和组织", none, "研究处理并在规定的时间内答复", false⟩
theorem rule_c2c6ff74b783_15 (e : Evidence) :
    review check_c2c6ff74b783_15 e = seen check_c2c6ff74b783_15 ↔
    e.scope check_c2c6ff74b783_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c2c6ff74b783_15.principal = .yes ∧ e.competent check_c2c6ff74b783_15.principal check_c2c6ff74b783_15.act = .yes ∧
    partnerStatus check_c2c6ff74b783_15 e = .yes ∧ e.recorded check_c2c6ff74b783_15.act = .yes :=
  seen_iff check_c2c6ff74b783_15 e
example : tests check_c2c6ff74b783_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第六条（节选）　省监察委员会副主任、委员，由省监察委员会主任提请省人民代表大会常务委员会任免。
办理事项与权限核对
-/
def check_71f958398023_6 : Rule :=
  ⟨"省监察委员会副主任、委员，", "省监察委员会主任", none, "提请省人民代表大会常务委员会任免", false⟩
theorem rule_71f958398023_6 (e : Evidence) :
    review check_71f958398023_6 e = seen check_71f958398023_6 ↔
    e.scope check_71f958398023_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_71f958398023_6.principal = .yes ∧ e.competent check_71f958398023_6.principal check_71f958398023_6.act = .yes ∧
    partnerStatus check_71f958398023_6 e = .yes ∧ e.recorded check_71f958398023_6.act = .yes :=
  seen_iff check_71f958398023_6 e
example : tests check_71f958398023_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十五条（节选）　村道因养护作业确需中断交通的，由乡镇人民政府告知沿线单位和村民。
办理事项与权限核对
-/
def check_77511b143c63_25 : Rule :=
  ⟨"村道因养护作业确需中断交通的，", "乡镇人民政府", none, "告知沿线单位和村民", false⟩
theorem rule_77511b143c63_25 (e : Evidence) :
    review check_77511b143c63_25 e = seen check_77511b143c63_25 ↔
    e.scope check_77511b143c63_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_77511b143c63_25.principal = .yes ∧ e.competent check_77511b143c63_25.principal check_77511b143c63_25.act = .yes ∧
    partnerStatus check_77511b143c63_25 e = .yes ∧ e.recorded check_77511b143c63_25.act = .yes :=
  seen_iff check_77511b143c63_25 e
example : tests check_77511b143c63_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第二十二条（节选）　经批准移植的古树名木，由专业绿化作业单位按照批准的移植方案和移植地点实施移植。
办理事项与权限核对
-/
def check_9b05e902156a_22 : Rule :=
  ⟨"经批准移植的古树名木，", "专业绿化作业单位", none, "按照批准的移植方案和移植地点实施移植", false⟩
theorem rule_9b05e902156a_22 (e : Evidence) :
    review check_9b05e902156a_22 e = seen check_9b05e902156a_22 ↔
    e.scope check_9b05e902156a_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9b05e902156a_22.principal = .yes ∧ e.competent check_9b05e902156a_22.principal check_9b05e902156a_22.act = .yes ∧
    partnerStatus check_9b05e902156a_22 e = .yes ∧ e.recorded check_9b05e902156a_22.act = .yes :=
  seen_iff check_9b05e902156a_22 e
example : tests check_9b05e902156a_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三条（节选）　省、设区的市的人民代表大会的代表，由下一级人民代表大会选举。
办理事项与权限核对
-/
def check_8238333422ae_3 : Rule :=
  ⟨"省、设区的市的人民代表大会的代表，", "下一级人民代表大会", none, "选举", false⟩
theorem rule_8238333422ae_3 (e : Evidence) :
    review check_8238333422ae_3 e = seen check_8238333422ae_3 ↔
    e.scope check_8238333422ae_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8238333422ae_3.principal = .yes ∧ e.competent check_8238333422ae_3.principal check_8238333422ae_3.act = .yes ∧
    partnerStatus check_8238333422ae_3 e = .yes ∧ e.recorded check_8238333422ae_3.act = .yes :=
  seen_iff check_8238333422ae_3 e
example : tests check_8238333422ae_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十一条（节选）　本届人民代表大会任期内的选举工作，由不设区的市、市辖区、县的人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团负责。
办理事项与权限核对
-/
def check_8238333422ae_11 : Rule :=
  ⟨"本届人民代表大会任期内的选举工作，", "不设区的市、市辖区、县的人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", none, "负责", false⟩
theorem rule_8238333422ae_11 (e : Evidence) :
    review check_8238333422ae_11 e = seen check_8238333422ae_11 ↔
    e.scope check_8238333422ae_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8238333422ae_11.principal = .yes ∧ e.competent check_8238333422ae_11.principal check_8238333422ae_11.act = .yes ∧
    partnerStatus check_8238333422ae_11 e = .yes ∧ e.recorded check_8238333422ae_11.act = .yes :=
  seen_iff check_8238333422ae_11 e
example : tests check_8238333422ae_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十八条（节选）　在地方志工作中做出突出贡献的单位和个人，由县级以上人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_bb83bd2a6dde_18 : Rule :=
  ⟨"在地方志工作中做出突出贡献的单位和个人，", "县级以上人民政府", none, "给予表彰和奖励", false⟩
theorem rule_bb83bd2a6dde_18 (e : Evidence) :
    review check_bb83bd2a6dde_18 e = seen check_bb83bd2a6dde_18 ↔
    e.scope check_bb83bd2a6dde_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bb83bd2a6dde_18.principal = .yes ∧ e.competent check_bb83bd2a6dde_18.principal check_bb83bd2a6dde_18.act = .yes ∧
    partnerStatus check_bb83bd2a6dde_18 e = .yes ∧ e.recorded check_bb83bd2a6dde_18.act = .yes :=
  seen_iff check_bb83bd2a6dde_18 e
example : tests check_bb83bd2a6dde_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第四十七条（节选）　公共汽车客运跨城市运营的，由相关设区的市、县级人民政府共同商定运营方式和管理模式。
办理事项与权限核对
-/
def check_6a7ae0dcc4db_47 : Rule :=
  ⟨"公共汽车客运跨城市运营的，", "相关设区的市、县级人民政府", none, "共同商定运营方式和管理模式", false⟩
theorem rule_6a7ae0dcc4db_47 (e : Evidence) :
    review check_6a7ae0dcc4db_47 e = seen check_6a7ae0dcc4db_47 ↔
    e.scope check_6a7ae0dcc4db_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6a7ae0dcc4db_47.principal = .yes ∧ e.competent check_6a7ae0dcc4db_47.principal check_6a7ae0dcc4db_47.act = .yes ∧
    partnerStatus check_6a7ae0dcc4db_47 e = .yes ∧ e.recorded check_6a7ae0dcc4db_47.act = .yes :=
  seen_iff check_6a7ae0dcc4db_47 e
example : tests check_6a7ae0dcc4db_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第七条（节选）　居民委员会的选举经费由县级人民政府和街道办事处共同负担。
办理事项与权限核对
-/
def check_3dc27f4d1066_7 : Rule :=
  ⟨"居民委员会的选举经费", "县级人民政府和街道办事处", none, "共同负担", false⟩
theorem rule_3dc27f4d1066_7 (e : Evidence) :
    review check_3dc27f4d1066_7 e = seen check_3dc27f4d1066_7 ↔
    e.scope check_3dc27f4d1066_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3dc27f4d1066_7.principal = .yes ∧ e.competent check_3dc27f4d1066_7.principal check_3dc27f4d1066_7.act = .yes ∧
    partnerStatus check_3dc27f4d1066_7 e = .yes ∧ e.recorded check_3dc27f4d1066_7.act = .yes :=
  seen_iff check_3dc27f4d1066_7 e
example : tests check_3dc27f4d1066_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第八条（节选）　居民委员会的选举工作，在不设区的市、市辖区的人民政府及其派出机关的指导下，由居民会议推选的选举委员会主持进行。
办理事项与权限核对
-/
def check_207c37535c43_8 : Rule :=
  ⟨"居民委员会的选举工作，在不设区的市、市辖区的人民政府及其派出机关的指导下，", "居民会议", none, "推选的选举委员会主持进行", false⟩
theorem rule_207c37535c43_8 (e : Evidence) :
    review check_207c37535c43_8 e = seen check_207c37535c43_8 ↔
    e.scope check_207c37535c43_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_207c37535c43_8.principal = .yes ∧ e.competent check_207c37535c43_8.principal check_207c37535c43_8.act = .yes ∧
    partnerStatus check_207c37535c43_8 e = .yes ∧ e.recorded check_207c37535c43_8.act = .yes :=
  seen_iff check_207c37535c43_8 e
example : tests check_207c37535c43_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第三条（节选）　归侨、侨眷身份由县级以上人民政府侨务办公室依照国家法律、法规的有关规定确认。
办理事项与权限核对
-/
def check_e5efa481b26e_3 : Rule :=
  ⟨"归侨、侨眷身份", "县级以上人民政府侨务办公室", none, "依照国家法律、法规的有关规定确认", false⟩
theorem rule_e5efa481b26e_3 (e : Evidence) :
    review check_e5efa481b26e_3 e = seen check_e5efa481b26e_3 ↔
    e.scope check_e5efa481b26e_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e5efa481b26e_3.principal = .yes ∧ e.competent check_e5efa481b26e_3.principal check_e5efa481b26e_3.act = .yes ∧
    partnerStatus check_e5efa481b26e_3 e = .yes ∧ e.recorded check_e5efa481b26e_3.act = .yes :=
  seen_iff check_e5efa481b26e_3 e
example : tests check_e5efa481b26e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三十二条（节选）　《母婴保健法》及本办法规定的母婴保健服务项目的收费标准，由省有关部门按照职责制定。
办理事项与权限核对
-/
def check_69b69d4a2061_32 : Rule :=
  ⟨"《母婴保健法》及本办法规定的母婴保健服务项目的收费标准，", "省有关部门", none, "按照职责制定", false⟩
theorem rule_69b69d4a2061_32 (e : Evidence) :
    review check_69b69d4a2061_32 e = seen check_69b69d4a2061_32 ↔
    e.scope check_69b69d4a2061_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_69b69d4a2061_32.principal = .yes ∧ e.competent check_69b69d4a2061_32.principal check_69b69d4a2061_32.act = .yes ∧
    partnerStatus check_69b69d4a2061_32 e = .yes ∧ e.recorded check_69b69d4a2061_32.act = .yes :=
  seen_iff check_69b69d4a2061_32 e
example : tests check_69b69d4a2061_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十三条（节选）　环境影响篇章或者说明、环境影响报告书，由规划编制机关编制或者组织规划环境影响评价技术单位编制。
办理事项与权限核对
-/
def check_ae52862f7280_13 : Rule :=
  ⟨"环境影响篇章或者说明、环境影响报告书，", "规划编制机关", none, "编制或者组织规划环境影响评价技术单位编制", false⟩
theorem rule_ae52862f7280_13 (e : Evidence) :
    review check_ae52862f7280_13 e = seen check_ae52862f7280_13 ↔
    e.scope check_ae52862f7280_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ae52862f7280_13.principal = .yes ∧ e.competent check_ae52862f7280_13.principal check_ae52862f7280_13.act = .yes ∧
    partnerStatus check_ae52862f7280_13 e = .yes ∧ e.recorded check_ae52862f7280_13.act = .yes :=
  seen_iff check_ae52862f7280_13 e
example : tests check_ae52862f7280_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第二十三条（节选）　具体审批权限由省人民政府规定。
办理事项与权限核对
-/
def check_ae52862f7280_23 : Rule :=
  ⟨"具体审批权限", "省人民政府", none, "规定", false⟩
theorem rule_ae52862f7280_23 (e : Evidence) :
    review check_ae52862f7280_23 e = seen check_ae52862f7280_23 ↔
    e.scope check_ae52862f7280_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ae52862f7280_23.principal = .yes ∧ e.competent check_ae52862f7280_23.principal check_ae52862f7280_23.act = .yes ∧
    partnerStatus check_ae52862f7280_23 e = .yes ∧ e.recorded check_ae52862f7280_23.act = .yes :=
  seen_iff check_ae52862f7280_23 e
example : tests check_ae52862f7280_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十五条（节选）　协商不一致的，按照规划建设在先、兼顾安全和公共利益的原则，由相关人民政府协调解决。
办理事项与权限核对
-/
def check_b06286f3bb1d_15 : Rule :=
  ⟨"协商不一致的，按照规划建设在先、兼顾安全和公共利益的原则，", "相关人民政府", none, "协调解决", false⟩
theorem rule_b06286f3bb1d_15 (e : Evidence) :
    review check_b06286f3bb1d_15 e = seen check_b06286f3bb1d_15 ↔
    e.scope check_b06286f3bb1d_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b06286f3bb1d_15.principal = .yes ∧ e.competent check_b06286f3bb1d_15.principal check_b06286f3bb1d_15.act = .yes ∧
    partnerStatus check_b06286f3bb1d_15 e = .yes ∧ e.recorded check_b06286f3bb1d_15.act = .yes :=
  seen_iff check_b06286f3bb1d_15 e
example : tests check_b06286f3bb1d_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十五条（节选）　具体使用办法由省劳动行政主管部门另行制定。
办理事项与权限核对
-/
def check_f641ea2e23fc_45 : Rule :=
  ⟨"具体使用办法", "省劳动行政主管部门", none, "另行制定", false⟩
theorem rule_f641ea2e23fc_45 (e : Evidence) :
    review check_f641ea2e23fc_45 e = seen check_f641ea2e23fc_45 ↔
    e.scope check_f641ea2e23fc_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f641ea2e23fc_45.principal = .yes ∧ e.competent check_f641ea2e23fc_45.principal check_f641ea2e23fc_45.act = .yes ∧
    partnerStatus check_f641ea2e23fc_45 e = .yes ∧ e.recorded check_f641ea2e23fc_45.act = .yes :=
  seen_iff check_f641ea2e23fc_45 e
example : tests check_f641ea2e23fc_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第四十三条（节选）　城市防洪工程设施的建设和维护所需资金，由城市人民政府承担。
办理事项与权限核对
-/
def check_e15fc4cfeab0_43 : Rule :=
  ⟨"城市防洪工程设施的建设和维护所需资金，", "城市人民政府", none, "承担", false⟩
theorem rule_e15fc4cfeab0_43 (e : Evidence) :
    review check_e15fc4cfeab0_43 e = seen check_e15fc4cfeab0_43 ↔
    e.scope check_e15fc4cfeab0_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e15fc4cfeab0_43.principal = .yes ∧ e.competent check_e15fc4cfeab0_43.principal check_e15fc4cfeab0_43.act = .yes ∧
    partnerStatus check_e15fc4cfeab0_43 e = .yes ∧ e.recorded check_e15fc4cfeab0_43.act = .yes :=
  seen_iff check_e15fc4cfeab0_43 e
example : tests check_e15fc4cfeab0_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第三十二条（节选）　《工会劳动法律监督调查函》《工会劳动法律监督意见书》《工会劳动法律监督建议书》格式文本，由省总工会统一制订。
办理事项与权限核对
-/
def check_eb2a0b9854ef_32 : Rule :=
  ⟨"《工会劳动法律监督调查函》《工会劳动法律监督意见书》《工会劳动法律监督建议书》格式文本，", "省总工会", none, "统一制订", false⟩
theorem rule_eb2a0b9854ef_32 (e : Evidence) :
    review check_eb2a0b9854ef_32 e = seen check_eb2a0b9854ef_32 ↔
    e.scope check_eb2a0b9854ef_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eb2a0b9854ef_32.principal = .yes ∧ e.competent check_eb2a0b9854ef_32.principal check_eb2a0b9854ef_32.act = .yes ∧
    partnerStatus check_eb2a0b9854ef_32 e = .yes ∧ e.recorded check_eb2a0b9854ef_32.act = .yes :=
  seen_iff check_eb2a0b9854ef_32 e
example : tests check_eb2a0b9854ef_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十五条（节选）　具体收费标准由省人民政府价格主管部门按照公开、公平、公正、效率的原则组织听证后核定，并向社会公布。
办理事项与权限核对
-/
def check_a6fb4b4326b4_15 : Rule :=
  ⟨"具体收费标准", "省人民政府价格主管部门", none, "按照公开、公平、公正、效率的原则组织听证后核定，并向社会公布", false⟩
theorem rule_a6fb4b4326b4_15 (e : Evidence) :
    review check_a6fb4b4326b4_15 e = seen check_a6fb4b4326b4_15 ↔
    e.scope check_a6fb4b4326b4_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a6fb4b4326b4_15.principal = .yes ∧ e.competent check_a6fb4b4326b4_15.principal check_a6fb4b4326b4_15.act = .yes ∧
    partnerStatus check_a6fb4b4326b4_15 e = .yes ∧ e.recorded check_a6fb4b4326b4_15.act = .yes :=
  seen_iff check_a6fb4b4326b4_15 e
example : tests check_a6fb4b4326b4_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十条（节选）　建设工程的质量监督管理，由县级以上人民政府住房城乡建设、交通运输、水行政部门以及通信等有关部门按照各自职责负责实施。
办理事项与权限核对
-/
def check_7e4076edc1b0_40 : Rule :=
  ⟨"建设工程的质量监督管理，", "县级以上人民政府住房城乡建设、交通运输、水行政部门以及通信等有关部门", none, "按照各自职责负责实施", false⟩
theorem rule_7e4076edc1b0_40 (e : Evidence) :
    review check_7e4076edc1b0_40 e = seen check_7e4076edc1b0_40 ↔
    e.scope check_7e4076edc1b0_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7e4076edc1b0_40.principal = .yes ∧ e.competent check_7e4076edc1b0_40.principal check_7e4076edc1b0_40.act = .yes ∧
    partnerStatus check_7e4076edc1b0_40 e = .yes ∧ e.recorded check_7e4076edc1b0_40.act = .yes :=
  seen_iff check_7e4076edc1b0_40 e
example : tests check_7e4076edc1b0_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十四条（节选）　引江济淮工程管理范围内疏浚扩挖的河道、航道，可以由省人民政府授权引江济淮工程建设运营单位运营管理。
可选办理事项与权限核对
-/
def check_69948308459d_14 : Rule :=
  ⟨"引江济淮工程管理范围内疏浚扩挖的河道、航道，可以", "省人民政府", none, "授权引江济淮工程建设运营单位运营管理", true⟩
theorem rule_69948308459d_14 (e : Evidence) :
    review check_69948308459d_14 e = seen check_69948308459d_14 ↔
    e.scope check_69948308459d_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_69948308459d_14.principal = .yes ∧ e.competent check_69948308459d_14.principal check_69948308459d_14.act = .yes ∧
    partnerStatus check_69948308459d_14 e = .yes ∧ e.recorded check_69948308459d_14.act = .yes :=
  seen_iff check_69948308459d_14 e
example : tests check_69948308459d_14 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第七条（节选）　村民委员会的选举经费由县级和乡级人民政府共同负担。
办理事项与权限核对
-/
def check_c9e3feb27a86_7 : Rule :=
  ⟨"村民委员会的选举经费", "县级和乡级人民政府", none, "共同负担", false⟩
theorem rule_c9e3feb27a86_7 (e : Evidence) :
    review check_c9e3feb27a86_7 e = seen check_c9e3feb27a86_7 ↔
    e.scope check_c9e3feb27a86_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c9e3feb27a86_7.principal = .yes ∧ e.competent check_c9e3feb27a86_7.principal check_c9e3feb27a86_7.act = .yes ∧
    partnerStatus check_c9e3feb27a86_7 e = .yes ∧ e.recorded check_c9e3feb27a86_7.act = .yes :=
  seen_iff check_c9e3feb27a86_7 e
example : tests check_c9e3feb27a86_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第三十条（节选）　村民委员会成员辞职和职务自行终止，以及罢免、补选结果，由村民委员会在五日内向村民公告，并按程序报乡、民族乡、镇人民政府备案。
办理事项与权限核对
-/
def check_c9e3feb27a86_30 : Rule :=
  ⟨"村民委员会成员辞职和职务自行终止，以及罢免、补选结果，", "村民委员会在五日内向村民", none, "公告，并按程序报乡、民族乡、镇人民政府备案", false⟩
theorem rule_c9e3feb27a86_30 (e : Evidence) :
    review check_c9e3feb27a86_30 e = seen check_c9e3feb27a86_30 ↔
    e.scope check_c9e3feb27a86_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c9e3feb27a86_30.principal = .yes ∧ e.competent check_c9e3feb27a86_30.principal check_c9e3feb27a86_30.act = .yes ∧
    partnerStatus check_c9e3feb27a86_30 e = .yes ∧ e.recorded check_c9e3feb27a86_30.act = .yes :=
  seen_iff check_c9e3feb27a86_30 e
example : tests check_c9e3feb27a86_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十条（节选）　农村自建房屋的安全鉴定由县级人民政府根据实际需要组织进行。
办理事项与权限核对
-/
def check_79468768a60d_10 : Rule :=
  ⟨"农村自建房屋的安全鉴定", "县级人民政府", none, "根据实际需要组织进行", false⟩
theorem rule_79468768a60d_10 (e : Evidence) :
    review check_79468768a60d_10 e = seen check_79468768a60d_10 ↔
    e.scope check_79468768a60d_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_79468768a60d_10.principal = .yes ∧ e.competent check_79468768a60d_10.principal check_79468768a60d_10.act = .yes ∧
    partnerStatus check_79468768a60d_10 e = .yes ∧ e.recorded check_79468768a60d_10.act = .yes :=
  seen_iff check_79468768a60d_10 e
example : tests check_79468768a60d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
