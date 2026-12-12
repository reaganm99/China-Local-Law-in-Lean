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

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十三条（节选）　老年人患病住院治疗期间，子女所在单位应当允许其以调休或者双方协商的方式请假进行护理照料。
阶段义务
-/
def check_30d928cca349_33 : Clause := .duty "老年人患病住院治疗期间" "子女所在单位" "允许其以调休或者双方协商的方式请假进行护理照料"
theorem rule_30d928cca349_33 (f : Key → Fact) :
    evaluate check_30d928cca349_33 f = .opposed ↔ Opposed check_30d928cca349_33 f :=
  opposed_iff _ _
example : probes check_30d928cca349_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十九条（节选）　供水、供电、供气、通信、有线电视等单位接收相关设施设备后，应当负责水表、电能表、燃气表等分户终端计量装置或者入户端口前端的设施设备以及相关管线的维修、养护和更新改造。
阶段义务
-/
def check_515ba591fc22_49 : Clause := .duty "供水、供电、供气、通信、有线电视等单位接收相关设施设备后" "" "负责水表、电能表、燃气表等分户终端计量装置或者入户端口前端的设施设备以及相关管线的维修、养护和更新改造"
theorem rule_515ba591fc22_49 (f : Key → Fact) :
    evaluate check_515ba591fc22_49 f = .opposed ↔ Opposed check_515ba591fc22_49 f :=
  opposed_iff _ _
example : probes check_515ba591fc22_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
