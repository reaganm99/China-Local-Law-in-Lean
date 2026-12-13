import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第二十一条（节选）　快递企业、智能快件箱运营企业及其从业人员应当保护用户信息安全和通信秘密，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0f20c2466ad0_21 : Rule :=
  ⟨"本条适用范围与共同条件", "快递企业、智能快件箱运营企业及其从业人员", "", "保护用户信息安全和通信秘密", .duty⟩
theorem rule_0f20c2466ad0_21 (e : Evidence) :
    review check_0f20c2466ad0_21 e = outcome check_0f20c2466ad0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f20c2466ad0_21.context = .yes ∧ e.party check_0f20c2466ad0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f20c2466ad0_21.action = .yes ∧ qualification check_0f20c2466ad0_21 e = .yes :=
  review_iff check_0f20c2466ad0_21 e
example : tests check_0f20c2466ad0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第二十五条（节选）　未经检测合格的电梯，不得继续使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_729e86370a9c_25 : Rule :=
  ⟨"未经检测合格的电梯，", "本分句依上下文确定的适用主体", "", "继续使用", .ban⟩
theorem rule_729e86370a9c_25 (e : Evidence) :
    review check_729e86370a9c_25 e = outcome check_729e86370a9c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_729e86370a9c_25.context = .yes ∧ e.party check_729e86370a9c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_729e86370a9c_25.action = .yes ∧ qualification check_729e86370a9c_25 e = .yes :=
  review_iff check_729e86370a9c_25 e
example : tests check_729e86370a9c_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
