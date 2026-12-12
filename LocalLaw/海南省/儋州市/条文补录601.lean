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

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人、有关机关、组织应当根据代表团的要求派人介绍情况，回答询问。
分句条件义务
-/
def check_739ad2d3b121_23 : Branch := ⟨.d, "各代表团审议地方性法规案时", "提案人、有关机关、组织", "根据代表团的要求派人介绍情况，回答询问", ""⟩
theorem rule_739ad2d3b121_23 (e) :
    evaluate check_739ad2d3b121_23 e = .opposed ↔ Violated check_739ad2d3b121_23 e :=
  conflict_iff _ _
example : tests check_739ad2d3b121_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十条（节选）　属于市人民政府提出的，应当经市人民政府常务会议审议通过；
分句条件义务
-/
def check_739ad2d3b121_30 : Branch := ⟨.d, "属于市人民政府提出的", "", "经市人民政府常务会议审议通过", ""⟩
theorem rule_739ad2d3b121_30 (e) :
    evaluate check_739ad2d3b121_30 e = .opposed ↔ Violated check_739ad2d3b121_30 e :=
  conflict_iff _ _
example : tests check_739ad2d3b121_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十条（节选）　采矿权出让时，自然资源主管部门应当在公告、公示、采矿权出让合同和有关文件中明确矿山生态修复、建设绿色矿山等要求，并明确采矿权人不履行矿山生态修复义务的违约责任。
条件下的两项义务
-/
def check_8287cffa24ff_10 : Branch := ⟨.dd, "采矿权出让时", "自然资源主管部门", "在公告、公示、采矿权出让合同和有关文件中明确矿山生态修复、建设绿色矿山等要求", "明确采矿权人不履行矿山生态修复义务的违约责任"⟩
theorem rule_8287cffa24ff_10 (e) :
    evaluate check_8287cffa24ff_10 e = .opposed ↔ Violated check_8287cffa24ff_10 e :=
  conflict_iff _ _
example : tests check_8287cffa24ff_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十八条（节选）　矿山生态修复工程验收合格后，采矿权人、非法开采行为人、历史遗留矿山生态修复项目承担单位应当承担管护责任。
分句条件义务
-/
def check_8287cffa24ff_18 : Branch := ⟨.d, "矿山生态修复工程验收合格后", "采矿权人、非法开采行为人、历史遗留矿山生态修复项目承担单位", "承担管护责任", ""⟩
theorem rule_8287cffa24ff_18 (e) :
    evaluate check_8287cffa24ff_18 e = .opposed ↔ Violated check_8287cffa24ff_18 e :=
  conflict_iff _ _
example : tests check_8287cffa24ff_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
