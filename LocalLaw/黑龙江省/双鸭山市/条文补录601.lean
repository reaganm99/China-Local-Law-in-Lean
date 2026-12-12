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

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十二条（节选）　原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的，应当按照城市人民政府的统一要求，逐步改装或者拆除。
分句条件义务
-/
def check_b51ae05c5074_12 : Branch := ⟨.d, "原有建筑物设置的阳台、护栏、设备托架等设施不符合城市容貌标准的", "", "按照城市人民政府的统一要求，逐步改装或者拆除", ""⟩
theorem rule_b51ae05c5074_12 (e) :
    evaluate check_b51ae05c5074_12 e = .opposed ↔ Violated check_b51ae05c5074_12 e :=
  conflict_iff _ _
example : tests check_b51ae05c5074_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第十六条（节选）　无法采用实体围挡的，应当设置安全指示标志；
分句条件义务
-/
def check_b51ae05c5074_16 : Branch := ⟨.d, "无法采用实体围挡的", "", "设置安全指示标志", ""⟩
theorem rule_b51ae05c5074_16 (e) :
    evaluate check_b51ae05c5074_16 e = .opposed ↔ Violated check_b51ae05c5074_16 e :=
  conflict_iff _ _
example : tests check_b51ae05c5074_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第八条（节选）　不能自行利用或者处置的，应当委托其他符合环境保护要求并具有相应能力的单位或者个人进行处置和利用；
分句条件义务
-/
def check_b9de4df9ca9e_8 : Branch := ⟨.d, "不能自行利用或者处置的", "", "委托其他符合环境保护要求并具有相应能力的单位或者个人进行处置和利用", ""⟩
theorem rule_b9de4df9ca9e_8 (e) :
    evaluate check_b9de4df9ca9e_8 e = .opposed ↔ Violated check_b9de4df9ca9e_8 e :=
  conflict_iff _ _
example : tests check_b9de4df9ca9e_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十三条（节选）　煤矸石堆场（库）停止使用后，应当按照国家有关环境保护规定进行封场，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_b9de4df9ca9e_13 : Branch := ⟨.d, "煤矸石堆场（库）停止使用后", "", "按照国家有关环境保护规定进行封场，防止造成环境污染和生态破坏", ""⟩
theorem rule_b9de4df9ca9e_13 (e) :
    evaluate check_b9de4df9ca9e_13 e = .opposed ↔ Violated check_b9de4df9ca9e_13 e :=
  conflict_iff _ _
example : tests check_b9de4df9ca9e_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
