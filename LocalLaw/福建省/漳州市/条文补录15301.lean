import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第三条（节选）　政务服务工作应当弘扬社会主义核心价值观，坚持依法诚信、公开公正、廉洁规范、高效便民的原则；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04c9c217521d_3 : Rule :=
  ⟨"政务服务工作", "政务服务工作", "", "弘扬社会主义核心价值观，坚持依法诚信、公开公正、廉洁规范、高效便民的原则", .duty⟩
theorem rule_04c9c217521d_3 (e : Evidence) :
    review check_04c9c217521d_3 e = outcome check_04c9c217521d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_04c9c217521d_3.context = .yes ∧ e.party check_04c9c217521d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04c9c217521d_3.action = .yes ∧ qualification check_04c9c217521d_3 e = .yes :=
  review_iff check_04c9c217521d_3 e
example : tests check_04c9c217521d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第八条（节选）　市、沿海县级人民政府对海域养殖实行网格化监管，海洋渔业、生态环境、自然资源、港口、海事、林业等主管部门和公安机关、海警部门根据各自职责开展执法巡查工作，对海域养殖污染损害海洋生态环境的违法行为，可以开展联合执法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9b4be4ef8e4_8 : Rule :=
  ⟨"市、沿海县级人民政府对海域养殖实行网格化监管，海洋渔业、生态环境、自然资源、港口、海事、林业等主管部门和公安机关、海警部门根据各自职责开展执法巡查工作，对海域养殖污染损害海洋生态环境的违法行为，", "本分句依上下文确定的适用主体", "", "开展联合执法", .choice⟩
theorem rule_d9b4be4ef8e4_8 (e : Evidence) :
    review check_d9b4be4ef8e4_8 e = outcome check_d9b4be4ef8e4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9b4be4ef8e4_8.context = .yes ∧ e.party check_d9b4be4ef8e4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9b4be4ef8e4_8.action = .yes ∧ qualification check_d9b4be4ef8e4_8 e = .yes :=
  review_iff check_d9b4be4ef8e4_8 e
example : tests check_d9b4be4ef8e4_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
