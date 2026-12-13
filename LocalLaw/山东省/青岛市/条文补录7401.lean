import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第五条（节选）　发展改革、科技、工业和信息化、司法行政、财政、人力资源社会保障、自然资源和规划、商务、市场监管、地方金融监管、行政审批等部门，按照各自职责做好中小企业发展促进的相关工作。
明列依据与办理记录核对
-/
def check_a7b60cb15b17_5 : Rule :=
  ⟨"发展改革、科技、工业和信息化、司法行政、财政、人力资源社会保障、自然资源和规划、商务、市场监管、地方金融监管、行政审批等部门，", .record, .division, "按照各自职责", "做好中小企业发展促进的相关工作"⟩
theorem rule_a7b60cb15b17_5 (e : Evidence) :
    review check_a7b60cb15b17_5 e = .matched ↔ confirmed check_a7b60cb15b17_5 e :=
  matched_iff check_a7b60cb15b17_5 e
example : tests check_a7b60cb15b17_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十九条（节选）　可再生能源、清洁能源供热建设项目按照规定享受节能和投资补贴、补助。
明列依据与办理记录核对
-/
def check_9ebeece0cf03_19 : Rule :=
  ⟨"可再生能源、清洁能源供热建设项目", .record, .rule, "按照规定", "享受节能和投资补贴、补助"⟩
theorem rule_9ebeece0cf03_19 (e : Evidence) :
    review check_9ebeece0cf03_19 e = .matched ↔ confirmed check_9ebeece0cf03_19 e :=
  matched_iff check_9ebeece0cf03_19 e
example : tests check_9ebeece0cf03_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb006e3673cc
原文节选
第二十一条（节选）　驻在本市行政区域的部队，按照国务院和中央军委有关规定参加义务植树活动。
明列依据与办理记录核对
-/
def check_b79f90264988_21 : Rule :=
  ⟨"驻在本市行政区域的部队，", .record, .rule, "按照国务院和中央军委有关规定", "参加义务植树活动"⟩
theorem rule_b79f90264988_21 (e : Evidence) :
    review check_b79f90264988_21 e = .matched ↔ confirmed check_b79f90264988_21 e :=
  matched_iff check_b79f90264988_21 e
example : tests check_b79f90264988_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十五条（节选）　投诉人投诉时应当按照要求向人力资源和社会保障行政部门递交投诉文书，
明列依据与办理记录核对
-/
def check_fd76a97fb452_25 : Rule :=
  ⟨"投诉人投诉时", .duty, .requirement, "按照要求", "向人力资源和社会保障行政部门递交投诉文书"⟩
theorem rule_fd76a97fb452_25 (e : Evidence) :
    review check_fd76a97fb452_25 e = .matched ↔ confirmed check_fd76a97fb452_25 e :=
  matched_iff check_fd76a97fb452_25 e
example : tests check_fd76a97fb452_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十九条（节选）　劳动保障监察按照有关规定实行回避制度。
明列依据与办理记录核对
-/
def check_fd76a97fb452_29 : Rule :=
  ⟨"劳动保障监察", .record, .rule, "按照有关规定", "实行回避制度"⟩
theorem rule_fd76a97fb452_29 (e : Evidence) :
    review check_fd76a97fb452_29 e = .matched ↔ confirmed check_fd76a97fb452_29 e :=
  matched_iff check_fd76a97fb452_29 e
example : tests check_fd76a97fb452_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第五十二条（节选）　历史建筑和传统风貌建筑被依法登记为不可移动文物的，其保护管理依照文物保护法律、法规的有关规定执行。
明列依据与办理记录核对
-/
def check_be1e75f810e4_52 : Rule :=
  ⟨"历史建筑和传统风貌建筑被依法登记为不可移动文物的，其保护管理", .record, .rule, "依照文物保护法律、法规的有关规定", "执行"⟩
theorem rule_be1e75f810e4_52 (e : Evidence) :
    review check_be1e75f810e4_52 e = .matched ↔ confirmed check_be1e75f810e4_52 e :=
  matched_iff check_be1e75f810e4_52 e
example : tests check_be1e75f810e4_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第五条（节选）　古树名木由市古树名木管理部门按统一标准进行鉴定、定级,并登记、编号、建立档案、设立标志。
明列依据与办理记录核对
-/
def check_1a04b8594d5d_5 : Rule :=
  ⟨"古树名木由市古树名木管理部门", .record, .standard, "按统一标准", "进行鉴定、定级,并登记、编号、建立档案、设立标志"⟩
theorem rule_1a04b8594d5d_5 (e : Evidence) :
    review check_1a04b8594d5d_5 e = .matched ↔ confirmed check_1a04b8594d5d_5 e :=
  matched_iff check_1a04b8594d5d_5 e
example : tests check_1a04b8594d5d_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十六条（节选）　区（市）人民政府根据实际情况，在本级财政预算中安排相应资金，
实际情况和需要核对
-/
def check_6334d38d8d0a_26 : Rule :=
  ⟨"区（市）人民政府", .record, .circumstance, "根据实际情况", "在本级财政预算中安排相应资金"⟩
theorem rule_6334d38d8d0a_26 (e : Evidence) :
    review check_6334d38d8d0a_26 e = .matched ↔ confirmed check_6334d38d8d0a_26 e :=
  matched_iff check_6334d38d8d0a_26 e
example : tests check_6334d38d8d0a_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第五条（节选）　根据相关法律、法规规定，因公共利益需要，
明列依据与办理记录核对
-/
def check_a5073362bb07_5 : Rule :=
  ⟨"", .record, .rule, "根据相关法律、法规规定", "因公共利益需要"⟩
theorem rule_a5073362bb07_5 (e : Evidence) :
    review check_a5073362bb07_5 e = .matched ↔ confirmed check_a5073362bb07_5 e :=
  matched_iff check_a5073362bb07_5 e
example : tests check_a5073362bb07_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十七条（节选）　地下建设用地使用权及地下建（构）筑物的权属登记，按照不动产登记的相关规定办理。
明列依据与办理记录核对
-/
def check_6ec6308781b3_27 : Rule :=
  ⟨"地下建设用地使用权及地下建（构）筑物的权属登记，", .record, .rule, "按照不动产登记的相关规定", "办理"⟩
theorem rule_6ec6308781b3_27 (e : Evidence) :
    review check_6ec6308781b3_27 e = .matched ↔ confirmed check_6ec6308781b3_27 e :=
  matched_iff check_6ec6308781b3_27 e
example : tests check_6ec6308781b3_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第七条（节选）　城市公共汽车客运专业规划分别由市交通行政主管部门、县级市城市公共汽车客运管理部门负责编制,按照法定程序报批后纳入城市总体规划和国民经济与社会发展计划。
明列依据与办理记录核对
-/
def check_aad1d9883f2f_7 : Rule :=
  ⟨"城市公共汽车客运专业规划分别由市交通行政主管部门、县级市城市公共汽车客运管理部门负责编制,", .record, .process, "按照法定程序", "报批后纳入城市总体规划和国民经济与社会发展计划"⟩
theorem rule_aad1d9883f2f_7 (e : Evidence) :
    review check_aad1d9883f2f_7 e = .matched ↔ confirmed check_aad1d9883f2f_7 e :=
  matched_iff check_aad1d9883f2f_7 e
example : tests check_aad1d9883f2f_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十五条（节选）　对举报涉烟违法行为且经查证属实的单位和个人,由烟草专卖行政主管部门按照有关规定予以奖励。
明列依据与办理记录核对
-/
def check_0c68bfe09d54_15 : Rule :=
  ⟨"对举报涉烟违法行为且经查证属实的单位和个人,由烟草专卖行政主管部门", .record, .rule, "按照有关规定", "予以奖励"⟩
theorem rule_0c68bfe09d54_15 (e : Evidence) :
    review check_0c68bfe09d54_15 e = .matched ↔ confirmed check_0c68bfe09d54_15 e :=
  matched_iff check_0c68bfe09d54_15 e
example : tests check_0c68bfe09d54_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十一条（节选）　涉及区划调整、机构撤并单位的档案,由档案行政管理部门按有关规定处理。
明列依据与办理记录核对
-/
def check_51c366a4ef51_21 : Rule :=
  ⟨"涉及区划调整、机构撤并单位的档案,由档案行政管理部门", .record, .rule, "按有关规定", "处理"⟩
theorem rule_51c366a4ef51_21 (e : Evidence) :
    review check_51c366a4ef51_21 e = .matched ↔ confirmed check_51c366a4ef51_21 e :=
  matched_iff check_51c366a4ef51_21 e
example : tests check_51c366a4ef51_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十四条（节选）　对在校接受高等教育的残疾学生和获得高等教育自学考试、成人高等教育、远程高等教育相应学历的残疾人，按照规定给予奖励。
明列依据与办理记录核对
-/
def check_99d386e0fb91_24 : Rule :=
  ⟨"对在校接受高等教育的残疾学生和获得高等教育自学考试、成人高等教育、远程高等教育相应学历的残疾人，", .record, .rule, "按照规定", "给予奖励"⟩
theorem rule_99d386e0fb91_24 (e : Evidence) :
    review check_99d386e0fb91_24 e = .matched ↔ confirmed check_99d386e0fb91_24 e :=
  matched_iff check_99d386e0fb91_24 e
example : tests check_99d386e0fb91_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十二条（节选）　残疾人根据需要，在以上场所免费使用轮椅、获得必要的辅助性服务；
实际情况和需要核对
-/
def check_99d386e0fb91_42 : Rule :=
  ⟨"残疾人", .record, .need, "根据需要", "在以上场所免费使用轮椅、获得必要的辅助性服务"⟩
theorem rule_99d386e0fb91_42 (e : Evidence) :
    review check_99d386e0fb91_42 e = .matched ↔ confirmed check_99d386e0fb91_42 e :=
  matched_iff check_99d386e0fb91_42 e
example : tests check_99d386e0fb91_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十三条（节选）　对在民用建筑节能管理、科学研究、标准制定和推广应用等工作中做出显著成绩的单位和个人,按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_f571ba7bf12b_13 : Rule :=
  ⟨"对在民用建筑节能管理、科学研究、标准制定和推广应用等工作中做出显著成绩的单位和个人,", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_f571ba7bf12b_13 (e : Evidence) :
    review check_f571ba7bf12b_13 e = .matched ↔ confirmed check_f571ba7bf12b_13 e :=
  matched_iff check_f571ba7bf12b_13 e
example : tests check_f571ba7bf12b_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第六条（节选）　见义勇为奖励基金由市和区(市)人民政府指定的部门按规定进行管理并接受监督，
明列依据与办理记录核对
-/
def check_e96743a807c9_6 : Rule :=
  ⟨"见义勇为奖励基金由市和区(市)人民政府指定的部门", .record, .rule, "按规定", "进行管理并接受监督"⟩
theorem rule_e96743a807c9_6 (e : Evidence) :
    review check_e96743a807c9_6 e = .matched ↔ confirmed check_e96743a807c9_6 e :=
  matched_iff check_e96743a807c9_6 e
example : tests check_e96743a807c9_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十六条（节选）　市、区（市）人民政府根据需要，主导设立主要为本辖区内中小微型企业提供融资担保服务的政策性担保机构，
实际情况和需要核对
-/
def check_c7aa265ed432_16 : Rule :=
  ⟨"市、区（市）人民政府", .record, .need, "根据需要", "主导设立主要为本辖区内中小微型企业提供融资担保服务的政策性担保机构"⟩
theorem rule_c7aa265ed432_16 (e : Evidence) :
    review check_c7aa265ed432_16 e = .matched ↔ confirmed check_c7aa265ed432_16 e :=
  matched_iff check_c7aa265ed432_16 e
example : tests check_c7aa265ed432_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
