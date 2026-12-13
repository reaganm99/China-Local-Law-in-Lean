import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第七条（节选）　业主委员会、物业服务人或者其他管理人应当配合有关单位做好养犬宣传教育、矛盾纠纷调解以及建立和完善住宅小区养犬数量、种类等信息台账工作。
适用语境与履行义务
-/
def check_e9d04fe8975e_7 : Rule :=
  ⟨"业主委员会、物业服务人或者其他管理人", "业主委员会、物业服务人或者其他管理人", "", "配合有关单位做好养犬宣传教育、矛盾纠纷调解以及建立和完善住宅小区养犬数量、种类等信息台账工作", .duty⟩
theorem rule_e9d04fe8975e_7 (e : Evidence) :
    review check_e9d04fe8975e_7 e = outcome check_e9d04fe8975e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9d04fe8975e_7.context = .yes ∧ e.party check_e9d04fe8975e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9d04fe8975e_7.action = .yes ∧ qualification check_e9d04fe8975e_7 e = .yes :=
  review_iff check_e9d04fe8975e_7 e
example : tests check_e9d04fe8975e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十三条（节选）　利用古树名木资源应当采取有效保护措施，并接受古树名木主管部门监督指导。
适用语境与履行义务
-/
def check_0a9fe1ffa936_23 : Rule :=
  ⟨"利用古树名木资源", "利用古树名木资源", "", "采取有效保护措施，并接受古树名木主管部门监督指导", .duty⟩
theorem rule_0a9fe1ffa936_23 (e : Evidence) :
    review check_0a9fe1ffa936_23 e = outcome check_0a9fe1ffa936_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a9fe1ffa936_23.context = .yes ∧ e.party check_0a9fe1ffa936_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a9fe1ffa936_23.action = .yes ∧ qualification check_0a9fe1ffa936_23 e = .yes :=
  review_iff check_0a9fe1ffa936_23 e
example : tests check_0a9fe1ffa936_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第九条（节选）　配套建设的城市公共交通设施应当与建设项目主体工程同步设计、同步建设、同步交付使用。
适用语境与履行义务
-/
def check_828faf43a59b_9 : Rule :=
  ⟨"配套建设的城市公共交通设施", "配套建设的城市公共交通设施", "", "与建设项目主体工程同步设计、同步建设、同步交付使用", .duty⟩
theorem rule_828faf43a59b_9 (e : Evidence) :
    review check_828faf43a59b_9 e = outcome check_828faf43a59b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_828faf43a59b_9.context = .yes ∧ e.party check_828faf43a59b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_828faf43a59b_9.action = .yes ∧ qualification check_828faf43a59b_9 e = .yes :=
  review_iff check_828faf43a59b_9 e
example : tests check_828faf43a59b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
