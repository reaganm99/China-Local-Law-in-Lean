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

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第二十三条（节选）　常务委员会在审议法规案前，应当由法制工作委员会将法规草案或草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
阶段义务
-/
def check_22728c35aecf_23 : Clause := .duty "常务委员会在审议法规案前" "" "由法制工作委员会将法规草案或草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"
theorem rule_22728c35aecf_23 (f : Key → Fact) :
    evaluate check_22728c35aecf_23 f = .opposed ↔ Opposed check_22728c35aecf_23 f :=
  opposed_iff _ _
example : probes check_22728c35aecf_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二十八条（节选）　未经许可，不得开展犬只诊疗活动。
批准或同意等前提
-/
def check_1697c28ebab5_28 : Clause := .ban "未经许可" "" "开展犬只诊疗活动"
theorem rule_1697c28ebab5_28 (f : Key → Fact) :
    evaluate check_1697c28ebab5_28 f = .opposed ↔ Opposed check_1697c28ebab5_28 f :=
  opposed_iff _ _
example : probes check_1697c28ebab5_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十九条（节选）　市场监督管理部门在办理营业执照时，应当书面告知经营者遵守保护规划的业态布局要求及相关规定。
阶段义务
-/
def check_0a4f9a15755d_19 : Clause := .duty "市场监督管理部门在办理营业执照时" "" "书面告知经营者遵守保护规划的业态布局要求及相关规定"
theorem rule_0a4f9a15755d_19 (f : Key → Fact) :
    evaluate check_0a4f9a15755d_19 f = .opposed ↔ Opposed check_0a4f9a15755d_19 f :=
  opposed_iff _ _
example : probes check_0a4f9a15755d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十九条（节选）　政府有关部门在制定有关政策时，应当将文明行为记录作为优惠、奖励的重要参考。
阶段义务
-/
def check_96bf4bd3dc1d_19 : Clause := .duty "政府有关部门在制定有关政策时" "" "将文明行为记录作为优惠、奖励的重要参考"
theorem rule_96bf4bd3dc1d_19 (f : Key → Fact) :
    evaluate check_96bf4bd3dc1d_19 f = .opposed ↔ Opposed check_96bf4bd3dc1d_19 f :=
  opposed_iff _ _
example : probes check_96bf4bd3dc1d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
