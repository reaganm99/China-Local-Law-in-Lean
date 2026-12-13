import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十五条（节选）　针对同一检查对象的多个检查事项，应当尽可能合并或者纳入跨部门联合抽查范围。
主语或事项与履行记录
-/
def check_8fb5e13079f6_15 : Rule :=
  ⟨"针对同一检查对象的多个检查事项，", .subject, "应当尽可能合并或者纳入跨部门联合抽查范围"⟩
theorem rule_8fb5e13079f6_15 (e : Evidence) :
    review check_8fb5e13079f6_15 e = .supports ↔ e.scope check_8fb5e13079f6_15.lead = .yes ∧
      e.subject check_8fb5e13079f6_15.lead = .yes ∧ frameMatches check_8fb5e13079f6_15 e = .yes ∧ e.excepted = .no ∧
      found check_8fb5e13079f6_15 e true = true ∧ found check_8fb5e13079f6_15 e false = false :=
  support_iff check_8fb5e13079f6_15 e
example : tests check_8fb5e13079f6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十一条（节选）　在世界读书日（4月23日）、孔子诞辰日（9月28日）和其他重要文化节庆日期间，市、县（市、区）人民政府应当开展形式多样的全民阅读推广活动，倡导公民积极参与全民阅读。
办理场合与履行记录
-/
def check_0c6c2b6f14c4_21 : Rule :=
  ⟨"在世界读书日（4月23日）、孔子诞辰日（9月28日）和其他重要文化节庆日期间，市、县（市、区）人民政府", .event, "应当开展形式多样的全民阅读推广活动，倡导公民积极参与全民阅读"⟩
theorem rule_0c6c2b6f14c4_21 (e : Evidence) :
    review check_0c6c2b6f14c4_21 e = .supports ↔ e.scope check_0c6c2b6f14c4_21.lead = .yes ∧
      e.subject check_0c6c2b6f14c4_21.lead = .yes ∧ frameMatches check_0c6c2b6f14c4_21 e = .yes ∧ e.excepted = .no ∧
      found check_0c6c2b6f14c4_21 e true = true ∧ found check_0c6c2b6f14c4_21 e false = false :=
  support_iff check_0c6c2b6f14c4_21 e
example : tests check_0c6c2b6f14c4_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十八条（节选）　市、县（市、区）公共图书馆应当为公众提供良好的阅读环境和便捷高效的阅读服务，免费向公众开放馆藏阅读资源。
主语或事项与履行记录
-/
def check_0c6c2b6f14c4_38 : Rule :=
  ⟨"市、县（市、区）公共图书馆", .subject, "应当为公众提供良好的阅读环境和便捷高效的阅读服务，免费向公众开放馆藏阅读资源"⟩
theorem rule_0c6c2b6f14c4_38 (e : Evidence) :
    review check_0c6c2b6f14c4_38 e = .supports ↔ e.scope check_0c6c2b6f14c4_38.lead = .yes ∧
      e.subject check_0c6c2b6f14c4_38.lead = .yes ∧ frameMatches check_0c6c2b6f14c4_38 e = .yes ∧ e.excepted = .no ∧
      found check_0c6c2b6f14c4_38 e true = true ∧ found check_0c6c2b6f14c4_38 e false = false :=
  support_iff check_0c6c2b6f14c4_38 e
example : tests check_0c6c2b6f14c4_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十条（节选）　市、县（市、区）公共图书馆应当加强与大中专院校图书馆、科研单位图书馆以及其他类型专业图书馆的交流与合作，为全民阅读提供信息共享和阅读查询服务。
主语或事项与履行记录
-/
def check_0c6c2b6f14c4_40 : Rule :=
  ⟨"市、县（市、区）公共图书馆", .subject, "应当加强与大中专院校图书馆、科研单位图书馆以及其他类型专业图书馆的交流与合作，为全民阅读提供信息共享和阅读查询服务"⟩
theorem rule_0c6c2b6f14c4_40 (e : Evidence) :
    review check_0c6c2b6f14c4_40 e = .supports ↔ e.scope check_0c6c2b6f14c4_40.lead = .yes ∧
      e.subject check_0c6c2b6f14c4_40.lead = .yes ∧ frameMatches check_0c6c2b6f14c4_40 e = .yes ∧ e.excepted = .no ∧
      found check_0c6c2b6f14c4_40 e true = true ∧ found check_0c6c2b6f14c4_40 e false = false :=
  support_iff check_0c6c2b6f14c4_40 e
example : tests check_0c6c2b6f14c4_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四条（节选）　制定地方性法规应当避免重复上位法已有的规定。
主语或事项与履行记录
-/
def check_77fa3048e858_4 : Rule :=
  ⟨"制定地方性法规", .subject, "应当避免重复上位法已有的规定"⟩
theorem rule_77fa3048e858_4 (e : Evidence) :
    review check_77fa3048e858_4 e = .supports ↔ e.scope check_77fa3048e858_4.lead = .yes ∧
      e.subject check_77fa3048e858_4.lead = .yes ∧ frameMatches check_77fa3048e858_4 e = .yes ∧ e.excepted = .no ∧
      found check_77fa3048e858_4 e true = true ∧ found check_77fa3048e858_4 e false = false :=
  support_iff check_77fa3048e858_4 e
example : tests check_77fa3048e858_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第七条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任。
主语或事项与履行记录
-/
def check_77fa3048e858_7 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任"⟩
theorem rule_77fa3048e858_7 (e : Evidence) :
    review check_77fa3048e858_7 e = .supports ↔ e.scope check_77fa3048e858_7.lead = .yes ∧
      e.subject check_77fa3048e858_7.lead = .yes ∧ frameMatches check_77fa3048e858_7 e = .yes ∧ e.excepted = .no ∧
      found check_77fa3048e858_7 e true = true ∧ found check_77fa3048e858_7 e false = false :=
  support_iff check_77fa3048e858_7 e
example : tests check_77fa3048e858_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四十五条（节选）　市人民代表大会常务委员会主任会议、市人民政府、各专门委员会提出的地方性法规案，应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_77fa3048e858_45 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民政府、各专门委员会提出的地方性法规案，", .subject, "应当分别经主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_77fa3048e858_45 (e : Evidence) :
    review check_77fa3048e858_45 e = .supports ↔ e.scope check_77fa3048e858_45.lead = .yes ∧
      e.subject check_77fa3048e858_45.lead = .yes ∧ frameMatches check_77fa3048e858_45 e = .yes ∧ e.excepted = .no ∧
      found check_77fa3048e858_45 e true = true ∧ found check_77fa3048e858_45 e false = false :=
  support_iff check_77fa3048e858_45 e
example : tests check_77fa3048e858_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第十一条（节选）　新闻媒体应当积极宣传文明行为，传播文明理念，营造全社会文明和谐的氛围。
主语或事项与履行记录
-/
def check_b4325cb4e769_11 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会文明和谐的氛围"⟩
theorem rule_b4325cb4e769_11 (e : Evidence) :
    review check_b4325cb4e769_11 e = .supports ↔ e.scope check_b4325cb4e769_11.lead = .yes ∧
      e.subject check_b4325cb4e769_11.lead = .yes ∧ frameMatches check_b4325cb4e769_11 e = .yes ∧ e.excepted = .no ∧
      found check_b4325cb4e769_11 e true = true ∧ found check_b4325cb4e769_11 e false = false :=
  support_iff check_b4325cb4e769_11 e
example : tests check_b4325cb4e769_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第十三条（节选）　海岸带范围内，自然形态保持完好、生态功能与资源价值显著的区域应当划为严格保护区。
主语或事项与履行记录
-/
def check_3b89890049c7_13 : Rule :=
  ⟨"海岸带范围内，自然形态保持完好、生态功能与资源价值显著的区域", .subject, "应当划为严格保护区"⟩
theorem rule_3b89890049c7_13 (e : Evidence) :
    review check_3b89890049c7_13 e = .supports ↔ e.scope check_3b89890049c7_13.lead = .yes ∧
      e.subject check_3b89890049c7_13.lead = .yes ∧ frameMatches check_3b89890049c7_13 e = .yes ∧ e.excepted = .no ∧
      found check_3b89890049c7_13 e true = true ∧ found check_3b89890049c7_13 e false = false :=
  support_iff check_3b89890049c7_13 e
example : tests check_3b89890049c7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十三条（节选）　市、沿海区（市）人民政府应当按照依法划定的生态保护红线，对生态功能极重要区域、生态极敏感脆弱区域等海域实行严格保护。
主语或事项与履行记录
-/
def check_e4c982dcb40d_13 : Rule :=
  ⟨"市、沿海区（市）人民政府", .subject, "应当按照依法划定的生态保护红线，对生态功能极重要区域、生态极敏感脆弱区域等海域实行严格保护"⟩
theorem rule_e4c982dcb40d_13 (e : Evidence) :
    review check_e4c982dcb40d_13 e = .supports ↔ e.scope check_e4c982dcb40d_13.lead = .yes ∧
      e.subject check_e4c982dcb40d_13.lead = .yes ∧ frameMatches check_e4c982dcb40d_13 e = .yes ∧ e.excepted = .no ∧
      found check_e4c982dcb40d_13 e true = true ∧ found check_e4c982dcb40d_13 e false = false :=
  support_iff check_e4c982dcb40d_13 e
example : tests check_e4c982dcb40d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十一条（节选）　市、沿海区（市）人民政府应当按照水污染防治有关法律、行政法规的规定，根据入海河流生态环境保护目标，加强入海河流管理，防治污染，增加入海河流生态基流，改善入海河流生态功能，使入海河口的水质符合入海河口生态环境质量要求。
主语或事项与履行记录
-/
def check_e4c982dcb40d_21 : Rule :=
  ⟨"市、沿海区（市）人民政府", .subject, "应当按照水污染防治有关法律、行政法规的规定，根据入海河流生态环境保护目标，加强入海河流管理，防治污染，增加入海河流生态基流，改善入海河流生态功能，使入海河口的水质符合入海河口生态环境质量要求"⟩
theorem rule_e4c982dcb40d_21 (e : Evidence) :
    review check_e4c982dcb40d_21 e = .supports ↔ e.scope check_e4c982dcb40d_21.lead = .yes ∧
      e.subject check_e4c982dcb40d_21.lead = .yes ∧ frameMatches check_e4c982dcb40d_21 e = .yes ∧ e.excepted = .no ∧
      found check_e4c982dcb40d_21 e true = true ∧ found check_e4c982dcb40d_21 e false = false :=
  support_iff check_e4c982dcb40d_21 e
example : tests check_e4c982dcb40d_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第九条（节选）　编制海绵城市专项规划，应当将城市内涝防治标准、可透水地面面积比例、天然水域面积比例、合流制溢流污染控制、年径流总量控制率、生态岸线率、城市水体环境质量、雨水资源化利用等纳入指标体系。
主语或事项与履行记录
-/
def check_dc5d019adc77_9 : Rule :=
  ⟨"编制海绵城市专项规划，", .subject, "应当将城市内涝防治标准、可透水地面面积比例、天然水域面积比例、合流制溢流污染控制、年径流总量控制率、生态岸线率、城市水体环境质量、雨水资源化利用等纳入指标体系"⟩
theorem rule_dc5d019adc77_9 (e : Evidence) :
    review check_dc5d019adc77_9 e = .supports ↔ e.scope check_dc5d019adc77_9.lead = .yes ∧
      e.subject check_dc5d019adc77_9.lead = .yes ∧ frameMatches check_dc5d019adc77_9 e = .yes ∧ e.excepted = .no ∧
      found check_dc5d019adc77_9 e true = true ∧ found check_dc5d019adc77_9 e false = false :=
  support_iff check_dc5d019adc77_9 e
example : tests check_dc5d019adc77_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
