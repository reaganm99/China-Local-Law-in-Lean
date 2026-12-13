import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十三条（节选）　市、旗县区人民政府应当制定流域水生生物多样性保护方案，
首项明确行为的履行义务
-/
def check_48e279dddc45_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市、旗县区人民政府", "", "制定流域水生生物多样性保护方案", .duty⟩
theorem rule_48e279dddc45_23 (e : Evidence) :
    review check_48e279dddc45_23 e = outcome check_48e279dddc45_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e279dddc45_23.context = .yes ∧ e.party check_48e279dddc45_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e279dddc45_23.action = .yes ∧ qualification check_48e279dddc45_23 e = .yes :=
  review_iff check_48e279dddc45_23 e
example : tests check_48e279dddc45_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十五条（节选）　农药包装废弃物集中贮存场所，应当满足危险废物贮存标准和规范要求，
首项明确行为的履行义务
-/
def check_96e963d41a3b_25 : Rule :=
  ⟨"农药包装废弃物集中贮存场所，", "本分句依上下文确定的适用主体", "", "满足危险废物贮存标准和规范要求", .duty⟩
theorem rule_96e963d41a3b_25 (e : Evidence) :
    review check_96e963d41a3b_25 e = outcome check_96e963d41a3b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e963d41a3b_25.context = .yes ∧ e.party check_96e963d41a3b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e963d41a3b_25.action = .yes ∧ qualification check_96e963d41a3b_25 e = .yes :=
  review_iff check_96e963d41a3b_25 e
example : tests check_96e963d41a3b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
