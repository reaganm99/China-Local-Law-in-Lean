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

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a743fc9b5b9e_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a743fc9b5b9e_8 (f : Key → Fact) :
    evaluate check_a743fc9b5b9e_8 f = .opposed ↔ Opposed check_a743fc9b5b9e_8 f :=
  opposed_iff _ _
example : probes check_a743fc9b5b9e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十九条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_a743fc9b5b9e_19 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_a743fc9b5b9e_19 (f : Key → Fact) :
    evaluate check_a743fc9b5b9e_19 f = .opposed ↔ Opposed check_a743fc9b5b9e_19 f :=
  opposed_iff _ _
example : probes check_a743fc9b5b9e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十三条（节选）　各级人民政府、有关部门、开发区管理机构通过调解解决合同纠纷的，应当按照有关规定履行决策程序。
条件义务
-/
def check_6504949c0f4e_13 : Clause := .duty "各级人民政府、有关部门、开发区管理机构通过调解解决合同纠纷的" "" "按照有关规定履行决策程序"
theorem rule_6504949c0f4e_13 (f : Key → Fact) :
    evaluate check_6504949c0f4e_13 f = .opposed ↔ Opposed check_6504949c0f4e_13 f :=
  opposed_iff _ _
example : probes check_6504949c0f4e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十八条（节选）　市、县（区）人民政府有关部门应当制定、公布市场主体轻微违法行为不予行政处罚清单，并进行动态管理。
并列义务
-/
def check_6504949c0f4e_18 : Clause := .both "市、县（区）人民政府有关部门" "制定、公布市场主体轻微违法行为不予行政处罚清单" "进行动态管理"
theorem rule_6504949c0f4e_18 (f : Key → Fact) :
    evaluate check_6504949c0f4e_18 f = .opposed ↔ Opposed check_6504949c0f4e_18 f :=
  opposed_iff _ _
example : probes check_6504949c0f4e_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十三条（节选）　在综合公园、历史名园等对景观有较高要求的公园周边新建、改建、扩建建（构）筑物的，应当符合公园控制性详细规划确定的控制指标和设计指导原则。
条件义务
-/
def check_ad63e44c3c02_13 : Clause := .duty "在综合公园、历史名园等对景观有较高要求的公园周边新建、改建、扩建建（构）筑物的" "" "符合公园控制性详细规划确定的控制指标和设计指导原则"
theorem rule_ad63e44c3c02_13 (f : Key → Fact) :
    evaluate check_ad63e44c3c02_13 f = .opposed ↔ Opposed check_ad63e44c3c02_13 f :=
  opposed_iff _ _
example : probes check_ad63e44c3c02_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第四条（节选）　市、县（区）人民政府应当将农村垃圾治理工作纳入国民经济和社会发展规划，并采取有利于农村垃圾治理的经济、技术政策和措施。
并列义务
-/
def check_224267fe70b0_4 : Clause := .both "市、县（区）人民政府" "将农村垃圾治理工作纳入国民经济和社会发展规划" "采取有利于农村垃圾治理的经济、技术政策和措施"
theorem rule_224267fe70b0_4 (f : Key → Fact) :
    evaluate check_224267fe70b0_4 f = .opposed ↔ Opposed check_224267fe70b0_4 f :=
  opposed_iff _ _
example : probes check_224267fe70b0_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第十条（节选）　市、县（区）人民政府应当建立和完善农村垃圾治理的监督机制和综合考核制度，并纳入政府绩效考评体系。
并列义务
-/
def check_224267fe70b0_10 : Clause := .both "市、县（区）人民政府" "建立和完善农村垃圾治理的监督机制和综合考核制度" "纳入政府绩效考评体系"
theorem rule_224267fe70b0_10 (f : Key → Fact) :
    evaluate check_224267fe70b0_10 f = .opposed ↔ Opposed check_224267fe70b0_10 f :=
  opposed_iff _ _
example : probes check_224267fe70b0_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十九条（节选）　确需移植和砍伐的，应当经城镇绿化行政主管部门批准后进行。
条件义务
-/
def check_1f22c159645e_29 : Clause := .duty "确需移植和砍伐的" "" "经城镇绿化行政主管部门批准后进行"
theorem rule_1f22c159645e_29 (f : Key → Fact) :
    evaluate check_1f22c159645e_29 f = .opposed ↔ Opposed check_1f22c159645e_29 f :=
  opposed_iff _ _
example : probes check_1f22c159645e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第五条（节选）　市、埇桥区农业科研机构应当收集和保存夹沟香稻米种质资源，并进行种质资源评价。
并列义务
-/
def check_5457261f9b26_5 : Clause := .both "市、埇桥区农业科研机构" "收集和保存夹沟香稻米种质资源" "进行种质资源评价"
theorem rule_5457261f9b26_5 (f : Key → Fact) :
    evaluate check_5457261f9b26_5 f = .opposed ↔ Opposed check_5457261f9b26_5 f :=
  opposed_iff _ _
example : probes check_5457261f9b26_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第七条（节选）　埇桥区人民政府应当科学界定夹沟香稻米灌溉水源和种质资源范围，并纳入夹沟香稻米生产技术规范、管理规范。
并列义务
-/
def check_5457261f9b26_7 : Clause := .both "埇桥区人民政府" "科学界定夹沟香稻米灌溉水源和种质资源范围" "纳入夹沟香稻米生产技术规范、管理规范"
theorem rule_5457261f9b26_7 (f : Key → Fact) :
    evaluate check_5457261f9b26_7 f = .opposed ↔ Opposed check_5457261f9b26_7 f :=
  opposed_iff _ _
example : probes check_5457261f9b26_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十四条（节选）　市、埇桥区人民政府文化和旅游部门应当加强对夹沟香稻米传统耕作技艺、故事传说等夹沟香稻米文化的搜集、整理、研究，并合理开发利用。
并列义务
-/
def check_5457261f9b26_14 : Clause := .both "市、埇桥区人民政府文化和旅游部门" "加强对夹沟香稻米传统耕作技艺、故事传说等夹沟香稻米文化的搜集、整理、研究" "合理开发利用"
theorem rule_5457261f9b26_14 (f : Key → Fact) :
    evaluate check_5457261f9b26_14 f = .opposed ↔ Opposed check_5457261f9b26_14 f :=
  opposed_iff _ _
example : probes check_5457261f9b26_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十八条（节选）　在建（构）筑物、城市道路、公共设施、公共场所设置标语、条幅、布幔、旗帜、充气装置、电子显示牌、实物造型的，应当符合城市容貌标准。
条件义务
-/
def check_14f988fc7124_18 : Clause := .duty "在建（构）筑物、城市道路、公共设施、公共场所设置标语、条幅、布幔、旗帜、充气装置、电子显示牌、实物造型的" "" "符合城市容貌标准"
theorem rule_14f988fc7124_18 (f : Key → Fact) :
    evaluate check_14f988fc7124_18 f = .opposed ↔ Opposed check_14f988fc7124_18 f :=
  opposed_iff _ _
example : probes check_14f988fc7124_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第三十一条（节选）　物业服务企业应当按照城市容貌标准管理小区，并对物业管理范围内影响市容的行为进行劝阻和举报。
并列义务
-/
def check_14f988fc7124_31 : Clause := .both "物业服务企业" "按照城市容貌标准管理小区" "对物业管理范围内影响市容的行为进行劝阻和举报"
theorem rule_14f988fc7124_31 (f : Key → Fact) :
    evaluate check_14f988fc7124_31 f = .opposed ↔ Opposed check_14f988fc7124_31 f :=
  opposed_iff _ _
example : probes check_14f988fc7124_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第五条（节选）　根据市场需求变化和符离集烧鸡产业发展实际需要修订符离集烧鸡国家标准和团体标准、变更地理标志产品保护要求的，市、埇桥区人民政府市场监管、农业农村等部门应当及时按照有关规定组织申请修订、变更。
条件义务
-/
def check_0f1cb2e3f6ed_5 : Clause := .duty "根据市场需求变化和符离集烧鸡产业发展实际需要修订符离集烧鸡国家标准和团体标准、变更地理标志产品保护要求的" "市、埇桥区人民政府市场监管、农业农村等部门" "及时按照有关规定组织申请修订、变更"
theorem rule_0f1cb2e3f6ed_5 (f : Key → Fact) :
    evaluate check_0f1cb2e3f6ed_5 f = .opposed ↔ Opposed check_0f1cb2e3f6ed_5 f :=
  opposed_iff _ _
example : probes check_0f1cb2e3f6ed_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第五条（节选）　确需修改的，应当报原批准机关批准。
条件义务
-/
def check_5c8d379578ef_5 : Clause := .duty "确需修改的" "" "报原批准机关批准"
theorem rule_5c8d379578ef_5 (f : Key → Fact) :
    evaluate check_5c8d379578ef_5 f = .opposed ↔ Opposed check_5c8d379578ef_5 f :=
  opposed_iff _ _
example : probes check_5c8d379578ef_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十四条（节选）　采石场修复涉及饮用水水源保护区、自然保护区、重要景观区、历史文化保护区等区域的，应当符合相关法律、法规规定的标准。
条件义务
-/
def check_5c8d379578ef_14 : Clause := .duty "采石场修复涉及饮用水水源保护区、自然保护区、重要景观区、历史文化保护区等区域的" "" "符合相关法律、法规规定的标准"
theorem rule_5c8d379578ef_14 (f : Key → Fact) :
    evaluate check_5c8d379578ef_14 f = .opposed ↔ Opposed check_5c8d379578ef_14 f :=
  opposed_iff _ _
example : probes check_5c8d379578ef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第四条（节选）　市、县（区）人民政府应当将非物质文化遗产保护工作所需经费列入本级财政预算，并设立专项资金。
并列义务
-/
def check_84a1fb93c52a_4 : Clause := .both "市、县（区）人民政府" "将非物质文化遗产保护工作所需经费列入本级财政预算" "设立专项资金"
theorem rule_84a1fb93c52a_4 (f : Key → Fact) :
    evaluate check_84a1fb93c52a_4 f = .opposed ↔ Opposed check_84a1fb93c52a_4 f :=
  opposed_iff _ _
example : probes check_84a1fb93c52a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第七条（节选）　市、县（区）人民政府文化和旅游部门应当运用数字化技术对代表性项目的内容与表现形式、代表性传承人的核心技艺等进行全面、系统的记录，并通过公共文化机构、政府网站等平台进行展示、传播。
并列义务
-/
def check_84a1fb93c52a_7 : Clause := .both "市、县（区）人民政府文化和旅游部门" "运用数字化技术对代表性项目的内容与表现形式、代表性传承人的核心技艺等进行全面、系统的记录" "通过公共文化机构、政府网站等平台进行展示、传播"
theorem rule_84a1fb93c52a_7 (f : Key → Fact) :
    evaluate check_84a1fb93c52a_7 f = .opposed ↔ Opposed check_84a1fb93c52a_7 f :=
  opposed_iff _ _
example : probes check_84a1fb93c52a_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十八条（节选）　市、县（区）人民政府应当建立重要集中式饮用水水源地名录，并向社会公布。
并列义务
-/
def check_3287b0b949c7_18 : Clause := .both "市、县（区）人民政府" "建立重要集中式饮用水水源地名录" "向社会公布"
theorem rule_3287b0b949c7_18 (f : Key → Fact) :
    evaluate check_3287b0b949c7_18 f = .opposed ↔ Opposed check_3287b0b949c7_18 f :=
  opposed_iff _ _
example : probes check_3287b0b949c7_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
