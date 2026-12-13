import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第五条（节选）　公安机关可以委托符合法律、法规规定条件的组织实施养犬管理的具体事务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_703164445cdc_5 : Rule :=
  ⟨"公安机关", "公安机关", "", "委托符合法律、法规规定条件的组织实施养犬管理的具体事务", .choice⟩
theorem rule_703164445cdc_5 (e : Evidence) :
    review check_703164445cdc_5 e = outcome check_703164445cdc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_703164445cdc_5.context = .yes ∧ e.party check_703164445cdc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_703164445cdc_5.action = .yes ∧ qualification check_703164445cdc_5 e = .yes :=
  review_iff check_703164445cdc_5 e
example : tests check_703164445cdc_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第二十二条（节选）　携带犬只乘坐出租汽车的，应当征得驾驶员、同乘人员的同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_703164445cdc_22 : Rule :=
  ⟨"携带犬只乘坐出租汽车的，", "本分句依上下文确定的适用主体", "", "征得驾驶员、同乘人员的同意", .duty⟩
theorem rule_703164445cdc_22 (e : Evidence) :
    review check_703164445cdc_22 e = outcome check_703164445cdc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_703164445cdc_22.context = .yes ∧ e.party check_703164445cdc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_703164445cdc_22.action = .yes ∧ qualification check_703164445cdc_22 e = .yes :=
  review_iff check_703164445cdc_22 e
example : tests check_703164445cdc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
