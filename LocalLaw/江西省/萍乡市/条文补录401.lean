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

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第十九条（节选）　有关单位和个人确需在城市供水源水管道设施安全保护范围内施工的，应当征求管道权属机构意见。
条件义务
-/
def check_14375d131758_19 : Clause := .duty "有关单位和个人确需在城市供水源水管道设施安全保护范围内施工的" "" "征求管道权属机构意见"
theorem rule_14375d131758_19 (f : Key → Fact) :
    evaluate check_14375d131758_19 f = .opposed ↔ Opposed check_14375d131758_19 f :=
  opposed_iff _ _
example : probes check_14375d131758_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十条（节选）　芦溪县人民政府、萍乡武功山风景名胜区管理委员会编制旅游开发规划涉及饮用水水源保护范围的，应当明确环境承载能力和水生态保护措施。
条件义务
-/
def check_14375d131758_20 : Clause := .duty "芦溪县人民政府、萍乡武功山风景名胜区管理委员会编制旅游开发规划涉及饮用水水源保护范围的" "" "明确环境承载能力和水生态保护措施"
theorem rule_14375d131758_20 (f : Key → Fact) :
    evaluate check_14375d131758_20 f = .opposed ↔ Opposed check_14375d131758_20 f :=
  opposed_iff _ _
example : probes check_14375d131758_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十一条（节选）　未纳入统筹规划建设的，应当采取分散式污水处理等措施。
条件义务
-/
def check_14375d131758_21 : Clause := .duty "未纳入统筹规划建设的" "" "采取分散式污水处理等措施"
theorem rule_14375d131758_21 (f : Key → Fact) :
    evaluate check_14375d131758_21 f = .opposed ↔ Opposed check_14375d131758_21 f :=
  opposed_iff _ _
example : probes check_14375d131758_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十五条（节选）　投诉人、举报人有保密要求的，应当予以保密。
条件义务
-/
def check_2555d66fe92e_25 : Clause := .duty "投诉人、举报人有保密要求的" "" "予以保密"
theorem rule_2555d66fe92e_25 (f : Key → Fact) :
    evaluate check_2555d66fe92e_25 f = .opposed ↔ Opposed check_2555d66fe92e_25 f :=
  opposed_iff _ _
example : probes check_2555d66fe92e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文节选
第十条（节选）　举办焰火晚会以及其他大型焰火燃放活动的，应当遵守有关法律、法规、规章的规定。
条件义务
-/
def check_ffe1cc57d4f3_10 : Clause := .duty "举办焰火晚会以及其他大型焰火燃放活动的" "" "遵守有关法律、法规、规章的规定"
theorem rule_ffe1cc57d4f3_10 (f : Key → Fact) :
    evaluate check_ffe1cc57d4f3_10 f = .opposed ↔ Opposed check_ffe1cc57d4f3_10 f :=
  opposed_iff _ _
example : probes check_ffe1cc57d4f3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第二十七条（节选）　管道燃气用户需要安装、改装、迁移、拆除户内燃气设施的，应当按照国家有关工程建设标准实施作业。
条件义务
-/
def check_481862debaf4_27 : Clause := .duty "管道燃气用户需要安装、改装、迁移、拆除户内燃气设施的" "" "按照国家有关工程建设标准实施作业"
theorem rule_481862debaf4_27 (f : Key → Fact) :
    evaluate check_481862debaf4_27 f = .opposed ↔ Opposed check_481862debaf4_27 f :=
  opposed_iff _ _
example : probes check_481862debaf4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十九条（节选）　公安机关交通管理部门应当将交通技术监控记录的道路交通安全违法行为信息通知电动车所有人，并告知其在三十日内到指定地点接受处理。
并列义务
-/
def check_4128eb28702e_29 : Clause := .both "公安机关交通管理部门" "将交通技术监控记录的道路交通安全违法行为信息通知电动车所有人" "告知其在三十日内到指定地点接受处理"
theorem rule_4128eb28702e_29 (f : Key → Fact) :
    evaluate check_4128eb28702e_29 f = .opposed ↔ Opposed check_4128eb28702e_29 f :=
  opposed_iff _ _
example : probes check_4128eb28702e_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十二条（节选）　市人民代表大会常务委员会的立法规划、年度立法计划作出调整的，应当报告省人民代表大会常务委员会。
条件义务
-/
def check_918c4982f5e0_12 : Clause := .duty "市人民代表大会常务委员会的立法规划、年度立法计划作出调整的" "" "报告省人民代表大会常务委员会"
theorem rule_918c4982f5e0_12 (f : Key → Fact) :
    evaluate check_918c4982f5e0_12 f = .opposed ↔ Opposed check_918c4982f5e0_12 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十五条（节选）　拟设定行政处罚、行政许可、行政强制以及其他涉及社会公众切身利益等内容的，应当采取听证会、论证会等形式听取意见。
条件义务
-/
def check_918c4982f5e0_15 : Clause := .duty "拟设定行政处罚、行政许可、行政强制以及其他涉及社会公众切身利益等内容的" "" "采取听证会、论证会等形式听取意见"
theorem rule_918c4982f5e0_15 (f : Key → Fact) :
    evaluate check_918c4982f5e0_15 f = .opposed ↔ Opposed check_918c4982f5e0_15 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十六条（节选）　法规案不能按照年度立法计划提请市人民代表大会常务委员会审议的，有关的提请机关和单位应当及时向市人民代表大会常务委员会报告并说明原因及有关情况。
条件义务
-/
def check_918c4982f5e0_16 : Clause := .duty "法规案不能按照年度立法计划提请市人民代表大会常务委员会审议的" "有关的提请机关和单位" "及时向市人民代表大会常务委员会报告并说明原因及有关情况"
theorem rule_918c4982f5e0_16 (f : Key → Fact) :
    evaluate check_918c4982f5e0_16 f = .opposed ↔ Opposed check_918c4982f5e0_16 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_918c4982f5e0_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_918c4982f5e0_29 (f : Key → Fact) :
    evaluate check_918c4982f5e0_29 f = .opposed ↔ Opposed check_918c4982f5e0_29 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十五条（节选）　对有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_918c4982f5e0_35 : Clause := .duty "对有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_918c4982f5e0_35 (f : Key → Fact) :
    evaluate check_918c4982f5e0_35 f = .opposed ↔ Opposed check_918c4982f5e0_35 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第六十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_918c4982f5e0_63 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_918c4982f5e0_63 (f : Key → Fact) :
    evaluate check_918c4982f5e0_63 f = .opposed ↔ Opposed check_918c4982f5e0_63 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第二十三条（节选）　气象主管机构应当及时开展雷电灾害调查、鉴定，并将调查、鉴定结果向当地人民政府和上级气象主管机构报告。
并列义务
-/
def check_b44bc086ec0b_23 : Clause := .both "气象主管机构" "及时开展雷电灾害调查、鉴定" "将调查、鉴定结果向当地人民政府和上级气象主管机构报告"
theorem rule_b44bc086ec0b_23 (f : Key → Fact) :
    evaluate check_b44bc086ec0b_23 f = .opposed ↔ Opposed check_b44bc086ec0b_23 f :=
  opposed_iff _ _
example : probes check_b44bc086ec0b_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第二十四条（节选）　遭受雷电灾害的单位和个人因保险理赔需要气象灾害证明的，灾害发生地的气象主管机构应当免费为其出具。
条件义务
-/
def check_b44bc086ec0b_24 : Clause := .duty "遭受雷电灾害的单位和个人因保险理赔需要气象灾害证明的" "灾害发生地的气象主管机构" "免费为其出具"
theorem rule_b44bc086ec0b_24 (f : Key → Fact) :
    evaluate check_b44bc086ec0b_24 f = .opposed ↔ Opposed check_b44bc086ec0b_24 f :=
  opposed_iff _ _
example : probes check_b44bc086ec0b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
