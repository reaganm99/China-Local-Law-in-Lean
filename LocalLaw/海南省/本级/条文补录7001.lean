import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第六条（节选）　其产品质量责任属于生产者、供货者或者储运者的，销售者有权向有关责任方索赔。
条件与规范方向核对
-/
def check_817c99c75cae_6 : Rule :=
  ⟨"其产品质量责任属于生产者、供货者或者储运者", .condition, "销售者", .right, "向有关责任方索赔"⟩
theorem rule_817c99c75cae_6 (e : Evidence) :
    (review check_817c99c75cae_6 e = .missing ∨ review check_817c99c75cae_6 e = .prohibited) ↔
    conflict check_817c99c75cae_6 e := conflict_iff check_817c99c75cae_6 e
example : tests check_817c99c75cae_6 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十四条（节选）　列入省人大常委会会议议程的任免案，在交付表决前，提请机关要求撤回的，应当说明理由，经省人大常委会主任会议同意，对该任免案的审议即行终止。
条件与规范方向核对
-/
def check_172da9795a45_14 : Rule :=
  ⟨"列入省人大常委会会议议程的任免案，在交付表决前，提请机关要求撤回", .condition, "", .duty, "说明理由，经省人大常委会主任会议同意，对该任免案的审议即行终止"⟩
theorem rule_172da9795a45_14 (e : Evidence) :
    (review check_172da9795a45_14 e = .missing ∨ review check_172da9795a45_14 e = .prohibited) ↔
    conflict check_172da9795a45_14 e := conflict_iff check_172da9795a45_14 e
example : tests check_172da9795a45_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十七条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每次会议每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_0b5ffb63b6d9_57 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每次会议每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_0b5ffb63b6d9_57 (e : Evidence) :
    (review check_0b5ffb63b6d9_57 e = .missing ∨ review check_0b5ffb63b6d9_57 e = .prohibited) ↔
    conflict check_0b5ffb63b6d9_57 e := conflict_iff check_0b5ffb63b6d9_57 e
example : tests check_0b5ffb63b6d9_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第四条（节选）　提倡公民举报使用真实姓名、单位和住址，不愿使用自己姓名、单位和住址的，接受或者受理举报机关应当尊重举报人的意愿。
条件与规范方向核对
-/
def check_70956bc8fbc7_4 : Rule :=
  ⟨"提倡公民举报使用真实姓名、单位和住址，不愿使用自己姓名、单位和住址", .condition, "接受或者受理举报机关", .duty, "尊重举报人的意愿"⟩
theorem rule_70956bc8fbc7_4 (e : Evidence) :
    (review check_70956bc8fbc7_4 e = .missing ∨ review check_70956bc8fbc7_4 e = .prohibited) ↔
    conflict check_70956bc8fbc7_4 e := conflict_iff check_70956bc8fbc7_4 e
example : tests check_70956bc8fbc7_4 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十一条（节选）　新建、改建公路时，公路附属设施、公路客运站点应当与公路同步规划，逐步实现同步设计、同步建设。
事项发生阶段核对
-/
def check_d41770e9370c_11 : Rule :=
  ⟨"新建、改建公路", .during, "公路附属设施、公路客运站点", .duty, "与公路同步规划，逐步实现同步设计、同步建设"⟩
theorem rule_d41770e9370c_11 (e : Evidence) :
    (review check_d41770e9370c_11 e = .missing ∨ review check_d41770e9370c_11 e = .prohibited) ↔
    conflict check_d41770e9370c_11 e := conflict_iff check_d41770e9370c_11 e
example : tests check_d41770e9370c_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三十八条（节选）　养老机构违反法律、法规规定，侵害入住老年人合法权益的，受侵害的老年人或者其家属可以要求有关行政主管部门依法处理或者依法向人民法院提起诉讼。
条件与规范方向核对
-/
def check_0d894aa28dd8_38 : Rule :=
  ⟨"养老机构违反法律、法规规定，侵害入住老年人合法权益", .condition, "受侵害的老年人或者其家属", .option, "要求有关行政主管部门依法处理或者依法向人民法院提起诉讼"⟩
theorem rule_0d894aa28dd8_38 (e : Evidence) :
    (review check_0d894aa28dd8_38 e = .missing ∨ review check_0d894aa28dd8_38 e = .prohibited) ↔
    conflict check_0d894aa28dd8_38 e := conflict_iff check_0d894aa28dd8_38 e
example : tests check_0d894aa28dd8_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十九条（节选）　未列入非主要农作物登记目录、经人工选育或者发现并经过改良的非主要农作物新品种，符合特异性、一致性、稳定性要求的，品种选育单位或者个人可以向省人民政府农业农村主管部门申请认定。
条件与规范方向核对
-/
def check_d9e6a14006ed_19 : Rule :=
  ⟨"未列入非主要农作物登记目录、经人工选育或者发现并经过改良的非主要农作物新品种，符合特异性、一致性、稳定性要求", .condition, "品种选育单位或者个人", .option, "向省人民政府农业农村主管部门申请认定"⟩
theorem rule_d9e6a14006ed_19 (e : Evidence) :
    (review check_d9e6a14006ed_19 e = .missing ∨ review check_d9e6a14006ed_19 e = .prohibited) ↔
    conflict check_d9e6a14006ed_19 e := conflict_iff check_d9e6a14006ed_19 e
example : tests check_d9e6a14006ed_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十八条（节选）　省人大常委会会议第一次审议地方性法规案时，提案人应当向全体会议作说明。
事项发生阶段核对
-/
def check_f96c7ddec92d_38 : Rule :=
  ⟨"省人大常委会会议第一次审议地方性法规案", .during, "提案人", .duty, "向全体会议作说明"⟩
theorem rule_f96c7ddec92d_38 (e : Evidence) :
    (review check_f96c7ddec92d_38 e = .missing ∨ review check_f96c7ddec92d_38 e = .prohibited) ↔
    conflict check_f96c7ddec92d_38 e := conflict_iff check_f96c7ddec92d_38 e
example : tests check_f96c7ddec92d_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十七条（节选）　补选出缺的代表时，代表候选人的名额应当多于或者等于应选代表的名额。
事项发生阶段核对
-/
def check_0c99e12c1a6d_57 : Rule :=
  ⟨"补选出缺的代表", .during, "代表候选人的名额", .duty, "多于或者等于应选代表的名额"⟩
theorem rule_0c99e12c1a6d_57 (e : Evidence) :
    (review check_0c99e12c1a6d_57 e = .missing ∨ review check_0c99e12c1a6d_57 e = .prohibited) ↔
    conflict check_0c99e12c1a6d_57 e := conflict_iff check_0c99e12c1a6d_57 e
example : tests check_0c99e12c1a6d_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十二条（节选）　符合分户建房规定而尚未分户的农村集体经济组织成员，确定土地权属时，其现有的宅基地没有超过分户后建房用地合计面积标准的，可以按照现有宅基地面积确定集体土地建设用地使用权。
条件与规范方向核对
-/
def check_21ef2179a007_22 : Rule :=
  ⟨"符合分户建房规定而尚未分户的农村集体经济组织成员，确定土地权属时，其现有的宅基地没有超过分户后建房用地合计面积标准", .condition, "", .option, "按照现有宅基地面积确定集体土地建设用地使用权"⟩
theorem rule_21ef2179a007_22 (e : Evidence) :
    (review check_21ef2179a007_22 e = .missing ∨ review check_21ef2179a007_22 e = .prohibited) ↔
    conflict check_21ef2179a007_22 e := conflict_iff check_21ef2179a007_22 e
example : tests check_21ef2179a007_22 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十二条（节选）　人大常委会组成人员审议专项工作报告时，应当客观公正地进行评价，提出解决问题的意见和建议。
事项发生阶段核对
-/
def check_2bb9efee1002_12 : Rule :=
  ⟨"人大常委会组成人员审议专项工作报告", .during, "", .duty, "客观公正地进行评价，提出解决问题的意见和建议"⟩
theorem rule_2bb9efee1002_12 (e : Evidence) :
    (review check_2bb9efee1002_12 e = .missing ∨ review check_2bb9efee1002_12 e = .prohibited) ↔
    conflict check_2bb9efee1002_12 e := conflict_iff check_2bb9efee1002_12 e
example : tests check_2bb9efee1002_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第九条（节选）　老字号牌匾，手书招牌使用繁体字和异体字的，应当在适当位置设置使用规范汉字的副牌。
条件与规范方向核对
-/
def check_93a2bf78f879_9 : Rule :=
  ⟨"老字号牌匾，手书招牌使用繁体字和异体字", .condition, "", .duty, "在适当位置设置使用规范汉字的副牌"⟩
theorem rule_93a2bf78f879_9 (e : Evidence) :
    (review check_93a2bf78f879_9 e = .missing ∨ review check_93a2bf78f879_9 e = .prohibited) ↔
    conflict check_93a2bf78f879_9 e := conflict_iff check_93a2bf78f879_9 e
example : tests check_93a2bf78f879_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十四条（节选）　未成年人的父母或者其他监护人依法委托他人代为照护未成年人的，应当综合考虑被委托人的道德品质、家庭状况、身心健康状况、与未成年人生活情感上的联系等情况，听取有表达意愿能力未成年人的意见，并与被委托人共同履行家庭教育责任。
条件与规范方向核对
-/
def check_99cf8c9b3150_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人依法委托他人代为照护未成年人", .condition, "", .duty, "综合考虑被委托人的道德品质、家庭状况、身心健康状况、与未成年人生活情感上的联系等情况，听取有表达意愿能力未成年人的意见，并与被委托人共同履行家庭教育责任"⟩
theorem rule_99cf8c9b3150_14 (e : Evidence) :
    (review check_99cf8c9b3150_14 e = .missing ∨ review check_99cf8c9b3150_14 e = .prohibited) ↔
    conflict check_99cf8c9b3150_14 e := conflict_iff check_99cf8c9b3150_14 e
example : tests check_99cf8c9b3150_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第十七条（节选）　项目经审批、核准或者备案后，投资人应当将就业岗位预测情况提供给所在地人力资源社会保障行政部门。
事项发生阶段核对
-/
def check_b63f335a2243_17 : Rule :=
  ⟨"项目经审批、核准或者备案", .after, "投资人", .duty, "将就业岗位预测情况提供给所在地人力资源社会保障行政部门"⟩
theorem rule_b63f335a2243_17 (e : Evidence) :
    (review check_b63f335a2243_17 e = .missing ∨ review check_b63f335a2243_17 e = .prohibited) ↔
    conflict check_b63f335a2243_17 e := conflict_iff check_b63f335a2243_17 e
example : tests check_b63f335a2243_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十一条（节选）　超过付款期限的，采购人应当按合同约定承担违约责任。
条件与规范方向核对
-/
def check_fcd4a79e07d1_31 : Rule :=
  ⟨"超过付款期限", .condition, "采购人", .duty, "按合同约定承担违约责任"⟩
theorem rule_fcd4a79e07d1_31 (e : Evidence) :
    (review check_fcd4a79e07d1_31 e = .missing ∨ review check_fcd4a79e07d1_31 e = .prohibited) ↔
    conflict check_fcd4a79e07d1_31 e := conflict_iff check_fcd4a79e07d1_31 e
example : tests check_fcd4a79e07d1_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第十一条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_facf029d0343_11 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_facf029d0343_11 (e : Evidence) :
    (review check_facf029d0343_11 e = .missing ∨ review check_facf029d0343_11 e = .prohibited) ↔
    conflict check_facf029d0343_11 e := conflict_iff check_facf029d0343_11 e
example : tests check_facf029d0343_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十二条（节选）　对违法设立政府非税收入项目、扩大执收范围、提高执收标准、改变执收期限以及违法使用票据执收政府非税收入的，缴款人有权拒绝缴纳并向有关监督管理部门举报。
条件与规范方向核对
-/
def check_0c926f0b3f59_12 : Rule :=
  ⟨"对违法设立政府非税收入项目、扩大执收范围、提高执收标准、改变执收期限以及违法使用票据执收政府非税收入", .condition, "缴款人", .right, "拒绝缴纳并向有关监督管理部门举报"⟩
theorem rule_0c926f0b3f59_12 (e : Evidence) :
    (review check_0c926f0b3f59_12 e = .missing ∨ review check_0c926f0b3f59_12 e = .prohibited) ↔
    conflict check_0c926f0b3f59_12 e := conflict_iff check_0c926f0b3f59_12 e
example : tests check_0c926f0b3f59_12 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十条（节选）　县级以上红十字会在处分上级红十字会下拨的捐赠款物时，需要调剂救灾救助物资或者需要处分剩余款物的，应当征得捐赠者同意并报请下拨捐赠款物的红十字会批准。
条件与规范方向核对
-/
def check_71b23470f524_20 : Rule :=
  ⟨"县级以上红十字会在处分上级红十字会下拨的捐赠款物时，需要调剂救灾救助物资或者需要处分剩余款物", .condition, "", .duty, "征得捐赠者同意并报请下拨捐赠款物的红十字会批准"⟩
theorem rule_71b23470f524_20 (e : Evidence) :
    (review check_71b23470f524_20 e = .missing ∨ review check_71b23470f524_20 e = .prohibited) ↔
    conflict check_71b23470f524_20 e := conflict_iff check_71b23470f524_20 e
example : tests check_71b23470f524_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十三条（节选）　本条例施行前已经设立的省级和市县级自然保护区，尚未组建自然保护区管理机构和编制总体规划的，应当自本条例施行之日起一年内完成机构组建和规划编制。
条件与规范方向核对
-/
def check_91fccf5c65b4_53 : Rule :=
  ⟨"本条例施行前已经设立的省级和市县级自然保护区，尚未组建自然保护区管理机构和编制总体规划", .condition, "", .duty, "自本条例施行之日起一年内完成机构组建和规划编制"⟩
theorem rule_91fccf5c65b4_53 (e : Evidence) :
    (review check_91fccf5c65b4_53 e = .missing ∨ review check_91fccf5c65b4_53 e = .prohibited) ↔
    conflict check_91fccf5c65b4_53 e := conflict_iff check_91fccf5c65b4_53 e
example : tests check_91fccf5c65b4_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三十二条（节选）　以商业特许经营方式经营快递业务的，特许人与被特许人应当以书面形式订立特许经营合同。
条件与规范方向核对
-/
def check_54f7ec134c97_32 : Rule :=
  ⟨"以商业特许经营方式经营快递业务", .condition, "特许人与被特许人", .duty, "以书面形式订立特许经营合同"⟩
theorem rule_54f7ec134c97_32 (e : Evidence) :
    (review check_54f7ec134c97_32 e = .missing ∨ review check_54f7ec134c97_32 e = .prohibited) ↔
    conflict check_54f7ec134c97_32 e := conflict_iff check_54f7ec134c97_32 e
example : tests check_54f7ec134c97_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第九条（节选）　女职工人数占用人单位职工总人数10％以上（含10％）的，职工方协商代表中应当有女代表。
条件与规范方向核对
-/
def check_c4ae13643224_9 : Rule :=
  ⟨"女职工人数占用人单位职工总人数10％以上（含10％）", .condition, "职工方协商代表中", .duty, "有女代表"⟩
theorem rule_c4ae13643224_9 (e : Evidence) :
    (review check_c4ae13643224_9 e = .missing ∨ review check_c4ae13643224_9 e = .prohibited) ↔
    conflict check_c4ae13643224_9 e := conflict_iff check_c4ae13643224_9 e
example : tests check_c4ae13643224_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
