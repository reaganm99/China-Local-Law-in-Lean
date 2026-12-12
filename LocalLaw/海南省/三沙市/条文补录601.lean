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

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人、有关机关、组织应当根据代表团的要求派人到会介绍情况，回答询问。
分句条件义务
-/
def check_31c058ae6067_23 : Branch := ⟨.d, "各代表团审议地方性法规案时", "提案人、有关机关、组织", "根据代表团的要求派人到会介绍情况，回答询问", ""⟩
theorem rule_31c058ae6067_23 (e) :
    evaluate check_31c058ae6067_23 e = .opposed ↔ Violated check_31c058ae6067_23 e :=
  conflict_iff _ _
example : tests check_31c058ae6067_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十一条（节选）　属于市人民政府提出的，应当经市人民政府常务会议审议通过；
分句条件义务
-/
def check_31c058ae6067_31 : Branch := ⟨.d, "属于市人民政府提出的", "", "经市人民政府常务会议审议通过", ""⟩
theorem rule_31c058ae6067_31 (e) :
    evaluate check_31c058ae6067_31 e = .opposed ↔ Violated check_31c058ae6067_31 e :=
  conflict_iff _ _
example : tests check_31c058ae6067_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三十二条（节选）　问题严重的，应当限制或者停止养殖。
分句条件义务
-/
def check_461eca087b79_32 : Branch := ⟨.d, "问题严重的", "", "限制或者停止养殖", ""⟩
theorem rule_461eca087b79_32 (e) :
    evaluate check_461eca087b79_32 e = .opposed ↔ Violated check_461eca087b79_32 e :=
  conflict_iff _ _
example : tests check_461eca087b79_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十八条（节选）　运输单位发现垃圾集中收集点交付的生活垃圾不符合分类要求的，应当及时告知管理人员进行改正；
分句条件义务
-/
def check_1ce80707bce2_18 : Branch := ⟨.d, "运输单位发现垃圾集中收集点交付的生活垃圾不符合分类要求的", "", "及时告知管理人员进行改正", ""⟩
theorem rule_1ce80707bce2_18 (e) :
    evaluate check_1ce80707bce2_18 e = .opposed ↔ Violated check_1ce80707bce2_18 e :=
  conflict_iff _ _
example : tests check_1ce80707bce2_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二十一条（节选）　处置单位发现交付的生活垃圾不符合分类要求的，应当要求收集、运输单位改正；
分句条件义务
-/
def check_1ce80707bce2_21 : Branch := ⟨.d, "处置单位发现交付的生活垃圾不符合分类要求的", "", "要求收集、运输单位改正", ""⟩
theorem rule_1ce80707bce2_21 (e) :
    evaluate check_1ce80707bce2_21 e = .opposed ↔ Violated check_1ce80707bce2_21 e :=
  conflict_iff _ _
example : tests check_1ce80707bce2_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
