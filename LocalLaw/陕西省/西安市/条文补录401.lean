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

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十六条（节选）　对有关单位和个人的合法权益造成损失的，应当给予补偿。
条件义务
-/
def check_d27836e9ba4b_36 : Clause := .duty "对有关单位和个人的合法权益造成损失的" "" "给予补偿"
theorem rule_d27836e9ba4b_36 (f : Key → Fact) :
    evaluate check_d27836e9ba4b_36 f = .opposed ↔ Opposed check_d27836e9ba4b_36 f :=
  opposed_iff _ _
example : probes check_d27836e9ba4b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十六条（节选）　非国有历史建筑保护责任人按照保护方案、修缮技术规范进行维护修缮的，市、区县人民政府应当给予补助。
条件义务
-/
def check_d27836e9ba4b_46 : Clause := .duty "非国有历史建筑保护责任人按照保护方案、修缮技术规范进行维护修缮的" "市、区县人民政府" "给予补助"
theorem rule_d27836e9ba4b_46 (f : Key → Fact) :
    evaluate check_d27836e9ba4b_46 f = .opposed ↔ Opposed check_d27836e9ba4b_46 f :=
  opposed_iff _ _
example : probes check_d27836e9ba4b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十一条（节选）　市、区县人民政府应当组织制定本级文物保护单位的保护规划，并予以公布。
并列义务
-/
def check_01dfc3440344_11 : Clause := .both "市、区县人民政府" "组织制定本级文物保护单位的保护规划" "予以公布"
theorem rule_01dfc3440344_11 (f : Key → Fact) :
    evaluate check_01dfc3440344_11 f = .opposed ↔ Opposed check_01dfc3440344_11 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十四条（节选）　因特殊情况确需保留或者改建的，应当符合文物保护单位的保护规划。
条件义务
-/
def check_01dfc3440344_14 : Clause := .duty "因特殊情况确需保留或者改建的" "" "符合文物保护单位的保护规划"
theorem rule_01dfc3440344_14 (f : Key → Fact) :
    evaluate check_01dfc3440344_14 f = .opposed ↔ Opposed check_01dfc3440344_14 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十九条（节选）　修缮方案变更的，应当报原批准机关重新批准。
条件义务
-/
def check_01dfc3440344_29 : Clause := .duty "修缮方案变更的" "" "报原批准机关重新批准"
theorem rule_01dfc3440344_29 (f : Key → Fact) :
    evaluate check_01dfc3440344_29 f = .opposed ↔ Opposed check_01dfc3440344_29 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十九条（节选）　任何单位和个人在进行其他生产生活活动时发现不可移动文物的，应当采取保护措施并及时通知文物行政部门或者开发区管理委员会。
条件义务
-/
def check_01dfc3440344_39 : Clause := .duty "任何单位和个人在进行其他生产生活活动时发现不可移动文物的" "" "采取保护措施并及时通知文物行政部门或者开发区管理委员会"
theorem rule_01dfc3440344_39 (f : Key → Fact) :
    evaluate check_01dfc3440344_39 f = .opposed ↔ Opposed check_01dfc3440344_39 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第四十六条（节选）　非国有不可移动文物转让、抵押或者改变用途的，应当根据其级别报相应的文物行政部门或者开发区管理委员会备案。
条件义务
-/
def check_01dfc3440344_46 : Clause := .duty "非国有不可移动文物转让、抵押或者改变用途的" "" "根据其级别报相应的文物行政部门或者开发区管理委员会备案"
theorem rule_01dfc3440344_46 (f : Key → Fact) :
    evaluate check_01dfc3440344_46 f = .opposed ↔ Opposed check_01dfc3440344_46 f :=
  opposed_iff _ _
example : probes check_01dfc3440344_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十二条（节选）　单位合并、分立和改制时无力补缴住房公积金的，应当明确住房公积金缴存责任主体。
条件义务
-/
def check_aa3fb0c3dd9d_22 : Clause := .duty "单位合并、分立和改制时无力补缴住房公积金的" "" "明确住房公积金缴存责任主体"
theorem rule_aa3fb0c3dd9d_22 (f : Key → Fact) :
    evaluate check_aa3fb0c3dd9d_22 f = .opposed ↔ Opposed check_aa3fb0c3dd9d_22 f :=
  opposed_iff _ _
example : probes check_aa3fb0c3dd9d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第二十三条（节选）　给消费者造成损失的，应当赔偿。
条件义务
-/
def check_7193f0a2cdcc_23 : Clause := .duty "给消费者造成损失的" "" "赔偿"
theorem rule_7193f0a2cdcc_23 (f : Key → Fact) :
    evaluate check_7193f0a2cdcc_23 f = .opposed ↔ Opposed check_7193f0a2cdcc_23 f :=
  opposed_iff _ _
example : probes check_7193f0a2cdcc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第九条（节选）　确需变更的，应当按照规划编制程序重新报请批准。
条件义务
-/
def check_deb1de553f84_9 : Clause := .duty "确需变更的" "" "按照规划编制程序重新报请批准"
theorem rule_deb1de553f84_9 (f : Key → Fact) :
    evaluate check_deb1de553f84_9 f = .opposed ↔ Opposed check_deb1de553f84_9 f :=
  opposed_iff _ _
example : probes check_deb1de553f84_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十一条（节选）　公共汽车客运发展规划确定的公共汽车客运服务设施用地符合划拨用地目录的，应当予以划拨。
条件义务
-/
def check_deb1de553f84_11 : Clause := .duty "公共汽车客运发展规划确定的公共汽车客运服务设施用地符合划拨用地目录的" "" "予以划拨"
theorem rule_deb1de553f84_11 (f : Key → Fact) :
    evaluate check_deb1de553f84_11 f = .opposed ↔ Opposed check_deb1de553f84_11 f :=
  opposed_iff _ _
example : probes check_deb1de553f84_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五十二条（节选）　利用公共汽车和有关客运服务设施设置广告的，应当遵守有关广告管理的法律法规及标准。
条件义务
-/
def check_deb1de553f84_52 : Clause := .duty "利用公共汽车和有关客运服务设施设置广告的" "" "遵守有关广告管理的法律法规及标准"
theorem rule_deb1de553f84_52 (f : Key → Fact) :
    evaluate check_deb1de553f84_52 f = .opposed ↔ Opposed check_deb1de553f84_52 f :=
  opposed_iff _ _
example : probes check_deb1de553f84_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十七条（节选）　已建成公园的绿地面积比例未达到规定标准的，不得新建、扩建各类建（构）筑物。
条件禁止
-/
def check_429505fb179b_17 : Clause := .ban "已建成公园的绿地面积比例未达到规定标准的" "" "新建、扩建各类建（构）筑物"
theorem rule_429505fb179b_17 (f : Key → Fact) :
    evaluate check_429505fb179b_17 f = .opposed ↔ Opposed check_429505fb179b_17 f :=
  opposed_iff _ _
example : probes check_429505fb179b_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十六条（节选）　占用公园用地的，建设单位应当就近补偿相应的绿地面积和经济损失。
条件义务
-/
def check_429505fb179b_26 : Clause := .duty "占用公园用地的" "建设单位" "就近补偿相应的绿地面积和经济损失"
theorem rule_429505fb179b_26 (f : Key → Fact) :
    evaluate check_429505fb179b_26 f = .opposed ↔ Opposed check_429505fb179b_26 f :=
  opposed_iff _ _
example : probes check_429505fb179b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十八条（节选）　需要移交的，应当在投入使用前移交政府指定的部门。
条件义务
-/
def check_429505fb179b_28 : Clause := .duty "需要移交的" "" "在投入使用前移交政府指定的部门"
theorem rule_429505fb179b_28 (f : Key → Fact) :
    evaluate check_429505fb179b_28 f = .opposed ↔ Opposed check_429505fb179b_28 f :=
  opposed_iff _ _
example : probes check_429505fb179b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四十七条（节选）　因节假日、大型群众活动等原因造成游客数量上升的，公园管理单位应当加强游客集中区域的管理。
条件义务
-/
def check_429505fb179b_47 : Clause := .duty "因节假日、大型群众活动等原因造成游客数量上升的" "公园管理单位" "加强游客集中区域的管理"
theorem rule_429505fb179b_47 (f : Key → Fact) :
    evaluate check_429505fb179b_47 f = .opposed ↔ Opposed check_429505fb179b_47 f :=
  opposed_iff _ _
example : probes check_429505fb179b_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十七条（节选）　出租汽车经营者在经营权使用期限内更新车辆的，应当到出租汽车行业管理机构办理相关手续。
条件义务
-/
def check_64a2967834fa_17 : Clause := .duty "出租汽车经营者在经营权使用期限内更新车辆的" "" "到出租汽车行业管理机构办理相关手续"
theorem rule_64a2967834fa_17 (f : Key → Fact) :
    evaluate check_64a2967834fa_17 f = .opposed ↔ Opposed check_64a2967834fa_17 f :=
  opposed_iff _ _
example : probes check_64a2967834fa_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十八条（节选）　餐饮服务经营者通过餐饮外卖平台提供服务的，应当在平台页面上向消费者提供食品主辅配料、口味和分量、规格或者建议消费人数等信息。
条件义务
-/
def check_c8d13dc5f9ba_18 : Clause := .duty "餐饮服务经营者通过餐饮外卖平台提供服务的" "" "在平台页面上向消费者提供食品主辅配料、口味和分量、规格或者建议消费人数等信息"
theorem rule_c8d13dc5f9ba_18 (f : Key → Fact) :
    evaluate check_c8d13dc5f9ba_18 f = .opposed ↔ Opposed check_c8d13dc5f9ba_18 f :=
  opposed_iff _ _
example : probes check_c8d13dc5f9ba_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第四条（节选）　市、区、县人民政府应当加强对古树名木保护工作的组织领导，并将古树名木保护纳入城市总体规划和经济社会发展计划。
并列义务
-/
def check_61d81efdf0f2_4 : Clause := .both "市、区、县人民政府" "加强对古树名木保护工作的组织领导" "将古树名木保护纳入城市总体规划和经济社会发展计划"
theorem rule_61d81efdf0f2_4 (f : Key → Fact) :
    evaluate check_61d81efdf0f2_4 f = .opposed ↔ Opposed check_61d81efdf0f2_4 f :=
  opposed_iff _ _
example : probes check_61d81efdf0f2_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十三条（节选）　变更古树名木养护责任人的，应当重新签订养护责任书。
条件义务
-/
def check_61d81efdf0f2_13 : Clause := .duty "变更古树名木养护责任人的" "" "重新签订养护责任书"
theorem rule_61d81efdf0f2_13 (f : Key → Fact) :
    evaluate check_61d81efdf0f2_13 f = .opposed ↔ Opposed check_61d81efdf0f2_13 f :=
  opposed_iff _ _
example : probes check_61d81efdf0f2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十六条（节选）　未经市古树名木保护行政管理部门核实注销的，养护责任人不得擅自处理。
条件禁止
-/
def check_61d81efdf0f2_16 : Clause := .ban "未经市古树名木保护行政管理部门核实注销的" "养护责任人" "擅自处理"
theorem rule_61d81efdf0f2_16 (f : Key → Fact) :
    evaluate check_61d81efdf0f2_16 f = .opposed ↔ Opposed check_61d81efdf0f2_16 f :=
  opposed_iff _ _
example : probes check_61d81efdf0f2_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十三条（节选）　因科学研究、工程建设确需移植古树名木的，应当依照《陕西省古树名木保护条例》规定的程序办理审批手续。
条件义务
-/
def check_61d81efdf0f2_23 : Clause := .duty "因科学研究、工程建设确需移植古树名木的" "" "依照《陕西省古树名木保护条例》规定的程序办理审批手续"
theorem rule_61d81efdf0f2_23 (f : Key → Fact) :
    evaluate check_61d81efdf0f2_23 f = .opposed ↔ Opposed check_61d81efdf0f2_23 f :=
  opposed_iff _ _
example : probes check_61d81efdf0f2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十二条（节选）　标志说明、界桩和保护设施损坏的，应当及时修复。
条件义务
-/
def check_ae25c5f531da_12 : Clause := .duty "标志说明、界桩和保护设施损坏的" "" "及时修复"
theorem rule_ae25c5f531da_12 (f : Key → Fact) :
    evaluate check_ae25c5f531da_12 f = .opposed ↔ Opposed check_ae25c5f531da_12 f :=
  opposed_iff _ _
example : probes check_ae25c5f531da_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3c64ec771c33_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3c64ec771c33_30 (f : Key → Fact) :
    evaluate check_3c64ec771c33_30 f = .opposed ↔ Opposed check_3c64ec771c33_30 f :=
  opposed_iff _ _
example : probes check_3c64ec771c33_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十八条（节选）　对有关的专门委员会的重要审议意见或者常务委员会工作委员会的重要审查意见没有采纳的，应当向有关的专门委员会或者常务委员会工作委员会反馈。
条件义务
-/
def check_3c64ec771c33_38 : Clause := .duty "对有关的专门委员会的重要审议意见或者常务委员会工作委员会的重要审查意见没有采纳的" "" "向有关的专门委员会或者常务委员会工作委员会反馈"
theorem rule_3c64ec771c33_38 (f : Key → Fact) :
    evaluate check_3c64ec771c33_38 f = .opposed ↔ Opposed check_3c64ec771c33_38 f :=
  opposed_iff _ _
example : probes check_3c64ec771c33_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十二条（节选）　市地方性法规要求市人民政府或者其他有关行政机关对专门事项作出配套的具体规定的，市人民政府或者其他有关行政机关应当自市地方性法规施行之日起一年内作出。
条件义务
-/
def check_3c64ec771c33_62 : Clause := .duty "市地方性法规要求市人民政府或者其他有关行政机关对专门事项作出配套的具体规定的" "市人民政府或者其他有关行政机关" "自市地方性法规施行之日起一年内作出"
theorem rule_3c64ec771c33_62 (f : Key → Fact) :
    evaluate check_3c64ec771c33_62 f = .opposed ↔ Opposed check_3c64ec771c33_62 f :=
  opposed_iff _ _
example : probes check_3c64ec771c33_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十四条（节选）　涉及县级以上重点建设项目的，应当通知同级档案行政管理部门和城建档案馆参加。
条件义务
-/
def check_9c186aef0df5_24 : Clause := .duty "涉及县级以上重点建设项目的" "" "通知同级档案行政管理部门和城建档案馆参加"
theorem rule_9c186aef0df5_24 (f : Key → Fact) :
    evaluate check_9c186aef0df5_24 f = .opposed ↔ Opposed check_9c186aef0df5_24 f :=
  opposed_iff _ _
example : probes check_9c186aef0df5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十八条（节选）　因特殊原因需要延长限期的，应当经城建档案馆同意。
条件义务
-/
def check_9c186aef0df5_28 : Clause := .duty "因特殊原因需要延长限期的" "" "经城建档案馆同意"
theorem rule_9c186aef0df5_28 (f : Key → Fact) :
    evaluate check_9c186aef0df5_28 f = .opposed ↔ Opposed check_9c186aef0df5_28 f :=
  opposed_iff _ _
example : probes check_9c186aef0df5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十九条（节选）　修改控制性详细规划涉及城市、镇总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_c9ea1e6622f2_19 : Clause := .duty "修改控制性详细规划涉及城市、镇总体规划强制性内容的" "" "先修改总体规划"
theorem rule_c9ea1e6622f2_19 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_19 f = .opposed ↔ Opposed check_c9ea1e6622f2_19 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二十九条（节选）　确需变更的，应当向规划行政管理部门提出申请。
条件义务
-/
def check_c9ea1e6622f2_29 : Clause := .duty "确需变更的" "" "向规划行政管理部门提出申请"
theorem rule_c9ea1e6622f2_29 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_29 f = .opposed ↔ Opposed check_c9ea1e6622f2_29 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十五条（节选）　因变更给利害关系人合法权益造成损失的，应当依法给予补偿。
条件义务
-/
def check_c9ea1e6622f2_45 : Clause := .duty "因变更给利害关系人合法权益造成损失的" "" "依法给予补偿"
theorem rule_c9ea1e6622f2_45 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_45 f = .opposed ↔ Opposed check_c9ea1e6622f2_45 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十六条（节选）　因变更或者撤回规划许可给建设单位合法权益造成损害的，应当依法给予补偿。
条件义务
-/
def check_c9ea1e6622f2_46 : Clause := .duty "因变更或者撤回规划许可给建设单位合法权益造成损害的" "" "依法给予补偿"
theorem rule_c9ea1e6622f2_46 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_46 f = .opposed ↔ Opposed check_c9ea1e6622f2_46 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十六条（节选）　对单位处以五十万元以上罚款、对个人处以五万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_c9ea1e6622f2_76 : Clause := .duty "对单位处以五十万元以上罚款、对个人处以五万元以上罚款的" "" "告知当事人有要求举行听证的权利"
theorem rule_c9ea1e6622f2_76 (f : Key → Fact) :
    evaluate check_c9ea1e6622f2_76 f = .opposed ↔ Opposed check_c9ea1e6622f2_76 f :=
  opposed_iff _ _
example : probes check_c9ea1e6622f2_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十四条（节选）　新建、改建、扩建建设项目供水水压要求超过国家规定的公共供水水压标准的，建设单位应当自行建设二次供水设施。
条件义务
-/
def check_ae05c865e4a8_14 : Clause := .duty "新建、改建、扩建建设项目供水水压要求超过国家规定的公共供水水压标准的" "建设单位" "自行建设二次供水设施"
theorem rule_ae05c865e4a8_14 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_14 f = .opposed ↔ Opposed check_ae05c865e4a8_14 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_ae05c865e4a8_17 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_ae05c865e4a8_17 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_17 f = .opposed ↔ Opposed check_ae05c865e4a8_17 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十六条（节选）　城市公共供水价格低于合理成本的，应当按照法定程序调整价格或者由政府给予补贴。
条件义务
-/
def check_ae05c865e4a8_36 : Clause := .duty "城市公共供水价格低于合理成本的" "" "按照法定程序调整价格或者由政府给予补贴"
theorem rule_ae05c865e4a8_36 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_36 f = .opposed ↔ Opposed check_ae05c865e4a8_36 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十九条（节选）　用户发现水表损坏的，应当及时告知城市供水企业。
条件义务
-/
def check_ae05c865e4a8_39 : Clause := .duty "用户发现水表损坏的" "" "及时告知城市供水企业"
theorem rule_ae05c865e4a8_39 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_39 f = .opposed ↔ Opposed check_ae05c865e4a8_39 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第四十七条（节选）　不具备使用再生水条件的，应当采取循环用水、重复用水或者其他节水措施。
条件义务
-/
def check_ae05c865e4a8_47 : Clause := .duty "不具备使用再生水条件的" "" "采取循环用水、重复用水或者其他节水措施"
theorem rule_ae05c865e4a8_47 (f : Key → Fact) :
    evaluate check_ae05c865e4a8_47 f = .opposed ↔ Opposed check_ae05c865e4a8_47 f :=
  opposed_iff _ _
example : probes check_ae05c865e4a8_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十五条（节选）　设施破损的，设置单位应当及时维修更新。
条件义务
-/
def check_1ea097c8c981_15 : Clause := .duty "设施破损的" "设置单位" "及时维修更新"
theorem rule_1ea097c8c981_15 (f : Key → Fact) :
    evaluate check_1ea097c8c981_15 f = .opposed ↔ Opposed check_1ea097c8c981_15 f :=
  opposed_iff _ _
example : probes check_1ea097c8c981_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十六条（节选）　设施破损或者显示不全的，应当及时修复或更换。
条件义务
-/
def check_1ea097c8c981_16 : Clause := .duty "设施破损或者显示不全的" "" "及时修复或更换"
theorem rule_1ea097c8c981_16 (f : Key → Fact) :
    evaluate check_1ea097c8c981_16 f = .opposed ↔ Opposed check_1ea097c8c981_16 f :=
  opposed_iff _ _
example : probes check_1ea097c8c981_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十八条（节选）　运载砂石、泥土及其他散装物品或液体的，应当密闭、覆盖或者采取其他措施防止泄漏遗撒。
条件义务
-/
def check_1ea097c8c981_18 : Clause := .duty "运载砂石、泥土及其他散装物品或液体的" "" "密闭、覆盖或者采取其他措施防止泄漏遗撒"
theorem rule_1ea097c8c981_18 (f : Key → Fact) :
    evaluate check_1ea097c8c981_18 f = .opposed ↔ Opposed check_1ea097c8c981_18 f :=
  opposed_iff _ _
example : probes check_1ea097c8c981_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十五条（节选）　单位自行清运垃圾的，应当到城市管理部门办理清运倾倒手续。
条件义务
-/
def check_1ea097c8c981_35 : Clause := .duty "单位自行清运垃圾的" "" "到城市管理部门办理清运倾倒手续"
theorem rule_1ea097c8c981_35 (f : Key → Fact) :
    evaluate check_1ea097c8c981_35 f = .opposed ↔ Opposed check_1ea097c8c981_35 f :=
  opposed_iff _ _
example : probes check_1ea097c8c981_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四十五条（节选）　环境卫生设施竣工验收不合格的，不得投入使用。
条件禁止
-/
def check_1ea097c8c981_45 : Clause := .ban "环境卫生设施竣工验收不合格的" "" "投入使用"
theorem rule_1ea097c8c981_45 (f : Key → Fact) :
    evaluate check_1ea097c8c981_45 f = .opposed ↔ Opposed check_1ea097c8c981_45 f :=
  opposed_iff _ _
example : probes check_1ea097c8c981_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十七条（节选）　因自然灾害或者爆炸、火灾等事故造成一定区域内大量房屋受损的，市房屋使用安全行政主管部门应当组织房屋安全鉴定机构对受损房屋进行鉴定。
条件义务
-/
def check_6308d9e71cf0_27 : Clause := .duty "因自然灾害或者爆炸、火灾等事故造成一定区域内大量房屋受损的" "市房屋使用安全行政主管部门" "组织房屋安全鉴定机构对受损房屋进行鉴定"
theorem rule_6308d9e71cf0_27 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_27 f = .opposed ↔ Opposed check_6308d9e71cf0_27 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十七条（节选）　因自然灾害或者爆炸、火灾等事故造成房屋出现重大险情的，区县人民政府或者开发区管理委员会应当组织应急抢险。
条件义务
-/
def check_6308d9e71cf0_37 : Clause := .duty "因自然灾害或者爆炸、火灾等事故造成房屋出现重大险情的" "区县人民政府或者开发区管理委员会" "组织应急抢险"
theorem rule_6308d9e71cf0_37 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_37 f = .opposed ↔ Opposed check_6308d9e71cf0_37 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十七条（节选）　房屋出现险情的，物业服务企业或者其他管理人应当及时向区县房屋使用安全行政主管部门或者开发区管理委员会报告。
条件义务
-/
def check_6308d9e71cf0_47 : Clause := .duty "房屋出现险情的" "物业服务企业或者其他管理人" "及时向区县房屋使用安全行政主管部门或者开发区管理委员会报告"
theorem rule_6308d9e71cf0_47 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_47 f = .opposed ↔ Opposed check_6308d9e71cf0_47 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十八条（节选）　房屋出现险情的，应当及时向区县房屋使用安全行政主管部门或者开发区管理委员会报告。
条件义务
-/
def check_6308d9e71cf0_48 : Clause := .duty "房屋出现险情的" "" "及时向区县房屋使用安全行政主管部门或者开发区管理委员会报告"
theorem rule_6308d9e71cf0_48 (f : Key → Fact) :
    evaluate check_6308d9e71cf0_48 f = .opposed ↔ Opposed check_6308d9e71cf0_48 f :=
  opposed_iff _ _
example : probes check_6308d9e71cf0_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十八条（节选）　未按期交付或者交付的房屋不符合合同约定的，出租人应当承担违约责任。
条件义务
-/
def check_43c3ff0b4ddb_18 : Clause := .duty "未按期交付或者交付的房屋不符合合同约定的" "出租人" "承担违约责任"
theorem rule_43c3ff0b4ddb_18 (f : Key → Fact) :
    evaluate check_43c3ff0b4ddb_18 f = .opposed ↔ Opposed check_43c3ff0b4ddb_18 f :=
  opposed_iff _ _
example : probes check_43c3ff0b4ddb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十五条（节选）　新建城市供水管网的，应当同时建设再生水管网。
条件义务
-/
def check_c71cad8116bb_15 : Clause := .duty "新建城市供水管网的" "" "同时建设再生水管网"
theorem rule_c71cad8116bb_15 (f : Key → Fact) :
    evaluate check_c71cad8116bb_15 f = .opposed ↔ Opposed check_c71cad8116bb_15 f :=
  opposed_iff _ _
example : probes check_c71cad8116bb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十七条（节选）　单位具备再生水利用条件的，水行政主管部门应当将再生水用量纳入其计划用水和水量分配指标。
条件义务
-/
def check_c71cad8116bb_27 : Clause := .duty "单位具备再生水利用条件的" "水行政主管部门" "将再生水用量纳入其计划用水和水量分配指标"
theorem rule_c71cad8116bb_27 (f : Key → Fact) :
    evaluate check_c71cad8116bb_27 f = .opposed ↔ Opposed check_c71cad8116bb_27 f :=
  opposed_iff _ _
example : probes check_c71cad8116bb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第十二条（节选）　因城管执法需要制定、修改或者废止本市地方性法规、政府规章的，市城管执法部门应当书面建议有关机关按照法定程序进行。
条件义务
-/
def check_48651fa8bb4e_12 : Clause := .duty "因城管执法需要制定、修改或者废止本市地方性法规、政府规章的" "市城管执法部门" "书面建议有关机关按照法定程序进行"
theorem rule_48651fa8bb4e_12 (f : Key → Fact) :
    evaluate check_48651fa8bb4e_12 f = .opposed ↔ Opposed check_48651fa8bb4e_12 f :=
  opposed_iff _ _
example : probes check_48651fa8bb4e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第十八条（节选）　证据持有人拒绝签名或者接收的，执法人员应当在先行登记保存证据清单上注明。
条件义务
-/
def check_48651fa8bb4e_18 : Clause := .duty "证据持有人拒绝签名或者接收的" "执法人员" "在先行登记保存证据清单上注明"
theorem rule_48651fa8bb4e_18 (f : Key → Fact) :
    evaluate check_48651fa8bb4e_18 f = .opposed ↔ Opposed check_48651fa8bb4e_18 f :=
  opposed_iff _ _
example : probes check_48651fa8bb4e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十条（节选）　持有人拒绝签名或者接收的，执法人员应当在查封、扣押清单上注明。
条件义务
-/
def check_48651fa8bb4e_20 : Clause := .duty "持有人拒绝签名或者接收的" "执法人员" "在查封、扣押清单上注明"
theorem rule_48651fa8bb4e_20 (f : Key → Fact) :
    evaluate check_48651fa8bb4e_20 f = .opposed ↔ Opposed check_48651fa8bb4e_20 f :=
  opposed_iff _ _
example : probes check_48651fa8bb4e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十三条（节选）　当事人提出的事实、理由或者证据成立的，城管执法部门应当采纳。
条件义务
-/
def check_48651fa8bb4e_23 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "城管执法部门" "采纳"
theorem rule_48651fa8bb4e_23 (f : Key → Fact) :
    evaluate check_48651fa8bb4e_23 f = .opposed ↔ Opposed check_48651fa8bb4e_23 f :=
  opposed_iff _ _
example : probes check_48651fa8bb4e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三十五条（节选）　上级城管执法部门发现下级城管执法部门行政行为不当或者违法的，应当责令改正。
条件义务
-/
def check_48651fa8bb4e_35 : Clause := .duty "上级城管执法部门发现下级城管执法部门行政行为不当或者违法的" "" "责令改正"
theorem rule_48651fa8bb4e_35 (f : Key → Fact) :
    evaluate check_48651fa8bb4e_35 f = .opposed ↔ Opposed check_48651fa8bb4e_35 f :=
  opposed_iff _ _
example : probes check_48651fa8bb4e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第十二条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_b6800c02fabb_12 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_b6800c02fabb_12 (f : Key → Fact) :
    evaluate check_b6800c02fabb_12 f = .opposed ↔ Opposed check_b6800c02fabb_12 f :=
  opposed_iff _ _
example : probes check_b6800c02fabb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第三十四条（节选）　无法补栽的，应当采取经批准的砍伐申请明确的补救措施。
条件义务
-/
def check_b6800c02fabb_34 : Clause := .duty "无法补栽的" "" "采取经批准的砍伐申请明确的补救措施"
theorem rule_b6800c02fabb_34 (f : Key → Fact) :
    evaluate check_b6800c02fabb_34 f = .opposed ↔ Opposed check_b6800c02fabb_34 f :=
  opposed_iff _ _
example : probes check_b6800c02fabb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十六条（节选）　城市轨道交通建设需要使用供电、供水、排水、供热、供气、通信管线和人防工程及其他建筑物、构筑物等工程档案资料的，相关行政管理部门、产权单位应当提供。
条件义务
-/
def check_8b2372de0ece_16 : Clause := .duty "城市轨道交通建设需要使用供电、供水、排水、供热、供气、通信管线和人防工程及其他建筑物、构筑物等工程档案资料的" "相关行政管理部门、产权单位" "提供"
theorem rule_8b2372de0ece_16 (f : Key → Fact) :
    evaluate check_8b2372de0ece_16 f = .opposed ↔ Opposed check_8b2372de0ece_16 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十八条（节选）　城市轨道交通建设需要临时占用地下、地表、地上空间的，有关单位和个人应当提供必要的便利。
条件义务
-/
def check_8b2372de0ece_18 : Clause := .duty "城市轨道交通建设需要临时占用地下、地表、地上空间的" "有关单位和个人" "提供必要的便利"
theorem rule_8b2372de0ece_18 (f : Key → Fact) :
    evaluate check_8b2372de0ece_18 f = .opposed ↔ Opposed check_8b2372de0ece_18 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十一条（节选）　检查维护管线需要城市轨道交通经营单位配合的，城市轨道交通经营单位应当提供便利。
条件义务
-/
def check_8b2372de0ece_31 : Clause := .duty "检查维护管线需要城市轨道交通经营单位配合的" "城市轨道交通经营单位" "提供便利"
theorem rule_8b2372de0ece_31 (f : Key → Fact) :
    evaluate check_8b2372de0ece_31 f = .opposed ↔ Opposed check_8b2372de0ece_31 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十一条（节选）　城市轨道交通因故不能正常运行的，应当按照原票价退还票款。
条件义务
-/
def check_8b2372de0ece_41 : Clause := .duty "城市轨道交通因故不能正常运行的" "" "按照原票价退还票款"
theorem rule_8b2372de0ece_41 (f : Key → Fact) :
    evaluate check_8b2372de0ece_41 f = .opposed ↔ Opposed check_8b2372de0ece_41 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十五条（节选）　因节假日、大型群众活动等原因造成客流量上升的，城市轨道交通经营单位应当合理增加运力。
条件义务
-/
def check_8b2372de0ece_55 : Clause := .duty "因节假日、大型群众活动等原因造成客流量上升的" "城市轨道交通经营单位" "合理增加运力"
theorem rule_8b2372de0ece_55 (f : Key → Fact) :
    evaluate check_8b2372de0ece_55 f = .opposed ↔ Opposed check_8b2372de0ece_55 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十七条（节选）　对单位处三万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_8b2372de0ece_67 : Clause := .duty "对单位处三万元以上罚款的" "" "告知当事人有要求举行听证的权利"
theorem rule_8b2372de0ece_67 (f : Key → Fact) :
    evaluate check_8b2372de0ece_67 f = .opposed ↔ Opposed check_8b2372de0ece_67 f :=
  opposed_iff _ _
example : probes check_8b2372de0ece_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十七条（节选）　市生态环境主管部门应当督促该区域所在地的区县人民政府、开发区管理委员会采取措施落实有关要求，并对整改情况进行监督检查。
并列义务
-/
def check_cb6296618fdc_17 : Clause := .both "市生态环境主管部门" "督促该区域所在地的区县人民政府、开发区管理委员会采取措施落实有关要求" "对整改情况进行监督检查"
theorem rule_cb6296618fdc_17 (f : Key → Fact) :
    evaluate check_cb6296618fdc_17 f = .opposed ↔ Opposed check_cb6296618fdc_17 f :=
  opposed_iff _ _
example : probes check_cb6296618fdc_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第三十九条（节选）　区县人民政府和开发区管理委员会应当根据煤炭消费总量控制方案制定煤炭削减和清洁能源改造计划，并组织实施。
并列义务
-/
def check_cb6296618fdc_39 : Clause := .both "区县人民政府和开发区管理委员会" "根据煤炭消费总量控制方案制定煤炭削减和清洁能源改造计划" "组织实施"
theorem rule_cb6296618fdc_39 (f : Key → Fact) :
    evaluate check_cb6296618fdc_39 f = .opposed ↔ Opposed check_cb6296618fdc_39 f :=
  opposed_iff _ _
example : probes check_cb6296618fdc_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第五条（节选）　政府及其相关部门应当依照清单履行消防安全责任，并加强协同联动。
并列义务
-/
def check_077758eb21d3_5 : Clause := .both "政府及其相关部门" "依照清单履行消防安全责任" "加强协同联动"
theorem rule_077758eb21d3_5 (f : Key → Fact) :
    evaluate check_077758eb21d3_5 f = .opposed ↔ Opposed check_077758eb21d3_5 f :=
  opposed_iff _ _
example : probes check_077758eb21d3_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十条（节选）　使用瓶装液化石油气的，应当使用符合标准的气瓶。
条件义务
-/
def check_077758eb21d3_10 : Clause := .duty "使用瓶装液化石油气的" "" "使用符合标准的气瓶"
theorem rule_077758eb21d3_10 (f : Key → Fact) :
    evaluate check_077758eb21d3_10 f = .opposed ↔ Opposed check_077758eb21d3_10 f :=
  opposed_iff _ _
example : probes check_077758eb21d3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十九条（节选）　新建、改建、扩建城市道路、桥涵依法需要办理施工许可的，建设单位应当申请办理市政工程设施施工许可证。
条件义务
-/
def check_138cc67b1861_19 : Clause := .duty "新建、改建、扩建城市道路、桥涵依法需要办理施工许可的" "建设单位" "申请办理市政工程设施施工许可证"
theorem rule_138cc67b1861_19 (f : Key → Fact) :
    evaluate check_138cc67b1861_19 f = .opposed ↔ Opposed check_138cc67b1861_19 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十三条（节选）　缩小、缩短或者停止占用的，应当根据具体情况退还部分城市道路占用费。
条件义务
-/
def check_138cc67b1861_23 : Clause := .duty "缩小、缩短或者停止占用的" "" "根据具体情况退还部分城市道路占用费"
theorem rule_138cc67b1861_23 (f : Key → Fact) :
    evaluate check_138cc67b1861_23 f = .opposed ↔ Opposed check_138cc67b1861_23 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十六条（节选）　依附于城市道路建设各种管线设施的，应当经市政工程设施管理部门批准。
条件义务
-/
def check_138cc67b1861_26 : Clause := .duty "依附于城市道路建设各种管线设施的" "" "经市政工程设施管理部门批准"
theorem rule_138cc67b1861_26 (f : Key → Fact) :
    evaluate check_138cc67b1861_26 f = .opposed ↔ Opposed check_138cc67b1861_26 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十八条（节选）　设施缺失或者损坏的，产权单位应当及时补缺或者修复。
条件义务
-/
def check_138cc67b1861_28 : Clause := .duty "设施缺失或者损坏的" "产权单位" "及时补缺或者修复"
theorem rule_138cc67b1861_28 (f : Key → Fact) :
    evaluate check_138cc67b1861_28 f = .opposed ↔ Opposed check_138cc67b1861_28 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十一条（节选）　城市排水、防洪设施堵塞或者损坏的，市政工程设施管理部门应当在发现或者接到报告后立即组织疏通或者抢修。
条件义务
-/
def check_138cc67b1861_41 : Clause := .duty "城市排水、防洪设施堵塞或者损坏的" "市政工程设施管理部门" "在发现或者接到报告后立即组织疏通或者抢修"
theorem rule_138cc67b1861_41 (f : Key → Fact) :
    evaluate check_138cc67b1861_41 f = .opposed ↔ Opposed check_138cc67b1861_41 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第五十二条（节选）　因工程建设或者其他原因需要移动城市照明设施、接用路灯电源或者占用路灯线杆的，应当经市政工程设施管理部门同意。
条件义务
-/
def check_138cc67b1861_52 : Clause := .duty "因工程建设或者其他原因需要移动城市照明设施、接用路灯电源或者占用路灯线杆的" "" "经市政工程设施管理部门同意"
theorem rule_138cc67b1861_52 (f : Key → Fact) :
    evaluate check_138cc67b1861_52 f = .opposed ↔ Opposed check_138cc67b1861_52 f :=
  opposed_iff _ _
example : probes check_138cc67b1861_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十三条（节选）　因抢险、救灾等特殊情况需要紧急施工排放建筑垃圾的，施工单位应当在险情、灾情消除后二十四小时内书面报告所在区县城市管理部门。
条件义务
-/
def check_d115a318d2bd_13 : Clause := .duty "因抢险、救灾等特殊情况需要紧急施工排放建筑垃圾的" "施工单位" "在险情、灾情消除后二十四小时内书面报告所在区县城市管理部门"
theorem rule_d115a318d2bd_13 (f : Key → Fact) :
    evaluate check_d115a318d2bd_13 f = .opposed ↔ Opposed check_d115a318d2bd_13 f :=
  opposed_iff _ _
example : probes check_d115a318d2bd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十二条（节选）　运输建筑垃圾造成道路及环境污染的，责任人应当立即清除污染。
条件义务
-/
def check_d115a318d2bd_22 : Clause := .duty "运输建筑垃圾造成道路及环境污染的" "责任人" "立即清除污染"
theorem rule_d115a318d2bd_22 (f : Key → Fact) :
    evaluate check_d115a318d2bd_22 f = .opposed ↔ Opposed check_d115a318d2bd_22 f :=
  opposed_iff _ _
example : probes check_d115a318d2bd_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第四十一条（节选）　建筑垃圾排放人、运输人和消纳人提出的变更申请符合法定条件的，原行政许可机关应当在受理申请之日起五个工作日内依法办理变更手续。
条件义务
-/
def check_d115a318d2bd_41 : Clause := .duty "建筑垃圾排放人、运输人和消纳人提出的变更申请符合法定条件的" "原行政许可机关" "在受理申请之日起五个工作日内依法办理变更手续"
theorem rule_d115a318d2bd_41 (f : Key → Fact) :
    evaluate check_d115a318d2bd_41 f = .opposed ↔ Opposed check_d115a318d2bd_41 f :=
  opposed_iff _ _
example : probes check_d115a318d2bd_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第四十九条（节选）　投诉举报内容属其他部门管理的，应当及时转交相关部门查处。
条件义务
-/
def check_d115a318d2bd_49 : Clause := .duty "投诉举报内容属其他部门管理的" "" "及时转交相关部门查处"
theorem rule_d115a318d2bd_49 (f : Key → Fact) :
    evaluate check_d115a318d2bd_49 f = .opposed ↔ Opposed check_d115a318d2bd_49 f :=
  opposed_iff _ _
example : probes check_d115a318d2bd_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第八条（节选）　建筑装饰装修活动依法需要具备相应资质的，应当取得相应资质。
条件义务
-/
def check_f4013dba9c85_8 : Clause := .duty "建筑装饰装修活动依法需要具备相应资质的" "" "取得相应资质"
theorem rule_f4013dba9c85_8 (f : Key → Fact) :
    evaluate check_f4013dba9c85_8 f = .opposed ↔ Opposed check_f4013dba9c85_8 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十五条（节选）　建筑装饰装修活动变动建筑主体或者承重结构的，建设单位应当在施工前委托原设计单位或者具有相应资质等级的设计单位提出设计方案。
条件义务
-/
def check_f4013dba9c85_15 : Clause := .duty "建筑装饰装修活动变动建筑主体或者承重结构的" "建设单位" "在施工前委托原设计单位或者具有相应资质等级的设计单位提出设计方案"
theorem rule_f4013dba9c85_15 (f : Key → Fact) :
    evaluate check_f4013dba9c85_15 f = .opposed ↔ Opposed check_f4013dba9c85_15 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第二十条（节选）　公共建筑装饰装修工程需要依法办理施工许可的，建设单位应当申请领取施工许可证。
条件义务
-/
def check_f4013dba9c85_20 : Clause := .duty "公共建筑装饰装修工程需要依法办理施工许可的" "建设单位" "申请领取施工许可证"
theorem rule_f4013dba9c85_20 (f : Key → Fact) :
    evaluate check_f4013dba9c85_20 f = .opposed ↔ Opposed check_f4013dba9c85_20 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第二十一条（节选）　对于资料不全的，应当一次性告知建设单位需要补全的全部内容。
条件义务
-/
def check_f4013dba9c85_21 : Clause := .duty "对于资料不全的" "" "一次性告知建设单位需要补全的全部内容"
theorem rule_f4013dba9c85_21 (f : Key → Fact) :
    evaluate check_f4013dba9c85_21 f = .opposed ↔ Opposed check_f4013dba9c85_21 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第二十九条（节选）　检测不合格的，不得交付使用。
条件禁止
-/
def check_f4013dba9c85_29 : Clause := .ban "检测不合格的" "" "交付使用"
theorem rule_f4013dba9c85_29 (f : Key → Fact) :
    evaluate check_f4013dba9c85_29 f = .opposed ↔ Opposed check_f4013dba9c85_29 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十五条（节选）　未经检验或者检验不合格的，不得使用。
条件禁止
-/
def check_f4013dba9c85_45 : Clause := .ban "未经检验或者检验不合格的" "" "使用"
theorem rule_f4013dba9c85_45 (f : Key → Fact) :
    evaluate check_f4013dba9c85_45 f = .opposed ↔ Opposed check_f4013dba9c85_45 f :=
  opposed_iff _ _
example : probes check_f4013dba9c85_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十条（节选）　香港、澳门、台湾地区和外国的建设工程勘察、设计机构在本市承接建设工程勘察、设计业务的，应当符合国家有关规定。
条件义务
-/
def check_09679902a487_10 : Clause := .duty "香港、澳门、台湾地区和外国的建设工程勘察、设计机构在本市承接建设工程勘察、设计业务的" "" "符合国家有关规定"
theorem rule_09679902a487_10 (f : Key → Fact) :
    evaluate check_09679902a487_10 f = .opposed ↔ Opposed check_09679902a487_10 f :=
  opposed_iff _ _
example : probes check_09679902a487_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十八条（节选）　确需修改的，应当由原建设工程勘察、设计单位负责修改。
条件义务
-/
def check_09679902a487_28 : Clause := .duty "确需修改的" "" "由原建设工程勘察、设计单位负责修改"
theorem rule_09679902a487_28 (f : Key → Fact) :
    evaluate check_09679902a487_28 f = .opposed ↔ Opposed check_09679902a487_28 f :=
  opposed_iff _ _
example : probes check_09679902a487_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十六条（节选）　以国有资产出资的，应当按照国家有关国有资产管理的规定办理。
条件义务
-/
def check_55d766e71e23_16 : Clause := .duty "以国有资产出资的" "" "按照国家有关国有资产管理的规定办理"
theorem rule_55d766e71e23_16 (f : Key → Fact) :
    evaluate check_55d766e71e23_16 f = .opposed ↔ Opposed check_55d766e71e23_16 f :=
  opposed_iff _ _
example : probes check_55d766e71e23_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十条（节选）　在建筑物、构筑物上运送散装物料、建筑垃圾的，应当采用密闭方式运输。
条件义务
-/
def check_725e4391ea74_20 : Clause := .duty "在建筑物、构筑物上运送散装物料、建筑垃圾的" "" "采用密闭方式运输"
theorem rule_725e4391ea74_20 (f : Key → Fact) :
    evaluate check_725e4391ea74_20 f = .opposed ↔ Opposed check_725e4391ea74_20 f :=
  opposed_iff _ _
example : probes check_725e4391ea74_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十条（节选）　不具备采取相应措施条件的，应当报请城市管理综合执法主管部门批准。
条件义务
-/
def check_725e4391ea74_30 : Clause := .duty "不具备采取相应措施条件的" "" "报请城市管理综合执法主管部门批准"
theorem rule_725e4391ea74_30 (f : Key → Fact) :
    evaluate check_725e4391ea74_30 f = .opposed ↔ Opposed check_725e4391ea74_30 f :=
  opposed_iff _ _
example : probes check_725e4391ea74_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十四条（节选）　改革创新需要制定、修改或者废止西安市地方性法规和市人民政府规章的，应当提请制定机关按照法定程序进行。
条件义务
-/
def check_9d14d03d1de7_14 : Clause := .duty "改革创新需要制定、修改或者废止西安市地方性法规和市人民政府规章的" "" "提请制定机关按照法定程序进行"
theorem rule_9d14d03d1de7_14 (f : Key → Fact) :
    evaluate check_9d14d03d1de7_14 f = .opposed ↔ Opposed check_9d14d03d1de7_14 f :=
  opposed_iff _ _
example : probes check_9d14d03d1de7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十九条（节选）　有关人员在改革创新工作中做出突出贡献的，应当作为其晋升职务、级别的重要依据。
条件义务
-/
def check_9d14d03d1de7_19 : Clause := .duty "有关人员在改革创新工作中做出突出贡献的" "" "作为其晋升职务、级别的重要依据"
theorem rule_9d14d03d1de7_19 (f : Key → Fact) :
    evaluate check_9d14d03d1de7_19 f = .opposed ↔ Opposed check_9d14d03d1de7_19 f :=
  opposed_iff _ _
example : probes check_9d14d03d1de7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十一条（节选）　因抢险、抢修等其他特殊原因确需使用袋装水泥或者在施工现场搅拌的，施工单位应当及时向建设行政管理部门报告。
条件义务
-/
def check_dda4074896c1_11 : Clause := .duty "因抢险、抢修等其他特殊原因确需使用袋装水泥或者在施工现场搅拌的" "施工单位" "及时向建设行政管理部门报告"
theorem rule_dda4074896c1_11 (f : Key → Fact) :
    evaluate check_dda4074896c1_11 f = .opposed ↔ Opposed check_dda4074896c1_11 f :=
  opposed_iff _ _
example : probes check_dda4074896c1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十四条（节选）　利用文物古迹、历史名胜、历史文化街区、工业遗产等人文资源开发旅游项目的，应当保持传统格局、历史风貌和地方特色。
条件义务
-/
def check_14146639e4df_14 : Clause := .duty "利用文物古迹、历史名胜、历史文化街区、工业遗产等人文资源开发旅游项目的" "" "保持传统格局、历史风貌和地方特色"
theorem rule_14146639e4df_14 (f : Key → Fact) :
    evaluate check_14146639e4df_14 f = .opposed ↔ Opposed check_14146639e4df_14 f :=
  opposed_iff _ _
example : probes check_14146639e4df_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十六条（节选）　通过网络经营旅行社业务的，应当在其网站主页的醒目位置标明旅行社名称、法定代表人、许可证编号、业务经营范围和地址等旅行社业务经营许可证信息。
条件义务
-/
def check_14146639e4df_36 : Clause := .duty "通过网络经营旅行社业务的" "" "在其网站主页的醒目位置标明旅行社名称、法定代表人、许可证编号、业务经营范围和地址等旅行社业务经营许可证信息"
theorem rule_14146639e4df_36 (f : Key → Fact) :
    evaluate check_14146639e4df_36 f = .opposed ↔ Opposed check_14146639e4df_36 f :=
  opposed_iff _ _
example : probes check_14146639e4df_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十五条（节选）　涉及改变土地用途的，应当依法办理用地审批手续。
条件义务
-/
def check_14146639e4df_55 : Clause := .duty "涉及改变土地用途的" "" "依法办理用地审批手续"
theorem rule_14146639e4df_55 (f : Key → Fact) :
    evaluate check_14146639e4df_55 f = .opposed ↔ Opposed check_14146639e4df_55 f :=
  opposed_iff _ _
example : probes check_14146639e4df_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十三条（节选）　向社会购买运营、维护和管理服务的，应当按照政府采购的程序、方式及其他要求选择停车场经营单位。
条件义务
-/
def check_e298ba20766e_33 : Clause := .duty "向社会购买运营、维护和管理服务的" "" "按照政府采购的程序、方式及其他要求选择停车场经营单位"
theorem rule_e298ba20766e_33 (f : Key → Fact) :
    evaluate check_e298ba20766e_33 f = .opposed ↔ Opposed check_e298ba20766e_33 f :=
  opposed_iff _ _
example : probes check_e298ba20766e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十条（节选）　接到投诉举报的有关部门应当依法及时处理，并将处理结果反馈投诉举报人。
并列义务
-/
def check_ae33cec9d551_10 : Clause := .both "接到投诉举报的有关部门" "依法及时处理" "将处理结果反馈投诉举报人"
theorem rule_ae33cec9d551_10 (f : Key → Fact) :
    evaluate check_ae33cec9d551_10 f = .opposed ↔ Opposed check_ae33cec9d551_10 f :=
  opposed_iff _ _
example : probes check_ae33cec9d551_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十三条（节选）　机动车达到报废条件的，其所有人应当将机动车交售给报废汽车回收拆解企业。
条件义务
-/
def check_ae33cec9d551_33 : Clause := .duty "机动车达到报废条件的" "其所有人" "将机动车交售给报废汽车回收拆解企业"
theorem rule_ae33cec9d551_33 (f : Key → Fact) :
    evaluate check_ae33cec9d551_33 f = .opposed ↔ Opposed check_ae33cec9d551_33 f :=
  opposed_iff _ _
example : probes check_ae33cec9d551_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十二条（节选）　非道路移动机械的污染物排放不符合标准的，应当限期治理并复检。
条件义务
-/
def check_ae33cec9d551_42 : Clause := .duty "非道路移动机械的污染物排放不符合标准的" "" "限期治理并复检"
theorem rule_ae33cec9d551_42 (f : Key → Fact) :
    evaluate check_ae33cec9d551_42 f = .opposed ↔ Opposed check_ae33cec9d551_42 f :=
  opposed_iff _ _
example : probes check_ae33cec9d551_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十五条（节选）　在文物古迹、风景名胜、饮用水源及公共设施保护范围内进行建设的，应当符合国家有关法律法规的规定。
条件义务
-/
def check_d93acc19c5bc_15 : Clause := .duty "在文物古迹、风景名胜、饮用水源及公共设施保护范围内进行建设的" "" "符合国家有关法律法规的规定"
theorem rule_d93acc19c5bc_15 (f : Key → Fact) :
    evaluate check_d93acc19c5bc_15 f = .opposed ↔ Opposed check_d93acc19c5bc_15 f :=
  opposed_iff _ _
example : probes check_d93acc19c5bc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十二条（节选）　由村民自行组织施工的，村民个人应当对工程质量和施工安全负责。
条件义务
-/
def check_d93acc19c5bc_32 : Clause := .duty "由村民自行组织施工的" "村民个人" "对工程质量和施工安全负责"
theorem rule_d93acc19c5bc_32 (f : Key → Fact) :
    evaluate check_d93acc19c5bc_32 f = .opposed ↔ Opposed check_d93acc19c5bc_32 f :=
  opposed_iff _ _
example : probes check_d93acc19c5bc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十九条（节选）　特殊情况需要延长移交期限的，应当征得市、区县档案主管部门同意。
条件义务
-/
def check_99e3e5a0c876_19 : Clause := .duty "特殊情况需要延长移交期限的" "" "征得市、区县档案主管部门同意"
theorem rule_99e3e5a0c876_19 (f : Key → Fact) :
    evaluate check_99e3e5a0c876_19 f = .opposed ↔ Opposed check_99e3e5a0c876_19 f :=
  opposed_iff _ _
example : probes check_99e3e5a0c876_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十三条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准。
条件义务
-/
def check_13c7196527c7_43 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖废水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉水质标准"
theorem rule_13c7196527c7_43 (f : Key → Fact) :
    evaluate check_13c7196527c7_43 f = .opposed ↔ Opposed check_13c7196527c7_43 f :=
  opposed_iff _ _
example : probes check_13c7196527c7_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第六条（节选）　各级人民政府应当将流动人口计划生育工作纳入人口与计划生育目标管理责任制，并按照分级管理、分级负担的原则将流动人口计划生育管理服务经费按户籍人口人均经费的同等投入标准纳入同级财政预算。
并列义务
-/
def check_4c967de3368c_6 : Clause := .both "各级人民政府" "将流动人口计划生育工作纳入人口与计划生育目标管理责任制" "按照分级管理、分级负担的原则将流动人口计划生育管理服务经费按户籍人口人均经费的同等投入标准纳入同级财政预算"
theorem rule_4c967de3368c_6 (f : Key → Fact) :
    evaluate check_4c967de3368c_6 f = .opposed ↔ Opposed check_4c967de3368c_6 f :=
  opposed_iff _ _
example : probes check_4c967de3368c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十条（节选）　节育措施失败的，应当及时采取补救措施。
条件义务
-/
def check_4c967de3368c_20 : Clause := .duty "节育措施失败的" "" "及时采取补救措施"
theorem rule_4c967de3368c_20 (f : Key → Fact) :
    evaluate check_4c967de3368c_20 f = .opposed ↔ Opposed check_4c967de3368c_20 f :=
  opposed_iff _ _
example : probes check_4c967de3368c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十五条（节选）　流动人口在现居住地生育第一个子女的，应当在怀孕三个月内持相关证明材料到现居住地镇人民政府或者街道办事处进行生育登记。
条件义务
-/
def check_4c967de3368c_25 : Clause := .duty "流动人口在现居住地生育第一个子女的" "" "在怀孕三个月内持相关证明材料到现居住地镇人民政府或者街道办事处进行生育登记"
theorem rule_4c967de3368c_25 (f : Key → Fact) :
    evaluate check_4c967de3368c_25 f = .opposed ↔ Opposed check_4c967de3368c_25 f :=
  opposed_iff _ _
example : probes check_4c967de3368c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十四条（节选）　有关部门编制专项规划涉及湿地的，应当事先征求同级湿地保护行政主管部门的意见。
条件义务
-/
def check_216763adea20_14 : Clause := .duty "有关部门编制专项规划涉及湿地的" "" "事先征求同级湿地保护行政主管部门的意见"
theorem rule_216763adea20_14 (f : Key → Fact) :
    evaluate check_216763adea20_14 f = .opposed ↔ Opposed check_216763adea20_14 f :=
  opposed_iff _ _
example : probes check_216763adea20_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十六条（节选）　确需修改的，应当按照原编制程序报批、备案和公布。
条件义务
-/
def check_216763adea20_16 : Clause := .duty "确需修改的" "" "按照原编制程序报批、备案和公布"
theorem rule_216763adea20_16 (f : Key → Fact) :
    evaluate check_216763adea20_16 f = .opposed ↔ Opposed check_216763adea20_16 f :=
  opposed_iff _ _
example : probes check_216763adea20_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二十八条（节选）　市、区县燃气行政主管部门和开发区管理委员会应当会同相关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
并列义务
-/
def check_4e370f67cd8c_28 : Clause := .both "市、区县燃气行政主管部门和开发区管理委员会" "会同相关部门按照国家有关标准和规定划定燃气设施保护范围" "向社会公布"
theorem rule_4e370f67cd8c_28 (f : Key → Fact) :
    evaluate check_4e370f67cd8c_28 f = .opposed ↔ Opposed check_4e370f67cd8c_28 f :=
  opposed_iff _ _
example : probes check_4e370f67cd8c_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第三十四条（节选）　在本市经营燃气燃烧器具的，应当设立安装维修售后服务企业或者委托有资质的安装维修企业承担安装维修工作。
条件义务
-/
def check_4e370f67cd8c_34 : Clause := .duty "在本市经营燃气燃烧器具的" "" "设立安装维修售后服务企业或者委托有资质的安装维修企业承担安装维修工作"
theorem rule_4e370f67cd8c_34 (f : Key → Fact) :
    evaluate check_4e370f67cd8c_34 f = .opposed ↔ Opposed check_4e370f67cd8c_34 f :=
  opposed_iff _ _
example : probes check_4e370f67cd8c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十七条（节选）　业主代表因故不能参加业主大会会议的，其所代表的业主应当另外推选一名业主代表参加。
条件义务
-/
def check_299bd6a0a564_17 : Clause := .duty "业主代表因故不能参加业主大会会议的" "其所代表的业主" "另外推选一名业主代表参加"
theorem rule_299bd6a0a564_17 (f : Key → Fact) :
    evaluate check_299bd6a0a564_17 f = .opposed ↔ Opposed check_299bd6a0a564_17 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三十一条（节选）　业主委员会任期届满未完成换届选举的，物业所在地街道办事处、镇人民政府或者开发区管理委员会应当组织换届选举。
条件义务
-/
def check_299bd6a0a564_31 : Clause := .duty "业主委员会任期届满未完成换届选举的" "物业所在地街道办事处、镇人民政府或者开发区管理委员会" "组织换届选举"
theorem rule_299bd6a0a564_31 (f : Key → Fact) :
    evaluate check_299bd6a0a564_31 f = .opposed ↔ Opposed check_299bd6a0a564_31 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十六条（节选）　影响消防、避险、燃气、电梯以及其他共用设施设备使用的，不得划分为独立的物业管理区域。
条件禁止
-/
def check_299bd6a0a564_46 : Clause := .ban "影响消防、避险、燃气、电梯以及其他共用设施设备使用的" "" "划分为独立的物业管理区域"
theorem rule_299bd6a0a564_46 (f : Key → Fact) :
    evaluate check_299bd6a0a564_46 f = .opposed ↔ Opposed check_299bd6a0a564_46 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第五十四条（节选）　复验仍与竣工验收资料不符的，不得承接。
条件禁止
-/
def check_299bd6a0a564_54 : Clause := .ban "复验仍与竣工验收资料不符的" "" "承接"
theorem rule_299bd6a0a564_54 (f : Key → Fact) :
    evaluate check_299bd6a0a564_54 f = .opposed ↔ Opposed check_299bd6a0a564_54 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十二条（节选）　因维护保养不当等原因导致电梯、锅炉、消防、监控安防等共用设施设备无法正常使用的，物业服务企业应当修复并承担相应责任。
条件义务
-/
def check_299bd6a0a564_72 : Clause := .duty "因维护保养不当等原因导致电梯、锅炉、消防、监控安防等共用设施设备无法正常使用的" "物业服务企业" "修复并承担相应责任"
theorem rule_299bd6a0a564_72 (f : Key → Fact) :
    evaluate check_299bd6a0a564_72 f = .opposed ↔ Opposed check_299bd6a0a564_72 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第八十二条（节选）　业主对汽车停放有保管要求的，应当与物业服务企业另行签订保管服务合同。
条件义务
-/
def check_299bd6a0a564_82 : Clause := .duty "业主对汽车停放有保管要求的" "" "与物业服务企业另行签订保管服务合同"
theorem rule_299bd6a0a564_82 (f : Key → Fact) :
    evaluate check_299bd6a0a564_82 f = .opposed ↔ Opposed check_299bd6a0a564_82 f :=
  opposed_iff _ _
example : probes check_299bd6a0a564_82 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第十八条（节选）　特种行业经营者及其从业人员对在经营场所内、经营活动中发现有涉嫌违法犯罪活动及公安机关通报协查的人员、物品的，应当立即向公安机关报告。
条件义务
-/
def check_89ac5b2ca3da_18 : Clause := .duty "特种行业经营者及其从业人员对在经营场所内、经营活动中发现有涉嫌违法犯罪活动及公安机关通报协查的人员、物品的" "" "立即向公安机关报告"
theorem rule_89ac5b2ca3da_18 (f : Key → Fact) :
    evaluate check_89ac5b2ca3da_18 f = .opposed ↔ Opposed check_89ac5b2ca3da_18 f :=
  opposed_iff _ _
example : probes check_89ac5b2ca3da_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第三十二条（节选）　旅馆业经营者营业执照或者相关行政许可证件依法被吊销的，公安机关应当注销《特种行业许可证》。
条件义务
-/
def check_89ac5b2ca3da_32 : Clause := .duty "旅馆业经营者营业执照或者相关行政许可证件依法被吊销的" "公安机关" "注销《特种行业许可证》"
theorem rule_89ac5b2ca3da_32 (f : Key → Fact) :
    evaluate check_89ac5b2ca3da_32 f = .opposed ↔ Opposed check_89ac5b2ca3da_32 f :=
  opposed_iff _ _
example : probes check_89ac5b2ca3da_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第二十四条（节选）　在建筑施工过程中向周围环境排放噪声的，应当符合国家规定的建筑施工场界环境噪声排放标准。
条件义务
-/
def check_0ca721803c3d_24 : Clause := .duty "在建筑施工过程中向周围环境排放噪声的" "" "符合国家规定的建筑施工场界环境噪声排放标准"
theorem rule_0ca721803c3d_24 (f : Key → Fact) :
    evaluate check_0ca721803c3d_24 f = .opposed ↔ Opposed check_0ca721803c3d_24 f :=
  opposed_iff _ _
example : probes check_0ca721803c3d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十二条（节选）　新建、改建、扩建城市交通干线确需穿越噪声敏感建筑物集中区域的，建设单位应当采取减振、降噪、隔声等污染防治措施。
条件义务
-/
def check_0ca721803c3d_32 : Clause := .duty "新建、改建、扩建城市交通干线确需穿越噪声敏感建筑物集中区域的" "建设单位" "采取减振、降噪、隔声等污染防治措施"
theorem rule_0ca721803c3d_32 (f : Key → Fact) :
    evaluate check_0ca721803c3d_32 f = .opposed ↔ Opposed check_0ca721803c3d_32 f :=
  opposed_iff _ _
example : probes check_0ca721803c3d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十六条（节选）　在工业生产过程中向周围环境排放噪声的，应当符合国家规定的工业企业厂界环境噪声排放标准。
条件义务
-/
def check_0ca721803c3d_36 : Clause := .duty "在工业生产过程中向周围环境排放噪声的" "" "符合国家规定的工业企业厂界环境噪声排放标准"
theorem rule_0ca721803c3d_36 (f : Key → Fact) :
    evaluate check_0ca721803c3d_36 f = .opposed ↔ Opposed check_0ca721803c3d_36 f :=
  opposed_iff _ _
example : probes check_0ca721803c3d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十八条（节选）　工业企业依照有关规定转产、搬迁、关闭的，人民政府应当予以支持。
条件义务
-/
def check_0ca721803c3d_38 : Clause := .duty "工业企业依照有关规定转产、搬迁、关闭的" "人民政府" "予以支持"
theorem rule_0ca721803c3d_38 (f : Key → Fact) :
    evaluate check_0ca721803c3d_38 f = .opposed ↔ Opposed check_0ca721803c3d_38 f :=
  opposed_iff _ _
example : probes check_0ca721803c3d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第十八条（节选）　已有的生活垃圾分类收集设施不符合标准的，应当及时予以改造。
条件义务
-/
def check_bd90f033091b_18 : Clause := .duty "已有的生活垃圾分类收集设施不符合标准的" "" "及时予以改造"
theorem rule_bd90f033091b_18 (f : Key → Fact) :
    evaluate check_bd90f033091b_18 f = .opposed ↔ Opposed check_bd90f033091b_18 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十条（节选）　交付的生活垃圾符合分类规定的，生活垃圾收集、运输单位不得拒绝接收。
条件禁止
-/
def check_bd90f033091b_30 : Clause := .ban "交付的生活垃圾符合分类规定的" "生活垃圾收集、运输单位" "拒绝接收"
theorem rule_bd90f033091b_30 (f : Key → Fact) :
    evaluate check_bd90f033091b_30 f = .opposed ↔ Opposed check_bd90f033091b_30 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十九条（节选）　因突发性事件造成无法正常收集、运输、处理生活垃圾的，生活垃圾收集、运输、处理单位应当立即启动应急预案。
条件义务
-/
def check_bd90f033091b_39 : Clause := .duty "因突发性事件造成无法正常收集、运输、处理生活垃圾的" "生活垃圾收集、运输、处理单位" "立即启动应急预案"
theorem rule_bd90f033091b_39 (f : Key → Fact) :
    evaluate check_bd90f033091b_39 f = .opposed ↔ Opposed check_bd90f033091b_39 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十八条（节选）　餐饮经营者应当提示、指导消费者理性、适量点餐，并在明显位置设置提示牌。
并列义务
-/
def check_bd90f033091b_48 : Clause := .both "餐饮经营者" "提示、指导消费者理性、适量点餐" "在明显位置设置提示牌"
theorem rule_bd90f033091b_48 (f : Key → Fact) :
    evaluate check_bd90f033091b_48 f = .opposed ↔ Opposed check_bd90f033091b_48 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十九条（节选）　电子商务经营者在本市销售商品需要使用快递服务的，应当选择使用环保包装材料的经营快递业务的企业。
条件义务
-/
def check_bd90f033091b_49 : Clause := .duty "电子商务经营者在本市销售商品需要使用快递服务的" "" "选择使用环保包装材料的经营快递业务的企业"
theorem rule_bd90f033091b_49 (f : Key → Fact) :
    evaluate check_bd90f033091b_49 f = .opposed ↔ Opposed check_bd90f033091b_49 f :=
  opposed_iff _ _
example : probes check_bd90f033091b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十三条（节选）　市秦岭生态环境保护管理部门应当督促该区域所在地的相关区县人民政府采取措施落实有关要求，并对整改情况进行监督检查。
并列义务
-/
def check_d3c2dd0ec7f5_23 : Clause := .both "市秦岭生态环境保护管理部门" "督促该区域所在地的相关区县人民政府采取措施落实有关要求" "对整改情况进行监督检查"
theorem rule_d3c2dd0ec7f5_23 (f : Key → Fact) :
    evaluate check_d3c2dd0ec7f5_23 f = .opposed ↔ Opposed check_d3c2dd0ec7f5_23 f :=
  opposed_iff _ _
example : probes check_d3c2dd0ec7f5_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十九条（节选）　确需修改的，应当按照编制程序进行。
条件义务
-/
def check_d3c2dd0ec7f5_29 : Clause := .duty "确需修改的" "" "按照编制程序进行"
theorem rule_d3c2dd0ec7f5_29 (f : Key → Fact) :
    evaluate check_d3c2dd0ec7f5_29 f = .opposed ↔ Opposed check_d3c2dd0ec7f5_29 f :=
  opposed_iff _ _
example : probes check_d3c2dd0ec7f5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十条（节选）　税务机关应当对受托的代征行为进行指导、管理和监督，并按照财政预算管理规定向代征人支付代征手续费。
并列义务
-/
def check_a364d2d0eba5_10 : Clause := .both "税务机关" "对受托的代征行为进行指导、管理和监督" "按照财政预算管理规定向代征人支付代征手续费"
theorem rule_a364d2d0eba5_10 (f : Key → Fact) :
    evaluate check_a364d2d0eba5_10 f = .opposed ↔ Opposed check_a364d2d0eba5_10 f :=
  opposed_iff _ _
example : probes check_a364d2d0eba5_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第十八条（节选）　国家机关和依法具有管理公共事务职能的组织在履行职责过程中发现税收违法行为的，应当及时告知税务机关。
条件义务
-/
def check_a364d2d0eba5_18 : Clause := .duty "国家机关和依法具有管理公共事务职能的组织在履行职责过程中发现税收违法行为的" "" "及时告知税务机关"
theorem rule_a364d2d0eba5_18 (f : Key → Fact) :
    evaluate check_a364d2d0eba5_18 f = .opposed ↔ Opposed check_a364d2d0eba5_18 f :=
  opposed_iff _ _
example : probes check_a364d2d0eba5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第二十八条（节选）　经税务机关查证属实的，应当按照规定对检举人给予奖励。
条件义务
-/
def check_a364d2d0eba5_28 : Clause := .duty "经税务机关查证属实的" "" "按照规定对检举人给予奖励"
theorem rule_a364d2d0eba5_28 (f : Key → Fact) :
    evaluate check_a364d2d0eba5_28 f = .opposed ↔ Opposed check_a364d2d0eba5_28 f :=
  opposed_iff _ _
example : probes check_a364d2d0eba5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第八条（节选）　法律、行政法规或者国务院决定规定须经有关部门审批的，应当在申请登记前办理审批手续。
条件义务
-/
def check_76c98eb6d021_8 : Clause := .duty "法律、行政法规或者国务院决定规定须经有关部门审批的" "" "在申请登记前办理审批手续"
theorem rule_76c98eb6d021_8 (f : Key → Fact) :
    evaluate check_76c98eb6d021_8 f = .opposed ↔ Opposed check_76c98eb6d021_8 f :=
  opposed_iff _ _
example : probes check_76c98eb6d021_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第七条（节选）　尚未登记的机动车需要临时上道路行驶的，应当取得临时通行牌证。
条件义务
-/
def check_7a974c3dd5b4_7 : Clause := .duty "尚未登记的机动车需要临时上道路行驶的" "" "取得临时通行牌证"
theorem rule_7a974c3dd5b4_7 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_7 f = .opposed ↔ Opposed check_7a974c3dd5b4_7 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第三十四条（节选）　机动车用于教练的，应当取得公安机关交通管理部门核发的教练车号牌。
条件义务
-/
def check_7a974c3dd5b4_34 : Clause := .duty "机动车用于教练的" "" "取得公安机关交通管理部门核发的教练车号牌"
theorem rule_7a974c3dd5b4_34 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_34 f = .opposed ↔ Opposed check_7a974c3dd5b4_34 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十七条（节选）　当事人对交通事故事实及成因有争议的，应当迅速报警。
条件义务
-/
def check_7a974c3dd5b4_47 : Clause := .duty "当事人对交通事故事实及成因有争议的" "" "迅速报警"
theorem rule_7a974c3dd5b4_47 (f : Key → Fact) :
    evaluate check_7a974c3dd5b4_47 f = .opposed ↔ Opposed check_7a974c3dd5b4_47 f :=
  opposed_iff _ _
example : probes check_7a974c3dd5b4_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第八条（节选）　受理举报的部门应当及时查处，并将查处结果告知举报人。
并列义务
-/
def check_763c0c26e42b_8 : Clause := .both "受理举报的部门" "及时查处" "将查处结果告知举报人"
theorem rule_763c0c26e42b_8 (f : Key → Fact) :
    evaluate check_763c0c26e42b_8 f = .opposed ↔ Opposed check_763c0c26e42b_8 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十一条（节选）　单位饲养或者一般限养区内个人饲养烈性犬、大型犬的，必须实行拴养或者圈养。
条件义务
-/
def check_763c0c26e42b_11 : Clause := .duty "单位饲养或者一般限养区内个人饲养烈性犬、大型犬的" "" "实行拴养或者圈养"
theorem rule_763c0c26e42b_11 (f : Key → Fact) :
    evaluate check_763c0c26e42b_11 f = .opposed ↔ Opposed check_763c0c26e42b_11 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十九条（节选）　烈性犬、大型犬因免疫、诊疗等原因确需外出的，养犬人、养犬单位应当为犬只带上嘴套或者将其装入犬笼。
条件义务
-/
def check_763c0c26e42b_29 : Clause := .duty "烈性犬、大型犬因免疫、诊疗等原因确需外出的" "养犬人、养犬单位" "为犬只带上嘴套或者将其装入犬笼"
theorem rule_763c0c26e42b_29 (f : Key → Fact) :
    evaluate check_763c0c26e42b_29 f = .opposed ↔ Opposed check_763c0c26e42b_29 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十条（节选）　养犬人、养犬单位放任犬只在城市道路、公路乱跑乱窜造成交通事故的，养犬人、养犬单位应当承担相应的责任。
条件义务
-/
def check_763c0c26e42b_30 : Clause := .duty "养犬人、养犬单位放任犬只在城市道路、公路乱跑乱窜造成交通事故的" "养犬人、养犬单位" "承担相应的责任"
theorem rule_763c0c26e42b_30 (f : Key → Fact) :
    evaluate check_763c0c26e42b_30 f = .opposed ↔ Opposed check_763c0c26e42b_30 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第三十八条（节选）　养犬人、养犬单位放弃饲养犬只的，应当将犬只送交犬只收容所。
条件义务
-/
def check_763c0c26e42b_38 : Clause := .duty "养犬人、养犬单位放弃饲养犬只的" "" "将犬只送交犬只收容所"
theorem rule_763c0c26e42b_38 (f : Key → Fact) :
    evaluate check_763c0c26e42b_38 f = .opposed ↔ Opposed check_763c0c26e42b_38 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
