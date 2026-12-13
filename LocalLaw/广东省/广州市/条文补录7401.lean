import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三条（节选）　市其他相关部门和相关区人民政府，按照各自职责加强协同配合，
明列依据与办理记录核对
-/
def check_30f6a0731878_3 : Rule :=
  ⟨"市其他相关部门和相关区人民政府，", .record, .division, "按照各自职责", "加强协同配合"⟩
theorem rule_30f6a0731878_3 (e : Evidence) :
    review check_30f6a0731878_3 e = .matched ↔ confirmed check_30f6a0731878_3 e :=
  matched_iff check_30f6a0731878_3 e
example : tests check_30f6a0731878_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二条（节选）　知识城的范围按照法定程序确定。
明列依据与办理记录核对
-/
def check_49c462488d24_2 : Rule :=
  ⟨"知识城的范围", .record, .process, "按照法定程序", "确定"⟩
theorem rule_49c462488d24_2 (e : Evidence) :
    review check_49c462488d24_2 e = .matched ↔ confirmed check_49c462488d24_2 e :=
  matched_iff check_49c462488d24_2 e
example : tests check_49c462488d24_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十四条（节选）　用人单位招聘境外人才，按照国家、省、市有关规定执行。
明列依据与办理记录核对
-/
def check_ae28ce52073e_14 : Rule :=
  ⟨"用人单位招聘境外人才，", .record, .rule, "按照国家、省、市有关规定", "执行"⟩
theorem rule_ae28ce52073e_14 (e : Evidence) :
    review check_ae28ce52073e_14 e = .matched ↔ confirmed check_ae28ce52073e_14 e :=
  matched_iff check_ae28ce52073e_14 e
example : tests check_ae28ce52073e_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十条（节选）　补偿标准按照国家以及电力行业有关标准执行。
明列依据与办理记录核对
-/
def check_29dd1a75d8ad_20 : Rule :=
  ⟨"补偿标准", .record, .standard, "按照国家以及电力行业有关标准", "执行"⟩
theorem rule_29dd1a75d8ad_20 (e : Evidence) :
    review check_29dd1a75d8ad_20 e = .matched ↔ confirmed check_29dd1a75d8ad_20 e :=
  matched_iff check_29dd1a75d8ad_20 e
example : tests check_29dd1a75d8ad_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十条（节选）　市人民政府各行政管理部门根据市信息化发展规划，编制本管理领域的信息化专项规划，
明列依据与办理记录核对
-/
def check_ee33a9bef93f_10 : Rule :=
  ⟨"市人民政府各行政管理部门", .record, .plan, "根据市信息化发展规划", "编制本管理领域的信息化专项规划"⟩
theorem rule_ee33a9bef93f_10 (e : Evidence) :
    review check_ee33a9bef93f_10 e = .matched ↔ confirmed check_ee33a9bef93f_10 e :=
  matched_iff check_ee33a9bef93f_10 e
example : tests check_ee33a9bef93f_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十二条（节选）　市级总体规划由市人民政府按照重大行政决策程序组织编制，
明列依据与办理记录核对
-/
def check_394abda6a156_12 : Rule :=
  ⟨"市级总体规划由市人民政府", .record, .process, "按照重大行政决策程序", "组织编制"⟩
theorem rule_394abda6a156_12 (e : Evidence) :
    review check_394abda6a156_12 e = .matched ↔ confirmed check_394abda6a156_12 e :=
  matched_iff check_394abda6a156_12 e
example : tests check_394abda6a156_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十三条（节选）　征收补偿一律按照经依法依规批准公布的标准公开执行，
明列依据与办理记录核对
-/
def check_b0f3d1000090_23 : Rule :=
  ⟨"征收补偿一律", .record, .standard, "按照经依法依规批准公布的标准", "公开执行"⟩
theorem rule_b0f3d1000090_23 (e : Evidence) :
    review check_b0f3d1000090_23 e = .matched ↔ confirmed check_b0f3d1000090_23 e :=
  matched_iff check_b0f3d1000090_23 e
example : tests check_b0f3d1000090_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十五条（节选）　核定为文物、历史建筑的宗教活动场所的保护、修缮、迁移、改建、扩建等，按照文物和本市历史文化名城保护管理的规定执行。
明列依据与办理记录核对
-/
def check_e73e734fcea9_35 : Rule :=
  ⟨"核定为文物、历史建筑的宗教活动场所的保护、修缮、迁移、改建、扩建等，", .record, .rule, "按照文物和本市历史文化名城保护管理的规定", "执行"⟩
theorem rule_e73e734fcea9_35 (e : Evidence) :
    review check_e73e734fcea9_35 e = .matched ↔ confirmed check_e73e734fcea9_35 e :=
  matched_iff check_e73e734fcea9_35 e
example : tests check_e73e734fcea9_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十八条（节选）　幼儿教育应当按照国家有关规定，以游戏为基本活动，
明列依据与办理记录核对
-/
def check_9d783a2744d0_28 : Rule :=
  ⟨"幼儿教育", .duty, .rule, "按照国家有关规定", "以游戏为基本活动"⟩
theorem rule_9d783a2744d0_28 (e : Evidence) :
    review check_9d783a2744d0_28 e = .matched ↔ confirmed check_9d783a2744d0_28 e :=
  matched_iff check_9d783a2744d0_28 e
example : tests check_9d783a2744d0_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十四条（节选）　市爱国卫生运动委员会可以根据控制吸烟工作的需要，组织多部门联合执法以及对国家机关执行本条例的情况进行检查，
明列依据与可选行为核对
-/
def check_6da637f67460_14 : Rule :=
  ⟨"市爱国卫生运动委员会", .option, .need, "根据控制吸烟工作的需要", "组织多部门联合执法以及对国家机关执行本条例的情况进行检查"⟩
theorem rule_6da637f67460_14 (e : Evidence) :
    review check_6da637f67460_14 e = .matched ↔ confirmed check_6da637f67460_14 e :=
  matched_iff check_6da637f67460_14 e
example : tests check_6da637f67460_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十五条（节选）　教育行政部门按照有关规定编制年度预算，
明列依据与办理记录核对
-/
def check_82e2f0530a7e_15 : Rule :=
  ⟨"教育行政部门", .record, .rule, "按照有关规定", "编制年度预算"⟩
theorem rule_82e2f0530a7e_15 (e : Evidence) :
    review check_82e2f0530a7e_15 e = .matched ↔ confirmed check_82e2f0530a7e_15 e :=
  matched_iff check_82e2f0530a7e_15 e
example : tests check_82e2f0530a7e_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十四条（节选）　贫困残疾人按照市人民政府的有关规定享受残疾人专项补助金。
明列依据与办理记录核对
-/
def check_44d37c6babfb_34 : Rule :=
  ⟨"贫困残疾人", .record, .rule, "按照市人民政府的有关规定", "享受残疾人专项补助金"⟩
theorem rule_44d37c6babfb_34 (e : Evidence) :
    review check_44d37c6babfb_34 e = .matched ↔ confirmed check_44d37c6babfb_34 e :=
  matched_iff check_44d37c6babfb_34 e
example : tests check_44d37c6babfb_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十七条（节选）　残疾人联合会应当依照有关法律、法规以及本条例的规定，建立、健全监督检查制度，
明列依据与办理记录核对
-/
def check_44d37c6babfb_47 : Rule :=
  ⟨"残疾人联合会", .duty, .rule, "依照有关法律、法规以及本条例的规定", "建立、健全监督检查制度"⟩
theorem rule_44d37c6babfb_47 (e : Evidence) :
    review check_44d37c6babfb_47 e = .matched ↔ confirmed check_44d37c6babfb_47 e :=
  matched_iff check_44d37c6babfb_47 e
example : tests check_44d37c6babfb_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十八条（节选）　公墓扩建按照兴建公墓的程序办理。
明列依据与办理记录核对
-/
def check_32b2fa54186e_18 : Rule :=
  ⟨"公墓扩建", .record, .process, "按照兴建公墓的程序", "办理"⟩
theorem rule_32b2fa54186e_18 (e : Evidence) :
    review check_32b2fa54186e_18 e = .matched ↔ confirmed check_32b2fa54186e_18 e :=
  matched_iff check_32b2fa54186e_18 e
example : tests check_32b2fa54186e_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十九条（节选）　革命烈士墓、知名人士墓、宗教坟场、回族坟场、满族坟场和具有历史、艺术、科学价值的古墓的管理，按有关规定执行。
明列依据与办理记录核对
-/
def check_32b2fa54186e_29 : Rule :=
  ⟨"革命烈士墓、知名人士墓、宗教坟场、回族坟场、满族坟场和具有历史、艺术、科学价值的古墓的管理，", .record, .rule, "按有关规定", "执行"⟩
theorem rule_32b2fa54186e_29 (e : Evidence) :
    review check_32b2fa54186e_29 e = .matched ↔ confirmed check_32b2fa54186e_29 e :=
  matched_iff check_32b2fa54186e_29 e
example : tests check_32b2fa54186e_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十六条（节选）　流溪河流域饮用水水源保护区内已建成的建构筑物依照《中华人民共和国水污染防治法》《广东省水污染防治条例》的相关规定处理。
明列依据与办理记录核对
-/
def check_d74ff28c1361_36 : Rule :=
  ⟨"流溪河流域饮用水水源保护区内已建成的建构筑物", .record, .rule, "依照《中华人民共和国水污染防治法》《广东省水污染防治条例》的相关规定", "处理"⟩
theorem rule_d74ff28c1361_36 (e : Evidence) :
    review check_d74ff28c1361_36 e = .matched ↔ confirmed check_d74ff28c1361_36 e :=
  matched_iff check_d74ff28c1361_36 e
example : tests check_d74ff28c1361_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十一条（节选）　社会力量投资兴建科普场馆或者参与建设科普场馆、对公益性科普设施建设提供捐赠、资助的，依照国家有关法律、行政法规规定享受税收优惠等政策。
明列依据与办理记录核对
-/
def check_4b067e99f7ea_21 : Rule :=
  ⟨"社会力量投资兴建科普场馆或者参与建设科普场馆、对公益性科普设施建设提供捐赠、资助的，", .record, .rule, "依照国家有关法律、行政法规规定", "享受税收优惠等政策"⟩
theorem rule_4b067e99f7ea_21 (e : Evidence) :
    review check_4b067e99f7ea_21 e = .matched ↔ confirmed check_4b067e99f7ea_21 e :=
  matched_iff check_4b067e99f7ea_21 e
example : tests check_4b067e99f7ea_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第十九条（节选）　国家机关和有关单位应当依照法律、法规的相关规定实施回避、审计监督等制度，
明列依据与办理记录核对
-/
def check_d5f65e098446_19 : Rule :=
  ⟨"国家机关和有关单位", .duty, .rule, "依照法律、法规的相关规定", "实施回避、审计监督等制度"⟩
theorem rule_d5f65e098446_19 (e : Evidence) :
    review check_d5f65e098446_19 e = .matched ↔ confirmed check_d5f65e098446_19 e :=
  matched_iff check_d5f65e098446_19 e
example : tests check_d5f65e098446_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
