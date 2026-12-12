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

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二十五条（节选）　建房村民、农村建筑工匠或者建筑施工企业应当及时清运建筑垃圾，不得随意倾倒、抛撒或者堆放。
义务与禁止
-/
def check_a48e59a5e5f7_25 : Branch := ⟨.db, "", "建房村民、农村建筑工匠或者建筑施工企业", "及时清运建筑垃圾", "随意倾倒、抛撒或者堆放"⟩
theorem rule_a48e59a5e5f7_25 (e) :
    evaluate check_a48e59a5e5f7_25 e = .opposed ↔ Violated check_a48e59a5e5f7_25 e :=
  conflict_iff _ _
example : tests check_a48e59a5e5f7_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第二十八条（节选）　建房村民、农村建筑工匠和建筑施工企业应当配合监督检查，不得拒绝或者阻碍。
义务与禁止
-/
def check_a48e59a5e5f7_28 : Branch := ⟨.db, "", "建房村民、农村建筑工匠和建筑施工企业", "配合监督检查", "拒绝或者阻碍"⟩
theorem rule_a48e59a5e5f7_28 (e) :
    evaluate check_a48e59a5e5f7_28 e = .opposed ↔ Violated check_a48e59a5e5f7_28 e :=
  conflict_iff _ _
example : tests check_a48e59a5e5f7_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十三条（节选）　森林公园管理机构应当根据森林公园总体规划确定的游客容量组织安排旅游活动，不得超过最大游客容量接待游客。
义务与禁止
-/
def check_61a10b6a14ea_23 : Branch := ⟨.db, "", "森林公园管理机构", "根据森林公园总体规划确定的游客容量组织安排旅游活动", "超过最大游客容量接待游客"⟩
theorem rule_61a10b6a14ea_23 (e) :
    evaluate check_61a10b6a14ea_23 e = .opposed ↔ Violated check_61a10b6a14ea_23 e :=
  conflict_iff _ _
example : tests check_61a10b6a14ea_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十三条（节选）　资江流域新建、改建、扩建建设项目需要直接取用水资源的，建设单位应当编制建设项目水资源论证报告，并依法办理取水许可手续。
条件下的两项义务
-/
def check_38abec50d712_23 : Branch := ⟨.dd, "资江流域新建、改建、扩建建设项目需要直接取用水资源的", "建设单位", "编制建设项目水资源论证报告", "依法办理取水许可手续"⟩
theorem rule_38abec50d712_23 (e) :
    evaluate check_38abec50d712_23 e = .opposed ↔ Violated check_38abec50d712_23 e :=
  conflict_iff _ _
example : tests check_38abec50d712_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
