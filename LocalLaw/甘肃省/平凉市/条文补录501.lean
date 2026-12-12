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

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三十条（节选）　市人民代表大会专门委员会或者市人民代表大会常委会工作机构之间对法规草案中的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_3b295c1678ae_30 : Clause := .duty "市人民代表大会专门委员会或者市人民代表大会常委会工作机构之间对法规草案中的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_3b295c1678ae_30 (f : Key → Fact) :
    evaluate check_3b295c1678ae_30 f = .opposed ↔ Opposed check_3b295c1678ae_30 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会制定或者修改的地方性法规实施两年后，主要负责执行的部门应当将法规实施情况书面报告有关的专门委员会、常务委员会工作机构。
阶段义务
-/
def check_3b295c1678ae_57 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的地方性法规实施两年后" "主要负责执行的部门" "将法规实施情况书面报告有关的专门委员会、常务委员会工作机构"
theorem rule_3b295c1678ae_57 (f : Key → Fact) :
    evaluate check_3b295c1678ae_57 f = .opposed ↔ Opposed check_3b295c1678ae_57 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第九条（节选）　编制城市总体规划、控制性详细规划以及道路和绿地、水系、排水防涝等专项规划时，应当包含海绵城市建设有关要求和内容。
阶段义务
-/
def check_472b7fc01d59_9 : Clause := .duty "编制城市总体规划、控制性详细规划以及道路和绿地、水系、排水防涝等专项规划时" "" "包含海绵城市建设有关要求和内容"
theorem rule_472b7fc01d59_9 (f : Key → Fact) :
    evaluate check_472b7fc01d59_9 f = .opposed ↔ Opposed check_472b7fc01d59_9 f :=
  opposed_iff _ _
example : probes check_472b7fc01d59_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第十四条（节选）　管理部门接到举报后，应当及时查处。
阶段义务
-/
def check_aa4beb8c4c6f_14 : Clause := .duty "管理部门接到举报后" "" "及时查处"
theorem rule_aa4beb8c4c6f_14 (f : Key → Fact) :
    evaluate check_aa4beb8c4c6f_14 f = .opposed ↔ Opposed check_aa4beb8c4c6f_14 f :=
  opposed_iff _ _
example : probes check_aa4beb8c4c6f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
