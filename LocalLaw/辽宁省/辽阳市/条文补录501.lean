import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_4aa6790e2e10_32 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_4aa6790e2e10_32 (f : Key → Fact) :
    evaluate check_4aa6790e2e10_32 f = .opposed ↔ Opposed check_4aa6790e2e10_32 f :=
  opposed_iff _ _
example : probes check_4aa6790e2e10_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_4aa6790e2e10_38 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_4aa6790e2e10_38 (f : Key → Fact) :
    evaluate check_4aa6790e2e10_38 f = .opposed ↔ Opposed check_4aa6790e2e10_38 f :=
  opposed_iff _ _
example : probes check_4aa6790e2e10_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十条（节选）　年度立法计划通过后，应当送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_4aa6790e2e10_60 : Clause := .duty "年度立法计划通过后" "" "送省人民代表大会常务委员会法制工作机构"
theorem rule_4aa6790e2e10_60 (f : Key → Fact) :
    evaluate check_4aa6790e2e10_60 f = .opposed ↔ Opposed check_4aa6790e2e10_60 f :=
  opposed_iff _ _
example : probes check_4aa6790e2e10_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五条（节选）　市人民政府进行城乡规划决策时，应当将规划委员会的审议意见作为重要依据。
阶段义务
-/
def check_bfe44ea86808_5 : Clause := .duty "市人民政府进行城乡规划决策时" "" "将规划委员会的审议意见作为重要依据"
theorem rule_bfe44ea86808_5 (f : Key → Fact) :
    evaluate check_bfe44ea86808_5 f = .opposed ↔ Opposed check_bfe44ea86808_5 f :=
  opposed_iff _ _
example : probes check_bfe44ea86808_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十条（节选）　幼儿园取得办园许可证后，应当按照有关法律、法规到登记机关办理登记。
阶段义务
-/
def check_fc7537a5f477_10 : Clause := .duty "幼儿园取得办园许可证后" "" "按照有关法律、法规到登记机关办理登记"
theorem rule_fc7537a5f477_10 (f : Key → Fact) :
    evaluate check_fc7537a5f477_10 f = .opposed ↔ Opposed check_fc7537a5f477_10 f :=
  opposed_iff _ _
example : probes check_fc7537a5f477_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
