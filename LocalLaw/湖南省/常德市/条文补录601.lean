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

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第十七条（节选）　土地属村集体所有的，应当召开村民会议或者村民代表会议进行讨论；
分句条件义务
-/
def check_b4cd5f3e43f3_17 : Branch := ⟨.d, "土地属村集体所有的", "", "召开村民会议或者村民代表会议进行讨论", ""⟩
theorem rule_b4cd5f3e43f3_17 (e) :
    evaluate check_b4cd5f3e43f3_17 e = .opposed ↔ Violated check_b4cd5f3e43f3_17 e :=
  conflict_iff _ _
example : tests check_b4cd5f3e43f3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三十条（节选）　土地属村民小组所有的，应当召开村民小组会议讨论通过；
分句条件义务
-/
def check_b4cd5f3e43f3_30 : Branch := ⟨.d, "土地属村民小组所有的", "", "召开村民小组会议讨论通过", ""⟩
theorem rule_b4cd5f3e43f3_30 (e) :
    evaluate check_b4cd5f3e43f3_30 e = .opposed ↔ Violated check_b4cd5f3e43f3_30 e :=
  conflict_iff _ _
example : tests check_b4cd5f3e43f3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三十四条（节选）　颁发了乡村建设规划许可证的，应当同时注销；
分句条件义务
-/
def check_b4cd5f3e43f3_34 : Branch := ⟨.d, "颁发了乡村建设规划许可证的", "", "同时注销", ""⟩
theorem rule_b4cd5f3e43f3_34 (e) :
    evaluate check_b4cd5f3e43f3_34 e = .opposed ↔ Violated check_b4cd5f3e43f3_34 e :=
  conflict_iff _ _
example : tests check_b4cd5f3e43f3_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第十二条（节选）　非机动车行经人行横道时，应当减速；
分句条件义务
-/
def check_4abf8979d4ce_12 : Branch := ⟨.d, "非机动车行经人行横道时", "", "减速", ""⟩
theorem rule_4abf8979d4ce_12 (e) :
    evaluate check_4abf8979d4ce_12 e = .opposed ↔ Violated check_4abf8979d4ce_12 e :=
  conflict_iff _ _
example : tests check_4abf8979d4ce_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
