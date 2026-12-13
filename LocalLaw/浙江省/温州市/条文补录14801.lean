import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对新时代“两个健康”先行区建设工作的领导，建立健全建设工作协调机制，统筹政策制定，督促检查政策落实，协调建设工作中的重大问题，并确定具体工作机构负责日常指导、组织和协调。
机构身份与应办事项记录
-/
def check_9fe79acee7f5_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强对新时代“两个健康”先行区建设工作的领导，建立健全建设工作协调机制，统筹政策制定，督促检查政策落实，协调建设工作中的重大问题，并确定具体工作机构负责日常指导、组织和协调", .duty⟩
theorem rule_9fe79acee7f5_4 (e : Evidence) :
    review check_9fe79acee7f5_4 e = finding check_9fe79acee7f5_4.role true ↔ e.sameCase = true ∧
    e.identity check_9fe79acee7f5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fe79acee7f5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fe79acee7f5_4.office check_9fe79acee7f5_4.remit = .yes :=
  seen_iff check_9fe79acee7f5_4 e
example : tests check_9fe79acee7f5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十二条（节选）　市、县（市、区）人民政府可以根据需要，依法组织设立专门用途基金支持企业纾危解困，防范化解金融风险。
机构身份与可选事项记录
-/
def check_9fe79acee7f5_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "根据需要，依法组织设立专门用途基金支持企业纾危解困，防范化解金融风险", .permission⟩
theorem rule_9fe79acee7f5_12 (e : Evidence) :
    review check_9fe79acee7f5_12 e = finding check_9fe79acee7f5_12.role true ↔ e.sameCase = true ∧
    e.identity check_9fe79acee7f5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9fe79acee7f5_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9fe79acee7f5_12.office check_9fe79acee7f5_12.remit = .yes :=
  seen_iff check_9fe79acee7f5_12 e
example : tests check_9fe79acee7f5_12 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第六条（节选）　市、县（市、区）城市管理部门及其他有关部门应当建立健全信息公开制度，完善公众参与机制，在市政设施管理活动中充分听取和尊重公众意见。
机构身份与应办事项记录
-/
def check_dc034aa30139_6 : Rule :=
  ⟨"市、县（市、区）城市管理部门及其他有关部门", "建立健全信息公开制度，完善公众参与机制，在市政设施管理活动中充分听取和尊重公众意见", .duty⟩
theorem rule_dc034aa30139_6 (e : Evidence) :
    review check_dc034aa30139_6 e = finding check_dc034aa30139_6.role true ↔ e.sameCase = true ∧
    e.identity check_dc034aa30139_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc034aa30139_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc034aa30139_6.office check_dc034aa30139_6.remit = .yes :=
  seen_iff check_dc034aa30139_6 e
example : tests check_dc034aa30139_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
