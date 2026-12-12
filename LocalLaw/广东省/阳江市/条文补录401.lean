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

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十三条（节选）　承诺人未履行承诺的，相关部门应当依法追究其责任。
条件义务
-/
def check_04431e27f7f3_23 : Clause := .duty "承诺人未履行承诺的" "相关部门" "依法追究其责任"
theorem rule_04431e27f7f3_23 (f : Key → Fact) :
    evaluate check_04431e27f7f3_23 f = .opposed ↔ Opposed check_04431e27f7f3_23 f :=
  opposed_iff _ _
example : probes check_04431e27f7f3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第三十四条（节选）　有关主管部门应当在规定的办理期限内进行调查处理，并及时将处理结果反馈投诉举报人。
并列义务
-/
def check_04431e27f7f3_34 : Clause := .both "有关主管部门" "在规定的办理期限内进行调查处理" "及时将处理结果反馈投诉举报人"
theorem rule_04431e27f7f3_34 (f : Key → Fact) :
    evaluate check_04431e27f7f3_34 f = .opposed ↔ Opposed check_04431e27f7f3_34 f :=
  opposed_iff _ _
example : probes check_04431e27f7f3_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十八条（节选）　利用公园绿地建设全民健身设施的，不得影响公园绿地基本功能和绿化景观。
条件禁止
-/
def check_556298360920_18 : Clause := .ban "利用公园绿地建设全民健身设施的" "" "影响公园绿地基本功能和绿化景观"
theorem rule_556298360920_18 (f : Key → Fact) :
    evaluate check_556298360920_18 f = .opposed ↔ Opposed check_556298360920_18 f :=
  opposed_iff _ _
example : probes check_556298360920_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二十一条（节选）　确需迁移或者砍伐公园绿地内树木的，实施单位或者个人应当依法进行。
条件义务
-/
def check_556298360920_21 : Clause := .duty "确需迁移或者砍伐公园绿地内树木的" "实施单位或者个人" "依法进行"
theorem rule_556298360920_21 (f : Key → Fact) :
    evaluate check_556298360920_21 f = .opposed ↔ Opposed check_556298360920_21 f :=
  opposed_iff _ _
example : probes check_556298360920_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二十四条（节选）　利用公园绿地场地或者设施举办群众性体育活动、文艺活动、民俗传统活动及其他可能影响游览安全的群众性活动的，应当符合群众性活动安全管理相关规定。
条件义务
-/
def check_556298360920_24 : Clause := .duty "利用公园绿地场地或者设施举办群众性体育活动、文艺活动、民俗传统活动及其他可能影响游览安全的群众性活动的" "" "符合群众性活动安全管理相关规定"
theorem rule_556298360920_24 (f : Key → Fact) :
    evaluate check_556298360920_24 f = .opposed ↔ Opposed check_556298360920_24 f :=
  opposed_iff _ _
example : probes check_556298360920_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第二十条（节选）　跨县（市、区）域处置农村生活垃圾的，输出地县级人民政府应当根据跨县（市、区）域处置的农村生活垃圾量向输入地县级人民政府支付生活垃圾处置生态补偿费用。
条件义务
-/
def check_aa080c3b1eb4_20 : Clause := .duty "跨县（市、区）域处置农村生活垃圾的" "输出地县级人民政府" "根据跨县（市、区）域处置的农村生活垃圾量向输入地县级人民政府支付生活垃圾处置生态补偿费用"
theorem rule_aa080c3b1eb4_20 (f : Key → Fact) :
    evaluate check_aa080c3b1eb4_20 f = .opposed ↔ Opposed check_aa080c3b1eb4_20 f :=
  opposed_iff _ _
example : probes check_aa080c3b1eb4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_39c4f781ddd1_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_39c4f781ddd1_35 (f : Key → Fact) :
    evaluate check_39c4f781ddd1_35 f = .opposed ↔ Opposed check_39c4f781ddd1_35 f :=
  opposed_iff _ _
example : probes check_39c4f781ddd1_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_39c4f781ddd1_44 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的" "" "向其反馈"
theorem rule_39c4f781ddd1_44 (f : Key → Fact) :
    evaluate check_39c4f781ddd1_44 f = .opposed ↔ Opposed check_39c4f781ddd1_44 f :=
  opposed_iff _ _
example : probes check_39c4f781ddd1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_39c4f781ddd1_61 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_39c4f781ddd1_61 (f : Key → Fact) :
    evaluate check_39c4f781ddd1_61 f = .opposed ↔ Opposed check_39c4f781ddd1_61 f :=
  opposed_iff _ _
example : probes check_39c4f781ddd1_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十八条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_39c4f781ddd1_68 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_39c4f781ddd1_68 (f : Key → Fact) :
    evaluate check_39c4f781ddd1_68 f = .opposed ↔ Opposed check_39c4f781ddd1_68 f :=
  opposed_iff _ _
example : probes check_39c4f781ddd1_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十九条（节选）　已有的城市生活垃圾分类投放、收集、转运设施不符合规定标准的，应当进行改造。
条件义务
-/
def check_adb7afb56c52_19 : Clause := .duty "已有的城市生活垃圾分类投放、收集、转运设施不符合规定标准的" "" "进行改造"
theorem rule_adb7afb56c52_19 (f : Key → Fact) :
    evaluate check_adb7afb56c52_19 f = .opposed ↔ Opposed check_adb7afb56c52_19 f :=
  opposed_iff _ _
example : probes check_adb7afb56c52_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十一条（节选）　畜禽养殖场养殖废弃物经处理后向环境排放的，应当符合广东省畜禽养殖业污染物排放标准、本市的重点污染物排放总量控制指标和排放区域要求。
条件义务
-/
def check_7819ce498627_21 : Clause := .duty "畜禽养殖场养殖废弃物经处理后向环境排放的" "" "符合广东省畜禽养殖业污染物排放标准、本市的重点污染物排放总量控制指标和排放区域要求"
theorem rule_7819ce498627_21 (f : Key → Fact) :
    evaluate check_7819ce498627_21 f = .opposed ↔ Opposed check_7819ce498627_21 f :=
  opposed_iff _ _
example : probes check_7819ce498627_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第七条（节选）　确需变更的，应当按照规定履行变更手续。
条件义务
-/
def check_e518e128b07e_7 : Clause := .duty "确需变更的" "" "按照规定履行变更手续"
theorem rule_e518e128b07e_7 (f : Key → Fact) :
    evaluate check_e518e128b07e_7 f = .opposed ↔ Opposed check_e518e128b07e_7 f :=
  opposed_iff _ _
example : probes check_e518e128b07e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
