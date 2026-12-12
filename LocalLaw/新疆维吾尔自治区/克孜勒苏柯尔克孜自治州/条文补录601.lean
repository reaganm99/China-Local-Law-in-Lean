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

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十五条（节选）　不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_f8464127ec6a_25 : Branch := ⟨.d, "不列入会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_f8464127ec6a_25 (e) :
    evaluate check_f8464127ec6a_25 e = .opposed ↔ Violated check_f8464127ec6a_25 e :=
  conflict_iff _ _
example : tests check_f8464127ec6a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十九条（节选）　会议期间，应当书面向秘书处请假。
分句条件义务
-/
def check_073362df1073_19 : Branch := ⟨.d, "会议期间", "", "书面向秘书处请假", ""⟩
theorem rule_073362df1073_19 (e) :
    evaluate check_073362df1073_19 e = .opposed ↔ Violated check_073362df1073_19 e :=
  conflict_iff _ _
example : tests check_073362df1073_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
