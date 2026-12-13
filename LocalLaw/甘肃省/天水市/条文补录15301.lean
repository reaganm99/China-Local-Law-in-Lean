import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第十四条（节选）　因特殊情况需要进行的，应当依法报经批准，并保证文物安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1631e0166f2_14 : Rule :=
  ⟨"因特殊情况需要进行的，", "本分句依上下文确定的适用主体", "依法", "报经批准，并保证文物安全", .duty⟩
theorem rule_a1631e0166f2_14 (e : Evidence) :
    review check_a1631e0166f2_14 e = outcome check_a1631e0166f2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1631e0166f2_14.context = .yes ∧ e.party check_a1631e0166f2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1631e0166f2_14.action = .yes ∧ qualification check_a1631e0166f2_14 e = .yes :=
  review_iff check_a1631e0166f2_14 e
example : tests check_a1631e0166f2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强花牛苹果苗木生产经营监督管理，规范苗木生产经营市场秩序，保障苗木质量安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_355c0388731a_7 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "加强花牛苹果苗木生产经营监督管理，规范苗木生产经营市场秩序，保障苗木质量安全", .duty⟩
theorem rule_355c0388731a_7 (e : Evidence) :
    review check_355c0388731a_7 e = outcome check_355c0388731a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_355c0388731a_7.context = .yes ∧ e.party check_355c0388731a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_355c0388731a_7.action = .yes ∧ qualification check_355c0388731a_7 e = .yes :=
  review_iff check_355c0388731a_7 e
example : tests check_355c0388731a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
