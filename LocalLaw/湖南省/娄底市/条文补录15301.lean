import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十三条（节选）　孙水河流域县级以上人民政府农业农村、林业等主管部门应当指导流域内的农业生产经营者科学种植和养殖，科学合理施用农药、化肥等农业投入品，科学处置农业废弃物，防控面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eda45f650239_23 : Rule :=
  ⟨"孙水河流域县级以上人民政府农业农村、林业等主管部门", "孙水河流域县级以上人民政府农业农村、林业等主管部门", "", "指导流域内的农业生产经营者科学种植和养殖，科学合理施用农药、化肥等农业投入品，科学处置农业废弃物，防控面源污染", .duty⟩
theorem rule_eda45f650239_23 (e : Evidence) :
    review check_eda45f650239_23 e = outcome check_eda45f650239_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_eda45f650239_23.context = .yes ∧ e.party check_eda45f650239_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eda45f650239_23.action = .yes ∧ qualification check_eda45f650239_23 e = .yes :=
  review_iff check_eda45f650239_23 e
example : tests check_eda45f650239_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十六条（节选）　已经建成的，应当限期退出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b65071f4cc50_16 : Rule :=
  ⟨"已经建成的，", "本分句依上下文确定的适用主体", "", "限期退出", .duty⟩
theorem rule_b65071f4cc50_16 (e : Evidence) :
    review check_b65071f4cc50_16 e = outcome check_b65071f4cc50_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65071f4cc50_16.context = .yes ∧ e.party check_b65071f4cc50_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65071f4cc50_16.action = .yes ∧ qualification check_b65071f4cc50_16 e = .yes :=
  review_iff check_b65071f4cc50_16 e
example : tests check_b65071f4cc50_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
