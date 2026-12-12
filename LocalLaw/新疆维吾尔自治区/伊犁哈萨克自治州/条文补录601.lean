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

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十三条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_de809fdb6188_13 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_de809fdb6188_13 (e) :
    evaluate check_de809fdb6188_13 e = .opposed ↔ Violated check_de809fdb6188_13 e :=
  conflict_iff _ _
example : tests check_de809fdb6188_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十四条（节选）　不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_de809fdb6188_24 : Branch := ⟨.d, "不列入会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_de809fdb6188_24 (e) :
    evaluate check_de809fdb6188_24 e = .opposed ↔ Violated check_de809fdb6188_24 e :=
  conflict_iff _ _
example : tests check_de809fdb6188_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十五条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将报告或者审议意见印发常务委员会会议；
分句条件义务
-/
def check_de809fdb6188_25 : Branch := ⟨.d, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将报告或者审议意见印发常务委员会会议", ""⟩
theorem rule_de809fdb6188_25 (e) :
    evaluate check_de809fdb6188_25 e = .opposed ↔ Violated check_de809fdb6188_25 e :=
  conflict_iff _ _
example : tests check_de809fdb6188_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四十八条（节选）　地方性法规、自治条例和单行条例部分条文被修改的，应当公布新的文本；
分句条件义务
-/
def check_de809fdb6188_48 : Branch := ⟨.d, "地方性法规、自治条例和单行条例部分条文被修改的", "", "公布新的文本", ""⟩
theorem rule_de809fdb6188_48 (e) :
    evaluate check_de809fdb6188_48 e = .opposed ↔ Violated check_de809fdb6188_48 e :=
  conflict_iff _ _
example : tests check_de809fdb6188_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
