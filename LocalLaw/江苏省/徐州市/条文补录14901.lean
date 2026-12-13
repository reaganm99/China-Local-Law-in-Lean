import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第七条（节选）　居（村）民委员会应当建立房屋使用安全日常巡查和报告制度，开展日常巡查工作，对巡查中发现的房屋使用安全问题及隐患，及时报告镇人民政府、街道办事处。
明示主体的整句履行义务
-/
def check_63d14417e4a3_7 : Rule :=
  ⟨"居（村）民委员会", "居（村）民委员会", "", "建立房屋使用安全日常巡查和报告制度，开展日常巡查工作，对巡查中发现的房屋使用安全问题及隐患，及时报告镇人民政府、街道办事处", .duty⟩
theorem rule_63d14417e4a3_7 (e : Evidence) :
    review check_63d14417e4a3_7 e = outcome check_63d14417e4a3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_63d14417e4a3_7.context = .yes ∧ e.party check_63d14417e4a3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63d14417e4a3_7.action = .yes ∧ qualification check_63d14417e4a3_7 e = .yes :=
  review_iff check_63d14417e4a3_7 e
example : tests check_63d14417e4a3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当推动智慧消防建设，将其纳入数字城市建设规划。
明示主体的整句履行义务
-/
def check_352ab8a51149_33 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "推动智慧消防建设，将其纳入数字城市建设规划", .duty⟩
theorem rule_352ab8a51149_33 (e : Evidence) :
    review check_352ab8a51149_33 e = outcome check_352ab8a51149_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_33.context = .yes ∧ e.party check_352ab8a51149_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_33.action = .yes ∧ qualification check_352ab8a51149_33 e = .yes :=
  review_iff check_352ab8a51149_33 e
example : tests check_352ab8a51149_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三条（节选）　开发区、工业园区、旅游度假区等各类园区管理机构应当按照本级人民政府赋予的职责，做好管理区域内有关消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
明示主体的整句履行义务
-/
def check_87418de26d2b_3 : Rule :=
  ⟨"开发区、工业园区、旅游度假区等各类园区管理机构", "开发区、工业园区、旅游度假区等各类园区管理机构", "", "按照本级人民政府赋予的职责，做好管理区域内有关消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责", .duty⟩
theorem rule_87418de26d2b_3 (e : Evidence) :
    review check_87418de26d2b_3 e = outcome check_87418de26d2b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_3.context = .yes ∧ e.party check_87418de26d2b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_3.action = .yes ∧ qualification check_87418de26d2b_3 e = .yes :=
  review_iff check_87418de26d2b_3 e
example : tests check_87418de26d2b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
