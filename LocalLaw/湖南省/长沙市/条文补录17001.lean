import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十七条（节选）　教育部门应当会同公安、城市管理和综合执法、市场监督管理等部门建立健全学生安全区域制度，完善校园及周边综合治理长效机制，做好安全防范工作。
同一主体整组行为的履行义务
-/
def check_0031ec4127a1_27 : Rule :=
  ⟨"本条适用范围与共同条件", "教育部门", "", "会同公安、城市管理和综合执法、市场监督管理等部门建立健全学生安全区域制度，完善校园及周边综合治理长效机制，做好安全防范工作", .duty⟩
theorem rule_0031ec4127a1_27 (e : Evidence) :
    review check_0031ec4127a1_27 e = outcome check_0031ec4127a1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0031ec4127a1_27.context = .yes ∧ e.party check_0031ec4127a1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0031ec4127a1_27.action = .yes ∧ qualification check_0031ec4127a1_27 e = .yes :=
  review_iff check_0031ec4127a1_27 e
example : tests check_0031ec4127a1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十六条（节选）　轨道交通建设单位、运营单位应当配套建设应急救援场所，配备相应的设施、设备和物资、装备，成立应急管理领导机构和具体办事机构，组建应急咨询专家组和应急救援队伍，定期组织应急培训、演练，完善应急值守和报告制度，建立与全市应急保障体系联动的机制。
同一主体整组行为的履行义务
-/
def check_22e2bec29548_66 : Rule :=
  ⟨"本条适用范围与共同条件", "轨道交通建设单位、运营单位", "", "配套建设应急救援场所，配备相应的设施、设备和物资、装备，成立应急管理领导机构和具体办事机构，组建应急咨询专家组和应急救援队伍，定期组织应急培训、演练，完善应急值守和报告制度，建立与全市应急保障体系联动的机制", .duty⟩
theorem rule_22e2bec29548_66 (e : Evidence) :
    review check_22e2bec29548_66 e = outcome check_22e2bec29548_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e2bec29548_66.context = .yes ∧ e.party check_22e2bec29548_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e2bec29548_66.action = .yes ∧ qualification check_22e2bec29548_66 e = .yes :=
  review_iff check_22e2bec29548_66 e
example : tests check_22e2bec29548_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
