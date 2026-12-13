import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十七条（节选）　县（市、区）人民政府应当根据不可移动华侨历史遗存的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布。
适用语境与履行义务
-/
def check_498a603c3610_17 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "根据不可移动华侨历史遗存的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布", .duty⟩
theorem rule_498a603c3610_17 (e : Evidence) :
    review check_498a603c3610_17 e = outcome check_498a603c3610_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_498a603c3610_17.context = .yes ∧ e.party check_498a603c3610_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_498a603c3610_17.action = .yes ∧ qualification check_498a603c3610_17 e = .yes :=
  review_iff check_498a603c3610_17 e
example : tests check_498a603c3610_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第三十七条（节选）　社会信用主体有权对社会信用信息的采集、归集、共享、公开、查询和应用等环节中的违法行为向发展和改革部门等有关公共管理机构进行投诉、举报。
适用语境与行使权利
-/
def check_c3f7e276aea0_37 : Rule :=
  ⟨"社会信用主体", "社会信用主体", "", "对社会信用信息的采集、归集、共享、公开、查询和应用等环节中的违法行为向发展和改革部门等有关公共管理机构进行投诉、举报", .right⟩
theorem rule_c3f7e276aea0_37 (e : Evidence) :
    review check_c3f7e276aea0_37 e = outcome check_c3f7e276aea0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3f7e276aea0_37.context = .yes ∧ e.party check_c3f7e276aea0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3f7e276aea0_37.action = .yes ∧ qualification check_c3f7e276aea0_37 e = .yes :=
  review_iff check_c3f7e276aea0_37 e
example : tests check_c3f7e276aea0_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
