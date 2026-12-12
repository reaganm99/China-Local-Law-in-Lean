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

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十二条（节选）　经营性用地在招标、拍卖、挂牌出让前，市、县（市、区）人民政府及其有关部门不得向市场主体收取法律、法规规定以外与土地出让相关的费用。
阶段禁止
-/
def check_fb1d9cc573bc_12 : Clause := .ban "经营性用地在招标、拍卖、挂牌出让前" "市、县（市、区）人民政府及其有关部门" "向市场主体收取法律、法规规定以外与土地出让相关的费用"
theorem rule_fb1d9cc573bc_12 (f : Key → Fact) :
    evaluate check_fb1d9cc573bc_12 f = .opposed ↔ Opposed check_fb1d9cc573bc_12 f :=
  opposed_iff _ _
example : probes check_fb1d9cc573bc_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十条（节选）　城市供水工程竣工验收合格后，建设单位应当在三个月内将工程档案资料移交城市供水行政主管部门。
阶段义务
-/
def check_ec39fe8976c3_10 : Clause := .duty "城市供水工程竣工验收合格后" "建设单位" "在三个月内将工程档案资料移交城市供水行政主管部门"
theorem rule_ec39fe8976c3_10 (f : Key → Fact) :
    evaluate check_ec39fe8976c3_10 f = .opposed ↔ Opposed check_ec39fe8976c3_10 f :=
  opposed_iff _ _
example : probes check_ec39fe8976c3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十六条（节选）　建设项目开工前，建设单位应当向城市公共供水企业查明施工区域地下供水管网情况。
阶段义务
-/
def check_ec39fe8976c3_16 : Clause := .duty "建设项目开工前" "建设单位" "向城市公共供水企业查明施工区域地下供水管网情况"
theorem rule_ec39fe8976c3_16 (f : Key → Fact) :
    evaluate check_ec39fe8976c3_16 f = .opposed ↔ Opposed check_ec39fe8976c3_16 f :=
  opposed_iff _ _
example : probes check_ec39fe8976c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二十九条（节选）　工程竣工时，应当恢复或者新建城市照明设施。
阶段义务
-/
def check_a6c9aa1e22f1_29 : Clause := .duty "工程竣工时" "" "恢复或者新建城市照明设施"
theorem rule_a6c9aa1e22f1_29 (f : Key → Fact) :
    evaluate check_a6c9aa1e22f1_29 f = .opposed ↔ Opposed check_a6c9aa1e22f1_29 f :=
  opposed_iff _ _
example : probes check_a6c9aa1e22f1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十九条（节选）　新建、改建农村自来水管网时，应当按照规定配置消火栓。
阶段义务
-/
def check_a8c97fc4fc55_19 : Clause := .duty "新建、改建农村自来水管网时" "" "按照规定配置消火栓"
theorem rule_a8c97fc4fc55_19 (f : Key → Fact) :
    evaluate check_a8c97fc4fc55_19 f = .opposed ↔ Opposed check_a8c97fc4fc55_19 f :=
  opposed_iff _ _
example : probes check_a8c97fc4fc55_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十四条（节选）　市、县（市）人民政府及其有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游等相关专项规划时，应当体现淮海战役红色资源保护和传承的要求。
阶段义务
-/
def check_797cf8e6ff6f_14 : Clause := .duty "市、县（市）人民政府及其有关部门在组织编制国土空间总体规划、详细规划以及文物保护、文化旅游等相关专项规划时" "" "体现淮海战役红色资源保护和传承的要求"
theorem rule_797cf8e6ff6f_14 (f : Key → Fact) :
    evaluate check_797cf8e6ff6f_14 f = .opposed ↔ Opposed check_797cf8e6ff6f_14 f :=
  opposed_iff _ _
example : probes check_797cf8e6ff6f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
