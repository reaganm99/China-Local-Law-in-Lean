import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十二条（节选）　司法行政部门、公安机关及乡镇人民政府、街道办事处（社区服务管理机构）应当为服刑人员、羁押人员、戒毒人员和社区矫正对象提供法律等知识读本，组织开展阅读活动。
明确要求的主语或事项与履行记录
-/
def check_7fc973665ef2_22 : Rule :=
  ⟨"司法行政部门、公安机关及乡镇人民政府、街道办事处（社区服务管理机构）", .subject, "应当为服刑人员、羁押人员、戒毒人员和社区矫正对象提供法律等知识读本，组织开展阅读活动"⟩
theorem rule_7fc973665ef2_22 (e : Evidence) :
    review check_7fc973665ef2_22 e = .supports ↔ e.scope check_7fc973665ef2_22.lead = .yes ∧
      e.subject check_7fc973665ef2_22.lead = .yes ∧ frameMatches check_7fc973665ef2_22 e = .yes ∧ e.excepted = .no ∧
      found check_7fc973665ef2_22 e true = true ∧ found check_7fc973665ef2_22 e false = false :=
  support_iff check_7fc973665ef2_22 e
example : tests check_7fc973665ef2_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十二条（节选）　公路的建设工期应当科学合理确定，不受其他因素影响，确保公路建设质量。
明确要求的主语或事项与履行记录
-/
def check_fe13ece2359a_12 : Rule :=
  ⟨"公路的建设工期", .subject, "应当科学合理确定，不受其他因素影响，确保公路建设质量"⟩
theorem rule_fe13ece2359a_12 (e : Evidence) :
    review check_fe13ece2359a_12 e = .supports ↔ e.scope check_fe13ece2359a_12.lead = .yes ∧
      e.subject check_fe13ece2359a_12.lead = .yes ∧ frameMatches check_fe13ece2359a_12 e = .yes ∧ e.excepted = .no ∧
      found check_fe13ece2359a_12 e true = true ∧ found check_fe13ece2359a_12 e false = false :=
  support_iff check_fe13ece2359a_12 e
example : tests check_fe13ece2359a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十四条（节选）　携带犬只出户的，应当按照规定为犬只佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
明确要求的前件与履行记录
-/
def check_77cfc6987009_14 : Rule :=
  ⟨"携带犬只出户的，", .condition, "应当按照规定为犬只佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播"⟩
theorem rule_77cfc6987009_14 (e : Evidence) :
    review check_77cfc6987009_14 e = .supports ↔ e.scope check_77cfc6987009_14.lead = .yes ∧
      e.subject check_77cfc6987009_14.lead = .yes ∧ frameMatches check_77cfc6987009_14 e = .yes ∧ e.excepted = .no ∧
      found check_77cfc6987009_14 e true = true ∧ found check_77cfc6987009_14 e false = false :=
  support_iff check_77cfc6987009_14 e
example : tests check_77cfc6987009_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十五条（节选）　生产经营单位新建、改建、扩建工程项目的安全设施，必须与主体工程同时设计、同时施工、同时投入生产和使用。
明确要求的主语或事项与履行记录
-/
def check_440172a91365_15 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目的安全设施，", .subject, "必须与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_440172a91365_15 (e : Evidence) :
    review check_440172a91365_15 e = .supports ↔ e.scope check_440172a91365_15.lead = .yes ∧
      e.subject check_440172a91365_15.lead = .yes ∧ frameMatches check_440172a91365_15 e = .yes ∧ e.excepted = .no ∧
      found check_440172a91365_15 e true = true ∧ found check_440172a91365_15 e false = false :=
  support_iff check_440172a91365_15 e
example : tests check_440172a91365_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十六条（节选）　依照法律、行政法规的规定，需经其他有关部门审批的，还应当依法办理有关审批手续。
明确要求的前件与履行记录
-/
def check_0b4121f8d584_46 : Rule :=
  ⟨"依照法律、行政法规的规定，需经其他有关部门审批的，还", .condition, "应当依法办理有关审批手续"⟩
theorem rule_0b4121f8d584_46 (e : Evidence) :
    review check_0b4121f8d584_46 e = .supports ↔ e.scope check_0b4121f8d584_46.lead = .yes ∧
      e.subject check_0b4121f8d584_46.lead = .yes ∧ frameMatches check_0b4121f8d584_46 e = .yes ∧ e.excepted = .no ∧
      found check_0b4121f8d584_46 e true = true ∧ found check_0b4121f8d584_46 e false = false :=
  support_iff check_0b4121f8d584_46 e
example : tests check_0b4121f8d584_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十二条（节选）　人员密集场所、可燃物品仓库和生产、储存、装卸易燃易爆危险品的经营管理者应当加强场所的电器产品、电气线路、燃气用具等的日常维护、保养、检测。
明确要求的主语或事项与履行记录
-/
def check_662daf1c56b6_42 : Rule :=
  ⟨"人员密集场所、可燃物品仓库和生产、储存、装卸易燃易爆危险品的经营管理者", .subject, "应当加强场所的电器产品、电气线路、燃气用具等的日常维护、保养、检测"⟩
theorem rule_662daf1c56b6_42 (e : Evidence) :
    review check_662daf1c56b6_42 e = .supports ↔ e.scope check_662daf1c56b6_42.lead = .yes ∧
      e.subject check_662daf1c56b6_42.lead = .yes ∧ frameMatches check_662daf1c56b6_42 e = .yes ∧ e.excepted = .no ∧
      found check_662daf1c56b6_42 e true = true ∧ found check_662daf1c56b6_42 e false = false :=
  support_iff check_662daf1c56b6_42 e
example : tests check_662daf1c56b6_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十三条（节选）　消防救援机构应当与交通运输、生态环境、供水、供电、通信、燃气、医疗急救等有关单位建立灾害事故救援应急协调机制，相互通报灾害信息；
明确要求的主语或事项与履行记录
-/
def check_662daf1c56b6_53 : Rule :=
  ⟨"消防救援机构", .subject, "应当与交通运输、生态环境、供水、供电、通信、燃气、医疗急救等有关单位建立灾害事故救援应急协调机制，相互通报灾害信息"⟩
theorem rule_662daf1c56b6_53 (e : Evidence) :
    review check_662daf1c56b6_53 e = .supports ↔ e.scope check_662daf1c56b6_53.lead = .yes ∧
      e.subject check_662daf1c56b6_53.lead = .yes ∧ frameMatches check_662daf1c56b6_53 e = .yes ∧ e.excepted = .no ∧
      found check_662daf1c56b6_53 e true = true ∧ found check_662daf1c56b6_53 e false = false :=
  support_iff check_662daf1c56b6_53 e
example : tests check_662daf1c56b6_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十四条（节选）　急救病人需要用血的，医疗机构应当先用血，5日内按照本条例第九条第一款、第十条、第十二条的规定补办用血手续。
明确要求的前件与履行记录
-/
def check_fc22918bcd9f_14 : Rule :=
  ⟨"急救病人需要用血的，医疗机构", .condition, "应当先用血，5日内按照本条例第九条第一款、第十条、第十二条的规定补办用血手续"⟩
theorem rule_fc22918bcd9f_14 (e : Evidence) :
    review check_fc22918bcd9f_14 e = .supports ↔ e.scope check_fc22918bcd9f_14.lead = .yes ∧
      e.subject check_fc22918bcd9f_14.lead = .yes ∧ frameMatches check_fc22918bcd9f_14 e = .yes ∧ e.excepted = .no ∧
      found check_fc22918bcd9f_14 e true = true ∧ found check_fc22918bcd9f_14 e false = false :=
  support_iff check_fc22918bcd9f_14 e
example : tests check_fc22918bcd9f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十一条（节选）　地面应当有一定坡度，有废水排放系统；
明确要求的主语或事项与履行记录
-/
def check_801b24a25628_11 : Rule :=
  ⟨"地面", .subject, "应当有一定坡度，有废水排放系统"⟩
theorem rule_801b24a25628_11 (e : Evidence) :
    review check_801b24a25628_11 e = .supports ↔ e.scope check_801b24a25628_11.lead = .yes ∧
      e.subject check_801b24a25628_11.lead = .yes ∧ frameMatches check_801b24a25628_11 e = .yes ∧ e.excepted = .no ∧
      found check_801b24a25628_11 e true = true ∧ found check_801b24a25628_11 e false = false :=
  support_iff check_801b24a25628_11 e
example : tests check_801b24a25628_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十条（节选）　有关部门、组织和人员应当在入学、就业、享受社会保障等方面对戒毒人员给予必要的指导和帮助。
明确要求的主语或事项与履行记录
-/
def check_e776f1680922_30 : Rule :=
  ⟨"有关部门、组织和人员", .subject, "应当在入学、就业、享受社会保障等方面对戒毒人员给予必要的指导和帮助"⟩
theorem rule_e776f1680922_30 (e : Evidence) :
    review check_e776f1680922_30 e = .supports ↔ e.scope check_e776f1680922_30.lead = .yes ∧
      e.subject check_e776f1680922_30.lead = .yes ∧ frameMatches check_e776f1680922_30 e = .yes ∧ e.excepted = .no ∧
      found check_e776f1680922_30 e true = true ∧ found check_e776f1680922_30 e false = false :=
  support_iff check_e776f1680922_30 e
example : tests check_e776f1680922_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第七条（节选）　发展改革、教育、科技、工业和信息化、公安、民政、财政、住房城乡建设、交通运输、商务、文化和旅游、卫生健康、市场监管、广电、国防动员、大数据、生态移民、银保监、消防救援以及通信、电力等部门和单位应当依法在各自职责范围内做好有关自然灾害防治工作。
明确要求的主语或事项与履行记录
-/
def check_46c6e8b741f1_7 : Rule :=
  ⟨"发展改革、教育、科技、工业和信息化、公安、民政、财政、住房城乡建设、交通运输、商务、文化和旅游、卫生健康、市场监管、广电、国防动员、大数据、生态移民、银保监、消防救援以及通信、电力等部门和单位", .subject, "应当依法在各自职责范围内做好有关自然灾害防治工作"⟩
theorem rule_46c6e8b741f1_7 (e : Evidence) :
    review check_46c6e8b741f1_7 e = .supports ↔ e.scope check_46c6e8b741f1_7.lead = .yes ∧
      e.subject check_46c6e8b741f1_7.lead = .yes ∧ frameMatches check_46c6e8b741f1_7 e = .yes ∧ e.excepted = .no ∧
      found check_46c6e8b741f1_7 e true = true ∧ found check_46c6e8b741f1_7 e false = false :=
  support_iff check_46c6e8b741f1_7 e
example : tests check_46c6e8b741f1_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第二十五条（节选）　林区、草原所在地的县级以上人民政府应当组织有关部门依法管控火源，严格野外用火管理，合理选择林种、草种，有计划地组织营造生物防火带，加强火灾监测设施、防火公路、隔离带、大型蓄水池、便捷取水点、通信等基础设施建设，科学防治森林草原火灾。
明确要求的主语或事项与履行记录
-/
def check_46c6e8b741f1_25 : Rule :=
  ⟨"林区、草原所在地的县级以上人民政府", .subject, "应当组织有关部门依法管控火源，严格野外用火管理，合理选择林种、草种，有计划地组织营造生物防火带，加强火灾监测设施、防火公路、隔离带、大型蓄水池、便捷取水点、通信等基础设施建设，科学防治森林草原火灾"⟩
theorem rule_46c6e8b741f1_25 (e : Evidence) :
    review check_46c6e8b741f1_25 e = .supports ↔ e.scope check_46c6e8b741f1_25.lead = .yes ∧
      e.subject check_46c6e8b741f1_25.lead = .yes ∧ frameMatches check_46c6e8b741f1_25 e = .yes ∧ e.excepted = .no ∧
      found check_46c6e8b741f1_25 e true = true ∧ found check_46c6e8b741f1_25 e false = false :=
  support_iff check_46c6e8b741f1_25 e
example : tests check_46c6e8b741f1_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第六十八条（节选）　负有直接责任的人员是国家工作人员的，还应当对其依法给予处分；
明确要求的前件与履行记录
-/
def check_46c6e8b741f1_68 : Rule :=
  ⟨"负有直接责任的人员是国家工作人员的，还", .condition, "应当对其依法给予处分"⟩
theorem rule_46c6e8b741f1_68 (e : Evidence) :
    review check_46c6e8b741f1_68 e = .supports ↔ e.scope check_46c6e8b741f1_68.lead = .yes ∧
      e.subject check_46c6e8b741f1_68.lead = .yes ∧ frameMatches check_46c6e8b741f1_68 e = .yes ∧ e.excepted = .no ∧
      found check_46c6e8b741f1_68 e true = true ∧ found check_46c6e8b741f1_68 e false = false :=
  support_iff check_46c6e8b741f1_68 e
example : tests check_46c6e8b741f1_68 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
