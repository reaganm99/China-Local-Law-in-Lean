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

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十条（节选）　市人民政府应当为不可移动的东坡文化遗址遗迹设置保护标志，并保存完好。
并列义务
-/
def check_8065ca860bdc_10 : Clause := .both "市人民政府" "为不可移动的东坡文化遗址遗迹设置保护标志" "保存完好"
theorem rule_8065ca860bdc_10 (f : Key → Fact) :
    evaluate check_8065ca860bdc_10 f = .opposed ↔ Opposed check_8065ca860bdc_10 f :=
  opposed_iff _ _
example : probes check_8065ca860bdc_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十九条（节选）　不列入会议议程的，应当向提案人作说明。
条件义务
-/
def check_739ad2d3b121_19 : Clause := .duty "不列入会议议程的" "" "向提案人作说明"
theorem rule_739ad2d3b121_19 (f : Key → Fact) :
    evaluate check_739ad2d3b121_19 f = .opposed ↔ Opposed check_739ad2d3b121_19 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十二条（节选）　不列入市人大常委会会议议程的，应当向市人大常委会会议报告或者向提案人说明。
条件义务
-/
def check_739ad2d3b121_32 : Clause := .duty "不列入市人大常委会会议议程的" "" "向市人大常委会会议报告或者向提案人说明"
theorem rule_739ad2d3b121_32 (f : Key → Fact) :
    evaluate check_739ad2d3b121_32 f = .opposed ↔ Opposed check_739ad2d3b121_32 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十条（节选）　对有关专门委员会或者常委会有关工作机构的重要审议、审查意见没有采纳的，应当向有关专门委员会或者常委会有关工作机构反馈。
条件义务
-/
def check_739ad2d3b121_40 : Clause := .duty "对有关专门委员会或者常委会有关工作机构的重要审议、审查意见没有采纳的" "" "向有关专门委员会或者常委会有关工作机构反馈"
theorem rule_739ad2d3b121_40 (f : Key → Fact) :
    evaluate check_739ad2d3b121_40 f = .opposed ↔ Opposed check_739ad2d3b121_40 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十九条（节选）　地方性法规实施满两年的，主管法规实施的部门或者单位应当向市人大常委会书面报告法规的实施情况。
条件义务
-/
def check_739ad2d3b121_59 : Clause := .duty "地方性法规实施满两年的" "主管法规实施的部门或者单位" "向市人大常委会书面报告法规的实施情况"
theorem rule_739ad2d3b121_59 (f : Key → Fact) :
    evaluate check_739ad2d3b121_59 f = .opposed ↔ Opposed check_739ad2d3b121_59 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第六十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人大常委会说明情况。
条件义务
-/
def check_739ad2d3b121_62 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人大常委会说明情况"
theorem rule_739ad2d3b121_62 (f : Key → Fact) :
    evaluate check_739ad2d3b121_62 f = .opposed ↔ Opposed check_739ad2d3b121_62 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第六十四条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者市人大常委会制定地方性法规。
条件义务
-/
def check_739ad2d3b121_64 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者市人大常委会制定地方性法规"
theorem rule_739ad2d3b121_64 (f : Key → Fact) :
    evaluate check_739ad2d3b121_64 f = .opposed ↔ Opposed check_739ad2d3b121_64 f :=
  opposed_iff _ _
example : probes check_739ad2d3b121_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十五条（节选）　市人民政府引入社会资本参与历史遗留矿山生态修复的，应当通过公开竞争方式确定历史遗留矿山生态修复项目承担单位。
条件义务
-/
def check_8287cffa24ff_15 : Clause := .duty "市人民政府引入社会资本参与历史遗留矿山生态修复的" "" "通过公开竞争方式确定历史遗留矿山生态修复项目承担单位"
theorem rule_8287cffa24ff_15 (f : Key → Fact) :
    evaluate check_8287cffa24ff_15 f = .opposed ↔ Opposed check_8287cffa24ff_15 f :=
  opposed_iff _ _
example : probes check_8287cffa24ff_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十七条（节选）　自然资源主管部门应当会同生态环境、水行政、应急管理、农业农村等相关主管部门和镇人民政府、办事处进行验收，并将验收结果向社会公开。
并列义务
-/
def check_8287cffa24ff_17 : Clause := .both "自然资源主管部门" "会同生态环境、水行政、应急管理、农业农村等相关主管部门和镇人民政府、办事处进行验收" "将验收结果向社会公开"
theorem rule_8287cffa24ff_17 (f : Key → Fact) :
    evaluate check_8287cffa24ff_17 f = .opposed ↔ Opposed check_8287cffa24ff_17 f :=
  opposed_iff _ _
example : probes check_8287cffa24ff_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十四条（节选）　检察机关依法提起公益诉讼的，市人民政府及有关单位应当依法予以支持配合。
条件义务
-/
def check_8287cffa24ff_24 : Clause := .duty "检察机关依法提起公益诉讼的" "市人民政府及有关单位" "依法予以支持配合"
theorem rule_8287cffa24ff_24 (f : Key → Fact) :
    evaluate check_8287cffa24ff_24 f = .opposed ↔ Opposed check_8287cffa24ff_24 f :=
  opposed_iff _ _
example : probes check_8287cffa24ff_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
