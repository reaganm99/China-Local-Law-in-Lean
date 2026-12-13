import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3732a083d8c_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_c3732a083d8c_5 (e : Evidence) :
    review check_c3732a083d8c_5 e = outcome check_c3732a083d8c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3732a083d8c_5.context = .yes ∧ e.party check_c3732a083d8c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3732a083d8c_5.action = .yes ∧ qualification check_c3732a083d8c_5 e = .yes :=
  review_iff check_c3732a083d8c_5 e
example : tests check_c3732a083d8c_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二十二条（节选）　养护管理责任人发生变更的，应当办理变更移交手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd3a2edd12a5_22 : Rule :=
  ⟨"养护管理责任人发生变更的，", "本分句依上下文确定的适用主体", "", "办理变更移交手续", .duty⟩
theorem rule_bd3a2edd12a5_22 (e : Evidence) :
    review check_bd3a2edd12a5_22 e = outcome check_bd3a2edd12a5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd3a2edd12a5_22.context = .yes ∧ e.party check_bd3a2edd12a5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd3a2edd12a5_22.action = .yes ∧ qualification check_bd3a2edd12a5_22 e = .yes :=
  review_iff check_bd3a2edd12a5_22 e
example : tests check_bd3a2edd12a5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
