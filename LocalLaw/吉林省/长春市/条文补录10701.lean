import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十四条（节选）　净月潭风景区封闭管理区域内，应当使用清洁能源的观光游览车辆。
主语或事项与履行记录
-/
def check_af72032b615f_24 : Rule :=
  ⟨"净月潭风景区封闭管理区域内，", .subject, "应当使用清洁能源的观光游览车辆"⟩
theorem rule_af72032b615f_24 (e : Evidence) :
    review check_af72032b615f_24 e = .supports ↔ e.scope check_af72032b615f_24.lead = .yes ∧
      e.subject check_af72032b615f_24.lead = .yes ∧ frameMatches check_af72032b615f_24 e = .yes ∧ e.excepted = .no ∧
      found check_af72032b615f_24 e true = true ∧ found check_af72032b615f_24 e false = false :=
  support_iff check_af72032b615f_24 e
example : tests check_af72032b615f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第九条（节选）　市、县（市）区、乡（镇）人民政府应当严守耕地红线，严格执行永久基本农田特殊保护制度、耕地和永久基本农田保护领导干部离任审计制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，稳定粮食播种面积，优化粮食种植结构，确保本行政区域内耕地和永久基本农田总量不减少、质量有提高。
主语或事项与履行记录
-/
def check_d99aee4c0f45_9 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府", .subject, "应当严守耕地红线，严格执行永久基本农田特殊保护制度、耕地和永久基本农田保护领导干部离任审计制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，稳定粮食播种面积，优化粮食种植结构，确保本行政区域内耕地和永久基本农田总量不减少、质量有提高"⟩
theorem rule_d99aee4c0f45_9 (e : Evidence) :
    review check_d99aee4c0f45_9 e = .supports ↔ e.scope check_d99aee4c0f45_9.lead = .yes ∧
      e.subject check_d99aee4c0f45_9.lead = .yes ∧ frameMatches check_d99aee4c0f45_9 e = .yes ∧ e.excepted = .no ∧
      found check_d99aee4c0f45_9 e true = true ∧ found check_d99aee4c0f45_9 e false = false :=
  support_iff check_d99aee4c0f45_9 e
set_option maxRecDepth 4096 in
example : tests check_d99aee4c0f45_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十四条（节选）　市、县（市）区、乡（镇）人民政府应当因地制宜推进农村厕所改造，开展垃圾、污水、粪污、村容村貌治理，实施畜禽粪污无害化处理和资源化利用、农作物秸秆综合利用、废旧农膜和包装废弃物回收处理，鼓励和支持使用清洁能源、可再生能源，持续提升农村人居环境质量，建设宜居宜业和美乡村。
主语或事项与履行记录
-/
def check_d99aee4c0f45_34 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府", .subject, "应当因地制宜推进农村厕所改造，开展垃圾、污水、粪污、村容村貌治理，实施畜禽粪污无害化处理和资源化利用、农作物秸秆综合利用、废旧农膜和包装废弃物回收处理，鼓励和支持使用清洁能源、可再生能源，持续提升农村人居环境质量，建设宜居宜业和美乡村"⟩
theorem rule_d99aee4c0f45_34 (e : Evidence) :
    review check_d99aee4c0f45_34 e = .supports ↔ e.scope check_d99aee4c0f45_34.lead = .yes ∧
      e.subject check_d99aee4c0f45_34.lead = .yes ∧ frameMatches check_d99aee4c0f45_34 e = .yes ∧ e.excepted = .no ∧
      found check_d99aee4c0f45_34 e true = true ∧ found check_d99aee4c0f45_34 e false = false :=
  support_iff check_d99aee4c0f45_34 e
set_option maxRecDepth 4096 in
example : tests check_d99aee4c0f45_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十六条（节选）　市、县（市）区、乡（镇）人民政府应当倡导科学健康的生产生活方式，发挥村规民约作用，推动移风易俗，摒弃陈规陋习，反对迷信活动，倡导孝老爱亲、勤俭节约、诚实守信、扶危济困。
主语或事项与履行记录
-/
def check_d99aee4c0f45_46 : Rule :=
  ⟨"市、县（市）区、乡（镇）人民政府", .subject, "应当倡导科学健康的生产生活方式，发挥村规民约作用，推动移风易俗，摒弃陈规陋习，反对迷信活动，倡导孝老爱亲、勤俭节约、诚实守信、扶危济困"⟩
theorem rule_d99aee4c0f45_46 (e : Evidence) :
    review check_d99aee4c0f45_46 e = .supports ↔ e.scope check_d99aee4c0f45_46.lead = .yes ∧
      e.subject check_d99aee4c0f45_46.lead = .yes ∧ frameMatches check_d99aee4c0f45_46 e = .yes ∧ e.excepted = .no ∧
      found check_d99aee4c0f45_46 e true = true ∧ found check_d99aee4c0f45_46 e false = false :=
  support_iff check_d99aee4c0f45_46 e
example : tests check_d99aee4c0f45_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十九条（节选）　培养人才应当突出经济社会发展需求导向，坚持德才兼备，遵循人才成长规律，注重人才创新意识和创新能力培养，实现系统培养、整体开发，立足岗位成才，推进终身教育。
主语或事项与履行记录
-/
def check_fd0676113048_19 : Rule :=
  ⟨"培养人才", .subject, "应当突出经济社会发展需求导向，坚持德才兼备，遵循人才成长规律，注重人才创新意识和创新能力培养，实现系统培养、整体开发，立足岗位成才，推进终身教育"⟩
theorem rule_fd0676113048_19 (e : Evidence) :
    review check_fd0676113048_19 e = .supports ↔ e.scope check_fd0676113048_19.lead = .yes ∧
      e.subject check_fd0676113048_19.lead = .yes ∧ frameMatches check_fd0676113048_19 e = .yes ∧ e.excepted = .no ∧
      found check_fd0676113048_19 e true = true ∧ found check_fd0676113048_19 e false = false :=
  support_iff check_fd0676113048_19 e
example : tests check_fd0676113048_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十条（节选）　加强人才政治引领，应当从各类人才中推荐人大代表、政协委员候选人，扩大人才的参政议政渠道。
主语或事项与履行记录
-/
def check_fd0676113048_40 : Rule :=
  ⟨"加强人才政治引领，", .subject, "应当从各类人才中推荐人大代表、政协委员候选人，扩大人才的参政议政渠道"⟩
theorem rule_fd0676113048_40 (e : Evidence) :
    review check_fd0676113048_40 e = .supports ↔ e.scope check_fd0676113048_40.lead = .yes ∧
      e.subject check_fd0676113048_40.lead = .yes ∧ frameMatches check_fd0676113048_40 e = .yes ∧ e.excepted = .no ∧
      found check_fd0676113048_40 e true = true ∧ found check_fd0676113048_40 e false = false :=
  support_iff check_fd0676113048_40 e
example : tests check_fd0676113048_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五条（节选）　常务委员会实行民主集中制的原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_9873515ea450_5 : Rule :=
  ⟨"常务委员会实行民主集中制的原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_9873515ea450_5 (e : Evidence) :
    review check_9873515ea450_5 e = .supports ↔ e.scope check_9873515ea450_5.lead = .yes ∧
      e.subject check_9873515ea450_5.lead = .yes ∧ frameMatches check_9873515ea450_5 e = .yes ∧ e.excepted = .no ∧
      found check_9873515ea450_5 e true = true ∧ found check_9873515ea450_5 e false = false :=
  support_iff check_9873515ea450_5 e
example : tests check_9873515ea450_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十二条（节选）　市、县（市）区人民政府应当将惠企惠民政策事项纳入政务服务事项管理，在市、县（市）区政务服务中心或者市政策直达平台实施集成服务。
主语或事项与履行记录
-/
def check_45549668c7df_32 : Rule :=
  ⟨"市、县（市）区人民政府", .subject, "应当将惠企惠民政策事项纳入政务服务事项管理，在市、县（市）区政务服务中心或者市政策直达平台实施集成服务"⟩
theorem rule_45549668c7df_32 (e : Evidence) :
    review check_45549668c7df_32 e = .supports ↔ e.scope check_45549668c7df_32.lead = .yes ∧
      e.subject check_45549668c7df_32.lead = .yes ∧ frameMatches check_45549668c7df_32 e = .yes ∧ e.excepted = .no ∧
      found check_45549668c7df_32 e true = true ∧ found check_45549668c7df_32 e false = false :=
  support_iff check_45549668c7df_32 e
example : tests check_45549668c7df_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十一条（节选）　市住房公积金管理中心应当严格按照国家规定的用途使用住房公积金，保障资金安全。
主语或事项与履行记录
-/
def check_d5befb561a8b_31 : Rule :=
  ⟨"市住房公积金管理中心", .subject, "应当严格按照国家规定的用途使用住房公积金，保障资金安全"⟩
theorem rule_d5befb561a8b_31 (e : Evidence) :
    review check_d5befb561a8b_31 e = .supports ↔ e.scope check_d5befb561a8b_31.lead = .yes ∧
      e.subject check_d5befb561a8b_31.lead = .yes ∧ frameMatches check_d5befb561a8b_31 e = .yes ∧ e.excepted = .no ∧
      found check_d5befb561a8b_31 e true = true ∧ found check_d5befb561a8b_31 e false = false :=
  support_iff check_d5befb561a8b_31 e
example : tests check_d5befb561a8b_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十二条（节选）　住房公积金的增值收益，应当存入住房公积金管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、住房公积金管理中心的管理费用和建设城市廉租住房的补充资金。
主语或事项与履行记录
-/
def check_d5befb561a8b_32 : Rule :=
  ⟨"住房公积金的增值收益，", .subject, "应当存入住房公积金管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、住房公积金管理中心的管理费用和建设城市廉租住房的补充资金"⟩
theorem rule_d5befb561a8b_32 (e : Evidence) :
    review check_d5befb561a8b_32 e = .supports ↔ e.scope check_d5befb561a8b_32.lead = .yes ∧
      e.subject check_d5befb561a8b_32.lead = .yes ∧ frameMatches check_d5befb561a8b_32 e = .yes ∧ e.excepted = .no ∧
      found check_d5befb561a8b_32 e true = true ∧ found check_d5befb561a8b_32 e false = false :=
  support_iff check_d5befb561a8b_32 e
example : tests check_d5befb561a8b_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三十九条（节选）　市政、市容环卫和园林绿化等用水应当尽量使用河、湖水和再生水。
主语或事项与履行记录
-/
def check_7b8391d0e3f8_39 : Rule :=
  ⟨"市政、市容环卫和园林绿化等用水", .subject, "应当尽量使用河、湖水和再生水"⟩
theorem rule_7b8391d0e3f8_39 (e : Evidence) :
    review check_7b8391d0e3f8_39 e = .supports ↔ e.scope check_7b8391d0e3f8_39.lead = .yes ∧
      e.subject check_7b8391d0e3f8_39.lead = .yes ∧ frameMatches check_7b8391d0e3f8_39 e = .yes ∧ e.excepted = .no ∧
      found check_7b8391d0e3f8_39 e true = true ∧ found check_7b8391d0e3f8_39 e false = false :=
  support_iff check_7b8391d0e3f8_39 e
example : tests check_7b8391d0e3f8_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十五条（节选）　市、县（市）区人民政府应当围绕提升中小企业创新能力和发展水平，完善分层分类扶持政策，构建从孵化培育、成长扶持到推动壮大的全生命周期优质企业梯度培育体系。
主语或事项与履行记录
-/
def check_4fb0b796d6ac_25 : Rule :=
  ⟨"市、县（市）区人民政府", .subject, "应当围绕提升中小企业创新能力和发展水平，完善分层分类扶持政策，构建从孵化培育、成长扶持到推动壮大的全生命周期优质企业梯度培育体系"⟩
theorem rule_4fb0b796d6ac_25 (e : Evidence) :
    review check_4fb0b796d6ac_25 e = .supports ↔ e.scope check_4fb0b796d6ac_25.lead = .yes ∧
      e.subject check_4fb0b796d6ac_25.lead = .yes ∧ frameMatches check_4fb0b796d6ac_25 e = .yes ∧ e.excepted = .no ∧
      found check_4fb0b796d6ac_25 e true = true ∧ found check_4fb0b796d6ac_25 e false = false :=
  support_iff check_4fb0b796d6ac_25 e
example : tests check_4fb0b796d6ac_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十五条（节选）　市、县（市）区人民政府及其有关部门应当依托政策信息互联网发布平台，通过集中发布、归类展示、查询搜索等功能，加强法律、法规和政策的宣传解读和动态更新。
主语或事项与履行记录
-/
def check_4fb0b796d6ac_35 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门", .subject, "应当依托政策信息互联网发布平台，通过集中发布、归类展示、查询搜索等功能，加强法律、法规和政策的宣传解读和动态更新"⟩
theorem rule_4fb0b796d6ac_35 (e : Evidence) :
    review check_4fb0b796d6ac_35 e = .supports ↔ e.scope check_4fb0b796d6ac_35.lead = .yes ∧
      e.subject check_4fb0b796d6ac_35.lead = .yes ∧ frameMatches check_4fb0b796d6ac_35 e = .yes ∧ e.excepted = .no ∧
      found check_4fb0b796d6ac_35 e true = true ∧ found check_4fb0b796d6ac_35 e false = false :=
  support_iff check_4fb0b796d6ac_35 e
example : tests check_4fb0b796d6ac_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第四条（节选）　老年人应当自尊、自重、自爱，遵守法律和社会公德，正确处理与家属、亲属、邻里之间的关系，自觉维护社会的安定团结与家庭的和睦。
主语或事项与履行记录
-/
def check_80470668d3a0_4 : Rule :=
  ⟨"老年人", .subject, "应当自尊、自重、自爱，遵守法律和社会公德，正确处理与家属、亲属、邻里之间的关系，自觉维护社会的安定团结与家庭的和睦"⟩
theorem rule_80470668d3a0_4 (e : Evidence) :
    review check_80470668d3a0_4 e = .supports ↔ e.scope check_80470668d3a0_4.lead = .yes ∧
      e.subject check_80470668d3a0_4.lead = .yes ∧ frameMatches check_80470668d3a0_4 e = .yes ∧ e.excepted = .no ∧
      found check_80470668d3a0_4 e true = true ∧ found check_80470668d3a0_4 e false = false :=
  support_iff check_80470668d3a0_4 e
example : tests check_80470668d3a0_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十四条（节选）　公园、绿地和有关公共场所，应当因地制宜，配套建设相应规模的公共体育设施，方便公众开展全民健身活动。
主语或事项与履行记录
-/
def check_a12901c45cbf_14 : Rule :=
  ⟨"公园、绿地和有关公共场所，", .subject, "应当因地制宜，配套建设相应规模的公共体育设施，方便公众开展全民健身活动"⟩
theorem rule_a12901c45cbf_14 (e : Evidence) :
    review check_a12901c45cbf_14 e = .supports ↔ e.scope check_a12901c45cbf_14.lead = .yes ∧
      e.subject check_a12901c45cbf_14.lead = .yes ∧ frameMatches check_a12901c45cbf_14 e = .yes ∧ e.excepted = .no ∧
      found check_a12901c45cbf_14 e true = true ∧ found check_a12901c45cbf_14 e false = false :=
  support_iff check_a12901c45cbf_14 e
example : tests check_a12901c45cbf_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十三条（节选）　机关、企业、事业单位、社会团体和其他组织应当结合本单位特点，制定体育健身活动计划，因地制宜地开展形式多样的职工健身活动，定期举办群众性单项体育比赛或者综合性运动会。
主语或事项与履行记录
-/
def check_a12901c45cbf_23 : Rule :=
  ⟨"机关、企业、事业单位、社会团体和其他组织", .subject, "应当结合本单位特点，制定体育健身活动计划，因地制宜地开展形式多样的职工健身活动，定期举办群众性单项体育比赛或者综合性运动会"⟩
theorem rule_a12901c45cbf_23 (e : Evidence) :
    review check_a12901c45cbf_23 e = .supports ↔ e.scope check_a12901c45cbf_23.lead = .yes ∧
      e.subject check_a12901c45cbf_23.lead = .yes ∧ frameMatches check_a12901c45cbf_23 e = .yes ∧ e.excepted = .no ∧
      found check_a12901c45cbf_23 e true = true ∧ found check_a12901c45cbf_23 e false = false :=
  support_iff check_a12901c45cbf_23 e
example : tests check_a12901c45cbf_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十五条（节选）　游人应当文明游园，爱护公园环境及设施，遵守公园管理的有关规定。
主语或事项与履行记录
-/
def check_5dd8178d2b35_35 : Rule :=
  ⟨"游人", .subject, "应当文明游园，爱护公园环境及设施，遵守公园管理的有关规定"⟩
theorem rule_5dd8178d2b35_35 (e : Evidence) :
    review check_5dd8178d2b35_35 e = .supports ↔ e.scope check_5dd8178d2b35_35.lead = .yes ∧
      e.subject check_5dd8178d2b35_35.lead = .yes ∧ frameMatches check_5dd8178d2b35_35 e = .yes ∧ e.excepted = .no ∧
      found check_5dd8178d2b35_35 e true = true ∧ found check_5dd8178d2b35_35 e false = false :=
  support_iff check_5dd8178d2b35_35 e
example : tests check_5dd8178d2b35_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十一条（节选）　进行农业技术转让、技术咨询、技术服务和技术承包，当事人各方应当订立合同。
主语或事项与履行记录
-/
def check_f2cfa542b52f_21 : Rule :=
  ⟨"进行农业技术转让、技术咨询、技术服务和技术承包，当事人各方", .subject, "应当订立合同"⟩
theorem rule_f2cfa542b52f_21 (e : Evidence) :
    review check_f2cfa542b52f_21 e = .supports ↔ e.scope check_f2cfa542b52f_21.lead = .yes ∧
      e.subject check_f2cfa542b52f_21.lead = .yes ∧ frameMatches check_f2cfa542b52f_21 e = .yes ∧ e.excepted = .no ∧
      found check_f2cfa542b52f_21 e true = true ∧ found check_f2cfa542b52f_21 e false = false :=
  support_iff check_f2cfa542b52f_21 e
example : tests check_f2cfa542b52f_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五条（节选）　制定法规应当发扬社会主义民主，保障全市人民通过多种途径参与地方立法活动，根据本市具体情况和实际需要，科学合理地规定公民、法人和其他组织的权利与义务、本市国家机关的权力与责任，使制定的法规准确、规范、具体、适用。
主语或事项与履行记录
-/
def check_3808b0159140_5 : Rule :=
  ⟨"制定法规", .subject, "应当发扬社会主义民主，保障全市人民通过多种途径参与地方立法活动，根据本市具体情况和实际需要，科学合理地规定公民、法人和其他组织的权利与义务、本市国家机关的权力与责任，使制定的法规准确、规范、具体、适用"⟩
theorem rule_3808b0159140_5 (e : Evidence) :
    review check_3808b0159140_5 e = .supports ↔ e.scope check_3808b0159140_5.lead = .yes ∧
      e.subject check_3808b0159140_5.lead = .yes ∧ frameMatches check_3808b0159140_5 e = .yes ∧ e.excepted = .no ∧
      found check_3808b0159140_5 e true = true ∧ found check_3808b0159140_5 e false = false :=
  support_iff check_3808b0159140_5 e
example : tests check_3808b0159140_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十六条（节选）　婚丧嫁娶、朋友和家庭聚会、商务活动等需要用餐的，组织者和参加者应当自觉抵制讲排场、比阔气、搞攀比等陋习，节俭办理，适度备餐、点餐，文明、健康用餐。
前件与履行记录
-/
def check_30883d445a01_16 : Rule :=
  ⟨"婚丧嫁娶、朋友和家庭聚会、商务活动等需要用餐的，组织者和参加者", .condition, "应当自觉抵制讲排场、比阔气、搞攀比等陋习，节俭办理，适度备餐、点餐，文明、健康用餐"⟩
theorem rule_30883d445a01_16 (e : Evidence) :
    review check_30883d445a01_16 e = .supports ↔ e.scope check_30883d445a01_16.lead = .yes ∧
      e.subject check_30883d445a01_16.lead = .yes ∧ frameMatches check_30883d445a01_16 e = .yes ∧ e.excepted = .no ∧
      found check_30883d445a01_16 e true = true ∧ found check_30883d445a01_16 e false = false :=
  support_iff check_30883d445a01_16 e
example : tests check_30883d445a01_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十一条（节选）　市、县（市）区人民政府应当在作出房屋征收决定前对拟征收房屋项目的公共利益属性进行论证。
主语或事项与履行记录
-/
def check_71d2fef7b361_11 : Rule :=
  ⟨"市、县（市）区人民政府", .subject, "应当在作出房屋征收决定前对拟征收房屋项目的公共利益属性进行论证"⟩
theorem rule_71d2fef7b361_11 (e : Evidence) :
    review check_71d2fef7b361_11 e = .supports ↔ e.scope check_71d2fef7b361_11.lead = .yes ∧
      e.subject check_71d2fef7b361_11.lead = .yes ∧ frameMatches check_71d2fef7b361_11 e = .yes ∧ e.excepted = .no ∧
      found check_71d2fef7b361_11 e true = true ∧ found check_71d2fef7b361_11 e false = false :=
  support_iff check_71d2fef7b361_11 e
example : tests check_71d2fef7b361_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十条（节选）　被征收房屋的价值，应当由经依法备案的房地产价格评估机构依法评估确定。
主语或事项与履行记录
-/
def check_71d2fef7b361_20 : Rule :=
  ⟨"被征收房屋的价值，", .subject, "应当由经依法备案的房地产价格评估机构依法评估确定"⟩
theorem rule_71d2fef7b361_20 (e : Evidence) :
    review check_71d2fef7b361_20 e = .supports ↔ e.scope check_71d2fef7b361_20.lead = .yes ∧
      e.subject check_71d2fef7b361_20.lead = .yes ∧ frameMatches check_71d2fef7b361_20 e = .yes ∧ e.excepted = .no ∧
      found check_71d2fef7b361_20 e true = true ∧ found check_71d2fef7b361_20 e false = false :=
  support_iff check_71d2fef7b361_20 e
example : tests check_71d2fef7b361_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四十八条（节选）　新建、改建、扩建道路、桥梁、隧道和管线等市政公用工程应当统一规划，同步实施。
主语或事项与履行记录
-/
def check_5152916e18a2_48 : Rule :=
  ⟨"新建、改建、扩建道路、桥梁、隧道和管线等市政公用工程", .subject, "应当统一规划，同步实施"⟩
theorem rule_5152916e18a2_48 (e : Evidence) :
    review check_5152916e18a2_48 e = .supports ↔ e.scope check_5152916e18a2_48.lead = .yes ∧
      e.subject check_5152916e18a2_48.lead = .yes ∧ frameMatches check_5152916e18a2_48 e = .yes ∧ e.excepted = .no ∧
      found check_5152916e18a2_48 e true = true ∧ found check_5152916e18a2_48 e false = false :=
  support_iff check_5152916e18a2_48 e
example : tests check_5152916e18a2_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十八条（节选）　新建建筑配套的供热设施，应当与主体工程同时设计、同时施工、同时验收。
主语或事项与履行记录
-/
def check_50454684dd2d_18 : Rule :=
  ⟨"新建建筑配套的供热设施，", .subject, "应当与主体工程同时设计、同时施工、同时验收"⟩
theorem rule_50454684dd2d_18 (e : Evidence) :
    review check_50454684dd2d_18 e = .supports ↔ e.scope check_50454684dd2d_18.lead = .yes ∧
      e.subject check_50454684dd2d_18.lead = .yes ∧ frameMatches check_50454684dd2d_18 e = .yes ∧ e.excepted = .no ∧
      found check_50454684dd2d_18 e true = true ∧ found check_50454684dd2d_18 e false = false :=
  support_iff check_50454684dd2d_18 e
example : tests check_50454684dd2d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十条（节选）　按照本条例第三十九条规定，申请停止用热的热用户，应当向供热经营企业缴纳供热设施运行基础费。
主语或事项与履行记录
-/
def check_50454684dd2d_40 : Rule :=
  ⟨"按照本条例第三十九条规定，申请停止用热的热用户，", .subject, "应当向供热经营企业缴纳供热设施运行基础费"⟩
theorem rule_50454684dd2d_40 (e : Evidence) :
    review check_50454684dd2d_40 e = .supports ↔ e.scope check_50454684dd2d_40.lead = .yes ∧
      e.subject check_50454684dd2d_40.lead = .yes ∧ frameMatches check_50454684dd2d_40 e = .yes ∧ e.excepted = .no ∧
      found check_50454684dd2d_40 e true = true ∧ found check_50454684dd2d_40 e false = false :=
  support_iff check_50454684dd2d_40 e
example : tests check_50454684dd2d_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十一条（节选）　在民族乡的人民代表大会中，建乡的民族和其他民族，应当有适当比例的代表。
主语或事项与履行记录
-/
def check_0f14257b68c7_11 : Rule :=
  ⟨"在民族乡的人民代表大会中，建乡的民族和其他民族，", .subject, "应当有适当比例的代表"⟩
theorem rule_0f14257b68c7_11 (e : Evidence) :
    review check_0f14257b68c7_11 e = .supports ↔ e.scope check_0f14257b68c7_11.lead = .yes ∧
      e.subject check_0f14257b68c7_11.lead = .yes ∧ frameMatches check_0f14257b68c7_11 e = .yes ∧ e.excepted = .no ∧
      found check_0f14257b68c7_11 e true = true ∧ found check_0f14257b68c7_11 e false = false :=
  support_iff check_0f14257b68c7_11 e
example : tests check_0f14257b68c7_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第九条（节选）　共有房屋，应当由共有人共同申请房屋登记。
主语或事项与履行记录
-/
def check_d00e61dcbfa1_9 : Rule :=
  ⟨"共有房屋，", .subject, "应当由共有人共同申请房屋登记"⟩
theorem rule_d00e61dcbfa1_9 (e : Evidence) :
    review check_d00e61dcbfa1_9 e = .supports ↔ e.scope check_d00e61dcbfa1_9.lead = .yes ∧
      e.subject check_d00e61dcbfa1_9.lead = .yes ∧ frameMatches check_d00e61dcbfa1_9 e = .yes ∧ e.excepted = .no ∧
      found check_d00e61dcbfa1_9 e true = true ∧ found check_d00e61dcbfa1_9 e false = false :=
  support_iff check_d00e61dcbfa1_9 e
example : tests check_d00e61dcbfa1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第八条（节选）　市、县（市）文物主管部门和教育、科技、文化广播电视和旅游等部门，应当协调合作，明确责任，共同做好文物保护的宣传教育工作，增强全社会的文物保护意识。
主语或事项与履行记录
-/
def check_5308d29a92f2_8 : Rule :=
  ⟨"市、县（市）文物主管部门和教育、科技、文化广播电视和旅游等部门，", .subject, "应当协调合作，明确责任，共同做好文物保护的宣传教育工作，增强全社会的文物保护意识"⟩
theorem rule_5308d29a92f2_8 (e : Evidence) :
    review check_5308d29a92f2_8 e = .supports ↔ e.scope check_5308d29a92f2_8.lead = .yes ∧
      e.subject check_5308d29a92f2_8.lead = .yes ∧ frameMatches check_5308d29a92f2_8 e = .yes ∧ e.excepted = .no ∧
      found check_5308d29a92f2_8 e true = true ∧ found check_5308d29a92f2_8 e false = false :=
  support_iff check_5308d29a92f2_8 e
example : tests check_5308d29a92f2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十九条（节选）　旅游主管部门应当会同有关部门、旅游企业，构建多方参与的联合推广机制，组织制定宣传计划，建立旅游宣传网络，开展旅游推介工作，形成旅游推广合力。
主语或事项与履行记录
-/
def check_a355a167776d_19 : Rule :=
  ⟨"旅游主管部门", .subject, "应当会同有关部门、旅游企业，构建多方参与的联合推广机制，组织制定宣传计划，建立旅游宣传网络，开展旅游推介工作，形成旅游推广合力"⟩
theorem rule_a355a167776d_19 (e : Evidence) :
    review check_a355a167776d_19 e = .supports ↔ e.scope check_a355a167776d_19.lead = .yes ∧
      e.subject check_a355a167776d_19.lead = .yes ∧ frameMatches check_a355a167776d_19 e = .yes ∧ e.excepted = .no ∧
      found check_a355a167776d_19 e true = true ∧ found check_a355a167776d_19 e false = false :=
  support_iff check_a355a167776d_19 e
example : tests check_a355a167776d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十四条（节选）　库房应当保持清洁，定期进行除尘，并根据实际情况采取相应的防尘措施。
主语或事项与履行记录
-/
def check_9ee2f44c6a15_24 : Rule :=
  ⟨"库房", .subject, "应当保持清洁，定期进行除尘，并根据实际情况采取相应的防尘措施"⟩
theorem rule_9ee2f44c6a15_24 (e : Evidence) :
    review check_9ee2f44c6a15_24 e = .supports ↔ e.scope check_9ee2f44c6a15_24.lead = .yes ∧
      e.subject check_9ee2f44c6a15_24.lead = .yes ∧ frameMatches check_9ee2f44c6a15_24 e = .yes ∧ e.excepted = .no ∧
      found check_9ee2f44c6a15_24 e true = true ∧ found check_9ee2f44c6a15_24 e false = false :=
  support_iff check_9ee2f44c6a15_24 e
example : tests check_9ee2f44c6a15_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第三十条（节选）　档案搬迁，应当对档案进行清点，并且写出书面记录。
主语或事项与履行记录
-/
def check_9ee2f44c6a15_30 : Rule :=
  ⟨"档案搬迁，", .subject, "应当对档案进行清点，并且写出书面记录"⟩
theorem rule_9ee2f44c6a15_30 (e : Evidence) :
    review check_9ee2f44c6a15_30 e = .supports ↔ e.scope check_9ee2f44c6a15_30.lead = .yes ∧
      e.subject check_9ee2f44c6a15_30.lead = .yes ∧ frameMatches check_9ee2f44c6a15_30 e = .yes ∧ e.excepted = .no ∧
      found check_9ee2f44c6a15_30 e true = true ∧ found check_9ee2f44c6a15_30 e false = false :=
  support_iff check_9ee2f44c6a15_30 e
example : tests check_9ee2f44c6a15_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十条（节选）　市、县（市）区人民政府科技、财政部门应当改革完善财政科技研发经费管理，扩大科研项目经费管理自主权，简化科研经费预算编制，创新财政科研经费投入与支持方式，改进绩效管理和监督检查。
主语或事项与履行记录
-/
def check_61cff7ee9619_20 : Rule :=
  ⟨"市、县（市）区人民政府科技、财政部门", .subject, "应当改革完善财政科技研发经费管理，扩大科研项目经费管理自主权，简化科研经费预算编制，创新财政科研经费投入与支持方式，改进绩效管理和监督检查"⟩
theorem rule_61cff7ee9619_20 (e : Evidence) :
    review check_61cff7ee9619_20 e = .supports ↔ e.scope check_61cff7ee9619_20.lead = .yes ∧
      e.subject check_61cff7ee9619_20.lead = .yes ∧ frameMatches check_61cff7ee9619_20 e = .yes ∧ e.excepted = .no ∧
      found check_61cff7ee9619_20 e true = true ∧ found check_61cff7ee9619_20 e false = false :=
  support_iff check_61cff7ee9619_20 e
example : tests check_61cff7ee9619_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十二条（节选）　市、县（市）区人民政府统计机构应当综合运用随机抽取检查对象、随机选派执法检查人员抽查，以及专项检查、重点检查、实地核查等方式进行统计执法监督检查。
主语或事项与履行记录
-/
def check_b878de13e74a_42 : Rule :=
  ⟨"市、县（市）区人民政府统计机构", .subject, "应当综合运用随机抽取检查对象、随机选派执法检查人员抽查，以及专项检查、重点检查、实地核查等方式进行统计执法监督检查"⟩
theorem rule_b878de13e74a_42 (e : Evidence) :
    review check_b878de13e74a_42 e = .supports ↔ e.scope check_b878de13e74a_42.lead = .yes ∧
      e.subject check_b878de13e74a_42.lead = .yes ∧ frameMatches check_b878de13e74a_42 e = .yes ∧ e.excepted = .no ∧
      found check_b878de13e74a_42 e true = true ∧ found check_b878de13e74a_42 e false = false :=
  support_iff check_b878de13e74a_42 e
example : tests check_b878de13e74a_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十五条（节选）　新建、改建、扩建污水处理厂，应当综合考虑再生水回用，配套建设再生水利用设施。
主语或事项与履行记录
-/
def check_3cc866b87cd9_35 : Rule :=
  ⟨"新建、改建、扩建污水处理厂，", .subject, "应当综合考虑再生水回用，配套建设再生水利用设施"⟩
theorem rule_3cc866b87cd9_35 (e : Evidence) :
    review check_3cc866b87cd9_35 e = .supports ↔ e.scope check_3cc866b87cd9_35.lead = .yes ∧
      e.subject check_3cc866b87cd9_35.lead = .yes ∧ frameMatches check_3cc866b87cd9_35 e = .yes ∧ e.excepted = .no ∧
      found check_3cc866b87cd9_35 e true = true ∧ found check_3cc866b87cd9_35 e false = false :=
  support_iff check_3cc866b87cd9_35 e
example : tests check_3cc866b87cd9_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十三条（节选）　街道办事处应当整合服务资源，设立综合性便民服务机构，发布公共服务事项办理指南，集中办理面向辖区居民和单位的公共服务事项，推广在线服务，优化办理流程，提升服务质量和效能。
主语或事项与履行记录
-/
def check_f05c7bb461dc_13 : Rule :=
  ⟨"街道办事处", .subject, "应当整合服务资源，设立综合性便民服务机构，发布公共服务事项办理指南，集中办理面向辖区居民和单位的公共服务事项，推广在线服务，优化办理流程，提升服务质量和效能"⟩
theorem rule_f05c7bb461dc_13 (e : Evidence) :
    review check_f05c7bb461dc_13 e = .supports ↔ e.scope check_f05c7bb461dc_13.lead = .yes ∧
      e.subject check_f05c7bb461dc_13.lead = .yes ∧ frameMatches check_f05c7bb461dc_13 e = .yes ∧ e.excepted = .no ∧
      found check_f05c7bb461dc_13 e true = true ∧ found check_f05c7bb461dc_13 e false = false :=
  support_iff check_f05c7bb461dc_13 e
example : tests check_f05c7bb461dc_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第三十条（节选）　对汽开区内企业、事业单位引进的汽车经营管理、研发人才和高级技术工人，汽开区管委会应当为其提供生活便利。
主语或事项与履行记录
-/
def check_9a4f77c01dfc_30 : Rule :=
  ⟨"对汽开区内企业、事业单位引进的汽车经营管理、研发人才和高级技术工人，汽开区管委会", .subject, "应当为其提供生活便利"⟩
theorem rule_9a4f77c01dfc_30 (e : Evidence) :
    review check_9a4f77c01dfc_30 e = .supports ↔ e.scope check_9a4f77c01dfc_30.lead = .yes ∧
      e.subject check_9a4f77c01dfc_30.lead = .yes ∧ frameMatches check_9a4f77c01dfc_30 e = .yes ∧ e.excepted = .no ∧
      found check_9a4f77c01dfc_30 e true = true ∧ found check_9a4f77c01dfc_30 e false = false :=
  support_iff check_9a4f77c01dfc_30 e
example : tests check_9a4f77c01dfc_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
