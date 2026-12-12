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

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第十二条（节选）　养犬登记信息变更的，养犬人、养犬单位应当在三十日内到公安机关进行变更。
条件义务
-/
def check_72b2bba249e7_12 : Clause := .duty "养犬登记信息变更的" "养犬人、养犬单位" "在三十日内到公安机关进行变更"
theorem rule_72b2bba249e7_12 (f : Key → Fact) :
    evaluate check_72b2bba249e7_12 f = .opposed ↔ Opposed check_72b2bba249e7_12 f :=
  opposed_iff _ _
example : probes check_72b2bba249e7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第十四条（节选）　重点管理区内饲养犬只的，养犬人、养犬单位应当缴纳年度限制养犬管理费。
条件义务
-/
def check_72b2bba249e7_14 : Clause := .duty "重点管理区内饲养犬只的" "养犬人、养犬单位" "缴纳年度限制养犬管理费"
theorem rule_72b2bba249e7_14 (f : Key → Fact) :
    evaluate check_72b2bba249e7_14 f = .opposed ↔ Opposed check_72b2bba249e7_14 f :=
  opposed_iff _ _
example : probes check_72b2bba249e7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第二十三条（节选）　从事犬只经营活动的，应当符合法律法规规定的动物防疫条件和环保要求。
条件义务
-/
def check_72b2bba249e7_23 : Clause := .duty "从事犬只经营活动的" "" "符合法律法规规定的动物防疫条件和环保要求"
theorem rule_72b2bba249e7_23 (f : Key → Fact) :
    evaluate check_72b2bba249e7_23 f = .opposed ↔ Opposed check_72b2bba249e7_23 f :=
  opposed_iff _ _
example : probes check_72b2bba249e7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_0f646405c291_12 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_0f646405c291_12 (f : Key → Fact) :
    evaluate check_0f646405c291_12 f = .opposed ↔ Opposed check_0f646405c291_12 f :=
  opposed_iff _ _
example : probes check_0f646405c291_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十五条（节选）　造成损失的，工程建设单位应当依法承担赔偿责任。
条件义务
-/
def check_0f646405c291_15 : Clause := .duty "造成损失的" "工程建设单位" "依法承担赔偿责任"
theorem rule_0f646405c291_15 (f : Key → Fact) :
    evaluate check_0f646405c291_15 f = .opposed ↔ Opposed check_0f646405c291_15 f :=
  opposed_iff _ _
example : probes check_0f646405c291_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第二十二条（节选）　农村供水由政府定价或者政府指导定价且供水价格低于合理成本的，政府应当给予适当补贴。
条件义务
-/
def check_0f646405c291_22 : Clause := .duty "农村供水由政府定价或者政府指导定价且供水价格低于合理成本的" "政府" "给予适当补贴"
theorem rule_0f646405c291_22 (f : Key → Fact) :
    evaluate check_0f646405c291_22 f = .opposed ↔ Opposed check_0f646405c291_22 f :=
  opposed_iff _ _
example : probes check_0f646405c291_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第二十四条（节选）　供水单位对欠费用水户停止供水的，不得影响其他正常交费用水户的供水。
条件禁止
-/
def check_0f646405c291_24 : Clause := .ban "供水单位对欠费用水户停止供水的" "" "影响其他正常交费用水户的供水"
theorem rule_0f646405c291_24 (f : Key → Fact) :
    evaluate check_0f646405c291_24 f = .opposed ↔ Opposed check_0f646405c291_24 f :=
  opposed_iff _ _
example : probes check_0f646405c291_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_eda75d09a9c1_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_eda75d09a9c1_29 (f : Key → Fact) :
    evaluate check_eda75d09a9c1_29 f = .opposed ↔ Opposed check_eda75d09a9c1_29 f :=
  opposed_iff _ _
example : probes check_eda75d09a9c1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五十九条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_eda75d09a9c1_59 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_eda75d09a9c1_59 (f : Key → Fact) :
    evaluate check_eda75d09a9c1_59 f = .opposed ↔ Opposed check_eda75d09a9c1_59 f :=
  opposed_iff _ _
example : probes check_eda75d09a9c1_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十一条（节选）　市、县（市、区）人民政府应当制定临街建（构）筑物立面整治方案，并组织实施。
并列义务
-/
def check_acb4bdf41d93_11 : Clause := .both "市、县（市、区）人民政府" "制定临街建（构）筑物立面整治方案" "组织实施"
theorem rule_acb4bdf41d93_11 (f : Key → Fact) :
    evaluate check_acb4bdf41d93_11 f = .opposed ↔ Opposed check_acb4bdf41d93_11 f :=
  opposed_iff _ _
example : probes check_acb4bdf41d93_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十七条（节选）　未达到环境卫生标准的，应当改造。
条件义务
-/
def check_acb4bdf41d93_17 : Clause := .duty "未达到环境卫生标准的" "" "改造"
theorem rule_acb4bdf41d93_17 (f : Key → Fact) :
    evaluate check_acb4bdf41d93_17 f = .opposed ↔ Opposed check_acb4bdf41d93_17 f :=
  opposed_iff _ _
example : probes check_acb4bdf41d93_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十九条（节选）　道路两侧和景观区域的建（构）筑物门面装修、改建的，应当符合城市容貌标准。
条件义务
-/
def check_acb4bdf41d93_19 : Clause := .duty "道路两侧和景观区域的建（构）筑物门面装修、改建的" "" "符合城市容貌标准"
theorem rule_acb4bdf41d93_19 (f : Key → Fact) :
    evaluate check_acb4bdf41d93_19 f = .opposed ↔ Opposed check_acb4bdf41d93_19 f :=
  opposed_iff _ _
example : probes check_acb4bdf41d93_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十五条（节选）　利用城市市政公用设施、公共用地设置大型户外广告的，应当通过招标或者拍卖方式确定经营权。
条件义务
-/
def check_acb4bdf41d93_35 : Clause := .duty "利用城市市政公用设施、公共用地设置大型户外广告的" "" "通过招标或者拍卖方式确定经营权"
theorem rule_acb4bdf41d93_35 (f : Key → Fact) :
    evaluate check_acb4bdf41d93_35 f = .opposed ↔ Opposed check_acb4bdf41d93_35 f :=
  opposed_iff _ _
example : probes check_acb4bdf41d93_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十八条（节选）　凡破损、残缺、色彩锈蚀、不洁等影响市容市貌景观或者危及公共安全的，产权单位应当及时维修、油饰、更换或者拆除。
条件义务
-/
def check_acb4bdf41d93_38 : Clause := .duty "凡破损、残缺、色彩锈蚀、不洁等影响市容市貌景观或者危及公共安全的" "产权单位" "及时维修、油饰、更换或者拆除"
theorem rule_acb4bdf41d93_38 (f : Key → Fact) :
    evaluate check_acb4bdf41d93_38 f = .opposed ↔ Opposed check_acb4bdf41d93_38 f :=
  opposed_iff _ _
example : probes check_acb4bdf41d93_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第七条（节选）　生态环境主管部门应当及时对突发环境事件产生的大气污染物进行监测，并向社会公布监测信息。
并列义务
-/
def check_9baf11b4df71_7 : Clause := .both "生态环境主管部门" "及时对突发环境事件产生的大气污染物进行监测" "向社会公布监测信息"
theorem rule_9baf11b4df71_7 (f : Key → Fact) :
    evaluate check_9baf11b4df71_7 f = .opposed ↔ Opposed check_9baf11b4df71_7 f :=
  opposed_iff _ _
example : probes check_9baf11b4df71_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十一条（节选）　宝塔山纪念林危及宝塔安全的，保护管理责任人应当依法报批后进行移植。
条件义务
-/
def check_f598022aefb8_11 : Clause := .duty "宝塔山纪念林危及宝塔安全的" "保护管理责任人" "依法报批后进行移植"
theorem rule_f598022aefb8_11 (f : Key → Fact) :
    evaluate check_f598022aefb8_11 f = .opposed ↔ Opposed check_f598022aefb8_11 f :=
  opposed_iff _ _
example : probes check_f598022aefb8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十三条（节选）　延安革命纪念地管理机构、县（市、区）文物主管部门应当及时编制和更新本行政区域内的革命旧址保护名录，并向社会公布。
并列义务
-/
def check_424ec1f04578_13 : Clause := .both "延安革命纪念地管理机构、县（市、区）文物主管部门" "及时编制和更新本行政区域内的革命旧址保护名录" "向社会公布"
theorem rule_424ec1f04578_13 (f : Key → Fact) :
    evaluate check_424ec1f04578_13 f = .opposed ↔ Opposed check_424ec1f04578_13 f :=
  opposed_iff _ _
example : probes check_424ec1f04578_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十八条（节选）　市、县（市、区）人民政府有关部门按照各自职责组织编制专项规划涉及革命旧址的，应当书面征求本级革命旧址保护委员会和革命旧址主管部门的意见。
条件义务
-/
def check_424ec1f04578_18 : Clause := .duty "市、县（市、区）人民政府有关部门按照各自职责组织编制专项规划涉及革命旧址的" "" "书面征求本级革命旧址保护委员会和革命旧址主管部门的意见"
theorem rule_424ec1f04578_18 (f : Key → Fact) :
    evaluate check_424ec1f04578_18 f = .opposed ↔ Opposed check_424ec1f04578_18 f :=
  opposed_iff _ _
example : probes check_424ec1f04578_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十条（节选）　市、县（市、区）人民政府通过征收、产权置换等方式将非国有革命旧址收归国有的，应当委托专业机构对革命旧址开展价值评估。
条件义务
-/
def check_424ec1f04578_30 : Clause := .duty "市、县（市、区）人民政府通过征收、产权置换等方式将非国有革命旧址收归国有的" "" "委托专业机构对革命旧址开展价值评估"
theorem rule_424ec1f04578_30 (f : Key → Fact) :
    evaluate check_424ec1f04578_30 f = .opposed ↔ Opposed check_424ec1f04578_30 f :=
  opposed_iff _ _
example : probes check_424ec1f04578_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十一条（节选）　普法依法治理机构应当将延河流域水污染防治法律法规的宣传教育纳入普法规划和年度普法计划，并督促落实。
并列义务
-/
def check_58458c5574c3_11 : Clause := .both "普法依法治理机构" "将延河流域水污染防治法律法规的宣传教育纳入普法规划和年度普法计划" "督促落实"
theorem rule_58458c5574c3_11 (f : Key → Fact) :
    evaluate check_58458c5574c3_11 f = .opposed ↔ Opposed check_58458c5574c3_11 f :=
  opposed_iff _ _
example : probes check_58458c5574c3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十五条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准。
条件义务
-/
def check_58458c5574c3_35 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准"
theorem rule_58458c5574c3_35 (f : Key → Fact) :
    evaluate check_58458c5574c3_35 f = .opposed ↔ Opposed check_58458c5574c3_35 f :=
  opposed_iff _ _
example : probes check_58458c5574c3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十六条（节选）　市、县（市、区）有关部门编制国土空间规划和专项规划涉及文明城市建设的，应当征求本级精神文明建设指导委员会办公室意见。
条件义务
-/
def check_ba56def81081_36 : Clause := .duty "市、县（市、区）有关部门编制国土空间规划和专项规划涉及文明城市建设的" "" "征求本级精神文明建设指导委员会办公室意见"
theorem rule_ba56def81081_36 (f : Key → Fact) :
    evaluate check_ba56def81081_36 f = .opposed ↔ Opposed check_ba56def81081_36 f :=
  opposed_iff _ _
example : probes check_ba56def81081_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第六条（节选）　确需变更的，应当报原批准机关批准。
条件义务
-/
def check_3cef652fa6bf_6 : Clause := .duty "确需变更的" "" "报原批准机关批准"
theorem rule_3cef652fa6bf_6 (f : Key → Fact) :
    evaluate check_3cef652fa6bf_6 f = .opposed ↔ Opposed check_3cef652fa6bf_6 f :=
  opposed_iff _ _
example : probes check_3cef652fa6bf_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十条（节选）　引进国外种子苗木的，应当通过隔离试种和采购地检疫机构检疫。
条件义务
-/
def check_3cef652fa6bf_10 : Clause := .duty "引进国外种子苗木的" "" "通过隔离试种和采购地检疫机构检疫"
theorem rule_3cef652fa6bf_10 (f : Key → Fact) :
    evaluate check_3cef652fa6bf_10 f = .opposed ↔ Opposed check_3cef652fa6bf_10 f :=
  opposed_iff _ _
example : probes check_3cef652fa6bf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十九条（节选）　新建、改建、扩建建设项目的，应当将苹果质量安全的影响因素作为环境影响评价的内容。
条件义务
-/
def check_3cef652fa6bf_19 : Clause := .duty "新建、改建、扩建建设项目的" "" "将苹果质量安全的影响因素作为环境影响评价的内容"
theorem rule_3cef652fa6bf_19 (f : Key → Fact) :
    evaluate check_3cef652fa6bf_19 f = .opposed ↔ Opposed check_3cef652fa6bf_19 f :=
  opposed_iff _ _
example : probes check_3cef652fa6bf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十五条（节选）　未按照计划改造或者改造不符合国家有关设计规范要求的，应当停止供热。
条件义务
-/
def check_670cafe70ca9_15 : Clause := .duty "未按照计划改造或者改造不符合国家有关设计规范要求的" "" "停止供热"
theorem rule_670cafe70ca9_15 (f : Key → Fact) :
    evaluate check_670cafe70ca9_15 f = .opposed ↔ Opposed check_670cafe70ca9_15 f :=
  opposed_iff _ _
example : probes check_670cafe70ca9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第二十二条（节选）　因供热企业导致室内温度未达标或者不符合合同约定的，供热企业应当及时采取改进措施。
条件义务
-/
def check_670cafe70ca9_22 : Clause := .duty "因供热企业导致室内温度未达标或者不符合合同约定的" "供热企业" "及时采取改进措施"
theorem rule_670cafe70ca9_22 (f : Key → Fact) :
    evaluate check_670cafe70ca9_22 f = .opposed ↔ Opposed check_670cafe70ca9_22 f :=
  opposed_iff _ _
example : probes check_670cafe70ca9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第二十九条（节选）　供热企业无法保障安全稳定供热的，应当于当年集中供热开始之日的三个月前向集中供热行政主管部门报告。
条件义务
-/
def check_670cafe70ca9_29 : Clause := .duty "供热企业无法保障安全稳定供热的" "" "于当年集中供热开始之日的三个月前向集中供热行政主管部门报告"
theorem rule_670cafe70ca9_29 (f : Key → Fact) :
    evaluate check_670cafe70ca9_29 f = .opposed ↔ Opposed check_670cafe70ca9_29 f :=
  opposed_iff _ _
example : probes check_670cafe70ca9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十六条（节选）　项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利、著作权登记的，市、县（市、区）文化主管部门及有关部门应当提供支持、指导。
条件义务
-/
def check_1a8d9de1585a_26 : Clause := .duty "项目保护单位、代表性传承人将涉及知识产权的传统技艺、生产工具、艺术表现形式等申请商标注册、专利、著作权登记的" "市、县（市、区）文化主管部门及有关部门" "提供支持、指导"
theorem rule_1a8d9de1585a_26 (f : Key → Fact) :
    evaluate check_1a8d9de1585a_26 f = .opposed ↔ Opposed check_1a8d9de1585a_26 f :=
  opposed_iff _ _
example : probes check_1a8d9de1585a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十四条（节选）　对魏长城本体造成损害的，应当在长城本体外设置护栏、围挡等隔离设施。
条件义务
-/
def check_e7cd2e14b1ae_14 : Clause := .duty "对魏长城本体造成损害的" "" "在长城本体外设置护栏、围挡等隔离设施"
theorem rule_e7cd2e14b1ae_14 (f : Key → Fact) :
    evaluate check_e7cd2e14b1ae_14 f = .opposed ↔ Opposed check_e7cd2e14b1ae_14 f :=
  opposed_iff _ _
example : probes check_e7cd2e14b1ae_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
