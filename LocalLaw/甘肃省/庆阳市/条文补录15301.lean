import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccda66aa0b63_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关市州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_ccda66aa0b63_7 (e : Evidence) :
    review check_ccda66aa0b63_7 e = outcome check_ccda66aa0b63_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccda66aa0b63_7.context = .yes ∧ e.party check_ccda66aa0b63_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccda66aa0b63_7.action = .yes ∧ qualification check_ccda66aa0b63_7 e = .yes :=
  review_iff check_ccda66aa0b63_7 e
example : tests check_ccda66aa0b63_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三十三条（节选）　农村住房建设工程完工后，通过宅基地和建房（规划许可）验收的建房村民，可以依法向不动产登记部门申请办理不动产登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f78c0f63a0fc_33 : Rule :=
  ⟨"农村住房建设工程完工后，通过宅基地和建房（规划许可）验收的建房村民，", "本分句依上下文确定的适用主体", "依法", "向不动产登记部门申请办理不动产登记", .choice⟩
theorem rule_f78c0f63a0fc_33 (e : Evidence) :
    review check_f78c0f63a0fc_33 e = outcome check_f78c0f63a0fc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f78c0f63a0fc_33.context = .yes ∧ e.party check_f78c0f63a0fc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f78c0f63a0fc_33.action = .yes ∧ qualification check_f78c0f63a0fc_33 e = .yes :=
  review_iff check_f78c0f63a0fc_33 e
example : tests check_f78c0f63a0fc_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
