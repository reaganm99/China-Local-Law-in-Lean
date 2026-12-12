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

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十一条（节选）　镇、民族乡人民政府应当组织编制本行政区域内村庄规划，并报上一级人民政府审批。
并列义务
-/
def check_3b9c2e28eaf3_11 : Clause := .both "镇、民族乡人民政府" "组织编制本行政区域内村庄规划" "报上一级人民政府审批"
theorem rule_3b9c2e28eaf3_11 (f : Key → Fact) :
    evaluate check_3b9c2e28eaf3_11 f = .opposed ↔ Opposed check_3b9c2e28eaf3_11 f :=
  opposed_iff _ _
example : probes check_3b9c2e28eaf3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十九条（节选）　农村村民住房建设未取得建设工程规划许可证或者乡村建设规划许可证和农村宅基地批准书的，不得施工建设。
条件禁止
-/
def check_3b9c2e28eaf3_19 : Clause := .ban "农村村民住房建设未取得建设工程规划许可证或者乡村建设规划许可证和农村宅基地批准书的" "" "施工建设"
theorem rule_3b9c2e28eaf3_19 (f : Key → Fact) :
    evaluate check_3b9c2e28eaf3_19 f = .opposed ↔ Opposed check_3b9c2e28eaf3_19 f :=
  opposed_iff _ _
example : probes check_3b9c2e28eaf3_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十二条（节选）　确需变更的，应当依法向镇、民族乡人民政府申请办理变更手续。
条件义务
-/
def check_3b9c2e28eaf3_22 : Clause := .duty "确需变更的" "" "依法向镇、民族乡人民政府申请办理变更手续"
theorem rule_3b9c2e28eaf3_22 (f : Key → Fact) :
    evaluate check_3b9c2e28eaf3_22 f = .opposed ↔ Opposed check_3b9c2e28eaf3_22 f :=
  opposed_iff _ _
example : probes check_3b9c2e28eaf3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或向提案人说明。
条件义务
-/
def check_a8ca1805338b_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或向提案人说明"
theorem rule_a8ca1805338b_30 (f : Key → Fact) :
    evaluate check_a8ca1805338b_30 f = .opposed ↔ Opposed check_a8ca1805338b_30 f :=
  opposed_iff _ _
example : probes check_a8ca1805338b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十七条（节选）　地方性法规规定明确要求有关国家机关对专门事项作出配套具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_a8ca1805338b_67 : Clause := .duty "地方性法规规定明确要求有关国家机关对专门事项作出配套具体规定的" "有关国家机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_a8ca1805338b_67 (f : Key → Fact) :
    evaluate check_a8ca1805338b_67 f = .opposed ↔ Opposed check_a8ca1805338b_67 f :=
  opposed_iff _ _
example : probes check_a8ca1805338b_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十九条（节选）　地方性法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_a8ca1805338b_69 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_a8ca1805338b_69 (f : Key → Fact) :
    evaluate check_a8ca1805338b_69 f = .opposed ↔ Opposed check_a8ca1805338b_69 f :=
  opposed_iff _ _
example : probes check_a8ca1805338b_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当组织相关职能部门根据国土空间规划编制建筑垃圾消纳专项规划，并根据专项规划建设建筑垃圾消纳场。
并列义务
-/
def check_48c968b262ab_18 : Clause := .both "市、县（市、区）人民政府" "组织相关职能部门根据国土空间规划编制建筑垃圾消纳专项规划" "根据专项规划建设建筑垃圾消纳场"
theorem rule_48c968b262ab_18 (f : Key → Fact) :
    evaluate check_48c968b262ab_18 f = .opposed ↔ Opposed check_48c968b262ab_18 f :=
  opposed_iff _ _
example : probes check_48c968b262ab_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十二条（节选）　市、县（市、区）燃气主管部门应当会同同级有关部门依照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
并列义务
-/
def check_696130ab9e2d_12 : Clause := .both "市、县（市、区）燃气主管部门" "会同同级有关部门依照国家有关标准和规定划定燃气设施保护范围" "向社会公布"
theorem rule_696130ab9e2d_12 (f : Key → Fact) :
    evaluate check_696130ab9e2d_12 f = .opposed ↔ Opposed check_696130ab9e2d_12 f :=
  opposed_iff _ _
example : probes check_696130ab9e2d_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十四条（节选）　列入红色资源保护名录的，县（市、区）文化行政主管部门应当及时告知其所有人、使用人和利害关系人。
条件义务
-/
def check_6ed8869a1378_14 : Clause := .duty "列入红色资源保护名录的" "县（市、区）文化行政主管部门" "及时告知其所有人、使用人和利害关系人"
theorem rule_6ed8869a1378_14 (f : Key → Fact) :
    evaluate check_6ed8869a1378_14 f = .opposed ↔ Opposed check_6ed8869a1378_14 f :=
  opposed_iff _ _
example : probes check_6ed8869a1378_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十九条（节选）　因特殊情况需要在原址重建的，应当按照国家有关规定办理。
条件义务
-/
def check_6ed8869a1378_19 : Clause := .duty "因特殊情况需要在原址重建的" "" "按照国家有关规定办理"
theorem rule_6ed8869a1378_19 (f : Key → Fact) :
    evaluate check_6ed8869a1378_19 f = .opposed ↔ Opposed check_6ed8869a1378_19 f :=
  opposed_iff _ _
example : probes check_6ed8869a1378_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十一条（节选）　列入保护名录的红色资源存在坍塌、损毁、灭失等重大安全隐患的，市、县（市、区）人民政府应当及时组织开展抢救性保护和修缮、修复。
条件义务
-/
def check_6ed8869a1378_21 : Clause := .duty "列入保护名录的红色资源存在坍塌、损毁、灭失等重大安全隐患的" "市、县（市、区）人民政府" "及时组织开展抢救性保护和修缮、修复"
theorem rule_6ed8869a1378_21 (f : Key → Fact) :
    evaluate check_6ed8869a1378_21 f = .opposed ↔ Opposed check_6ed8869a1378_21 f :=
  opposed_iff _ _
example : probes check_6ed8869a1378_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
