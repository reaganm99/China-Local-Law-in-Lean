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

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十六条（节选）　在医疗活动中采用现代科学技术方法的，应当有利于保持和发挥中医药特色和优势。
条件义务
-/
def check_c552c996af78_16 : Clause := .duty "在医疗活动中采用现代科学技术方法的" "" "有利于保持和发挥中医药特色和优势"
theorem rule_c552c996af78_16 (f : Key → Fact) :
    evaluate check_c552c996af78_16 f = .opposed ↔ Opposed check_c552c996af78_16 f :=
  opposed_iff _ _
example : probes check_c552c996af78_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十五条（节选）　因置换土地造成被置换土地利害关系人合法权益损失的，应当给予合理补偿。
条件义务
-/
def check_8cf4d2f42fa4_25 : Clause := .duty "因置换土地造成被置换土地利害关系人合法权益损失的" "" "给予合理补偿"
theorem rule_8cf4d2f42fa4_25 (f : Key → Fact) :
    evaluate check_8cf4d2f42fa4_25 f = .opposed ↔ Opposed check_8cf4d2f42fa4_25 f :=
  opposed_iff _ _
example : probes check_8cf4d2f42fa4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第十九条（节选）　未经许可的，不得从事职业中介活动。
条件禁止
-/
def check_0d5e7ec4a0ea_19 : Clause := .ban "未经许可的" "" "从事职业中介活动"
theorem rule_0d5e7ec4a0ea_19 (f : Key → Fact) :
    evaluate check_0d5e7ec4a0ea_19 f = .opposed ↔ Opposed check_0d5e7ec4a0ea_19 f :=
  opposed_iff _ _
example : probes check_0d5e7ec4a0ea_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十六条（节选）　人力资源服务机构通过互联网提供人力资源服务的，应当遵守国家有关网络安全、互联网信息服务管理的规定。
条件义务
-/
def check_0d5e7ec4a0ea_36 : Clause := .duty "人力资源服务机构通过互联网提供人力资源服务的" "" "遵守国家有关网络安全、互联网信息服务管理的规定"
theorem rule_0d5e7ec4a0ea_36 (f : Key → Fact) :
    evaluate check_0d5e7ec4a0ea_36 f = .opposed ↔ Opposed check_0d5e7ec4a0ea_36 f :=
  opposed_iff _ _
example : probes check_0d5e7ec4a0ea_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会全体会议报告或者向提案人说明。
条件义务
-/
def check_52d9ef2a5f71_21 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会全体会议报告或者向提案人说明"
theorem rule_52d9ef2a5f71_21 (f : Key → Fact) :
    evaluate check_52d9ef2a5f71_21 f = .opposed ↔ Opposed check_52d9ef2a5f71_21 f :=
  opposed_iff _ _
example : probes check_52d9ef2a5f71_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十一条（节选）　在专门委员会、常务委员会工作委员会会议上答复的，有关专门委员会、常务委员会工作委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_52d9ef2a5f71_41 : Clause := .duty "在专门委员会、常务委员会工作委员会会议上答复的" "有关专门委员会、常务委员会工作委员会" "向常务委员会或者主任会议提出报告"
theorem rule_52d9ef2a5f71_41 (f : Key → Fact) :
    evaluate check_52d9ef2a5f71_41 f = .opposed ↔ Opposed check_52d9ef2a5f71_41 f :=
  opposed_iff _ _
example : probes check_52d9ef2a5f71_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_39dd36ea59f5_50 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_39dd36ea59f5_50 (f : Key → Fact) :
    evaluate check_39dd36ea59f5_50 f = .opposed ↔ Opposed check_39dd36ea59f5_50 f :=
  opposed_iff _ _
example : probes check_39dd36ea59f5_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十五条（节选）　两名以上人民调解员参加调解的，人民调解委员会应当确定一名调解主持人。
条件义务
-/
def check_5f75d21c9deb_25 : Clause := .duty "两名以上人民调解员参加调解的" "人民调解委员会" "确定一名调解主持人"
theorem rule_5f75d21c9deb_25 (f : Key → Fact) :
    evaluate check_5f75d21c9deb_25 f = .opposed ↔ Opposed check_5f75d21c9deb_25 f :=
  opposed_iff _ _
example : probes check_5f75d21c9deb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十六条（节选）　纠纷当事人有正当理由要求人民调解员回避的，人民调解委员会应当予以调换。
条件义务
-/
def check_5f75d21c9deb_26 : Clause := .duty "纠纷当事人有正当理由要求人民调解员回避的" "人民调解委员会" "予以调换"
theorem rule_5f75d21c9deb_26 (f : Key → Fact) :
    evaluate check_5f75d21c9deb_26 f = .opposed ↔ Opposed check_5f75d21c9deb_26 f :=
  opposed_iff _ _
example : probes check_5f75d21c9deb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十条（节选）　人民调解委员会调解纠纷需要有关单位或者个人配合的，有关单位、组织或者个人应当予以支持和配合。
条件义务
-/
def check_5f75d21c9deb_30 : Clause := .duty "人民调解委员会调解纠纷需要有关单位或者个人配合的" "有关单位、组织或者个人" "予以支持和配合"
theorem rule_5f75d21c9deb_30 (f : Key → Fact) :
    evaluate check_5f75d21c9deb_30 f = .opposed ↔ Opposed check_5f75d21c9deb_30 f :=
  opposed_iff _ _
example : probes check_5f75d21c9deb_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十二条（节选）　当事人要求制作书面调解协议的，应当制作书面调解协议。
条件义务
-/
def check_5f75d21c9deb_32 : Clause := .duty "当事人要求制作书面调解协议的" "" "制作书面调解协议"
theorem rule_5f75d21c9deb_32 (f : Key → Fact) :
    evaluate check_5f75d21c9deb_32 f = .opposed ↔ Opposed check_5f75d21c9deb_32 f :=
  opposed_iff _ _
example : probes check_5f75d21c9deb_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十八条（节选）　经人民调解委员会调解达成调解协议的，当事人应当按照调解协议履行自己的义务。
条件义务
-/
def check_5f75d21c9deb_38 : Clause := .duty "经人民调解委员会调解达成调解协议的" "当事人" "按照调解协议履行自己的义务"
theorem rule_5f75d21c9deb_38 (f : Key → Fact) :
    evaluate check_5f75d21c9deb_38 f = .opposed ↔ Opposed check_5f75d21c9deb_38 f :=
  opposed_iff _ _
example : probes check_5f75d21c9deb_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第十二条（节选）　依法确需对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等强制措施的，应当严格按照法定权限、条件、程序进行。
条件义务
-/
def check_7d5f79c19065_12 : Clause := .duty "依法确需对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等强制措施的" "" "严格按照法定权限、条件、程序进行"
theorem rule_7d5f79c19065_12 (f : Key → Fact) :
    evaluate check_7d5f79c19065_12 f = .opposed ↔ Opposed check_7d5f79c19065_12 f :=
  opposed_iff _ _
example : probes check_7d5f79c19065_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十八条（节选）　有效期届满需要延长的，生产企业应当在有效期届满前三个月申请再注册。
条件义务
-/
def check_96f5d98f296a_18 : Clause := .duty "有效期届满需要延长的" "生产企业" "在有效期届满前三个月申请再注册"
theorem rule_96f5d98f296a_18 (f : Key → Fact) :
    evaluate check_96f5d98f296a_18 f = .opposed ↔ Opposed check_96f5d98f296a_18 f :=
  opposed_iff _ _
example : probes check_96f5d98f296a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第七条（节选）　举报人不愿签名或者盖章的，应当在笔录中注明。
条件义务
-/
def check_b7a54b5d0b4a_7 : Clause := .duty "举报人不愿签名或者盖章的" "" "在笔录中注明"
theorem rule_b7a54b5d0b4a_7 (f : Key → Fact) :
    evaluate check_b7a54b5d0b4a_7 f = .opposed ↔ Opposed check_b7a54b5d0b4a_7 f :=
  opposed_iff _ _
example : probes check_b7a54b5d0b4a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十七条（节选）　不愿公开接受奖励的，应当尊重举报人的意愿。
条件义务
-/
def check_b7a54b5d0b4a_17 : Clause := .duty "不愿公开接受奖励的" "" "尊重举报人的意愿"
theorem rule_b7a54b5d0b4a_17 (f : Key → Fact) :
    evaluate check_b7a54b5d0b4a_17 f = .opposed ↔ Opposed check_b7a54b5d0b4a_17 f :=
  opposed_iff _ _
example : probes check_b7a54b5d0b4a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第十四条（节选）　因特殊情况需要调整公共文化设施建设用地的，应当重新确定建设用地再进行调整。
条件义务
-/
def check_4856bd18d1e6_14 : Clause := .duty "因特殊情况需要调整公共文化设施建设用地的" "" "重新确定建设用地再进行调整"
theorem rule_4856bd18d1e6_14 (f : Key → Fact) :
    evaluate check_4856bd18d1e6_14 f = .opposed ↔ Opposed check_4856bd18d1e6_14 f :=
  opposed_iff _ _
example : probes check_4856bd18d1e6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第二十三条（节选）　公共文化设施开放收取费用的，应当每月定期向中小学生免费开放。
条件义务
-/
def check_4856bd18d1e6_23 : Clause := .duty "公共文化设施开放收取费用的" "" "每月定期向中小学生免费开放"
theorem rule_4856bd18d1e6_23 (f : Key → Fact) :
    evaluate check_4856bd18d1e6_23 f = .opposed ↔ Opposed check_4856bd18d1e6_23 f :=
  opposed_iff _ _
example : probes check_4856bd18d1e6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十三条（节选）　新建、改建公路的，施工单位应当按照规定设置明显的施工标志、安全标志和相应的防护设施。
条件义务
-/
def check_d932bb9df816_23 : Clause := .duty "新建、改建公路的" "施工单位" "按照规定设置明显的施工标志、安全标志和相应的防护设施"
theorem rule_d932bb9df816_23 (f : Key → Fact) :
    evaluate check_d932bb9df816_23 f = .opposed ↔ Opposed check_d932bb9df816_23 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十七条（节选）　公路养护作业单位需要临时占用公路路面进行日常性养护作业的，应当保证通行和养护作业的安全。
条件义务
-/
def check_d932bb9df816_27 : Clause := .duty "公路养护作业单位需要临时占用公路路面进行日常性养护作业的" "" "保证通行和养护作业的安全"
theorem rule_d932bb9df816_27 (f : Key → Fact) :
    evaluate check_d932bb9df816_27 f = .opposed ↔ Opposed check_d932bb9df816_27 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十七条（节选）　特定路段对车辆的总体外廓尺寸、总质量、轴载质量有特别限制的，车辆驾驶人应当遵守特别限制标准。
条件义务
-/
def check_d932bb9df816_37 : Clause := .duty "特定路段对车辆的总体外廓尺寸、总质量、轴载质量有特别限制的" "车辆驾驶人" "遵守特别限制标准"
theorem rule_d932bb9df816_37 (f : Key → Fact) :
    evaluate check_d932bb9df816_37 f = .opposed ↔ Opposed check_d932bb9df816_37 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十九条（节选）　损毁特别严重的，事件发生地人民政府应当及时组织抢修。
条件义务
-/
def check_d932bb9df816_49 : Clause := .duty "损毁特别严重的" "事件发生地人民政府" "及时组织抢修"
theorem rule_d932bb9df816_49 (f : Key → Fact) :
    evaluate check_d932bb9df816_49 f = .opposed ↔ Opposed check_d932bb9df816_49 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十八条（节选）　车辆在高速公路上发生故障不能立即修复的，车辆驾驶人应当报告公安机关交通管理部门或者收费公路经营企业。
条件义务
-/
def check_d932bb9df816_58 : Clause := .duty "车辆在高速公路上发生故障不能立即修复的" "车辆驾驶人" "报告公安机关交通管理部门或者收费公路经营企业"
theorem rule_d932bb9df816_58 (f : Key → Fact) :
    evaluate check_d932bb9df816_58 f = .opposed ↔ Opposed check_d932bb9df816_58 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十四条（节选）　乡道的超限运输认定标准需要作出特别规定的，县级交通运输主管部门或者乡（镇）人民政府应当按照乡道的设计标准在公路出入口公示。
条件义务
-/
def check_d932bb9df816_64 : Clause := .duty "乡道的超限运输认定标准需要作出特别规定的" "县级交通运输主管部门或者乡（镇）人民政府" "按照乡道的设计标准在公路出入口公示"
theorem rule_d932bb9df816_64 (f : Key → Fact) :
    evaluate check_d932bb9df816_64 f = .opposed ↔ Opposed check_d932bb9df816_64 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十九条（节选）　损坏公路、公路附属设施的，当事人应当恢复原状或者赔偿经济损失。
条件义务
-/
def check_ac112346eb59_19 : Clause := .duty "损坏公路、公路附属设施的" "当事人" "恢复原状或者赔偿经济损失"
theorem rule_ac112346eb59_19 (f : Key → Fact) :
    evaluate check_ac112346eb59_19 f = .opposed ↔ Opposed check_ac112346eb59_19 f :=
  opposed_iff _ _
example : probes check_ac112346eb59_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十九条（节选）　在公路建筑控制区内埋设、架设管线、电缆等设施或者设置非公路标志的，应当经交通运输主管部门批准。
条件义务
-/
def check_ac112346eb59_29 : Clause := .duty "在公路建筑控制区内埋设、架设管线、电缆等设施或者设置非公路标志的" "" "经交通运输主管部门批准"
theorem rule_ac112346eb59_29 (f : Key → Fact) :
    evaluate check_ac112346eb59_29 f = .opposed ↔ Opposed check_ac112346eb59_29 f :=
  opposed_iff _ _
example : probes check_ac112346eb59_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十五条（节选）　对个人做出五千元以上、对单位做出二万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_ac112346eb59_35 : Clause := .duty "对个人做出五千元以上、对单位做出二万元以上罚款处罚决定的" "" "告知当事人有要求举行听证的权利"
theorem rule_ac112346eb59_35 (f : Key → Fact) :
    evaluate check_ac112346eb59_35 f = .opposed ↔ Opposed check_ac112346eb59_35 f :=
  opposed_iff _ _
example : probes check_ac112346eb59_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十条（节选）　因生产的农业机械产品不符合质量标准而给销售者或使用者造成人身伤害和财产损失的，生产企业应当承担相应的法律责任。
条件义务
-/
def check_711a5c838513_10 : Clause := .duty "因生产的农业机械产品不符合质量标准而给销售者或使用者造成人身伤害和财产损失的" "生产企业" "承担相应的法律责任"
theorem rule_711a5c838513_10 (f : Key → Fact) :
    evaluate check_711a5c838513_10 f = .opposed ↔ Opposed check_711a5c838513_10 f :=
  opposed_iff _ _
example : probes check_711a5c838513_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十三条（节选）　因抢救受伤人员变动现场的，应当标明位置。
条件义务
-/
def check_711a5c838513_23 : Clause := .duty "因抢救受伤人员变动现场的" "" "标明位置"
theorem rule_711a5c838513_23 (f : Key → Fact) :
    evaluate check_711a5c838513_23 f = .opposed ↔ Opposed check_711a5c838513_23 f :=
  opposed_iff _ _
example : probes check_711a5c838513_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第五十七条（节选）　出租汽车行业管理机构做出停业整顿、吊销出租汽车经营许可证件和车辆营运证件或者对个人做出五千元以上、对单位做出二万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_10a1aa0ae19d_57 : Clause := .duty "出租汽车行业管理机构做出停业整顿、吊销出租汽车经营许可证件和车辆营运证件或者对个人做出五千元以上、对单位做出二万元以上罚款处罚决定的" "" "告知当事人有要求举行听证的权利"
theorem rule_10a1aa0ae19d_57 (f : Key → Fact) :
    evaluate check_10a1aa0ae19d_57 f = .opposed ↔ Opposed check_10a1aa0ae19d_57 f :=
  opposed_iff _ _
example : probes check_10a1aa0ae19d_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十八条（节选）　劳动保障行政部门之间因劳动监察管辖发生争议的，应当报请共同的上一级劳动保障行政部门指定管辖。
条件义务
-/
def check_f5b1dab6d0c9_18 : Clause := .duty "劳动保障行政部门之间因劳动监察管辖发生争议的" "" "报请共同的上一级劳动保障行政部门指定管辖"
theorem rule_f5b1dab6d0c9_18 (f : Key → Fact) :
    evaluate check_f5b1dab6d0c9_18 f = .opposed ↔ Opposed check_f5b1dab6d0c9_18 f :=
  opposed_iff _ _
example : probes check_f5b1dab6d0c9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十条（节选）　发生因涉及患者死亡、重度人身残疾等重大医疗纠纷或者因医疗纠纷引发群体性事件的，医疗机构应当按照规定及时向所在地县级以上卫生健康主管部门报告。
条件义务
-/
def check_de60116f8dbe_10 : Clause := .duty "发生因涉及患者死亡、重度人身残疾等重大医疗纠纷或者因医疗纠纷引发群体性事件的" "医疗机构" "按照规定及时向所在地县级以上卫生健康主管部门报告"
theorem rule_de60116f8dbe_10 (f : Key → Fact) :
    evaluate check_de60116f8dbe_10 f = .opposed ↔ Opposed check_de60116f8dbe_10 f :=
  opposed_iff _ _
example : probes check_de60116f8dbe_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十五条（节选）　医患双方经协商达成一致的，应当签订书面和解协议书。
条件义务
-/
def check_de60116f8dbe_15 : Clause := .duty "医患双方经协商达成一致的" "" "签订书面和解协议书"
theorem rule_de60116f8dbe_15 (f : Key → Fact) :
    evaluate check_de60116f8dbe_15 f = .opposed ↔ Opposed check_de60116f8dbe_15 f :=
  opposed_iff _ _
example : probes check_de60116f8dbe_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第九条（节选）　华山风景名胜区详细规划确需修改的，应当报原审批机关批准。
条件义务
-/
def check_c4b4f35d218b_9 : Clause := .duty "华山风景名胜区详细规划确需修改的" "" "报原审批机关批准"
theorem rule_c4b4f35d218b_9 (f : Key → Fact) :
    evaluate check_c4b4f35d218b_9 f = .opposed ↔ Opposed check_c4b4f35d218b_9 f :=
  opposed_iff _ _
example : probes check_c4b4f35d218b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十七条（节选）　确因工程技术原因无法避开的，应当进行科学论证。
条件义务
-/
def check_d3e0ed22b841_37 : Clause := .duty "确因工程技术原因无法避开的" "" "进行科学论证"
theorem rule_d3e0ed22b841_37 (f : Key → Fact) :
    evaluate check_d3e0ed22b841_37 f = .opposed ↔ Opposed check_d3e0ed22b841_37 f :=
  opposed_iff _ _
example : probes check_d3e0ed22b841_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第十二条（节选）　确需飞行的，应当按照国家法律、法规规定经有关部门批准。
条件义务
-/
def check_956a310048d6_12 : Clause := .duty "确需飞行的" "" "按照国家法律、法规规定经有关部门批准"
theorem rule_956a310048d6_12 (f : Key → Fact) :
    evaluate check_956a310048d6_12 f = .opposed ↔ Opposed check_956a310048d6_12 f :=
  opposed_iff _ _
example : probes check_956a310048d6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十条（节选）　向公安机关等其他国家机关、组织报告的，相关国家机关、组织应当立即移送国家安全机关处理。
条件义务
-/
def check_956a310048d6_20 : Clause := .duty "向公安机关等其他国家机关、组织报告的" "相关国家机关、组织" "立即移送国家安全机关处理"
theorem rule_956a310048d6_20 (f : Key → Fact) :
    evaluate check_956a310048d6_20 f = .opposed ↔ Opposed check_956a310048d6_20 f :=
  opposed_iff _ _
example : probes check_956a310048d6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第十四条（节选）　司法鉴定机构变更原登记事项的，应当向省司法行政部门申请变更登记。
条件义务
-/
def check_081fce7e2528_14 : Clause := .duty "司法鉴定机构变更原登记事项的" "" "向省司法行政部门申请变更登记"
theorem rule_081fce7e2528_14 (f : Key → Fact) :
    evaluate check_081fce7e2528_14 f = .opposed ↔ Opposed check_081fce7e2528_14 f :=
  opposed_iff _ _
example : probes check_081fce7e2528_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十一条（节选）　诉讼活动中需要进行司法鉴定的，办案机关应当委托省级司法行政部门编入名册的司法鉴定机构进行鉴定。
条件义务
-/
def check_081fce7e2528_21 : Clause := .duty "诉讼活动中需要进行司法鉴定的" "办案机关" "委托省级司法行政部门编入名册的司法鉴定机构进行鉴定"
theorem rule_081fce7e2528_21 (f : Key → Fact) :
    evaluate check_081fce7e2528_21 f = .opposed ↔ Opposed check_081fce7e2528_21 f :=
  opposed_iff _ _
example : probes check_081fce7e2528_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十四条（节选）　司法鉴定人对鉴定意见有分歧的，应当注明。
条件义务
-/
def check_081fce7e2528_34 : Clause := .duty "司法鉴定人对鉴定意见有分歧的" "" "注明"
theorem rule_081fce7e2528_34 (f : Key → Fact) :
    evaluate check_081fce7e2528_34 f = .opposed ↔ Opposed check_081fce7e2528_34 f :=
  opposed_iff _ _
example : probes check_081fce7e2528_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十四条（节选）　县级以上人民政府应当按照规定对审议意见进行研究处理，并自收到审议意见之日起六个月内向本级人民代表大会常务委员会报告研究处理情况以及对存在问题的整改问责情况。
并列义务
-/
def check_b507347d699a_34 : Clause := .both "县级以上人民政府" "按照规定对审议意见进行研究处理" "自收到审议意见之日起六个月内向本级人民代表大会常务委员会报告研究处理情况以及对存在问题的整改问责情况"
theorem rule_b507347d699a_34 (f : Key → Fact) :
    evaluate check_b507347d699a_34 f = .opposed ↔ Opposed check_b507347d699a_34 f :=
  opposed_iff _ _
example : probes check_b507347d699a_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十二条（节选）　县级以上人民政府应当对上述子报告查出的问题进行整改问责，并按照要求向本级人民代表大会常务委员会报告整改问责情况。
并列义务
-/
def check_b507347d699a_42 : Clause := .both "县级以上人民政府" "对上述子报告查出的问题进行整改问责" "按照要求向本级人民代表大会常务委员会报告整改问责情况"
theorem rule_b507347d699a_42 (f : Key → Fact) :
    evaluate check_b507347d699a_42 f = .opposed ↔ Opposed check_b507347d699a_42 f :=
  opposed_iff _ _
example : probes check_b507347d699a_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十五条（节选）　县级以上人民代表大会常务委员会对本级人民政府未按照规定报送国有资产管理情况报告、国有资产管理审计情况专项报告、审计查出突出问题整改结果的，应当责令本级人民政府及时整改纠正。
条件义务
-/
def check_b507347d699a_45 : Clause := .duty "县级以上人民代表大会常务委员会对本级人民政府未按照规定报送国有资产管理情况报告、国有资产管理审计情况专项报告、审计查出突出问题整改结果的" "" "责令本级人民政府及时整改纠正"
theorem rule_b507347d699a_45 (f : Key → Fact) :
    evaluate check_b507347d699a_45 f = .opposed ↔ Opposed check_b507347d699a_45 f :=
  opposed_iff _ _
example : probes check_b507347d699a_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第九条（节选）　通过备案审查电子信息系统报送备案的，应当按照本规定和系统要求上传备案文件电子文本。
条件义务
-/
def check_94ecc577ad9b_9 : Clause := .duty "通过备案审查电子信息系统报送备案的" "" "按照本规定和系统要求上传备案文件电子文本"
theorem rule_94ecc577ad9b_9 (f : Key → Fact) :
    evaluate check_94ecc577ad9b_9 f = .opposed ↔ Opposed check_94ecc577ad9b_9 f :=
  opposed_iff _ _
example : probes check_94ecc577ad9b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十八条（节选）　因原料、工艺改变导致固体废物属性发生变化的，企业应当及时予以鉴别。
条件义务
-/
def check_6f3bf14badb0_18 : Clause := .duty "因原料、工艺改变导致固体废物属性发生变化的" "企业" "及时予以鉴别"
theorem rule_6f3bf14badb0_18 (f : Key → Fact) :
    evaluate check_6f3bf14badb0_18 f = .opposed ↔ Opposed check_6f3bf14badb0_18 f :=
  opposed_iff _ _
example : probes check_6f3bf14badb0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十四条（节选）　收集、贮存、运输、利用、处置危险废物的单位应当按照国家规定建立危险废物经营情况记录簿，并如实记录。
并列义务
-/
def check_6f3bf14badb0_34 : Clause := .both "收集、贮存、运输、利用、处置危险废物的单位" "按照国家规定建立危险废物经营情况记录簿" "如实记录"
theorem rule_6f3bf14badb0_34 (f : Key → Fact) :
    evaluate check_6f3bf14badb0_34 f = .opposed ↔ Opposed check_6f3bf14badb0_34 f :=
  opposed_iff _ _
example : probes check_6f3bf14badb0_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十五条（节选）　转移危险废物的，应当按照国家规定填写、运行危险废物电子或者纸质转移联单。
条件义务
-/
def check_6f3bf14badb0_35 : Clause := .duty "转移危险废物的" "" "按照国家规定填写、运行危险废物电子或者纸质转移联单"
theorem rule_6f3bf14badb0_35 (f : Key → Fact) :
    evaluate check_6f3bf14badb0_35 f = .opposed ↔ Opposed check_6f3bf14badb0_35 f :=
  opposed_iff _ _
example : probes check_6f3bf14badb0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十七条（节选）　属于危险废物的，应当委托具有相应许可资质的单位进行无害化处置。
条件义务
-/
def check_6f3bf14badb0_47 : Clause := .duty "属于危险废物的" "" "委托具有相应许可资质的单位进行无害化处置"
theorem rule_6f3bf14badb0_47 (f : Key → Fact) :
    evaluate check_6f3bf14badb0_47 f = .opposed ↔ Opposed check_6f3bf14badb0_47 f :=
  opposed_iff _ _
example : probes check_6f3bf14badb0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二条（节选）　农业、林业、水利系统的国有土地使用权出让用于非农业建设项目的，必须遵守相关的法律、法规。
条件义务
-/
def check_550fe6edd2e0_2 : Clause := .duty "农业、林业、水利系统的国有土地使用权出让用于非农业建设项目的" "" "遵守相关的法律、法规"
theorem rule_550fe6edd2e0_2 (f : Key → Fact) :
    evaluate check_550fe6edd2e0_2 f = .opposed ↔ Opposed check_550fe6edd2e0_2 f :=
  opposed_iff _ _
example : probes check_550fe6edd2e0_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十三条（节选）　已有地下水取水工程未安装计量设施的，应当按照水行政主管部门规定的期限安装。
条件义务
-/
def check_5cbe3c1717c0_23 : Clause := .duty "已有地下水取水工程未安装计量设施的" "" "按照水行政主管部门规定的期限安装"
theorem rule_5cbe3c1717c0_23 (f : Key → Fact) :
    evaluate check_5cbe3c1717c0_23 f = .opposed ↔ Opposed check_5cbe3c1717c0_23 f :=
  opposed_iff _ _
example : probes check_5cbe3c1717c0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十四条（节选）　为公共利益需要使用监测数据资料的，应当无偿提供。
条件义务
-/
def check_5cbe3c1717c0_44 : Clause := .duty "为公共利益需要使用监测数据资料的" "" "无偿提供"
theorem rule_5cbe3c1717c0_44 (f : Key → Fact) :
    evaluate check_5cbe3c1717c0_44 f = .opposed ↔ Opposed check_5cbe3c1717c0_44 f :=
  opposed_iff _ _
example : probes check_5cbe3c1717c0_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十六条（节选）　县级以上水行政主管部门对个人作出五千元以上、对单位作出五万元以上罚款处罚的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_5cbe3c1717c0_56 : Clause := .duty "县级以上水行政主管部门对个人作出五千元以上、对单位作出五万元以上罚款处罚的" "" "告知当事人有要求举行听证的权利"
theorem rule_5cbe3c1717c0_56 (f : Key → Fact) :
    evaluate check_5cbe3c1717c0_56 f = .opposed ↔ Opposed check_5cbe3c1717c0_56 f :=
  opposed_iff _ _
example : probes check_5cbe3c1717c0_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_83bf6fcfef56_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_83bf6fcfef56_24 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_24 f = .opposed ↔ Opposed check_83bf6fcfef56_24 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
条件义务
-/
def check_83bf6fcfef56_30 : Clause := .duty "对意见没有采纳的" "" "向常务委员会组成人员和有关方面作出说明"
theorem rule_83bf6fcfef56_30 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_30 f = .opposed ↔ Opposed check_83bf6fcfef56_30 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十二条（节选）　省和设区的市人民政府或者有关部门未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_83bf6fcfef56_62 : Clause := .duty "省和设区的市人民政府或者有关部门未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_83bf6fcfef56_62 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_62 f = .opposed ↔ Opposed check_83bf6fcfef56_62 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十二条（节选）　设区的市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的，应当予以说明。
条件义务
-/
def check_83bf6fcfef56_72 : Clause := .duty "设区的市人民代表大会常务委员会报请批准的地方性法规与省人民政府规章相关规定不一致的" "" "予以说明"
theorem rule_83bf6fcfef56_72 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_72 f = .opposed ↔ Opposed check_83bf6fcfef56_72 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十条（节选）　设定临时性的行政许可实施满一年需要继续实施的，应当提请省人民代表大会及其常务委员会制定地方性法规。
条件义务
-/
def check_83bf6fcfef56_80 : Clause := .duty "设定临时性的行政许可实施满一年需要继续实施的" "" "提请省人民代表大会及其常务委员会制定地方性法规"
theorem rule_83bf6fcfef56_80 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_80 f = .opposed ↔ Opposed check_83bf6fcfef56_80 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十二条（节选）　对地质灾害防治规划内容存在重大分歧意见的，县级以上自然资源主管部门应当组织听证。
条件义务
-/
def check_370b732889c7_12 : Clause := .duty "对地质灾害防治规划内容存在重大分歧意见的" "县级以上自然资源主管部门" "组织听证"
theorem rule_370b732889c7_12 (f : Key → Fact) :
    evaluate check_370b732889c7_12 f = .opposed ↔ Opposed check_370b732889c7_12 f :=
  opposed_iff _ _
example : probes check_370b732889c7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十九条（节选）　其他部门或者村（居）民委员会接到报告的，应当立即转报当地人民政府或者应急管理、自然资源部门。
条件义务
-/
def check_370b732889c7_29 : Clause := .duty "其他部门或者村（居）民委员会接到报告的" "" "立即转报当地人民政府或者应急管理、自然资源部门"
theorem rule_370b732889c7_29 (f : Key → Fact) :
    evaluate check_370b732889c7_29 f = .opposed ↔ Opposed check_370b732889c7_29 f :=
  opposed_iff _ _
example : probes check_370b732889c7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第三十九条（节选）　供水价格低于合理成本的，应当按照法定程序调整价格或者由政府给予补贴。
条件义务
-/
def check_d676c5667999_39 : Clause := .duty "供水价格低于合理成本的" "" "按照法定程序调整价格或者由政府给予补贴"
theorem rule_d676c5667999_39 (f : Key → Fact) :
    evaluate check_d676c5667999_39 f = .opposed ↔ Opposed check_d676c5667999_39 f :=
  opposed_iff _ _
example : probes check_d676c5667999_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第四十七条（节选）　对单位处以五万元以上罚款、对个人处以二千元以上罚款的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_d676c5667999_47 : Clause := .duty "对单位处以五万元以上罚款、对个人处以二千元以上罚款的" "" "告知当事人有要求举行听证的权利"
theorem rule_d676c5667999_47 (f : Key → Fact) :
    evaluate check_d676c5667999_47 f = .opposed ↔ Opposed check_d676c5667999_47 f :=
  opposed_iff _ _
example : probes check_d676c5667999_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十一条（节选）　当事人合法权益受到损害的，应当给予补偿。
条件义务
-/
def check_ec7ce2025d74_51 : Clause := .duty "当事人合法权益受到损害的" "" "给予补偿"
theorem rule_ec7ce2025d74_51 (f : Key → Fact) :
    evaluate check_ec7ce2025d74_51 f = .opposed ↔ Opposed check_ec7ce2025d74_51 f :=
  opposed_iff _ _
example : probes check_ec7ce2025d74_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十四条（节选）　地下管线工程需要占用绿地、河道等施工的，建设单位应当向有关行政主管部门办理相应手续。
条件义务
-/
def check_9243aba48f93_24 : Clause := .duty "地下管线工程需要占用绿地、河道等施工的" "建设单位" "向有关行政主管部门办理相应手续"
theorem rule_9243aba48f93_24 (f : Key → Fact) :
    evaluate check_9243aba48f93_24 f = .opposed ↔ Opposed check_9243aba48f93_24 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十六条（节选）　各类地下管线在规划中采用地下管线综合管廊技术的，应当以综合管廊的形式与所依附的城市道路同步建设。
条件义务
-/
def check_9243aba48f93_36 : Clause := .duty "各类地下管线在规划中采用地下管线综合管廊技术的" "" "以综合管廊的形式与所依附的城市道路同步建设"
theorem rule_9243aba48f93_36 (f : Key → Fact) :
    evaluate check_9243aba48f93_36 f = .opposed ↔ Opposed check_9243aba48f93_36 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五十一条（节选）　地下管线工程施工过程中发现未建档地下管线的，建设单位应当向当地县级以上规划或者建设行政主管部门报告。
条件义务
-/
def check_9243aba48f93_51 : Clause := .duty "地下管线工程施工过程中发现未建档地下管线的" "建设单位" "向当地县级以上规划或者建设行政主管部门报告"
theorem rule_9243aba48f93_51 (f : Key → Fact) :
    evaluate check_9243aba48f93_51 f = .opposed ↔ Opposed check_9243aba48f93_51 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十二条（节选）　出现破旧、污损的，应当及时清洗、修复、更换。
条件义务
-/
def check_2e08932e9c88_22 : Clause := .duty "出现破旧、污损的" "" "及时清洗、修复、更换"
theorem rule_2e08932e9c88_22 (f : Key → Fact) :
    evaluate check_2e08932e9c88_22 f = .opposed ↔ Opposed check_2e08932e9c88_22 f :=
  opposed_iff _ _
example : probes check_2e08932e9c88_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三十一条（节选）　出现破旧、污损的，应当及时清洗、粉饰、更换。
条件义务
-/
def check_2e08932e9c88_31 : Clause := .duty "出现破旧、污损的" "" "及时清洗、粉饰、更换"
theorem rule_2e08932e9c88_31 (f : Key → Fact) :
    evaluate check_2e08932e9c88_31 f = .opposed ↔ Opposed check_2e08932e9c88_31 f :=
  opposed_iff _ _
example : probes check_2e08932e9c88_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十九条（节选）　需要移动挖掘位置、扩大挖掘面积、延长挖掘时间的，应当提前办理变更审批手续。
条件义务
-/
def check_791e915abcf8_19 : Clause := .duty "需要移动挖掘位置、扩大挖掘面积、延长挖掘时间的" "" "提前办理变更审批手续"
theorem rule_791e915abcf8_19 (f : Key → Fact) :
    evaluate check_791e915abcf8_19 f = .opposed ↔ Opposed check_791e915abcf8_19 f :=
  opposed_iff _ _
example : probes check_791e915abcf8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十三条（节选）　造成设施损坏的，应当修复或赔偿。
条件义务
-/
def check_791e915abcf8_23 : Clause := .duty "造成设施损坏的" "" "修复或赔偿"
theorem rule_791e915abcf8_23 (f : Key → Fact) :
    evaluate check_791e915abcf8_23 f = .opposed ↔ Opposed check_791e915abcf8_23 f :=
  opposed_iff _ _
example : probes check_791e915abcf8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十二条（节选）　需要改装、拆除、迁移、连接供水、供热、燃气管道设施的，应当依法审批后施工。
条件义务
-/
def check_791e915abcf8_32 : Clause := .duty "需要改装、拆除、迁移、连接供水、供热、燃气管道设施的" "" "依法审批后施工"
theorem rule_791e915abcf8_32 (f : Key → Fact) :
    evaluate check_791e915abcf8_32 f = .opposed ↔ Opposed check_791e915abcf8_32 f :=
  opposed_iff _ _
example : probes check_791e915abcf8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十条（节选）　因结构变更或增加成本需变更房地产价格的，应当与预购人协商一致。
条件义务
-/
def check_08a127f5685d_20 : Clause := .duty "因结构变更或增加成本需变更房地产价格的" "" "与预购人协商一致"
theorem rule_08a127f5685d_20 (f : Key → Fact) :
    evaluate check_08a127f5685d_20 f = .opposed ↔ Opposed check_08a127f5685d_20 f :=
  opposed_iff _ _
example : probes check_08a127f5685d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十二条（节选）　房地产价格评估人员同评估当事人有利害关系的，应当回避。
条件义务
-/
def check_08a127f5685d_42 : Clause := .duty "房地产价格评估人员同评估当事人有利害关系的" "" "回避"
theorem rule_08a127f5685d_42 (f : Key → Fact) :
    evaluate check_08a127f5685d_42 f = .opposed ↔ Opposed check_08a127f5685d_42 f :=
  opposed_iff _ _
example : probes check_08a127f5685d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十三条（节选）　查封、扣押的物品属非法物品的，应当移送有关部门处理。
条件义务
-/
def check_472d861e4bd9_13 : Clause := .duty "查封、扣押的物品属非法物品的" "" "移送有关部门处理"
theorem rule_472d861e4bd9_13 (f : Key → Fact) :
    evaluate check_472d861e4bd9_13 f = .opposed ↔ Opposed check_472d861e4bd9_13 f :=
  opposed_iff _ _
example : probes check_472d861e4bd9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三十二条（节选）　城市管理综合执法主管部门需要有关单位依照职责实施认定、鉴定、检验、检测或者提供相关资料的，有关单位应当予以配合。
条件义务
-/
def check_472d861e4bd9_32 : Clause := .duty "城市管理综合执法主管部门需要有关单位依照职责实施认定、鉴定、检验、检测或者提供相关资料的" "有关单位" "予以配合"
theorem rule_472d861e4bd9_32 (f : Key → Fact) :
    evaluate check_472d861e4bd9_32 f = .opposed ↔ Opposed check_472d861e4bd9_32 f :=
  opposed_iff _ _
example : probes check_472d861e4bd9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十二条（节选）　确需变更的，应当按照法定程序报批。
条件义务
-/
def check_71781dd3b785_12 : Clause := .duty "确需变更的" "" "按照法定程序报批"
theorem rule_71781dd3b785_12 (f : Key → Fact) :
    evaluate check_71781dd3b785_12 f = .opposed ↔ Opposed check_71781dd3b785_12 f :=
  opposed_iff _ _
example : probes check_71781dd3b785_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十一条（节选）　建设工程涉及绿化工程的，城乡规划主管部门应当会同城镇绿化主管部门对绿化工程是否符合规划条件进行核实。
条件义务
-/
def check_71781dd3b785_21 : Clause := .duty "建设工程涉及绿化工程的" "城乡规划主管部门" "会同城镇绿化主管部门对绿化工程是否符合规划条件进行核实"
theorem rule_71781dd3b785_21 (f : Key → Fact) :
    evaluate check_71781dd3b785_21 f = .opposed ↔ Opposed check_71781dd3b785_21 f :=
  opposed_iff _ _
example : probes check_71781dd3b785_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十九条（节选）　单位和个人移植树木未成活的，应当补植相应的树木。
条件义务
-/
def check_71781dd3b785_29 : Clause := .duty "单位和个人移植树木未成活的" "" "补植相应的树木"
theorem rule_71781dd3b785_29 (f : Key → Fact) :
    evaluate check_71781dd3b785_29 f = .opposed ↔ Opposed check_71781dd3b785_29 f :=
  opposed_iff _ _
example : probes check_71781dd3b785_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第三十三条（节选）　树木影响居住采光、通风和公共设施运行安全的，城镇绿化主管部门和镇人民政府应当及时组织修剪。
条件义务
-/
def check_71781dd3b785_33 : Clause := .duty "树木影响居住采光、通风和公共设施运行安全的" "城镇绿化主管部门和镇人民政府" "及时组织修剪"
theorem rule_71781dd3b785_33 (f : Key → Fact) :
    evaluate check_71781dd3b785_33 f = .opposed ↔ Opposed check_71781dd3b785_33 f :=
  opposed_iff _ _
example : probes check_71781dd3b785_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十一条（节选）　城镇绿化主管部门做出对个人处三千元以上、对单位处三万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
条件义务
-/
def check_71781dd3b785_41 : Clause := .duty "城镇绿化主管部门做出对个人处三千元以上、对单位处三万元以上罚款处罚决定的" "" "告知当事人有要求听证的权利"
theorem rule_71781dd3b785_41 (f : Key → Fact) :
    evaluate check_71781dd3b785_41 f = .opposed ↔ Opposed check_71781dd3b785_41 f :=
  opposed_iff _ _
example : probes check_71781dd3b785_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十一条（节选）　政务部门应当明确开放范围、开放方式等，并报本级大数据主管部门批准后开放。
并列义务
-/
def check_81c10b79a073_31 : Clause := .both "政务部门" "明确开放范围、开放方式等" "报本级大数据主管部门批准后开放"
theorem rule_81c10b79a073_31 (f : Key → Fact) :
    evaluate check_81c10b79a073_31 f = .opposed ↔ Opposed check_81c10b79a073_31 f :=
  opposed_iff _ _
example : probes check_81c10b79a073_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十二条（节选）　数据收集、持有、管理、使用等负有数据安全责任的单位和个人向境外提供数据的，应当依法进行数据出境安全评估和审查。
条件义务
-/
def check_81c10b79a073_72 : Clause := .duty "数据收集、持有、管理、使用等负有数据安全责任的单位和个人向境外提供数据的" "" "依法进行数据出境安全评估和审查"
theorem rule_81c10b79a073_72 (f : Key → Fact) :
    evaluate check_81c10b79a073_72 f = .opposed ↔ Opposed check_81c10b79a073_72 f :=
  opposed_iff _ _
example : probes check_81c10b79a073_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三十六条（节选）　不符合大气污染防治标准或者要求的，不得生产、销售。
条件禁止
-/
def check_580eaeaf8397_36 : Clause := .ban "不符合大气污染防治标准或者要求的" "" "生产、销售"
theorem rule_580eaeaf8397_36 (f : Key → Fact) :
    evaluate check_580eaeaf8397_36 f = .opposed ↔ Opposed check_580eaeaf8397_36 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三十七条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_580eaeaf8397_37 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_580eaeaf8397_37 (f : Key → Fact) :
    evaluate check_580eaeaf8397_37 f = .opposed ↔ Opposed check_580eaeaf8397_37 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十五条（节选）　未经检验或检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_580eaeaf8397_45 : Clause := .ban "未经检验或检验不合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_580eaeaf8397_45 (f : Key → Fact) :
    evaluate check_580eaeaf8397_45 f = .opposed ↔ Opposed check_580eaeaf8397_45 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十三条（节选）　无法密闭的，应当采取有效措施减少废气排放。
条件义务
-/
def check_580eaeaf8397_53 : Clause := .duty "无法密闭的" "" "采取有效措施减少废气排放"
theorem rule_580eaeaf8397_53 (f : Key → Fact) :
    evaluate check_580eaeaf8397_53 f = .opposed ↔ Opposed check_580eaeaf8397_53 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十四条（节选）　经监测不合格的，不得投入使用。
条件禁止
-/
def check_580eaeaf8397_54 : Clause := .ban "经监测不合格的" "" "投入使用"
theorem rule_580eaeaf8397_54 (f : Key → Fact) :
    evaluate check_580eaeaf8397_54 f = .opposed ↔ Opposed check_580eaeaf8397_54 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十三条（节选）　其他区域的建设工程在现场搅拌砂浆的，应当配备降尘防尘装置。
条件义务
-/
def check_580eaeaf8397_63 : Clause := .duty "其他区域的建设工程在现场搅拌砂浆的" "" "配备降尘防尘装置"
theorem rule_580eaeaf8397_63 (f : Key → Fact) :
    evaluate check_580eaeaf8397_63 f = .opposed ↔ Opposed check_580eaeaf8397_63 f :=
  opposed_iff _ _
example : probes check_580eaeaf8397_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十八条（节选）　因见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的，当地县（市、区）人民政府应当采取措施给予帮扶。
条件义务
-/
def check_4ca281ff9f8d_18 : Clause := .duty "因见义勇为负伤人员不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的" "当地县（市、区）人民政府" "采取措施给予帮扶"
theorem rule_4ca281ff9f8d_18 (f : Key → Fact) :
    evaluate check_4ca281ff9f8d_18 f = .opposed ↔ Opposed check_4ca281ff9f8d_18 f :=
  opposed_iff _ _
example : probes check_4ca281ff9f8d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十三条（节选）　见义勇为人员及其亲属因见义勇为致使其人身、财产安全受到危害或者威胁的，公安机关及有关部门和单位应当及时采取措施予以保护。
条件义务
-/
def check_4ca281ff9f8d_23 : Clause := .duty "见义勇为人员及其亲属因见义勇为致使其人身、财产安全受到危害或者威胁的" "公安机关及有关部门和单位" "及时采取措施予以保护"
theorem rule_4ca281ff9f8d_23 (f : Key → Fact) :
    evaluate check_4ca281ff9f8d_23 f = .opposed ↔ Opposed check_4ca281ff9f8d_23 f :=
  opposed_iff _ _
example : probes check_4ca281ff9f8d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十六条（节选）　见义勇为人员因见义勇为行为需要法律援助的，法律援助机构应当提供法律援助。
条件义务
-/
def check_4ca281ff9f8d_26 : Clause := .duty "见义勇为人员因见义勇为行为需要法律援助的" "法律援助机构" "提供法律援助"
theorem rule_4ca281ff9f8d_26 (f : Key → Fact) :
    evaluate check_4ca281ff9f8d_26 f = .opposed ↔ Opposed check_4ca281ff9f8d_26 f :=
  opposed_iff _ _
example : probes check_4ca281ff9f8d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十六条（节选）　筹备设立包括新建、改建、重建、恢复宗教活动场所的，应当按照国务院《宗教事务条例》的规定审批登记。
条件义务
-/
def check_c35710361adb_16 : Clause := .duty "筹备设立包括新建、改建、重建、恢复宗教活动场所的" "" "按照国务院《宗教事务条例》的规定审批登记"
theorem rule_c35710361adb_16 (f : Key → Fact) :
    evaluate check_c35710361adb_16 f = .opposed ↔ Opposed check_c35710361adb_16 f :=
  opposed_iff _ _
example : probes check_c35710361adb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十一条（节选）　涉及文物保护的，应当按照文物保护法律法规有关规定执行。
条件义务
-/
def check_c35710361adb_21 : Clause := .duty "涉及文物保护的" "" "按照文物保护法律法规有关规定执行"
theorem rule_c35710361adb_21 (f : Key → Fact) :
    evaluate check_c35710361adb_21 f = .opposed ↔ Opposed check_c35710361adb_21 f :=
  opposed_iff _ _
example : probes check_c35710361adb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十八条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_d267e6151080_18 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾适龄儿童、少年随班就读" "为其学习、康复提供帮助"
theorem rule_d267e6151080_18 (f : Key → Fact) :
    evaluate check_d267e6151080_18 f = .opposed ↔ Opposed check_d267e6151080_18 f :=
  opposed_iff _ _
example : probes check_d267e6151080_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十二条（节选）　建设单位未执行本办法第九、十、十一条规定的，规划、建设部门不得发给其建设项目规划许可证和施工许可证。
条件禁止
-/
def check_b125842349c3_12 : Clause := .ban "建设单位未执行本办法第九、十、十一条规定的" "规划、建设部门" "发给其建设项目规划许可证和施工许可证"
theorem rule_b125842349c3_12 (f : Key → Fact) :
    evaluate check_b125842349c3_12 f = .opposed ↔ Opposed check_b125842349c3_12 f :=
  opposed_iff _ _
example : probes check_b125842349c3_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十二条（节选）　农村集体经济组织成员结婚后在迁入地取得承包地的，迁入地的集体经济组织应当书面告知迁出地的农村集体经济组织。
条件义务
-/
def check_f9e96bf302b1_12 : Clause := .duty "农村集体经济组织成员结婚后在迁入地取得承包地的" "迁入地的集体经济组织" "书面告知迁出地的农村集体经济组织"
theorem rule_f9e96bf302b1_12 (f : Key → Fact) :
    evaluate check_f9e96bf302b1_12 f = .opposed ↔ Opposed check_f9e96bf302b1_12 f :=
  opposed_iff _ _
example : probes check_f9e96bf302b1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十三条（节选）　分户后的农村承包经营户应当依据分配协议与发包方分别签订书面承包合同，并依法申请土地承包经营权转移登记。
并列义务
-/
def check_f9e96bf302b1_13 : Clause := .both "分户后的农村承包经营户" "依据分配协议与发包方分别签订书面承包合同" "依法申请土地承包经营权转移登记"
theorem rule_f9e96bf302b1_13 (f : Key → Fact) :
    evaluate check_f9e96bf302b1_13 f = .opposed ↔ Opposed check_f9e96bf302b1_13 f :=
  opposed_iff _ _
example : probes check_f9e96bf302b1_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十九条（节选）　农民专业合作社自主申请注销登记的，农业农村、市场监督管理、税务等部门应当为其提供便利服务。
条件义务
-/
def check_b9076149f48b_49 : Clause := .duty "农民专业合作社自主申请注销登记的" "农业农村、市场监督管理、税务等部门" "为其提供便利服务"
theorem rule_b9076149f48b_49 (f : Key → Fact) :
    evaluate check_b9076149f48b_49 f = .opposed ↔ Opposed check_b9076149f48b_49 f :=
  opposed_iff _ _
example : probes check_b9076149f48b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十三条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_ea4629deffd2_23 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_ea4629deffd2_23 (f : Key → Fact) :
    evaluate check_ea4629deffd2_23 f = .opposed ↔ Opposed check_ea4629deffd2_23 f :=
  opposed_iff _ _
example : probes check_ea4629deffd2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第四条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_9820746e7b81_4 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_9820746e7b81_4 (f : Key → Fact) :
    evaluate check_9820746e7b81_4 f = .opposed ↔ Opposed check_9820746e7b81_4 f :=
  opposed_iff _ _
example : probes check_9820746e7b81_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十一条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安机关报案。
条件义务
-/
def check_9820746e7b81_21 : Clause := .duty "学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的" "" "及时向公安机关报案"
theorem rule_9820746e7b81_21 (f : Key → Fact) :
    evaluate check_9820746e7b81_21 f = .opposed ↔ Opposed check_9820746e7b81_21 f :=
  opposed_iff _ _
example : probes check_9820746e7b81_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十三条（节选）　法律、法规或者相关法律制度需要修改完善的，应当向制定机关提出修改建议。
条件义务
-/
def check_221747cf4789_33 : Clause := .duty "法律、法规或者相关法律制度需要修改完善的" "" "向制定机关提出修改建议"
theorem rule_221747cf4789_33 (f : Key → Fact) :
    evaluate check_221747cf4789_33 f = .opposed ↔ Opposed check_221747cf4789_33 f :=
  opposed_iff _ _
example : probes check_221747cf4789_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十九条（节选）　常务委员会办事机构应当对制定机关的报备工作进行督促检查，并对存在问题进行通报。
并列义务
-/
def check_221747cf4789_39 : Clause := .both "常务委员会办事机构" "对制定机关的报备工作进行督促检查" "对存在问题进行通报"
theorem rule_221747cf4789_39 (f : Key → Fact) :
    evaluate check_221747cf4789_39 f = .opposed ↔ Opposed check_221747cf4789_39 f :=
  opposed_iff _ _
example : probes check_221747cf4789_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十三条（节选）　提供材料的公民要求对提供材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_221747cf4789_53 : Clause := .duty "提供材料的公民要求对提供材料来源保密的" "调查委员会" "予以保密"
theorem rule_221747cf4789_53 (f : Key → Fact) :
    evaluate check_221747cf4789_53 f = .opposed ↔ Opposed check_221747cf4789_53 f :=
  opposed_iff _ _
example : probes check_221747cf4789_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十九条（节选）　老字号牌匾、手书招牌使用繁体字和异体字的，应当在适当位置设置使用规范汉字的副牌。
条件义务
-/
def check_c41f018e438d_19 : Clause := .duty "老字号牌匾、手书招牌使用繁体字和异体字的" "" "在适当位置设置使用规范汉字的副牌"
theorem rule_c41f018e438d_19 (f : Key → Fact) :
    evaluate check_c41f018e438d_19 f = .opposed ↔ Opposed check_c41f018e438d_19 f :=
  opposed_iff _ _
example : probes check_c41f018e438d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十条（节选）　受理部门应当进行调查处理，并及时予以答复。
并列义务
-/
def check_c41f018e438d_20 : Clause := .both "受理部门" "进行调查处理" "及时予以答复"
theorem rule_c41f018e438d_20 (f : Key → Fact) :
    evaluate check_c41f018e438d_20 f = .opposed ↔ Opposed check_c41f018e438d_20 f :=
  opposed_iff _ _
example : probes check_c41f018e438d_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十六条（节选）　建设项目需要申请核发选址意见书的，应当合并办理核发建设项目用地预审与选址意见书。
条件义务
-/
def check_1882bff3fd14_26 : Clause := .duty "建设项目需要申请核发选址意见书的" "" "合并办理核发建设项目用地预审与选址意见书"
theorem rule_1882bff3fd14_26 (f : Key → Fact) :
    evaluate check_1882bff3fd14_26 f = .opposed ↔ Opposed check_1882bff3fd14_26 f :=
  opposed_iff _ _
example : probes check_1882bff3fd14_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十八条（节选）　设区的市、县（市、区）人民政府组织实施的成片开发建设需要征收农民集体所有土地的，应当按照国家和本省有关规定编制土地征收成片开发方案。
条件义务
-/
def check_1882bff3fd14_28 : Clause := .duty "设区的市、县（市、区）人民政府组织实施的成片开发建设需要征收农民集体所有土地的" "" "按照国家和本省有关规定编制土地征收成片开发方案"
theorem rule_1882bff3fd14_28 (f : Key → Fact) :
    evaluate check_1882bff3fd14_28 f = .opposed ↔ Opposed check_1882bff3fd14_28 f :=
  opposed_iff _ _
example : probes check_1882bff3fd14_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十条（节选）　采用货币方式补偿的，应当评估宅基地和住宅的价值并作出补偿。
条件义务
-/
def check_1882bff3fd14_40 : Clause := .duty "采用货币方式补偿的" "" "评估宅基地和住宅的价值并作出补偿"
theorem rule_1882bff3fd14_40 (f : Key → Fact) :
    evaluate check_1882bff3fd14_40 f = .opposed ↔ Opposed check_1882bff3fd14_40 f :=
  opposed_iff _ _
example : probes check_1882bff3fd14_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十一条（节选）　政府组织实施的能源、交通、水利等基础设施建设需要征收国土空间总体规划确定的城市和村庄、集镇建设用地范围外的农民集体所有土地的，建设单位应当将基础设施建设涉及的征收土地补偿费用及被征地农村村民社会保障费用等列入工程概算。
条件义务
-/
def check_1882bff3fd14_41 : Clause := .duty "政府组织实施的能源、交通、水利等基础设施建设需要征收国土空间总体规划确定的城市和村庄、集镇建设用地范围外的农民集体所有土地的" "建设单位" "将基础设施建设涉及的征收土地补偿费用及被征地农村村民社会保障费用等列入工程概算"
theorem rule_1882bff3fd14_41 (f : Key → Fact) :
    evaluate check_1882bff3fd14_41 f = .opposed ↔ Opposed check_1882bff3fd14_41 f :=
  opposed_iff _ _
example : probes check_1882bff3fd14_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十六条（节选）　通过租赁方式取得国有建设用地使用权的，应当在租赁合同中对租赁期限届满后地上建筑物或者其他附属设施的处置作出约定。
条件义务
-/
def check_1882bff3fd14_46 : Clause := .duty "通过租赁方式取得国有建设用地使用权的" "" "在租赁合同中对租赁期限届满后地上建筑物或者其他附属设施的处置作出约定"
theorem rule_1882bff3fd14_46 (f : Key → Fact) :
    evaluate check_1882bff3fd14_46 f = .opposed ↔ Opposed check_1882bff3fd14_46 f :=
  opposed_iff _ _
example : probes check_1882bff3fd14_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二十三条（节选）　导致延缓入学或者休学的情形消失的，应当及时入学或者复学。
条件义务
-/
def check_14f4b20b85f3_23 : Clause := .duty "导致延缓入学或者休学的情形消失的" "" "及时入学或者复学"
theorem rule_14f4b20b85f3_23 (f : Key → Fact) :
    evaluate check_14f4b20b85f3_23 f = .opposed ↔ Opposed check_14f4b20b85f3_23 f :=
  opposed_iff _ _
example : probes check_14f4b20b85f3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十七条（节选）　女性未成年人、老龄妇女、残疾妇女和孕期、产期、哺乳期以及患重病的妇女遭受家庭暴力的，公安、民政等有关部门应当按照有关规定给予特殊保护。
条件义务
-/
def check_14f4b20b85f3_37 : Clause := .duty "女性未成年人、老龄妇女、残疾妇女和孕期、产期、哺乳期以及患重病的妇女遭受家庭暴力的" "公安、民政等有关部门" "按照有关规定给予特殊保护"
theorem rule_14f4b20b85f3_37 (f : Key → Fact) :
    evaluate check_14f4b20b85f3_37 f = .opposed ↔ Opposed check_14f4b20b85f3_37 f :=
  opposed_iff _ _
example : probes check_14f4b20b85f3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四十二条（节选）　被救助妇女养育未成年子女的，应当一并开展司法救助。
条件义务
-/
def check_14f4b20b85f3_42 : Clause := .duty "被救助妇女养育未成年子女的" "" "一并开展司法救助"
theorem rule_14f4b20b85f3_42 (f : Key → Fact) :
    evaluate check_14f4b20b85f3_42 f = .opposed ↔ Opposed check_14f4b20b85f3_42 f :=
  opposed_iff _ _
example : probes check_14f4b20b85f3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十二条（节选）　国家建设、城市改建工程以及其他需要依法拆迁归侨、侨眷私有房屋的，应当按照法律、法规、国家有关规定给予合理补偿和妥善安置。
条件义务
-/
def check_00cac4a9806e_12 : Clause := .duty "国家建设、城市改建工程以及其他需要依法拆迁归侨、侨眷私有房屋的" "" "按照法律、法规、国家有关规定给予合理补偿和妥善安置"
theorem rule_00cac4a9806e_12 (f : Key → Fact) :
    evaluate check_00cac4a9806e_12 f = .opposed ↔ Opposed check_00cac4a9806e_12 f :=
  opposed_iff _ _
example : probes check_00cac4a9806e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十七条（节选）　慈善组织或者求助人所在单位、城乡社区组织等单位接受个人求助或者对其求助提供帮助的，应当对求助信息的真实性进行核实。
条件义务
-/
def check_ede803ddb212_27 : Clause := .duty "慈善组织或者求助人所在单位、城乡社区组织等单位接受个人求助或者对其求助提供帮助的" "" "对求助信息的真实性进行核实"
theorem rule_ede803ddb212_27 (f : Key → Fact) :
    evaluate check_ede803ddb212_27 f = .opposed ↔ Opposed check_ede803ddb212_27 f :=
  opposed_iff _ _
example : probes check_ede803ddb212_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十一条（节选）　志愿服务组织应当如实记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息，并如实出具志愿服务记录证明。
并列义务
-/
def check_ede803ddb212_41 : Clause := .both "志愿服务组织" "如实记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息" "如实出具志愿服务记录证明"
theorem rule_ede803ddb212_41 (f : Key → Fact) :
    evaluate check_ede803ddb212_41 f = .opposed ↔ Opposed check_ede803ddb212_41 f :=
  opposed_iff _ _
example : probes check_ede803ddb212_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十六条（节选）　慈善组织、捐赠人、受益人依法享受税费优惠的，有关部门应当及时办理相关手续。
条件义务
-/
def check_ede803ddb212_46 : Clause := .duty "慈善组织、捐赠人、受益人依法享受税费优惠的" "有关部门" "及时办理相关手续"
theorem rule_ede803ddb212_46 (f : Key → Fact) :
    evaluate check_ede803ddb212_46 f = .opposed ↔ Opposed check_ede803ddb212_46 f :=
  opposed_iff _ _
example : probes check_ede803ddb212_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十三条（节选）　招标人具有自行招标能力的，任何单位和个人不得强制其委托招标代理机构办理招标事宜。
条件禁止
-/
def check_cea0dbc5abea_23 : Clause := .ban "招标人具有自行招标能力的" "任何单位和个人" "强制其委托招标代理机构办理招标事宜"
theorem rule_cea0dbc5abea_23 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_23 f = .opposed ↔ Opposed check_cea0dbc5abea_23 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十四条（节选）　招标人非因不可抗力取消招标的，应当赔偿投标人的直接经济损失。
条件义务
-/
def check_cea0dbc5abea_34 : Clause := .duty "招标人非因不可抗力取消招标的" "" "赔偿投标人的直接经济损失"
theorem rule_cea0dbc5abea_34 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_34 f = .opposed ↔ Opposed check_cea0dbc5abea_34 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十五条（节选）　招标项目设标底的，应当采用复合标底。
条件义务
-/
def check_cea0dbc5abea_35 : Clause := .duty "招标项目设标底的" "" "采用复合标底"
theorem rule_cea0dbc5abea_35 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_35 f = .opposed ↔ Opposed check_cea0dbc5abea_35 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十七条（节选）　投标人对招标文件有疑问的，应当在投标截止时间十日前向招标人提出。
条件义务
-/
def check_cea0dbc5abea_37 : Clause := .duty "投标人对招标文件有疑问的" "" "在投标截止时间十日前向招标人提出"
theorem rule_cea0dbc5abea_37 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_37 f = .opposed ↔ Opposed check_cea0dbc5abea_37 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三十八条（节选）　投标人应当按照招标文件的要求编制投标文件，并在提交投标文件截止时间前密封送达投标地点。
并列义务
-/
def check_cea0dbc5abea_38 : Clause := .both "投标人" "按照招标文件的要求编制投标文件" "在提交投标文件截止时间前密封送达投标地点"
theorem rule_cea0dbc5abea_38 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_38 f = .opposed ↔ Opposed check_cea0dbc5abea_38 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十八条（节选）　招标人要求中标人提供履约保证金或者其他形式履约担保的，招标人应当同时向中标人提供支付担保。
条件义务
-/
def check_cea0dbc5abea_58 : Clause := .duty "招标人要求中标人提供履约保证金或者其他形式履约担保的" "招标人" "同时向中标人提供支付担保"
theorem rule_cea0dbc5abea_58 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_58 f = .opposed ↔ Opposed check_cea0dbc5abea_58 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十一条（节选）　丧失教师资格的，不得重新取得教师资格。
条件禁止
-/
def check_e0bc554e1d1d_11 : Clause := .ban "丧失教师资格的" "" "重新取得教师资格"
theorem rule_e0bc554e1d1d_11 (f : Key → Fact) :
    evaluate check_e0bc554e1d1d_11 f = .opposed ↔ Opposed check_e0bc554e1d1d_11 f :=
  opposed_iff _ _
example : probes check_e0bc554e1d1d_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十七条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_22c5cd8c48b6_27 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_22c5cd8c48b6_27 (f : Key → Fact) :
    evaluate check_22c5cd8c48b6_27 f = .opposed ↔ Opposed check_22c5cd8c48b6_27 f :=
  opposed_iff _ _
example : probes check_22c5cd8c48b6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十四条（节选）　残疾运动员、教练员在国际、国内大赛中取得优异成绩的，政府和相关单位应当给予表彰和奖励。
条件义务
-/
def check_bed25dc007e5_34 : Clause := .duty "残疾运动员、教练员在国际、国内大赛中取得优异成绩的" "政府和相关单位" "给予表彰和奖励"
theorem rule_bed25dc007e5_34 (f : Key → Fact) :
    evaluate check_bed25dc007e5_34 f = .opposed ↔ Opposed check_bed25dc007e5_34 f :=
  opposed_iff _ _
example : probes check_bed25dc007e5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十二条（节选）　残疾人组织对残疾人通过诉讼维护其合法权益需要帮助的，应当给予支持。
条件义务
-/
def check_bed25dc007e5_52 : Clause := .duty "残疾人组织对残疾人通过诉讼维护其合法权益需要帮助的" "" "给予支持"
theorem rule_bed25dc007e5_52 (f : Key → Fact) :
    evaluate check_bed25dc007e5_52 f = .opposed ↔ Opposed check_bed25dc007e5_52 f :=
  opposed_iff _ _
example : probes check_bed25dc007e5_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四十七条（节选）　行政检查事项未经公布的，不得实施。
条件禁止
-/
def check_5824505e4a11_47 : Clause := .ban "行政检查事项未经公布的" "" "实施"
theorem rule_5824505e4a11_47 (f : Key → Fact) :
    evaluate check_5824505e4a11_47 f = .opposed ↔ Opposed check_5824505e4a11_47 f :=
  opposed_iff _ _
example : probes check_5824505e4a11_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十二条（节选）　未取得水工程建设规划同意书的，建设单位不得开工建设。
条件禁止
-/
def check_c8ac1cd755d4_12 : Clause := .ban "未取得水工程建设规划同意书的" "建设单位" "开工建设"
theorem rule_c8ac1cd755d4_12 (f : Key → Fact) :
    evaluate check_c8ac1cd755d4_12 f = .opposed ↔ Opposed check_c8ac1cd755d4_12 f :=
  opposed_iff _ _
example : probes check_c8ac1cd755d4_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十条（节选）　县级以上生态环境、水利等行政主管部门发现水功能区水质未达到水域使用功能对水质的要求、重点污染物排放总量超过控制指标或者出现区域地下水位下降等水环境问题的，应当及时报告有关人民政府。
条件义务
-/
def check_c8ac1cd755d4_20 : Clause := .duty "县级以上生态环境、水利等行政主管部门发现水功能区水质未达到水域使用功能对水质的要求、重点污染物排放总量超过控制指标或者出现区域地下水位下降等水环境问题的" "" "及时报告有关人民政府"
theorem rule_c8ac1cd755d4_20 (f : Key → Fact) :
    evaluate check_c8ac1cd755d4_20 f = .opposed ↔ Opposed check_c8ac1cd755d4_20 f :=
  opposed_iff _ _
example : probes check_c8ac1cd755d4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第三十条（节选）　渔业行政主管部门依照法律、法规对个人做出五千元以上罚款、对单位做出三万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_94e5dbdee1f6_30 : Clause := .duty "渔业行政主管部门依照法律、法规对个人做出五千元以上罚款、对单位做出三万元以上罚款处罚决定的" "" "告知当事人有要求举行听证的权利"
theorem rule_94e5dbdee1f6_30 (f : Key → Fact) :
    evaluate check_94e5dbdee1f6_30 f = .opposed ↔ Opposed check_94e5dbdee1f6_30 f :=
  opposed_iff _ _
example : probes check_94e5dbdee1f6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三十六条（节选）　卫生行政部门做出五万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_ab29e1352fde_36 : Clause := .duty "卫生行政部门做出五万元以上罚款处罚决定的" "" "告知当事人有要求举行听证的权利"
theorem rule_ab29e1352fde_36 (f : Key → Fact) :
    evaluate check_ab29e1352fde_36 f = .opposed ↔ Opposed check_ab29e1352fde_36 f :=
  opposed_iff _ _
example : probes check_ab29e1352fde_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十六条（节选）　物业服务人发现服务管理区域内有涉毒行为的，应当立即向公安机关报告。
条件义务
-/
def check_22c99d627fbe_26 : Clause := .duty "物业服务人发现服务管理区域内有涉毒行为的" "" "立即向公安机关报告"
theorem rule_22c99d627fbe_26 (f : Key → Fact) :
    evaluate check_22c99d627fbe_26 f = .opposed ↔ Opposed check_22c99d627fbe_26 f :=
  opposed_iff _ _
example : probes check_22c99d627fbe_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三十三条（节选）　公安机关、司法行政主管部门应当建立传染病暴发流行期间的吸毒人员查处管控和收治管理机制，并做好疫情防控工作。
并列义务
-/
def check_22c99d627fbe_33 : Clause := .both "公安机关、司法行政主管部门" "建立传染病暴发流行期间的吸毒人员查处管控和收治管理机制" "做好疫情防控工作"
theorem rule_22c99d627fbe_33 (f : Key → Fact) :
    evaluate check_22c99d627fbe_33 f = .opposed ↔ Opposed check_22c99d627fbe_33 f :=
  opposed_iff _ _
example : probes check_22c99d627fbe_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第九条（节选）　单位和个人发现新的有重要利用价值的种质资源的，应当报告当地县（市、区）农业农村、林业行政主管部门。
条件义务
-/
def check_ca61f025824a_9 : Clause := .duty "单位和个人发现新的有重要利用价值的种质资源的" "" "报告当地县（市、区）农业农村、林业行政主管部门"
theorem rule_ca61f025824a_9 (f : Key → Fact) :
    evaluate check_ca61f025824a_9 f = .opposed ↔ Opposed check_ca61f025824a_9 f :=
  opposed_iff _ _
example : probes check_ca61f025824a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十一条（节选）　应急预案编制部门、单位发现应急预案不妥的，应当及时修订。
条件义务
-/
def check_8aee92e0b832_21 : Clause := .duty "应急预案编制部门、单位发现应急预案不妥的" "" "及时修订"
theorem rule_8aee92e0b832_21 (f : Key → Fact) :
    evaluate check_8aee92e0b832_21 f = .opposed ↔ Opposed check_8aee92e0b832_21 f :=
  opposed_iff _ _
example : probes check_8aee92e0b832_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第二十四条（节选）　卫生健康部门应当对已捐献造血干细胞的志愿者终身免费用血，并指导二级以上医院开展无偿献血、造血干细胞捐献、遗体和人体器官（组织）捐献宣传工作。
并列义务
-/
def check_16098ed68b90_24 : Clause := .both "卫生健康部门" "对已捐献造血干细胞的志愿者终身免费用血" "指导二级以上医院开展无偿献血、造血干细胞捐献、遗体和人体器官（组织）捐献宣传工作"
theorem rule_16098ed68b90_24 (f : Key → Fact) :
    evaluate check_16098ed68b90_24 f = .opposed ↔ Opposed check_16098ed68b90_24 f :=
  opposed_iff _ _
example : probes check_16098ed68b90_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七十三条（节选）　本办法规定县级以上人民政府及其有关部门制定具体措施或者办法的，应当在本办法施行一年内制定。
条件义务
-/
def check_d8db80da7842_73 : Clause := .duty "本办法规定县级以上人民政府及其有关部门制定具体措施或者办法的" "" "在本办法施行一年内制定"
theorem rule_d8db80da7842_73 (f : Key → Fact) :
    evaluate check_d8db80da7842_73 f = .opposed ↔ Opposed check_d8db80da7842_73 f :=
  opposed_iff _ _
example : probes check_d8db80da7842_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第九条（节选）　依法改变草原权属的，应当办理草原权属变更登记手续。
条件义务
-/
def check_f7d01ea47b07_9 : Clause := .duty "依法改变草原权属的" "" "办理草原权属变更登记手续"
theorem rule_f7d01ea47b07_9 (f : Key → Fact) :
    evaluate check_f7d01ea47b07_9 f = .opposed ↔ Opposed check_f7d01ea47b07_9 f :=
  opposed_iff _ _
example : probes check_f7d01ea47b07_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十三条（节选）　确因科学研究等特殊情况需要采集或者采挖的，应当经国务院或者省人民政府农业、林业行政主管部门批准。
条件义务
-/
def check_f7d01ea47b07_23 : Clause := .duty "确因科学研究等特殊情况需要采集或者采挖的" "" "经国务院或者省人民政府农业、林业行政主管部门批准"
theorem rule_f7d01ea47b07_23 (f : Key → Fact) :
    evaluate check_f7d01ea47b07_23 f = .opposed ↔ Opposed check_f7d01ea47b07_23 f :=
  opposed_iff _ _
example : probes check_f7d01ea47b07_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
