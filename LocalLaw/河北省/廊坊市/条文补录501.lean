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

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十六条（节选）　启动重污染天气应急预案后，相关单位应当严格落实应急响应措施。
阶段义务
-/
def check_e3cf3aa6b199_16 : Clause := .duty "启动重污染天气应急预案后" "相关单位" "严格落实应急响应措施"
theorem rule_e3cf3aa6b199_16 (f : Key → Fact) :
    evaluate check_e3cf3aa6b199_16 f = .opposed ↔ Opposed check_e3cf3aa6b199_16 f :=
  opposed_iff _ _
example : probes check_e3cf3aa6b199_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十二条（节选）　设计方案确需改变时，应当报原批准机关审批。
阶段义务
-/
def check_ed712c418b8c_12 : Clause := .duty "设计方案确需改变时" "" "报原批准机关审批"
theorem rule_ed712c418b8c_12 (f : Key → Fact) :
    evaluate check_ed712c418b8c_12 f = .opposed ↔ Opposed check_ed712c418b8c_12 f :=
  opposed_iff _ _
example : probes check_ed712c418b8c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十九条（节选）　未经批准，任何单位和个人不得占用人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊经营、兜售商品、招揽工作等活动。
批准或同意等前提
-/
def check_7b42560fa6aa_19 : Clause := .ban "未经批准" "任何单位和个人" "占用人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊经营、兜售商品、招揽工作等活动"
theorem rule_7b42560fa6aa_19 (f : Key → Fact) :
    evaluate check_7b42560fa6aa_19 f = .opposed ↔ Opposed check_7b42560fa6aa_19 f :=
  opposed_iff _ _
example : probes check_7b42560fa6aa_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十八条（节选）　在安排志愿者参与具有较大人身伤害风险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_17ad3fe628fc_18 : Clause := .duty "在安排志愿者参与具有较大人身伤害风险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_17ad3fe628fc_18 (f : Key → Fact) :
    evaluate check_17ad3fe628fc_18 f = .opposed ↔ Opposed check_17ad3fe628fc_18 f :=
  opposed_iff _ _
example : probes check_17ad3fe628fc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十二条（节选）　志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时，应当接受发生地人民政府设立的应急指挥机构的统一指挥、协调。
阶段义务
-/
def check_17ad3fe628fc_22 : Clause := .duty "志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时" "" "接受发生地人民政府设立的应急指挥机构的统一指挥、协调"
theorem rule_17ad3fe628fc_22 (f : Key → Fact) :
    evaluate check_17ad3fe628fc_22 f = .opposed ↔ Opposed check_17ad3fe628fc_22 f :=
  opposed_iff _ _
example : probes check_17ad3fe628fc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
