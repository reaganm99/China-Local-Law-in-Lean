import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十六条（节选）　对公共交通经营企业执行的低于运营成本的低票价、承担老年人、残疾人、军人、学生等减免费乘车，持卡优惠乘车等方面形成的政策性亏损，以及公共交通经营企业因技术改造、节能减排、经营政府指定线路等政府指令性任务原因增加的成本，市、县（市）人民政府应当给予补贴或者补偿。
整句前提与履行义务
-/
def check_efc1c5e5ae5d_36 : Rule :=
  ⟨"对公共交通经营企业执行的低于运营成本的低票价、承担老年人、残疾人、军人、学生等减免费乘车，持卡优惠乘车等方面形成的政策性亏损，以及公共交通经营企业因技术改造、节能减排、经营政府指定线路等政府指令性任务原因增加的成本", "市、县（市）人民政府", "", "给予补贴或者补偿", .duty⟩
theorem rule_efc1c5e5ae5d_36 (e : Evidence) :
    review check_efc1c5e5ae5d_36 e = outcome check_efc1c5e5ae5d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_efc1c5e5ae5d_36.context = .yes ∧ e.party check_efc1c5e5ae5d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efc1c5e5ae5d_36.action = .yes ∧ qualification check_efc1c5e5ae5d_36 e = .yes :=
  review_iff check_efc1c5e5ae5d_36 e
example : tests check_efc1c5e5ae5d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
