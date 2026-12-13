import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十一条（节选）　市人民代表大会批准国民经济和社会发展计划的决议及决议中同意的财政经济委员会的审查报告，应当一并向社会公布。
主语或事项与履行记录
-/
def check_23b58d4111ba_11 : Rule :=
  ⟨"市人民代表大会批准国民经济和社会发展计划的决议及决议中同意的财政经济委员会的审查报告，", .subject, "应当一并向社会公布"⟩
theorem rule_23b58d4111ba_11 (e : Evidence) :
    review check_23b58d4111ba_11 e = .supports ↔ e.scope check_23b58d4111ba_11.lead = .yes ∧
      e.subject check_23b58d4111ba_11.lead = .yes ∧ frameMatches check_23b58d4111ba_11 e = .yes ∧ e.excepted = .no ∧
      found check_23b58d4111ba_11 e true = true ∧ found check_23b58d4111ba_11 e false = false :=
  support_iff check_23b58d4111ba_11 e
example : tests check_23b58d4111ba_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十条（节选）　以划拨土地使用权作价入股与其他单位或者个人联建房屋、兴办企业，以房屋作为条件与其他单位、个人合资、合作从事经营性活动，以及利用地上建筑物自营或者出租给他人从事经营性活动，应当按本条例的规定补办土地使用权出让或者租赁手续，补交土地使用权出让金或者租金。
主语或事项与履行记录
-/
def check_a7efacf4f037_50 : Rule :=
  ⟨"以划拨土地使用权作价入股与其他单位或者个人联建房屋、兴办企业，以房屋作为条件与其他单位、个人合资、合作从事经营性活动，以及利用地上建筑物自营或者出租给他人从事经营性活动，", .subject, "应当按本条例的规定补办土地使用权出让或者租赁手续，补交土地使用权出让金或者租金"⟩
theorem rule_a7efacf4f037_50 (e : Evidence) :
    review check_a7efacf4f037_50 e = .supports ↔ e.scope check_a7efacf4f037_50.lead = .yes ∧
      e.subject check_a7efacf4f037_50.lead = .yes ∧ frameMatches check_a7efacf4f037_50 e = .yes ∧ e.excepted = .no ∧
      found check_a7efacf4f037_50 e true = true ∧ found check_a7efacf4f037_50 e false = false :=
  support_iff check_a7efacf4f037_50 e
example : tests check_a7efacf4f037_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第四条（节选）　开展工业遗产保护与利用工作，应当坚持政府引导、社会参与，保护优先、合理利用，动态传承、可持续发展的原则。
主语或事项与履行记录
-/
def check_a215fae0fbd1_4 : Rule :=
  ⟨"开展工业遗产保护与利用工作，", .subject, "应当坚持政府引导、社会参与，保护优先、合理利用，动态传承、可持续发展的原则"⟩
theorem rule_a215fae0fbd1_4 (e : Evidence) :
    review check_a215fae0fbd1_4 e = .supports ↔ e.scope check_a215fae0fbd1_4.lead = .yes ∧
      e.subject check_a215fae0fbd1_4.lead = .yes ∧ frameMatches check_a215fae0fbd1_4 e = .yes ∧ e.excepted = .no ∧
      found check_a215fae0fbd1_4 e true = true ∧ found check_a215fae0fbd1_4 e false = false :=
  support_iff check_a215fae0fbd1_4 e
example : tests check_a215fae0fbd1_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十一条（节选）　共有房屋的权属登记，应当由共有人共同申请。
主语或事项与履行记录
-/
def check_eb81c31c59b4_11 : Rule :=
  ⟨"共有房屋的权属登记，", .subject, "应当由共有人共同申请"⟩
theorem rule_eb81c31c59b4_11 (e : Evidence) :
    review check_eb81c31c59b4_11 e = .supports ↔ e.scope check_eb81c31c59b4_11.lead = .yes ∧
      e.subject check_eb81c31c59b4_11.lead = .yes ∧ frameMatches check_eb81c31c59b4_11 e = .yes ∧ e.excepted = .no ∧
      found check_eb81c31c59b4_11 e true = true ∧ found check_eb81c31c59b4_11 e false = false :=
  support_iff check_eb81c31c59b4_11 e
example : tests check_eb81c31c59b4_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第八条（节选）　城区遗体的运送，必须使用符合国家技术标准的运尸车。
主语或事项与履行记录
-/
def check_2db5647f2741_8 : Rule :=
  ⟨"城区遗体的运送，", .subject, "必须使用符合国家技术标准的运尸车"⟩
theorem rule_2db5647f2741_8 (e : Evidence) :
    review check_2db5647f2741_8 e = .supports ↔ e.scope check_2db5647f2741_8.lead = .yes ∧
      e.subject check_2db5647f2741_8.lead = .yes ∧ frameMatches check_2db5647f2741_8 e = .yes ∧ e.excepted = .no ∧
      found check_2db5647f2741_8 e true = true ∧ found check_2db5647f2741_8 e false = false :=
  support_iff check_2db5647f2741_8 e
example : tests check_2db5647f2741_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十一条（节选）　评审通过的气候可行性论证报告，应当同其他建设档案材料一并存入城乡建设档案。
主语或事项与履行记录
-/
def check_bc61d3ffe012_21 : Rule :=
  ⟨"评审通过的气候可行性论证报告，", .subject, "应当同其他建设档案材料一并存入城乡建设档案"⟩
theorem rule_bc61d3ffe012_21 (e : Evidence) :
    review check_bc61d3ffe012_21 e = .supports ↔ e.scope check_bc61d3ffe012_21.lead = .yes ∧
      e.subject check_bc61d3ffe012_21.lead = .yes ∧ frameMatches check_bc61d3ffe012_21 e = .yes ∧ e.excepted = .no ∧
      found check_bc61d3ffe012_21 e true = true ∧ found check_bc61d3ffe012_21 e false = false :=
  support_iff check_bc61d3ffe012_21 e
example : tests check_bc61d3ffe012_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十七条（节选）　雷雨季节露天作业工地设施，应当安装临时防雷装置。
主语或事项与履行记录
-/
def check_bc61d3ffe012_27 : Rule :=
  ⟨"雷雨季节露天作业工地设施，", .subject, "应当安装临时防雷装置"⟩
theorem rule_bc61d3ffe012_27 (e : Evidence) :
    review check_bc61d3ffe012_27 e = .supports ↔ e.scope check_bc61d3ffe012_27.lead = .yes ∧
      e.subject check_bc61d3ffe012_27.lead = .yes ∧ frameMatches check_bc61d3ffe012_27 e = .yes ∧ e.excepted = .no ∧
      found check_bc61d3ffe012_27 e true = true ∧ found check_bc61d3ffe012_27 e false = false :=
  support_iff check_bc61d3ffe012_27 e
example : tests check_bc61d3ffe012_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第八条（节选）　市、县（市）、区河道主管部门应当根据流域综合规划、防洪标准和通航标准及有关技术要求，按照河道管理权限编制河道整治规划,报同级人民政府批准，报上级河道主管部门备案。
主语或事项与履行记录
-/
def check_1730cf77969b_8 : Rule :=
  ⟨"市、县（市）、区河道主管部门", .subject, "应当根据流域综合规划、防洪标准和通航标准及有关技术要求，按照河道管理权限编制河道整治规划,报同级人民政府批准，报上级河道主管部门备案"⟩
theorem rule_1730cf77969b_8 (e : Evidence) :
    review check_1730cf77969b_8 e = .supports ↔ e.scope check_1730cf77969b_8.lead = .yes ∧
      e.subject check_1730cf77969b_8.lead = .yes ∧ frameMatches check_1730cf77969b_8 e = .yes ∧ e.excepted = .no ∧
      found check_1730cf77969b_8 e true = true ∧ found check_1730cf77969b_8 e false = false :=
  support_iff check_1730cf77969b_8 e
example : tests check_1730cf77969b_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第六条（节选）　每年四月是本市爱国卫生月，全市应当集中组织开展爱国卫生活动。
主语或事项与履行记录
-/
def check_331f7a43daa4_6 : Rule :=
  ⟨"每年四月是本市爱国卫生月，全市", .subject, "应当集中组织开展爱国卫生活动"⟩
theorem rule_331f7a43daa4_6 (e : Evidence) :
    review check_331f7a43daa4_6 e = .supports ↔ e.scope check_331f7a43daa4_6.lead = .yes ∧
      e.subject check_331f7a43daa4_6.lead = .yes ∧ frameMatches check_331f7a43daa4_6 e = .yes ∧ e.excepted = .no ∧
      found check_331f7a43daa4_6 e true = true ∧ found check_331f7a43daa4_6 e false = false :=
  support_iff check_331f7a43daa4_6 e
example : tests check_331f7a43daa4_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十七条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和任期等事项依法作出约定。
主语或事项与履行记录
-/
def check_eb7a7c354e0f_17 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和任期等事项依法作出约定"⟩
theorem rule_eb7a7c354e0f_17 (e : Evidence) :
    review check_eb7a7c354e0f_17 e = .supports ↔ e.scope check_eb7a7c354e0f_17.lead = .yes ∧
      e.subject check_eb7a7c354e0f_17.lead = .yes ∧ frameMatches check_eb7a7c354e0f_17 e = .yes ∧ e.excepted = .no ∧
      found check_eb7a7c354e0f_17 e true = true ∧ found check_eb7a7c354e0f_17 e false = false :=
  support_iff check_eb7a7c354e0f_17 e
example : tests check_eb7a7c354e0f_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十二条（节选）　在科学技术奖励、科学技术立项、科学技术成果评价以及科学技术人员的职称评定中，应当将组织和个人获得专利等自主知识产权作为优先条件。
主语或事项与履行记录
-/
def check_86bf61c1e355_42 : Rule :=
  ⟨"在科学技术奖励、科学技术立项、科学技术成果评价以及科学技术人员的职称评定中，", .subject, "应当将组织和个人获得专利等自主知识产权作为优先条件"⟩
theorem rule_86bf61c1e355_42 (e : Evidence) :
    review check_86bf61c1e355_42 e = .supports ↔ e.scope check_86bf61c1e355_42.lead = .yes ∧
      e.subject check_86bf61c1e355_42.lead = .yes ∧ frameMatches check_86bf61c1e355_42 e = .yes ∧ e.excepted = .no ∧
      found check_86bf61c1e355_42 e true = true ∧ found check_86bf61c1e355_42 e false = false :=
  support_iff check_86bf61c1e355_42 e
example : tests check_86bf61c1e355_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
