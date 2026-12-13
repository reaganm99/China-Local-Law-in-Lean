import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据区域协同发展的需要，可以会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_212ad163d4c3_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协同发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_212ad163d4c3_5 (e : Evidence) :
    review check_212ad163d4c3_5 e = outcome check_212ad163d4c3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_212ad163d4c3_5.context = .yes ∧ e.party check_212ad163d4c3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_212ad163d4c3_5.action = .yes ∧ qualification check_212ad163d4c3_5 e = .yes :=
  review_iff check_212ad163d4c3_5 e
example : tests check_212ad163d4c3_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十五条（节选）　任何单位和个人不得擅自砍伐城市树木。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8abb29f24d27_35 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "砍伐城市树木", .ban⟩
theorem rule_8abb29f24d27_35 (e : Evidence) :
    review check_8abb29f24d27_35 e = outcome check_8abb29f24d27_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8abb29f24d27_35.context = .yes ∧ e.party check_8abb29f24d27_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8abb29f24d27_35.action = .yes ∧ qualification check_8abb29f24d27_35 e = .yes :=
  review_iff check_8abb29f24d27_35 e
example : tests check_8abb29f24d27_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
