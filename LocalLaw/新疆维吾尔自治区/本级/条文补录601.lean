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

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十一条（节选）　不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_a43a4efdddf9_31 : Branch := ⟨.d, "不列入会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_a43a4efdddf9_31 (e) :
    evaluate check_a43a4efdddf9_31 e = .opposed ↔ Violated check_a43a4efdddf9_31 e :=
  conflict_iff _ _
example : tests check_a43a4efdddf9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十二条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将报告或者审议意见印发常务委员会会议；
分句条件义务
-/
def check_a43a4efdddf9_32 : Branch := ⟨.d, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将报告或者审议意见印发常务委员会会议", ""⟩
theorem rule_a43a4efdddf9_32 (e) :
    evaluate check_a43a4efdddf9_32 e = .opposed ↔ Violated check_a43a4efdddf9_32 e :=
  conflict_iff _ _
example : tests check_a43a4efdddf9_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第七条（节选）　任何单位和个人不得阻碍和破坏依法进行的通信设施建设和维护活动，不得危害通信设施安全。
两项禁止
-/
def check_3afcb192b6e7_7 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍和破坏依法进行的通信设施建设和维护活动", "危害通信设施安全"⟩
theorem rule_3afcb192b6e7_7 (e) :
    evaluate check_3afcb192b6e7_7 e = .opposed ↔ Violated check_3afcb192b6e7_7 e :=
  conflict_iff _ _
example : tests check_3afcb192b6e7_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第十八条（节选）　建设单位、物业所有人或者使用人、管理人应当为通信业务经营者建设通信设施提供平等接入和使用条件，不得向通信业务经营者收取进场费等费用。
义务与禁止
-/
def check_3afcb192b6e7_18 : Branch := ⟨.db, "", "建设单位、物业所有人或者使用人、管理人", "为通信业务经营者建设通信设施提供平等接入和使用条件", "向通信业务经营者收取进场费等费用"⟩
theorem rule_3afcb192b6e7_18 (e) :
    evaluate check_3afcb192b6e7_18 e = .opposed ↔ Violated check_3afcb192b6e7_18 e :=
  conflict_iff _ _
example : tests check_3afcb192b6e7_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十五条（节选）　架空或者地下油、气、水、电、暖等管线需要与通信管线交叉穿越、平行建设的，应当符合国家规定的间隔距离；
分句条件义务
-/
def check_3afcb192b6e7_25 : Branch := ⟨.d, "架空或者地下油、气、水、电、暖等管线需要与通信管线交叉穿越、平行建设的", "", "符合国家规定的间隔距离", ""⟩
theorem rule_3afcb192b6e7_25 (e) :
    evaluate check_3afcb192b6e7_25 e = .opposed ↔ Violated check_3afcb192b6e7_25 e :=
  conflict_iff _ _
example : tests check_3afcb192b6e7_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
