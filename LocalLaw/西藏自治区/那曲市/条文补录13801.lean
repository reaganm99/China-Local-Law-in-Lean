import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第七条（节选）　公民应当坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，增强国家意识、公民意识、法治意识，自觉遵守法律法规、公序良俗、文明公约和其他文明行为规范，践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬“老西藏精神”“两路”精神，弘扬传统美德，遵守社会公德、职业道德、家庭美德，提高个人品德修养。
适用语境与履行义务
-/
def check_ab5c970de08e_7 : Rule :=
  ⟨"公民", "公民", "", "坚定对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，增强国家意识、公民意识、法治意识，自觉遵守法律法规、公序良俗、文明公约和其他文明行为规范，践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬“老西藏精神”“两路”精神，弘扬传统美德，遵守社会公德、职业道德、家庭美德，提高个人品德修养", .duty⟩
theorem rule_ab5c970de08e_7 (e : Evidence) :
    review check_ab5c970de08e_7 e = outcome check_ab5c970de08e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab5c970de08e_7.context = .yes ∧ e.party check_ab5c970de08e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab5c970de08e_7.action = .yes ∧ qualification check_ab5c970de08e_7 e = .yes :=
  review_iff check_ab5c970de08e_7 e
example : tests check_ab5c970de08e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
