import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十四条（节选）　市和县、区人民政府应当履行监管职责，规范入企行政行为，除法律法规规定的情形外，对市场主体无事不扰。
明示主体的整句履行义务
-/
def check_61756dabb70e_24 : Rule :=
  ⟨"市和县、区人民政府", "市和县、区人民政府", "", "履行监管职责，规范入企行政行为，除法律法规规定的情形外，对市场主体无事不扰", .duty⟩
theorem rule_61756dabb70e_24 (e : Evidence) :
    review check_61756dabb70e_24 e = outcome check_61756dabb70e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_61756dabb70e_24.context = .yes ∧ e.party check_61756dabb70e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61756dabb70e_24.action = .yes ∧ qualification check_61756dabb70e_24 e = .yes :=
  review_iff check_61756dabb70e_24 e
example : tests check_61756dabb70e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第七条（节选）　市和县、区人民政府可以根据需要，组织水利、生态环境保护、交通运输、公安等部门开展河道采砂管理联合执法。
明示主体的整句选择办理
-/
def check_5d04df693b27_7 : Rule :=
  ⟨"市和县、区人民政府", "市和县、区人民政府", "", "根据需要，组织水利、生态环境保护、交通运输、公安等部门开展河道采砂管理联合执法", .choice⟩
theorem rule_5d04df693b27_7 (e : Evidence) :
    review check_5d04df693b27_7 e = outcome check_5d04df693b27_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d04df693b27_7.context = .yes ∧ e.party check_5d04df693b27_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d04df693b27_7.action = .yes ∧ qualification check_5d04df693b27_7 e = .yes :=
  review_iff check_5d04df693b27_7 e
example : tests check_5d04df693b27_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第三十二条（节选）　市和县、区人民政府可以根据需要，组织有关部门和乡镇人民政府、街道办事处成立现场监督管理队伍，对采砂现场的生产、运输和社会治安等进行监督管理。
明示主体的整句选择办理
-/
def check_5d04df693b27_32 : Rule :=
  ⟨"市和县、区人民政府", "市和县、区人民政府", "", "根据需要，组织有关部门和乡镇人民政府、街道办事处成立现场监督管理队伍，对采砂现场的生产、运输和社会治安等进行监督管理", .choice⟩
theorem rule_5d04df693b27_32 (e : Evidence) :
    review check_5d04df693b27_32 e = outcome check_5d04df693b27_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d04df693b27_32.context = .yes ∧ e.party check_5d04df693b27_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d04df693b27_32.action = .yes ∧ qualification check_5d04df693b27_32 e = .yes :=
  review_iff check_5d04df693b27_32 e
example : tests check_5d04df693b27_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
