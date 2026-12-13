import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十二条（节选）　跨区、县（市）调动高射炮、火箭发射装置的，应当由区、县（市）人工影响天气主管机构提出申请，经市气象主管机构批准。
条件与规范方向核对
-/
def check_b2d3751c88c0_22 : Rule :=
  ⟨"跨区、县（市）调动高射炮、火箭发射装置", .condition, "", .duty, "由区、县（市）人工影响天气主管机构提出申请，经市气象主管机构批准"⟩
theorem rule_b2d3751c88c0_22 (e : Evidence) :
    (review check_b2d3751c88c0_22 e = .missing ∨ review check_b2d3751c88c0_22 e = .prohibited) ↔
    conflict check_b2d3751c88c0_22 e := conflict_iff check_b2d3751c88c0_22 e
example : tests check_b2d3751c88c0_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十五条（节选）　地方性法规草案涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_bfd4409ecff7_25 : Rule :=
  ⟨"地方性法规草案涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_bfd4409ecff7_25 (e : Evidence) :
    (review check_bfd4409ecff7_25 e = .missing ∨ review check_bfd4409ecff7_25 e = .prohibited) ↔
    conflict check_bfd4409ecff7_25 e := conflict_iff check_bfd4409ecff7_25 e
example : tests check_bfd4409ecff7_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十三条（节选）　向市人民代表大会或者常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_bfd4409ecff7_73 : Rule :=
  ⟨"向市人民代表大会或者常务委员会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_bfd4409ecff7_73 (e : Evidence) :
    (review check_bfd4409ecff7_73 e = .missing ∨ review check_bfd4409ecff7_73 e = .prohibited) ↔
    conflict check_bfd4409ecff7_73 e := conflict_iff check_bfd4409ecff7_73 e
example : tests check_bfd4409ecff7_73 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二十一条（节选）　劳动者与用人单位就拖欠克扣工资、解除或终止劳动合同经济补偿金、赔偿金等涉及个人权益处分案件签订调解协议书，用人单位逾期不履行调解协议的，劳动者可以凭调解协议书依法向当地人民法院申请支付令。
条件与规范方向核对
-/
def check_0827004afcca_21 : Rule :=
  ⟨"劳动者与用人单位就拖欠克扣工资、解除或终止劳动合同经济补偿金、赔偿金等涉及个人权益处分案件签订调解协议书，用人单位逾期不履行调解协议", .condition, "劳动者", .option, "凭调解协议书依法向当地人民法院申请支付令"⟩
theorem rule_0827004afcca_21 (e : Evidence) :
    (review check_0827004afcca_21 e = .missing ∨ review check_0827004afcca_21 e = .prohibited) ↔
    conflict check_0827004afcca_21 e := conflict_iff check_0827004afcca_21 e
example : tests check_0827004afcca_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第七十条（节选）　逾期未改正的，可以拆除。
条件与规范方向核对
-/
def check_74a9f6ad62ef_70 : Rule :=
  ⟨"逾期未改正", .condition, "", .option, "拆除"⟩
theorem rule_74a9f6ad62ef_70 (e : Evidence) :
    (review check_74a9f6ad62ef_70 e = .missing ∨ review check_74a9f6ad62ef_70 e = .prohibited) ↔
    conflict check_74a9f6ad62ef_70 e := conflict_iff check_74a9f6ad62ef_70 e
example : tests check_74a9f6ad62ef_70 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十二条（节选）　本条例实施前已经占压城市排水设施的，占压者应当采取安全防护措施，确保排水设施安全运行。
条件与规范方向核对
-/
def check_36aa82c3d685_22 : Rule :=
  ⟨"本条例实施前已经占压城市排水设施", .condition, "占压者", .duty, "采取安全防护措施，确保排水设施安全运行"⟩
theorem rule_36aa82c3d685_22 (e : Evidence) :
    (review check_36aa82c3d685_22 e = .missing ∨ review check_36aa82c3d685_22 e = .prohibited) ↔
    conflict check_36aa82c3d685_22 e := conflict_iff check_36aa82c3d685_22 e
example : tests check_36aa82c3d685_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第二十七条（节选）　出租汽车在营运时，起讫点至少有一端应当在许可的经营区域内。
事项发生阶段核对
-/
def check_cde91cab2cd8_27 : Rule :=
  ⟨"出租汽车在营运", .during, "起讫点至少有一端", .duty, "在许可的经营区域内"⟩
theorem rule_cde91cab2cd8_27 (e : Evidence) :
    (review check_cde91cab2cd8_27 e = .missing ∨ review check_cde91cab2cd8_27 e = .prohibited) ↔
    conflict check_cde91cab2cd8_27 e := conflict_iff check_cde91cab2cd8_27 e
example : tests check_cde91cab2cd8_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十七条（节选）　房地产经纪服务合同和存量房买卖合同、房屋租赁合同经合同当事人协商解除，或者经人民法院、仲裁机构生效法律文书确认解除、无效或者撤销的，房地产经纪机构应当通过房地产经纪网上管理和服务平台注销合同网签备案。
条件与规范方向核对
-/
def check_149080b38a14_27 : Rule :=
  ⟨"房地产经纪服务合同和存量房买卖合同、房屋租赁合同经合同当事人协商解除，或者经人民法院、仲裁机构生效法律文书确认解除、无效或者撤销", .condition, "房地产经纪机构", .duty, "通过房地产经纪网上管理和服务平台注销合同网签备案"⟩
theorem rule_149080b38a14_27 (e : Evidence) :
    (review check_149080b38a14_27 e = .missing ∨ review check_149080b38a14_27 e = .prohibited) ↔
    conflict check_149080b38a14_27 e := conflict_iff check_149080b38a14_27 e
example : tests check_149080b38a14_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第二十二条（节选）　对确因特殊情况不能由监护人或者其委托的成年人接送，需要使用车辆集中接送的，应当使用按照专用校车国家标准设计和制造的幼儿专用校车，遵守《校车安全管理条例》和本条例校车安全管理规定。
条件与规范方向核对
-/
def check_ed2472ebe6fb_22 : Rule :=
  ⟨"对确因特殊情况不能由监护人或者其委托的成年人接送，需要使用车辆集中接送", .condition, "", .duty, "使用按照专用校车国家标准设计和制造的幼儿专用校车，遵守《校车安全管理条例》和本条例校车安全管理规定"⟩
theorem rule_ed2472ebe6fb_22 (e : Evidence) :
    (review check_ed2472ebe6fb_22 e = .missing ∨ review check_ed2472ebe6fb_22 e = .prohibited) ↔
    conflict check_ed2472ebe6fb_22 e := conflict_iff check_ed2472ebe6fb_22 e
example : tests check_ed2472ebe6fb_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十一条（节选）　允许土葬的公民死亡后，凡本人生前留有遗嘱或者家属自愿实行火化的，任何人不得干涉。
条件与规范方向核对
-/
def check_1b7ca53c8619_11 : Rule :=
  ⟨"允许土葬的公民死亡后，凡本人生前留有遗嘱或者家属自愿实行火化", .condition, "任何人", .ban, "干涉"⟩
theorem rule_1b7ca53c8619_11 (e : Evidence) :
    (review check_1b7ca53c8619_11 e = .missing ∨ review check_1b7ca53c8619_11 e = .prohibited) ↔
    conflict check_1b7ca53c8619_11 e := conflict_iff check_1b7ca53c8619_11 e
example : tests check_1b7ca53c8619_11 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十九条（节选）　需要证人参加听证会作证的，听证陈述人应当将证人的自然情况及联系方式等,在听证会举行的二日前提交听证会组织机构。
条件与规范方向核对
-/
def check_38db80434386_19 : Rule :=
  ⟨"需要证人参加听证会作证", .condition, "听证陈述人", .duty, "将证人的自然情况及联系方式等,在听证会举行的二日前提交听证会组织机构"⟩
theorem rule_38db80434386_19 (e : Evidence) :
    (review check_38db80434386_19 e = .missing ∨ review check_38db80434386_19 e = .prohibited) ↔
    conflict check_38db80434386_19 e := conflict_iff check_38db80434386_19 e
example : tests check_38db80434386_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
