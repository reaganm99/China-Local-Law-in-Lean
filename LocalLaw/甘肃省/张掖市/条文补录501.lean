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

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十九条（节选）　未经城市管理综合执法部门许可，任何单位和个人不得擅自占用城市道路摆摊设点、店外经营、商品推销、广告宣传、堆放杂物或从事生产、维修、加工等非交通活动。
批准或同意等前提
-/
def check_36941edfa4e5_19 : Clause := .ban "未经城市管理综合执法部门许可" "任何单位和个人" "擅自占用城市道路摆摊设点、店外经营、商品推销、广告宣传、堆放杂物或从事生产、维修、加工等非交通活动"
theorem rule_36941edfa4e5_19 (f : Key → Fact) :
    evaluate check_36941edfa4e5_19 f = .opposed ↔ Opposed check_36941edfa4e5_19 f :=
  opposed_iff _ _
example : probes check_36941edfa4e5_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决法规草案前，应当将该法规草案修改稿报送省人民代表大会常务委员会法制工作机构征求意见。
阶段义务
-/
def check_0c81645cd16c_40 : Clause := .duty "市人民代表大会及其常务委员会在拟举行会议审议表决法规草案前" "" "将该法规草案修改稿报送省人民代表大会常务委员会法制工作机构征求意见"
theorem rule_0c81645cd16c_40 (f : Key → Fact) :
    evaluate check_0c81645cd16c_40 f = .opposed ↔ Opposed check_0c81645cd16c_40 f :=
  opposed_iff _ _
example : probes check_0c81645cd16c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
