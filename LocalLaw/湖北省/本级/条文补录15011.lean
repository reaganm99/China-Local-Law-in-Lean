import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第三十一条（节选）　学校、幼儿园所在地县级人民政府及有关部门应当落实安全区域制度，健全安全预警评估制度，完善安全事故处理和风险化解机制。
明示主体的整句履行义务
-/
def check_1f657c3caf6d_31 : Rule :=
  ⟨"学校、幼儿园所在地县级人民政府及有关部门", "学校、幼儿园所在地县级人民政府及有关部门", "", "落实安全区域制度，健全安全预警评估制度，完善安全事故处理和风险化解机制", .duty⟩
theorem rule_1f657c3caf6d_31 (e : Evidence) :
    review check_1f657c3caf6d_31 e = outcome check_1f657c3caf6d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f657c3caf6d_31.context = .yes ∧ e.party check_1f657c3caf6d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f657c3caf6d_31.action = .yes ∧ qualification check_1f657c3caf6d_31 e = .yes :=
  review_iff check_1f657c3caf6d_31 e
example : tests check_1f657c3caf6d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第十八条（节选）　县级人民政府兵役机关应当每年组织兵役登记信息核验，确保兵役登记及时，信息准确完整。
明示主体的整句履行义务
-/
def check_968c326561c4_18 : Rule :=
  ⟨"县级人民政府兵役机关", "县级人民政府兵役机关", "", "每年组织兵役登记信息核验，确保兵役登记及时，信息准确完整", .duty⟩
theorem rule_968c326561c4_18 (e : Evidence) :
    review check_968c326561c4_18 e = outcome check_968c326561c4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_968c326561c4_18.context = .yes ∧ e.party check_968c326561c4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_968c326561c4_18.action = .yes ∧ qualification check_968c326561c4_18 e = .yes :=
  review_iff check_968c326561c4_18 e
example : tests check_968c326561c4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
