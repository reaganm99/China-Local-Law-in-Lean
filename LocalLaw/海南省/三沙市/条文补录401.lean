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

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第二十一条（节选）　不列入议程的，应当向提案人作说明。
条件义务
-/
def check_31c058ae6067_21 : Clause := .duty "不列入议程的" "" "向提案人作说明"
theorem rule_31c058ae6067_21 (f : Key → Fact) :
    evaluate check_31c058ae6067_21 f = .opposed ↔ Opposed check_31c058ae6067_21 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十三条（节选）　不列入市人大常委会会议议程的，应当向市人大常委会会议报告或者向提案人说明。
条件义务
-/
def check_31c058ae6067_33 : Clause := .duty "不列入市人大常委会会议议程的" "" "向市人大常委会会议报告或者向提案人说明"
theorem rule_31c058ae6067_33 (f : Key → Fact) :
    evaluate check_31c058ae6067_33 f = .opposed ↔ Opposed check_31c058ae6067_33 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十一条（节选）　对市人民代表大会有关专门委员会或者市人大常委会有关工作机构的重要审议、审查意见没有采纳的，应当向市人民代表大会有关专门委员会或者市人大常委会有关工作机构反馈。
条件义务
-/
def check_31c058ae6067_41 : Clause := .duty "对市人民代表大会有关专门委员会或者市人大常委会有关工作机构的重要审议、审查意见没有采纳的" "" "向市人民代表大会有关专门委员会或者市人大常委会有关工作机构反馈"
theorem rule_31c058ae6067_41 (f : Key → Fact) :
    evaluate check_31c058ae6067_41 f = .opposed ↔ Opposed check_31c058ae6067_41 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十九条（节选）　修改地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_31c058ae6067_49 : Clause := .duty "修改地方性法规的" "" "提交修改前后的对照文本"
theorem rule_31c058ae6067_49 (f : Key → Fact) :
    evaluate check_31c058ae6067_49 f = .opposed ↔ Opposed check_31c058ae6067_49 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十一条（节选）　附修改意见批准的，应当依照修改意见进行修改后予以公布。
条件义务
-/
def check_31c058ae6067_51 : Clause := .duty "附修改意见批准的" "" "依照修改意见进行修改后予以公布"
theorem rule_31c058ae6067_51 (f : Key → Fact) :
    evaluate check_31c058ae6067_51 f = .opposed ↔ Opposed check_31c058ae6067_51 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十七条（节选）　地方性法规施行后上位法制定、修改或者废止的，实施地方性法规的市有关国家机关应当及时提出是否修改或者废止该地方性法规的意见和建议。
条件义务
-/
def check_31c058ae6067_57 : Clause := .duty "地方性法规施行后上位法制定、修改或者废止的" "实施地方性法规的市有关国家机关" "及时提出是否修改或者废止该地方性法规的意见和建议"
theorem rule_31c058ae6067_57 (f : Key → Fact) :
    evaluate check_31c058ae6067_57 f = .opposed ↔ Opposed check_31c058ae6067_57 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六十三条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者市人大常委会制定地方性法规。
条件义务
-/
def check_31c058ae6067_63 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者市人大常委会制定地方性法规"
theorem rule_31c058ae6067_63 (f : Key → Fact) :
    evaluate check_31c058ae6067_63 f = .opposed ↔ Opposed check_31c058ae6067_63 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人大常委会说明情况。
条件义务
-/
def check_31c058ae6067_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人大常委会说明情况"
theorem rule_31c058ae6067_64 (f : Key → Fact) :
    evaluate check_31c058ae6067_64 f = .opposed ↔ Opposed check_31c058ae6067_64 f :=
  opposed_iff _ _
example : probes check_31c058ae6067_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第二十条（节选）　市人民政府应当组织实施海水淡化水源保护区规范化建设，并在保护区的边界设立明确的地理界标和明显的警示标志。
并列义务
-/
def check_625b6affa2c4_20 : Clause := .both "市人民政府" "组织实施海水淡化水源保护区规范化建设" "在保护区的边界设立明确的地理界标和明显的警示标志"
theorem rule_625b6affa2c4_20 (f : Key → Fact) :
    evaluate check_625b6affa2c4_20 f = .opposed ↔ Opposed check_625b6affa2c4_20 f :=
  opposed_iff _ _
example : probes check_625b6affa2c4_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第十八条（节选）　运输、携带、寄递海龟及其制品的，应当依法持有或者附有本规定第十六条、第十七条规定的许可证、有关批准文件的副本、专用标识等。
条件义务
-/
def check_3158c292a873_18 : Clause := .duty "运输、携带、寄递海龟及其制品的" "" "依法持有或者附有本规定第十六条、第十七条规定的许可证、有关批准文件的副本、专用标识等"
theorem rule_3158c292a873_18 (f : Key → Fact) :
    evaluate check_3158c292a873_18 f = .opposed ↔ Opposed check_3158c292a873_18 f :=
  opposed_iff _ _
example : probes check_3158c292a873_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十七条（节选）　有害垃圾属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_1ce80707bce2_17 : Clause := .duty "有害垃圾属于危险废物的" "" "按照危险废物管理"
theorem rule_1ce80707bce2_17 (f : Key → Fact) :
    evaluate check_1ce80707bce2_17 f = .opposed ↔ Opposed check_1ce80707bce2_17 f :=
  opposed_iff _ _
example : probes check_1ce80707bce2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
