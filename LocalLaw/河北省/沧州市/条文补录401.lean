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

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第七条（节选）　确需变更的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_f5e44d2c5062_7 : Clause := .duty "确需变更的" "" "按照规划编制程序报原批准机关批准"
theorem rule_f5e44d2c5062_7 (f : Key → Fact) :
    evaluate check_f5e44d2c5062_7 f = .opposed ↔ Opposed check_f5e44d2c5062_7 f :=
  opposed_iff _ _
example : probes check_f5e44d2c5062_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_97292c2c5e99_5 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_97292c2c5e99_5 (f : Key → Fact) :
    evaluate check_97292c2c5e99_5 f = .opposed ↔ Opposed check_97292c2c5e99_5 f :=
  opposed_iff _ _
example : probes check_97292c2c5e99_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十九条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_97292c2c5e99_19 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_97292c2c5e99_19 (f : Key → Fact) :
    evaluate check_97292c2c5e99_19 f = .opposed ↔ Opposed check_97292c2c5e99_19 f :=
  opposed_iff _ _
example : probes check_97292c2c5e99_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_97292c2c5e99_38 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_97292c2c5e99_38 (f : Key → Fact) :
    evaluate check_97292c2c5e99_38 f = .opposed ↔ Opposed check_97292c2c5e99_38 f :=
  opposed_iff _ _
example : probes check_97292c2c5e99_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十三条（节选）　市人民政府或者有关机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_97292c2c5e99_63 : Clause := .duty "市人民政府或者有关机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_97292c2c5e99_63 (f : Key → Fact) :
    evaluate check_97292c2c5e99_63 f = .opposed ↔ Opposed check_97292c2c5e99_63 f :=
  opposed_iff _ _
example : probes check_97292c2c5e99_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第四条（节选）　建设项目批准、核准文件要求配套建设城市公共汽车客运基础设施的，建设单位应当按照要求建设相关设施并同步投入使用。
条件义务
-/
def check_d18274ccfc10_4 : Clause := .duty "建设项目批准、核准文件要求配套建设城市公共汽车客运基础设施的" "建设单位" "按照要求建设相关设施并同步投入使用"
theorem rule_d18274ccfc10_4 (f : Key → Fact) :
    evaluate check_d18274ccfc10_4 f = .opposed ↔ Opposed check_d18274ccfc10_4 f :=
  opposed_iff _ _
example : probes check_d18274ccfc10_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第六条（节选）　市人民政府应当制定建筑垃圾分类规范，并向社会公布。
并列义务
-/
def check_449bf207f876_6 : Clause := .both "市人民政府" "制定建筑垃圾分类规范" "向社会公布"
theorem rule_449bf207f876_6 (f : Key → Fact) :
    evaluate check_449bf207f876_6 f = .opposed ↔ Opposed check_449bf207f876_6 f :=
  opposed_iff _ _
example : probes check_449bf207f876_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织城乡规划行政主管部门和城市绿化行政主管部门等依据城市总体规划编制城市绿地系统规划，并与土地利用总体规划和生态环境保护规划等相协调。
并列义务
-/
def check_aa8f62a46f6d_8 : Clause := .both "市、县（市、区）人民政府" "组织城乡规划行政主管部门和城市绿化行政主管部门等依据城市总体规划编制城市绿地系统规划" "与土地利用总体规划和生态环境保护规划等相协调"
theorem rule_aa8f62a46f6d_8 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_8 f = .opposed ↔ Opposed check_aa8f62a46f6d_8 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第九条（节选）　因特殊情况确需变更的，应当依照法律规定办理审批手续。
条件义务
-/
def check_aa8f62a46f6d_9 : Clause := .duty "因特殊情况确需变更的" "" "依照法律规定办理审批手续"
theorem rule_aa8f62a46f6d_9 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_9 f = .opposed ↔ Opposed check_aa8f62a46f6d_9 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十一条（节选）　城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_aa8f62a46f6d_11 : Clause := .duty "城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的" "" "实施垂直绿化"
theorem rule_aa8f62a46f6d_11 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_11 f = .opposed ↔ Opposed check_aa8f62a46f6d_11 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十六条（节选）　因季节原因不能与主体工程同时完成的，应当在主体工程竣工后的下一个绿化季节完成。
条件义务
-/
def check_aa8f62a46f6d_16 : Clause := .duty "因季节原因不能与主体工程同时完成的" "" "在主体工程竣工后的下一个绿化季节完成"
theorem rule_aa8f62a46f6d_16 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_16 f = .opposed ↔ Opposed check_aa8f62a46f6d_16 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十七条（节选）　工程建设项目配套绿化面积因特定条件限制达不到规定标准的，建设单位或者产权单位应当按原审批程序及等值原则（含土地价值）报批后进行异地补建。
条件义务
-/
def check_aa8f62a46f6d_17 : Clause := .duty "工程建设项目配套绿化面积因特定条件限制达不到规定标准的" "建设单位或者产权单位" "按原审批程序及等值原则（含土地价值）报批后进行异地补建"
theorem rule_aa8f62a46f6d_17 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_17 f = .opposed ↔ Opposed check_aa8f62a46f6d_17 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十五条（节选）　移植后未成活的，移植单位和个人应当补植相应树木并承担所需费用。
条件义务
-/
def check_aa8f62a46f6d_25 : Clause := .duty "移植后未成活的" "移植单位和个人" "补植相应树木并承担所需费用"
theorem rule_aa8f62a46f6d_25 (f : Key → Fact) :
    evaluate check_aa8f62a46f6d_25 f = .opposed ↔ Opposed check_aa8f62a46f6d_25 f :=
  opposed_iff _ _
example : probes check_aa8f62a46f6d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十八条（节选）　在大运河文化遗产保护区划内进行工程建设的，应当遵守《中华人民共和国文物保护法》的有关规定。
条件义务
-/
def check_123e0dc55969_18 : Clause := .duty "在大运河文化遗产保护区划内进行工程建设的" "" "遵守《中华人民共和国文物保护法》的有关规定"
theorem rule_123e0dc55969_18 (f : Key → Fact) :
    evaluate check_123e0dc55969_18 f = .opposed ↔ Opposed check_123e0dc55969_18 f :=
  opposed_iff _ _
example : probes check_123e0dc55969_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第十一条（节选）　快递企业设立分公司、营业部等非法人分支机构的，应当取得分支机构名录。
条件义务
-/
def check_0f20c2466ad0_11 : Clause := .duty "快递企业设立分公司、营业部等非法人分支机构的" "" "取得分支机构名录"
theorem rule_0f20c2466ad0_11 (f : Key → Fact) :
    evaluate check_0f20c2466ad0_11 f = .opposed ↔ Opposed check_0f20c2466ad0_11 f :=
  opposed_iff _ _
example : probes check_0f20c2466ad0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第二十条（节选）　智能快件箱运营企业应当向市邮政管理部门备案，并报送设备设置场所、使用情况等运营信息。
并列义务
-/
def check_0f20c2466ad0_20 : Clause := .both "智能快件箱运营企业" "向市邮政管理部门备案" "报送设备设置场所、使用情况等运营信息"
theorem rule_0f20c2466ad0_20 (f : Key → Fact) :
    evaluate check_0f20c2466ad0_20 f = .opposed ↔ Opposed check_0f20c2466ad0_20 f :=
  opposed_iff _ _
example : probes check_0f20c2466ad0_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第十四条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的，应当取得污水排入排水管网许可证。
条件义务
-/
def check_f9432a4443f3_14 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城镇排水设施排放污水的" "" "取得污水排入排水管网许可证"
theorem rule_f9432a4443f3_14 (f : Key → Fact) :
    evaluate check_f9432a4443f3_14 f = .opposed ↔ Opposed check_f9432a4443f3_14 f :=
  opposed_iff _ _
example : probes check_f9432a4443f3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第三十条（节选）　因施工作业需要临时封堵排水管道或者改变排水流向的，建设单位应当在施工前与排水设施维护维修单位确定施工方案。
条件义务
-/
def check_f9432a4443f3_30 : Clause := .duty "因施工作业需要临时封堵排水管道或者改变排水流向的" "建设单位" "在施工前与排水设施维护维修单位确定施工方案"
theorem rule_f9432a4443f3_30 (f : Key → Fact) :
    evaluate check_f9432a4443f3_30 f = .opposed ↔ Opposed check_f9432a4443f3_30 f :=
  opposed_iff _ _
example : probes check_f9432a4443f3_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第九条（节选）　经审查取得《焰火燃放许可证》的，焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员应当按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
条件义务
-/
def check_5e5745a157e6_9 : Clause := .duty "经审查取得《焰火燃放许可证》的" "焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员" "按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业"
theorem rule_5e5745a157e6_9 (f : Key → Fact) :
    evaluate check_5e5745a157e6_9 f = .opposed ↔ Opposed check_5e5745a157e6_9 f :=
  opposed_iff _ _
example : probes check_5e5745a157e6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第十五条（节选）　市、县级环境卫生主管部门应当编制已取得许可的餐厨垃圾收集、运输、处置企业目录，并定期向社会公布。
并列义务
-/
def check_5d81d5b50af1_15 : Clause := .both "市、县级环境卫生主管部门" "编制已取得许可的餐厨垃圾收集、运输、处置企业目录" "定期向社会公布"
theorem rule_5d81d5b50af1_15 (f : Key → Fact) :
    evaluate check_5d81d5b50af1_15 f = .opposed ↔ Opposed check_5d81d5b50af1_15 f :=
  opposed_iff _ _
example : probes check_5d81d5b50af1_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
