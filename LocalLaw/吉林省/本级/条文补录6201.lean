import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第七十一条（节选）　省人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报和吉林人大网上刊载。
履行时间限定核对
-/
def check_d63fdf5fb53d_71 : Rule :=
  ⟨"省人民代表大会通过的地方性法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当", "在省人民代表大会常务委员会公报和吉林人大网上刊载", .timely, none⟩
theorem rule_d63fdf5fb53d_71 (e : Evidence) :
    review check_d63fdf5fb53d_71 e = .met ↔ fulfilled check_d63fdf5fb53d_71 e :=
  met_iff check_d63fdf5fb53d_71 e
example : tests check_d63fdf5fb53d_71 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十九条（节选）　房屋所有权人转让房屋，应当如实申报成交价格，
履行方式限定核对
-/
def check_3c433f1e91c9_29 : Rule :=
  ⟨"房屋所有权人转让房屋，应当", "申报成交价格", .truthful, none⟩
theorem rule_3c433f1e91c9_29 (e : Evidence) :
    review check_3c433f1e91c9_29 e = .met ↔ fulfilled check_3c433f1e91c9_29 e :=
  met_iff check_3c433f1e91c9_29 e
example : tests check_3c433f1e91c9_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十二条（节选）　集会、游行、示威的负责人向主管机关提出申请后，集会、游行、示威举行前，负责人变更的，原负责人必须立即报告主管机关，
履行时间限定核对
-/
def check_2a25dc7ad2b1_12 : Rule :=
  ⟨"集会、游行、示威的负责人向主管机关提出申请后，集会、游行、示威举行前，负责人变更的，原负责人必须", "报告主管机关", .immediate, none⟩
theorem rule_2a25dc7ad2b1_12 (e : Evidence) :
    review check_2a25dc7ad2b1_12 e = .met ↔ fulfilled check_2a25dc7ad2b1_12 e :=
  met_iff check_2a25dc7ad2b1_12 e
example : tests check_2a25dc7ad2b1_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十四条（节选）　经营休闲渔业的单位和个人，对垂钓场所及其水域的废弃物应当及时清理，
履行时间限定核对
-/
def check_cd30c5ab4628_34 : Rule :=
  ⟨"经营休闲渔业的单位和个人，对垂钓场所及其水域的废弃物应当", "清理", .timely, none⟩
theorem rule_cd30c5ab4628_34 (e : Evidence) :
    review check_cd30c5ab4628_34 e = .met ↔ fulfilled check_cd30c5ab4628_34 e :=
  met_iff check_cd30c5ab4628_34 e
example : tests check_cd30c5ab4628_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十二条（节选）　水处理设备、设施、管网出现故障时，集中式供水单位或者二次供水单位应当及时维修，
履行时间限定核对
-/
def check_b95ea75c776f_22 : Rule :=
  ⟨"水处理设备、设施、管网出现故障时，集中式供水单位或者二次供水单位应当", "维修", .timely, none⟩
theorem rule_b95ea75c776f_22 (e : Evidence) :
    review check_b95ea75c776f_22 e = .met ↔ fulfilled check_b95ea75c776f_22 e :=
  met_iff check_b95ea75c776f_22 e
example : tests check_b95ea75c776f_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十三条（节选）　建设单位在工程竣工验收合格后，应当及时向绿色建筑所有权人、使用权人和其委托的物业服务人移交绿色建筑等级、关键技术指标，
履行时间限定核对
-/
def check_f4c0d6af6ef0_23 : Rule :=
  ⟨"建设单位在工程竣工验收合格后，应当", "向绿色建筑所有权人、使用权人和其委托的物业服务人移交绿色建筑等级、关键技术指标", .timely, none⟩
theorem rule_f4c0d6af6ef0_23 (e : Evidence) :
    review check_f4c0d6af6ef0_23 e = .met ↔ fulfilled check_f4c0d6af6ef0_23 e :=
  met_iff check_f4c0d6af6ef0_23 e
example : tests check_f4c0d6af6ef0_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十三条（节选）　财政部门或者有关部门应当及时查处，
履行时间限定核对
-/
def check_f01f6b2c7517_23 : Rule :=
  ⟨"财政部门或者有关部门应当", "查处", .timely, none⟩
theorem rule_f01f6b2c7517_23 (e : Evidence) :
    review check_f01f6b2c7517_23 e = .met ↔ fulfilled check_f01f6b2c7517_23 e :=
  met_iff check_f01f6b2c7517_23 e
example : tests check_f01f6b2c7517_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三十九条（节选）　政府投资兴办的养老机构，应当优先保障经济困难的孤寡、失能、高龄、独生子女伤残以及独生子女死亡后未再生育或者收养子女等老年人的服务需求。
履行方式限定核对
-/
def check_d20e77ef9e0b_39 : Rule :=
  ⟨"政府投资兴办的养老机构，应当", "保障经济困难的孤寡、失能、高龄、独生子女伤残以及独生子女死亡后未再生育或者收养子女等老年人的服务需求", .priority, none⟩
theorem rule_d20e77ef9e0b_39 (e : Evidence) :
    review check_d20e77ef9e0b_39 e = .met ↔ fulfilled check_d20e77ef9e0b_39 e :=
  met_iff check_d20e77ef9e0b_39 e
example : tests check_d20e77ef9e0b_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十二条（节选）　在紧急防汛期，为了防汛抢险需要，防汛指挥机构有权在其管辖范围内，调用物资、设备、交通运输工具和人力、汛后应当及时归还或者给予适当补偿。
履行时间限定核对
-/
def check_b7f3355d82a7_32 : Rule :=
  ⟨"在紧急防汛期，为了防汛抢险需要，防汛指挥机构有权在其管辖范围内，调用物资、设备、交通运输工具和人力、汛后应当", "归还或者给予适当补偿", .timely, none⟩
theorem rule_b7f3355d82a7_32 (e : Evidence) :
    review check_b7f3355d82a7_32 e = .met ↔ fulfilled check_b7f3355d82a7_32 e :=
  met_iff check_b7f3355d82a7_32 e
example : tests check_b7f3355d82a7_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
