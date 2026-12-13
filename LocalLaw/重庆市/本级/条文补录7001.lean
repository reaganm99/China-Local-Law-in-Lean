import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十条（节选）　在市人民代表大会有关专门委员会会议或者代表团会议上答复的，市人民代表大会有关专门委员会或者代表团应当将答复的情况向主席团报告。
条件与规范方向核对
-/
def check_d51fe30272d4_60 : Rule :=
  ⟨"在市人民代表大会有关专门委员会会议或者代表团会议上答复", .condition, "市人民代表大会有关专门委员会或者代表团", .duty, "将答复的情况向主席团报告"⟩
theorem rule_d51fe30272d4_60 (e : Evidence) :
    (review check_d51fe30272d4_60 e = .missing ∨ review check_d51fe30272d4_60 e = .prohibited) ↔
    conflict check_d51fe30272d4_60 e := conflict_iff check_d51fe30272d4_60 e
example : tests check_d51fe30272d4_60 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十一条（节选）　主席团举行会议时，每人可以就同一议题发言两次，第一次不超过十分钟，第二次不超过五分钟。
事项发生阶段核对
-/
def check_d51fe30272d4_71 : Rule :=
  ⟨"主席团举行会议", .during, "每人", .option, "就同一议题发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_d51fe30272d4_71 (e : Evidence) :
    (review check_d51fe30272d4_71 e = .missing ∨ review check_d51fe30272d4_71 e = .prohibited) ↔
    conflict check_d51fe30272d4_71 e := conflict_iff check_d51fe30272d4_71 e
example : tests check_d51fe30272d4_71 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第三十三条（节选）　输入本市的种用、乳用动物或者输入本市无规定动物疫病区的种用、乳用以外用于继续饲养的动物，以及市内跨区县（自治县）调运输入无规定动物疫病区的用于继续饲养的动物到达目的地后，应当按照国家有关规定进行隔离观察。
事项发生阶段核对
-/
def check_366746c519ba_33 : Rule :=
  ⟨"输入本市的种用、乳用动物或者输入本市无规定动物疫病区的种用、乳用以外用于继续饲养的动物，以及市内跨区县（自治县）调运输入无规定动物疫病区的用于继续饲养的动物到达目的地", .after, "", .duty, "按照国家有关规定进行隔离观察"⟩
theorem rule_366746c519ba_33 (e : Evidence) :
    (review check_366746c519ba_33 e = .missing ∨ review check_366746c519ba_33 e = .prohibited) ↔
    conflict check_366746c519ba_33 e := conflict_iff check_366746c519ba_33 e
example : tests check_366746c519ba_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四十三条（节选）　建设单位未按照合同约定拨付或者结清工程款，致使施工单位拖欠劳动者工资的，人力资源社会保障主管部门可以责令建设单位先行垫付劳动者工资，先行垫付的数额以未结清的工程款为限。
条件与规范方向核对
-/
def check_4a656ddb1a62_43 : Rule :=
  ⟨"建设单位未按照合同约定拨付或者结清工程款，致使施工单位拖欠劳动者工资", .condition, "人力资源社会保障主管部门", .option, "责令建设单位先行垫付劳动者工资，先行垫付的数额以未结清的工程款为限"⟩
theorem rule_4a656ddb1a62_43 (e : Evidence) :
    (review check_4a656ddb1a62_43 e = .missing ∨ review check_4a656ddb1a62_43 e = .prohibited) ↔
    conflict check_4a656ddb1a62_43 e := conflict_iff check_4a656ddb1a62_43 e
example : tests check_4a656ddb1a62_43 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十一条（节选）　连续两次提名未获通过的，届内不得再提名为同一职务的人选。
条件与规范方向核对
-/
def check_d247b3f1c772_21 : Rule :=
  ⟨"连续两次提名未获通过", .condition, "届内", .ban, "再提名为同一职务的人选"⟩
theorem rule_d247b3f1c772_21 (e : Evidence) :
    (review check_d247b3f1c772_21 e = .missing ∨ review check_d247b3f1c772_21 e = .prohibited) ↔
    conflict check_d247b3f1c772_21 e := conflict_iff check_d247b3f1c772_21 e
example : tests check_d247b3f1c772_21 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第六十二条（节选）　赔偿义务机关对查封的场所、设施或者财物，委托保管人进行保管，因保管人或者第三人的原因造成的损失，赔偿义务机关先行赔付后，应当向保管人或者第三人进行追偿。
事项发生阶段核对
-/
def check_c9128369c006_62 : Rule :=
  ⟨"赔偿义务机关对查封的场所、设施或者财物，委托保管人进行保管，因保管人或者第三人的原因造成的损失，赔偿义务机关先行赔付", .after, "", .duty, "向保管人或者第三人进行追偿"⟩
theorem rule_c9128369c006_62 (e : Evidence) :
    (review check_c9128369c006_62 e = .missing ∨ review check_c9128369c006_62 e = .prohibited) ↔
    conflict check_c9128369c006_62 e := conflict_iff check_c9128369c006_62 e
example : tests check_c9128369c006_62 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十条（节选）　在林区采伐林木的，采伐方案中应当有采伐区水土保持措施。
条件与规范方向核对
-/
def check_8216a44c56b8_20 : Rule :=
  ⟨"在林区采伐林木", .condition, "采伐方案中", .duty, "有采伐区水土保持措施"⟩
theorem rule_8216a44c56b8_20 (e : Evidence) :
    (review check_8216a44c56b8_20 e = .missing ∨ review check_8216a44c56b8_20 e = .prohibited) ↔
    conflict check_8216a44c56b8_20 e := conflict_iff check_8216a44c56b8_20 e
example : tests check_8216a44c56b8_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十八条（节选）　企业投资或者与政府合作建设职业学校的建设用地，按照教育用地进行管理，其中符合划拨用地目录的，可以依法通过划拨方式取得。
条件与规范方向核对
-/
def check_7886f47ea6fe_28 : Rule :=
  ⟨"企业投资或者与政府合作建设职业学校的建设用地，按照教育用地进行管理，其中符合划拨用地目录", .condition, "", .option, "依法通过划拨方式取得"⟩
theorem rule_7886f47ea6fe_28 (e : Evidence) :
    (review check_7886f47ea6fe_28 e = .missing ∨ review check_7886f47ea6fe_28 e = .prohibited) ↔
    conflict check_7886f47ea6fe_28 e := conflict_iff check_7886f47ea6fe_28 e
example : tests check_7886f47ea6fe_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十七条（节选）　当事人对城市管理主管部门根据本条例规定作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件与规范方向核对
-/
def check_c13323a40263_57 : Rule :=
  ⟨"当事人对城市管理主管部门根据本条例规定作出的具体行政行为不服", .condition, "", .option, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c13323a40263_57 (e : Evidence) :
    (review check_c13323a40263_57 e = .missing ∨ review check_c13323a40263_57 e = .prohibited) ↔
    conflict check_c13323a40263_57 e := conflict_iff check_c13323a40263_57 e
example : tests check_c13323a40263_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十二条（节选）　发生旅游意外事故，产生旅游事故救援费用的，旅游活动组织者及被救助人应当承担实际产生的救援费用。
条件与规范方向核对
-/
def check_f9de6045d20c_62 : Rule :=
  ⟨"发生旅游意外事故，产生旅游事故救援费用", .condition, "旅游活动组织者及被救助人", .duty, "承担实际产生的救援费用"⟩
theorem rule_f9de6045d20c_62 (e : Evidence) :
    (review check_f9de6045d20c_62 e = .missing ∨ review check_f9de6045d20c_62 e = .prohibited) ↔
    conflict check_f9de6045d20c_62 e := conflict_iff check_f9de6045d20c_62 e
example : tests check_f9de6045d20c_62 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第三十二条（节选）　票数相等，不能确定当选人时，应当就获得票数相等的人再次投票，得票多的当选。
事项发生阶段核对
-/
def check_8932e57a0540_32 : Rule :=
  ⟨"票数相等，不能确定当选人", .during, "", .duty, "就获得票数相等的人再次投票，得票多的当选"⟩
theorem rule_8932e57a0540_32 (e : Evidence) :
    (review check_8932e57a0540_32 e = .missing ∨ review check_8932e57a0540_32 e = .prohibited) ↔
    conflict check_8932e57a0540_32 e := conflict_iff check_8932e57a0540_32 e
example : tests check_8932e57a0540_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十七条（节选）　在撤销村民委员会设置居民委员会的地方，农村集体经济改制未完成的，选举时应当适用本办法规定。
条件与规范方向核对
-/
def check_8932e57a0540_57 : Rule :=
  ⟨"在撤销村民委员会设置居民委员会的地方，农村集体经济改制未完成", .condition, "选举时", .duty, "适用本办法规定"⟩
theorem rule_8932e57a0540_57 (e : Evidence) :
    (review check_8932e57a0540_57 e = .missing ∨ review check_8932e57a0540_57 e = .prohibited) ↔
    conflict check_8932e57a0540_57 e := conflict_iff check_8932e57a0540_57 e
example : tests check_8932e57a0540_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第八条（节选）　土葬区公民、少数民族公民或宗教教职人员死亡后，自愿实行火葬的，他人不得干涉。
条件与规范方向核对
-/
def check_30103694f75a_8 : Rule :=
  ⟨"土葬区公民、少数民族公民或宗教教职人员死亡后，自愿实行火葬", .condition, "他人", .ban, "干涉"⟩
theorem rule_30103694f75a_8 (e : Evidence) :
    (review check_30103694f75a_8 e = .missing ∨ review check_30103694f75a_8 e = .prohibited) ↔
    conflict check_30103694f75a_8 e := conflict_iff check_30103694f75a_8 e
example : tests check_30103694f75a_8 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第六十七条（节选）　企业事业单位和其他生产经营者拒不履行市、区县（自治县）人民政府或者生态环境主管部门作出的责令停产、停业、关闭或者停产整治决定，继续违法生产的，市、区县（自治县）人民政府可以作出停止或者限制向违法企业事业单位和其他生产经营者供应生产所需水、电的决定。
条件与规范方向核对
-/
def check_a2ce1adef102_67 : Rule :=
  ⟨"企业事业单位和其他生产经营者拒不履行市、区县（自治县）人民政府或者生态环境主管部门作出的责令停产、停业、关闭或者停产整治决定，继续违法生产", .condition, "市、区县（自治县）人民政府", .option, "作出停止或者限制向违法企业事业单位和其他生产经营者供应生产所需水、电的决定"⟩
theorem rule_a2ce1adef102_67 (e : Evidence) :
    (review check_a2ce1adef102_67 e = .missing ∨ review check_a2ce1adef102_67 e = .prohibited) ↔
    conflict check_a2ce1adef102_67 e := conflict_iff check_a2ce1adef102_67 e
example : tests check_a2ce1adef102_67 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十条（节选）　实行保修的商品，在保修期内没有保修点或者保修点已经撤销的，商品的销售者应当负责修理、更换或者退货。
条件与规范方向核对
-/
def check_04601ef9c3f2_20 : Rule :=
  ⟨"实行保修的商品，在保修期内没有保修点或者保修点已经撤销", .condition, "商品的销售者", .duty, "负责修理、更换或者退货"⟩
theorem rule_04601ef9c3f2_20 (e : Evidence) :
    (review check_04601ef9c3f2_20 e = .missing ∨ review check_04601ef9c3f2_20 e = .prohibited) ↔
    conflict check_04601ef9c3f2_20 e := conflict_iff check_04601ef9c3f2_20 e
example : tests check_04601ef9c3f2_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十一条（节选）　商品质量不合格，使消费者权益受到损害的，销售者应当赔偿。
条件与规范方向核对
-/
def check_04601ef9c3f2_41 : Rule :=
  ⟨"商品质量不合格，使消费者权益受到损害", .condition, "销售者", .duty, "赔偿"⟩
theorem rule_04601ef9c3f2_41 (e : Evidence) :
    (review check_04601ef9c3f2_41 e = .missing ∨ review check_04601ef9c3f2_41 e = .prohibited) ↔
    conflict check_04601ef9c3f2_41 e := conflict_iff check_04601ef9c3f2_41 e
example : tests check_04601ef9c3f2_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十六条（节选）　违反本条例第三十一条第二项至第四项规定，构成违约的，应当承担违约责任。
条件与规范方向核对
-/
def check_04601ef9c3f2_46 : Rule :=
  ⟨"违反本条例第三十一条第二项至第四项规定，构成违约", .condition, "", .duty, "承担违约责任"⟩
theorem rule_04601ef9c3f2_46 (e : Evidence) :
    (review check_04601ef9c3f2_46 e = .missing ∨ review check_04601ef9c3f2_46 e = .prohibited) ↔
    conflict check_04601ef9c3f2_46 e := conflict_iff check_04601ef9c3f2_46 e
example : tests check_04601ef9c3f2_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十七条（节选）　违反本条例规定，提供的商品或者服务造成受害者精神损害的，应当给予赔偿。
条件与规范方向核对
-/
def check_04601ef9c3f2_47 : Rule :=
  ⟨"违反本条例规定，提供的商品或者服务造成受害者精神损害", .condition, "", .duty, "给予赔偿"⟩
theorem rule_04601ef9c3f2_47 (e : Evidence) :
    (review check_04601ef9c3f2_47 e = .missing ∨ review check_04601ef9c3f2_47 e = .prohibited) ↔
    conflict check_04601ef9c3f2_47 e := conflict_iff check_04601ef9c3f2_47 e
example : tests check_04601ef9c3f2_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十三条（节选）　有关部门未处理的，市和区县（自治县）爱卫会有权督促该部门依法处理；
条件与规范方向核对
-/
def check_bd80839530a4_33 : Rule :=
  ⟨"有关部门未处理", .condition, "市和区县（自治县）爱卫会", .right, "督促该部门依法处理"⟩
theorem rule_bd80839530a4_33 (e : Evidence) :
    (review check_bd80839530a4_33 e = .missing ∨ review check_bd80839530a4_33 e = .prohibited) ↔
    conflict check_bd80839530a4_33 e := conflict_iff check_bd80839530a4_33 e
example : tests check_bd80839530a4_33 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十八条（节选）　收费单位在实施收费行为时，未出示收费许可证，或未开具市以上财政部门统一制发的收费票据的，企业可以拒缴。
条件与规范方向核对
-/
def check_e2af3ded93f5_18 : Rule :=
  ⟨"收费单位在实施收费行为时，未出示收费许可证，或未开具市以上财政部门统一制发的收费票据", .condition, "企业", .option, "拒缴"⟩
theorem rule_e2af3ded93f5_18 (e : Evidence) :
    (review check_e2af3ded93f5_18 e = .missing ∨ review check_e2af3ded93f5_18 e = .prohibited) ↔
    conflict check_e2af3ded93f5_18 e := conflict_iff check_e2af3ded93f5_18 e
example : tests check_e2af3ded93f5_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
