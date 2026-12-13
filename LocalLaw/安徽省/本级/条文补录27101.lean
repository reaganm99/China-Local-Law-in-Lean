import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第五条（节选）　工会、共青团、妇联、残联、关工委等组织，以及广播、电视、报刊、网络等媒体应当开展家庭美德和反家庭暴力宣传教育。
整句前提与履行义务
-/
def check_d3fa09ece13e_5 : Rule :=
  ⟨"工会、共青团、妇联、残联、关工委等组织", "以及广播、电视、报刊、网络等媒体", "", "开展家庭美德和反家庭暴力宣传教育", .duty⟩
theorem rule_d3fa09ece13e_5 (e : Evidence) :
    review check_d3fa09ece13e_5 e = outcome check_d3fa09ece13e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3fa09ece13e_5.context = .yes ∧ e.party check_d3fa09ece13e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3fa09ece13e_5.action = .yes ∧ qualification check_d3fa09ece13e_5 e = .yes :=
  review_iff check_d3fa09ece13e_5 e
example : tests check_d3fa09ece13e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十五条（节选）　学校和有关方面应当加强网络安全、网络文明、反电信网络诈骗和防止沉迷网络的教育，加强对未成年学生使用手机等智能终端产品的管理，引导未成年学生科学、文明、安全、合理使用网络。
整句前提与履行义务
-/
def check_c64f875be52e_35 : Rule :=
  ⟨"学校和有关方面", "学校和有关方面", "", "加强网络安全、网络文明、反电信网络诈骗和防止沉迷网络的教育，加强对未成年学生使用手机等智能终端产品的管理，引导未成年学生科学、文明、安全、合理使用网络", .duty⟩
theorem rule_c64f875be52e_35 (e : Evidence) :
    review check_c64f875be52e_35 e = outcome check_c64f875be52e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_35.context = .yes ∧ e.party check_c64f875be52e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_35.action = .yes ∧ qualification check_c64f875be52e_35 e = .yes :=
  review_iff check_c64f875be52e_35 e
example : tests check_c64f875be52e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
