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

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十一条（节选）　新建、改建、扩建地下管线的，建设单位应当依法向县级以上人民政府自然资源和规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_cb9c55c4cc90_11 : Clause := .duty "新建、改建、扩建地下管线的" "建设单位" "依法向县级以上人民政府自然资源和规划主管部门申请办理建设工程规划许可证"
theorem rule_cb9c55c4cc90_11 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_11 f = .opposed ↔ Opposed check_cb9c55c4cc90_11 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十六条（节选）　地下管线工程建设可能影响交通安全、环境保护、文物保护、绿化、消防、人民防空、测量标志、航道、河道、城市地表及地下水系、公路及轨道交通等设施的，应当征求相关管理部门意见或者依法办理审批手续。
条件义务
-/
def check_cb9c55c4cc90_16 : Clause := .duty "地下管线工程建设可能影响交通安全、环境保护、文物保护、绿化、消防、人民防空、测量标志、航道、河道、城市地表及地下水系、公路及轨道交通等设施的" "" "征求相关管理部门意见或者依法办理审批手续"
theorem rule_cb9c55c4cc90_16 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_16 f = .opposed ↔ Opposed check_cb9c55c4cc90_16 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十七条（节选）　不能同步建设的，道路建设单位应当按照规划要求预留地下管线位置。
条件义务
-/
def check_cb9c55c4cc90_17 : Clause := .duty "不能同步建设的" "道路建设单位" "按照规划要求预留地下管线位置"
theorem rule_cb9c55c4cc90_17 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_17 f = .opposed ↔ Opposed check_cb9c55c4cc90_17 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二十七条（节选）　验收合格且资料齐全的，地下管线权属单位不得拒绝接收。
条件禁止
-/
def check_cb9c55c4cc90_27 : Clause := .ban "验收合格且资料齐全的" "地下管线权属单位" "拒绝接收"
theorem rule_cb9c55c4cc90_27 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_27 f = .opposed ↔ Opposed check_cb9c55c4cc90_27 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第四十三条（节选）　地下管线权属单位应当建立与地下管线综合管理信息系统统一标准的地下管线信息系统，并对信息系统进行动态管理和维护。
并列义务
-/
def check_cb9c55c4cc90_43 : Clause := .both "地下管线权属单位" "建立与地下管线综合管理信息系统统一标准的地下管线信息系统" "对信息系统进行动态管理和维护"
theorem rule_cb9c55c4cc90_43 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_43 f = .opposed ↔ Opposed check_cb9c55c4cc90_43 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第四十六条（节选）　公民、法人和其他组织利用地下管线综合管理信息系统查阅地下管线档案信息资料的，应当遵守国家有关保密规定。
条件义务
-/
def check_cb9c55c4cc90_46 : Clause := .duty "公民、法人和其他组织利用地下管线综合管理信息系统查阅地下管线档案信息资料的" "" "遵守国家有关保密规定"
theorem rule_cb9c55c4cc90_46 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_46 f = .opposed ↔ Opposed check_cb9c55c4cc90_46 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十一条（节选）　对单位或者个人因遵守城市山体保护规定致使合法权益受到损失的，应当依法给予补偿。
条件义务
-/
def check_01a0ac92ed24_21 : Clause := .duty "对单位或者个人因遵守城市山体保护规定致使合法权益受到损失的" "" "依法给予补偿"
theorem rule_01a0ac92ed24_21 (f : Key → Fact) :
    evaluate check_01a0ac92ed24_21 f = .opposed ↔ Opposed check_01a0ac92ed24_21 f :=
  opposed_iff _ _
example : probes check_01a0ac92ed24_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第九条（节选）　不能有效制止、纠正或者需要其他有关单位依法处理的，应当通知市容和环境卫生主管部门或者有关单位依法处理。
条件义务
-/
def check_b059d200837b_9 : Clause := .duty "不能有效制止、纠正或者需要其他有关单位依法处理的" "" "通知市容和环境卫生主管部门或者有关单位依法处理"
theorem rule_b059d200837b_9 (f : Key → Fact) :
    evaluate check_b059d200837b_9 f = .opposed ↔ Opposed check_b059d200837b_9 f :=
  opposed_iff _ _
example : probes check_b059d200837b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f5c889cb55a4_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f5c889cb55a4_23 (f : Key → Fact) :
    evaluate check_f5c889cb55a4_23 f = .opposed ↔ Opposed check_f5c889cb55a4_23 f :=
  opposed_iff _ _
example : probes check_f5c889cb55a4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第三十条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_f5c889cb55a4_30 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_f5c889cb55a4_30 (f : Key → Fact) :
    evaluate check_f5c889cb55a4_30 f = .opposed ↔ Opposed check_f5c889cb55a4_30 f :=
  opposed_iff _ _
example : probes check_f5c889cb55a4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五十四条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_f5c889cb55a4_54 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_f5c889cb55a4_54 (f : Key → Fact) :
    evaluate check_f5c889cb55a4_54 f = .opposed ↔ Opposed check_f5c889cb55a4_54 f :=
  opposed_iff _ _
example : probes check_f5c889cb55a4_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第十条（节选）　风景名胜区规划未经批准的，不得在风景名胜区内进行各类建设活动。
条件禁止
-/
def check_c261f9d6802e_10 : Clause := .ban "风景名胜区规划未经批准的" "" "在风景名胜区内进行各类建设活动"
theorem rule_c261f9d6802e_10 (f : Key → Fact) :
    evaluate check_c261f9d6802e_10 f = .opposed ↔ Opposed check_c261f9d6802e_10 f :=
  opposed_iff _ _
example : probes check_c261f9d6802e_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
