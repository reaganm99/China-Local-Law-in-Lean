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

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_1d541eeecafa_27 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_1d541eeecafa_27 (e) :
    evaluate check_1d541eeecafa_27 e = .opposed ↔ Violated check_1d541eeecafa_27 e :=
  conflict_iff _ _
example : tests check_1d541eeecafa_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十八条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将审议意见报告主任会议，并印发常务委员会会议；
条件下的两项义务
-/
def check_1d541eeecafa_28 : Branch := ⟨.dd, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将审议意见报告主任会议", "印发常务委员会会议"⟩
theorem rule_1d541eeecafa_28 (e) :
    evaluate check_1d541eeecafa_28 e = .opposed ↔ Violated check_1d541eeecafa_28 e :=
  conflict_iff _ _
example : tests check_1d541eeecafa_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
