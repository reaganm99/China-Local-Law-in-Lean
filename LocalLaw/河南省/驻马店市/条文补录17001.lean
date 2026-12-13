import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第四条（节选）　市、县人民政府应当将城市公共汽车客运发展纳入当地国民经济和社会发展中长期规划以及年度计划，在国土空间规划、用地供给、设施建设、道路通行、安全防范、资金投入等方面保障城市公共汽车客运发展。
同一主体整组行为的履行义务
-/
def check_a33f5a33cc2b_4 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县人民政府", "", "将城市公共汽车客运发展纳入当地国民经济和社会发展中长期规划以及年度计划，在国土空间规划、用地供给、设施建设、道路通行、安全防范、资金投入等方面保障城市公共汽车客运发展", .duty⟩
theorem rule_a33f5a33cc2b_4 (e : Evidence) :
    review check_a33f5a33cc2b_4 e = outcome check_a33f5a33cc2b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33f5a33cc2b_4.context = .yes ∧ e.party check_a33f5a33cc2b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33f5a33cc2b_4.action = .yes ∧ qualification check_a33f5a33cc2b_4 e = .yes :=
  review_iff check_a33f5a33cc2b_4 e
example : tests check_a33f5a33cc2b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第十四条（节选）　与老年人分开居住的家庭成员，应当经常看望或者问候老年人；
同一主体整组行为的履行义务
-/
def check_106b3a7d4343_14 : Rule :=
  ⟨"本条适用范围与共同条件", "与老年人分开居住的家庭成员", "", "经常看望或者问候老年人", .duty⟩
theorem rule_106b3a7d4343_14 (e : Evidence) :
    review check_106b3a7d4343_14 e = outcome check_106b3a7d4343_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_106b3a7d4343_14.context = .yes ∧ e.party check_106b3a7d4343_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_106b3a7d4343_14.action = .yes ∧ qualification check_106b3a7d4343_14 e = .yes :=
  review_iff check_106b3a7d4343_14 e
example : tests check_106b3a7d4343_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
