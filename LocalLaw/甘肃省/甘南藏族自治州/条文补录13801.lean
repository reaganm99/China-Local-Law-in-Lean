import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十三条（节选）　建立立法项目库、编制五年立法规划和拟订年度立法计划，应当在自治州范围内广泛征集立法项目建议，认真研究代表议案和建议，科学论证评估，根据自治州经济和社会发展需求，确定单行条例、地方性法规等立法项目，提高立法的及时性、针对性、系统性、科学性。
适用语境与履行义务
-/
def check_e170ceb835b4_13 : Rule :=
  ⟨"建立立法项目库、编制五年立法规划和拟订年度立法计划", "建立立法项目库、编制五年立法规划和拟订年度立法计划", "", "在自治州范围内广泛征集立法项目建议，认真研究代表议案和建议，科学论证评估，根据自治州经济和社会发展需求，确定单行条例、地方性法规等立法项目，提高立法的及时性、针对性、系统性、科学性", .duty⟩
theorem rule_e170ceb835b4_13 (e : Evidence) :
    review check_e170ceb835b4_13 e = outcome check_e170ceb835b4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e170ceb835b4_13.context = .yes ∧ e.party check_e170ceb835b4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e170ceb835b4_13.action = .yes ∧ qualification check_e170ceb835b4_13 e = .yes :=
  review_iff check_e170ceb835b4_13 e
example : tests check_e170ceb835b4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五十条（节选）　自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院、自治州人民代表大会有关专门委员会以及县（市）人民代表大会常务委员会可以书面向自治州人民代表大会常务委员会提出自治条例、单行条例和地方性法规解释的要求。
适用语境与选择办理
-/
def check_e170ceb835b4_50 : Rule :=
  ⟨"自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院、自治州人民代表大会有关专门委员会以及县（市）人民代表大会常务委员会", "自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院、自治州人民代表大会有关专门委员会以及县（市）人民代表大会常务委员会", "", "书面向自治州人民代表大会常务委员会提出自治条例、单行条例和地方性法规解释的要求", .choice⟩
theorem rule_e170ceb835b4_50 (e : Evidence) :
    review check_e170ceb835b4_50 e = outcome check_e170ceb835b4_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e170ceb835b4_50.context = .yes ∧ e.party check_e170ceb835b4_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e170ceb835b4_50.action = .yes ∧ qualification check_e170ceb835b4_50 e = .yes :=
  review_iff check_e170ceb835b4_50 e
example : tests check_e170ceb835b4_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
