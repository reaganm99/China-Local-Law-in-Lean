import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第二十二条（节选）　核心保护区内沿街立面、广告牌匾招幌、摊位、市政设施、台阶坡道、铺地、灯光等应当符合相关规范要求，与名城风貌相协调。
适用语境与履行义务
-/
def check_0fee583408cd_22 : Rule :=
  ⟨"核心保护区内沿街立面、广告牌匾招幌、摊位、市政设施、台阶坡道、铺地、灯光等", "核心保护区内沿街立面、广告牌匾招幌、摊位、市政设施、台阶坡道、铺地、灯光等", "", "符合相关规范要求，与名城风貌相协调", .duty⟩
theorem rule_0fee583408cd_22 (e : Evidence) :
    review check_0fee583408cd_22 e = outcome check_0fee583408cd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fee583408cd_22.context = .yes ∧ e.party check_0fee583408cd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fee583408cd_22.action = .yes ∧ qualification check_0fee583408cd_22 e = .yes :=
  review_iff check_0fee583408cd_22 e
example : tests check_0fee583408cd_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
