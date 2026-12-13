import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第二十二条（节选）　居住证持有人在居住地依法享有的基本公共服务和权益保障受法律保护，任何单位和个人不得侵害。
适用语境与禁止行为
-/
def check_6a37607592b5_22 : Rule :=
  ⟨"居住证持有人在居住地依法享有的基本公共服务和权益保障受法律保护", "任何单位和个人", "", "侵害", .ban⟩
theorem rule_6a37607592b5_22 (e : Evidence) :
    review check_6a37607592b5_22 e = outcome check_6a37607592b5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a37607592b5_22.context = .yes ∧ e.party check_6a37607592b5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a37607592b5_22.action = .yes ∧ qualification check_6a37607592b5_22 e = .yes :=
  review_iff check_6a37607592b5_22 e
example : tests check_6a37607592b5_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十八条（节选）　不具备文物安全条件或者未经市文物行政管理部门检查验收的单位，不得收藏或者展出国家珍贵文物。
适用语境与禁止行为
-/
def check_57bc783eebab_18 : Rule :=
  ⟨"不具备文物安全条件或者未经市文物行政管理部门检查验收的单位", "不具备文物安全条件或者未经市文物行政管理部门检查验收的单位", "", "收藏或者展出国家珍贵文物", .ban⟩
theorem rule_57bc783eebab_18 (e : Evidence) :
    review check_57bc783eebab_18 e = outcome check_57bc783eebab_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_57bc783eebab_18.context = .yes ∧ e.party check_57bc783eebab_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57bc783eebab_18.action = .yes ∧ qualification check_57bc783eebab_18 e = .yes :=
  review_iff check_57bc783eebab_18 e
example : tests check_57bc783eebab_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十九条（节选）　有条件的村庄，可以建设文化广场、体育健身设施、农村骨灰堂或者公益性公墓等公益设施。
适用语境与选择办理
-/
def check_77217e2e99d3_19 : Rule :=
  ⟨"有条件的村庄", "有条件的村庄", "", "建设文化广场、体育健身设施、农村骨灰堂或者公益性公墓等公益设施", .choice⟩
theorem rule_77217e2e99d3_19 (e : Evidence) :
    review check_77217e2e99d3_19 e = outcome check_77217e2e99d3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_77217e2e99d3_19.context = .yes ∧ e.party check_77217e2e99d3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77217e2e99d3_19.action = .yes ∧ qualification check_77217e2e99d3_19 e = .yes :=
  review_iff check_77217e2e99d3_19 e
example : tests check_77217e2e99d3_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
