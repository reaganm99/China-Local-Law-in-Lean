import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第五条（节选）　市、县（市、区）人民政府应当将养老机构的建设用地纳入土地利用计划予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c7da169b3a0_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将养老机构的建设用地纳入土地利用计划予以保障", .duty⟩
theorem rule_5c7da169b3a0_5 (e : Evidence) :
    review check_5c7da169b3a0_5 e = outcome check_5c7da169b3a0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c7da169b3a0_5.context = .yes ∧ e.party check_5c7da169b3a0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c7da169b3a0_5.action = .yes ∧ qualification check_5c7da169b3a0_5 e = .yes :=
  review_iff check_5c7da169b3a0_5 e
example : tests check_5c7da169b3a0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十一条（节选）　在高考、中考等重大社会活动期间，市、县（区）人民政府和市人民政府派出机构可以对噪声控制采取临时性管理措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a4e2b8569ae_41 : Rule :=
  ⟨"在高考、中考等重大社会活动期间", "市、县（区）人民政府和市人民政府派出机构", "", "对噪声控制采取临时性管理措施", .choice⟩
theorem rule_7a4e2b8569ae_41 (e : Evidence) :
    review check_7a4e2b8569ae_41 e = outcome check_7a4e2b8569ae_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a4e2b8569ae_41.context = .yes ∧ e.party check_7a4e2b8569ae_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a4e2b8569ae_41.action = .yes ∧ qualification check_7a4e2b8569ae_41 e = .yes :=
  review_iff check_7a4e2b8569ae_41 e
example : tests check_7a4e2b8569ae_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
