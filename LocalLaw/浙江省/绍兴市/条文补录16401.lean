import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十三条（节选）　高层次人才可以按照规定在落户、子女入托入学、配偶就业、医疗保健以及文体休闲、交通出行等方面享受相关优惠政策和便捷服务。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfb2d66d102a_43 : Rule :=
  ⟨"高层次人才", "本分句依上下文确定的适用主体", "", "按照规定在落户、子女入托入学、配偶就业、医疗保健以及文体休闲、交通出行等方面享受相关优惠政策和便捷服务", .choice⟩
theorem rule_cfb2d66d102a_43 (e : Evidence) :
    review check_cfb2d66d102a_43 e = outcome check_cfb2d66d102a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfb2d66d102a_43.context = .yes ∧ e.party check_cfb2d66d102a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfb2d66d102a_43.action = .yes ∧ qualification check_cfb2d66d102a_43 e = .yes :=
  review_iff check_cfb2d66d102a_43 e
example : tests check_cfb2d66d102a_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三十条（节选）　规划车位、车库应当配建电动汽车充电设施或者预留建设安装条件。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c234ef54cf3c_30 : Rule :=
  ⟨"规划车位、车库", "本分句依上下文确定的适用主体", "", "配建电动汽车充电设施或者预留建设安装条件", .duty⟩
theorem rule_c234ef54cf3c_30 (e : Evidence) :
    review check_c234ef54cf3c_30 e = outcome check_c234ef54cf3c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c234ef54cf3c_30.context = .yes ∧ e.party check_c234ef54cf3c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c234ef54cf3c_30.action = .yes ∧ qualification check_c234ef54cf3c_30 e = .yes :=
  review_iff check_c234ef54cf3c_30 e
example : tests check_c234ef54cf3c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
