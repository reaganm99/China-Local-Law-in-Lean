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

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第二十五条（节选）　业主或者物业使用人变更联系方式的，应当及时告知开发建设单位、业主委员会或者物业服务企业。
条件义务
-/
def check_a7d2d527fada_25 : Clause := .duty "业主或者物业使用人变更联系方式的" "" "及时告知开发建设单位、业主委员会或者物业服务企业"
theorem rule_a7d2d527fada_25 (f : Key → Fact) :
    evaluate check_a7d2d527fada_25 f = .opposed ↔ Opposed check_a7d2d527fada_25 f :=
  opposed_iff _ _
example : probes check_a7d2d527fada_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第四十九条（节选）　业主或者物业使用人装修物业的，应当事先告知物业服务人。
条件义务
-/
def check_a7d2d527fada_49 : Clause := .duty "业主或者物业使用人装修物业的" "" "事先告知物业服务人"
theorem rule_a7d2d527fada_49 (f : Key → Fact) :
    evaluate check_a7d2d527fada_49 f = .opposed ↔ Opposed check_a7d2d527fada_49 f :=
  opposed_iff _ _
example : probes check_a7d2d527fada_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第五十一条（节选）　未选聘物业服务人的，所在地的街道办事处、乡镇人民政府应当指导、组织、督促业主和物业使用人履行消防安全责任。
条件义务
-/
def check_a7d2d527fada_51 : Clause := .duty "未选聘物业服务人的" "所在地的街道办事处、乡镇人民政府" "指导、组织、督促业主和物业使用人履行消防安全责任"
theorem rule_a7d2d527fada_51 (f : Key → Fact) :
    evaluate check_a7d2d527fada_51 f = .opposed ↔ Opposed check_a7d2d527fada_51 f :=
  opposed_iff _ _
example : probes check_a7d2d527fada_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第十七条（节选）　生活污水收集管网和污水集中处理设施未纳入统筹规划建设的，应当采取其他污水处理措施。
条件义务
-/
def check_8c1344660cc4_17 : Clause := .duty "生活污水收集管网和污水集中处理设施未纳入统筹规划建设的" "" "采取其他污水处理措施"
theorem rule_8c1344660cc4_17 (f : Key → Fact) :
    evaluate check_8c1344660cc4_17 f = .opposed ↔ Opposed check_8c1344660cc4_17 f :=
  opposed_iff _ _
example : probes check_8c1344660cc4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第八条（节选）　确需修改的，应当按照相关规定办理。
条件义务
-/
def check_b3ff1089132b_8 : Clause := .duty "确需修改的" "" "按照相关规定办理"
theorem rule_b3ff1089132b_8 (f : Key → Fact) :
    evaluate check_b3ff1089132b_8 f = .opposed ↔ Opposed check_b3ff1089132b_8 f :=
  opposed_iff _ _
example : probes check_b3ff1089132b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十条（节选）　已建成的农贸市场不符合农贸市场建设和验收规范的，应当按照农贸市场建设和验收规范进行改造。
条件义务
-/
def check_b3ff1089132b_10 : Clause := .duty "已建成的农贸市场不符合农贸市场建设和验收规范的" "" "按照农贸市场建设和验收规范进行改造"
theorem rule_b3ff1089132b_10 (f : Key → Fact) :
    evaluate check_b3ff1089132b_10 f = .opposed ↔ Opposed check_b3ff1089132b_10 f :=
  opposed_iff _ _
example : probes check_b3ff1089132b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十一条（节选）　出现污损、毁坏的，设置或者管护单位应当及时清洗、维修或者更换。
条件义务
-/
def check_55eb2ab81a46_21 : Clause := .duty "出现污损、毁坏的" "设置或者管护单位" "及时清洗、维修或者更换"
theorem rule_55eb2ab81a46_21 (f : Key → Fact) :
    evaluate check_55eb2ab81a46_21 f = .opposed ↔ Opposed check_55eb2ab81a46_21 f :=
  opposed_iff _ _
example : probes check_55eb2ab81a46_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十二条（节选）　景观照明设施损坏的，应当及时维修或者更换。
条件义务
-/
def check_55eb2ab81a46_22 : Clause := .duty "景观照明设施损坏的" "" "及时维修或者更换"
theorem rule_55eb2ab81a46_22 (f : Key → Fact) :
    evaluate check_55eb2ab81a46_22 f = .opposed ↔ Opposed check_55eb2ab81a46_22 f :=
  opposed_iff _ _
example : probes check_55eb2ab81a46_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十四条（节选）　户外广告设施临时空置的，应当及时装饰或者以公益广告填充。
条件义务
-/
def check_55eb2ab81a46_24 : Clause := .duty "户外广告设施临时空置的" "" "及时装饰或者以公益广告填充"
theorem rule_55eb2ab81a46_24 (f : Key → Fact) :
    evaluate check_55eb2ab81a46_24 f = .opposed ↔ Opposed check_55eb2ab81a46_24 f :=
  opposed_iff _ _
example : probes check_55eb2ab81a46_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十八条（节选）　临时堆放的，应当进行遮盖。
条件义务
-/
def check_55eb2ab81a46_28 : Clause := .duty "临时堆放的" "" "进行遮盖"
theorem rule_55eb2ab81a46_28 (f : Key → Fact) :
    evaluate check_55eb2ab81a46_28 f = .opposed ↔ Opposed check_55eb2ab81a46_28 f :=
  opposed_iff _ _
example : probes check_55eb2ab81a46_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第九条（节选）　确需修改的，应当按照原编制程序修改。
条件义务
-/
def check_5d64c4002b64_9 : Clause := .duty "确需修改的" "" "按照原编制程序修改"
theorem rule_5d64c4002b64_9 (f : Key → Fact) :
    evaluate check_5d64c4002b64_9 f = .opposed ↔ Opposed check_5d64c4002b64_9 f :=
  opposed_iff _ _
example : probes check_5d64c4002b64_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十二条（节选）　市、县（市、区）疾病预防控制机构应当定期开展病媒生物监测、风险评估和预防控制效果评价，并将结果报告本级人民政府卫生健康主管部门和上一级疾病预防控制机构。
并列义务
-/
def check_1657d9fc1d42_22 : Clause := .both "市、县（市、区）疾病预防控制机构" "定期开展病媒生物监测、风险评估和预防控制效果评价" "将结果报告本级人民政府卫生健康主管部门和上一级疾病预防控制机构"
theorem rule_1657d9fc1d42_22 (f : Key → Fact) :
    evaluate check_1657d9fc1d42_22 f = .opposed ↔ Opposed check_1657d9fc1d42_22 f :=
  opposed_iff _ _
example : probes check_1657d9fc1d42_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第九条（节选）　常务委员会法制工作机构应当督促立法规划项目库和年度立法计划的落实，并向常务委员会主任会议提交落实情况的报告。
并列义务
-/
def check_c51bdda93d44_9 : Clause := .both "常务委员会法制工作机构" "督促立法规划项目库和年度立法计划的落实" "向常务委员会主任会议提交落实情况的报告"
theorem rule_c51bdda93d44_9 (f : Key → Fact) :
    evaluate check_c51bdda93d44_9 f = .opposed ↔ Opposed check_c51bdda93d44_9 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第二十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_c51bdda93d44_25 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_c51bdda93d44_25 (f : Key → Fact) :
    evaluate check_c51bdda93d44_25 f = .opposed ↔ Opposed check_c51bdda93d44_25 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第三十二条（节选）　对有关的专门委员会或者常务委员会工作机构的审议或者审查意见没有采纳的，应当向有关的专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_c51bdda93d44_32 : Clause := .duty "对有关的专门委员会或者常务委员会工作机构的审议或者审查意见没有采纳的" "" "向有关的专门委员会或者常务委员会工作机构反馈"
theorem rule_c51bdda93d44_32 (f : Key → Fact) :
    evaluate check_c51bdda93d44_32 f = .opposed ↔ Opposed check_c51bdda93d44_32 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第四十二条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_c51bdda93d44_42 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_c51bdda93d44_42 (f : Key → Fact) :
    evaluate check_c51bdda93d44_42 f = .opposed ↔ Opposed check_c51bdda93d44_42 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_c51bdda93d44_57 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_c51bdda93d44_57 (f : Key → Fact) :
    evaluate check_c51bdda93d44_57 f = .opposed ↔ Opposed check_c51bdda93d44_57 f :=
  opposed_iff _ _
example : probes check_c51bdda93d44_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第八条（节选）　市人民政府有关部门、宜春明月山管委会编制、修改环境保护规划、旅游发展规划等专项规划涉及宜春明月山景区的，应当符合武功山风景名胜区总体规划的要求和宜春明月山景区管理、保护和利用的需要。
条件义务
-/
def check_18a097ee3813_8 : Clause := .duty "市人民政府有关部门、宜春明月山管委会编制、修改环境保护规划、旅游发展规划等专项规划涉及宜春明月山景区的" "" "符合武功山风景名胜区总体规划的要求和宜春明月山景区管理、保护和利用的需要"
theorem rule_18a097ee3813_8 (f : Key → Fact) :
    evaluate check_18a097ee3813_8 f = .opposed ↔ Opposed check_18a097ee3813_8 f :=
  opposed_iff _ _
example : probes check_18a097ee3813_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
