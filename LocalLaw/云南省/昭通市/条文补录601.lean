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

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十七条（节选）　任何组织和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损坏或者擅自拆除养老服务设施。
两项禁止
-/
def check_0acd04453aeb_17 : Branch := ⟨.bb, "", "任何组织和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质", "侵占、损坏或者擅自拆除养老服务设施"⟩
theorem rule_0acd04453aeb_17 (e) :
    evaluate check_0acd04453aeb_17 e = .opposed ↔ Violated check_0acd04453aeb_17 e :=
  conflict_iff _ _
example : tests check_0acd04453aeb_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十三条（节选）　在城市河道管理和保护范围内新建、改建、扩建建（构）筑物的，应当按照城市河道管理和保护专项规划，依照法律法规审批。
分句条件义务
-/
def check_92702e30a3cb_13 : Branch := ⟨.d, "在城市河道管理和保护范围内新建、改建、扩建建（构）筑物的", "", "按照城市河道管理和保护专项规划，依照法律法规审批", ""⟩
theorem rule_92702e30a3cb_13 (e) :
    evaluate check_92702e30a3cb_13 e = .opposed ↔ Violated check_92702e30a3cb_13 e :=
  conflict_iff _ _
example : tests check_92702e30a3cb_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第十二条（节选）　市政公用设施出现污损的，应当及时保洁、修复或者更换。
分句条件义务
-/
def check_7e1e9b627027_12 : Branch := ⟨.d, "市政公用设施出现污损的", "", "及时保洁、修复或者更换", ""⟩
theorem rule_7e1e9b627027_12 (e) :
    evaluate check_7e1e9b627027_12 e = .opposed ↔ Violated check_7e1e9b627027_12 e :=
  conflict_iff _ _
example : tests check_7e1e9b627027_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十八条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并对物料覆盖；
条件下的两项义务
-/
def check_fa9499f38c15_18 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "对物料覆盖"⟩
theorem rule_fa9499f38c15_18 (e) :
    evaluate check_fa9499f38c15_18 e = .opposed ↔ Violated check_fa9499f38c15_18 e :=
  conflict_iff _ _
example : tests check_fa9499f38c15_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第二十条（节选）　超过3个月未开工或者未利用的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_fa9499f38c15_20 : Branch := ⟨.d, "超过3个月未开工或者未利用的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_fa9499f38c15_20 (e) :
    evaluate check_fa9499f38c15_20 e = .opposed ↔ Violated check_fa9499f38c15_20 e :=
  conflict_iff _ _
example : tests check_fa9499f38c15_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
