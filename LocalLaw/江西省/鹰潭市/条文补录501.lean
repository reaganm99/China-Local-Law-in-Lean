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

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二十条（节选）　野生动物保护主管部门、保护区管理机构、当地人民政府接到报告后，应当及时采取必要的救助和处置措施。
阶段义务
-/
def check_af16bb8c4a13_20 : Clause := .duty "野生动物保护主管部门、保护区管理机构、当地人民政府接到报告后" "" "及时采取必要的救助和处置措施"
theorem rule_af16bb8c4a13_20 (f : Key → Fact) :
    evaluate check_af16bb8c4a13_20 f = .opposed ↔ Opposed check_af16bb8c4a13_20 f :=
  opposed_iff _ _
example : probes check_af16bb8c4a13_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第五条（节选）　市人民政府文物主管部门接到报告后，应当立即采取相应的保护措施。
阶段义务
-/
def check_af2cd6381c2d_5 : Clause := .duty "市人民政府文物主管部门接到报告后" "" "立即采取相应的保护措施"
theorem rule_af2cd6381c2d_5 (f : Key → Fact) :
    evaluate check_af2cd6381c2d_5 f = .opposed ↔ Opposed check_af2cd6381c2d_5 f :=
  opposed_iff _ _
example : probes check_af2cd6381c2d_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第七条（节选）　市有关部门编制防洪排涝、城市蓝线、水资源、河湖水系、公园绿地、湿地、市政和交通基础设施等专项规划时，应当与海绵城市专项规划相协同。
阶段义务
-/
def check_d0f5bd8db979_7 : Clause := .duty "市有关部门编制防洪排涝、城市蓝线、水资源、河湖水系、公园绿地、湿地、市政和交通基础设施等专项规划时" "" "与海绵城市专项规划相协同"
theorem rule_d0f5bd8db979_7 (f : Key → Fact) :
    evaluate check_d0f5bd8db979_7 f = .opposed ↔ Opposed check_d0f5bd8db979_7 f :=
  opposed_iff _ _
example : probes check_d0f5bd8db979_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十六条（节选）　有关的专门委员会或者常务委员会工作机构审议或者审查法规案时，应当召开全体会议。
阶段义务
-/
def check_ac889c8e4b5b_36 : Clause := .duty "有关的专门委员会或者常务委员会工作机构审议或者审查法规案时" "" "召开全体会议"
theorem rule_ac889c8e4b5b_36 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_36 f = .opposed ↔ Opposed check_ac889c8e4b5b_36 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十八条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ac889c8e4b5b_38 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ac889c8e4b5b_38 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_38 f = .opposed ↔ Opposed check_ac889c8e4b5b_38 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十一条（节选）　市人民代表大会及其常务委员会制定的法规公布后，应当及时在《鹰潭市人民代表大会常务委员会公报》《鹰潭日报》和鹰潭人大网等媒体上刊登。
阶段义务
-/
def check_ac889c8e4b5b_51 : Clause := .duty "市人民代表大会及其常务委员会制定的法规公布后" "" "及时在《鹰潭市人民代表大会常务委员会公报》《鹰潭日报》和鹰潭人大网等媒体上刊登"
theorem rule_ac889c8e4b5b_51 (f : Key → Fact) :
    evaluate check_ac889c8e4b5b_51 f = .opposed ↔ Opposed check_ac889c8e4b5b_51 f :=
  opposed_iff _ _
example : probes check_ac889c8e4b5b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
