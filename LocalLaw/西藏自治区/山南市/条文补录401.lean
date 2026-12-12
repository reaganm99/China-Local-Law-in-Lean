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

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十六条（节选）　新建、改建、扩建工程项目影响古树名木生长的，应当采取避让和保护措施。
条件义务
-/
def check_97f37fe3d4c7_26 : Clause := .duty "新建、改建、扩建工程项目影响古树名木生长的" "" "采取避让和保护措施"
theorem rule_97f37fe3d4c7_26 (f : Key → Fact) :
    evaluate check_97f37fe3d4c7_26 f = .opposed ↔ Opposed check_97f37fe3d4c7_26 f :=
  opposed_iff _ _
example : probes check_97f37fe3d4c7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十七条（节选）　需要临时占用林草地的，应当经县级以上人民政府林业和草原主管部门批准。
条件义务
-/
def check_97f37fe3d4c7_37 : Clause := .duty "需要临时占用林草地的" "" "经县级以上人民政府林业和草原主管部门批准"
theorem rule_97f37fe3d4c7_37 (f : Key → Fact) :
    evaluate check_97f37fe3d4c7_37 f = .opposed ↔ Opposed check_97f37fe3d4c7_37 f :=
  opposed_iff _ _
example : probes check_97f37fe3d4c7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十一条（节选）　设计方案确需改变的，应当经原批准机关审批。
条件义务
-/
def check_45e070625b82_21 : Clause := .duty "设计方案确需改变的" "" "经原批准机关审批"
theorem rule_45e070625b82_21 (f : Key → Fact) :
    evaluate check_45e070625b82_21 f = .opposed ↔ Opposed check_45e070625b82_21 f :=
  opposed_iff _ _
example : probes check_45e070625b82_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十条（节选）　砂石料矿产资源开采需要临时占用或者征收土地的，应当依法办理建设用地审批手续。
条件义务
-/
def check_ad216f7c397d_30 : Clause := .duty "砂石料矿产资源开采需要临时占用或者征收土地的" "" "依法办理建设用地审批手续"
theorem rule_ad216f7c397d_30 (f : Key → Fact) :
    evaluate check_ad216f7c397d_30 f = .opposed ↔ Opposed check_ad216f7c397d_30 f :=
  opposed_iff _ _
example : probes check_ad216f7c397d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当由主任会议向常务委员会会议报告并向提案人作说明。
条件义务
-/
def check_c9885e79679d_28 : Clause := .duty "不列入常务委员会会议议程的" "" "由主任会议向常务委员会会议报告并向提案人作说明"
theorem rule_c9885e79679d_28 (f : Key → Fact) :
    evaluate check_c9885e79679d_28 f = .opposed ↔ Opposed check_c9885e79679d_28 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十五条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_c9885e79679d_35 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_c9885e79679d_35 (f : Key → Fact) :
    evaluate check_c9885e79679d_35 f = .opposed ↔ Opposed check_c9885e79679d_35 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十三条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_c9885e79679d_53 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_c9885e79679d_53 (f : Key → Fact) :
    evaluate check_c9885e79679d_53 f = .opposed ↔ Opposed check_c9885e79679d_53 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十五条（节选）　有关国家机关未能在期限内作出配套具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_c9885e79679d_65 : Clause := .duty "有关国家机关未能在期限内作出配套具体规定的" "" "向常务委员会说明情况"
theorem rule_c9885e79679d_65 (f : Key → Fact) :
    evaluate check_c9885e79679d_65 f = .opposed ↔ Opposed check_c9885e79679d_65 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十七条（节选）　制定和修改后的地方性法规实施满两年的，法规实施机关应当向常务委员会书面报告法规实施情况。
条件义务
-/
def check_c9885e79679d_67 : Clause := .duty "制定和修改后的地方性法规实施满两年的" "法规实施机关" "向常务委员会书面报告法规实施情况"
theorem rule_c9885e79679d_67 (f : Key → Fact) :
    evaluate check_c9885e79679d_67 f = .opposed ↔ Opposed check_c9885e79679d_67 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
