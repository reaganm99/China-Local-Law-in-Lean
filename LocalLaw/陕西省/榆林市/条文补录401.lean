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

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ddab9aed31ca_22 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ddab9aed31ca_22 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_22 f = .opposed ↔ Opposed check_ddab9aed31ca_22 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十八条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_ddab9aed31ca_28 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_ddab9aed31ca_28 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_28 f = .opposed ↔ Opposed check_ddab9aed31ca_28 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第三十九条（节选）　报请批准的市地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_ddab9aed31ca_39 : Clause := .duty "报请批准的市地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_ddab9aed31ca_39 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_39 f = .opposed ↔ Opposed check_ddab9aed31ca_39 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十九条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ddab9aed31ca_59 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_ddab9aed31ca_59 (f : Key → Fact) :
    evaluate check_ddab9aed31ca_59 f = .opposed ↔ Opposed check_ddab9aed31ca_59 f :=
  opposed_iff _ _
example : probes check_ddab9aed31ca_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第九条（节选）　既有二次供水设施不符合相关技术、卫生和安全防范要求的，应当予以改造。
条件义务
-/
def check_294fc514050a_9 : Clause := .duty "既有二次供水设施不符合相关技术、卫生和安全防范要求的" "" "予以改造"
theorem rule_294fc514050a_9 (f : Key → Fact) :
    evaluate check_294fc514050a_9 f = .opposed ↔ Opposed check_294fc514050a_9 f :=
  opposed_iff _ _
example : probes check_294fc514050a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_294fc514050a_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_294fc514050a_13 (f : Key → Fact) :
    evaluate check_294fc514050a_13 f = .opposed ↔ Opposed check_294fc514050a_13 f :=
  opposed_iff _ _
example : probes check_294fc514050a_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十条（节选）　市、县（市、区）、乡（镇）人民政府应当统筹规划建设无定河流域农村生活污水和垃圾集中处理设施，并保障其正常运行。
并列义务
-/
def check_4454751c6179_40 : Clause := .both "市、县（市、区）、乡（镇）人民政府" "统筹规划建设无定河流域农村生活污水和垃圾集中处理设施" "保障其正常运行"
theorem rule_4454751c6179_40 (f : Key → Fact) :
    evaluate check_4454751c6179_40 f = .opposed ↔ Opposed check_4454751c6179_40 f :=
  opposed_iff _ _
example : probes check_4454751c6179_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十五条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_4454751c6179_45 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_4454751c6179_45 (f : Key → Fact) :
    evaluate check_4454751c6179_45 f = .opposed ↔ Opposed check_4454751c6179_45 f :=
  opposed_iff _ _
example : probes check_4454751c6179_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十三条（节选）　利用人防工程设置停车场的，应当符合人民防空相关法律、法规规定。
条件义务
-/
def check_1e93dbdc540a_13 : Clause := .duty "利用人防工程设置停车场的" "" "符合人民防空相关法律、法规规定"
theorem rule_1e93dbdc540a_13 (f : Key → Fact) :
    evaluate check_1e93dbdc540a_13 f = .opposed ↔ Opposed check_1e93dbdc540a_13 f :=
  opposed_iff _ _
example : probes check_1e93dbdc540a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十七条（节选）　因采取不正确的方法拖车造成机动车损坏的，应当依法承担补偿责任。
条件义务
-/
def check_1e93dbdc540a_37 : Clause := .duty "因采取不正确的方法拖车造成机动车损坏的" "" "依法承担补偿责任"
theorem rule_1e93dbdc540a_37 (f : Key → Fact) :
    evaluate check_1e93dbdc540a_37 f = .opposed ↔ Opposed check_1e93dbdc540a_37 f :=
  opposed_iff _ _
example : probes check_1e93dbdc540a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十一条（节选）　现有的生活垃圾分类收集设施不符合有关标准和规范的，应当按照规定逐步更新改造。
条件义务
-/
def check_470d261d03ac_11 : Clause := .duty "现有的生活垃圾分类收集设施不符合有关标准和规范的" "" "按照规定逐步更新改造"
theorem rule_470d261d03ac_11 (f : Key → Fact) :
    evaluate check_470d261d03ac_11 f = .opposed ↔ Opposed check_470d261d03ac_11 f :=
  opposed_iff _ _
example : probes check_470d261d03ac_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十八条（节选）　计划用水单位月实际用水量超过计划用水量10%的，水行政主管部门应当给予警示。
条件义务
-/
def check_749cf656eb43_18 : Clause := .duty "计划用水单位月实际用水量超过计划用水量10%的" "水行政主管部门" "给予警示"
theorem rule_749cf656eb43_18 (f : Key → Fact) :
    evaluate check_749cf656eb43_18 f = .opposed ↔ Opposed check_749cf656eb43_18 f :=
  opposed_iff _ _
example : probes check_749cf656eb43_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十一条（节选）　已建成的城镇居民住宅未分户安装用水计量设施的，应当限期安装。
条件义务
-/
def check_749cf656eb43_21 : Clause := .duty "已建成的城镇居民住宅未分户安装用水计量设施的" "" "限期安装"
theorem rule_749cf656eb43_21 (f : Key → Fact) :
    evaluate check_749cf656eb43_21 f = .opposed ↔ Opposed check_749cf656eb43_21 f :=
  opposed_iff _ _
example : probes check_749cf656eb43_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十条（节选）　已建成的农业灌溉设施不符合节水灌溉标准的，应当逐步进行更新改造。
条件义务
-/
def check_749cf656eb43_30 : Clause := .duty "已建成的农业灌溉设施不符合节水灌溉标准的" "" "逐步进行更新改造"
theorem rule_749cf656eb43_30 (f : Key → Fact) :
    evaluate check_749cf656eb43_30 f = .opposed ↔ Opposed check_749cf656eb43_30 f :=
  opposed_iff _ _
example : probes check_749cf656eb43_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第四十二条（节选）　对个人作出五千元以上、对单位作出三万元以上罚款等行政处罚的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_749cf656eb43_42 : Clause := .duty "对个人作出五千元以上、对单位作出三万元以上罚款等行政处罚的" "" "告知当事人有要求举行听证的权利"
theorem rule_749cf656eb43_42 (f : Key → Fact) :
    evaluate check_749cf656eb43_42 f = .opposed ↔ Opposed check_749cf656eb43_42 f :=
  opposed_iff _ _
example : probes check_749cf656eb43_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
