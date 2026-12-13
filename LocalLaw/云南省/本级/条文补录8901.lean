import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十九条（节选）　各级人民政府及其有关部门未履行或者未按照规定履行学前教育职责的，由其上级行政机关责令限期改正；
责令限期改正事项核对
-/
def check_f8a63c1ff232_49 : Rule :=
  ⟨"各级人民政府及其有关部门未履行或者未按照规定履行学前教育职责的", "其上级行政机关", "改正", .deadline⟩
theorem rule_f8a63c1ff232_49 (e : Evidence) :
    review check_f8a63c1ff232_49 e = .matched ↔ confirmed check_f8a63c1ff232_49 e :=
  matched_iff check_f8a63c1ff232_49 e
example : tests check_f8a63c1ff232_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十二条（节选）　教师违反本办法第三十八条规定的，由教育行政部门责令限期改正，
责令限期改正事项核对
-/
def check_e8176409a317_42 : Rule :=
  ⟨"教师违反本办法第三十八条规定的", "教育行政部门", "改正", .deadline⟩
theorem rule_e8176409a317_42 (e : Evidence) :
    review check_e8176409a317_42 e = .matched ↔ confirmed check_e8176409a317_42 e :=
  matched_iff check_e8176409a317_42 e
example : tests check_e8176409a317_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十三条（节选）　违反本办法第三条、第七条规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的，由人力资源社会保障部门责令其改正；
责令改正事项核对
-/
def check_422f3b11db0d_33 : Rule :=
  ⟨"违反本办法第三条、第七条规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的", "人力资源社会保障部门", "其改正", .unspecified⟩
theorem rule_422f3b11db0d_33 (e : Evidence) :
    review check_422f3b11db0d_33 e = .matched ↔ confirmed check_422f3b11db0d_33 e :=
  matched_iff check_422f3b11db0d_33 e
example : tests check_422f3b11db0d_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十二条（节选）　违反本条例第十六条规定，设计单位擅自提高或者降低定额标准编制估算或者概算的，由原估算或者概算的审批部门责令改正，
责令改正事项核对
-/
def check_1822cd00a144_22 : Rule :=
  ⟨"违反本条例第十六条规定，设计单位擅自提高或者降低定额标准编制估算或者概算的", "原估算或者概算的审批部门", "改正", .unspecified⟩
theorem rule_1822cd00a144_22 (e : Evidence) :
    review check_1822cd00a144_22 e = .matched ↔ confirmed check_1822cd00a144_22 e :=
  matched_iff check_1822cd00a144_22 e
example : tests check_1822cd00a144_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十五条（节选）　未按期缴纳无线电频率占用费的，由无线电管理机构责令限期缴纳，
责令限期改正事项核对
-/
def check_aeea00442006_35 : Rule :=
  ⟨"未按期缴纳无线电频率占用费的", "无线电管理机构", "缴纳", .deadline⟩
theorem rule_aeea00442006_35 (e : Evidence) :
    review check_aeea00442006_35 e = .matched ↔ confirmed check_aeea00442006_35 e :=
  matched_iff check_aeea00442006_35 e
example : tests check_aeea00442006_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十七条（节选）　违反本条例第二十七条第二款规定，擅自改变社会科学普及场所、设施用途的，由有关主管部门责令限期改正；
责令限期改正事项核对
-/
def check_60ebaf5d7016_37 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，擅自改变社会科学普及场所、设施用途的", "有关主管部门", "改正", .deadline⟩
theorem rule_60ebaf5d7016_37 (e : Evidence) :
    review check_60ebaf5d7016_37 e = .matched ↔ confirmed check_60ebaf5d7016_37 e :=
  matched_iff check_60ebaf5d7016_37 e
example : tests check_60ebaf5d7016_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第十四条（节选）　违反本条例第四条规定，由上一级人民政府或者物价、财政行政主管部门责令改正，
责令改正事项核对
-/
def check_fc47210bdaa4_14 : Rule :=
  ⟨"违反本条例第四条规定", "上一级人民政府或者物价、财政行政主管部门", "改正", .unspecified⟩
theorem rule_fc47210bdaa4_14 (e : Evidence) :
    review check_fc47210bdaa4_14 e = .matched ↔ confirmed check_fc47210bdaa4_14 e :=
  matched_iff check_fc47210bdaa4_14 e
example : tests check_fc47210bdaa4_14 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十五条（节选）　违反本条例规定，破坏省重点保护野生植物的，由县级以上人民政府野生植物保护主管部门责令停止违法行为，
责令停止事项核对
-/
def check_e51433ff7a1e_25 : Rule :=
  ⟨"违反本条例规定，破坏省重点保护野生植物的", "县级以上人民政府野生植物保护主管部门", "停止违法行为", .unspecified⟩
theorem rule_e51433ff7a1e_25 (e : Evidence) :
    review check_e51433ff7a1e_25 e = .matched ↔ confirmed check_e51433ff7a1e_25 e :=
  matched_iff check_e51433ff7a1e_25 e
example : tests check_e51433ff7a1e_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
