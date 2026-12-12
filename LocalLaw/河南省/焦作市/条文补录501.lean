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

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第十八条（节选）　国土空间规划经法定程序批准后，任何组织或者个人不得擅自修改。
阶段禁止
-/
def check_ad3f4c51018f_18 : Clause := .ban "国土空间规划经法定程序批准后" "任何组织或者个人" "擅自修改"
theorem rule_ad3f4c51018f_18 (f : Key → Fact) :
    evaluate check_ad3f4c51018f_18 f = .opposed ↔ Opposed check_ad3f4c51018f_18 f :=
  opposed_iff _ _
example : probes check_ad3f4c51018f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十五条（节选）　建设项目批准、核准、备案后，自然资源和规划主管部门应当依据规划条件核发国有土地划拨决定书。
阶段义务
-/
def check_ad3f4c51018f_25 : Clause := .duty "建设项目批准、核准、备案后" "自然资源和规划主管部门" "依据规划条件核发国有土地划拨决定书"
theorem rule_ad3f4c51018f_25 (f : Key → Fact) :
    evaluate check_ad3f4c51018f_25 f = .opposed ↔ Opposed check_ad3f4c51018f_25 f :=
  opposed_iff _ _
example : probes check_ad3f4c51018f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十二条（节选）　市人民代表大会专门委员会或者常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_2171a2ca3155_42 : Clause := .duty "市人民代表大会专门委员会或者常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_2171a2ca3155_42 (f : Key → Fact) :
    evaluate check_2171a2ca3155_42 f = .opposed ↔ Opposed check_2171a2ca3155_42 f :=
  opposed_iff _ _
example : probes check_2171a2ca3155_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十九条（节选）　在进行城市新区开发、旧城改造、建设大型公用建筑时，应当按照专项规划及设置标准配套建设环境卫生设施。
阶段义务
-/
def check_207f9aafe634_29 : Clause := .duty "在进行城市新区开发、旧城改造、建设大型公用建筑时" "" "按照专项规划及设置标准配套建设环境卫生设施"
theorem rule_207f9aafe634_29 (f : Key → Fact) :
    evaluate check_207f9aafe634_29 f = .opposed ↔ Opposed check_207f9aafe634_29 f :=
  opposed_iff _ _
example : probes check_207f9aafe634_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第三十八条（节选）　未经市、县（市）市容环境卫生行政主管部门核准，不得擅自运输建筑垃圾。
批准或同意等前提
-/
def check_207f9aafe634_38 : Clause := .ban "未经市、县（市）市容环境卫生行政主管部门核准" "" "擅自运输建筑垃圾"
theorem rule_207f9aafe634_38 (f : Key → Fact) :
    evaluate check_207f9aafe634_38 f = .opposed ↔ Opposed check_207f9aafe634_38 f :=
  opposed_iff _ _
example : probes check_207f9aafe634_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十六条（节选）　城市绿线确定后，不得擅自调整。
阶段禁止
-/
def check_49d37d16ddd2_16 : Clause := .ban "城市绿线确定后" "" "擅自调整"
theorem rule_49d37d16ddd2_16 (f : Key → Fact) :
    evaluate check_49d37d16ddd2_16 f = .opposed ↔ Opposed check_49d37d16ddd2_16 f :=
  opposed_iff _ _
example : probes check_49d37d16ddd2_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
