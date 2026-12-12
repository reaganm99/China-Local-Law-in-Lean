import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第三条（节选）　古黄河、马陵河、西民便河的水环境保护应当遵循预防为主、系统治理、生态优先、分类管理、绿色发展、社会共治和损害担责的原则。
原则适用核对
-/
def check_5dc8c9ed18b2_3 : Rule := ⟨"古黄河、马陵河、西民便河的水环境保护", none, .principle, "预防为主、系统治理、生态优先、分类管理、绿色发展、社会共治和损害担责的原则",
    "预防为主、系统治理、生态优先、分类管理、绿色发展、社会共治和损害担责的原则", [], none⟩
theorem rule_5dc8c9ed18b2_3 (e : Evidence) :
    review check_5dc8c9ed18b2_3 e = .unmet ↔ gap check_5dc8c9ed18b2_3 e :=
  gap_iff check_5dc8c9ed18b2_3 e
example : tests check_5dc8c9ed18b2_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第四条（节选）　城市快速路管理应当遵循协调发展、规范管理、安全畅通、建设与养护并重的原则。
原则适用核对
-/
def check_e901fc46b3d8_4 : Rule := ⟨"城市快速路管理", none, .principle, "协调发展、规范管理、安全畅通、建设与养护并重的原则",
    "协调发展、规范管理、安全畅通、建设与养护并重的原则", [], none⟩
theorem rule_e901fc46b3d8_4 (e : Evidence) :
    review check_e901fc46b3d8_4 e = .unmet ↔ gap check_e901fc46b3d8_4 e :=
  gap_iff check_e901fc46b3d8_4 e
example : tests check_e901fc46b3d8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第四条（节选）　扬尘污染防治应当坚持预防为主、防治结合、部门监管、属地管理、公众参与、损害担责的原则。
原则适用核对
-/
def check_b1c05b6a9296_4 : Rule := ⟨"扬尘污染防治", none, .principle, "预防为主、防治结合、部门监管、属地管理、公众参与、损害担责的原则",
    "预防为主、防治结合、部门监管、属地管理、公众参与、损害担责的原则", [], none⟩
theorem rule_b1c05b6a9296_4 (e : Evidence) :
    review check_b1c05b6a9296_4 e = .unmet ↔ gap check_b1c05b6a9296_4 e :=
  gap_iff check_b1c05b6a9296_4 e
example : tests check_b1c05b6a9296_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第四条（节选）　海绵城市建设应当遵循生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_2e2b94654fd9_4 : Rule := ⟨"海绵城市建设", none, .principle, "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_2e2b94654fd9_4 (e : Evidence) :
    review check_2e2b94654fd9_4 e = .unmet ↔ gap check_2e2b94654fd9_4 e :=
  gap_iff check_2e2b94654fd9_4 e
example : tests check_2e2b94654fd9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
