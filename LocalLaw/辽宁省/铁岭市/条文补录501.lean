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

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十八条（节选）　拟订年度立法计划时，应当确定一定数量的立法论证项目。
阶段义务
-/
def check_7ec78885903d_18 : Clause := .duty "拟订年度立法计划时" "" "确定一定数量的立法论证项目"
theorem rule_7ec78885903d_18 (f : Key → Fact) :
    evaluate check_7ec78885903d_18 f = .opposed ↔ Opposed check_7ec78885903d_18 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_7ec78885903d_42 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_7ec78885903d_42 (f : Key → Fact) :
    evaluate check_7ec78885903d_42 f = .opposed ↔ Opposed check_7ec78885903d_42 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_7ec78885903d_48 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_7ec78885903d_48 (f : Key → Fact) :
    evaluate check_7ec78885903d_48 f = .opposed ↔ Opposed check_7ec78885903d_48 f :=
  opposed_iff _ _
example : probes check_7ec78885903d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十三条（节选）　灯光设施残缺或者损坏时，产权单位或者经营单位应当及时修复。
阶段义务
-/
def check_833ce8ac83b0_13 : Clause := .duty "灯光设施残缺或者损坏时" "产权单位或者经营单位" "及时修复"
theorem rule_833ce8ac83b0_13 (f : Key → Fact) :
    evaluate check_833ce8ac83b0_13 f = .opposed ↔ Opposed check_833ce8ac83b0_13 f :=
  opposed_iff _ _
example : probes check_833ce8ac83b0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十六条（节选）　建设单位在销售物业之前，应当制定临时管理规约并向物业买受人予以说明。
阶段义务
-/
def check_834934156f6d_16 : Clause := .duty "建设单位在销售物业之前" "" "制定临时管理规约并向物业买受人予以说明"
theorem rule_834934156f6d_16 (f : Key → Fact) :
    evaluate check_834934156f6d_16 f = .opposed ↔ Opposed check_834934156f6d_16 f :=
  opposed_iff _ _
example : probes check_834934156f6d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十八条（节选）　未经业主大会同意，任何单位和个人不得改变物业服务用房的用途。
批准或同意等前提
-/
def check_834934156f6d_18 : Clause := .ban "未经业主大会同意" "任何单位和个人" "改变物业服务用房的用途"
theorem rule_834934156f6d_18 (f : Key → Fact) :
    evaluate check_834934156f6d_18 f = .opposed ↔ Opposed check_834934156f6d_18 f :=
  opposed_iff _ _
example : probes check_834934156f6d_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第二十一条（节选）　建设单位交付住宅物业时，应当向房屋买受人提供住宅质量保证书、住宅使用说明书、前期物业服务合同等资料。
阶段义务
-/
def check_834934156f6d_21 : Clause := .duty "建设单位交付住宅物业时" "" "向房屋买受人提供住宅质量保证书、住宅使用说明书、前期物业服务合同等资料"
theorem rule_834934156f6d_21 (f : Key → Fact) :
    evaluate check_834934156f6d_21 f = .opposed ↔ Opposed check_834934156f6d_21 f :=
  opposed_iff _ _
example : probes check_834934156f6d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
