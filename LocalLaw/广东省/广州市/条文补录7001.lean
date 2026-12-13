import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第十一条（节选）　自收到该书面催告之日起一个月内，或者书面催告发出之日起二个月内，专利权人既不撤回警告，也不向人民法院起诉或者请求专利行政主管部门裁决的，被警告人可以请求专利行政主管部门对侵权行为是否成立进行裁决。
条件与规范方向核对
-/
def check_710ef395e3dc_11 : Rule :=
  ⟨"自收到该书面催告之日起一个月内，或者书面催告发出之日起二个月内，专利权人既不撤回警告，也不向人民法院起诉或者请求专利行政主管部门裁决", .condition, "被警告人", .option, "请求专利行政主管部门对侵权行为是否成立进行裁决"⟩
theorem rule_710ef395e3dc_11 (e : Evidence) :
    (review check_710ef395e3dc_11 e = .missing ∨ review check_710ef395e3dc_11 e = .prohibited) ↔
    conflict check_710ef395e3dc_11 e := conflict_iff check_710ef395e3dc_11 e
example : tests check_710ef395e3dc_11 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第二十四条（节选）　需要遴选听证参加人的，应当注重选择持不同意见的听证参加人，保证相关各方都有代表参加并充分表达意见。
条件与规范方向核对
-/
def check_d6ee9170b8fc_24 : Rule :=
  ⟨"需要遴选听证参加人", .condition, "", .duty, "注重选择持不同意见的听证参加人，保证相关各方都有代表参加并充分表达意见"⟩
theorem rule_d6ee9170b8fc_24 (e : Evidence) :
    (review check_d6ee9170b8fc_24 e = .missing ∨ review check_d6ee9170b8fc_24 e = .prohibited) ↔
    conflict check_d6ee9170b8fc_24 e := conflict_iff check_d6ee9170b8fc_24 e
example : tests check_d6ee9170b8fc_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四十一条（节选）　乘客未按规定支付车费或者使用伪造、涂改、过期的乘车票证的，驾驶员可以要求其补交车费。
条件与规范方向核对
-/
def check_ac70a1a9a5c4_41 : Rule :=
  ⟨"乘客未按规定支付车费或者使用伪造、涂改、过期的乘车票证", .condition, "驾驶员", .option, "要求其补交车费"⟩
theorem rule_ac70a1a9a5c4_41 (e : Evidence) :
    (review check_ac70a1a9a5c4_41 e = .missing ∨ review check_ac70a1a9a5c4_41 e = .prohibited) ↔
    conflict check_ac70a1a9a5c4_41 e := conflict_iff check_ac70a1a9a5c4_41 e
example : tests check_ac70a1a9a5c4_41 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十四条（节选）　新建、改建、扩建公园的，建设单位在施工前应当将建设工程初步设计按照《广州市绿化条例》有关绿化工程初步设计的规定办理审批手续。
条件与规范方向核对
-/
def check_7f49e8eb3eca_14 : Rule :=
  ⟨"新建、改建、扩建公园", .condition, "建设单位在施工前", .duty, "将建设工程初步设计按照《广州市绿化条例》有关绿化工程初步设计的规定办理审批手续"⟩
theorem rule_7f49e8eb3eca_14 (e : Evidence) :
    (review check_7f49e8eb3eca_14 e = .missing ∨ review check_7f49e8eb3eca_14 e = .prohibited) ↔
    conflict check_7f49e8eb3eca_14 e := conflict_iff check_7f49e8eb3eca_14 e
example : tests check_7f49e8eb3eca_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十四条（节选）　列入常务委员会会议议程的调整事项较为单一、部分修改或者废止的地方性法规案，各方面意见比较一致，或者遇有紧急情形的，可以经一次常务委员会会议审议后交付表决。
条件与规范方向核对
-/
def check_c864b564e634_34 : Rule :=
  ⟨"列入常务委员会会议议程的调整事项较为单一、部分修改或者废止的地方性法规案，各方面意见比较一致，或者遇有紧急情形", .condition, "", .option, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_c864b564e634_34 (e : Evidence) :
    (review check_c864b564e634_34 e = .missing ∨ review check_c864b564e634_34 e = .prohibited) ↔
    conflict check_c864b564e634_34 e := conflict_iff check_c864b564e634_34 e
example : tests check_c864b564e634_34 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十一条（节选）　因各种事故造成快速路及其附属设施损坏的，责任人应当保护现场，及时报告交通行政主管部门，接受交通行政主管部门的处理。
条件与规范方向核对
-/
def check_2697bb2360ec_11 : Rule :=
  ⟨"因各种事故造成快速路及其附属设施损坏", .condition, "责任人", .duty, "保护现场，及时报告交通行政主管部门，接受交通行政主管部门的处理"⟩
theorem rule_2697bb2360ec_11 (e : Evidence) :
    (review check_2697bb2360ec_11 e = .missing ∨ review check_2697bb2360ec_11 e = .prohibited) ↔
    conflict check_2697bb2360ec_11 e := conflict_iff check_2697bb2360ec_11 e
example : tests check_2697bb2360ec_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第十八条（节选）　物证调取不便的，可以拍摄足以反映证据外形或者内容的照片、录像，并注明情况。
条件与规范方向核对
-/
def check_cc21165aaf13_18 : Rule :=
  ⟨"物证调取不便", .condition, "", .option, "拍摄足以反映证据外形或者内容的照片、录像，并注明情况"⟩
theorem rule_cc21165aaf13_18 (e : Evidence) :
    (review check_cc21165aaf13_18 e = .missing ∨ review check_cc21165aaf13_18 e = .prohibited) ↔
    conflict check_cc21165aaf13_18 e := conflict_iff check_cc21165aaf13_18 e
example : tests check_cc21165aaf13_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十三条（节选）　对城市管理综合执法中的重要专项行动，城市管理综合执法机关需要相关行政机关协助的，相关行政机关应当协助。
条件与规范方向核对
-/
def check_cc21165aaf13_33 : Rule :=
  ⟨"对城市管理综合执法中的重要专项行动，城市管理综合执法机关需要相关行政机关协助", .condition, "相关行政机关", .duty, "协助"⟩
theorem rule_cc21165aaf13_33 (e : Evidence) :
    (review check_cc21165aaf13_33 e = .missing ∨ review check_cc21165aaf13_33 e = .prohibited) ↔
    conflict check_cc21165aaf13_33 e := conflict_iff check_cc21165aaf13_33 e
example : tests check_cc21165aaf13_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第四十九条（节选）　异议登记不当，造成权利人损害的，权利人可以向异议登记的申请人请求赔偿。
条件与规范方向核对
-/
def check_05334fdfe300_49 : Rule :=
  ⟨"异议登记不当，造成权利人损害", .condition, "权利人", .option, "向异议登记的申请人请求赔偿"⟩
theorem rule_05334fdfe300_49 (e : Evidence) :
    (review check_05334fdfe300_49 e = .missing ∨ review check_05334fdfe300_49 e = .prohibited) ↔
    conflict check_05334fdfe300_49 e := conflict_iff check_05334fdfe300_49 e
example : tests check_05334fdfe300_49 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十条（节选）　捐赠财产的价值需要评估的，捐赠人可以与接受捐赠的慈善组织或者开展慈善活动的其他组织协商委托有资质的评估机构进行评估。
条件与规范方向核对
-/
def check_c057acaf272e_20 : Rule :=
  ⟨"捐赠财产的价值需要评估", .condition, "捐赠人", .option, "与接受捐赠的慈善组织或者开展慈善活动的其他组织协商委托有资质的评估机构进行评估"⟩
theorem rule_c057acaf272e_20 (e : Evidence) :
    (review check_c057acaf272e_20 e = .missing ∨ review check_c057acaf272e_20 e = .prohibited) ↔
    conflict check_c057acaf272e_20 e := conflict_iff check_c057acaf272e_20 e
example : tests check_c057acaf272e_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十三条（节选）　市爱国卫生运动委员会接到单位或者个人的举报和投诉后，应当要求相关行政管理部门或者本条例第三条第五款规定的单位、机构及时处理。
事项发生阶段核对
-/
def check_6da637f67460_13 : Rule :=
  ⟨"市爱国卫生运动委员会接到单位或者个人的举报和投诉", .after, "", .duty, "要求相关行政管理部门或者本条例第三条第五款规定的单位、机构及时处理"⟩
theorem rule_6da637f67460_13 (e : Evidence) :
    (review check_6da637f67460_13 e = .missing ∨ review check_6da637f67460_13 e = .prohibited) ↔
    conflict check_6da637f67460_13 e := conflict_iff check_6da637f67460_13 e
example : tests check_6da637f67460_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十一条（节选）　国家举办的学校和其他教育机构，实施义务教育的，应当免收学费、杂费和课本费；
条件与规范方向核对
-/
def check_82e2f0530a7e_11 : Rule :=
  ⟨"国家举办的学校和其他教育机构，实施义务教育", .condition, "", .duty, "免收学费、杂费和课本费"⟩
theorem rule_82e2f0530a7e_11 (e : Evidence) :
    (review check_82e2f0530a7e_11 e = .missing ∨ review check_82e2f0530a7e_11 e = .prohibited) ↔
    conflict check_82e2f0530a7e_11 e := conflict_iff check_82e2f0530a7e_11 e
example : tests check_82e2f0530a7e_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十三条（节选）　违反本条例第四十八条规定，旅行社未履行告知义务，致使旅游者遭受损失的，旅行社应当依法承担民事责任。
条件与规范方向核对
-/
def check_f7b9a5611aae_63 : Rule :=
  ⟨"违反本条例第四十八条规定，旅行社未履行告知义务，致使旅游者遭受损失", .condition, "旅行社", .duty, "依法承担民事责任"⟩
theorem rule_f7b9a5611aae_63 (e : Evidence) :
    (review check_f7b9a5611aae_63 e = .missing ∨ review check_f7b9a5611aae_63 e = .prohibited) ↔
    conflict check_f7b9a5611aae_63 e := conflict_iff check_f7b9a5611aae_63 e
example : tests check_f7b9a5611aae_63 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十八条（节选）　本市户籍的残疾人持残疾人证自主择业的，政府举办的人才市场、劳动力市场应当为其提供免费的职业介绍服务。
条件与规范方向核对
-/
def check_44d37c6babfb_28 : Rule :=
  ⟨"本市户籍的残疾人持残疾人证自主择业", .condition, "政府举办的人才市场、劳动力市场", .duty, "为其提供免费的职业介绍服务"⟩
theorem rule_44d37c6babfb_28 (e : Evidence) :
    (review check_44d37c6babfb_28 e = .missing ∨ review check_44d37c6babfb_28 e = .prohibited) ↔
    conflict check_44d37c6babfb_28 e := conflict_iff check_44d37c6babfb_28 e
example : tests check_44d37c6babfb_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六十三条（节选）　物业买受人无正当理由不接收物业的，物业买受人应当自建设单位通知其办理交付手续的期限届满之次月起，按照物业买卖合同的约定交纳前期物业服务费。
条件与规范方向核对
-/
def check_0297df22a88d_63 : Rule :=
  ⟨"物业买受人无正当理由不接收物业", .condition, "物业买受人", .duty, "自建设单位通知其办理交付手续的期限届满之次月起，按照物业买卖合同的约定交纳前期物业服务费"⟩
theorem rule_0297df22a88d_63 (e : Evidence) :
    (review check_0297df22a88d_63 e = .missing ∨ review check_0297df22a88d_63 e = .prohibited) ↔
    conflict check_0297df22a88d_63 e := conflict_iff check_0297df22a88d_63 e
example : tests check_0297df22a88d_63 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八十七条（节选）　变动建筑主体或者承重结构的，以及超过设计标准或者规范增加楼面荷载的，装饰装修方案应当包括原设计单位或者具有相应资质等级的设计单位提出的设计方案；
条件与规范方向核对
-/
def check_0297df22a88d_87 : Rule :=
  ⟨"变动建筑主体或者承重结构的，以及超过设计标准或者规范增加楼面荷载", .condition, "装饰装修方案", .duty, "包括原设计单位或者具有相应资质等级的设计单位提出的设计方案"⟩
theorem rule_0297df22a88d_87 (e : Evidence) :
    (review check_0297df22a88d_87 e = .missing ∨ review check_0297df22a88d_87 e = .prohibited) ↔
    conflict check_0297df22a88d_87 e := conflict_iff check_0297df22a88d_87 e
example : tests check_0297df22a88d_87 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十九条（节选）　餐饮场所产生的污水排入公共污水设施的，其含油污水应当经隔油、隔渣、油水分离装置进行预处理，符合国家和地方关于污水排入公共污水设施水质有关标准和规定后方可排放。
条件与规范方向核对
-/
def check_daa0d0b27457_19 : Rule :=
  ⟨"餐饮场所产生的污水排入公共污水设施", .condition, "其含油污水", .duty, "经隔油、隔渣、油水分离装置进行预处理，符合国家和地方关于污水排入公共污水设施水质有关标准和规定后方可排放"⟩
theorem rule_daa0d0b27457_19 (e : Evidence) :
    (review check_daa0d0b27457_19 e = .missing ∨ review check_daa0d0b27457_19 e = .prohibited) ↔
    conflict check_daa0d0b27457_19 e := conflict_iff check_daa0d0b27457_19 e
example : tests check_daa0d0b27457_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
