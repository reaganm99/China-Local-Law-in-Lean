import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十三条（节选）　省、片区所在地州（市）对同类事项的支持政策，力度优于自贸试验区的，对特定区域的政策措施，有利于自贸试验区发展的，可以适用于自贸试验区。
条件与规范方向核对
-/
def check_91637a509686_13 : Rule :=
  ⟨"省、片区所在地州（市）对同类事项的支持政策，力度优于自贸试验区的，对特定区域的政策措施，有利于自贸试验区发展", .condition, "", .option, "适用于自贸试验区"⟩
theorem rule_91637a509686_13 (e : Evidence) :
    (review check_91637a509686_13 e = .missing ∨ review check_91637a509686_13 e = .prohibited) ↔
    conflict check_91637a509686_13 e := conflict_iff check_91637a509686_13 e
example : tests check_91637a509686_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十条（节选）　管理专利工作的部门及其工作人员，在处理和调解专利纠纷、查处假冒专利案件时，应当保守当事人的商业秘密。
事项发生阶段核对
-/
def check_8db0bf5a8a17_30 : Rule :=
  ⟨"管理专利工作的部门及其工作人员，在处理和调解专利纠纷、查处假冒专利案件", .during, "", .duty, "保守当事人的商业秘密"⟩
theorem rule_8db0bf5a8a17_30 (e : Evidence) :
    (review check_8db0bf5a8a17_30 e = .missing ∨ review check_8db0bf5a8a17_30 e = .prohibited) ↔
    conflict check_8db0bf5a8a17_30 e := conflict_iff check_8db0bf5a8a17_30 e
example : tests check_8db0bf5a8a17_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十八条（节选）　省人大有关专门委员会、常委会工作机构审议和研究代表议案，需要事先征求有关机关、组织意见的，应当在大会闭会之日起1个月内，将代表议案交由有关机关、组织研究。
条件与规范方向核对
-/
def check_e9109e2158a0_18 : Rule :=
  ⟨"省人大有关专门委员会、常委会工作机构审议和研究代表议案，需要事先征求有关机关、组织意见", .condition, "", .duty, "在大会闭会之日起1个月内，将代表议案交由有关机关、组织研究"⟩
theorem rule_e9109e2158a0_18 (e : Evidence) :
    (review check_e9109e2158a0_18 e = .missing ∨ review check_e9109e2158a0_18 e = .prohibited) ↔
    conflict check_e9109e2158a0_18 e := conflict_iff check_e9109e2158a0_18 e
example : tests check_e9109e2158a0_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十八条（节选）　省人民政府拟提出的地方性法规案，涉及到主管部门之间职责界限不明确，或者意见分歧较大的，省人民政府应当负责协调，形成统一意见或者作出决定后再依法提出地方性法规案。
条件与规范方向核对
-/
def check_97c3cc85b930_18 : Rule :=
  ⟨"省人民政府拟提出的地方性法规案，涉及到主管部门之间职责界限不明确，或者意见分歧较大", .condition, "省人民政府", .duty, "负责协调，形成统一意见或者作出决定后再依法提出地方性法规案"⟩
theorem rule_97c3cc85b930_18 (e : Evidence) :
    (review check_97c3cc85b930_18 e = .missing ∨ review check_97c3cc85b930_18 e = .prohibited) ↔
    conflict check_97c3cc85b930_18 e := conflict_iff check_97c3cc85b930_18 e
example : tests check_97c3cc85b930_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十条（节选）　报请批准的地方性法规和自治条例、单行条例，在列入常务委员会会议议程前，报请机关要求撤回的，可以撤回；
条件与规范方向核对
-/
def check_97c3cc85b930_60 : Rule :=
  ⟨"报请批准的地方性法规和自治条例、单行条例，在列入常务委员会会议议程前，报请机关要求撤回", .condition, "", .option, "撤回"⟩
theorem rule_97c3cc85b930_60 (e : Evidence) :
    (review check_97c3cc85b930_60 e = .missing ∨ review check_97c3cc85b930_60 e = .prohibited) ↔
    conflict check_97c3cc85b930_60 e := conflict_iff check_97c3cc85b930_60 e
example : tests check_97c3cc85b930_60 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十二条（节选）　退休的，提名人应当提请省人大常委会免职。
条件与规范方向核对
-/
def check_07c036b9f43e_22 : Rule :=
  ⟨"退休", .condition, "提名人", .duty, "提请省人大常委会免职"⟩
theorem rule_07c036b9f43e_22 (e : Evidence) :
    (review check_07c036b9f43e_22 e = .missing ∨ review check_07c036b9f43e_22 e = .prohibited) ↔
    conflict check_07c036b9f43e_22 e := conflict_iff check_07c036b9f43e_22 e
example : tests check_07c036b9f43e_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十一条（节选）　省人民代表大会主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过15分钟，第二次不超过10分钟。
条件与规范方向核对
-/
def check_b8a7c30951b7_71 : Rule :=
  ⟨"省人民代表大会主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过15分钟，第二次不超过10分钟"⟩
theorem rule_b8a7c30951b7_71 (e : Evidence) :
    (review check_b8a7c30951b7_71 e = .missing ∨ review check_b8a7c30951b7_71 e = .prohibited) ↔
    conflict check_b8a7c30951b7_71 e := conflict_iff check_b8a7c30951b7_71 e
example : tests check_b8a7c30951b7_71 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十二条（节选）　本条例施行前机关、企业事业单位用户与供电企业已经建立供用电关系，但尚未签订供用电合同的，应当自本条例施行之日起6个月内补签供用电合同；
条件与规范方向核对
-/
def check_84dfb87b5f1a_32 : Rule :=
  ⟨"本条例施行前机关、企业事业单位用户与供电企业已经建立供用电关系，但尚未签订供用电合同", .condition, "", .duty, "自本条例施行之日起6个月内补签供用电合同"⟩
theorem rule_84dfb87b5f1a_32 (e : Evidence) :
    (review check_84dfb87b5f1a_32 e = .missing ∨ review check_84dfb87b5f1a_32 e = .prohibited) ↔
    conflict check_84dfb87b5f1a_32 e := conflict_iff check_84dfb87b5f1a_32 e
example : tests check_84dfb87b5f1a_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十条（节选）　对打击、压制科技发明和其他正当科技活动的，上级主管部门应当视其情节，对直接责任人员给予行政处分。
条件与规范方向核对
-/
def check_7a5747c9611a_50 : Rule :=
  ⟨"对打击、压制科技发明和其他正当科技活动", .condition, "上级主管部门", .duty, "视其情节，对直接责任人员给予行政处分"⟩
theorem rule_7a5747c9611a_50 (e : Evidence) :
    (review check_7a5747c9611a_50 e = .missing ∨ review check_7a5747c9611a_50 e = .prohibited) ↔
    conflict check_7a5747c9611a_50 e := conflict_iff check_7a5747c9611a_50 e
example : tests check_7a5747c9611a_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十八条（节选）　读者逾期未归还所借文献信息的，公共图书馆可以暂停向其提供文献信息借阅服务；
条件与规范方向核对
-/
def check_3da02191aee0_38 : Rule :=
  ⟨"读者逾期未归还所借文献信息", .condition, "公共图书馆", .option, "暂停向其提供文献信息借阅服务"⟩
theorem rule_3da02191aee0_38 (e : Evidence) :
    (review check_3da02191aee0_38 e = .missing ∨ review check_3da02191aee0_38 e = .prohibited) ↔
    conflict check_3da02191aee0_38 e := conflict_iff check_3da02191aee0_38 e
example : tests check_3da02191aee0_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第七条（节选）　农业机械转籍、过户、变更、改装、封存、报废的，其所有者必须到原登记的农机监理机构办理有关手续。
条件与规范方向核对
-/
def check_20cb3e65ad13_7 : Rule :=
  ⟨"农业机械转籍、过户、变更、改装、封存、报废", .condition, "其所有者", .duty, "到原登记的农机监理机构办理有关手续"⟩
theorem rule_20cb3e65ad13_7 (e : Evidence) :
    (review check_20cb3e65ad13_7 e = .missing ∨ review check_20cb3e65ad13_7 e = .prohibited) ↔
    conflict check_20cb3e65ad13_7 e := conflict_iff check_20cb3e65ad13_7 e
example : tests check_20cb3e65ad13_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第五条（节选）　任何机关或者单位违反国家法律、法规和省人民政府有关规定向其集资、收费和摊派的，农业机械所有者、使用者有权拒绝。
条件与规范方向核对
-/
def check_98bcad48424e_5 : Rule :=
  ⟨"任何机关或者单位违反国家法律、法规和省人民政府有关规定向其集资、收费和摊派", .condition, "农业机械所有者、使用者", .right, "拒绝"⟩
theorem rule_98bcad48424e_5 (e : Evidence) :
    (review check_98bcad48424e_5 e = .missing ∨ review check_98bcad48424e_5 e = .prohibited) ↔
    conflict check_98bcad48424e_5 e := conflict_iff check_98bcad48424e_5 e
example : tests check_98bcad48424e_5 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二十二条（节选）　失业人员失业前所在的用人单位与本人户籍不在同一县（市、区）的，本人可以在用人单位所在县（市、区）或者户籍所在县（市、区）之间任选一地领取失业保险金。
条件与规范方向核对
-/
def check_5613db692789_22 : Rule :=
  ⟨"失业人员失业前所在的用人单位与本人户籍不在同一县（市、区）", .condition, "本人", .option, "在用人单位所在县（市、区）或者户籍所在县（市、区）之间任选一地领取失业保险金"⟩
theorem rule_5613db692789_22 (e : Evidence) :
    (review check_5613db692789_22 e = .missing ∨ review check_5613db692789_22 e = .prohibited) ↔
    conflict check_5613db692789_22 e := conflict_iff check_5613db692789_22 e
example : tests check_5613db692789_22 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第三十二条（节选）　农村妇女在结婚、离婚或者丧偶后，户口未迁出的，户籍所在地不得取消其土地承包经营权及其他合法权益；
条件与规范方向核对
-/
def check_8db231baf677_32 : Rule :=
  ⟨"农村妇女在结婚、离婚或者丧偶后，户口未迁出", .condition, "户籍所在地", .ban, "取消其土地承包经营权及其他合法权益"⟩
theorem rule_8db231baf677_32 (e : Evidence) :
    (review check_8db231baf677_32 e = .missing ∨ review check_8db231baf677_32 e = .prohibited) ↔
    conflict check_8db231baf677_32 e := conflict_iff check_8db231baf677_32 e
example : tests check_8db231baf677_32 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十八条（节选）　向边远、贫困及少数民族地区转移技术的，其提取奖金的比例可以高于百分之五十，奖励作出直接贡献的人员。
条件与规范方向核对
-/
def check_082ac1a05497_28 : Rule :=
  ⟨"向边远、贫困及少数民族地区转移技术", .condition, "其提取奖金的比例", .option, "高于百分之五十，奖励作出直接贡献的人员"⟩
theorem rule_082ac1a05497_28 (e : Evidence) :
    (review check_082ac1a05497_28 e = .missing ∨ review check_082ac1a05497_28 e = .prohibited) ↔
    conflict check_082ac1a05497_28 e := conflict_iff check_082ac1a05497_28 e
example : tests check_082ac1a05497_28 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十四条（节选）　捐赠人未明确表示意愿的，捐赠款应当主要用于改善办学条件。
条件与规范方向核对
-/
def check_3235798723b2_14 : Rule :=
  ⟨"捐赠人未明确表示意愿", .condition, "捐赠款", .duty, "主要用于改善办学条件"⟩
theorem rule_3235798723b2_14 (e : Evidence) :
    (review check_3235798723b2_14 e = .missing ∨ review check_3235798723b2_14 e = .prohibited) ↔
    conflict check_3235798723b2_14 e := conflict_iff check_3235798723b2_14 e
example : tests check_3235798723b2_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第十七条（节选）　气象灾害防御工程未经验收或者验收不合格的，主体工程不得投入使用。
条件与规范方向核对
-/
def check_f9edccf1ee61_17 : Rule :=
  ⟨"气象灾害防御工程未经验收或者验收不合格", .condition, "主体工程", .ban, "投入使用"⟩
theorem rule_f9edccf1ee61_17 (e : Evidence) :
    (review check_f9edccf1ee61_17 e = .missing ∨ review check_f9edccf1ee61_17 e = .prohibited) ↔
    conflict check_f9edccf1ee61_17 e := conflict_iff check_f9edccf1ee61_17 e
example : tests check_f9edccf1ee61_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十四条（节选）　水文机构聘用的监测员，经上岗培训合格后，可以协助水文机构开展水位、雨量等水文监测及水质采样、监测设备看护等有关工作。
事项发生阶段核对
-/
def check_233b9ca539c8_24 : Rule :=
  ⟨"水文机构聘用的监测员，经上岗培训合格", .after, "", .option, "协助水文机构开展水位、雨量等水文监测及水质采样、监测设备看护等有关工作"⟩
theorem rule_233b9ca539c8_24 (e : Evidence) :
    (review check_233b9ca539c8_24 e = .missing ∨ review check_233b9ca539c8_24 e = .prohibited) ↔
    conflict check_233b9ca539c8_24 e := conflict_iff check_233b9ca539c8_24 e
example : tests check_233b9ca539c8_24 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十五条（节选）　家庭成员有吸毒行为的，其他家庭成员应当对其教育和制止，配合有关部门帮助其戒除毒瘾。
条件与规范方向核对
-/
def check_0b7bf317dc4a_15 : Rule :=
  ⟨"家庭成员有吸毒行为", .condition, "其他家庭成员", .duty, "对其教育和制止，配合有关部门帮助其戒除毒瘾"⟩
theorem rule_0b7bf317dc4a_15 (e : Evidence) :
    (review check_0b7bf317dc4a_15 e = .missing ∨ review check_0b7bf317dc4a_15 e = .prohibited) ↔
    conflict check_0b7bf317dc4a_15 e := conflict_iff check_0b7bf317dc4a_15 e
example : tests check_0b7bf317dc4a_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十五条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。
条件与规范方向核对
-/
def check_73c3d006b287_25 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "做好相关记录"⟩
theorem rule_73c3d006b287_25 (e : Evidence) :
    (review check_73c3d006b287_25 e = .missing ∨ review check_73c3d006b287_25 e = .prohibited) ↔
    conflict check_73c3d006b287_25 e := conflict_iff check_73c3d006b287_25 e
example : tests check_73c3d006b287_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十二条（节选）　有独立生活能力的成年子女或者其他亲属向老年人要求经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_7f478852bd49_12 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属向老年人要求经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_7f478852bd49_12 (e : Evidence) :
    (review check_7f478852bd49_12 e = .missing ∨ review check_7f478852bd49_12 e = .prohibited) ↔
    conflict check_7f478852bd49_12 e := conflict_iff check_7f478852bd49_12 e
example : tests check_7f478852bd49_12 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第六十五条（节选）　因污染赤水河流域环境、破坏赤水河流域生态造成他人损害的，侵权人应当承担侵权责任。
条件与规范方向核对
-/
def check_b8ffb56a6d1d_65 : Rule :=
  ⟨"因污染赤水河流域环境、破坏赤水河流域生态造成他人损害", .condition, "侵权人", .duty, "承担侵权责任"⟩
theorem rule_b8ffb56a6d1d_65 (e : Evidence) :
    (review check_b8ffb56a6d1d_65 e = .missing ∨ review check_b8ffb56a6d1d_65 e = .prohibited) ↔
    conflict check_b8ffb56a6d1d_65 e := conflict_iff check_b8ffb56a6d1d_65 e
example : tests check_b8ffb56a6d1d_65 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第十四条（节选）　在县（市）人民政府所在地镇规划区（城市规划区）外的农村住房建设在本规定实施前已取得土地审批手续，但尚未取得乡村建设规划许可的，可以补办手续。
条件与规范方向核对
-/
def check_4ed51133e6c5_14 : Rule :=
  ⟨"在县（市）人民政府所在地镇规划区（城市规划区）外的农村住房建设在本规定实施前已取得土地审批手续，但尚未取得乡村建设规划许可", .condition, "", .option, "补办手续"⟩
theorem rule_4ed51133e6c5_14 (e : Evidence) :
    (review check_4ed51133e6c5_14 e = .missing ∨ review check_4ed51133e6c5_14 e = .prohibited) ↔
    conflict check_4ed51133e6c5_14 e := conflict_iff check_4ed51133e6c5_14 e
example : tests check_4ed51133e6c5_14 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十六条（节选）　不开具非税收入票据的，缴款人有权拒绝缴款。
条件与规范方向核对
-/
def check_177328e32259_26 : Rule :=
  ⟨"不开具非税收入票据", .condition, "缴款人", .right, "拒绝缴款"⟩
theorem rule_177328e32259_26 (e : Evidence) :
    (review check_177328e32259_26 e = .missing ∨ review check_177328e32259_26 e = .prohibited) ↔
    conflict check_177328e32259_26 e := conflict_iff check_177328e32259_26 e
example : tests check_177328e32259_26 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
