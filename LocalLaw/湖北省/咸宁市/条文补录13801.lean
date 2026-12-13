import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全古桂花树保护工作投诉、举报制度。
适用语境与履行义务
-/
def check_1d395759dc42_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立健全古桂花树保护工作投诉、举报制度", .duty⟩
theorem rule_1d395759dc42_27 (e : Evidence) :
    review check_1d395759dc42_27 e = outcome check_1d395759dc42_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d395759dc42_27.context = .yes ∧ e.party check_1d395759dc42_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d395759dc42_27.action = .yes ∧ qualification check_1d395759dc42_27 e = .yes :=
  review_iff check_1d395759dc42_27 e
example : tests check_1d395759dc42_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当建立健全城市管理工作投诉、举报制度。
适用语境与履行义务
-/
def check_750efd66a66d_46 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立健全城市管理工作投诉、举报制度", .duty⟩
theorem rule_750efd66a66d_46 (e : Evidence) :
    review check_750efd66a66d_46 e = outcome check_750efd66a66d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_750efd66a66d_46.context = .yes ∧ e.party check_750efd66a66d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750efd66a66d_46.action = .yes ∧ qualification check_750efd66a66d_46 e = .yes :=
  review_iff check_750efd66a66d_46 e
example : tests check_750efd66a66d_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十八条（节选）　对已经依法办理审批手续的既有住宅加装电梯工程，相关业主和物业服务企业应当提供必要的施工便利。
适用语境与履行义务
-/
def check_d9457914818a_28 : Rule :=
  ⟨"对已经依法办理审批手续的既有住宅加装电梯工程", "相关业主和物业服务企业", "", "提供必要的施工便利", .duty⟩
theorem rule_d9457914818a_28 (e : Evidence) :
    review check_d9457914818a_28 e = outcome check_d9457914818a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9457914818a_28.context = .yes ∧ e.party check_d9457914818a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9457914818a_28.action = .yes ∧ qualification check_d9457914818a_28 e = .yes :=
  review_iff check_d9457914818a_28 e
example : tests check_d9457914818a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第七条（节选）　流域镇人民政府负责辖区内西凉湖保护工作，组织开展日常巡查和保洁等活动，发现损害生态环境的行为及时依法处理或者报告有权处理的单位。
适用语境与行使权利
-/
def check_d9d13e4a2565_7 : Rule :=
  ⟨"流域镇人民政府负责辖区内西凉湖保护工作，组织开展日常巡查和保洁等活动", "发现损害生态环境的行为及时依法处理或者报告", "", "处理的单位", .right⟩
theorem rule_d9d13e4a2565_7 (e : Evidence) :
    review check_d9d13e4a2565_7 e = outcome check_d9d13e4a2565_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9d13e4a2565_7.context = .yes ∧ e.party check_d9d13e4a2565_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9d13e4a2565_7.action = .yes ∧ qualification check_d9d13e4a2565_7 e = .yes :=
  review_iff check_d9d13e4a2565_7 e
example : tests check_d9d13e4a2565_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
