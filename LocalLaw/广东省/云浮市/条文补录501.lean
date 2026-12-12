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

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十五条（节选）　立法建议项目在列入市人民代表大会常务委员会年度立法计划前，应当进行论证。
阶段义务
-/
def check_2a8025cadf57_15 : Clause := .duty "立法建议项目在列入市人民代表大会常务委员会年度立法计划前" "" "进行论证"
theorem rule_2a8025cadf57_15 (f : Key → Fact) :
    evaluate check_2a8025cadf57_15 f = .opposed ↔ Opposed check_2a8025cadf57_15 f :=
  opposed_iff _ _
example : probes check_2a8025cadf57_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十九条（节选）　自然资源主管部门依法核发相关建设用地规划许可证时，应当征求城镇排水主管部门的意见。
阶段义务
-/
def check_a17d194bf51c_19 : Clause := .duty "自然资源主管部门依法核发相关建设用地规划许可证时" "" "征求城镇排水主管部门的意见"
theorem rule_a17d194bf51c_19 (f : Key → Fact) :
    evaluate check_a17d194bf51c_19 f = .opposed ↔ Opposed check_a17d194bf51c_19 f :=
  opposed_iff _ _
example : probes check_a17d194bf51c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十九条（节选）　未经批准，任何单位和个人不得在遗址内从事调查、勘探、发掘和文物考古标本采集等活动。
批准或同意等前提
-/
def check_ff5339fdfd24_19 : Clause := .ban "未经批准" "任何单位和个人" "在遗址内从事调查、勘探、发掘和文物考古标本采集等活动"
theorem rule_ff5339fdfd24_19 (f : Key → Fact) :
    evaluate check_ff5339fdfd24_19 f = .opposed ↔ Opposed check_ff5339fdfd24_19 f :=
  opposed_iff _ _
example : probes check_ff5339fdfd24_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十三条（节选）　旅游、交通、民政等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时，应当包含磨刀山遗址相关内容。
阶段义务
-/
def check_ff5339fdfd24_23 : Clause := .duty "旅游、交通、民政等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时" "" "包含磨刀山遗址相关内容"
theorem rule_ff5339fdfd24_23 (f : Key → Fact) :
    evaluate check_ff5339fdfd24_23 f = .opposed ↔ Opposed check_ff5339fdfd24_23 f :=
  opposed_iff _ _
example : probes check_ff5339fdfd24_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
