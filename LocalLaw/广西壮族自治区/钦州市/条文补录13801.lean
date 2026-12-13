import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十三条（节选）　对历史建筑和其他具有保护价值的建筑，其所有权人或者使用人可以通过合资、合作、委托管理等方式，与有关单位和个人进行保护性开发利用。
适用语境与选择办理
-/
def check_c2d1111a3d47_33 : Rule :=
  ⟨"对历史建筑和其他具有保护价值的建筑", "其所有权人或者使用人", "", "通过合资、合作、委托管理等方式，与有关单位和个人进行保护性开发利用", .choice⟩
theorem rule_c2d1111a3d47_33 (e : Evidence) :
    review check_c2d1111a3d47_33 e = outcome check_c2d1111a3d47_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2d1111a3d47_33.context = .yes ∧ e.party check_c2d1111a3d47_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2d1111a3d47_33.action = .yes ∧ qualification check_c2d1111a3d47_33 e = .yes :=
  review_iff check_c2d1111a3d47_33 e
example : tests check_c2d1111a3d47_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
限定方式与选择办理
-/
def check_43791976b6d3_55 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会", "县（区）人民代表大会常务委员会", "书面", "向市人民代表大会常务委员会提出地方性法规解释要求", .choice⟩
theorem rule_43791976b6d3_55 (e : Evidence) :
    review check_43791976b6d3_55 e = outcome check_43791976b6d3_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_43791976b6d3_55.context = .yes ∧ e.party check_43791976b6d3_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43791976b6d3_55.action = .yes ∧ qualification check_43791976b6d3_55 e = .yes :=
  review_iff check_43791976b6d3_55 e
example : tests check_43791976b6d3_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
