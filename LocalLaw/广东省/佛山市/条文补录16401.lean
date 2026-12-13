import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十六条（节选）　不得驱使或者放任犬只恐吓、伤害他人。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5c7de060190_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "驱使或者放任犬只恐吓、伤害他人", .ban⟩
theorem rule_f5c7de060190_26 (e : Evidence) :
    review check_f5c7de060190_26 e = outcome check_f5c7de060190_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_26.context = .yes ∧ e.party check_f5c7de060190_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_26.action = .yes ∧ qualification check_f5c7de060190_26 e = .yes :=
  review_iff check_f5c7de060190_26 e
example : tests check_f5c7de060190_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十一条（节选）　残疾人凭《中华人民共和国残疾人证》可以免费乘坐市内公共汽车、电车。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad368ed28607_41 : Rule :=
  ⟨"残疾人凭《中华人民共和国残疾人证》", "本分句依上下文确定的适用主体", "", "免费乘坐市内公共汽车、电车", .choice⟩
theorem rule_ad368ed28607_41 (e : Evidence) :
    review check_ad368ed28607_41 e = outcome check_ad368ed28607_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad368ed28607_41.context = .yes ∧ e.party check_ad368ed28607_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad368ed28607_41.action = .yes ∧ qualification check_ad368ed28607_41 e = .yes :=
  review_iff check_ad368ed28607_41 e
example : tests check_ad368ed28607_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
