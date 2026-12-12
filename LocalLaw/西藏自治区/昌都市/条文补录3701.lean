import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第八条（节选）　工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，应当有城市绿化主管部门参加审查，并将审查意见报城市规划主管部门。
当时履责分支核对
-/
def check_31bf17b1427c_8 : Rule := ⟨"工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有城市绿化主管部门参加审查，并将审查意见报城市规划主管部门"⟩
theorem rule_31bf17b1427c_8 (e : Evidence) :
    favorable (review check_31bf17b1427c_8 e) ↔ supported check_31bf17b1427c_8 e :=
  review_iff check_31bf17b1427c_8 e
example : tests check_31bf17b1427c_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十五条（节选）　采用公平竞争方式实施河道采砂许可的，应当综合考虑申请人报价、技术能力、信用、开采方案、河道修复能力等，优先选择信誉好、实力强、有河道修复能力的申请人。
条件履责分支核对
-/
def check_0bb8b763f17f_15 : Rule := ⟨"采用公平竞争方式实施河道采砂许可的", .caseFact, "", .duty, "综合考虑申请人报价、技术能力、信用、开采方案、河道修复能力等，优先选择信誉好、实力强、有河道修复能力的申请人"⟩
theorem rule_0bb8b763f17f_15 (e : Evidence) :
    favorable (review check_0bb8b763f17f_15 e) ↔ supported check_0bb8b763f17f_15 e :=
  review_iff check_0bb8b763f17f_15 e
example : tests check_0bb8b763f17f_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十二条（节选）　芒康盐井古盐田有损毁危险，所有人不具备修缮能力的，芒康县人民政府应当给予帮助。
条件履责分支核对
-/
def check_32a775fc5d39_12 : Rule := ⟨"芒康盐井古盐田有损毁危险，所有人不具备修缮能力的", .caseFact, "芒康县人民政府", .duty, "给予帮助"⟩
theorem rule_32a775fc5d39_12 (e : Evidence) :
    favorable (review check_32a775fc5d39_12 e) ↔ supported check_32a775fc5d39_12 e :=
  review_iff check_32a775fc5d39_12 e
example : tests check_32a775fc5d39_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十五条（节选）　饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整的，应当经原审批机关批准。
条件履责分支核对
-/
def check_a12d7e6b2700_15 : Rule := ⟨"饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整的", .caseFact, "", .duty, "经原审批机关批准"⟩
theorem rule_a12d7e6b2700_15 (e : Evidence) :
    favorable (review check_a12d7e6b2700_15 e) ↔ supported check_a12d7e6b2700_15 e :=
  review_iff check_a12d7e6b2700_15 e
example : tests check_a12d7e6b2700_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
