import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十九条（节选）　选举结果由选举委员会依法确定是否有效，并予以宣布。
依法办理主体核对
-/
def check_0c99e12c1a6d_49 : Rule := ⟨"选举结果", "选举委员会", .assigned, "确定是否有效，并予以宣布"⟩
theorem rule_0c99e12c1a6d_49 (e : Evidence) :
    review check_0c99e12c1a6d_49 e = .confirmed ↔ verified check_0c99e12c1a6d_49 e :=
  verified_iff check_0c99e12c1a6d_49 e
example : tests check_0c99e12c1a6d_49 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十六条（节选）　对直接负责的主管人员和其他直接责任人员由有关机关依法进行处理。
依法办理主体核对
-/
def check_467d15cffff0_36 : Rule := ⟨"对直接负责的主管人员和其他直接责任人员", "有关机关", .assigned, "进行处理"⟩
theorem rule_467d15cffff0_36 (e : Evidence) :
    review check_467d15cffff0_36 e = .confirmed ↔ verified check_467d15cffff0_36 e :=
  verified_iff check_467d15cffff0_36 e
example : tests check_467d15cffff0_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十九条（节选）　志愿者在志愿服务中对志愿服务对象或其他相关人员造成损害的，由志愿服务活动的组织者依法承担民事责任；
依法办理主体核对
-/
def check_6f1dcee04ca7_29 : Rule := ⟨"志愿者在志愿服务中对志愿服务对象或其他相关人员造成损害的，", "志愿服务活动的组织者", .assigned, "承担民事责任"⟩
theorem rule_6f1dcee04ca7_29 (e : Evidence) :
    review check_6f1dcee04ca7_29 e = .confirmed ↔ verified check_6f1dcee04ca7_29 e :=
  verified_iff check_6f1dcee04ca7_29 e
example : tests check_6f1dcee04ca7_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第七条（节选）　未成年人的父母或者其他监护人应当依法履行监护职责，创造良好、和睦、文明的家庭环境，以健康的思想、文明的言行和科学的方法教育和影响未成年人。
依法履行事项核对
-/
def check_211c1696d7b9_7 : Rule := ⟨"", "未成年人的父母或者其他监护人", .duty, "履行监护职责，创造良好、和睦、文明的家庭环境，以健康的思想、文明的言行和科学的方法教育和影响未成年人"⟩
theorem rule_211c1696d7b9_7 (e : Evidence) :
    review check_211c1696d7b9_7 e = .confirmed ↔ verified check_211c1696d7b9_7 e :=
  verified_iff check_211c1696d7b9_7 e
example : tests check_211c1696d7b9_7 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第二十条（节选）　县级人民政府交通运输主管部门或者乡镇人民政府可以依法在乡道、村道的出入口设置必要的限载、限高、限宽设施，防止运砂车辆损毁公路。
依法许可事项核对
-/
def check_b021d08ccdaf_20 : Rule := ⟨"", "县级人民政府交通运输主管部门或者乡镇人民政府", .permission, "在乡道、村道的出入口设置必要的限载、限高、限宽设施，防止运砂车辆损毁公路"⟩
theorem rule_b021d08ccdaf_20 (e : Evidence) :
    review check_b021d08ccdaf_20 e = .confirmed ↔ verified check_b021d08ccdaf_20 e :=
  verified_iff check_b021d08ccdaf_20 e
example : tests check_b021d08ccdaf_20 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第二十五条（节选）　违反本规定，在珊瑚礁自然保护区擅自设置排污口或者污染物的排放超过国家和本省规定的污染物排放标准的，由环境保护主管部门依法予以处罚。
依法办理主体核对
-/
def check_d6b24cae87af_25 : Rule := ⟨"违反本规定，在珊瑚礁自然保护区擅自设置排污口或者污染物的排放超过国家和本省规定的污染物排放标准的，", "环境保护主管部门", .assigned, "予以处罚"⟩
theorem rule_d6b24cae87af_25 (e : Evidence) :
    review check_d6b24cae87af_25 e = .confirmed ↔ verified check_d6b24cae87af_25 e :=
  verified_iff check_d6b24cae87af_25 e
example : tests check_d6b24cae87af_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十二条（节选）　在火车轮渡进出港航道、航路和港池内实施非法设置碍航物、在港池内进行捕捞作业和水产养殖等危害火车轮渡安全行为的，由有关部门依法予以处理。
依法办理主体核对
-/
def check_bdadb3aadfc6_22 : Rule := ⟨"在火车轮渡进出港航道、航路和港池内实施非法设置碍航物、在港池内进行捕捞作业和水产养殖等危害火车轮渡安全行为的，", "有关部门", .assigned, "予以处理"⟩
theorem rule_bdadb3aadfc6_22 (e : Evidence) :
    review check_bdadb3aadfc6_22 e = .confirmed ↔ verified check_bdadb3aadfc6_22 e :=
  verified_iff check_bdadb3aadfc6_22 e
example : tests check_bdadb3aadfc6_22 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
