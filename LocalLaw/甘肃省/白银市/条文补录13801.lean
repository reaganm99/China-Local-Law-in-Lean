import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第七条（节选）　广播、电视、报刊和网站等媒体应当开展养犬知识的公益宣传，引导养犬人形成良好的养犬习惯。
适用语境与履行义务
-/
def check_c6cc90aee13c_7 : Rule :=
  ⟨"广播、电视、报刊和网站等媒体", "广播、电视、报刊和网站等媒体", "", "开展养犬知识的公益宣传，引导养犬人形成良好的养犬习惯", .duty⟩
theorem rule_c6cc90aee13c_7 (e : Evidence) :
    review check_c6cc90aee13c_7 e = outcome check_c6cc90aee13c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6cc90aee13c_7.context = .yes ∧ e.party check_c6cc90aee13c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6cc90aee13c_7.action = .yes ∧ qualification check_c6cc90aee13c_7 e = .yes :=
  review_iff check_c6cc90aee13c_7 e
example : tests check_c6cc90aee13c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十六条（节选）　市人民政府对平台诉求受理、办理工作不力、诉求反映集中的县（区）人民政府或者市人民政府有关工作部门，可以约谈主要负责人，要求采取有效措施限期整改。
适用语境与选择办理
-/
def check_6a8630801f77_26 : Rule :=
  ⟨"市人民政府对平台诉求受理、办理工作不力、诉求反映集中的县（区）人民政府或者市人民政府有关工作部门", "市人民政府对平台诉求受理、办理工作不力、诉求反映集中的县（区）人民政府或者市人民政府有关工作部门", "", "约谈主要负责人，要求采取有效措施限期整改", .choice⟩
theorem rule_6a8630801f77_26 (e : Evidence) :
    review check_6a8630801f77_26 e = outcome check_6a8630801f77_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a8630801f77_26.context = .yes ∧ e.party check_6a8630801f77_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a8630801f77_26.action = .yes ∧ qualification check_6a8630801f77_26 e = .yes :=
  review_iff check_6a8630801f77_26 e
example : tests check_6a8630801f77_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二十二条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
适用语境与禁止行为
-/
def check_0dfddc58cb18_22 : Rule :=
  ⟨"在堤防和护堤地", "在堤防和护堤地", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动", .ban⟩
theorem rule_0dfddc58cb18_22 (e : Evidence) :
    review check_0dfddc58cb18_22 e = outcome check_0dfddc58cb18_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dfddc58cb18_22.context = .yes ∧ e.party check_0dfddc58cb18_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dfddc58cb18_22.action = .yes ∧ qualification check_0dfddc58cb18_22 e = .yes :=
  review_iff check_0dfddc58cb18_22 e
example : tests check_0dfddc58cb18_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
