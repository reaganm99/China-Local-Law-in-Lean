import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十三条（节选）　在建筑施工中产生的噪声，不得超过建筑施工场界噪声排放标准。
适用语境与禁止行为
-/
def check_b1ed619d3fc4_13 : Rule :=
  ⟨"在建筑施工中产生的噪声", "在建筑施工中产生的噪声", "", "超过建筑施工场界噪声排放标准", .ban⟩
theorem rule_b1ed619d3fc4_13 (e : Evidence) :
    review check_b1ed619d3fc4_13 e = outcome check_b1ed619d3fc4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ed619d3fc4_13.context = .yes ∧ e.party check_b1ed619d3fc4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ed619d3fc4_13.action = .yes ∧ qualification check_b1ed619d3fc4_13 e = .yes :=
  review_iff check_b1ed619d3fc4_13 e
example : tests check_b1ed619d3fc4_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第五条（节选）　其他有关部门应当按照各自职责做好矛盾纠纷多元化解工作，依法妥善化解职责范围内的矛盾纠纷。
适用语境与履行义务
-/
def check_cc412dd96e5b_5 : Rule :=
  ⟨"其他有关部门", "其他有关部门", "", "按照各自职责做好矛盾纠纷多元化解工作，依法妥善化解职责范围内的矛盾纠纷", .duty⟩
theorem rule_cc412dd96e5b_5 (e : Evidence) :
    review check_cc412dd96e5b_5 e = outcome check_cc412dd96e5b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc412dd96e5b_5.context = .yes ∧ e.party check_cc412dd96e5b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc412dd96e5b_5.action = .yes ∧ qualification check_cc412dd96e5b_5 e = .yes :=
  review_iff check_cc412dd96e5b_5 e
example : tests check_cc412dd96e5b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十九条（节选）　在水域内鱼、虾、蟹、贝洄游通道建闸、筑坝，建设单位应当建造过鱼设施。
适用语境与履行义务
-/
def check_7d4f54d272e5_19 : Rule :=
  ⟨"在水域内鱼、虾、蟹、贝洄游通道建闸、筑坝", "建设单位", "", "建造过鱼设施", .duty⟩
theorem rule_7d4f54d272e5_19 (e : Evidence) :
    review check_7d4f54d272e5_19 e = outcome check_7d4f54d272e5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d4f54d272e5_19.context = .yes ∧ e.party check_7d4f54d272e5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d4f54d272e5_19.action = .yes ∧ qualification check_7d4f54d272e5_19 e = .yes :=
  review_iff check_7d4f54d272e5_19 e
example : tests check_7d4f54d272e5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
