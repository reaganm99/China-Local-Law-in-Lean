import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五条（节选）　职工有要求所在单位按照规定为其设立住房公积金账户和按期足额缴存住房公积金的权利；
明文权利的行使记录
-/
def check_545467a8a381_5 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "要求所在单位按照规定为其设立住房公积金账户和按期足额缴存住房公积金", .right⟩
theorem rule_545467a8a381_5 (e : Evidence) :
    review check_545467a8a381_5 e = outcome check_545467a8a381_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_545467a8a381_5.context = .yes ∧ e.party check_545467a8a381_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_545467a8a381_5.action = .yes ∧ qualification check_545467a8a381_5 e = .yes :=
  review_iff check_545467a8a381_5 e
example : tests check_545467a8a381_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
