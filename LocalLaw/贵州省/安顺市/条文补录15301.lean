import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第三十三条（节选）　公民因实施见义勇为行为被恶意诉讼或者受到他人滋扰、侵害的，公安机关应当协助查清事实，依法提供证据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edc6d03ca419_33 : Rule :=
  ⟨"公民因实施见义勇为行为被恶意诉讼或者受到他人滋扰、侵害的", "公安机关", "", "协助查清事实，依法提供证据", .duty⟩
theorem rule_edc6d03ca419_33 (e : Evidence) :
    review check_edc6d03ca419_33 e = outcome check_edc6d03ca419_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_edc6d03ca419_33.context = .yes ∧ e.party check_edc6d03ca419_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edc6d03ca419_33.action = .yes ∧ qualification check_edc6d03ca419_33 e = .yes :=
  review_iff check_edc6d03ca419_33 e
example : tests check_edc6d03ca419_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第十一条（节选）　已建区域的海绵城市建设，应当结合老旧小区改造更新、排水管网整治、污水处理设施改造、园林绿化等建设工程，统一规划、分步实施，以缓解城市内涝、消减雨水径流污染，提升雨水就地消纳和滞蓄能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71817b51683f_11 : Rule :=
  ⟨"已建区域的海绵城市建设，", "本分句依上下文确定的适用主体", "", "结合老旧小区改造更新、排水管网整治、污水处理设施改造、园林绿化等建设工程，统一规划、分步实施，以缓解城市内涝、消减雨水径流污染，提升雨水就地消纳和滞蓄能力", .duty⟩
theorem rule_71817b51683f_11 (e : Evidence) :
    review check_71817b51683f_11 e = outcome check_71817b51683f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_71817b51683f_11.context = .yes ∧ e.party check_71817b51683f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71817b51683f_11.action = .yes ∧ qualification check_71817b51683f_11 e = .yes :=
  review_iff check_71817b51683f_11 e
example : tests check_71817b51683f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
