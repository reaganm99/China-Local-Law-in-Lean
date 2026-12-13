import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议，
明列依据与办理记录核对
-/
def check_aff1184042ef_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议"⟩
theorem rule_aff1184042ef_2 (e : Evidence) :
    review check_aff1184042ef_2 e = .matched ↔ confirmed check_aff1184042ef_2 e :=
  matched_iff check_aff1184042ef_2 e
example : tests check_aff1184042ef_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十一条（节选）　确需更改的，按照原审批程序办理手续。
明列依据与办理记录核对
-/
def check_cb084507879e_31 : Rule :=
  ⟨"确需更改的，", .record, .process, "按照原审批程序", "办理手续"⟩
theorem rule_cb084507879e_31 (e : Evidence) :
    review check_cb084507879e_31 e = .matched ↔ confirmed check_cb084507879e_31 e :=
  matched_iff check_cb084507879e_31 e
example : tests check_cb084507879e_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第五条（节选）　县级以上人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
明列依据与办理记录核对
-/
def check_35eb53f3edd1_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .record, .division, "依照各自职责", "为法律援助工作提供支持和保障"⟩
theorem rule_35eb53f3edd1_5 (e : Evidence) :
    review check_35eb53f3edd1_5 e = .matched ↔ confirmed check_35eb53f3edd1_5 e :=
  matched_iff check_35eb53f3edd1_5 e
example : tests check_35eb53f3edd1_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第三十一条（节选）　各级各类学校应当按照国家有关要求开设健康教育课程，
明列依据与办理记录核对
-/
def check_7927c0488fde_31 : Rule :=
  ⟨"各级各类学校", .duty, .requirement, "按照国家有关要求", "开设健康教育课程"⟩
theorem rule_7927c0488fde_31 (e : Evidence) :
    review check_7927c0488fde_31 e = .matched ↔ confirmed check_7927c0488fde_31 e :=
  matched_iff check_7927c0488fde_31 e
example : tests check_7927c0488fde_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十五条（节选）　生态保护红线内，在国家公园、自然保护区开展人为活动依照《中华人民共和国国家公园法》、《中华人民共和国自然保护区条例》有关规定执行；
明列依据与办理记录核对
-/
def check_b3316b2921b1_15 : Rule :=
  ⟨"生态保护红线内，在国家公园、自然保护区开展人为活动", .record, .rule, "依照《中华人民共和国国家公园法》、《中华人民共和国自然保护区条例》有关规定", "执行"⟩
theorem rule_b3316b2921b1_15 (e : Evidence) :
    review check_b3316b2921b1_15 e = .matched ↔ confirmed check_b3316b2921b1_15 e :=
  matched_iff check_b3316b2921b1_15 e
example : tests check_b3316b2921b1_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当按照各自职责，指导知识产权鉴定机构专业化、规范化建设，
明列依据与办理记录核对
-/
def check_34823ee79c50_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .duty, .division, "按照各自职责", "指导知识产权鉴定机构专业化、规范化建设"⟩
theorem rule_34823ee79c50_29 (e : Evidence) :
    review check_34823ee79c50_29 e = .matched ↔ confirmed check_34823ee79c50_29 e :=
  matched_iff check_34823ee79c50_29 e
example : tests check_34823ee79c50_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十七条（节选）　村（居）民委员会协助当地人民政府根据经济与社会发展需要，完善综合服务设施科普功能，
实际情况和需要核对
-/
def check_01dabb1abfae_27 : Rule :=
  ⟨"村（居）民委员会协助当地人民政府", .record, .need, "根据经济与社会发展需要", "完善综合服务设施科普功能"⟩
theorem rule_01dabb1abfae_27 (e : Evidence) :
    review check_01dabb1abfae_27 e = .matched ↔ confirmed check_01dabb1abfae_27 e :=
  matched_iff check_01dabb1abfae_27 e
example : tests check_01dabb1abfae_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十二条（节选）　产区所在地县级以上人民政府根据产区保护和葡萄酒产业发展规划，科学合理确定酿酒葡萄种植面积和规模，
明列依据与办理记录核对
-/
def check_c53e3c463fea_12 : Rule :=
  ⟨"产区所在地县级以上人民政府", .record, .plan, "根据产区保护和葡萄酒产业发展规划", "科学合理确定酿酒葡萄种植面积和规模"⟩
theorem rule_c53e3c463fea_12 (e : Evidence) :
    review check_c53e3c463fea_12 e = .matched ↔ confirmed check_c53e3c463fea_12 e :=
  matched_iff check_c53e3c463fea_12 e
example : tests check_c53e3c463fea_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十九条（节选）　县级以上人民政府可以根据需要建设非物质文化遗产博物馆、展示厅（室）、体验场馆等基础设施，
明列依据与可选行为核对
-/
def check_a37e4e8b3cfc_29 : Rule :=
  ⟨"县级以上人民政府", .option, .need, "根据需要", "建设非物质文化遗产博物馆、展示厅（室）、体验场馆等基础设施"⟩
theorem rule_a37e4e8b3cfc_29 (e : Evidence) :
    review check_a37e4e8b3cfc_29 e = .matched ↔ confirmed check_a37e4e8b3cfc_29 e :=
  matched_iff check_a37e4e8b3cfc_29 e
example : tests check_a37e4e8b3cfc_29 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
