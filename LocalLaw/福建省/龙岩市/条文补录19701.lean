import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十九条（节选）　市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为市人民政府规章存在第五十七条规定情形之一，可以向常务委员会书面提出审查要求，由法制委员会会同有关专门委员会、常务委员会有关工作机构进行审查、提出意见。
分句前提与独立选择许可核查
-/
def check_b974e8d83f89_59 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院、县（市、区）人民代表大会常务委员会认为市人民政府规章存在第五十七条规定情形之一，", "本分句依上下文确定的适用主体", "", "向常务委员会书面提出审查要求", .choice⟩
theorem rule_b974e8d83f89_59 (e : Evidence) :
    review check_b974e8d83f89_59 e = outcome check_b974e8d83f89_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_b974e8d83f89_59.context = .yes ∧ e.party check_b974e8d83f89_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b974e8d83f89_59.action = .yes ∧ qualification check_b974e8d83f89_59 e = .yes :=
  review_iff check_b974e8d83f89_59 e
example : tests check_b974e8d83f89_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
