import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十二条（节选）　人才中介服务机构超出核准的业务范围发布招聘信息，或者公共媒体为未取得人才中介服务许可证或者超出核准的业务范围的人才中介服务机构发布招聘信息的，由工商行政管理部门依法予以处罚。
依法办理主体核对
-/
def check_e0cc60f4ad96_42 : Rule := ⟨"人才中介服务机构超出核准的业务范围发布招聘信息，或者公共媒体为未取得人才中介服务许可证或者超出核准的业务范围的人才中介服务机构发布招聘信息的，", "工商行政管理部门", .assigned, "予以处罚"⟩
theorem rule_e0cc60f4ad96_42 (e : Evidence) :
    review check_e0cc60f4ad96_42 e = .confirmed ↔ verified check_e0cc60f4ad96_42 e :=
  verified_iff check_e0cc60f4ad96_42 e
example : tests check_e0cc60f4ad96_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十六条（节选）　供热设施建设、更新和改造所需费用，由产权人依法承担。
依法办理主体核对
-/
def check_e238e6cd1021_36 : Rule := ⟨"供热设施建设、更新和改造所需费用，", "产权人", .assigned, "承担"⟩
theorem rule_e238e6cd1021_36 (e : Evidence) :
    review check_e238e6cd1021_36 e = .confirmed ↔ verified check_e238e6cd1021_36 e :=
  verified_iff check_e238e6cd1021_36 e
example : tests check_e238e6cd1021_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第二十七条（节选）　支持高等学校开展大数据领域职务发明专利权改革探索，对于高等学校决定不申请专利的职务科技成果，发明人可以依法申请专利，获得专利转化取得的相关收益。
依法许可事项核对
-/
def check_353f3def5c6e_27 : Rule := ⟨"支持高等学校开展大数据领域职务发明专利权改革探索，对于高等学校决定不申请专利的职务科技成果，", "发明人", .permission, "申请专利，获得专利转化取得的相关收益"⟩
theorem rule_353f3def5c6e_27 (e : Evidence) :
    review check_353f3def5c6e_27 e = .confirmed ↔ verified check_353f3def5c6e_27 e :=
  verified_iff check_353f3def5c6e_27 e
example : tests check_353f3def5c6e_27 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第七条（节选）　县级以上人民政府农村土地承包主管部门、乡镇人民政府应当依法指导发包方和承包方订立、变更或者终止承包合同。
依法履行事项核对
-/
def check_75338733373c_7 : Rule := ⟨"", "县级以上人民政府农村土地承包主管部门、乡镇人民政府", .duty, "指导发包方和承包方订立、变更或者终止承包合同"⟩
theorem rule_75338733373c_7 (e : Evidence) :
    review check_75338733373c_7 e = .confirmed ↔ verified check_75338733373c_7 e :=
  verified_iff check_75338733373c_7 e
example : tests check_75338733373c_7 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十八条（节选）　逾期不拆除的，由乡（镇）人民政府依法处置。
依法办理主体核对
-/
def check_d2a70db78af1_38 : Rule := ⟨"逾期不拆除的，", "乡（镇）人民政府", .assigned, "处置"⟩
theorem rule_d2a70db78af1_38 (e : Evidence) :
    review check_d2a70db78af1_38 e = .confirmed ↔ verified check_d2a70db78af1_38 e :=
  verified_iff check_d2a70db78af1_38 e
example : tests check_d2a70db78af1_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第三十八条（节选）　人力资源和社会保障部门、工会、妇女联合会应当依法督促用人单位执行婚假、产假、护理假、育儿假等制度，保障休假期间的相关待遇，维护职工休息休假的权益。
依法履行事项核对
-/
def check_fac3b17b4d69_38 : Rule := ⟨"", "人力资源和社会保障部门、工会、妇女联合会", .duty, "督促用人单位执行婚假、产假、护理假、育儿假等制度，保障休假期间的相关待遇，维护职工休息休假的权益"⟩
theorem rule_fac3b17b4d69_38 (e : Evidence) :
    review check_fac3b17b4d69_38 e = .confirmed ↔ verified check_fac3b17b4d69_38 e :=
  verified_iff check_fac3b17b4d69_38 e
example : tests check_fac3b17b4d69_38 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十五条（节选）　对有经济困难的归侨、侨眷，法律援助机构应当依法为其提供法律援助。
依法履行事项核对
-/
def check_17149e0ce26b_15 : Rule := ⟨"对有经济困难的归侨、侨眷，", "法律援助机构", .duty, "为其提供法律援助"⟩
theorem rule_17149e0ce26b_15 (e : Evidence) :
    review check_17149e0ce26b_15 e = .confirmed ↔ verified check_17149e0ce26b_15 e :=
  verified_iff check_17149e0ce26b_15 e
example : tests check_17149e0ce26b_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十六条（节选）　实施河道综合整治、河道清淤和疏浚需要占用的土地，由所在地人民政府依法解决。
依法办理主体核对
-/
def check_5fd285067b00_16 : Rule := ⟨"实施河道综合整治、河道清淤和疏浚需要占用的土地，", "所在地人民政府", .assigned, "解决"⟩
theorem rule_5fd285067b00_16 (e : Evidence) :
    review check_5fd285067b00_16 e = .confirmed ↔ verified check_5fd285067b00_16 e :=
  verified_iff check_5fd285067b00_16 e
example : tests check_5fd285067b00_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三十二条（节选）　造成人身、其他财产损害的，由施工单位依法承担民事责任。
依法办理主体核对
-/
def check_4992678c1e0e_32 : Rule := ⟨"造成人身、其他财产损害的，", "施工单位", .assigned, "承担民事责任"⟩
theorem rule_4992678c1e0e_32 (e : Evidence) :
    review check_4992678c1e0e_32 e = .confirmed ↔ verified check_4992678c1e0e_32 e :=
  verified_iff check_4992678c1e0e_32 e
example : tests check_4992678c1e0e_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十四条（节选）　社区居家养老服务机构应当依法经营、诚实守信、按照有关标准和规范提供服务。
依法履行事项核对
-/
def check_c63211af4537_14 : Rule := ⟨"", "社区居家养老服务机构", .duty, "经营、诚实守信、按照有关标准和规范提供服务"⟩
theorem rule_c63211af4537_14 (e : Evidence) :
    review check_c63211af4537_14 e = .confirmed ↔ verified check_c63211af4537_14 e :=
  verified_iff check_c63211af4537_14 e
example : tests check_c63211af4537_14 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十五条（节选）　省邮政管理机构应当依法查处违反邮政法律、法规的行为，并及时向社会公布，接受社会监督。
依法履行事项核对
-/
def check_0a109722ec7b_35 : Rule := ⟨"", "省邮政管理机构", .duty, "查处违反邮政法律、法规的行为，并及时向社会公布，接受社会监督"⟩
theorem rule_0a109722ec7b_35 (e : Evidence) :
    review check_0a109722ec7b_35 e = .confirmed ↔ verified check_0a109722ec7b_35 e :=
  verified_iff check_0a109722ec7b_35 e
example : tests check_0a109722ec7b_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
