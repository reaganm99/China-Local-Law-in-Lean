import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十七条（节选）　县（市）人民政府住房和城乡建设主管部门应当划定供热设施安全保护范围。
明示主体的整句履行义务
-/
def check_787e04958ef7_17 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "县（市）人民政府住房和城乡建设主管部门", "", "划定供热设施安全保护范围", .duty⟩
theorem rule_787e04958ef7_17 (e : Evidence) :
    review check_787e04958ef7_17 e = outcome check_787e04958ef7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_17.context = .yes ∧ e.party check_787e04958ef7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_17.action = .yes ∧ qualification check_787e04958ef7_17 e = .yes :=
  review_iff check_787e04958ef7_17 e
example : tests check_787e04958ef7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十七条（节选）　州、县（市）人民政府应当建立健全供热应急保障制度，组织编制本行政区域的供热应急预案，有效应对供热突发事件，做好供热应急处置工作。
明示主体的整句履行义务
-/
def check_787e04958ef7_27 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立健全供热应急保障制度，组织编制本行政区域的供热应急预案，有效应对供热突发事件，做好供热应急处置工作", .duty⟩
theorem rule_787e04958ef7_27 (e : Evidence) :
    review check_787e04958ef7_27 e = outcome check_787e04958ef7_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_787e04958ef7_27.context = .yes ∧ e.party check_787e04958ef7_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_787e04958ef7_27.action = .yes ∧ qualification check_787e04958ef7_27 e = .yes :=
  review_iff check_787e04958ef7_27 e
example : tests check_787e04958ef7_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十二条（节选）　县（市）人民政府公安机关交通管理部门应当会同住房和城乡建设等部门根据机动车停车场专项规划、城市道路交通状况和居民停车需求等情况，科学设置路内停车泊位，确定停放时段及收费标准，向社会公布后实施。
明示主体的整句履行义务
-/
def check_f50eb2e5cae2_12 : Rule :=
  ⟨"县（市）人民政府公安机关交通管理部门", "县（市）人民政府公安机关交通管理部门", "", "会同住房和城乡建设等部门根据机动车停车场专项规划、城市道路交通状况和居民停车需求等情况，科学设置路内停车泊位，确定停放时段及收费标准，向社会公布后实施", .duty⟩
theorem rule_f50eb2e5cae2_12 (e : Evidence) :
    review check_f50eb2e5cae2_12 e = outcome check_f50eb2e5cae2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50eb2e5cae2_12.context = .yes ∧ e.party check_f50eb2e5cae2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50eb2e5cae2_12.action = .yes ∧ qualification check_f50eb2e5cae2_12 e = .yes :=
  review_iff check_f50eb2e5cae2_12 e
example : tests check_f50eb2e5cae2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
