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

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第十六条（节选）　携带不在本市登记的犬只进入重点管理区的，应当持有其他地区养犬登记证明或者犬只免疫证明。
条件义务
-/
def check_c14790ea3bc6_16 : Clause := .duty "携带不在本市登记的犬只进入重点管理区的" "" "持有其他地区养犬登记证明或者犬只免疫证明"
theorem rule_c14790ea3bc6_16 (f : Key → Fact) :
    evaluate check_c14790ea3bc6_16 f = .opposed ↔ Opposed check_c14790ea3bc6_16 f :=
  opposed_iff _ _
example : probes check_c14790ea3bc6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第八条（节选）　确需占用耕地的，必须严格执行占用耕地补偿制度。
条件义务
-/
def check_62e80ebdc2cd_8 : Clause := .duty "确需占用耕地的" "" "严格执行占用耕地补偿制度"
theorem rule_62e80ebdc2cd_8 (f : Key → Fact) :
    evaluate check_62e80ebdc2cd_8 f = .opposed ↔ Opposed check_62e80ebdc2cd_8 f :=
  opposed_iff _ _
example : probes check_62e80ebdc2cd_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第十一条（节选）　新建、改建、扩建的建筑物对水压要求超过城乡供水管网水压标准的，应当配套建设二次供水设施。
条件义务
-/
def check_869dfc596e89_11 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城乡供水管网水压标准的" "" "配套建设二次供水设施"
theorem rule_869dfc596e89_11 (f : Key → Fact) :
    evaluate check_869dfc596e89_11 f = .opposed ↔ Opposed check_869dfc596e89_11 f :=
  opposed_iff _ _
example : probes check_869dfc596e89_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f74f5f7998ea_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f74f5f7998ea_29 (f : Key → Fact) :
    evaluate check_f74f5f7998ea_29 f = .opposed ↔ Opposed check_f74f5f7998ea_29 f :=
  opposed_iff _ _
example : probes check_f74f5f7998ea_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十六条（节选）　对有关的专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的，应当予以反馈。
条件义务
-/
def check_f74f5f7998ea_36 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的" "" "予以反馈"
theorem rule_f74f5f7998ea_36 (f : Key → Fact) :
    evaluate check_f74f5f7998ea_36 f = .opposed ↔ Opposed check_f74f5f7998ea_36 f :=
  opposed_iff _ _
example : probes check_f74f5f7998ea_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十五条（节选）　市、县（区）人民政府民政部门应当组织对颐养之家设施设备条件、管理水平、服务质量、服务对象满意度等进行综合评价，并将评价结果作为发放补贴的重要依据。
并列义务
-/
def check_0ea7872f2569_25 : Clause := .both "市、县（区）人民政府民政部门" "组织对颐养之家设施设备条件、管理水平、服务质量、服务对象满意度等进行综合评价" "将评价结果作为发放补贴的重要依据"
theorem rule_0ea7872f2569_25 (f : Key → Fact) :
    evaluate check_0ea7872f2569_25 f = .opposed ↔ Opposed check_0ea7872f2569_25 f :=
  opposed_iff _ _
example : probes check_0ea7872f2569_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第三条（节选）　市人民政府应当将森林公园建设纳入国民经济和社会发展规划，并为森林公园的保护和管理提供必要的条件和经费保障。
并列义务
-/
def check_cc1afb0255c4_3 : Clause := .both "市人民政府" "将森林公园建设纳入国民经济和社会发展规划" "为森林公园的保护和管理提供必要的条件和经费保障"
theorem rule_cc1afb0255c4_3 (f : Key → Fact) :
    evaluate check_cc1afb0255c4_3 f = .opposed ↔ Opposed check_cc1afb0255c4_3 f :=
  opposed_iff _ _
example : probes check_cc1afb0255c4_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
