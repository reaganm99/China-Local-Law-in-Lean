import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第五条（节选）　为保护大黄鱼洄游与繁殖，每年5月至6月，宁德市人民政府应当发布公告，限制船舶在保护区内通行。
整句前提与履行义务
-/
def check_2b5ab6ebacc1_5 : Rule :=
  ⟨"为保护大黄鱼洄游与繁殖，每年5月至6月", "宁德市人民政府", "", "发布公告，限制船舶在保护区内通行", .duty⟩
theorem rule_2b5ab6ebacc1_5 (e : Evidence) :
    review check_2b5ab6ebacc1_5 e = outcome check_2b5ab6ebacc1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b5ab6ebacc1_5.context = .yes ∧ e.party check_2b5ab6ebacc1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b5ab6ebacc1_5.action = .yes ∧ qualification check_2b5ab6ebacc1_5 e = .yes :=
  review_iff check_2b5ab6ebacc1_5 e
example : tests check_2b5ab6ebacc1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第二十九条（节选）　网络运营单位、互联网企业、网络教育平台应当履行网络安全主体责任，落实网络安全等级保护、网络安全审查等制度要求，制定网络安全应急预案，保障网络用户信息安全，防范网络安全风险。
整句前提与履行义务
-/
def check_55dd285e32aa_29 : Rule :=
  ⟨"网络运营单位、互联网企业、网络教育平台", "网络运营单位、互联网企业、网络教育平台", "", "履行网络安全主体责任，落实网络安全等级保护、网络安全审查等制度要求，制定网络安全应急预案，保障网络用户信息安全，防范网络安全风险", .duty⟩
theorem rule_55dd285e32aa_29 (e : Evidence) :
    review check_55dd285e32aa_29 e = outcome check_55dd285e32aa_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_55dd285e32aa_29.context = .yes ∧ e.party check_55dd285e32aa_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55dd285e32aa_29.action = .yes ∧ qualification check_55dd285e32aa_29 e = .yes :=
  review_iff check_55dd285e32aa_29 e
example : tests check_55dd285e32aa_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
