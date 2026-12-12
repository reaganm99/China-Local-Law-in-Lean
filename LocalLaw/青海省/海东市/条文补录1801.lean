import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十四条（节选）　市、县（区）人民政府对于发生地质灾害的地区，应当根据有关政策，给予资金、物资支持，
依明示要求办理
-/
def check_90613f378254_24 : Rule := ⟨"市、县（区）人民政府对于发生地质灾害的地区，", .instruction, "根据有关政策", "给予资金、物资支持"⟩
theorem rule_90613f378254_24 (e : Evidence) :
    review check_90613f378254_24 e = .missing ↔ gap check_90613f378254_24 e :=
  gap_iff check_90613f378254_24 e
example : tests check_90613f378254_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十五条（节选）　市、县（区）人民政府应当根据国土空间总体规划，组织编制市政设施建设专项规划。
依明示要求办理
-/
def check_acc75c4018f7_15 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据国土空间总体规划", "组织编制市政设施建设专项规划"⟩
theorem rule_acc75c4018f7_15 (e : Evidence) :
    review check_acc75c4018f7_15 e = .missing ↔ gap check_acc75c4018f7_15 e :=
  gap_iff check_acc75c4018f7_15 e
example : tests check_acc75c4018f7_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四条（节选）　机关、团体、企业事业单位以及其他组织应当根据工作职责，明确工作目标，
依明示要求办理
-/
def check_f044ec505346_4 : Rule := ⟨"机关、团体、企业事业单位以及其他组织", .instruction, "根据工作职责", "明确工作目标"⟩
theorem rule_f044ec505346_4 (e : Evidence) :
    review check_f044ec505346_4 e = .missing ↔ gap check_f044ec505346_4 e :=
  gap_iff check_f044ec505346_4 e
example : tests check_f044ec505346_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十六条（节选）　物业服务企业应当依照物业服务合同履行安全管理和服务职责，协助有关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作。
依明示要求办理
-/
def check_f044ec505346_36 : Rule := ⟨"物业服务企业", .instruction, "依照物业服务合同履行安全管理和服务职责", "协助有关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作"⟩
theorem rule_f044ec505346_36 (e : Evidence) :
    review check_f044ec505346_36 e = .missing ↔ gap check_f044ec505346_36 e :=
  gap_iff check_f044ec505346_36 e
example : tests check_f044ec505346_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十八条（节选）　市、县（区）人民政府应当根据河湟文化保护、传承需要，组织对乡村文化志愿者、基层文化工作者等进行能力培养；
根据实际情况办理
-/
def check_1d37096abfea_38 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据河湟文化保护、传承需要", "组织对乡村文化志愿者、基层文化工作者等进行能力培养"⟩
theorem rule_1d37096abfea_38 (e : Evidence) :
    review check_1d37096abfea_38 e = .missing ↔ gap check_1d37096abfea_38 e :=
  gap_iff check_1d37096abfea_38 e
example : tests check_1d37096abfea_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十二条（节选）　市、县（区）人民政府应当结合实际，鼓励和引导河湟优秀文化资源的有效转化。
结合特定情况办理
-/
def check_1d37096abfea_42 : Rule := ⟨"市、县（区）人民政府", .consider, "结合实际", "鼓励和引导河湟优秀文化资源的有效转化"⟩
theorem rule_1d37096abfea_42 (e : Evidence) :
    review check_1d37096abfea_42 e = .missing ↔ gap check_1d37096abfea_42 e :=
  gap_iff check_1d37096abfea_42 e
example : tests check_1d37096abfea_42 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十条（节选）　市、县（区）人民政府应当按照城乡统筹的要求，加强公共厕所、垃圾处理站点、污水处理、病媒生物防制等公共卫生基础设施建设，
依明示要求办理
-/
def check_872408d1a3ee_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照城乡统筹的要求", "加强公共厕所、垃圾处理站点、污水处理、病媒生物防制等公共卫生基础设施建设"⟩
theorem rule_872408d1a3ee_10 (e : Evidence) :
    review check_872408d1a3ee_10 e = .missing ↔ gap check_872408d1a3ee_10 e :=
  gap_iff check_872408d1a3ee_10 e
example : tests check_872408d1a3ee_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五条（节选）　市、县（区）人民政府发展和改革、自然资源和规划、生态环境、教育、工业和信息化、民政、财政、交通运输、水务、商务、文体旅游广电、卫生健康、林业和草原等相关部门应当根据职责分工，做好美丽乡村建设相关工作。
依明示要求办理
-/
def check_8935f8495fab_5 : Rule := ⟨"市、县（区）人民政府发展和改革、自然资源和规划、生态环境、教育、工业和信息化、民政、财政、交通运输、水务、商务、文体旅游广电、卫生健康、林业和草原等相关部门", .instruction, "根据职责分工", "做好美丽乡村建设相关工作"⟩
theorem rule_8935f8495fab_5 (e : Evidence) :
    review check_8935f8495fab_5 e = .missing ↔ gap check_8935f8495fab_5 e :=
  gap_iff check_8935f8495fab_5 e
example : tests check_8935f8495fab_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十四条（节选）　县（区）人民政府及相关部门、乡（镇）人民政府应当根据各自职责，保障村庄广播、电视、电话、网络、邮政等公共通信设施齐全、信号通畅，
依明示要求办理
-/
def check_8935f8495fab_14 : Rule := ⟨"县（区）人民政府及相关部门、乡（镇）人民政府", .instruction, "根据各自职责", "保障村庄广播、电视、电话、网络、邮政等公共通信设施齐全、信号通畅"⟩
theorem rule_8935f8495fab_14 (e : Evidence) :
    review check_8935f8495fab_14 e = .missing ↔ gap check_8935f8495fab_14 e :=
  gap_iff check_8935f8495fab_14 e
example : tests check_8935f8495fab_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十八条（节选）　市、县（区）、乡（镇）人民政府应当根据乡村服务需求，完善养老机构规划布局，
根据实际情况办理
-/
def check_8935f8495fab_18 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .circumstance, "根据乡村服务需求", "完善养老机构规划布局"⟩
theorem rule_8935f8495fab_18 (e : Evidence) :
    review check_8935f8495fab_18 e = .missing ↔ gap check_8935f8495fab_18 e :=
  gap_iff check_8935f8495fab_18 e
example : tests check_8935f8495fab_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
