import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三十一条（节选）　逾期不采取治理措施的，州水行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法单位或者个人承担。
同一主体整组行为的选择办理
-/
def check_edd8197f25fa_31 : Rule :=
  ⟨"逾期不采取治理措施的", "州水行政主管部门", "", "指定有治理能力的单位代为治理，所需费用由违法单位或者个人承担", .choice⟩
theorem rule_edd8197f25fa_31 (e : Evidence) :
    review check_edd8197f25fa_31 e = outcome check_edd8197f25fa_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd8197f25fa_31.context = .yes ∧ e.party check_edd8197f25fa_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd8197f25fa_31.action = .yes ∧ qualification check_edd8197f25fa_31 e = .yes :=
  review_iff check_edd8197f25fa_31 e
example : tests check_edd8197f25fa_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十三条（节选）　饲养犬只的单位和个人应当按照市人民政府农业农村主管部门的要求做好犬只强制免疫工作。
同一主体整组行为的履行义务
-/
def check_e574ee3bd24c_43 : Rule :=
  ⟨"本条适用范围与共同条件", "饲养犬只的单位和个人", "", "按照市人民政府农业农村主管部门的要求做好犬只强制免疫工作", .duty⟩
theorem rule_e574ee3bd24c_43 (e : Evidence) :
    review check_e574ee3bd24c_43 e = outcome check_e574ee3bd24c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_43.context = .yes ∧ e.party check_e574ee3bd24c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_43.action = .yes ∧ qualification check_e574ee3bd24c_43 e = .yes :=
  review_iff check_e574ee3bd24c_43 e
example : tests check_e574ee3bd24c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
