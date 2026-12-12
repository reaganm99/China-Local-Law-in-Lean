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

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十一条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_b74a5cc24ea3_31 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_b74a5cc24ea3_31 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_31 f = .opposed ↔ Opposed check_b74a5cc24ea3_31 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第五十四条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_b74a5cc24ea3_54 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_b74a5cc24ea3_54 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_54 f = .opposed ↔ Opposed check_b74a5cc24ea3_54 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告市人民代表大会法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_b74a5cc24ea3_64 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告市人民代表大会法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_b74a5cc24ea3_64 (f : Key → Fact) :
    evaluate check_b74a5cc24ea3_64 f = .opposed ↔ Opposed check_b74a5cc24ea3_64 f :=
  opposed_iff _ _
example : probes check_b74a5cc24ea3_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二十七条（节选）　户外广告和招牌设施在建设、整修、更新或者拆除期间，应当采取安全保障措施并在现场明显位置设置警示标志。
阶段义务
-/
def check_17caea9dfeb5_27 : Clause := .duty "户外广告和招牌设施在建设、整修、更新或者拆除期间" "" "采取安全保障措施并在现场明显位置设置警示标志"
theorem rule_17caea9dfeb5_27 (f : Key → Fact) :
    evaluate check_17caea9dfeb5_27 f = .opposed ↔ Opposed check_17caea9dfeb5_27 f :=
  opposed_iff _ _
example : probes check_17caea9dfeb5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十四条（节选）　在设计用于餐饮服务业经营的建筑物时，应当设计和配建预留餐饮服务业专用烟道和废气等污染防治设施的安装位置。
阶段义务
-/
def check_0af3265117b0_44 : Clause := .duty "在设计用于餐饮服务业经营的建筑物时" "" "设计和配建预留餐饮服务业专用烟道和废气等污染防治设施的安装位置"
theorem rule_0af3265117b0_44 (f : Key → Fact) :
    evaluate check_0af3265117b0_44 f = .opposed ↔ Opposed check_0af3265117b0_44 f :=
  opposed_iff _ _
example : probes check_0af3265117b0_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
