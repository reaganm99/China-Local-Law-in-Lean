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

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6a4070e826e5_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_6a4070e826e5_27 (f : Key → Fact) :
    evaluate check_6a4070e826e5_27 f = .opposed ↔ Opposed check_6a4070e826e5_27 f :=
  opposed_iff _ _
example : probes check_6a4070e826e5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十五条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_6a4070e826e5_35 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_6a4070e826e5_35 (f : Key → Fact) :
    evaluate check_6a4070e826e5_35 f = .opposed ↔ Opposed check_6a4070e826e5_35 f :=
  opposed_iff _ _
example : probes check_6a4070e826e5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十八条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_6a4070e826e5_68 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_6a4070e826e5_68 (f : Key → Fact) :
    evaluate check_6a4070e826e5_68 f = .opposed ↔ Opposed check_6a4070e826e5_68 f :=
  opposed_iff _ _
example : probes check_6a4070e826e5_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十七条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_4644d65bf309_57 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_4644d65bf309_57 (f : Key → Fact) :
    evaluate check_4644d65bf309_57 f = .opposed ↔ Opposed check_4644d65bf309_57 f :=
  opposed_iff _ _
example : probes check_4644d65bf309_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二十七条（节选）　新建供水、供电、供气、供热、通信、有线电视、排水等管线可能影响城市既有绿化的，建设单位应当在设计、施工前会同城市绿化养护管理单位确定避让保护措施。
条件义务
-/
def check_cbc12a4c2d66_27 : Clause := .duty "新建供水、供电、供气、供热、通信、有线电视、排水等管线可能影响城市既有绿化的" "建设单位" "在设计、施工前会同城市绿化养护管理单位确定避让保护措施"
theorem rule_cbc12a4c2d66_27 (f : Key → Fact) :
    evaluate check_cbc12a4c2d66_27 f = .opposed ↔ Opposed check_cbc12a4c2d66_27 f :=
  opposed_iff _ _
example : probes check_cbc12a4c2d66_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十一条（节选）　市、县（市）区人民政府应当将废弃食用菌菌包污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，并采取有效措施促进废弃食用菌菌包综合利用。
并列义务
-/
def check_afcd06292221_11 : Clause := .both "市、县（市）区人民政府" "将废弃食用菌菌包污染防治工作纳入国民经济和社会发展规划、生态环境保护规划" "采取有效措施促进废弃食用菌菌包综合利用"
theorem rule_afcd06292221_11 (f : Key → Fact) :
    evaluate check_afcd06292221_11 f = .opposed ↔ Opposed check_afcd06292221_11 f :=
  opposed_iff _ _
example : probes check_afcd06292221_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第五条（节选）　市、县（市）人民政府应当组织编制红色文化遗存保护利用专项规划并监督实施，并在编制国土空间规划时充分考虑红色文化遗存保护利用需要。
并列义务
-/
def check_a2f0d393d55a_5 : Clause := .both "市、县（市）人民政府" "组织编制红色文化遗存保护利用专项规划并监督实施" "在编制国土空间规划时充分考虑红色文化遗存保护利用需要"
theorem rule_a2f0d393d55a_5 (f : Key → Fact) :
    evaluate check_a2f0d393d55a_5 f = .opposed ↔ Opposed check_a2f0d393d55a_5 f :=
  opposed_iff _ _
example : probes check_a2f0d393d55a_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十条（节选）　因特殊情况不能避开的，应当对不可移动红色文化遗存实施原址保护。
条件义务
-/
def check_a2f0d393d55a_20 : Clause := .duty "因特殊情况不能避开的" "" "对不可移动红色文化遗存实施原址保护"
theorem rule_a2f0d393d55a_20 (f : Key → Fact) :
    evaluate check_a2f0d393d55a_20 f = .opposed ↔ Opposed check_a2f0d393d55a_20 f :=
  opposed_iff _ _
example : probes check_a2f0d393d55a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十六条（节选）　宁安市人民政府应当组织有关乡镇人民政府加强沿湖镇、村的污水处理设施建设，并保障其正常运行。
并列义务
-/
def check_7621443fc67e_16 : Clause := .both "宁安市人民政府" "组织有关乡镇人民政府加强沿湖镇、村的污水处理设施建设" "保障其正常运行"
theorem rule_7621443fc67e_16 (f : Key → Fact) :
    evaluate check_7621443fc67e_16 f = .opposed ↔ Opposed check_7621443fc67e_16 f :=
  opposed_iff _ _
example : probes check_7621443fc67e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十条（节选）　宁安市人民政府在镜泊湖集水区域内确定畜禽散养密集区的，应当与有关乡镇人民政府依法组织对畜禽粪便、污水进行分户收集、集中处理利用。
条件义务
-/
def check_7621443fc67e_20 : Clause := .duty "宁安市人民政府在镜泊湖集水区域内确定畜禽散养密集区的" "" "与有关乡镇人民政府依法组织对畜禽粪便、污水进行分户收集、集中处理利用"
theorem rule_7621443fc67e_20 (f : Key → Fact) :
    evaluate check_7621443fc67e_20 f = .opposed ↔ Opposed check_7621443fc67e_20 f :=
  opposed_iff _ _
example : probes check_7621443fc67e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
