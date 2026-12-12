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

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十一条（节选）　确是特殊需要的，必须报请原公布的人民政府和上一级文物行政管理部门批准。
条件义务
-/
def check_12c9344db151_11 : Clause := .duty "确是特殊需要的" "" "报请原公布的人民政府和上一级文物行政管理部门批准"
theorem rule_12c9344db151_11 (f : Key → Fact) :
    evaluate check_12c9344db151_11 f = .opposed ↔ Opposed check_12c9344db151_11 f :=
  opposed_iff _ _
example : probes check_12c9344db151_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十二条（节选）　被授予专利权的单位在专利权有效期限内实施专利、转让或者许可他人实施专利的，应当依法提取报酬支付给发明人或者设计人。
条件义务
-/
def check_a1bbd7e17e95_12 : Clause := .duty "被授予专利权的单位在专利权有效期限内实施专利、转让或者许可他人实施专利的" "" "依法提取报酬支付给发明人或者设计人"
theorem rule_a1bbd7e17e95_12 (f : Key → Fact) :
    evaluate check_a1bbd7e17e95_12 f = .opposed ↔ Opposed check_a1bbd7e17e95_12 f :=
  opposed_iff _ _
example : probes check_a1bbd7e17e95_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十六条（节选）　政府投资项目涉及专利权的，项目主管部门应当查验专利文献检索和评估报告。
条件义务
-/
def check_a1bbd7e17e95_26 : Clause := .duty "政府投资项目涉及专利权的" "项目主管部门" "查验专利文献检索和评估报告"
theorem rule_a1bbd7e17e95_26 (f : Key → Fact) :
    evaluate check_a1bbd7e17e95_26 f = .opposed ↔ Opposed check_a1bbd7e17e95_26 f :=
  opposed_iff _ _
example : probes check_a1bbd7e17e95_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第十八条（节选）　发生较大伤害事故的，学校应当在一小时内将有关情况报告教育行政部门。
条件义务
-/
def check_86f0be16c33f_18 : Clause := .duty "发生较大伤害事故的" "学校" "在一小时内将有关情况报告教育行政部门"
theorem rule_86f0be16c33f_18 (f : Key → Fact) :
    evaluate check_86f0be16c33f_18 f = .opposed ↔ Opposed check_86f0be16c33f_18 f :=
  opposed_iff _ _
example : probes check_86f0be16c33f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第十三条（节选）　因迁建造成单位或者个人合法权益损失的，应当依法给予补偿。
条件义务
-/
def check_025ef944d995_13 : Clause := .duty "因迁建造成单位或者个人合法权益损失的" "" "依法给予补偿"
theorem rule_025ef944d995_13 (f : Key → Fact) :
    evaluate check_025ef944d995_13 f = .opposed ↔ Opposed check_025ef944d995_13 f :=
  opposed_iff _ _
example : probes check_025ef944d995_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_16dfab14d359_12 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_16dfab14d359_12 (f : Key → Fact) :
    evaluate check_16dfab14d359_12 f = .opposed ↔ Opposed check_16dfab14d359_12 f :=
  opposed_iff _ _
example : probes check_16dfab14d359_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十条（节选）　对有关的专门委员会、常务委员会工作机构、办事机构的重要审议意见没有采纳的，应当向有关的专门委员会、常务委员会工作机构或办事机构反馈。
条件义务
-/
def check_16dfab14d359_30 : Clause := .duty "对有关的专门委员会、常务委员会工作机构、办事机构的重要审议意见没有采纳的" "" "向有关的专门委员会、常务委员会工作机构或办事机构反馈"
theorem rule_16dfab14d359_30 (f : Key → Fact) :
    evaluate check_16dfab14d359_30 f = .opposed ↔ Opposed check_16dfab14d359_30 f :=
  opposed_iff _ _
example : probes check_16dfab14d359_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第四十二条（节选）　地方性法规部分条文被修改的，必须公布新的地方性法规文本。
条件义务
-/
def check_16dfab14d359_42 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_16dfab14d359_42 (f : Key → Fact) :
    evaluate check_16dfab14d359_42 f = .opposed ↔ Opposed check_16dfab14d359_42 f :=
  opposed_iff _ _
example : probes check_16dfab14d359_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十六条（节选）　对可能影响防洪、供水、堤防安全和河势稳定的入河排污口设置审核的，应当征求水行政主管部门的意见。
条件义务
-/
def check_935c4c01bb83_16 : Clause := .duty "对可能影响防洪、供水、堤防安全和河势稳定的入河排污口设置审核的" "" "征求水行政主管部门的意见"
theorem rule_935c4c01bb83_16 (f : Key → Fact) :
    evaluate check_935c4c01bb83_16 f = .opposed ↔ Opposed check_935c4c01bb83_16 f :=
  opposed_iff _ _
example : probes check_935c4c01bb83_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十八条（节选）　配套管网出现混错接以及破损的，应当及时组织整修或者改造。
条件义务
-/
def check_935c4c01bb83_18 : Clause := .duty "配套管网出现混错接以及破损的" "" "及时组织整修或者改造"
theorem rule_935c4c01bb83_18 (f : Key → Fact) :
    evaluate check_935c4c01bb83_18 f = .opposed ↔ Opposed check_935c4c01bb83_18 f :=
  opposed_iff _ _
example : probes check_935c4c01bb83_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三十八条（节选）　物业服务人提供个性化服务事项的，应当公示服务标准和收费标准。
条件义务
-/
def check_f5f9713e0230_38 : Clause := .duty "物业服务人提供个性化服务事项的" "" "公示服务标准和收费标准"
theorem rule_f5f9713e0230_38 (f : Key → Fact) :
    evaluate check_f5f9713e0230_38 f = .opposed ↔ Opposed check_f5f9713e0230_38 f :=
  opposed_iff _ _
example : probes check_f5f9713e0230_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十八条（节选）　举办活动造成树木、草坪、设施损坏的，应当予以赔偿。
条件义务
-/
def check_9884e0b93c7b_18 : Clause := .duty "举办活动造成树木、草坪、设施损坏的" "" "予以赔偿"
theorem rule_9884e0b93c7b_18 (f : Key → Fact) :
    evaluate check_9884e0b93c7b_18 f = .opposed ↔ Opposed check_9884e0b93c7b_18 f :=
  opposed_iff _ _
example : probes check_9884e0b93c7b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十条（节选）　发生地震等重大灾害需要进入公园和广场避灾避险的，公园和广场管理机构应当及时开放已经划定的应急避难场所。
条件义务
-/
def check_9884e0b93c7b_20 : Clause := .duty "发生地震等重大灾害需要进入公园和广场避灾避险的" "公园和广场管理机构" "及时开放已经划定的应急避难场所"
theorem rule_9884e0b93c7b_20 (f : Key → Fact) :
    evaluate check_9884e0b93c7b_20 f = .opposed ↔ Opposed check_9884e0b93c7b_20 f :=
  opposed_iff _ _
example : probes check_9884e0b93c7b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十五条（节选）　在公园和广场内设置各类宣传广告的，应当依法办理审批手续。
条件义务
-/
def check_9884e0b93c7b_25 : Clause := .duty "在公园和广场内设置各类宣传广告的" "" "依法办理审批手续"
theorem rule_9884e0b93c7b_25 (f : Key → Fact) :
    evaluate check_9884e0b93c7b_25 f = .opposed ↔ Opposed check_9884e0b93c7b_25 f :=
  opposed_iff _ _
example : probes check_9884e0b93c7b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第十七条（节选）　携犬人不听从劝阻或者违规进入的，管理者或者经营者应当及时报告相关部门。
条件义务
-/
def check_9b3fd1a20095_17 : Clause := .duty "携犬人不听从劝阻或者违规进入的" "管理者或者经营者" "及时报告相关部门"
theorem rule_9b3fd1a20095_17 (f : Key → Fact) :
    evaluate check_9b3fd1a20095_17 f = .opposed ↔ Opposed check_9b3fd1a20095_17 f :=
  opposed_iff _ _
example : probes check_9b3fd1a20095_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第二十一条（节选）　县、区人民政府应当设立犬只留检场所，并向社会公开留检场所的位置、电话等相关信息。
并列义务
-/
def check_9b3fd1a20095_21 : Clause := .both "县、区人民政府" "设立犬只留检场所" "向社会公开留检场所的位置、电话等相关信息"
theorem rule_9b3fd1a20095_21 (f : Key → Fact) :
    evaluate check_9b3fd1a20095_21 f = .opposed ↔ Opposed check_9b3fd1a20095_21 f :=
  opposed_iff _ _
example : probes check_9b3fd1a20095_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第五条（节选）　市、县（市、区）人民政府应当将古树名木保护纳入城乡建设总体规划，并对古树名木保护所需经费予以保障。
并列义务
-/
def check_e841f9f58b3b_5 : Clause := .both "市、县（市、区）人民政府" "将古树名木保护纳入城乡建设总体规划" "对古树名木保护所需经费予以保障"
theorem rule_e841f9f58b3b_5 (f : Key → Fact) :
    evaluate check_e841f9f58b3b_5 f = .opposed ↔ Opposed check_e841f9f58b3b_5 f :=
  opposed_iff _ _
example : probes check_e841f9f58b3b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十条（节选）　市林业、城市绿化行政管理部门应当建立本市古树名木图文数据档案，并报市绿化委员会。
并列义务
-/
def check_e841f9f58b3b_10 : Clause := .both "市林业、城市绿化行政管理部门" "建立本市古树名木图文数据档案" "报市绿化委员会"
theorem rule_e841f9f58b3b_10 (f : Key → Fact) :
    evaluate check_e841f9f58b3b_10 f = .opposed ↔ Opposed check_e841f9f58b3b_10 f :=
  opposed_iff _ _
example : probes check_e841f9f58b3b_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十五条（节选）　因特殊需要确需移植古树名木的，建设单位应当依法报林业、城市绿化行政管理部门审批。
条件义务
-/
def check_e841f9f58b3b_15 : Clause := .duty "因特殊需要确需移植古树名木的" "建设单位" "依法报林业、城市绿化行政管理部门审批"
theorem rule_e841f9f58b3b_15 (f : Key → Fact) :
    evaluate check_e841f9f58b3b_15 f = .opposed ↔ Opposed check_e841f9f58b3b_15 f :=
  opposed_iff _ _
example : probes check_e841f9f58b3b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第二十二条（节选）　举报情况属实的，应当对举报者给予适当奖励。
条件义务
-/
def check_e841f9f58b3b_22 : Clause := .duty "举报情况属实的" "" "对举报者给予适当奖励"
theorem rule_e841f9f58b3b_22 (f : Key → Fact) :
    evaluate check_e841f9f58b3b_22 f = .opposed ↔ Opposed check_e841f9f58b3b_22 f :=
  opposed_iff _ _
example : probes check_e841f9f58b3b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十八条（节选）　经审查符合规划要求的，市、县人民政府城乡规划主管部门应当在法定期限内核发建设用地规划许可证。
条件义务
-/
def check_a3a759068a4b_28 : Clause := .duty "经审查符合规划要求的" "市、县人民政府城乡规划主管部门" "在法定期限内核发建设用地规划许可证"
theorem rule_a3a759068a4b_28 (f : Key → Fact) :
    evaluate check_a3a759068a4b_28 f = .opposed ↔ Opposed check_a3a759068a4b_28 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十九条（节选）　在城市、镇规划区内新建、改建、扩建建筑物、构筑物以及道路、管线和其他工程建设的，建设单位或者个人应当依法向市、县人民政府城乡规划主管部门申请核发建设工程规划许可证。
条件义务
-/
def check_a3a759068a4b_29 : Clause := .duty "在城市、镇规划区内新建、改建、扩建建筑物、构筑物以及道路、管线和其他工程建设的" "建设单位或者个人" "依法向市、县人民政府城乡规划主管部门申请核发建设工程规划许可证"
theorem rule_a3a759068a4b_29 (f : Key → Fact) :
    evaluate check_a3a759068a4b_29 f = .opposed ↔ Opposed check_a3a759068a4b_29 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十三条（节选）　在城市、镇规划区内确需进行临时建设的，建设单位或者个人应当向市、县人民政府城乡规划主管部门申请取得临时建设工程规划许可证。
条件义务
-/
def check_a3a759068a4b_33 : Clause := .duty "在城市、镇规划区内确需进行临时建设的" "建设单位或者个人" "向市、县人民政府城乡规划主管部门申请取得临时建设工程规划许可证"
theorem rule_a3a759068a4b_33 (f : Key → Fact) :
    evaluate check_a3a759068a4b_33 f = .opposed ↔ Opposed check_a3a759068a4b_33 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十七条（节选）　确需变更的，建设单位或者个人应当向原审批部门提出申请。
条件义务
-/
def check_a3a759068a4b_37 : Clause := .duty "确需变更的" "建设单位或者个人" "向原审批部门提出申请"
theorem rule_a3a759068a4b_37 (f : Key → Fact) :
    evaluate check_a3a759068a4b_37 f = .opposed ↔ Opposed check_a3a759068a4b_37 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十八条（节选）　建设工程施工图与建设工程规划许可内容不一致的，建设主管部门或者其他主管部门不得为该建设工程办理施工许可手续或者开工手续。
条件禁止
-/
def check_a3a759068a4b_38 : Clause := .ban "建设工程施工图与建设工程规划许可内容不一致的" "建设主管部门或者其他主管部门" "为该建设工程办理施工许可手续或者开工手续"
theorem rule_a3a759068a4b_38 (f : Key → Fact) :
    evaluate check_a3a759068a4b_38 f = .opposed ↔ Opposed check_a3a759068a4b_38 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十四条（节选）　经审查符合规划要求的，市、县人民政府城乡规划主管部门应当在法定期限内核发乡村建设规划许可证。
条件义务
-/
def check_a3a759068a4b_44 : Clause := .duty "经审查符合规划要求的" "市、县人民政府城乡规划主管部门" "在法定期限内核发乡村建设规划许可证"
theorem rule_a3a759068a4b_44 (f : Key → Fact) :
    evaluate check_a3a759068a4b_44 f = .opposed ↔ Opposed check_a3a759068a4b_44 f :=
  opposed_iff _ _
example : probes check_a3a759068a4b_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十二条（节选）　公交设施用地符合《划拨用地目录》的，应当以划拨方式供地。
条件义务
-/
def check_f26ccb379476_12 : Clause := .duty "公交设施用地符合《划拨用地目录》的" "" "以划拨方式供地"
theorem rule_f26ccb379476_12 (f : Key → Fact) :
    evaluate check_f26ccb379476_12 f = .opposed ↔ Opposed check_f26ccb379476_12 f :=
  opposed_iff _ _
example : probes check_f26ccb379476_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十九条（节选）　设施污损的，设置单位应当及时清洗、维修、更新或者拆除。
条件义务
-/
def check_093afb1bf54f_19 : Clause := .duty "设施污损的" "设置单位" "及时清洗、维修、更新或者拆除"
theorem rule_093afb1bf54f_19 (f : Key → Fact) :
    evaluate check_093afb1bf54f_19 f = .opposed ↔ Opposed check_093afb1bf54f_19 f :=
  opposed_iff _ _
example : probes check_093afb1bf54f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十九条（节选）　因教学、科研以及其他特殊情况确需饲养的，应当经市容环境卫生行政主管部门批准。
条件义务
-/
def check_093afb1bf54f_39 : Clause := .duty "因教学、科研以及其他特殊情况确需饲养的" "" "经市容环境卫生行政主管部门批准"
theorem rule_093afb1bf54f_39 (f : Key → Fact) :
    evaluate check_093afb1bf54f_39 f = .opposed ↔ Opposed check_093afb1bf54f_39 f :=
  opposed_iff _ _
example : probes check_093afb1bf54f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十四条（节选）　确需修改的，必须经原批准机关批准。
条件义务
-/
def check_cb13cb02385b_14 : Clause := .duty "确需修改的" "" "经原批准机关批准"
theorem rule_cb13cb02385b_14 (f : Key → Fact) :
    evaluate check_cb13cb02385b_14 f = .opposed ↔ Opposed check_cb13cb02385b_14 f :=
  opposed_iff _ _
example : probes check_cb13cb02385b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十八条（节选）　在城市河渠管理范围内建设跨河、穿河、穿堤、破堤、临河的桥梁、码头、道路、渡口、管道、缆线、筑坝、围堰、取水、排水等工程设施的，建设单位应当依法报批。
条件义务
-/
def check_cb13cb02385b_18 : Clause := .duty "在城市河渠管理范围内建设跨河、穿河、穿堤、破堤、临河的桥梁、码头、道路、渡口、管道、缆线、筑坝、围堰、取水、排水等工程设施的" "建设单位" "依法报批"
theorem rule_cb13cb02385b_18 (f : Key → Fact) :
    evaluate check_cb13cb02385b_18 f = .opposed ↔ Opposed check_cb13cb02385b_18 f :=
  opposed_iff _ _
example : probes check_cb13cb02385b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第九条（节选）　绿地系统规划在实施中因特殊情况确需变更的，应当按照原批准程序重新审批。
条件义务
-/
def check_c00ed16539d1_9 : Clause := .duty "绿地系统规划在实施中因特殊情况确需变更的" "" "按照原批准程序重新审批"
theorem rule_c00ed16539d1_9 (f : Key → Fact) :
    evaluate check_c00ed16539d1_9 f = .opposed ↔ Opposed check_c00ed16539d1_9 f :=
  opposed_iff _ _
example : probes check_c00ed16539d1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第十三条（节选）　设置管线对树木生长有影响的，建设单位应当采取保护措施。
条件义务
-/
def check_c00ed16539d1_13 : Clause := .duty "设置管线对树木生长有影响的" "建设单位" "采取保护措施"
theorem rule_c00ed16539d1_13 (f : Key → Fact) :
    evaluate check_c00ed16539d1_13 f = .opposed ↔ Opposed check_c00ed16539d1_13 f :=
  opposed_iff _ _
example : probes check_c00ed16539d1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十七条（节选）　因公共利益需要使用高架线路下部空间的，不得影响城市轨道交通运营安全。
条件禁止
-/
def check_cbeff2c52096_27 : Clause := .ban "因公共利益需要使用高架线路下部空间的" "" "影响城市轨道交通运营安全"
theorem rule_cbeff2c52096_27 (f : Key → Fact) :
    evaluate check_cbeff2c52096_27 f = .opposed ↔ Opposed check_cbeff2c52096_27 f :=
  opposed_iff _ _
example : probes check_cbeff2c52096_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第五十二条（节选）　限制客流、暂停运营造成客流大量积压的，市交通运输主管部门应当采取疏运等应对措施。
条件义务
-/
def check_cbeff2c52096_52 : Clause := .duty "限制客流、暂停运营造成客流大量积压的" "市交通运输主管部门" "采取疏运等应对措施"
theorem rule_cbeff2c52096_52 (f : Key → Fact) :
    evaluate check_cbeff2c52096_52 f = .opposed ↔ Opposed check_cbeff2c52096_52 f :=
  opposed_iff _ _
example : probes check_cbeff2c52096_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十二条（节选）　矿产资源开采、加工企业应当采取洒水喷淋、运输道路硬化等抑尘措施，并按照规定进行生态修复。
并列义务
-/
def check_93b9ec6be6c3_32 : Clause := .both "矿产资源开采、加工企业" "采取洒水喷淋、运输道路硬化等抑尘措施" "按照规定进行生态修复"
theorem rule_93b9ec6be6c3_32 (f : Key → Fact) :
    evaluate check_93b9ec6be6c3_32 f = .opposed ↔ Opposed check_93b9ec6be6c3_32 f :=
  opposed_iff _ _
example : probes check_93b9ec6be6c3_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十四条（节选）　已建成的，应当逐步搬迁或者升级改造。
条件义务
-/
def check_93b9ec6be6c3_34 : Clause := .duty "已建成的" "" "逐步搬迁或者升级改造"
theorem rule_93b9ec6be6c3_34 (f : Key → Fact) :
    evaluate check_93b9ec6be6c3_34 f = .opposed ↔ Opposed check_93b9ec6be6c3_34 f :=
  opposed_iff _ _
example : probes check_93b9ec6be6c3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十八条（节选）　经批准临时占用城市道路设施的，应当按照有关规定交纳城市道路设施占用费。
条件义务
-/
def check_9ed1898c7425_28 : Clause := .duty "经批准临时占用城市道路设施的" "" "按照有关规定交纳城市道路设施占用费"
theorem rule_9ed1898c7425_28 (f : Key → Fact) :
    evaluate check_9ed1898c7425_28 f = .opposed ↔ Opposed check_9ed1898c7425_28 f :=
  opposed_iff _ _
example : probes check_9ed1898c7425_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十九条（节选）　经批准挖掘城市道路的，应当按有关规定交纳道路挖掘修费或者负责修复。
条件义务
-/
def check_9ed1898c7425_29 : Clause := .duty "经批准挖掘城市道路的" "" "按有关规定交纳道路挖掘修费或者负责修复"
theorem rule_9ed1898c7425_29 (f : Key → Fact) :
    evaluate check_9ed1898c7425_29 f = .opposed ↔ Opposed check_9ed1898c7425_29 f :=
  opposed_iff _ _
example : probes check_9ed1898c7425_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十八条（节选）　属于政府采购目录范围的，应当按照政府采购程序和有关规定执行。
条件义务
-/
def check_7af87f512e5e_18 : Clause := .duty "属于政府采购目录范围的" "" "按照政府采购程序和有关规定执行"
theorem rule_7af87f512e5e_18 (f : Key → Fact) :
    evaluate check_7af87f512e5e_18 f = .opposed ↔ Opposed check_7af87f512e5e_18 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_7af87f512e5e_23 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_7af87f512e5e_23 (f : Key → Fact) :
    evaluate check_7af87f512e5e_23 f = .opposed ↔ Opposed check_7af87f512e5e_23 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十四条（节选）　有关部门、单位和个人应当如实反映情况，并且提供必要的材料。
并列义务
-/
def check_7af87f512e5e_24 : Clause := .both "有关部门、单位和个人" "如实反映情况" "提供必要的材料"
theorem rule_7af87f512e5e_24 (f : Key → Fact) :
    evaluate check_7af87f512e5e_24 f = .opposed ↔ Opposed check_7af87f512e5e_24 f :=
  opposed_iff _ _
example : probes check_7af87f512e5e_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第五条（节选）　县（市、区）人民政府应当将村级道路管理养护工作纳入年度考核目标，并定期向市人民政府报告。
并列义务
-/
def check_51c67d151935_5 : Clause := .both "县（市、区）人民政府" "将村级道路管理养护工作纳入年度考核目标" "定期向市人民政府报告"
theorem rule_51c67d151935_5 (f : Key → Fact) :
    evaluate check_51c67d151935_5 f = .opposed ↔ Opposed check_51c67d151935_5 f :=
  opposed_iff _ _
example : probes check_51c67d151935_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第十九条（节选）　森林公园需要撤销、合并、改变或者变更隶属关系的，应当报经原批准机关批准。
条件义务
-/
def check_1e94a356f417_19 : Clause := .duty "森林公园需要撤销、合并、改变或者变更隶属关系的" "" "报经原批准机关批准"
theorem rule_1e94a356f417_19 (f : Key → Fact) :
    evaluate check_1e94a356f417_19 f = .opposed ↔ Opposed check_1e94a356f417_19 f :=
  opposed_iff _ _
example : probes check_1e94a356f417_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十二条（节选）　在河道、水库和渠道内新建、改建或者扩大排污口的，应当报生态环境部门审批。
条件义务
-/
def check_a9d4d3f23301_12 : Clause := .duty "在河道、水库和渠道内新建、改建或者扩大排污口的" "" "报生态环境部门审批"
theorem rule_a9d4d3f23301_12 (f : Key → Fact) :
    evaluate check_a9d4d3f23301_12 f = .opposed ↔ Opposed check_a9d4d3f23301_12 f :=
  opposed_iff _ _
example : probes check_a9d4d3f23301_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十三条（节选）　经批准的设计方案确需调整的，应当报原批准机关批准。
条件义务
-/
def check_2c8faa8e105d_13 : Clause := .duty "经批准的设计方案确需调整的" "" "报原批准机关批准"
theorem rule_2c8faa8e105d_13 (f : Key → Fact) :
    evaluate check_2c8faa8e105d_13 f = .opposed ↔ Opposed check_2c8faa8e105d_13 f :=
  opposed_iff _ _
example : probes check_2c8faa8e105d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十六条（节选）　损坏、丢失的，应当及时更换或者补设。
条件义务
-/
def check_2c8faa8e105d_16 : Clause := .duty "损坏、丢失的" "" "及时更换或者补设"
theorem rule_2c8faa8e105d_16 (f : Key → Fact) :
    evaluate check_2c8faa8e105d_16 f = .opposed ↔ Opposed check_2c8faa8e105d_16 f :=
  opposed_iff _ _
example : probes check_2c8faa8e105d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十九条（节选）　市人民政府应当组织有关部门定期对公园的保护和管理情况进行检查，并向市人大常委会报告。
并列义务
-/
def check_2c8faa8e105d_19 : Clause := .both "市人民政府" "组织有关部门定期对公园的保护和管理情况进行检查" "向市人大常委会报告"
theorem rule_2c8faa8e105d_19 (f : Key → Fact) :
    evaluate check_2c8faa8e105d_19 f = .opposed ↔ Opposed check_2c8faa8e105d_19 f :=
  opposed_iff _ _
example : probes check_2c8faa8e105d_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十八条（节选）　需要搭建舞台、展台等临时建筑设施的，不得影响游客游览。
条件禁止
-/
def check_2c8faa8e105d_28 : Clause := .ban "需要搭建舞台、展台等临时建筑设施的" "" "影响游客游览"
theorem rule_2c8faa8e105d_28 (f : Key → Fact) :
    evaluate check_2c8faa8e105d_28 f = .opposed ↔ Opposed check_2c8faa8e105d_28 f :=
  opposed_iff _ _
example : probes check_2c8faa8e105d_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十八条（节选）　市自然资源和规划主管部门应当会同市林业等部门定期开展全市湿地资源调查评价工作，并逐步完善湿地资源动态监测网络。
并列义务
-/
def check_feaebb307d06_28 : Clause := .both "市自然资源和规划主管部门" "会同市林业等部门定期开展全市湿地资源调查评价工作" "逐步完善湿地资源动态监测网络"
theorem rule_feaebb307d06_28 (f : Key → Fact) :
    evaluate check_feaebb307d06_28 f = .opposed ↔ Opposed check_feaebb307d06_28 f :=
  opposed_iff _ _
example : probes check_feaebb307d06_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第六条（节选）　市、县、区人民政府应当将环境保护教育纳入国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_bc61a6a7e48a_6 : Clause := .both "市、县、区人民政府" "将环境保护教育纳入国民经济和社会发展规划" "组织实施"
theorem rule_bc61a6a7e48a_6 (f : Key → Fact) :
    evaluate check_bc61a6a7e48a_6 f = .opposed ↔ Opposed check_bc61a6a7e48a_6 f :=
  opposed_iff _ _
example : probes check_bc61a6a7e48a_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十四条（节选）　计划用水单位通过调整产品和产业结构、改革工艺、建设中水设施和雨水利用设施等节水措施减少实际用水量的，节约用水管理机构不得核减其下年度用水计划指标。
条件禁止
-/
def check_e0e9044255aa_14 : Clause := .ban "计划用水单位通过调整产品和产业结构、改革工艺、建设中水设施和雨水利用设施等节水措施减少实际用水量的" "节约用水管理机构" "核减其下年度用水计划指标"
theorem rule_e0e9044255aa_14 (f : Key → Fact) :
    evaluate check_e0e9044255aa_14 f = .opposed ↔ Opposed check_e0e9044255aa_14 f :=
  opposed_iff _ _
example : probes check_e0e9044255aa_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十六条（节选）　节水设施未经验收或者验收不合格的，不得擅自投入使用。
条件禁止
-/
def check_e0e9044255aa_26 : Clause := .ban "节水设施未经验收或者验收不合格的" "" "擅自投入使用"
theorem rule_e0e9044255aa_26 (f : Key → Fact) :
    evaluate check_e0e9044255aa_26 f = .opposed ↔ Opposed check_e0e9044255aa_26 f :=
  opposed_iff _ _
example : probes check_e0e9044255aa_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十二条（节选）　具有二个以上洗车位的，应当建立循环用水系统。
条件义务
-/
def check_e0e9044255aa_32 : Clause := .duty "具有二个以上洗车位的" "" "建立循环用水系统"
theorem rule_e0e9044255aa_32 (f : Key → Fact) :
    evaluate check_e0e9044255aa_32 f = .opposed ↔ Opposed check_e0e9044255aa_32 f :=
  opposed_iff _ _
example : probes check_e0e9044255aa_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十一条（节选）　因看管不善造成交通事故的，应当由携带人承担相应责任。
条件义务
-/
def check_1a070ede4f66_31 : Clause := .duty "因看管不善造成交通事故的" "" "由携带人承担相应责任"
theorem rule_1a070ede4f66_31 (f : Key → Fact) :
    evaluate check_1a070ede4f66_31 f = .opposed ↔ Opposed check_1a070ede4f66_31 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关管理部门应当制订应对自然灾害、恶劣气象条件以及其他人为、自然突发事件的交通安全应急、救援预案，并且组织演练。
并列义务
-/
def check_1a070ede4f66_32 : Clause := .both "市、县（市、区）人民政府及其有关管理部门" "制订应对自然灾害、恶劣气象条件以及其他人为、自然突发事件的交通安全应急、救援预案" "组织演练"
theorem rule_1a070ede4f66_32 (f : Key → Fact) :
    evaluate check_1a070ede4f66_32 f = .opposed ↔ Opposed check_1a070ede4f66_32 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十九条（节选）　协商不成的，公安机关交通管理部门应当在规定的时限内制作交通事故认定书。
条件义务
-/
def check_1a070ede4f66_39 : Clause := .duty "协商不成的" "公安机关交通管理部门" "在规定的时限内制作交通事故认定书"
theorem rule_1a070ede4f66_39 (f : Key → Fact) :
    evaluate check_1a070ede4f66_39 f = .opposed ↔ Opposed check_1a070ede4f66_39 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第四十七条（节选）　对申请材料不齐全或者不符合法定形式的，应当当场一次性告知申请人需要补正的全部内容。
条件义务
-/
def check_1a070ede4f66_47 : Clause := .duty "对申请材料不齐全或者不符合法定形式的" "" "当场一次性告知申请人需要补正的全部内容"
theorem rule_1a070ede4f66_47 (f : Key → Fact) :
    evaluate check_1a070ede4f66_47 f = .opposed ↔ Opposed check_1a070ede4f66_47 f :=
  opposed_iff _ _
example : probes check_1a070ede4f66_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_1a591a385af0_15 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_1a591a385af0_15 (f : Key → Fact) :
    evaluate check_1a591a385af0_15 f = .opposed ↔ Opposed check_1a591a385af0_15 f :=
  opposed_iff _ _
example : probes check_1a591a385af0_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第八条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_75a7336ad78d_8 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_75a7336ad78d_8 (f : Key → Fact) :
    evaluate check_75a7336ad78d_8 f = .opposed ↔ Opposed check_75a7336ad78d_8 f :=
  opposed_iff _ _
example : probes check_75a7336ad78d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十二条（节选）　参加人已经集合的，应当负责解散。
条件义务
-/
def check_75a7336ad78d_12 : Clause := .duty "参加人已经集合的" "" "负责解散"
theorem rule_75a7336ad78d_12 (f : Key → Fact) :
    evaluate check_75a7336ad78d_12 f = .opposed ↔ Opposed check_75a7336ad78d_12 f :=
  opposed_iff _ _
example : probes check_75a7336ad78d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第三条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护工作纳入本级国民经济和社会发展规划，并设立非物质文化遗产保护专项资金。
并列义务
-/
def check_aef6dd94e169_3 : Clause := .both "市、县（市、区）人民政府" "将非物质文化遗产保护工作纳入本级国民经济和社会发展规划" "设立非物质文化遗产保护专项资金"
theorem rule_aef6dd94e169_3 (f : Key → Fact) :
    evaluate check_aef6dd94e169_3 f = .opposed ↔ Opposed check_aef6dd94e169_3 f :=
  opposed_iff _ _
example : probes check_aef6dd94e169_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立本级非物质文化遗产代表性项目名录，并向上一级文化主管部门推荐非物质文化遗产代表性项目。
并列义务
-/
def check_aef6dd94e169_5 : Clause := .both "市、县（市、区）人民政府" "建立本级非物质文化遗产代表性项目名录" "向上一级文化主管部门推荐非物质文化遗产代表性项目"
theorem rule_aef6dd94e169_5 (f : Key → Fact) :
    evaluate check_aef6dd94e169_5 f = .opposed ↔ Opposed check_aef6dd94e169_5 f :=
  opposed_iff _ _
example : probes check_aef6dd94e169_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第七条（节选）　对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的，应当按照项目保护规划要求实行严格保护。
条件义务
-/
def check_aef6dd94e169_7 : Clause := .duty "对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的" "" "按照项目保护规划要求实行严格保护"
theorem rule_aef6dd94e169_7 (f : Key → Fact) :
    evaluate check_aef6dd94e169_7 f = .opposed ↔ Opposed check_aef6dd94e169_7 f :=
  opposed_iff _ _
example : probes check_aef6dd94e169_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第九条（节选）　市、县（市、区）人民政府应当重点加强对濒临消失的非物质文化遗产代表性项目的保护，并建立濒临消失的非物质文化遗产代表性项目名录。
并列义务
-/
def check_aef6dd94e169_9 : Clause := .both "市、县（市、区）人民政府" "重点加强对濒临消失的非物质文化遗产代表性项目的保护" "建立濒临消失的非物质文化遗产代表性项目名录"
theorem rule_aef6dd94e169_9 (f : Key → Fact) :
    evaluate check_aef6dd94e169_9 f = .opposed ↔ Opposed check_aef6dd94e169_9 f :=
  opposed_iff _ _
example : probes check_aef6dd94e169_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十七条（节选）　未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_aef6dd94e169_17 : Clause := .ban "未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_aef6dd94e169_17 (f : Key → Fact) :
    evaluate check_aef6dd94e169_17 f = .opposed ↔ Opposed check_aef6dd94e169_17 f :=
  opposed_iff _ _
example : probes check_aef6dd94e169_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
