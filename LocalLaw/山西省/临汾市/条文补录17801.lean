import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十八条（节选）　文物建筑内的展厅、大殿等不适宜用水扑救的部位，应当依据消防技术标准配置磷酸铵盐干粉灭火器、二氧化碳灭火器等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ba257292c685_28 : Rule :=
  ⟨"文物建筑内的展厅、大殿等不适宜用水扑救的部位，", "本分句依上下文确定的适用主体", "", "依据消防技术标准配置磷酸铵盐干粉灭火器、二氧化碳灭火器等", .duty⟩
theorem rule_ba257292c685_28 (e : Evidence) :
    review check_ba257292c685_28 e = outcome check_ba257292c685_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba257292c685_28.context = .yes ∧ e.party check_ba257292c685_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba257292c685_28.action = .yes ∧ qualification check_ba257292c685_28 e = .yes :=
  review_iff check_ba257292c685_28 e
example : tests check_ba257292c685_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十二条（节选）　有前款第三项、第四项、第五项情形之一的，公安机关交通管理部门应当收缴号牌。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2dfcd624314_42 : Rule :=
  ⟨"有前款第三项、第四项、第五项情形之一的", "公安机关交通管理部门", "", "收缴号牌", .duty⟩
theorem rule_b2dfcd624314_42 (e : Evidence) :
    review check_b2dfcd624314_42 e = outcome check_b2dfcd624314_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2dfcd624314_42.context = .yes ∧ e.party check_b2dfcd624314_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2dfcd624314_42.action = .yes ∧ qualification check_b2dfcd624314_42 e = .yes :=
  review_iff check_b2dfcd624314_42 e
example : tests check_b2dfcd624314_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
