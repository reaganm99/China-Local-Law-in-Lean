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

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第十一条（节选）　报送市场信用信息涉及征信业务的，应当遵守征信管理等相关法律、法规的规定。
条件义务
-/
def check_e1917e0f8ae2_11 : Clause := .duty "报送市场信用信息涉及征信业务的" "" "遵守征信管理等相关法律、法规的规定"
theorem rule_e1917e0f8ae2_11 (f : Key → Fact) :
    evaluate check_e1917e0f8ae2_11 f = .opposed ↔ Opposed check_e1917e0f8ae2_11 f :=
  opposed_iff _ _
example : probes check_e1917e0f8ae2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第十四条（节选）　市公共信用工作机构应当根据信用信息提供单位的核查结果及时予以修复，并停止披露其不良信用信息。
并列义务
-/
def check_e1917e0f8ae2_14 : Clause := .both "市公共信用工作机构" "根据信用信息提供单位的核查结果及时予以修复" "停止披露其不良信用信息"
theorem rule_e1917e0f8ae2_14 (f : Key → Fact) :
    evaluate check_e1917e0f8ae2_14 f = .opposed ↔ Opposed check_e1917e0f8ae2_14 f :=
  opposed_iff _ _
example : probes check_e1917e0f8ae2_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第十四条（节选）　县（市、区）住房城乡建设主管部门应当建立传统村落档案、传统建筑档案，并以电子数据形式向同级国家综合档案馆备份。
并列义务
-/
def check_eb7ff3bd2059_14 : Clause := .both "县（市、区）住房城乡建设主管部门" "建立传统村落档案、传统建筑档案" "以电子数据形式向同级国家综合档案馆备份"
theorem rule_eb7ff3bd2059_14 (f : Key → Fact) :
    evaluate check_eb7ff3bd2059_14 f = .opposed ↔ Opposed check_eb7ff3bd2059_14 f :=
  opposed_iff _ _
example : probes check_eb7ff3bd2059_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十二条（节选）　传统村落村民经批准易地建造住宅的，应当与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议。
条件义务
-/
def check_eb7ff3bd2059_22 : Clause := .duty "传统村落村民经批准易地建造住宅的" "" "与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议"
theorem rule_eb7ff3bd2059_22 (f : Key → Fact) :
    evaluate check_eb7ff3bd2059_22 f = .opposed ↔ Opposed check_eb7ff3bd2059_22 f :=
  opposed_iff _ _
example : probes check_eb7ff3bd2059_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第六条（节选）　省人民代表大会及其常务委员会正在或者将要就某一事项制定地方性法规的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_53d701852949_6 : Clause := .duty "省人民代表大会及其常务委员会正在或者将要就某一事项制定地方性法规的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_53d701852949_6 (f : Key → Fact) :
    evaluate check_53d701852949_6 f = .opposed ↔ Opposed check_53d701852949_6 f :=
  opposed_iff _ _
example : probes check_53d701852949_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第七条（节选）　市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料。
条件义务
-/
def check_53d701852949_7 : Clause := .duty "市有关部门和单位申报列入市人民代表大会常务委员会年度立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、法规草案建议稿和相关材料"
theorem rule_53d701852949_7 (f : Key → Fact) :
    evaluate check_53d701852949_7 f = .opposed ↔ Opposed check_53d701852949_7 f :=
  opposed_iff _ _
example : probes check_53d701852949_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第十一条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_53d701852949_11 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_53d701852949_11 (f : Key → Fact) :
    evaluate check_53d701852949_11 f = .opposed ↔ Opposed check_53d701852949_11 f :=
  opposed_iff _ _
example : probes check_53d701852949_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二十六条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_53d701852949_26 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_53d701852949_26 (f : Key → Fact) :
    evaluate check_53d701852949_26 f = .opposed ↔ Opposed check_53d701852949_26 f :=
  opposed_iff _ _
example : probes check_53d701852949_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十七条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_53d701852949_37 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_53d701852949_37 (f : Key → Fact) :
    evaluate check_53d701852949_37 f = .opposed ↔ Opposed check_53d701852949_37 f :=
  opposed_iff _ _
example : probes check_53d701852949_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第五十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_53d701852949_51 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_53d701852949_51 (f : Key → Fact) :
    evaluate check_53d701852949_51 f = .opposed ↔ Opposed check_53d701852949_51 f :=
  opposed_iff _ _
example : probes check_53d701852949_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第十六条（节选）　有关单位对主要街道和重点区域建筑物、构筑物的外立面进行清洗、修饰、整修的，建筑物、构筑物的所有者、使用者或者管理者应当予以配合。
条件义务
-/
def check_4a0e015fb313_16 : Clause := .duty "有关单位对主要街道和重点区域建筑物、构筑物的外立面进行清洗、修饰、整修的" "建筑物、构筑物的所有者、使用者或者管理者" "予以配合"
theorem rule_4a0e015fb313_16 (f : Key → Fact) :
    evaluate check_4a0e015fb313_16 f = .opposed ↔ Opposed check_4a0e015fb313_16 f :=
  opposed_iff _ _
example : probes check_4a0e015fb313_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十九条（节选）　住房和城乡建设主管部门应当会同自然资源和规划主管部门对报送的项目实施方案进行研究确定，并向社会公布。
并列义务
-/
def check_4464008d9449_19 : Clause := .both "住房和城乡建设主管部门" "会同自然资源和规划主管部门对报送的项目实施方案进行研究确定" "向社会公布"
theorem rule_4464008d9449_19 (f : Key → Fact) :
    evaluate check_4464008d9449_19 f = .opposed ↔ Opposed check_4464008d9449_19 f :=
  opposed_iff _ _
example : probes check_4464008d9449_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十五条（节选）　造成损失的，城市轨道交通建设单位应当依法赔偿。
条件义务
-/
def check_b709531ec42e_15 : Clause := .duty "造成损失的" "城市轨道交通建设单位" "依法赔偿"
theorem rule_b709531ec42e_15 (f : Key → Fact) :
    evaluate check_b709531ec42e_15 f = .opposed ↔ Opposed check_b709531ec42e_15 f :=
  opposed_iff _ _
example : probes check_b709531ec42e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十二条（节选）　评估认为施工作业活动影响城市轨道交通安全的，作业单位应当及时采取必要措施。
条件义务
-/
def check_b709531ec42e_22 : Clause := .duty "评估认为施工作业活动影响城市轨道交通安全的" "作业单位" "及时采取必要措施"
theorem rule_b709531ec42e_22 (f : Key → Fact) :
    evaluate check_b709531ec42e_22 f = .opposed ↔ Opposed check_b709531ec42e_22 f :=
  opposed_iff _ _
example : probes check_b709531ec42e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十七条（节选）　城市轨道交通运营单位应当运用数字化方式为乘客提供信息查询、移动支付、网络充值、投诉处理等便捷服务，并严格遵守网络安全和个人信息保护的相关规定。
并列义务
-/
def check_b709531ec42e_27 : Clause := .both "城市轨道交通运营单位" "运用数字化方式为乘客提供信息查询、移动支付、网络充值、投诉处理等便捷服务" "严格遵守网络安全和个人信息保护的相关规定"
theorem rule_b709531ec42e_27 (f : Key → Fact) :
    evaluate check_b709531ec42e_27 f = .opposed ↔ Opposed check_b709531ec42e_27 f :=
  opposed_iff _ _
example : probes check_b709531ec42e_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三十条（节选）　乘客超程乘车的，应当补交超过部分的票款。
条件义务
-/
def check_b709531ec42e_30 : Clause := .duty "乘客超程乘车的" "" "补交超过部分的票款"
theorem rule_b709531ec42e_30 (f : Key → Fact) :
    evaluate check_b709531ec42e_30 f = .opposed ↔ Opposed check_b709531ec42e_30 f :=
  opposed_iff _ _
example : probes check_b709531ec42e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第四十一条（节选）　城市轨道交通建设、运营单位应当在建设、运营期间建立和落实日常巡查制度，并将巡查情况根据监督管理职责定期报告市住房和城乡建设、交通运输主管部门。
并列义务
-/
def check_b709531ec42e_41 : Clause := .both "城市轨道交通建设、运营单位" "在建设、运营期间建立和落实日常巡查制度" "将巡查情况根据监督管理职责定期报告市住房和城乡建设、交通运输主管部门"
theorem rule_b709531ec42e_41 (f : Key → Fact) :
    evaluate check_b709531ec42e_41 f = .opposed ↔ Opposed check_b709531ec42e_41 f :=
  opposed_iff _ _
example : probes check_b709531ec42e_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第七条（节选）　业主委员会、物业服务企业发现管理区域内违反居住出租房屋安全管理相关规定行为的，应当予以劝阻并及时报告有关部门。
条件义务
-/
def check_b2492acd9a8e_7 : Clause := .duty "业主委员会、物业服务企业发现管理区域内违反居住出租房屋安全管理相关规定行为的" "" "予以劝阻并及时报告有关部门"
theorem rule_b2492acd9a8e_7 (f : Key → Fact) :
    evaluate check_b2492acd9a8e_7 f = .opposed ↔ Opposed check_b2492acd9a8e_7 f :=
  opposed_iff _ _
example : probes check_b2492acd9a8e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第三十四条（节选）　居家养老服务机构投保政策性综合责任保险的，市、县（市、区）人民政府应当给予保费补贴。
条件义务
-/
def check_173307afd12c_34 : Clause := .duty "居家养老服务机构投保政策性综合责任保险的" "市、县（市、区）人民政府" "给予保费补贴"
theorem rule_173307afd12c_34 (f : Key → Fact) :
    evaluate check_173307afd12c_34 f = .opposed ↔ Opposed check_173307afd12c_34 f :=
  opposed_iff _ _
example : probes check_173307afd12c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市提高技术工人待遇扩大中等收入群体 若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2cd8fdbb5213
原文节选
第十五条（节选）　市、县（市、区）人民政府应当将技能创富型企业的评价结果纳入亩均产出、企业技术改造补助等相关综合评价体系，并在用地、用能等方面依法予以支持。
并列义务
-/
def check_027ae7662446_15 : Clause := .both "市、县（市、区）人民政府" "将技能创富型企业的评价结果纳入亩均产出、企业技术改造补助等相关综合评价体系" "在用地、用能等方面依法予以支持"
theorem rule_027ae7662446_15 (f : Key → Fact) :
    evaluate check_027ae7662446_15 f = .opposed ↔ Opposed check_027ae7662446_15 f :=
  opposed_iff _ _
example : probes check_027ae7662446_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十四条（节选）　有关部门应当依法及时处理和告知投诉人、举报人处理结果，并为投诉人、举报人保密。
并列义务
-/
def check_25db63ff0069_24 : Clause := .both "有关部门" "依法及时处理和告知投诉人、举报人处理结果" "为投诉人、举报人保密"
theorem rule_25db63ff0069_24 (f : Key → Fact) :
    evaluate check_25db63ff0069_24 f = .opposed ↔ Opposed check_25db63ff0069_24 f :=
  opposed_iff _ _
example : probes check_25db63ff0069_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十四条（节选）　收集点停止运营的，运营单位应当及时报告生态环境主管部门。
条件义务
-/
def check_938631de3541_14 : Clause := .duty "收集点停止运营的" "运营单位" "及时报告生态环境主管部门"
theorem rule_938631de3541_14 (f : Key → Fact) :
    evaluate check_938631de3541_14 f = .opposed ↔ Opposed check_938631de3541_14 f :=
  opposed_iff _ _
example : probes check_938631de3541_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第十三条（节选）　老旧住宅物业实施物业管理的，物业主管部门应当会同街道办事处、乡（镇）人民政府依法划定物业管理区域。
条件义务
-/
def check_2a6797460486_13 : Clause := .duty "老旧住宅物业实施物业管理的" "物业主管部门" "会同街道办事处、乡（镇）人民政府依法划定物业管理区域"
theorem rule_2a6797460486_13 (f : Key → Fact) :
    evaluate check_2a6797460486_13 f = .opposed ↔ Opposed check_2a6797460486_13 f :=
  opposed_iff _ _
example : probes check_2a6797460486_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十五条（节选）　市物业主管部门应当会同相关部门制定物业服务等级标准，并向社会公布。
并列义务
-/
def check_2a6797460486_35 : Clause := .both "市物业主管部门" "会同相关部门制定物业服务等级标准" "向社会公布"
theorem rule_2a6797460486_35 (f : Key → Fact) :
    evaluate check_2a6797460486_35 f = .opposed ↔ Opposed check_2a6797460486_35 f :=
  opposed_iff _ _
example : probes check_2a6797460486_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十六条（节选）　业主未按物业服务合同约定交纳物业服务费的，业主委员会应当督促该业主交纳。
条件义务
-/
def check_2a6797460486_36 : Clause := .duty "业主未按物业服务合同约定交纳物业服务费的" "业主委员会" "督促该业主交纳"
theorem rule_2a6797460486_36 (f : Key → Fact) :
    evaluate check_2a6797460486_36 f = .opposed ↔ Opposed check_2a6797460486_36 f :=
  opposed_iff _ _
example : probes check_2a6797460486_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三十八条（节选）　原物业服务人未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的，应当组织修复或者承担相应责任。
条件义务
-/
def check_2a6797460486_38 : Clause := .duty "原物业服务人未尽管理义务造成电梯、消防、监控等共用设施设备无法正常使用的" "" "组织修复或者承担相应责任"
theorem rule_2a6797460486_38 (f : Key → Fact) :
    evaluate check_2a6797460486_38 f = .opposed ↔ Opposed check_2a6797460486_38 f :=
  opposed_iff _ _
example : probes check_2a6797460486_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第九条（节选）　实行招投标方式采购电梯的，建设单位应当将产品性能、技术保障、质量保证承诺、售后服务能力和信用评价等作为电梯招标的条件。
条件义务
-/
def check_8fe19cdc3d45_9 : Clause := .duty "实行招投标方式采购电梯的" "建设单位" "将产品性能、技术保障、质量保证承诺、售后服务能力和信用评价等作为电梯招标的条件"
theorem rule_8fe19cdc3d45_9 (f : Key → Fact) :
    evaluate check_8fe19cdc3d45_9 f = .opposed ↔ Opposed check_8fe19cdc3d45_9 f :=
  opposed_iff _ _
example : probes check_8fe19cdc3d45_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十三条（节选）　已经存在的超过规划高度的建（构）筑物重建、改建或者扩建的，应当降低到规划规定高度以下。
条件义务
-/
def check_898bf84f1a66_13 : Clause := .duty "已经存在的超过规划高度的建（构）筑物重建、改建或者扩建的" "" "降低到规划规定高度以下"
theorem rule_898bf84f1a66_13 (f : Key → Fact) :
    evaluate check_898bf84f1a66_13 f = .opposed ↔ Opposed check_898bf84f1a66_13 f :=
  opposed_iff _ _
example : probes check_898bf84f1a66_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十六条（节选）　现有植物危害城墙安全、影响城墙景观的，应当移栽、修剪或者清理。
条件义务
-/
def check_898bf84f1a66_16 : Clause := .duty "现有植物危害城墙安全、影响城墙景观的" "" "移栽、修剪或者清理"
theorem rule_898bf84f1a66_16 (f : Key → Fact) :
    evaluate check_898bf84f1a66_16 f = .opposed ↔ Opposed check_898bf84f1a66_16 f :=
  opposed_iff _ _
example : probes check_898bf84f1a66_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十八条（节选）　利用城墙举办大型群众性活动的，应当依法办理审批手续。
条件义务
-/
def check_898bf84f1a66_18 : Clause := .duty "利用城墙举办大型群众性活动的" "" "依法办理审批手续"
theorem rule_898bf84f1a66_18 (f : Key → Fact) :
    evaluate check_898bf84f1a66_18 f = .opposed ↔ Opposed check_898bf84f1a66_18 f :=
  opposed_iff _ _
example : probes check_898bf84f1a66_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
