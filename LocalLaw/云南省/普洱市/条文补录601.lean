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

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第十条（节选）　确需变更的，应当按原审批程序报批并向社会公布。
分句条件义务
-/
def check_a29d372d04ca_10 : Branch := ⟨.d, "确需变更的", "", "按原审批程序报批并向社会公布", ""⟩
theorem rule_a29d372d04ca_10 (e) :
    evaluate check_a29d372d04ca_10 e = .opposed ↔ Violated check_a29d372d04ca_10 e :=
  conflict_iff _ _
example : tests check_a29d372d04ca_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第七条（节选）　确需调整或者修改的，应当依照原批准程序办理。
分句条件义务
-/
def check_4f12ed2a15e7_7 : Branch := ⟨.d, "确需调整或者修改的", "", "依照原批准程序办理", ""⟩
theorem rule_4f12ed2a15e7_7 (e) :
    evaluate check_4f12ed2a15e7_7 e = .opposed ↔ Violated check_4f12ed2a15e7_7 e :=
  conflict_iff _ _
example : tests check_4f12ed2a15e7_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
