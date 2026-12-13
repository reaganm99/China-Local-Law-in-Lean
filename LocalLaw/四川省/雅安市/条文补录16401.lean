import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第十五条（节选）　建设其他项目，其污染物排放不得超过国家和地方规定的排放标准。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8eb83104e554_15 : Rule :=
  ⟨"建设其他项目，其污染物排放", "本分句依上下文确定的适用主体", "", "超过国家和地方规定的排放标准", .ban⟩
theorem rule_8eb83104e554_15 (e : Evidence) :
    review check_8eb83104e554_15 e = outcome check_8eb83104e554_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb83104e554_15.context = .yes ∧ e.party check_8eb83104e554_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb83104e554_15.action = .yes ∧ qualification check_8eb83104e554_15 e = .yes :=
  review_iff check_8eb83104e554_15 e
example : tests check_8eb83104e554_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十三条（节选）　饮用水水源一级保护区内禁止使用化肥，饮用水水源二级保护区内限制使用化肥。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8eb83104e554_43 : Rule :=
  ⟨"饮用水水源一级保护区内", "本分句依上下文确定的适用主体", "", "使用化肥，饮用水水源二级保护区内限制使用化肥", .ban⟩
theorem rule_8eb83104e554_43 (e : Evidence) :
    review check_8eb83104e554_43 e = outcome check_8eb83104e554_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eb83104e554_43.context = .yes ∧ e.party check_8eb83104e554_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eb83104e554_43.action = .yes ∧ qualification check_8eb83104e554_43 e = .yes :=
  review_iff check_8eb83104e554_43 e
example : tests check_8eb83104e554_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
