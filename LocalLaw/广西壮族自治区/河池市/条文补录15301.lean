import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十七条（节选）　列入保护名录的民间传世铜鼓所有权人，应当参与当地政府部门组织的相关活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f16056c8603f_27 : Rule :=
  ⟨"列入保护名录的民间传世铜鼓所有权人，", "本分句依上下文确定的适用主体", "", "参与当地政府部门组织的相关活动", .duty⟩
theorem rule_f16056c8603f_27 (e : Evidence) :
    review check_f16056c8603f_27 e = outcome check_f16056c8603f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f16056c8603f_27.context = .yes ∧ e.party check_f16056c8603f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f16056c8603f_27.action = .yes ∧ qualification check_f16056c8603f_27 e = .yes :=
  review_iff check_f16056c8603f_27 e
example : tests check_f16056c8603f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十八条（节选）　所有权人根据个人意愿，可以将列入保护名录的民间传世铜鼓传给多个或者单个传承人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f16056c8603f_28 : Rule :=
  ⟨"所有权人根据个人意愿，", "本分句依上下文确定的适用主体", "", "将列入保护名录的民间传世铜鼓传给多个或者单个传承人", .choice⟩
theorem rule_f16056c8603f_28 (e : Evidence) :
    review check_f16056c8603f_28 e = outcome check_f16056c8603f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f16056c8603f_28.context = .yes ∧ e.party check_f16056c8603f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f16056c8603f_28.action = .yes ∧ qualification check_f16056c8603f_28 e = .yes :=
  review_iff check_f16056c8603f_28 e
example : tests check_f16056c8603f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_905f717b5231_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_905f717b5231_7 (e : Evidence) :
    review check_905f717b5231_7 e = outcome check_905f717b5231_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_905f717b5231_7.context = .yes ∧ e.party check_905f717b5231_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_905f717b5231_7.action = .yes ∧ qualification check_905f717b5231_7 e = .yes :=
  review_iff check_905f717b5231_7 e
example : tests check_905f717b5231_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
