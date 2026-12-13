import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十条（节选）　申请建设用地使用权抵押登记的，该土地上的房屋等建筑物、构筑物应当一并抵押登记；
条件与规范方向核对
-/
def check_adf5ac18c003_40 : Rule :=
  ⟨"申请建设用地使用权抵押登记", .condition, "该土地上的房屋等建筑物、构筑物", .duty, "一并抵押登记"⟩
theorem rule_adf5ac18c003_40 (e : Evidence) :
    (review check_adf5ac18c003_40 e = .missing ∨ review check_adf5ac18c003_40 e = .prohibited) ↔
    conflict check_adf5ac18c003_40 e := conflict_iff check_adf5ac18c003_40 e
example : tests check_adf5ac18c003_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十一条（节选）　更正登记期间，权利人处分其不动产申请登记的，登记机构应当暂缓办理。
条件与规范方向核对
-/
def check_adf5ac18c003_51 : Rule :=
  ⟨"更正登记期间，权利人处分其不动产申请登记", .condition, "登记机构", .duty, "暂缓办理"⟩
theorem rule_adf5ac18c003_51 (e : Evidence) :
    (review check_adf5ac18c003_51 e = .missing ∨ review check_adf5ac18c003_51 e = .prohibited) ↔
    conflict check_adf5ac18c003_51 e := conflict_iff check_adf5ac18c003_51 e
example : tests check_adf5ac18c003_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十条（节选）　企业年度增长工资的，提供正常劳动的职工工资应当得到增长。
条件与规范方向核对
-/
def check_6678eb062d16_10 : Rule :=
  ⟨"企业年度增长工资", .condition, "提供正常劳动的职工工资", .duty, "得到增长"⟩
theorem rule_6678eb062d16_10 (e : Evidence) :
    (review check_6678eb062d16_10 e = .missing ∨ review check_6678eb062d16_10 e = .prohibited) ↔
    conflict check_6678eb062d16_10 e := conflict_iff check_6678eb062d16_10 e
example : tests check_6678eb062d16_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第二十三条（节选）　本条例施行前已经成立的行业协会，不符合本条例要求的，应当于本条例施行之日起一年内达到本条例规定的要求，并依法申请重新登记。
条件与规范方向核对
-/
def check_67a330f6da48_23 : Rule :=
  ⟨"本条例施行前已经成立的行业协会，不符合本条例要求", .condition, "", .duty, "于本条例施行之日起一年内达到本条例规定的要求，并依法申请重新登记"⟩
theorem rule_67a330f6da48_23 (e : Evidence) :
    (review check_67a330f6da48_23 e = .missing ∨ review check_67a330f6da48_23 e = .prohibited) ↔
    conflict check_67a330f6da48_23 e := conflict_iff check_67a330f6da48_23 e
example : tests check_67a330f6da48_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十四条（节选）　期满需要继续养犬的，养犬人应当在养犬登记证有效期届满前三十日内，持有效的犬只免疫证明和养犬登记证到原登记部门办理延期手续。
条件与规范方向核对
-/
def check_5109e43796b2_14 : Rule :=
  ⟨"期满需要继续养犬", .condition, "养犬人", .duty, "在养犬登记证有效期届满前三十日内，持有效的犬只免疫证明和养犬登记证到原登记部门办理延期手续"⟩
theorem rule_5109e43796b2_14 (e : Evidence) :
    (review check_5109e43796b2_14 e = .missing ∨ review check_5109e43796b2_14 e = .prohibited) ↔
    conflict check_5109e43796b2_14 e := conflict_iff check_5109e43796b2_14 e
example : tests check_5109e43796b2_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十条（节选）　运输管理机构依法进行检查时，发现无出租汽车车辆运营证从事出租经营，或者利用货运、租赁汽车从事客运出租经营，或者异地进行出租经营的，可以中止其运营，并责令其在规定期限内到指定地点接受处理。
条件与规范方向核对
-/
def check_75b813b18933_30 : Rule :=
  ⟨"运输管理机构依法进行检查时，发现无出租汽车车辆运营证从事出租经营，或者利用货运、租赁汽车从事客运出租经营，或者异地进行出租经营", .condition, "", .option, "中止其运营，并责令其在规定期限内到指定地点接受处理"⟩
theorem rule_75b813b18933_30 (e : Evidence) :
    (review check_75b813b18933_30 e = .missing ∨ review check_75b813b18933_30 e = .prohibited) ↔
    conflict check_75b813b18933_30 e := conflict_iff check_75b813b18933_30 e
example : tests check_75b813b18933_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第十三条（节选）　用人单位拒不改正的，市、不设区的市、区总工会可以向同级人民政府有关行政部门递交《工会劳动法律监督建议书》。
条件与规范方向核对
-/
def check_1537a836cdbf_13 : Rule :=
  ⟨"用人单位拒不改正", .condition, "市、不设区的市、区总工会", .option, "向同级人民政府有关行政部门递交《工会劳动法律监督建议书》"⟩
theorem rule_1537a836cdbf_13 (e : Evidence) :
    (review check_1537a836cdbf_13 e = .missing ∨ review check_1537a836cdbf_13 e = .prohibited) ↔
    conflict check_1537a836cdbf_13 e := conflict_iff check_1537a836cdbf_13 e
example : tests check_1537a836cdbf_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第三十条（节选）　建设工程涉及供水、排水、供电、供气、供热、通信、广播电视等地下管线安全的，施工单位应当按照建设单位提出的保护措施和勘测资料，制定相应的安全施工方案，并精心组织施工。
条件与规范方向核对
-/
def check_ba9e1a2068c9_30 : Rule :=
  ⟨"建设工程涉及供水、排水、供电、供气、供热、通信、广播电视等地下管线安全", .condition, "施工单位", .duty, "按照建设单位提出的保护措施和勘测资料，制定相应的安全施工方案，并精心组织施工"⟩
theorem rule_ba9e1a2068c9_30 (e : Evidence) :
    (review check_ba9e1a2068c9_30 e = .missing ∨ review check_ba9e1a2068c9_30 e = .prohibited) ↔
    conflict check_ba9e1a2068c9_30 e := conflict_iff check_ba9e1a2068c9_30 e
example : tests check_ba9e1a2068c9_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六十一条（节选）　人民检察院在履行职责中发现地方人民政府或者负有水生态环境保护监督管理职责的部门、机构违法行使职权或者不作为，给国家造成损失或者损害社会公共利益的，可以依法提起诉讼。
条件与规范方向核对
-/
def check_163d6b0a7b41_61 : Rule :=
  ⟨"人民检察院在履行职责中发现地方人民政府或者负有水生态环境保护监督管理职责的部门、机构违法行使职权或者不作为，给国家造成损失或者损害社会公共利益", .condition, "", .option, "依法提起诉讼"⟩
theorem rule_163d6b0a7b41_61 (e : Evidence) :
    (review check_163d6b0a7b41_61 e = .missing ∨ review check_163d6b0a7b41_61 e = .prohibited) ↔
    conflict check_163d6b0a7b41_61 e := conflict_iff check_163d6b0a7b41_61 e
example : tests check_163d6b0a7b41_61 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十二条（节选）　城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和房屋建设工程，按照燃气专项规划需要配套建设燃气设施的，应当与主体工程同步设计、同步施工、同步竣工验收。
条件与规范方向核对
-/
def check_4034f05c8b82_12 : Rule :=
  ⟨"城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和房屋建设工程，按照燃气专项规划需要配套建设燃气设施", .condition, "", .duty, "与主体工程同步设计、同步施工、同步竣工验收"⟩
theorem rule_4034f05c8b82_12 (e : Evidence) :
    (review check_4034f05c8b82_12 e = .missing ∨ review check_4034f05c8b82_12 e = .prohibited) ↔
    conflict check_4034f05c8b82_12 e := conflict_iff check_4034f05c8b82_12 e
example : tests check_4034f05c8b82_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十七条（节选）　献血者献血后，血站应当依法颁发无偿献血证书，发放献血纪念品或者给予适当补贴。
事项发生阶段核对
-/
def check_9dd445fd9ce9_27 : Rule :=
  ⟨"献血者献血", .after, "血站", .duty, "依法颁发无偿献血证书，发放献血纪念品或者给予适当补贴"⟩
theorem rule_9dd445fd9ce9_27 (e : Evidence) :
    (review check_9dd445fd9ce9_27 e = .missing ∨ review check_9dd445fd9ce9_27 e = .prohibited) ↔
    conflict check_9dd445fd9ce9_27 e := conflict_iff check_9dd445fd9ce9_27 e
example : tests check_9dd445fd9ce9_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第三十六条（节选）　生活垃圾处理单位在接收生活垃圾时，发现不符合分类要求的，可以要求生活垃圾运输单位进行分拣；
条件与规范方向核对
-/
def check_9e42d22ba14c_36 : Rule :=
  ⟨"生活垃圾处理单位在接收生活垃圾时，发现不符合分类要求", .condition, "", .option, "要求生活垃圾运输单位进行分拣"⟩
theorem rule_9e42d22ba14c_36 (e : Evidence) :
    (review check_9e42d22ba14c_36 e = .missing ∨ review check_9e42d22ba14c_36 e = .prohibited) ↔
    conflict check_9e42d22ba14c_36 e := conflict_iff check_9e42d22ba14c_36 e
example : tests check_9e42d22ba14c_36 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十七条（节选）　电梯进行改造的，施工单位应当更换电梯产品标牌，标明改造单位名称、改造日期和改造资质证件编号等相关信息。
条件与规范方向核对
-/
def check_899c1a097606_17 : Rule :=
  ⟨"电梯进行改造", .condition, "施工单位", .duty, "更换电梯产品标牌，标明改造单位名称、改造日期和改造资质证件编号等相关信息"⟩
theorem rule_899c1a097606_17 (e : Evidence) :
    (review check_899c1a097606_17 e = .missing ∨ review check_899c1a097606_17 e = .prohibited) ↔
    conflict check_899c1a097606_17 e := conflict_iff check_899c1a097606_17 e
example : tests check_899c1a097606_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
