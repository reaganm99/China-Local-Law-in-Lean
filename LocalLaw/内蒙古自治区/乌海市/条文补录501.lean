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

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出立法建议项目草案及其说明。
阶段义务
-/
def check_41f2a22450c3_10 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出立法建议项目草案及其说明"
theorem rule_41f2a22450c3_10 (f : Key → Fact) :
    evaluate check_41f2a22450c3_10 f = .opposed ↔ Opposed check_41f2a22450c3_10 f :=
  opposed_iff _ _
example : probes check_41f2a22450c3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_41f2a22450c3_29 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_41f2a22450c3_29 (f : Key → Fact) :
    evaluate check_41f2a22450c3_29 f = .opposed ↔ Opposed check_41f2a22450c3_29 f :=
  opposed_iff _ _
example : probes check_41f2a22450c3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第九条（节选）　新建物业出售前，建设单位应当持建设用地规划许可证和规划总平面图等相关文件到区住宅物业行政主管部门进行物业管理区域备案。
阶段义务
-/
def check_c3302dcfc62a_9 : Clause := .duty "新建物业出售前" "建设单位" "持建设用地规划许可证和规划总平面图等相关文件到区住宅物业行政主管部门进行物业管理区域备案"
theorem rule_c3302dcfc62a_9 (f : Key → Fact) :
    evaluate check_c3302dcfc62a_9 f = .opposed ↔ Opposed check_c3302dcfc62a_9 f :=
  opposed_iff _ _
example : probes check_c3302dcfc62a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第十二条（节选）　建设单位编制建设项目设计方案时，应当遵循一个物业管理区域配套建设独立使用的物业管理用房的原则。
阶段义务
-/
def check_c3302dcfc62a_12 : Clause := .duty "建设单位编制建设项目设计方案时" "" "遵循一个物业管理区域配套建设独立使用的物业管理用房的原则"
theorem rule_c3302dcfc62a_12 (f : Key → Fact) :
    evaluate check_c3302dcfc62a_12 f = .opposed ↔ Opposed check_c3302dcfc62a_12 f :=
  opposed_iff _ _
example : probes check_c3302dcfc62a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
