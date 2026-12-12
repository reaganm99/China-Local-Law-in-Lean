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

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十一条（节选）　新建、改建、扩建农村住房的，应当配套建设无害化卫生厕所。
条件义务
-/
def check_93087593f13e_11 : Clause := .duty "新建、改建、扩建农村住房的" "" "配套建设无害化卫生厕所"
theorem rule_93087593f13e_11 (f : Key → Fact) :
    evaluate check_93087593f13e_11 f = .opposed ↔ Opposed check_93087593f13e_11 f :=
  opposed_iff _ _
example : probes check_93087593f13e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第十条（节选）　接到举报和投诉的单位应当及时处理，并对举报、投诉人的相关信息予以保密。
并列义务
-/
def check_16c8fa65eeb1_10 : Clause := .both "接到举报和投诉的单位" "及时处理" "对举报、投诉人的相关信息予以保密"
theorem rule_16c8fa65eeb1_10 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_10 f = .opposed ↔ Opposed check_16c8fa65eeb1_10 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第十九条（节选）　携带外地犬只进入本市的，应当持有效的犬只免疫、检疫证明。
条件义务
-/
def check_16c8fa65eeb1_19 : Clause := .duty "携带外地犬只进入本市的" "" "持有效的犬只免疫、检疫证明"
theorem rule_16c8fa65eeb1_19 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_19 f = .opposed ↔ Opposed check_16c8fa65eeb1_19 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十七条（节选）　受害人是未成年人、老年人或者残疾人的，应当立即告知受害人的监护人或者家属。
条件义务
-/
def check_16c8fa65eeb1_27 : Clause := .duty "受害人是未成年人、老年人或者残疾人的" "" "立即告知受害人的监护人或者家属"
theorem rule_16c8fa65eeb1_27 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_27 f = .opposed ↔ Opposed check_16c8fa65eeb1_27 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十八条（节选）　其他单位和个人发现犬只疑似感染狂犬病的，应当立即向农业农村部门报告。
条件义务
-/
def check_16c8fa65eeb1_28 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病的" "" "立即向农业农村部门报告"
theorem rule_16c8fa65eeb1_28 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_28 f = .opposed ↔ Opposed check_16c8fa65eeb1_28 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十九条（节选）　市、县（区）人民政府应当统筹规划建设动物和动物产品无害化处理场所，并向社会公布场所信息。
并列义务
-/
def check_16c8fa65eeb1_29 : Clause := .both "市、县（区）人民政府" "统筹规划建设动物和动物产品无害化处理场所" "向社会公布场所信息"
theorem rule_16c8fa65eeb1_29 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_29 f = .opposed ↔ Opposed check_16c8fa65eeb1_29 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十七条（节选）　符合条件的高龄、失能、残疾老年人家庭进行生活设施无障碍改造的，市、县（区）人民政府应当按照相关规定给予资金补助。
条件义务
-/
def check_fa42ff21b7f9_17 : Clause := .duty "符合条件的高龄、失能、残疾老年人家庭进行生活设施无障碍改造的" "市、县（区）人民政府" "按照相关规定给予资金补助"
theorem rule_fa42ff21b7f9_17 (f : Key → Fact) :
    evaluate check_fa42ff21b7f9_17 f = .opposed ↔ Opposed check_fa42ff21b7f9_17 f :=
  opposed_iff _ _
example : probes check_fa42ff21b7f9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十一条（节选）　已建成的农贸市场不符合农贸市场建设和验收规范的，应当按照建设和验收规范进行升级改造。
条件义务
-/
def check_066b49700ce5_11 : Clause := .duty "已建成的农贸市场不符合农贸市场建设和验收规范的" "" "按照建设和验收规范进行升级改造"
theorem rule_066b49700ce5_11 (f : Key → Fact) :
    evaluate check_066b49700ce5_11 f = .opposed ↔ Opposed check_066b49700ce5_11 f :=
  opposed_iff _ _
example : probes check_066b49700ce5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十一条（节选）　法规涉及新设行政许可、行政强制以及关系社会公众切身利益等内容的，起草单位应当举行听证会或者论证会。
条件义务
-/
def check_f3d48d5c2350_21 : Clause := .duty "法规涉及新设行政许可、行政强制以及关系社会公众切身利益等内容的" "起草单位" "举行听证会或者论证会"
theorem rule_f3d48d5c2350_21 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_21 f = .opposed ↔ Opposed check_f3d48d5c2350_21 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第三十九条（节选）　不列入常务委员会会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f3d48d5c2350_39 : Clause := .duty "不列入常务委员会会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_f3d48d5c2350_39 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_39 f = .opposed ↔ Opposed check_f3d48d5c2350_39 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十八条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_f3d48d5c2350_48 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_f3d48d5c2350_48 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_48 f = .opposed ↔ Opposed check_f3d48d5c2350_48 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第六十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_f3d48d5c2350_65 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_f3d48d5c2350_65 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_65 f = .opposed ↔ Opposed check_f3d48d5c2350_65 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第六十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_f3d48d5c2350_69 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_f3d48d5c2350_69 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_69 f = .opposed ↔ Opposed check_f3d48d5c2350_69 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十三条（节选）　地方性法规施行满二年的，实施地方性法规的市有关国家机关应当向常务委员会书面报告法规的实施情况。
条件义务
-/
def check_f3d48d5c2350_73 : Clause := .duty "地方性法规施行满二年的" "实施地方性法规的市有关国家机关" "向常务委员会书面报告法规的实施情况"
theorem rule_f3d48d5c2350_73 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_73 f = .opposed ↔ Opposed check_f3d48d5c2350_73 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十七条（节选）　出现损毁、污染的，所有人或者管理人应当及时修复、更换、清理。
条件义务
-/
def check_0159163edfa0_17 : Clause := .duty "出现损毁、污染的" "所有人或者管理人" "及时修复、更换、清理"
theorem rule_0159163edfa0_17 (f : Key → Fact) :
    evaluate check_0159163edfa0_17 f = .opposed ↔ Opposed check_0159163edfa0_17 f :=
  opposed_iff _ _
example : probes check_0159163edfa0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十二条（节选）　经批准临时占用公共场地从事经营活动的，应当遵守经营时间、地点、环境卫生等管理规定。
条件义务
-/
def check_0159163edfa0_22 : Clause := .duty "经批准临时占用公共场地从事经营活动的" "" "遵守经营时间、地点、环境卫生等管理规定"
theorem rule_0159163edfa0_22 (f : Key → Fact) :
    evaluate check_0159163edfa0_22 f = .opposed ↔ Opposed check_0159163edfa0_22 f :=
  opposed_iff _ _
example : probes check_0159163edfa0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十七条（节选）　不符合户外广告设置规划的，有关审批部门不得批准。
条件禁止
-/
def check_0159163edfa0_27 : Clause := .ban "不符合户外广告设置规划的" "有关审批部门" "批准"
theorem rule_0159163edfa0_27 (f : Key → Fact) :
    evaluate check_0159163edfa0_27 f = .opposed ↔ Opposed check_0159163edfa0_27 f :=
  opposed_iff _ _
example : probes check_0159163edfa0_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十三条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_f27d0c44ca15_23 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_f27d0c44ca15_23 (f : Key → Fact) :
    evaluate check_f27d0c44ca15_23 f = .opposed ↔ Opposed check_f27d0c44ca15_23 f :=
  opposed_iff _ _
example : probes check_f27d0c44ca15_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第十一条（节选）　市、县（区）人民政府应当支持国内外知名文化旅游企业以及其他主体投资建设旅游项目，并将重大旅游项目、文化旅游综合体建设纳入产业项目考核体系。
并列义务
-/
def check_1f5b34e1be37_11 : Clause := .both "市、县（区）人民政府" "支持国内外知名文化旅游企业以及其他主体投资建设旅游项目" "将重大旅游项目、文化旅游综合体建设纳入产业项目考核体系"
theorem rule_1f5b34e1be37_11 (f : Key → Fact) :
    evaluate check_1f5b34e1be37_11 f = .opposed ↔ Opposed check_1f5b34e1be37_11 f :=
  opposed_iff _ _
example : probes check_1f5b34e1be37_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第十五条（节选）　利用历史、文化、建筑等人文资源开发旅游项目的，应当保持其传统格局和历史风貌。
条件义务
-/
def check_1f5b34e1be37_15 : Clause := .duty "利用历史、文化、建筑等人文资源开发旅游项目的" "" "保持其传统格局和历史风貌"
theorem rule_1f5b34e1be37_15 (f : Key → Fact) :
    evaluate check_1f5b34e1be37_15 f = .opposed ↔ Opposed check_1f5b34e1be37_15 f :=
  opposed_iff _ _
example : probes check_1f5b34e1be37_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十二条（节选）　市、县（区）人民政府应当在年度财政预算中安排旅游发展专项资金，并根据旅游发展需要逐步增长。
并列义务
-/
def check_1f5b34e1be37_42 : Clause := .both "市、县（区）人民政府" "在年度财政预算中安排旅游发展专项资金" "根据旅游发展需要逐步增长"
theorem rule_1f5b34e1be37_42 (f : Key → Fact) :
    evaluate check_1f5b34e1be37_42 f = .opposed ↔ Opposed check_1f5b34e1be37_42 f :=
  opposed_iff _ _
example : probes check_1f5b34e1be37_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十九条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_7040f54ed273_19 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾适龄儿童少年随班就读" "为其学习、康复提供帮助"
theorem rule_7040f54ed273_19 (f : Key → Fact) :
    evaluate check_7040f54ed273_19 f = .opposed ↔ Opposed check_7040f54ed273_19 f :=
  opposed_iff _ _
example : probes check_7040f54ed273_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十六条（节选）　公示牌所载信息发生变化的，应当及时更新。
条件义务
-/
def check_57a5cf561ff8_16 : Clause := .duty "公示牌所载信息发生变化的" "" "及时更新"
theorem rule_57a5cf561ff8_16 (f : Key → Fact) :
    evaluate check_57a5cf561ff8_16 f = .opposed ↔ Opposed check_57a5cf561ff8_16 f :=
  opposed_iff _ _
example : probes check_57a5cf561ff8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十五条（节选）　被督查单位应当按照要求及时整改，并在规定时限内报送整改情况。
并列义务
-/
def check_57a5cf561ff8_35 : Clause := .both "被督查单位" "按照要求及时整改" "在规定时限内报送整改情况"
theorem rule_57a5cf561ff8_35 (f : Key → Fact) :
    evaluate check_57a5cf561ff8_35 f = .opposed ↔ Opposed check_57a5cf561ff8_35 f :=
  opposed_iff _ _
example : probes check_57a5cf561ff8_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第八条（节选）　市、县、镇人民政府应当按照分类保护原则编制海岛保护专项规划，并纳入地方国土空间规划。
并列义务
-/
def check_6cff3ba4926c_8 : Clause := .both "市、县、镇人民政府" "按照分类保护原则编制海岛保护专项规划" "纳入地方国土空间规划"
theorem rule_6cff3ba4926c_8 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_8 f = .opposed ↔ Opposed check_6cff3ba4926c_8 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十五条（节选）　填海造地工程涉及海岛的，应当通过桥梁或者隧道方式连接海岛和陆地。
条件义务
-/
def check_6cff3ba4926c_15 : Clause := .duty "填海造地工程涉及海岛的" "" "通过桥梁或者隧道方式连接海岛和陆地"
theorem rule_6cff3ba4926c_15 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_15 f = .opposed ↔ Opposed check_6cff3ba4926c_15 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十九条（节选）　单位和个人使用无居民海岛的，应当依法取得无居民海岛使用权并缴纳使用金。
条件义务
-/
def check_6cff3ba4926c_19 : Clause := .duty "单位和个人使用无居民海岛的" "" "依法取得无居民海岛使用权并缴纳使用金"
theorem rule_6cff3ba4926c_19 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_19 f = .opposed ↔ Opposed check_6cff3ba4926c_19 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第七条（节选）　对海洋牧场规划中的位置、面积、布局、功能等内容作出重大调整的，应当重新报批。
条件义务
-/
def check_a6b684cc7f61_7 : Clause := .duty "对海洋牧场规划中的位置、面积、布局、功能等内容作出重大调整的" "" "重新报批"
theorem rule_a6b684cc7f61_7 (f : Key → Fact) :
    evaluate check_a6b684cc7f61_7 f = .opposed ↔ Opposed check_a6b684cc7f61_7 f :=
  opposed_iff _ _
example : probes check_a6b684cc7f61_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十六条（节选）　依法占用海洋牧场从事海洋工程开发利用的，应当负责建设不低于同等规模的海洋牧场或者给予相应的补偿。
条件义务
-/
def check_a6b684cc7f61_16 : Clause := .duty "依法占用海洋牧场从事海洋工程开发利用的" "" "负责建设不低于同等规模的海洋牧场或者给予相应的补偿"
theorem rule_a6b684cc7f61_16 (f : Key → Fact) :
    evaluate check_a6b684cc7f61_16 f = .opposed ↔ Opposed check_a6b684cc7f61_16 f :=
  opposed_iff _ _
example : probes check_a6b684cc7f61_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第三十三条（节选）　海洋与渔业、旅游等行政管理部门应当依法及时查处，并为举报人保密。
并列义务
-/
def check_a6b684cc7f61_33 : Clause := .both "海洋与渔业、旅游等行政管理部门" "依法及时查处" "为举报人保密"
theorem rule_a6b684cc7f61_33 (f : Key → Fact) :
    evaluate check_a6b684cc7f61_33 f = .opposed ↔ Opposed check_a6b684cc7f61_33 f :=
  opposed_iff _ _
example : probes check_a6b684cc7f61_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十七条（节选）　消防专项规划和国土空间规划中的消防内容不适应经济和社会发展需要的，应当及时调整。
条件义务
-/
def check_e341f0e8bb79_17 : Clause := .duty "消防专项规划和国土空间规划中的消防内容不适应经济和社会发展需要的" "" "及时调整"
theorem rule_e341f0e8bb79_17 (f : Key → Fact) :
    evaluate check_e341f0e8bb79_17 f = .opposed ↔ Opposed check_e341f0e8bb79_17 f :=
  opposed_iff _ _
example : probes check_e341f0e8bb79_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十四条（节选）　机关、团体、企业、事业等单位应当制定灭火和应急疏散预案，并根据本单位实际情况制定夜间灭火和应急疏散预案。
并列义务
-/
def check_e341f0e8bb79_34 : Clause := .both "机关、团体、企业、事业等单位" "制定灭火和应急疏散预案" "根据本单位实际情况制定夜间灭火和应急疏散预案"
theorem rule_e341f0e8bb79_34 (f : Key → Fact) :
    evaluate check_e341f0e8bb79_34 f = .opposed ↔ Opposed check_e341f0e8bb79_34 f :=
  opposed_iff _ _
example : probes check_e341f0e8bb79_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第九条（节选）　市、县（区）人民政府林业、水利以及海洋与渔业等相关主管部门应当公开举报电话，并对举报人的相关信息予以保密。
并列义务
-/
def check_d34e704fd617_9 : Clause := .both "市、县（区）人民政府林业、水利以及海洋与渔业等相关主管部门" "公开举报电话" "对举报人的相关信息予以保密"
theorem rule_d34e704fd617_9 (f : Key → Fact) :
    evaluate check_d34e704fd617_9 f = .opposed ↔ Opposed check_d34e704fd617_9 f :=
  opposed_iff _ _
example : probes check_d34e704fd617_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十条（节选）　有关部门编制专项规划涉及滨海湿地保护的，应当征求林业主管部门的意见。
条件义务
-/
def check_d34e704fd617_10 : Clause := .duty "有关部门编制专项规划涉及滨海湿地保护的" "" "征求林业主管部门的意见"
theorem rule_d34e704fd617_10 (f : Key → Fact) :
    evaluate check_d34e704fd617_10 f = .opposed ↔ Opposed check_d34e704fd617_10 f :=
  opposed_iff _ _
example : probes check_d34e704fd617_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十一条（节选）　确需修改、调整的，应当按照原编制程序和权限重新报批、备案和公布。
条件义务
-/
def check_d34e704fd617_11 : Clause := .duty "确需修改、调整的" "" "按照原编制程序和权限重新报批、备案和公布"
theorem rule_d34e704fd617_11 (f : Key → Fact) :
    evaluate check_d34e704fd617_11 f = .opposed ↔ Opposed check_d34e704fd617_11 f :=
  opposed_iff _ _
example : probes check_d34e704fd617_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第十四条（节选）　各类学校应当根据实际情况开展献血法律、法规的宣传教育，并将血液和献血的科学知识纳入健康教育的内容。
并列义务
-/
def check_2a7c3c549887_14 : Clause := .both "各类学校" "根据实际情况开展献血法律、法规的宣传教育" "将血液和献血的科学知识纳入健康教育的内容"
theorem rule_2a7c3c549887_14 (f : Key → Fact) :
    evaluate check_2a7c3c549887_14 f = .opposed ↔ Opposed check_2a7c3c549887_14 f :=
  opposed_iff _ _
example : probes check_2a7c3c549887_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十一条（节选）　大件垃圾、装修垃圾就地拆解、分拣的，应当符合环境保护相关规定。
条件义务
-/
def check_27144837d422_21 : Clause := .duty "大件垃圾、装修垃圾就地拆解、分拣的" "" "符合环境保护相关规定"
theorem rule_27144837d422_21 (f : Key → Fact) :
    evaluate check_27144837d422_21 f = .opposed ↔ Opposed check_27144837d422_21 f :=
  opposed_iff _ _
example : probes check_27144837d422_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十条（节选）　将生活垃圾转运到其他县、区集中处理的，应当向接收县、区支付生态环境补偿费。
条件义务
-/
def check_27144837d422_30 : Clause := .duty "将生活垃圾转运到其他县、区集中处理的" "" "向接收县、区支付生态环境补偿费"
theorem rule_27144837d422_30 (f : Key → Fact) :
    evaluate check_27144837d422_30 f = .opposed ↔ Opposed check_27144837d422_30 f :=
  opposed_iff _ _
example : probes check_27144837d422_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十八条（节选）　市、县（区）有关主管部门应当向社会公布举报电话，并提供网络举报途径。
并列义务
-/
def check_27144837d422_38 : Clause := .both "市、县（区）有关主管部门" "向社会公布举报电话" "提供网络举报途径"
theorem rule_27144837d422_38 (f : Key → Fact) :
    evaluate check_27144837d422_38 f = .opposed ↔ Opposed check_27144837d422_38 f :=
  opposed_iff _ _
example : probes check_27144837d422_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十九条（节选）　批准使用的，应当在三个工作日内将资金拨付到位。
条件义务
-/
def check_27f5de6fba15_19 : Clause := .duty "批准使用的" "" "在三个工作日内将资金拨付到位"
theorem rule_27f5de6fba15_19 (f : Key → Fact) :
    evaluate check_27f5de6fba15_19 f = .opposed ↔ Opposed check_27f5de6fba15_19 f :=
  opposed_iff _ _
example : probes check_27f5de6fba15_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四十二条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_52b7c05a78a8_42 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_52b7c05a78a8_42 (f : Key → Fact) :
    evaluate check_52b7c05a78a8_42 f = .opposed ↔ Opposed check_52b7c05a78a8_42 f :=
  opposed_iff _ _
example : probes check_52b7c05a78a8_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十一条（节选）　对石化产业基地列入省市年度重点产业项目的，市人民政府及其有关部门应当优先支持保障项目所需的建设用地、海域使用以及能耗和排放指标。
条件义务
-/
def check_b1fcfe8310a3_11 : Clause := .duty "对石化产业基地列入省市年度重点产业项目的" "市人民政府及其有关部门" "优先支持保障项目所需的建设用地、海域使用以及能耗和排放指标"
theorem rule_b1fcfe8310a3_11 (f : Key → Fact) :
    evaluate check_b1fcfe8310a3_11 f = .opposed ↔ Opposed check_b1fcfe8310a3_11 f :=
  opposed_iff _ _
example : probes check_b1fcfe8310a3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
