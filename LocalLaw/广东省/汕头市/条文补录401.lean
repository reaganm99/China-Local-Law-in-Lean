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

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十五条（节选）　进口货物或者受委托从事来料加工、进料加工进口原材料或零部件涉及专利的，应当要求出口方或者委托方提供其作为该专利的合法拥有人或者合法被许可实施人的相关证明。
条件义务
-/
def check_6ee21cddb671_25 : Clause := .duty "进口货物或者受委托从事来料加工、进料加工进口原材料或零部件涉及专利的" "" "要求出口方或者委托方提供其作为该专利的合法拥有人或者合法被许可实施人的相关证明"
theorem rule_6ee21cddb671_25 (f : Key → Fact) :
    evaluate check_6ee21cddb671_25 f = .opposed ↔ Opposed check_6ee21cddb671_25 f :=
  opposed_iff _ _
example : probes check_6ee21cddb671_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十六条（节选）　拥有国有专利资产的单位有合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等情形的，应当进行专利资产评估。
条件义务
-/
def check_6ee21cddb671_26 : Clause := .duty "拥有国有专利资产的单位有合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等情形的" "" "进行专利资产评估"
theorem rule_6ee21cddb671_26 (f : Key → Fact) :
    evaluate check_6ee21cddb671_26 f = .opposed ↔ Opposed check_6ee21cddb671_26 f :=
  opposed_iff _ _
example : probes check_6ee21cddb671_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十条（节选）　陈述人不能参加听证会的，应当在举行听证会三日前通知听证机构。
条件义务
-/
def check_273e78f1c4f8_20 : Clause := .duty "陈述人不能参加听证会的" "" "在举行听证会三日前通知听证机构"
theorem rule_273e78f1c4f8_20 (f : Key → Fact) :
    evaluate check_273e78f1c4f8_20 f = .opposed ↔ Opposed check_273e78f1c4f8_20 f :=
  opposed_iff _ _
example : probes check_273e78f1c4f8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第九条（节选）　因病或者其他特殊原因不能出席会议的，应当按照规定履行书面请假手续。
条件义务
-/
def check_bc010170df86_9 : Clause := .duty "因病或者其他特殊原因不能出席会议的" "" "按照规定履行书面请假手续"
theorem rule_bc010170df86_9 (f : Key → Fact) :
    evaluate check_bc010170df86_9 f = .opposed ↔ Opposed check_bc010170df86_9 f :=
  opposed_iff _ _
example : probes check_bc010170df86_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十六条（节选）　提供资料的单位和个人要求调查委员会对资料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_bc010170df86_46 : Clause := .duty "提供资料的单位和个人要求调查委员会对资料来源保密的" "调查委员会" "予以保密"
theorem rule_bc010170df86_46 (f : Key → Fact) :
    evaluate check_bc010170df86_46 f = .opposed ↔ Opposed check_bc010170df86_46 f :=
  opposed_iff _ _
example : probes check_bc010170df86_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第十五条（节选）　新建、扩建、改建的建设工程对供水水压要求超过国家规定的供水水压标准的，建设单位应当配套设计建设二次供水设施。
条件义务
-/
def check_1483ca679844_15 : Clause := .duty "新建、扩建、改建的建设工程对供水水压要求超过国家规定的供水水压标准的" "建设单位" "配套设计建设二次供水设施"
theorem rule_1483ca679844_15 (f : Key → Fact) :
    evaluate check_1483ca679844_15 f = .opposed ↔ Opposed check_1483ca679844_15 f :=
  opposed_iff _ _
example : probes check_1483ca679844_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第二十六条（节选）　供水企业不具备检测能力的，应当委托有资质的水质检测机构进行检测。
条件义务
-/
def check_1483ca679844_26 : Clause := .duty "供水企业不具备检测能力的" "" "委托有资质的水质检测机构进行检测"
theorem rule_1483ca679844_26 (f : Key → Fact) :
    evaluate check_1483ca679844_26 f = .opposed ↔ Opposed check_1483ca679844_26 f :=
  opposed_iff _ _
example : probes check_1483ca679844_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四十八条（节选）　用水检查人员检查发现用户有盗水嫌疑的，应当制止和保护现场。
条件义务
-/
def check_1483ca679844_48 : Clause := .duty "用水检查人员检查发现用户有盗水嫌疑的" "" "制止和保护现场"
theorem rule_1483ca679844_48 (f : Key → Fact) :
    evaluate check_1483ca679844_48 f = .opposed ↔ Opposed check_1483ca679844_48 f :=
  opposed_iff _ _
example : probes check_1483ca679844_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五十八条（节选）　环境保护行政管理部门应当会同有关行政管理部门依法采取相应措施，并及时向城市供水行政主管部门和相关供水企业提供水源水质监测数据。
并列义务
-/
def check_1483ca679844_58 : Clause := .both "环境保护行政管理部门" "会同有关行政管理部门依法采取相应措施" "及时向城市供水行政主管部门和相关供水企业提供水源水质监测数据"
theorem rule_1483ca679844_58 (f : Key → Fact) :
    evaluate check_1483ca679844_58 f = .opposed ↔ Opposed check_1483ca679844_58 f :=
  opposed_iff _ _
example : probes check_1483ca679844_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第八条（节选）　市容环境卫生行政主管部门应当依法及时调查处理，并对投诉举报人的个人信息保密。
并列义务
-/
def check_e05c9160648f_8 : Clause := .both "市容环境卫生行政主管部门" "依法及时调查处理" "对投诉举报人的个人信息保密"
theorem rule_e05c9160648f_8 (f : Key → Fact) :
    evaluate check_e05c9160648f_8 f = .opposed ↔ Opposed check_e05c9160648f_8 f :=
  opposed_iff _ _
example : probes check_e05c9160648f_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第十二条（节选）　需要调整或者撤销临时疏导区或者门前临时经营区的，应当向社会公布。
条件义务
-/
def check_e05c9160648f_12 : Clause := .duty "需要调整或者撤销临时疏导区或者门前临时经营区的" "" "向社会公布"
theorem rule_e05c9160648f_12 (f : Key → Fact) :
    evaluate check_e05c9160648f_12 f = .opposed ↔ Opposed check_e05c9160648f_12 f :=
  opposed_iff _ _
example : probes check_e05c9160648f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十七条（节选）　市容环境卫生行政主管部门、镇人民政府（街道办事处）在执法中发现违法行为不属于本部门职责范围的，应当及时移送有管辖权的部门处理。
条件义务
-/
def check_e05c9160648f_37 : Clause := .duty "市容环境卫生行政主管部门、镇人民政府（街道办事处）在执法中发现违法行为不属于本部门职责范围的" "" "及时移送有管辖权的部门处理"
theorem rule_e05c9160648f_37 (f : Key → Fact) :
    evaluate check_e05c9160648f_37 f = .opposed ↔ Opposed check_e05c9160648f_37 f :=
  opposed_iff _ _
example : probes check_e05c9160648f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十一条（节选）　因养护、维修确需对城市道路、桥涵、河道进行交通管制的，市政设施管理行政主管部门应当会同公安机关交通管理部门或者海事管理机构等部门联合向社会发布封路、封桥、封航信息。
条件义务
-/
def check_cd6c3d1270a5_11 : Clause := .duty "因养护、维修确需对城市道路、桥涵、河道进行交通管制的" "市政设施管理行政主管部门" "会同公安机关交通管理部门或者海事管理机构等部门联合向社会发布封路、封桥、封航信息"
theorem rule_cd6c3d1270a5_11 (f : Key → Fact) :
    evaluate check_cd6c3d1270a5_11 f = .opposed ↔ Opposed check_cd6c3d1270a5_11 f :=
  opposed_iff _ _
example : probes check_cd6c3d1270a5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十三条（节选）　经批准占用或者挖掘城市道路的，应当依法向市政设施管理行政主管部门缴纳城市道路占用费或者城市道路挖掘修复费。
条件义务
-/
def check_cd6c3d1270a5_23 : Clause := .duty "经批准占用或者挖掘城市道路的" "" "依法向市政设施管理行政主管部门缴纳城市道路占用费或者城市道路挖掘修复费"
theorem rule_cd6c3d1270a5_23 (f : Key → Fact) :
    evaluate check_cd6c3d1270a5_23 f = .opposed ↔ Opposed check_cd6c3d1270a5_23 f :=
  opposed_iff _ _
example : probes check_cd6c3d1270a5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十四条（节选）　排水设施跨越厂区、院落的，有关单位应当按照市政设施管理行政主管部门的规定负责养护和疏通。
条件义务
-/
def check_cd6c3d1270a5_24 : Clause := .duty "排水设施跨越厂区、院落的" "有关单位" "按照市政设施管理行政主管部门的规定负责养护和疏通"
theorem rule_cd6c3d1270a5_24 (f : Key → Fact) :
    evaluate check_cd6c3d1270a5_24 f = .opposed ↔ Opposed check_cd6c3d1270a5_24 f :=
  opposed_iff _ _
example : probes check_cd6c3d1270a5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四十五条（节选）　因市政设施管理、养护、维修失职造成人身伤害、财产损失、环境污染的，有关责任单位应当承担赔偿责任。
条件义务
-/
def check_cd6c3d1270a5_45 : Clause := .duty "因市政设施管理、养护、维修失职造成人身伤害、财产损失、环境污染的" "有关责任单位" "承担赔偿责任"
theorem rule_cd6c3d1270a5_45 (f : Key → Fact) :
    evaluate check_cd6c3d1270a5_45 f = .opposed ↔ Opposed check_cd6c3d1270a5_45 f :=
  opposed_iff _ _
example : probes check_cd6c3d1270a5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十八条（节选）　确需开展有五十人（含五十人）以上参加或者其他较大规模的科学研究、体育运动、探险等非营利活动的，应当提前向所在地旅游行政主管部门或者管理旅游工作的部门备案。
条件义务
-/
def check_80080adb45c9_18 : Clause := .duty "确需开展有五十人（含五十人）以上参加或者其他较大规模的科学研究、体育运动、探险等非营利活动的" "" "提前向所在地旅游行政主管部门或者管理旅游工作的部门备案"
theorem rule_80080adb45c9_18 (f : Key → Fact) :
    evaluate check_80080adb45c9_18 f = .opposed ↔ Opposed check_80080adb45c9_18 f :=
  opposed_iff _ _
example : probes check_80080adb45c9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十一条（节选）　重点旅游资源开发项目投资回报周期较长的，各级人民政府以及有关部门应当依法给予扶持。
条件义务
-/
def check_80080adb45c9_21 : Clause := .duty "重点旅游资源开发项目投资回报周期较长的" "各级人民政府以及有关部门" "依法给予扶持"
theorem rule_80080adb45c9_21 (f : Key → Fact) :
    evaluate check_80080adb45c9_21 f = .opposed ↔ Opposed check_80080adb45c9_21 f :=
  opposed_iff _ _
example : probes check_80080adb45c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第七条（节选）　经查证属实的，应当对举报人予以奖励。
条件义务
-/
def check_f739e30f605d_7 : Clause := .duty "经查证属实的" "" "对举报人予以奖励"
theorem rule_f739e30f605d_7 (f : Key → Fact) :
    evaluate check_f739e30f605d_7 f = .opposed ↔ Opposed check_f739e30f605d_7 f :=
  opposed_iff _ _
example : probes check_f739e30f605d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十六条（节选）　不实行火化的，死者生前所在单位或社会保障部门不得向死者亲属发放丧葬费及其他费用。
条件禁止
-/
def check_f739e30f605d_16 : Clause := .ban "不实行火化的" "死者生前所在单位或社会保障部门" "向死者亲属发放丧葬费及其他费用"
theorem rule_f739e30f605d_16 (f : Key → Fact) :
    evaluate check_f739e30f605d_16 f = .opposed ↔ Opposed check_f739e30f605d_16 f :=
  opposed_iff _ _
example : probes check_f739e30f605d_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第九条（节选）　市、区（县）人民政府应当将涉及河湖治理管护的相关部门和单位列为河长制工作责任单位，并明确各自职责。
并列义务
-/
def check_41ed45dc8920_9 : Clause := .both "市、区（县）人民政府" "将涉及河湖治理管护的相关部门和单位列为河长制工作责任单位" "明确各自职责"
theorem rule_41ed45dc8920_9 (f : Key → Fact) :
    evaluate check_41ed45dc8920_9 f = .opposed ↔ Opposed check_41ed45dc8920_9 f :=
  opposed_iff _ _
example : probes check_41ed45dc8920_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第十七条（节选）　公示牌所载信息发生变化的，应当及时更新。
条件义务
-/
def check_41ed45dc8920_17 : Clause := .duty "公示牌所载信息发生变化的" "" "及时更新"
theorem rule_41ed45dc8920_17 (f : Key → Fact) :
    evaluate check_41ed45dc8920_17 f = .opposed ↔ Opposed check_41ed45dc8920_17 f :=
  opposed_iff _ _
example : probes check_41ed45dc8920_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十一条（节选）　经协调不能达成一致意见的，应当向本级总河长或者上级河长报告。
条件义务
-/
def check_41ed45dc8920_21 : Clause := .duty "经协调不能达成一致意见的" "" "向本级总河长或者上级河长报告"
theorem rule_41ed45dc8920_21 (f : Key → Fact) :
    evaluate check_41ed45dc8920_21 f = .opposed ↔ Opposed check_41ed45dc8920_21 f :=
  opposed_iff _ _
example : probes check_41ed45dc8920_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十六条（节选）　被督察单位应当按照要求及时整改，并在规定时限内报送整改情况。
并列义务
-/
def check_41ed45dc8920_26 : Clause := .both "被督察单位" "按照要求及时整改" "在规定时限内报送整改情况"
theorem rule_41ed45dc8920_26 (f : Key → Fact) :
    evaluate check_41ed45dc8920_26 f = .opposed ↔ Opposed check_41ed45dc8920_26 f :=
  opposed_iff _ _
example : probes check_41ed45dc8920_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第五条（节选）　市、区（县）人民政府应当加强对潮剧保护传承工作的组织领导，并将其纳入本级国民经济和社会发展相关规划。
并列义务
-/
def check_9eb90714e863_5 : Clause := .both "市、区（县）人民政府" "加强对潮剧保护传承工作的组织领导" "将其纳入本级国民经济和社会发展相关规划"
theorem rule_9eb90714e863_5 (f : Key → Fact) :
    evaluate check_9eb90714e863_5 f = .opposed ↔ Opposed check_9eb90714e863_5 f :=
  opposed_iff _ _
example : probes check_9eb90714e863_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十三条（节选）　市、区（县）人民政府文化、市场监管等有关部门应当指导和支持潮剧保护传承单位和潮剧非遗项目代表性传承人依法申报著作权、商标权、专利权等知识产权，并依法维护其合法权益。
并列义务
-/
def check_9eb90714e863_13 : Clause := .both "市、区（县）人民政府文化、市场监管等有关部门" "指导和支持潮剧保护传承单位和潮剧非遗项目代表性传承人依法申报著作权、商标权、专利权等知识产权" "依法维护其合法权益"
theorem rule_9eb90714e863_13 (f : Key → Fact) :
    evaluate check_9eb90714e863_13 f = .opposed ↔ Opposed check_9eb90714e863_13 f :=
  opposed_iff _ _
example : probes check_9eb90714e863_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第八条（节选）　市、区（县）人民政府及其相关部门和产业园区管理机构应当完善产业园公共服务配套功能，并在潮汕菜特色品牌经营者进驻产业园区、不动产租赁等方面给予支持。
并列义务
-/
def check_ec445cf7a004_8 : Clause := .both "市、区（县）人民政府及其相关部门和产业园区管理机构" "完善产业园公共服务配套功能" "在潮汕菜特色品牌经营者进驻产业园区、不动产租赁等方面给予支持"
theorem rule_ec445cf7a004_8 (f : Key → Fact) :
    evaluate check_ec445cf7a004_8 f = .opposed ↔ Opposed check_ec445cf7a004_8 f :=
  opposed_iff _ _
example : probes check_ec445cf7a004_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第二十一条（节选）　接到投诉举报的有关部门应当依法及时调查处理，并对投诉举报人的个人信息保密。
并列义务
-/
def check_ec445cf7a004_21 : Clause := .both "接到投诉举报的有关部门" "依法及时调查处理" "对投诉举报人的个人信息保密"
theorem rule_ec445cf7a004_21 (f : Key → Fact) :
    evaluate check_ec445cf7a004_21 f = .opposed ↔ Opposed check_ec445cf7a004_21 f :=
  opposed_iff _ _
example : probes check_ec445cf7a004_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第十四条（节选）　餐饮娱乐服务场所、住宿休息服务场所设置吸烟点（区）的，应当符合法律、法规、规章的规定。
条件义务
-/
def check_35bcfddca7e8_14 : Clause := .duty "餐饮娱乐服务场所、住宿休息服务场所设置吸烟点（区）的" "" "符合法律、法规、规章的规定"
theorem rule_35bcfddca7e8_14 (f : Key → Fact) :
    evaluate check_35bcfddca7e8_14 f = .opposed ↔ Opposed check_35bcfddca7e8_14 f :=
  opposed_iff _ _
example : probes check_35bcfddca7e8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十条（节选）　土地利用总体规划和城乡规划中预留电力设施建设用地不足的，应当在修改规划时补充完善。
条件义务
-/
def check_efe8b96558f0_10 : Clause := .duty "土地利用总体规划和城乡规划中预留电力设施建设用地不足的" "" "在修改规划时补充完善"
theorem rule_efe8b96558f0_10 (f : Key → Fact) :
    evaluate check_efe8b96558f0_10 f = .opposed ↔ Opposed check_efe8b96558f0_10 f :=
  opposed_iff _ _
example : probes check_efe8b96558f0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第二十一条（节选）　电力线路需跨（穿）越铁路、公路、桥梁、航道（水道）、水利工程设施的，有关行政管理部门及单位应当给予配合、协助。
条件义务
-/
def check_efe8b96558f0_21 : Clause := .duty "电力线路需跨（穿）越铁路、公路、桥梁、航道（水道）、水利工程设施的" "有关行政管理部门及单位" "给予配合、协助"
theorem rule_efe8b96558f0_21 (f : Key → Fact) :
    evaluate check_efe8b96558f0_21 f = .opposed ↔ Opposed check_efe8b96558f0_21 f :=
  opposed_iff _ _
example : probes check_efe8b96558f0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第七条（节选）　市、区（县）人民政府应当对其所属行政执法机关的行政执法主体资格进行审核、确认，并向社会公告。
并列义务
-/
def check_b08768e9fe3f_7 : Clause := .both "市、区（县）人民政府" "对其所属行政执法机关的行政执法主体资格进行审核、确认" "向社会公告"
theorem rule_b08768e9fe3f_7 (f : Key → Fact) :
    evaluate check_b08768e9fe3f_7 f = .opposed ↔ Opposed check_b08768e9fe3f_7 f :=
  opposed_iff _ _
example : probes check_b08768e9fe3f_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十二条（节选）　调查内容涉及国家秘密、商业秘密或者个人隐私的，应当依法履行保密义务。
条件义务
-/
def check_b08768e9fe3f_22 : Clause := .duty "调查内容涉及国家秘密、商业秘密或者个人隐私的" "" "依法履行保密义务"
theorem rule_b08768e9fe3f_22 (f : Key → Fact) :
    evaluate check_b08768e9fe3f_22 f = .opposed ↔ Opposed check_b08768e9fe3f_22 f :=
  opposed_iff _ _
example : probes check_b08768e9fe3f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十四条（节选）　国务院、广东省人民政府没有规定的，必须使用本级人民政府统一制发的行政执法督察证件。
条件义务
-/
def check_b08768e9fe3f_24 : Clause := .duty "国务院、广东省人民政府没有规定的" "" "使用本级人民政府统一制发的行政执法督察证件"
theorem rule_b08768e9fe3f_24 (f : Key → Fact) :
    evaluate check_b08768e9fe3f_24 f = .opposed ↔ Opposed check_b08768e9fe3f_24 f :=
  opposed_iff _ _
example : probes check_b08768e9fe3f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十八条（节选）　行政执法机关违法或者不当的行政执法行为给公民、法人和其他组织造成人身损害或者财产损失的，行政执法监督机关应当督促其依法给予赔偿。
条件义务
-/
def check_b08768e9fe3f_28 : Clause := .duty "行政执法机关违法或者不当的行政执法行为给公民、法人和其他组织造成人身损害或者财产损失的" "行政执法监督机关" "督促其依法给予赔偿"
theorem rule_b08768e9fe3f_28 (f : Key → Fact) :
    evaluate check_b08768e9fe3f_28 f = .opposed ↔ Opposed check_b08768e9fe3f_28 f :=
  opposed_iff _ _
example : probes check_b08768e9fe3f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第十七条（节选）　雷电防护装置检测机构应当按照有关法律法规及技术规范标准开展雷电防护装置检测服务，并对检测数据和结果负责。
并列义务
-/
def check_07793d49dbc8_17 : Clause := .both "雷电防护装置检测机构" "按照有关法律法规及技术规范标准开展雷电防护装置检测服务" "对检测数据和结果负责"
theorem rule_07793d49dbc8_17 (f : Key → Fact) :
    evaluate check_07793d49dbc8_17 f = .opposed ↔ Opposed check_07793d49dbc8_17 f :=
  opposed_iff _ _
example : probes check_07793d49dbc8_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第二十条（节选）　遭受雷电灾害的组织和个人因保险理赔需要气象灾害证明的，灾害发生地的气象主管机构应当免费为其出具。
条件义务
-/
def check_07793d49dbc8_20 : Clause := .duty "遭受雷电灾害的组织和个人因保险理赔需要气象灾害证明的" "灾害发生地的气象主管机构" "免费为其出具"
theorem rule_07793d49dbc8_20 (f : Key → Fact) :
    evaluate check_07793d49dbc8_20 f = .opposed ↔ Opposed check_07793d49dbc8_20 f :=
  opposed_iff _ _
example : probes check_07793d49dbc8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第七条（节选）　青年志愿服务组织具备社会团体登记管理规定条件的，应当经区（县）级以上民政部门依法登记为从事志愿服务的公益性社会团体法人。
条件义务
-/
def check_5c67d4ab7ea2_7 : Clause := .duty "青年志愿服务组织具备社会团体登记管理规定条件的" "" "经区（县）级以上民政部门依法登记为从事志愿服务的公益性社会团体法人"
theorem rule_5c67d4ab7ea2_7 (f : Key → Fact) :
    evaluate check_5c67d4ab7ea2_7 f = .opposed ↔ Opposed check_5c67d4ab7ea2_7 f :=
  opposed_iff _ _
example : probes check_5c67d4ab7ea2_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第十一条（节选）　供电企业应当对安装在用户处的用电计量装置进行不定期检查，并按照规定的周期进行校验、轮换。
并列义务
-/
def check_a2babab9d3f5_11 : Clause := .both "供电企业" "对安装在用户处的用电计量装置进行不定期检查" "按照规定的周期进行校验、轮换"
theorem rule_a2babab9d3f5_11 (f : Key → Fact) :
    evaluate check_a2babab9d3f5_11 f = .opposed ↔ Opposed check_a2babab9d3f5_11 f :=
  opposed_iff _ _
example : probes check_a2babab9d3f5_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第十六条（节选）　拒绝补缴的，供电企业应当报请电力行政主管部门依法处理。
条件义务
-/
def check_a2babab9d3f5_16 : Clause := .duty "拒绝补缴的" "供电企业" "报请电力行政主管部门依法处理"
theorem rule_a2babab9d3f5_16 (f : Key → Fact) :
    evaluate check_a2babab9d3f5_16 f = .opposed ↔ Opposed check_a2babab9d3f5_16 f :=
  opposed_iff _ _
example : probes check_a2babab9d3f5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
