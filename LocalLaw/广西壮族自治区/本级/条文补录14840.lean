import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十三条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件和其他政策措施，应当充分听取市场主体、行业协会商会的意见。
适用语境与履行义务
-/
def check_07de1756cc35_63 : Rule :=
  ⟨"制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件和其他政策措施", "制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件和其他政策措施", "", "充分听取市场主体、行业协会商会的意见", .duty⟩
theorem rule_07de1756cc35_63 (e : Evidence) :
    review check_07de1756cc35_63 e = outcome check_07de1756cc35_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_63.context = .yes ∧ e.party check_07de1756cc35_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_63.action = .yes ∧ qualification check_07de1756cc35_63 e = .yes :=
  review_iff check_07de1756cc35_63 e
example : tests check_07de1756cc35_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十八条（节选）　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。
适用语境与禁止行为
-/
def check_d618a471594d_48 : Rule :=
  ⟨"公民", "公民", "", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .ban⟩
theorem rule_d618a471594d_48 (e : Evidence) :
    review check_d618a471594d_48 e = outcome check_d618a471594d_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_48.context = .yes ∧ e.party check_d618a471594d_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_48.action = .yes ∧ qualification check_d618a471594d_48 e = .yes :=
  review_iff check_d618a471594d_48 e
example : tests check_d618a471594d_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三条（节选）　全社会应当尊重、理解、关爱精神障碍患者，维护精神障碍患者的合法权益。
适用语境与履行义务
-/
def check_84890e31113d_3 : Rule :=
  ⟨"全社会", "全社会", "", "尊重、理解、关爱精神障碍患者，维护精神障碍患者的合法权益", .duty⟩
theorem rule_84890e31113d_3 (e : Evidence) :
    review check_84890e31113d_3 e = outcome check_84890e31113d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_3.context = .yes ∧ e.party check_84890e31113d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_3.action = .yes ∧ qualification check_84890e31113d_3 e = .yes :=
  review_iff check_84890e31113d_3 e
example : tests check_84890e31113d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
