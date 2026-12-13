import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第十条（节选）　县级以上人民政府体育行政部门依据国家有关规定，会同有关部门建立健全国民体质监测网络，
明列依据与办理记录核对
-/
def check_bd907d978046_10 : Rule :=
  ⟨"县级以上人民政府体育行政部门", .record, .rule, "依据国家有关规定", "会同有关部门建立健全国民体质监测网络"⟩
theorem rule_bd907d978046_10 (e : Evidence) :
    review check_bd907d978046_10 e = .matched ↔ confirmed check_bd907d978046_10 e :=
  matched_iff check_bd907d978046_10 e
example : tests check_bd907d978046_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第九条（节选）　自治区人民政府司法行政部门与新疆生产建设兵团司法行政部门应当结合兵地工作实际，共同制定司法鉴定行业发展规划，
实际情况和需要核对
-/
def check_4a59f2d6ac94_9 : Rule :=
  ⟨"自治区人民政府司法行政部门与新疆生产建设兵团司法行政部门", .duty, .circumstance, "结合兵地工作实际", "共同制定司法鉴定行业发展规划"⟩
theorem rule_4a59f2d6ac94_9 (e : Evidence) :
    review check_4a59f2d6ac94_9 e = .matched ↔ confirmed check_4a59f2d6ac94_9 e :=
  matched_iff check_4a59f2d6ac94_9 e
example : tests check_4a59f2d6ac94_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十六条（节选）　坎儿井所在地县级以上人民政府水行政、自然资源、生态环境等相关部门应当按照各自职责加强坎儿井地下水的动态监测和管理等工作，
明列依据与办理记录核对
-/
def check_b4af8d981ad3_16 : Rule :=
  ⟨"坎儿井所在地县级以上人民政府水行政、自然资源、生态环境等相关部门", .duty, .division, "按照各自职责", "加强坎儿井地下水的动态监测和管理等工作"⟩
theorem rule_b4af8d981ad3_16 (e : Evidence) :
    review check_b4af8d981ad3_16 e = .matched ↔ confirmed check_b4af8d981ad3_16 e :=
  matched_iff check_b4af8d981ad3_16 e
example : tests check_b4af8d981ad3_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十八条（节选）　监测的具体办法和重点排污单位的确定方法，按照国务院生态环境主管部门的规定执行。
明列依据与办理记录核对
-/
def check_651d17aa03ad_18 : Rule :=
  ⟨"监测的具体办法和重点排污单位的确定方法，", .record, .rule, "按照国务院生态环境主管部门的规定", "执行"⟩
theorem rule_651d17aa03ad_18 (e : Evidence) :
    review check_651d17aa03ad_18 e = .matched ↔ confirmed check_651d17aa03ad_18 e :=
  matched_iff check_651d17aa03ad_18 e
example : tests check_651d17aa03ad_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第三十条（节选）　县级以上人民政府自然资源主管部门按照国土空间规划，在年度建设用地指标中优先安排农民专业合作社建设配套辅助设施，
明列依据与办理记录核对
-/
def check_1bb28c7ffae0_30 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", .record, .plan, "按照国土空间规划", "在年度建设用地指标中优先安排农民专业合作社建设配套辅助设施"⟩
theorem rule_1bb28c7ffae0_30 (e : Evidence) :
    review check_1bb28c7ffae0_30 e = .matched ↔ confirmed check_1bb28c7ffae0_30 e :=
  matched_iff check_1bb28c7ffae0_30 e
example : tests check_1bb28c7ffae0_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十六条（节选）　国家档案馆应当根据工作需要，配备兼通国家通用语言文字和少数民族语言文字的人员，
实际情况和需要核对
-/
def check_0a95932082e7_16 : Rule :=
  ⟨"国家档案馆", .duty, .need, "根据工作需要", "配备兼通国家通用语言文字和少数民族语言文字的人员"⟩
theorem rule_0a95932082e7_16 (e : Evidence) :
    review check_0a95932082e7_16 e = .matched ↔ confirmed check_0a95932082e7_16 e :=
  matched_iff check_0a95932082e7_16 e
example : tests check_0a95932082e7_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第五条（节选）　国境边界河道，按国家有关规定进行管理。
明列依据与办理记录核对
-/
def check_4345d7e6c99b_5 : Rule :=
  ⟨"国境边界河道，", .record, .rule, "按国家有关规定", "进行管理"⟩
theorem rule_4345d7e6c99b_5 (e : Evidence) :
    review check_4345d7e6c99b_5 e = .matched ↔ confirmed check_4345d7e6c99b_5 e :=
  matched_iff check_4345d7e6c99b_5 e
example : tests check_4345d7e6c99b_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十六条（节选）　没有条件恢复、重建的，按照国家和自治区有关规定缴纳湿地恢复费。
明列依据与办理记录核对
-/
def check_a8a0ffc29d56_16 : Rule :=
  ⟨"没有条件恢复、重建的，", .record, .rule, "按照国家和自治区有关规定", "缴纳湿地恢复费"⟩
theorem rule_a8a0ffc29d56_16 (e : Evidence) :
    review check_a8a0ffc29d56_16 e = .matched ↔ confirmed check_a8a0ffc29d56_16 e :=
  matched_iff check_a8a0ffc29d56_16 e
example : tests check_a8a0ffc29d56_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十条（节选）　自治区按照国家有关规定，建立生态保护补偿制度，
明列依据与办理记录核对
-/
def check_b58c4cce1097_40 : Rule :=
  ⟨"自治区", .record, .rule, "按照国家有关规定", "建立生态保护补偿制度"⟩
theorem rule_b58c4cce1097_40 (e : Evidence) :
    review check_b58c4cce1097_40 e = .matched ↔ confirmed check_b58c4cce1097_40 e :=
  matched_iff check_b58c4cce1097_40 e
example : tests check_b58c4cce1097_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十三条（节选）　县级以上人民政府根据工作需要，邀请人大代表、政协委员、专家学者、律师、工商联代表、新闻媒体工作者等参加行政执法监督活动，
实际情况和需要核对
-/
def check_a1852eeacfb2_13 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据工作需要", "邀请人大代表、政协委员、专家学者、律师、工商联代表、新闻媒体工作者等参加行政执法监督活动"⟩
theorem rule_a1852eeacfb2_13 (e : Evidence) :
    review check_a1852eeacfb2_13 e = .matched ↔ confirmed check_a1852eeacfb2_13 e :=
  matched_iff check_a1852eeacfb2_13 e
example : tests check_a1852eeacfb2_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十四条（节选）　县级以上人民政府根据工作需要，选择司法机关、行政执法单位及具有代表性的企业、行业协会、社会团体等作为行政执法监督联系点，
实际情况和需要核对
-/
def check_a1852eeacfb2_14 : Rule :=
  ⟨"县级以上人民政府", .record, .need, "根据工作需要", "选择司法机关、行政执法单位及具有代表性的企业、行业协会、社会团体等作为行政执法监督联系点"⟩
theorem rule_a1852eeacfb2_14 (e : Evidence) :
    review check_a1852eeacfb2_14 e = .matched ↔ confirmed check_a1852eeacfb2_14 e :=
  matched_iff check_a1852eeacfb2_14 e
example : tests check_a1852eeacfb2_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十六条（节选）　企业工会专职或兼职主席的报酬按国家和自治区的有关规定执行，
明列依据与办理记录核对
-/
def check_f13fb516ab1d_26 : Rule :=
  ⟨"企业工会专职或兼职主席的报酬", .record, .rule, "按国家和自治区的有关规定", "执行"⟩
theorem rule_f13fb516ab1d_26 (e : Evidence) :
    review check_f13fb516ab1d_26 e = .matched ↔ confirmed check_f13fb516ab1d_26 e :=
  matched_iff check_f13fb516ab1d_26 e
example : tests check_f13fb516ab1d_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
