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

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十八条（节选）　市人民代表大会举行会议时，应当使用国家通用语言文字和藏语言文字。
阶段义务
-/
def check_bbf407120c28_28 : Clause := .duty "市人民代表大会举行会议时" "" "使用国家通用语言文字和藏语言文字"
theorem rule_bbf407120c28_28 (f : Key → Fact) :
    evaluate check_bbf407120c28_28 f = .opposed ↔ Opposed check_bbf407120c28_28 f :=
  opposed_iff _ _
example : probes check_bbf407120c28_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十六条（节选）　用于生产经营的出租房出租前，出租人应当确保其出租的厂（场）房、仓库、生产经营场所以及相关设施、设备符合规定的消防安全条件并与相应的火灾危险性类别相匹配。
阶段义务
-/
def check_f4fe4f2bf951_26 : Clause := .duty "用于生产经营的出租房出租前" "出租人" "确保其出租的厂（场）房、仓库、生产经营场所以及相关设施、设备符合规定的消防安全条件并与相应的火灾危险性类别相匹配"
theorem rule_f4fe4f2bf951_26 (f : Key → Fact) :
    evaluate check_f4fe4f2bf951_26 f = .opposed ↔ Opposed check_f4fe4f2bf951_26 f :=
  opposed_iff _ _
example : probes check_f4fe4f2bf951_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十三条（节选）　市人民代表大会常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_50e926db5f3d_33 : Clause := .duty "市人民代表大会常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_50e926db5f3d_33 (f : Key → Fact) :
    evaluate check_50e926db5f3d_33 f = .opposed ↔ Opposed check_50e926db5f3d_33 f :=
  opposed_iff _ _
example : probes check_50e926db5f3d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十六条（节选）　市、县（市、区）人民政府及其相关部门在组织编制国土空间规划及乡村建设、文化和旅游发展等专项规划时，应当体现红色文化资源保护利用的要求。
阶段义务
-/
def check_baf2b0814e43_16 : Clause := .duty "市、县（市、区）人民政府及其相关部门在组织编制国土空间规划及乡村建设、文化和旅游发展等专项规划时" "" "体现红色文化资源保护利用的要求"
theorem rule_baf2b0814e43_16 (f : Key → Fact) :
    evaluate check_baf2b0814e43_16 f = .opposed ↔ Opposed check_baf2b0814e43_16 f :=
  opposed_iff _ _
example : probes check_baf2b0814e43_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第九条（节选）　市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当包含雅鲁藏布江流域生态保护工作情况。
阶段义务
-/
def check_bca12989c8dc_9 : Clause := .duty "市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时" "" "包含雅鲁藏布江流域生态保护工作情况"
theorem rule_bca12989c8dc_9 (f : Key → Fact) :
    evaluate check_bca12989c8dc_9 f = .opposed ↔ Opposed check_bca12989c8dc_9 f :=
  opposed_iff _ _
example : probes check_bca12989c8dc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
