import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十五条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_a2e0db76f97d_45 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_a2e0db76f97d_45 (e) :
    evaluate check_a2e0db76f97d_45 e = .opposed ↔ Violated check_a2e0db76f97d_45 e :=
  conflict_iff _ _
example : tests check_a2e0db76f97d_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
