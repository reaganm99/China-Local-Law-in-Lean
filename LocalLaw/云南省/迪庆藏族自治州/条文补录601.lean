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

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十一条（节选）　立法规划草案和年度立法计划草案在主任会议通过前，应当报送省人民代表大会及其常务委员会有关委员会征求意见；
分句条件义务
-/
def check_301026d082de_11 : Branch := ⟨.d, "立法规划草案和年度立法计划草案在主任会议通过前", "", "报送省人民代表大会及其常务委员会有关委员会征求意见", ""⟩
theorem rule_301026d082de_11 (e) :
    evaluate check_301026d082de_11 e = .opposed ↔ Violated check_301026d082de_11 e :=
  conflict_iff _ _
example : tests check_301026d082de_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
