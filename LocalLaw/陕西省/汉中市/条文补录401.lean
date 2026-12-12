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

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十二条（节选）　物业服务人应当制定物业服务区域内突发公共事件应急预案，并定期组织演练。
并列义务
-/
def check_6e1c84881818_22 : Clause := .both "物业服务人" "制定物业服务区域内突发公共事件应急预案" "定期组织演练"
theorem rule_6e1c84881818_22 (f : Key → Fact) :
    evaluate check_6e1c84881818_22 f = .opposed ↔ Opposed check_6e1c84881818_22 f :=
  opposed_iff _ _
example : probes check_6e1c84881818_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十六条（节选）　建设单位、物业服务人利用物业服务区域内共有部分、共用设施设备进行经营的，应当经业主共同决定。
条件义务
-/
def check_6e1c84881818_26 : Clause := .duty "建设单位、物业服务人利用物业服务区域内共有部分、共用设施设备进行经营的" "" "经业主共同决定"
theorem rule_6e1c84881818_26 (f : Key → Fact) :
    evaluate check_6e1c84881818_26 f = .opposed ↔ Opposed check_6e1c84881818_26 f :=
  opposed_iff _ _
example : probes check_6e1c84881818_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十六条（节选）　委托物业服务人承担公共服务事项的，应当向物业服务人支付相应费用。
条件义务
-/
def check_6e1c84881818_46 : Clause := .duty "委托物业服务人承担公共服务事项的" "" "向物业服务人支付相应费用"
theorem rule_6e1c84881818_46 (f : Key → Fact) :
    evaluate check_6e1c84881818_46 f = .opposed ↔ Opposed check_6e1c84881818_46 f :=
  opposed_iff _ _
example : probes check_6e1c84881818_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十条（节选）　已建农村供水工程不符合国家有关供水工程技术规范的，市、县（区）人民政府应当采取措施限期改造达标。
条件义务
-/
def check_30ee02ec2b22_10 : Clause := .duty "已建农村供水工程不符合国家有关供水工程技术规范的" "市、县（区）人民政府" "采取措施限期改造达标"
theorem rule_30ee02ec2b22_10 (f : Key → Fact) :
    evaluate check_30ee02ec2b22_10 f = .opposed ↔ Opposed check_30ee02ec2b22_10 f :=
  opposed_iff _ _
example : probes check_30ee02ec2b22_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_38e1a8e9af7a_23 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_38e1a8e9af7a_23 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_23 f = .opposed ↔ Opposed check_38e1a8e9af7a_23 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第三十条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_38e1a8e9af7a_30 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_38e1a8e9af7a_30 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_30 f = .opposed ↔ Opposed check_38e1a8e9af7a_30 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十六条（节选）　报请批准的法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_38e1a8e9af7a_46 : Clause := .duty "报请批准的法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_38e1a8e9af7a_46 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_46 f = .opposed ↔ Opposed check_38e1a8e9af7a_46 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十九条（节选）　市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_38e1a8e9af7a_59 : Clause := .duty "市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_38e1a8e9af7a_59 (f : Key → Fact) :
    evaluate check_38e1a8e9af7a_59 f = .opposed ↔ Opposed check_38e1a8e9af7a_59 f :=
  opposed_iff _ _
example : probes check_38e1a8e9af7a_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十六条（节选）　其他区域的建设工程在现场搅拌砂浆机的，应当配备降尘防尘装置。
条件义务
-/
def check_dec71b6852e1_26 : Clause := .duty "其他区域的建设工程在现场搅拌砂浆机的" "" "配备降尘防尘装置"
theorem rule_dec71b6852e1_26 (f : Key → Fact) :
    evaluate check_dec71b6852e1_26 f = .opposed ↔ Opposed check_dec71b6852e1_26 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_dec71b6852e1_30 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_dec71b6852e1_30 (f : Key → Fact) :
    evaluate check_dec71b6852e1_30 f = .opposed ↔ Opposed check_dec71b6852e1_30 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十二条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_dec71b6852e1_32 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_dec71b6852e1_32 (f : Key → Fact) :
    evaluate check_dec71b6852e1_32 f = .opposed ↔ Opposed check_dec71b6852e1_32 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十四条（节选）　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照有关规定向公安机关申请许可。
条件义务
-/
def check_dec71b6852e1_34 : Clause := .duty "举办焰火晚会以及其他大型焰火燃放活动的" "主办单位" "按照有关规定向公安机关申请许可"
theorem rule_dec71b6852e1_34 (f : Key → Fact) :
    evaluate check_dec71b6852e1_34 f = .opposed ↔ Opposed check_dec71b6852e1_34 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十四条（节选）　可能发生重污染天气的，应当及时向市人民政府报告。
条件义务
-/
def check_dec71b6852e1_44 : Clause := .duty "可能发生重污染天气的" "" "及时向市人民政府报告"
theorem rule_dec71b6852e1_44 (f : Key → Fact) :
    evaluate check_dec71b6852e1_44 f = .opposed ↔ Opposed check_dec71b6852e1_44 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十七条（节选）　生态环境主管部门应当及时对突发环境事件产生的大气污染物进行监测，并向社会公布监测信息。
并列义务
-/
def check_dec71b6852e1_47 : Clause := .both "生态环境主管部门" "及时对突发环境事件产生的大气污染物进行监测" "向社会公布监测信息"
theorem rule_dec71b6852e1_47 (f : Key → Fact) :
    evaluate check_dec71b6852e1_47 f = .opposed ↔ Opposed check_dec71b6852e1_47 f :=
  opposed_iff _ _
example : probes check_dec71b6852e1_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十四条（节选）　设置机动车临时停靠区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围等内容。
条件义务
-/
def check_81c89f070323_34 : Clause := .duty "设置机动车临时停靠区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围等内容"
theorem rule_81c89f070323_34 (f : Key → Fact) :
    evaluate check_81c89f070323_34 f = .opposed ↔ Opposed check_81c89f070323_34 f :=
  opposed_iff _ _
example : probes check_81c89f070323_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十二条（节选）　市、县（区）生态环境行政主管部门应当将企业事业单位和其他生产经营者破坏水质的环境违法信息纳入环保诚信档案，并依法向社会公布违法者的名单。
并列义务
-/
def check_119ab8d99c60_12 : Clause := .both "市、县（区）生态环境行政主管部门" "将企业事业单位和其他生产经营者破坏水质的环境违法信息纳入环保诚信档案" "依法向社会公布违法者的名单"
theorem rule_119ab8d99c60_12 (f : Key → Fact) :
    evaluate check_119ab8d99c60_12 f = .opposed ↔ Opposed check_119ab8d99c60_12 f :=
  opposed_iff _ _
example : probes check_119ab8d99c60_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第十六条（节选）　市、县（区）林业行政主管部门应当将汉江干支流两岸直观坡面、湖库周边、饮用水水源保护区等重要生态区内的林地优先划入生态公益林保护范围，并向社会公布。
并列义务
-/
def check_119ab8d99c60_16 : Clause := .both "市、县（区）林业行政主管部门" "将汉江干支流两岸直观坡面、湖库周边、饮用水水源保护区等重要生态区内的林地优先划入生态公益林保护范围" "向社会公布"
theorem rule_119ab8d99c60_16 (f : Key → Fact) :
    evaluate check_119ab8d99c60_16 f = .opposed ↔ Opposed check_119ab8d99c60_16 f :=
  opposed_iff _ _
example : probes check_119ab8d99c60_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十条（节选）　对生物资源或者水域生态造成影响的，应当修建过鱼设施或者采取增殖放流等补救措施。
条件义务
-/
def check_119ab8d99c60_20 : Clause := .duty "对生物资源或者水域生态造成影响的" "" "修建过鱼设施或者采取增殖放流等补救措施"
theorem rule_119ab8d99c60_20 (f : Key → Fact) :
    evaluate check_119ab8d99c60_20 f = .opposed ↔ Opposed check_119ab8d99c60_20 f :=
  opposed_iff _ _
example : probes check_119ab8d99c60_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十四条（节选）　未取得排污许可证的，不得排放污染物。
条件禁止
-/
def check_119ab8d99c60_24 : Clause := .ban "未取得排污许可证的" "" "排放污染物"
theorem rule_119ab8d99c60_24 (f : Key → Fact) :
    evaluate check_119ab8d99c60_24 f = .opposed ↔ Opposed check_119ab8d99c60_24 f :=
  opposed_iff _ _
example : probes check_119ab8d99c60_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
