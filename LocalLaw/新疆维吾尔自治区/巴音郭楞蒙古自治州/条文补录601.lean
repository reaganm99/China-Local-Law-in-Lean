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

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_995ca5643240_31 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_995ca5643240_31 (e) :
    evaluate check_995ca5643240_31 e = .opposed ↔ Violated check_995ca5643240_31 e :=
  conflict_iff _ _
example : tests check_995ca5643240_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十一条（节选）　保护区内的单位和个人应当遵守保护区各项管理制度，不得损害和破坏保护区自然生态环境和自然资源。
义务与禁止
-/
def check_587681fe5ce2_11 : Branch := ⟨.db, "", "保护区内的单位和个人", "遵守保护区各项管理制度", "损害和破坏保护区自然生态环境和自然资源"⟩
theorem rule_587681fe5ce2_11 (e) :
    evaluate check_587681fe5ce2_11 e = .opposed ↔ Violated check_587681fe5ce2_11 e :=
  conflict_iff _ _
example : tests check_587681fe5ce2_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
