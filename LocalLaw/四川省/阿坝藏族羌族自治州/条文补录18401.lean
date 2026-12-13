import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十五条（节选）　自治州、县（市）人民政府应当加强森林草原防火重点区域监管，
首项明确行为的履行义务
-/
def check_16a9b8ecc40f_45 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州、县（市）人民政府", "", "加强森林草原防火重点区域监管", .duty⟩
theorem rule_16a9b8ecc40f_45 (e : Evidence) :
    review check_16a9b8ecc40f_45 e = outcome check_16a9b8ecc40f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a9b8ecc40f_45.context = .yes ∧ e.party check_16a9b8ecc40f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a9b8ecc40f_45.action = .yes ∧ qualification check_16a9b8ecc40f_45 e = .yes :=
  review_iff check_16a9b8ecc40f_45 e
example : tests check_16a9b8ecc40f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当统筹规划特色红色文化品牌建设，
首项明确行为的履行义务
-/
def check_2f393b72f51d_33 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州、县（市）人民政府", "", "统筹规划特色红色文化品牌建设", .duty⟩
theorem rule_2f393b72f51d_33 (e : Evidence) :
    review check_2f393b72f51d_33 e = outcome check_2f393b72f51d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f393b72f51d_33.context = .yes ∧ e.party check_2f393b72f51d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f393b72f51d_33.action = .yes ∧ qualification check_2f393b72f51d_33 e = .yes :=
  review_iff check_2f393b72f51d_33 e
example : tests check_2f393b72f51d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
