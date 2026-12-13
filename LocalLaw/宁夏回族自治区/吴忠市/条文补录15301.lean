import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，在自治区人大常委会及其法制工作机构的指导下，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de56739a2c3a_38 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，在自治区人大常委会及其法制工作机构的指导下，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_de56739a2c3a_38 (e : Evidence) :
    review check_de56739a2c3a_38 e = outcome check_de56739a2c3a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_de56739a2c3a_38.context = .yes ∧ e.party check_de56739a2c3a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de56739a2c3a_38.action = .yes ∧ qualification check_de56739a2c3a_38 e = .yes :=
  review_iff check_de56739a2c3a_38 e
example : tests check_de56739a2c3a_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十三条（节选）　村庄规划公示版应当图文兼备，简明易懂。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d03d68c0bed9_23 : Rule :=
  ⟨"村庄规划公示版", "本分句依上下文确定的适用主体", "", "图文兼备，简明易懂", .duty⟩
theorem rule_d03d68c0bed9_23 (e : Evidence) :
    review check_d03d68c0bed9_23 e = outcome check_d03d68c0bed9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03d68c0bed9_23.context = .yes ∧ e.party check_d03d68c0bed9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03d68c0bed9_23.action = .yes ∧ qualification check_d03d68c0bed9_23 e = .yes :=
  review_iff check_d03d68c0bed9_23 e
example : tests check_d03d68c0bed9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
