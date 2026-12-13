import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四条（节选）　凡在自治区行政区域内的企业、事业单位、机关、社会组织中以工资收入为主要生活来源的劳动者，均有依法参加和组织工会的权利。
明文权利的行使记录
-/
def check_f543a1a9dfc6_4 : Rule :=
  ⟨"凡在自治区行政区域内的企业、事业单位、机关、社会组织中以工资收入为主要生活来源的劳动者，", "本分句依上下文确定的适用主体", "", "依法参加和组织工会", .right⟩
theorem rule_f543a1a9dfc6_4 (e : Evidence) :
    review check_f543a1a9dfc6_4 e = outcome check_f543a1a9dfc6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f543a1a9dfc6_4.context = .yes ∧ e.party check_f543a1a9dfc6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f543a1a9dfc6_4.action = .yes ∧ qualification check_f543a1a9dfc6_4 e = .yes :=
  review_iff check_f543a1a9dfc6_4 e
example : tests check_f543a1a9dfc6_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第三十八条（节选）　信用主体享有查询和复制自身信用信息的权利，
明文权利的行使记录
-/
def check_e5e4a3629762_38 : Rule :=
  ⟨"本条适用范围与共同条件", "信用主体", "", "查询和复制自身信用信息", .right⟩
theorem rule_e5e4a3629762_38 (e : Evidence) :
    review check_e5e4a3629762_38 e = outcome check_e5e4a3629762_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5e4a3629762_38.context = .yes ∧ e.party check_e5e4a3629762_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5e4a3629762_38.action = .yes ∧ qualification check_e5e4a3629762_38 e = .yes :=
  review_iff check_e5e4a3629762_38 e
example : tests check_e5e4a3629762_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
