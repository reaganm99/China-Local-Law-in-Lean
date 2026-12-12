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

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规草案提出具体、明确的审议意见。
阶段义务
-/
def check_6a4070e826e5_33 : Clause := .duty "常务委员会分组会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规草案提出具体、明确的审议意见"
theorem rule_6a4070e826e5_33 (f : Key → Fact) :
    evaluate check_6a4070e826e5_33 f = .opposed ↔ Opposed check_6a4070e826e5_33 f :=
  opposed_iff _ _
example : probes check_6a4070e826e5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_6a4070e826e5_37 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_6a4070e826e5_37 (f : Key → Fact) :
    evaluate check_6a4070e826e5_37 f = .opposed ↔ Opposed check_6a4070e826e5_37 f :=
  opposed_iff _ _
example : probes check_6a4070e826e5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十八条（节选）　财政经济委员会进行初步审查时，应当邀请代表参加。
阶段义务
-/
def check_4644d65bf309_38 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请代表参加"
theorem rule_4644d65bf309_38 (f : Key → Fact) :
    evaluate check_4644d65bf309_38 f = .opposed ↔ Opposed check_4644d65bf309_38 f :=
  opposed_iff _ _
example : probes check_4644d65bf309_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十六条（节选）　建设单位向市自然资源主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_cbc12a4c2d66_16 : Clause := .duty "建设单位向市自然资源主管部门报送建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_cbc12a4c2d66_16 (f : Key → Fact) :
    evaluate check_cbc12a4c2d66_16 f = .opposed ↔ Opposed check_cbc12a4c2d66_16 f :=
  opposed_iff _ _
example : probes check_cbc12a4c2d66_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第三十一条（节选）　发现危害生态平衡的植物时，城市绿化行政主管部门应当责令其养护管理单位及时根除。
阶段义务
-/
def check_cbc12a4c2d66_31 : Clause := .duty "发现危害生态平衡的植物时" "城市绿化行政主管部门" "责令其养护管理单位及时根除"
theorem rule_cbc12a4c2d66_31 (f : Key → Fact) :
    evaluate check_cbc12a4c2d66_31 f = .opposed ↔ Opposed check_cbc12a4c2d66_31 f :=
  opposed_iff _ _
example : probes check_cbc12a4c2d66_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
