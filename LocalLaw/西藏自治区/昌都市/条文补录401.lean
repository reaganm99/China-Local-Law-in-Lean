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

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十六条（节选）　其他单位、个人提出立法规划、立法计划项目建议的，应当说明立法必要性、立法的主旨等。
条件义务
-/
def check_b1817d99a17d_16 : Clause := .duty "其他单位、个人提出立法规划、立法计划项目建议的" "" "说明立法必要性、立法的主旨等"
theorem rule_b1817d99a17d_16 (f : Key → Fact) :
    evaluate check_b1817d99a17d_16 f = .opposed ↔ Opposed check_b1817d99a17d_16 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b1817d99a17d_34 : Clause := .duty "不列入常务委员会会议议程的" "" "自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_b1817d99a17d_34 (f : Key → Fact) :
    evaluate check_b1817d99a17d_34 f = .opposed ↔ Opposed check_b1817d99a17d_34 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十一条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门征求有关群体和组织的意见。
条件义务
-/
def check_b1817d99a17d_41 : Clause := .duty "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的" "" "专门征求有关群体和组织的意见"
theorem rule_b1817d99a17d_41 (f : Key → Fact) :
    evaluate check_b1817d99a17d_41 f = .opposed ↔ Opposed check_b1817d99a17d_41 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十二条（节选）　对有关的专门委员会重要的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_b1817d99a17d_42 : Clause := .duty "对有关的专门委员会重要的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_b1817d99a17d_42 (f : Key → Fact) :
    evaluate check_b1817d99a17d_42 f = .opposed ↔ Opposed check_b1817d99a17d_42 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_b1817d99a17d_57 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_b1817d99a17d_57 (f : Key → Fact) :
    evaluate check_b1817d99a17d_57 f = .opposed ↔ Opposed check_b1817d99a17d_57 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十八条（节选）　地方性法规施行满两年的，实施地方性法规的主管机关应当向常务委员会书面报告地方性法规的实施情况。
条件义务
-/
def check_b1817d99a17d_58 : Clause := .duty "地方性法规施行满两年的" "实施地方性法规的主管机关" "向常务委员会书面报告地方性法规的实施情况"
theorem rule_b1817d99a17d_58 (f : Key → Fact) :
    evaluate check_b1817d99a17d_58 f = .opposed ↔ Opposed check_b1817d99a17d_58 f :=
  opposed_iff _ _
example : probes check_b1817d99a17d_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二十条（节选）　影响人身财产安全的，应当设立安全设施。
条件义务
-/
def check_31bf17b1427c_20 : Clause := .duty "影响人身财产安全的" "" "设立安全设施"
theorem rule_31bf17b1427c_20 (f : Key → Fact) :
    evaluate check_31bf17b1427c_20 f = .opposed ↔ Opposed check_31bf17b1427c_20 f :=
  opposed_iff _ _
example : probes check_31bf17b1427c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十三条（节选）　在城市建筑物、构筑物及其设施上设置、悬挂户外广告、牌匾标识、标语和宣传品的，应当符合本市城市容貌标准。
条件义务
-/
def check_aca150766727_13 : Clause := .duty "在城市建筑物、构筑物及其设施上设置、悬挂户外广告、牌匾标识、标语和宣传品的" "" "符合本市城市容貌标准"
theorem rule_aca150766727_13 (f : Key → Fact) :
    evaluate check_aca150766727_13 f = .opposed ↔ Opposed check_aca150766727_13 f :=
  opposed_iff _ _
example : probes check_aca150766727_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第三十四条（节选）　对当事人的违法行为依法不予行政处罚的，行政机关应当对当事人进行教育。
条件义务
-/
def check_e4ea37d0610d_34 : Clause := .duty "对当事人的违法行为依法不予行政处罚的" "行政机关" "对当事人进行教育"
theorem rule_e4ea37d0610d_34 (f : Key → Fact) :
    evaluate check_e4ea37d0610d_34 f = .opposed ↔ Opposed check_e4ea37d0610d_34 f :=
  opposed_iff _ _
example : probes check_e4ea37d0610d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十条（节选）　市、县（区）人民政府水行政主管部门应当将禁采区和禁采期予以公告，并设立明显的禁采区标志。
并列义务
-/
def check_0bb8b763f17f_10 : Clause := .both "市、县（区）人民政府水行政主管部门" "将禁采区和禁采期予以公告" "设立明显的禁采区标志"
theorem rule_0bb8b763f17f_10 (f : Key → Fact) :
    evaluate check_0bb8b763f17f_10 f = .opposed ↔ Opposed check_0bb8b763f17f_10 f :=
  opposed_iff _ _
example : probes check_0bb8b763f17f_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十六条（节选）　河道采砂许可证载明的事项发生变更的，采砂业主应当及时向作出许可决定的主管部门申请办理变更手续。
条件义务
-/
def check_0bb8b763f17f_16 : Clause := .duty "河道采砂许可证载明的事项发生变更的" "采砂业主" "及时向作出许可决定的主管部门申请办理变更手续"
theorem rule_0bb8b763f17f_16 (f : Key → Fact) :
    evaluate check_0bb8b763f17f_16 f = .opposed ↔ Opposed check_0bb8b763f17f_16 f :=
  opposed_iff _ _
example : probes check_0bb8b763f17f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十条（节选）　非国有红色资源保护责任人不具备修缮能力的，市、县（区）人民政府应当给予帮助。
条件义务
-/
def check_4524668c2df9_20 : Clause := .duty "非国有红色资源保护责任人不具备修缮能力的" "市、县（区）人民政府" "给予帮助"
theorem rule_4524668c2df9_20 (f : Key → Fact) :
    evaluate check_4524668c2df9_20 f = .opposed ↔ Opposed check_4524668c2df9_20 f :=
  opposed_iff _ _
example : probes check_4524668c2df9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
