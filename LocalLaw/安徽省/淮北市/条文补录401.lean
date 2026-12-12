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

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第七条（节选）　未按时将法规案提请审议的，应当向市人民代表大会常务委员会报告并说明情况。
条件义务
-/
def check_fd452a2f425b_7 : Clause := .duty "未按时将法规案提请审议的" "" "向市人民代表大会常务委员会报告并说明情况"
theorem rule_fd452a2f425b_7 (f : Key → Fact) :
    evaluate check_fd452a2f425b_7 f = .opposed ↔ Opposed check_fd452a2f425b_7 f :=
  opposed_iff _ _
example : probes check_fd452a2f425b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_fd452a2f425b_11 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_fd452a2f425b_11 (f : Key → Fact) :
    evaluate check_fd452a2f425b_11 f = .opposed ↔ Opposed check_fd452a2f425b_11 f :=
  opposed_iff _ _
example : probes check_fd452a2f425b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第二十一条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_fd452a2f425b_21 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_fd452a2f425b_21 (f : Key → Fact) :
    evaluate check_fd452a2f425b_21 f = .opposed ↔ Opposed check_fd452a2f425b_21 f :=
  opposed_iff _ _
example : probes check_fd452a2f425b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十五条（节选）　中介服务机构应当明确办理法定审批中介服务的条件、流程、时限、收费标准，并向社会公开。
并列义务
-/
def check_10063d1d9c6d_15 : Clause := .both "中介服务机构" "明确办理法定审批中介服务的条件、流程、时限、收费标准" "向社会公开"
theorem rule_10063d1d9c6d_15 (f : Key → Fact) :
    evaluate check_10063d1d9c6d_15 f = .opposed ↔ Opposed check_10063d1d9c6d_15 f :=
  opposed_iff _ _
example : probes check_10063d1d9c6d_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第十四条（节选）　街道办事处、镇人民政府应当指导业主对业主委员会工作情况进行评估，并将评估结果在物业管理区域内显著位置公示。
并列义务
-/
def check_edf1389b5a53_14 : Clause := .both "街道办事处、镇人民政府" "指导业主对业主委员会工作情况进行评估" "将评估结果在物业管理区域内显著位置公示"
theorem rule_edf1389b5a53_14 (f : Key → Fact) :
    evaluate check_edf1389b5a53_14 f = .opposed ↔ Opposed check_edf1389b5a53_14 f :=
  opposed_iff _ _
example : probes check_edf1389b5a53_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十条（节选）　物业服务人应当依法办理承接查验备案手续，并将承接查验情况在物业交付时书面告知业主。
并列义务
-/
def check_edf1389b5a53_20 : Clause := .both "物业服务人" "依法办理承接查验备案手续" "将承接查验情况在物业交付时书面告知业主"
theorem rule_edf1389b5a53_20 (f : Key → Fact) :
    evaluate check_edf1389b5a53_20 f = .opposed ↔ Opposed check_edf1389b5a53_20 f :=
  opposed_iff _ _
example : probes check_edf1389b5a53_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十三条（节选）　业主对公示内容提出异议的，物业服务人应当予以答复。
条件义务
-/
def check_edf1389b5a53_23 : Clause := .duty "业主对公示内容提出异议的" "物业服务人" "予以答复"
theorem rule_edf1389b5a53_23 (f : Key → Fact) :
    evaluate check_edf1389b5a53_23 f = .opposed ↔ Opposed check_edf1389b5a53_23 f :=
  opposed_iff _ _
example : probes check_edf1389b5a53_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第二十八条（节选）　物业服务人提供个性化服务事项的，应当公示服务标准和收费标准。
条件义务
-/
def check_edf1389b5a53_28 : Clause := .duty "物业服务人提供个性化服务事项的" "" "公示服务标准和收费标准"
theorem rule_edf1389b5a53_28 (f : Key → Fact) :
    evaluate check_edf1389b5a53_28 f = .opposed ↔ Opposed check_edf1389b5a53_28 f :=
  opposed_iff _ _
example : probes check_edf1389b5a53_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十一条（节选）　镇人民政府应当对代表的审议意见进行研究处理，并反馈处理情况。
并列义务
-/
def check_8f1c9dab5d9a_11 : Clause := .both "镇人民政府" "对代表的审议意见进行研究处理" "反馈处理情况"
theorem rule_8f1c9dab5d9a_11 (f : Key → Fact) :
    evaluate check_8f1c9dab5d9a_11 f = .opposed ↔ Opposed check_8f1c9dab5d9a_11 f :=
  opposed_iff _ _
example : probes check_8f1c9dab5d9a_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十五条（节选）　矿产资源开采企业应当按照以人为本、保护生态、先征后用、先搬后采的原则实施资源开采，并依据城乡规划对采矿区以及塌陷区进行综合治理和生态修复。
并列义务
-/
def check_8f1c9dab5d9a_25 : Clause := .both "矿产资源开采企业" "按照以人为本、保护生态、先征后用、先搬后采的原则实施资源开采" "依据城乡规划对采矿区以及塌陷区进行综合治理和生态修复"
theorem rule_8f1c9dab5d9a_25 (f : Key → Fact) :
    evaluate check_8f1c9dab5d9a_25 f = .opposed ↔ Opposed check_8f1c9dab5d9a_25 f :=
  opposed_iff _ _
example : probes check_8f1c9dab5d9a_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第七条（节选）　因经济社会发展确需修改的，应当按照原审批程序报送审批。
条件义务
-/
def check_2a9b5e9f7e0f_7 : Clause := .duty "因经济社会发展确需修改的" "" "按照原审批程序报送审批"
theorem rule_2a9b5e9f7e0f_7 (f : Key → Fact) :
    evaluate check_2a9b5e9f7e0f_7 f = .opposed ↔ Opposed check_2a9b5e9f7e0f_7 f :=
  opposed_iff _ _
example : probes check_2a9b5e9f7e0f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十条（节选）　排水设施建设纳入建设项目配套建设计划的，应当与建设项目同时设计、同时施工、同时投入使用。
条件义务
-/
def check_2a9b5e9f7e0f_10 : Clause := .duty "排水设施建设纳入建设项目配套建设计划的" "" "与建设项目同时设计、同时施工、同时投入使用"
theorem rule_2a9b5e9f7e0f_10 (f : Key → Fact) :
    evaluate check_2a9b5e9f7e0f_10 f = .opposed ↔ Opposed check_2a9b5e9f7e0f_10 f :=
  opposed_iff _ _
example : probes check_2a9b5e9f7e0f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十六条（节选）　从事工业、建筑、餐饮、汽车清洗、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的，应当向城镇排水主管部门申请办理城镇污水排入排水管网许可证（以下简称排水许可证）。
条件义务
-/
def check_2a9b5e9f7e0f_16 : Clause := .duty "从事工业、建筑、餐饮、汽车清洗、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向城镇排水设施排放污水的" "" "向城镇排水主管部门申请办理城镇污水排入排水管网许可证（以下简称排水许可证）"
theorem rule_2a9b5e9f7e0f_16 (f : Key → Fact) :
    evaluate check_2a9b5e9f7e0f_16 f = .opposed ↔ Opposed check_2a9b5e9f7e0f_16 f :=
  opposed_iff _ _
example : probes check_2a9b5e9f7e0f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十条（节选）　通过吸污车、槽车、储水罐等运输工具或者容器排放生活污水的，应当在城镇排水主管部门指定的地点排放。
条件义务
-/
def check_2a9b5e9f7e0f_20 : Clause := .duty "通过吸污车、槽车、储水罐等运输工具或者容器排放生活污水的" "" "在城镇排水主管部门指定的地点排放"
theorem rule_2a9b5e9f7e0f_20 (f : Key → Fact) :
    evaluate check_2a9b5e9f7e0f_20 f = .opposed ↔ Opposed check_2a9b5e9f7e0f_20 f :=
  opposed_iff _ _
example : probes check_2a9b5e9f7e0f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_0ce9a52758d8_17 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_0ce9a52758d8_17 (f : Key → Fact) :
    evaluate check_0ce9a52758d8_17 f = .opposed ↔ Opposed check_0ce9a52758d8_17 f :=
  opposed_iff _ _
example : probes check_0ce9a52758d8_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第十三条（节选）　利用公共场地、市政公用设施、公路用地等市政公共资源设置户外广告的，应当通过招标、拍卖等公平交易方式确定中标人或者受让人。
条件义务
-/
def check_5ccb4ed885ae_13 : Clause := .duty "利用公共场地、市政公用设施、公路用地等市政公共资源设置户外广告的" "" "通过招标、拍卖等公平交易方式确定中标人或者受让人"
theorem rule_5ccb4ed885ae_13 (f : Key → Fact) :
    evaluate check_5ccb4ed885ae_13 f = .opposed ↔ Opposed check_5ccb4ed885ae_13 f :=
  opposed_iff _ _
example : probes check_5ccb4ed885ae_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第十五条（节选）　因举办文化、旅游、体育等活动或者商品交易、产品展销、节日庆典等需要设置临时大型户外广告设施的，应当向城市管理部门申请办理临时大型户外广告设施设置审批。
条件义务
-/
def check_5ccb4ed885ae_15 : Clause := .duty "因举办文化、旅游、体育等活动或者商品交易、产品展销、节日庆典等需要设置临时大型户外广告设施的" "" "向城市管理部门申请办理临时大型户外广告设施设置审批"
theorem rule_5ccb4ed885ae_15 (f : Key → Fact) :
    evaluate check_5ccb4ed885ae_15 f = .opposed ↔ Opposed check_5ccb4ed885ae_15 f :=
  opposed_iff _ _
example : probes check_5ccb4ed885ae_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十五条（节选）　户外广告和牌匾标识出现画面污损、严重褪色、字体残缺等影响市容市貌情形的，应当及时维修、更新。
条件义务
-/
def check_5ccb4ed885ae_25 : Clause := .duty "户外广告和牌匾标识出现画面污损、严重褪色、字体残缺等影响市容市貌情形的" "" "及时维修、更新"
theorem rule_5ccb4ed885ae_25 (f : Key → Fact) :
    evaluate check_5ccb4ed885ae_25 f = .opposed ↔ Opposed check_5ccb4ed885ae_25 f :=
  opposed_iff _ _
example : probes check_5ccb4ed885ae_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十六条（节选）　未经检测合格的，不得继续使用。
条件禁止
-/
def check_5ccb4ed885ae_26 : Clause := .ban "未经检测合格的" "" "继续使用"
theorem rule_5ccb4ed885ae_26 (f : Key → Fact) :
    evaluate check_5ccb4ed885ae_26 f = .opposed ↔ Opposed check_5ccb4ed885ae_26 f :=
  opposed_iff _ _
example : probes check_5ccb4ed885ae_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文节选
第九条（节选）　可能发生重污染天气的，应当及时向市人民政府报告。
条件义务
-/
def check_ce0cca7b8e26_9 : Clause := .duty "可能发生重污染天气的" "" "及时向市人民政府报告"
theorem rule_ce0cca7b8e26_9 (f : Key → Fact) :
    evaluate check_ce0cca7b8e26_9 f = .opposed ↔ Opposed check_ce0cca7b8e26_9 f :=
  opposed_iff _ _
example : probes check_ce0cca7b8e26_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十一条（节选）　改变电梯原控制线路的，应当经检验合格后方可投入使用。
条件义务
-/
def check_daae9d32e122_11 : Clause := .duty "改变电梯原控制线路的" "" "经检验合格后方可投入使用"
theorem rule_daae9d32e122_11 (f : Key → Fact) :
    evaluate check_daae9d32e122_11 f = .opposed ↔ Opposed check_daae9d32e122_11 f :=
  opposed_iff _ _
example : probes check_daae9d32e122_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十一条（节选）　市、县人民政府城乡规划行政主管部门应当会同绿化行政主管部门划定城市绿线，并向社会公布。
并列义务
-/
def check_846c0842bf23_11 : Clause := .both "市、县人民政府城乡规划行政主管部门" "会同绿化行政主管部门划定城市绿线" "向社会公布"
theorem rule_846c0842bf23_11 (f : Key → Fact) :
    evaluate check_846c0842bf23_11 f = .opposed ↔ Opposed check_846c0842bf23_11 f :=
  opposed_iff _ _
example : probes check_846c0842bf23_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十九条（节选）　各级人民政府及其部门委托第三方养护和管理的，应当依法采取招标购买服务的方式确定养护和管理单位。
条件义务
-/
def check_846c0842bf23_29 : Clause := .duty "各级人民政府及其部门委托第三方养护和管理的" "" "依法采取招标购买服务的方式确定养护和管理单位"
theorem rule_846c0842bf23_29 (f : Key → Fact) :
    evaluate check_846c0842bf23_29 f = .opposed ↔ Opposed check_846c0842bf23_29 f :=
  opposed_iff _ _
example : probes check_846c0842bf23_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第三十二条（节选）　因特殊原因确需变更的，应当按照原建设审批程序办理变更。
条件义务
-/
def check_846c0842bf23_32 : Clause := .duty "因特殊原因确需变更的" "" "按照原建设审批程序办理变更"
theorem rule_846c0842bf23_32 (f : Key → Fact) :
    evaluate check_846c0842bf23_32 f = .opposed ↔ Opposed check_846c0842bf23_32 f :=
  opposed_iff _ _
example : probes check_846c0842bf23_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第九条（节选）　市公安机关交通管理部门应当制定电动自行车、残疾人机动轮椅车登记的具体办法，并向社会公布。
并列义务
-/
def check_b6fb4ffae0f5_9 : Clause := .both "市公安机关交通管理部门" "制定电动自行车、残疾人机动轮椅车登记的具体办法" "向社会公布"
theorem rule_b6fb4ffae0f5_9 (f : Key → Fact) :
    evaluate check_b6fb4ffae0f5_9 f = .opposed ↔ Opposed check_b6fb4ffae0f5_9 f :=
  opposed_iff _ _
example : probes check_b6fb4ffae0f5_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
