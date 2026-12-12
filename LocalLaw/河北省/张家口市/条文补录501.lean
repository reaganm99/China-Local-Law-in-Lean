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

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十八条（节选）　占用期满后，施工单位应当及时清理现场。
阶段义务
-/
def check_7241e41a0088_18 : Clause := .duty "占用期满后" "施工单位" "及时清理现场"
theorem rule_7241e41a0088_18 (f : Key → Fact) :
    evaluate check_7241e41a0088_18 f = .opposed ↔ Opposed check_7241e41a0088_18 f :=
  opposed_iff _ _
example : probes check_7241e41a0088_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十三条（节选）　建设工程项目的附属绿化工程报行政审批部门进行设计方案审批和竣工验收时，城市园林绿化行政主管部门应当参与审查。
阶段义务
-/
def check_61063d1d4b35_13 : Clause := .duty "建设工程项目的附属绿化工程报行政审批部门进行设计方案审批和竣工验收时" "城市园林绿化行政主管部门" "参与审查"
theorem rule_61063d1d4b35_13 (f : Key → Fact) :
    evaluate check_61063d1d4b35_13 f = .opposed ↔ Opposed check_61063d1d4b35_13 f :=
  opposed_iff _ _
example : probes check_61063d1d4b35_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第九条（节选）　市、县级人民政府在推进城市更新改造过程中，应当统筹考虑快递末端服务设施的建设和改造。
阶段义务
-/
def check_8b7e3df0e11c_9 : Clause := .duty "市、县级人民政府在推进城市更新改造过程中" "" "统筹考虑快递末端服务设施的建设和改造"
theorem rule_8b7e3df0e11c_9 (f : Key → Fact) :
    evaluate check_8b7e3df0e11c_9 f = .opposed ↔ Opposed check_8b7e3df0e11c_9 f :=
  opposed_iff _ _
example : probes check_8b7e3df0e11c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十七条（节选）　停放者在道路临时停车泊位停放车辆时，应当按照标志、标线有序停放。
阶段义务
-/
def check_7ffe1730425c_37 : Clause := .duty "停放者在道路临时停车泊位停放车辆时" "" "按照标志、标线有序停放"
theorem rule_7ffe1730425c_37 (f : Key → Fact) :
    evaluate check_7ffe1730425c_37 f = .opposed ↔ Opposed check_7ffe1730425c_37 f :=
  opposed_iff _ _
example : probes check_7ffe1730425c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第三十条（节选）　未经许可，任何单位和个人不得从事河道采砂活动。
批准或同意等前提
-/
def check_2d43a677dec4_30 : Clause := .ban "未经许可" "任何单位和个人" "从事河道采砂活动"
theorem rule_2d43a677dec4_30 (f : Key → Fact) :
    evaluate check_2d43a677dec4_30 f = .opposed ↔ Opposed check_2d43a677dec4_30 f :=
  opposed_iff _ _
example : probes check_2d43a677dec4_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第十条（节选）　未经许可，不得从事经营活动。
批准或同意等前提
-/
def check_cadff61806c5_10 : Clause := .ban "未经许可" "" "从事经营活动"
theorem rule_cadff61806c5_10 (f : Key → Fact) :
    evaluate check_cadff61806c5_10 f = .opposed ↔ Opposed check_cadff61806c5_10 f :=
  opposed_iff _ _
example : probes check_cadff61806c5_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四十六条（节选）　物业服务人承接物业时，应当与业主委员会或物业管理委员会办理物业验收手续。
阶段义务
-/
def check_499e39475d2a_46 : Clause := .duty "物业服务人承接物业时" "" "与业主委员会或物业管理委员会办理物业验收手续"
theorem rule_499e39475d2a_46 (f : Key → Fact) :
    evaluate check_499e39475d2a_46 f = .opposed ↔ Opposed check_499e39475d2a_46 f :=
  opposed_iff _ _
example : probes check_499e39475d2a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
