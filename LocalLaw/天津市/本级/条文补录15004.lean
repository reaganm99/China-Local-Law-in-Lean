import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十一条（节选）　市和区人民政府及有关部门应当支持举办医疗卫生、养老健康、教育培训等民生保障方面会展活动，为优化公共服务供给、满足群众多样化需求提供会展服务。
明示主体的整句履行义务
-/
def check_cadd6af4b158_21 : Rule :=
  ⟨"市和区人民政府及有关部门", "市和区人民政府及有关部门", "", "支持举办医疗卫生、养老健康、教育培训等民生保障方面会展活动，为优化公共服务供给、满足群众多样化需求提供会展服务", .duty⟩
theorem rule_cadd6af4b158_21 (e : Evidence) :
    review check_cadd6af4b158_21 e = outcome check_cadd6af4b158_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadd6af4b158_21.context = .yes ∧ e.party check_cadd6af4b158_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadd6af4b158_21.action = .yes ∧ qualification check_cadd6af4b158_21 e = .yes :=
  review_iff check_cadd6af4b158_21 e
example : tests check_cadd6af4b158_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十三条（节选）　公安交通管理部门应当加强道路交通法律法规和安全知识宣传教育，倡导文明出行，依法制止、纠正、处罚交通违法行为。
明示主体的整句履行义务
-/
def check_11b3d906f18f_13 : Rule :=
  ⟨"公安交通管理部门", "公安交通管理部门", "", "加强道路交通法律法规和安全知识宣传教育，倡导文明出行，依法制止、纠正、处罚交通违法行为", .duty⟩
theorem rule_11b3d906f18f_13 (e : Evidence) :
    review check_11b3d906f18f_13 e = outcome check_11b3d906f18f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b3d906f18f_13.context = .yes ∧ e.party check_11b3d906f18f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b3d906f18f_13.action = .yes ∧ qualification check_11b3d906f18f_13 e = .yes :=
  review_iff check_11b3d906f18f_13 e
example : tests check_11b3d906f18f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第四十八条（节选）　公安机关交通管理部门应当根据道路和交通流量的具体情况，加强对摩托车的管理。
明示主体的整句履行义务
-/
def check_a97898b6f428_48 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据道路和交通流量的具体情况，加强对摩托车的管理", .duty⟩
theorem rule_a97898b6f428_48 (e : Evidence) :
    review check_a97898b6f428_48 e = outcome check_a97898b6f428_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97898b6f428_48.context = .yes ∧ e.party check_a97898b6f428_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97898b6f428_48.action = .yes ∧ qualification check_a97898b6f428_48 e = .yes :=
  review_iff check_a97898b6f428_48 e
example : tests check_a97898b6f428_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
