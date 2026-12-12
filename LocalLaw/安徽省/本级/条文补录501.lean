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

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四条（节选）　少数民族聚居的乡镇的人民代表大会在行使职权时，应当采取适合民族特点的具体措施。
阶段义务
-/
def check_c2c6ff74b783_4 : Clause := .duty "少数民族聚居的乡镇的人民代表大会在行使职权时" "" "采取适合民族特点的具体措施"
theorem rule_c2c6ff74b783_4 (f : Key → Fact) :
    evaluate check_c2c6ff74b783_4 f = .opposed ↔ Opposed check_c2c6ff74b783_4 f :=
  opposed_iff _ _
example : probes check_c2c6ff74b783_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十五条（节选）　常务委员会接受辞职后，应当报省人民代表大会下次会议备案。
阶段义务
-/
def check_71f958398023_15 : Clause := .duty "常务委员会接受辞职后" "" "报省人民代表大会下次会议备案"
theorem rule_71f958398023_15 (f : Key → Fact) :
    evaluate check_71f958398023_15 f = .opposed ↔ Opposed check_71f958398023_15 f :=
  opposed_iff _ _
example : probes check_71f958398023_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十四条（节选）　被任免的国家机关工作人员在任免前，不得行使拟任职务的职权或者离职。
阶段禁止
-/
def check_71f958398023_24 : Clause := .ban "被任免的国家机关工作人员在任免前" "" "行使拟任职务的职权或者离职"
theorem rule_71f958398023_24 (f : Key → Fact) :
    evaluate check_71f958398023_24 f = .opposed ↔ Opposed check_71f958398023_24 f :=
  opposed_iff _ _
example : probes check_71f958398023_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十三条（节选）　会议举行前，省人民代表大会常务委员会应当将会议召开时间和建议会议审议、讨论的主要事项通知全国人民代表大会代表。
阶段义务
-/
def check_718df954bca4_23 : Clause := .duty "会议举行前" "省人民代表大会常务委员会" "将会议召开时间和建议会议审议、讨论的主要事项通知全国人民代表大会代表"
theorem rule_718df954bca4_23 (f : Key → Fact) :
    evaluate check_718df954bca4_23 f = .opposed ↔ Opposed check_718df954bca4_23 f :=
  opposed_iff _ _
example : probes check_718df954bca4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十四条（节选）　在每年省人民代表大会会议举行前，省人民代表大会常务委员会应当将常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告发给代表。
阶段义务
-/
def check_718df954bca4_44 : Clause := .duty "在每年省人民代表大会会议举行前" "省人民代表大会常务委员会" "将常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告发给代表"
theorem rule_718df954bca4_44 (f : Key → Fact) :
    evaluate check_718df954bca4_44 f = .opposed ↔ Opposed check_718df954bca4_44 f :=
  opposed_iff _ _
example : probes check_718df954bca4_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十六条（节选）　审议工作报告时，提出工作报告的机关应当派有关负责人到会听取意见。
阶段义务
-/
def check_718df954bca4_46 : Clause := .duty "审议工作报告时" "提出工作报告的机关" "派有关负责人到会听取意见"
theorem rule_718df954bca4_46 (f : Key → Fact) :
    evaluate check_718df954bca4_46 f = .opposed ↔ Opposed check_718df954bca4_46 f :=
  opposed_iff _ _
example : probes check_718df954bca4_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十八条（节选）　大会全体会议进行选举时，应当设秘密写票处。
阶段义务
-/
def check_718df954bca4_58 : Clause := .duty "大会全体会议进行选举时" "" "设秘密写票处"
theorem rule_718df954bca4_58 (f : Key → Fact) :
    evaluate check_718df954bca4_58 f = .opposed ↔ Opposed check_718df954bca4_58 f :=
  opposed_iff _ _
example : probes check_718df954bca4_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十九条（节选）　村（居）民委员会人民调解委员会设立后，应当将设立情况报所在地司法所备案。
阶段义务
-/
def check_d4b4f63cb8ab_39 : Clause := .duty "村（居）民委员会人民调解委员会设立后" "" "将设立情况报所在地司法所备案"
theorem rule_d4b4f63cb8ab_39 (f : Key → Fact) :
    evaluate check_d4b4f63cb8ab_39 f = .opposed ↔ Opposed check_d4b4f63cb8ab_39 f :=
  opposed_iff _ _
example : probes check_d4b4f63cb8ab_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十七条（节选）　制定、调整关系城乡居民切身利益的公用事业价格、公益性服务价格和自然垄断经营等商品价格时，应当严格控制其利润率。
阶段义务
-/
def check_a3d6ad48f021_17 : Clause := .duty "制定、调整关系城乡居民切身利益的公用事业价格、公益性服务价格和自然垄断经营等商品价格时" "" "严格控制其利润率"
theorem rule_a3d6ad48f021_17 (f : Key → Fact) :
    evaluate check_a3d6ad48f021_17 f = .opposed ↔ Opposed check_a3d6ad48f021_17 f :=
  opposed_iff _ _
example : probes check_a3d6ad48f021_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十条（节选）　县级以上人民政府价格主管部门制定、调整政府指导价、政府定价的商品和服务价格时，应当依法进行定价成本监审。
阶段义务
-/
def check_a3d6ad48f021_20 : Clause := .duty "县级以上人民政府价格主管部门制定、调整政府指导价、政府定价的商品和服务价格时" "" "依法进行定价成本监审"
theorem rule_a3d6ad48f021_20 (f : Key → Fact) :
    evaluate check_a3d6ad48f021_20 f = .opposed ↔ Opposed check_a3d6ad48f021_20 f :=
  opposed_iff _ _
example : probes check_a3d6ad48f021_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十二条（节选）　定价机关作出定价决定时，应当充分考虑听证会的意见。
阶段义务
-/
def check_a3d6ad48f021_22 : Clause := .duty "定价机关作出定价决定时" "" "充分考虑听证会的意见"
theorem rule_a3d6ad48f021_22 (f : Key → Fact) :
    evaluate check_a3d6ad48f021_22 f = .opposed ↔ Opposed check_a3d6ad48f021_22 f :=
  opposed_iff _ _
example : probes check_a3d6ad48f021_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第三十条（节选）　省人民政府作出采取价格干预措施的决定后，应当及时向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体措施。
阶段义务
-/
def check_a3d6ad48f021_30 : Clause := .duty "省人民政府作出采取价格干预措施的决定后" "" "及时向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体措施"
theorem rule_a3d6ad48f021_30 (f : Key → Fact) :
    evaluate check_a3d6ad48f021_30 f = .opposed ↔ Opposed check_a3d6ad48f021_30 f :=
  opposed_iff _ _
example : probes check_a3d6ad48f021_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十三条（节选）　有关国家机关制定涉及企业和企业经营管理者权益的法规、规章和规范性文件时，应当听取企业和企业经营管理者的意见和建议。
阶段义务
-/
def check_7a3bfb0c86f2_13 : Clause := .duty "有关国家机关制定涉及企业和企业经营管理者权益的法规、规章和规范性文件时" "" "听取企业和企业经营管理者的意见和建议"
theorem rule_7a3bfb0c86f2_13 (f : Key → Fact) :
    evaluate check_7a3bfb0c86f2_13 f = .opposed ↔ Opposed check_7a3bfb0c86f2_13 f :=
  opposed_iff _ _
example : probes check_7a3bfb0c86f2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十五条（节选）　未经法律规定的机关批准，任何单位和个人不得侵入或者搜查企业经营管理者的工作场所和住宅。
批准或同意等前提
-/
def check_7a3bfb0c86f2_15 : Clause := .ban "未经法律规定的机关批准" "任何单位和个人" "侵入或者搜查企业经营管理者的工作场所和住宅"
theorem rule_7a3bfb0c86f2_15 (f : Key → Fact) :
    evaluate check_7a3bfb0c86f2_15 f = .opposed ↔ Opposed check_7a3bfb0c86f2_15 f :=
  opposed_iff _ _
example : probes check_7a3bfb0c86f2_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十七条（节选）　职工代表出现缺额时，应当按规定的条件和程序在原选举单位及时补选。
阶段义务
-/
def check_a57eea822575_27 : Clause := .duty "职工代表出现缺额时" "" "按规定的条件和程序在原选举单位及时补选"
theorem rule_a57eea822575_27 (f : Key → Fact) :
    evaluate check_a57eea822575_27 f = .opposed ↔ Opposed check_a57eea822575_27 f :=
  opposed_iff _ _
example : probes check_a57eea822575_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十三条（节选）　评选企业和企业经营者涉及生产经营管理等荣誉称号时，应当将企业实行民主管理情况作为评选依据之一。
阶段义务
-/
def check_a57eea822575_43 : Clause := .duty "评选企业和企业经营者涉及生产经营管理等荣誉称号时" "" "将企业实行民主管理情况作为评选依据之一"
theorem rule_a57eea822575_43 (f : Key → Fact) :
    evaluate check_a57eea822575_43 f = .opposed ↔ Opposed check_a57eea822575_43 f :=
  opposed_iff _ _
example : probes check_a57eea822575_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十七条（节选）　有行政处罚权的机关实施罚款时，应当使用省财政部门统一印制的罚款收据。
阶段义务
-/
def check_638c84fa5d80_17 : Clause := .duty "有行政处罚权的机关实施罚款时" "" "使用省财政部门统一印制的罚款收据"
theorem rule_638c84fa5d80_17 (f : Key → Fact) :
    evaluate check_638c84fa5d80_17 f = .opposed ↔ Opposed check_638c84fa5d80_17 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十八条（节选）　公安机关赔偿损失后，应当责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用。
阶段义务
-/
def check_ef64308d471f_38 : Clause := .duty "公安机关赔偿损失后" "" "责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用"
theorem rule_ef64308d471f_38 (f : Key → Fact) :
    evaluate check_ef64308d471f_38 f = .opposed ↔ Opposed check_ef64308d471f_38 f :=
  opposed_iff _ _
example : probes check_ef64308d471f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十九条（节选）　在法庭审理过程中，审判人员应当保障律师依法行使辩论或者辩护的权利。
阶段义务
-/
def check_24e6fb19d3e7_19 : Clause := .duty "在法庭审理过程中" "审判人员" "保障律师依法行使辩论或者辩护的权利"
theorem rule_24e6fb19d3e7_19 (f : Key → Fact) :
    evaluate check_24e6fb19d3e7_19 f = .opposed ↔ Opposed check_24e6fb19d3e7_19 f :=
  opposed_iff _ _
example : probes check_24e6fb19d3e7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十七条（节选）　审计组实施审计后，应当向内部审计机构提交书面报告。
阶段义务
-/
def check_403083af73ea_17 : Clause := .duty "审计组实施审计后" "" "向内部审计机构提交书面报告"
theorem rule_403083af73ea_17 (f : Key → Fact) :
    evaluate check_403083af73ea_17 f = .opposed ↔ Opposed check_403083af73ea_17 f :=
  opposed_iff _ _
example : probes check_403083af73ea_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十一条（节选）　依法属于审计机关审计监督对象的单位在考核、奖惩、任免本单位及所属单位有关工作人员时，应当将内部审计结论作为重要依据。
阶段义务
-/
def check_403083af73ea_21 : Clause := .duty "依法属于审计机关审计监督对象的单位在考核、奖惩、任免本单位及所属单位有关工作人员时" "" "将内部审计结论作为重要依据"
theorem rule_403083af73ea_21 (f : Key → Fact) :
    evaluate check_403083af73ea_21 f = .opposed ↔ Opposed check_403083af73ea_21 f :=
  opposed_iff _ _
example : probes check_403083af73ea_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十三条（节选）　未取得驾驶证或者驾驶证被依法吊销、暂扣期间，不得驾驶拖拉机、联合收割机。
阶段禁止
-/
def check_ad99656251ee_33 : Clause := .ban "未取得驾驶证或者驾驶证被依法吊销、暂扣期间" "" "驾驶拖拉机、联合收割机"
theorem rule_ad99656251ee_33 (f : Key → Fact) :
    evaluate check_ad99656251ee_33 f = .opposed ↔ Opposed check_ad99656251ee_33 f :=
  opposed_iff _ _
example : probes check_ad99656251ee_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三十一条（节选）　环境保护行政主管部门在审批环境影响报告书时，应当征求同级农业行政主管部门和其他有关部门的意见。
阶段义务
-/
def check_41386f0ad75b_31 : Clause := .duty "环境保护行政主管部门在审批环境影响报告书时" "" "征求同级农业行政主管部门和其他有关部门的意见"
theorem rule_41386f0ad75b_31 (f : Key → Fact) :
    evaluate check_41386f0ad75b_31 f = .opposed ↔ Opposed check_41386f0ad75b_31 f :=
  opposed_iff _ _
example : probes check_41386f0ad75b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十五条（节选）　需冷藏保鲜的农产品运输、贮存时，应当使用冷藏设施。
阶段义务
-/
def check_a962fe5dc407_25 : Clause := .duty "需冷藏保鲜的农产品运输、贮存时" "" "使用冷藏设施"
theorem rule_a962fe5dc407_25 (f : Key → Fact) :
    evaluate check_a962fe5dc407_25 f = .opposed ↔ Opposed check_a962fe5dc407_25 f :=
  opposed_iff _ _
example : probes check_a962fe5dc407_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十六条（节选）　因自然灾害或者其他突发事件致使县道、乡道严重损坏或者交通中断时，农村公路管理机构应当及时修复公路、恢复通行。
阶段义务
-/
def check_77511b143c63_26 : Clause := .duty "因自然灾害或者其他突发事件致使县道、乡道严重损坏或者交通中断时" "农村公路管理机构" "及时修复公路、恢复通行"
theorem rule_77511b143c63_26 (f : Key → Fact) :
    evaluate check_77511b143c63_26 f = .opposed ↔ Opposed check_77511b143c63_26 f :=
  opposed_iff _ _
example : probes check_77511b143c63_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十条（节选）　各级农村能源主管部门的执法人员执行职务时，应当出示省人民政府统一制作的行政执法证件。
阶段义务
-/
def check_4d620c48defe_30 : Clause := .duty "各级农村能源主管部门的执法人员执行职务时" "" "出示省人民政府统一制作的行政执法证件"
theorem rule_4d620c48defe_30 (f : Key → Fact) :
    evaluate check_4d620c48defe_30 f = .opposed ↔ Opposed check_4d620c48defe_30 f :=
  opposed_iff _ _
example : probes check_4d620c48defe_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第八条（节选）　主办单位答复人大代表时，应当向人大代表说明协办单位的办理意见。
阶段义务
-/
def check_ae8044a84025_8 : Clause := .duty "主办单位答复人大代表时" "" "向人大代表说明协办单位的办理意见"
theorem rule_ae8044a84025_8 (f : Key → Fact) :
    evaluate check_ae8044a84025_8 f = .opposed ↔ Opposed check_ae8044a84025_8 f :=
  opposed_iff _ _
example : probes check_ae8044a84025_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十五条（节选）　对人大代表联名提出的建议、批评和意见办结后，应当逐人答复。
阶段义务
-/
def check_ae8044a84025_15 : Clause := .duty "对人大代表联名提出的建议、批评和意见办结后" "" "逐人答复"
theorem rule_ae8044a84025_15 (f : Key → Fact) :
    evaluate check_ae8044a84025_15 f = .opposed ↔ Opposed check_ae8044a84025_15 f :=
  opposed_iff _ _
example : probes check_ae8044a84025_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十条（节选）　用人单位在制定、修改或者决定直接涉及劳动者切身利益的规章制度或者重大事项时，应当按照法定程序进行。
阶段义务
-/
def check_5546a2343297_10 : Clause := .duty "用人单位在制定、修改或者决定直接涉及劳动者切身利益的规章制度或者重大事项时" "" "按照法定程序进行"
theorem rule_5546a2343297_10 (f : Key → Fact) :
    evaluate check_5546a2343297_10 f = .opposed ↔ Opposed check_5546a2343297_10 f :=
  opposed_iff _ _
example : probes check_5546a2343297_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十五条（节选）　劳动者被确诊为职业病后，其所在单位应当给予治疗和妥善安置。
阶段义务
-/
def check_4c8391f57392_25 : Clause := .duty "劳动者被确诊为职业病后" "其所在单位" "给予治疗和妥善安置"
theorem rule_4c8391f57392_25 (f : Key → Fact) :
    evaluate check_4c8391f57392_25 f = .opposed ↔ Opposed check_4c8391f57392_25 f :=
  opposed_iff _ _
example : probes check_4c8391f57392_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十二条（节选）　县级以上人民政府有关部门在安排使用固定资产投资、科技成果转化、中小企业发展等专项资金时，应当加大对技术先进、绿色环保新型墙体材料研发、生产、应用的支持。
阶段义务
-/
def check_f331111242ed_12 : Clause := .duty "县级以上人民政府有关部门在安排使用固定资产投资、科技成果转化、中小企业发展等专项资金时" "" "加大对技术先进、绿色环保新型墙体材料研发、生产、应用的支持"
theorem rule_f331111242ed_12 (f : Key → Fact) :
    evaluate check_f331111242ed_12 f = .opposed ↔ Opposed check_f331111242ed_12 f :=
  opposed_iff _ _
example : probes check_f331111242ed_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第二十四条（节选）　林业、城市绿化行政主管部门接到举报后，应当依法调查处理。
阶段义务
-/
def check_9b05e902156a_24 : Clause := .duty "林业、城市绿化行政主管部门接到举报后" "" "依法调查处理"
theorem rule_9b05e902156a_24 (f : Key → Fact) :
    evaluate check_9b05e902156a_24 f = .opposed ↔ Opposed check_9b05e902156a_24 f :=
  opposed_iff _ _
example : probes check_9b05e902156a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十九条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果反馈审查要求、审查建议提起人。
阶段义务
-/
def check_b59bc37483d7_39 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果反馈审查要求、审查建议提起人"
theorem rule_b59bc37483d7_39 (f : Key → Fact) :
    evaluate check_b59bc37483d7_39 f = .opposed ↔ Opposed check_b59bc37483d7_39 f :=
  opposed_iff _ _
example : probes check_b59bc37483d7_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十二条（节选）　地方志出版后，编纂单位应当及时向本级和上级国家档案馆、公共图书馆无偿提供馆藏书。
阶段义务
-/
def check_bb83bd2a6dde_12 : Clause := .duty "地方志出版后" "编纂单位" "及时向本级和上级国家档案馆、公共图书馆无偿提供馆藏书"
theorem rule_bb83bd2a6dde_12 (f : Key → Fact) :
    evaluate check_bb83bd2a6dde_12 f = .opposed ↔ Opposed check_bb83bd2a6dde_12 f :=
  opposed_iff _ _
example : probes check_bb83bd2a6dde_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十条（节选）　未经批准，任何组织和个人不得从事或者变相从事地方金融组织的业务活动。
批准或同意等前提
-/
def check_1397b993d278_10 : Clause := .ban "未经批准" "任何组织和个人" "从事或者变相从事地方金融组织的业务活动"
theorem rule_1397b993d278_10 (f : Key → Fact) :
    evaluate check_1397b993d278_10 f = .opposed ↔ Opposed check_1397b993d278_10 f :=
  opposed_iff _ _
example : probes check_1397b993d278_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十四条（节选）　地方金融组织提供金融产品和服务时，不得违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件。
阶段禁止
-/
def check_1397b993d278_14 : Clause := .ban "地方金融组织提供金融产品和服务时" "" "违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件"
theorem rule_1397b993d278_14 (f : Key → Fact) :
    evaluate check_1397b993d278_14 f = .opposed ↔ Opposed check_1397b993d278_14 f :=
  opposed_iff _ _
example : probes check_1397b993d278_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十六条（节选）　建设违法行为的调查取证工作结束后，建设监察组织应当向所属建设监察主管部门报告调查结果。
阶段义务
-/
def check_3ba6a20c9171_16 : Clause := .duty "建设违法行为的调查取证工作结束后" "建设监察组织" "向所属建设监察主管部门报告调查结果"
theorem rule_3ba6a20c9171_16 (f : Key → Fact) :
    evaluate check_3ba6a20c9171_16 f = .opposed ↔ Opposed check_3ba6a20c9171_16 f :=
  opposed_iff _ _
example : probes check_3ba6a20c9171_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第二十三条（节选）　建设监察主管部门赔偿损失后，应当责令有故意或者重大过失的责任人承担部分或者全部赔偿费用。
阶段义务
-/
def check_3ba6a20c9171_23 : Clause := .duty "建设监察主管部门赔偿损失后" "" "责令有故意或者重大过失的责任人承担部分或者全部赔偿费用"
theorem rule_3ba6a20c9171_23 (f : Key → Fact) :
    evaluate check_3ba6a20c9171_23 f = .opposed ↔ Opposed check_3ba6a20c9171_23 f :=
  opposed_iff _ _
example : probes check_3ba6a20c9171_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十一条（节选）　房地产转让或变更时，应当向市、县负责房地产交易的管理部门申请房地产变更登记。
阶段义务
-/
def check_3134aba95732_11 : Clause := .duty "房地产转让或变更时" "" "向市、县负责房地产交易的管理部门申请房地产变更登记"
theorem rule_3134aba95732_11 (f : Key → Fact) :
    evaluate check_3134aba95732_11 f = .opposed ↔ Opposed check_3134aba95732_11 f :=
  opposed_iff _ _
example : probes check_3134aba95732_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十四条（节选）　城镇供水工程竣工验收合格后，建设单位应当在三个月内将工程档案资料移交当地城乡建设档案机构。
阶段义务
-/
def check_d8df6690cc69_14 : Clause := .duty "城镇供水工程竣工验收合格后" "建设单位" "在三个月内将工程档案资料移交当地城乡建设档案机构"
theorem rule_d8df6690cc69_14 (f : Key → Fact) :
    evaluate check_d8df6690cc69_14 f = .opposed ↔ Opposed check_d8df6690cc69_14 f :=
  opposed_iff _ _
example : probes check_d8df6690cc69_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第三十七条（节选）　用户交付所欠燃气费和违约金后，管道燃气企业应当立即恢复供气。
阶段义务
-/
def check_5a97323663a8_37 : Clause := .duty "用户交付所欠燃气费和违约金后" "管道燃气企业" "立即恢复供气"
theorem rule_5a97323663a8_37 (f : Key → Fact) :
    evaluate check_5a97323663a8_37 f = .opposed ↔ Opposed check_5a97323663a8_37 f :=
  opposed_iff _ _
example : probes check_5a97323663a8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十六条（节选）　各类化解纠纷主体收到当事人化解纠纷申请后，应当按照职责及时予以处理。
阶段义务
-/
def check_45e59abc919f_26 : Clause := .duty "各类化解纠纷主体收到当事人化解纠纷申请后" "" "按照职责及时予以处理"
theorem rule_45e59abc919f_26 (f : Key → Fact) :
    evaluate check_45e59abc919f_26 f = .opposed ↔ Opposed check_45e59abc919f_26 f :=
  opposed_iff _ _
example : probes check_45e59abc919f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十二条（节选）　学校安全事故发生后，有关单位和个人应当妥善保护事故现场以及相关证据。
阶段义务
-/
def check_1e50f183f091_42 : Clause := .duty "学校安全事故发生后" "有关单位和个人" "妥善保护事故现场以及相关证据"
theorem rule_1e50f183f091_42 (f : Key → Fact) :
    evaluate check_1e50f183f091_42 f = .opposed ↔ Opposed check_1e50f183f091_42 f :=
  opposed_iff _ _
example : probes check_1e50f183f091_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四十一条（节选）　居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时，应当向所在地人民政府或者有关部门报告。
阶段义务
-/
def check_685a58746ce8_41 : Clause := .duty "居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时" "" "向所在地人民政府或者有关部门报告"
theorem rule_685a58746ce8_41 (f : Key → Fact) :
    evaluate check_685a58746ce8_41 f = .opposed ↔ Opposed check_685a58746ce8_41 f :=
  opposed_iff _ _
example : probes check_685a58746ce8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十六条（节选）　涉及宗教团体、宗教院校或者宗教活动场所土地使用权变更或者转移时，不动产登记机构应当征求本级宗教事务主管部门的意见。
阶段义务
-/
def check_761811f510b9_46 : Clause := .duty "涉及宗教团体、宗教院校或者宗教活动场所土地使用权变更或者转移时" "不动产登记机构" "征求本级宗教事务主管部门的意见"
theorem rule_761811f510b9_46 (f : Key → Fact) :
    evaluate check_761811f510b9_46 f = .opposed ↔ Opposed check_761811f510b9_46 f :=
  opposed_iff _ _
example : probes check_761811f510b9_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十九条（节选）　征地工作完成后，国土资源行政主管部门应当将征收、征用承包地的情况告知县级人民政府农村土地承包管理部门。
阶段义务
-/
def check_f13257741bc5_29 : Clause := .duty "征地工作完成后" "国土资源行政主管部门" "将征收、征用承包地的情况告知县级人民政府农村土地承包管理部门"
theorem rule_f13257741bc5_29 (f : Key → Fact) :
    evaluate check_f13257741bc5_29 f = .opposed ↔ Opposed check_f13257741bc5_29 f :=
  opposed_iff _ _
example : probes check_f13257741bc5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十五条（节选）　国家机关、学校、新闻媒体在新录（聘）用有关岗位人员时，应当考核录（聘）用人员的普通话水平。
阶段义务
-/
def check_b5b9dd7015e2_15 : Clause := .duty "国家机关、学校、新闻媒体在新录（聘）用有关岗位人员时" "" "考核录（聘）用人员的普通话水平"
theorem rule_b5b9dd7015e2_15 (f : Key → Fact) :
    evaluate check_b5b9dd7015e2_15 f = .opposed ↔ Opposed check_b5b9dd7015e2_15 f :=
  opposed_iff _ _
example : probes check_b5b9dd7015e2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十六条（节选）　土壤污染责任人或者土地使用权人在实施风险管控、修复活动前，应当按照规定采取移除污染源、防止污染扩散等措施。
阶段义务
-/
def check_f81f171ae96c_26 : Clause := .duty "土壤污染责任人或者土地使用权人在实施风险管控、修复活动前" "" "按照规定采取移除污染源、防止污染扩散等措施"
theorem rule_f81f171ae96c_26 (f : Key → Fact) :
    evaluate check_f81f171ae96c_26 f = .opposed ↔ Opposed check_f81f171ae96c_26 f :=
  opposed_iff _ _
example : probes check_f81f171ae96c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第七条（节选）　新建企业、事业单位、机关在筹建时，应当筹建工会。
阶段义务
-/
def check_62a0a78be093_7 : Clause := .duty "新建企业、事业单位、机关在筹建时" "" "筹建工会"
theorem rule_62a0a78be093_7 (f : Key → Fact) :
    evaluate check_62a0a78be093_7 f = .opposed ↔ Opposed check_62a0a78be093_7 f :=
  opposed_iff _ _
example : probes check_62a0a78be093_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十六条（节选）　未经批准，任何单位或个人不得随意挖掘和迁移。
批准或同意等前提
-/
def check_e5efa481b26e_16 : Clause := .ban "未经批准" "任何单位或个人" "随意挖掘和迁移"
theorem rule_e5efa481b26e_16 (f : Key → Fact) :
    evaluate check_e5efa481b26e_16 f = .opposed ↔ Opposed check_e5efa481b26e_16 f :=
  opposed_iff _ _
example : probes check_e5efa481b26e_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十九条（节选）　在办理手续过程中，所在单位和学校不得令其辞职、退职、退学或收取额外费用。
阶段禁止
-/
def check_e5efa481b26e_19 : Clause := .ban "在办理手续过程中" "所在单位和学校" "令其辞职、退职、退学或收取额外费用"
theorem rule_e5efa481b26e_19 (f : Key → Fact) :
    evaluate check_e5efa481b26e_19 f = .opposed ↔ Opposed check_e5efa481b26e_19 f :=
  opposed_iff _ _
example : probes check_e5efa481b26e_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十八条（节选）　未经志愿者本人同意，不得公开或者泄露其有关信息。
批准或同意等前提
-/
def check_60c3ae8f77e9_18 : Clause := .ban "未经志愿者本人同意" "" "公开或者泄露其有关信息"
theorem rule_60c3ae8f77e9_18 (f : Key → Fact) :
    evaluate check_60c3ae8f77e9_18 f = .opposed ↔ Opposed check_60c3ae8f77e9_18 f :=
  opposed_iff _ _
example : probes check_60c3ae8f77e9_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十四条（节选）　文物收藏单位的法定代表人或者主要负责人离任时，应当按照馆藏文物档案办理馆藏文物移交手续。
阶段义务
-/
def check_13b2d9a92c3e_24 : Clause := .duty "文物收藏单位的法定代表人或者主要负责人离任时" "" "按照馆藏文物档案办理馆藏文物移交手续"
theorem rule_13b2d9a92c3e_24 (f : Key → Fact) :
    evaluate check_13b2d9a92c3e_24 f = .opposed ↔ Opposed check_13b2d9a92c3e_24 f :=
  opposed_iff _ _
example : probes check_13b2d9a92c3e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照有关规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_2e0a6486a30a_23 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照有关规定向有关单位或者档案馆移交档案"
theorem rule_2e0a6486a30a_23 (f : Key → Fact) :
    evaluate check_2e0a6486a30a_23 f = .opposed ↔ Opposed check_2e0a6486a30a_23 f :=
  opposed_iff _ _
example : probes check_2e0a6486a30a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第六条（节选）　男女双方在办理结婚登记前，应当到医疗保健机构进行婚前医学检查。
阶段义务
-/
def check_69b69d4a2061_6 : Clause := .duty "男女双方在办理结婚登记前" "" "到医疗保健机构进行婚前医学检查"
theorem rule_69b69d4a2061_6 (f : Key → Fact) :
    evaluate check_69b69d4a2061_6 f = .opposed ↔ Opposed check_69b69d4a2061_6 f :=
  opposed_iff _ _
example : probes check_69b69d4a2061_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第四十条（节选）　涉及民营经济政策、法规、规章等出台后，有关单位应当同步做好宣传解读工作。
阶段义务
-/
def check_3156a40e9e32_40 : Clause := .duty "涉及民营经济政策、法规、规章等出台后" "有关单位" "同步做好宣传解读工作"
theorem rule_3156a40e9e32_40 (f : Key → Fact) :
    evaluate check_3156a40e9e32_40 f = .opposed ↔ Opposed check_3156a40e9e32_40 f :=
  opposed_iff _ _
example : probes check_3156a40e9e32_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十六条（节选）　未经省人民政府渔业行政主管部门批准，不得捕捞、收购、销售天然水域中河蟹、鳗鱼等有重要经济价值的水生动物怀卵亲体和苗种。
批准或同意等前提
-/
def check_8d566647e2ed_26 : Clause := .ban "未经省人民政府渔业行政主管部门批准" "" "捕捞、收购、销售天然水域中河蟹、鳗鱼等有重要经济价值的水生动物怀卵亲体和苗种"
theorem rule_8d566647e2ed_26 (f : Key → Fact) :
    evaluate check_8d566647e2ed_26 f = .opposed ↔ Opposed check_8d566647e2ed_26 f :=
  opposed_iff _ _
example : probes check_8d566647e2ed_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二十二条（节选）　省人民政府林业主管部门在批准修复方案前，应当征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见。
阶段义务
-/
def check_cfc8f1578083_22 : Clause := .duty "省人民政府林业主管部门在批准修复方案前" "" "征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门的意见"
theorem rule_cfc8f1578083_22 (f : Key → Fact) :
    evaluate check_cfc8f1578083_22 f = .opposed ↔ Opposed check_cfc8f1578083_22 f :=
  opposed_iff _ _
example : probes check_cfc8f1578083_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十六条（节选）　固定献血点设置后，不得随意拆除、迁移或者改变其功能、用途。
阶段禁止
-/
def check_b50419df9aef_16 : Clause := .ban "固定献血点设置后" "" "随意拆除、迁移或者改变其功能、用途"
theorem rule_b50419df9aef_16 (f : Key → Fact) :
    evaluate check_b50419df9aef_16 f = .opposed ↔ Opposed check_b50419df9aef_16 f :=
  opposed_iff _ _
example : probes check_b50419df9aef_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十六条（节选）　规划审批机关在审批专项规划草案时，应当将环境影响报告书结论以及审查意见作为决策的重要依据。
阶段义务
-/
def check_ae52862f7280_16 : Clause := .duty "规划审批机关在审批专项规划草案时" "" "将环境影响报告书结论以及审查意见作为决策的重要依据"
theorem rule_ae52862f7280_16 (f : Key → Fact) :
    evaluate check_ae52862f7280_16 f = .opposed ↔ Opposed check_ae52862f7280_16 f :=
  opposed_iff _ _
example : probes check_ae52862f7280_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十八条（节选）　规划编制机关在对环境有重大影响的规划实施后，应当及时组织规划环境影响的跟踪评价。
阶段义务
-/
def check_ae52862f7280_18 : Clause := .duty "规划编制机关在对环境有重大影响的规划实施后" "" "及时组织规划环境影响的跟踪评价"
theorem rule_ae52862f7280_18 (f : Key → Fact) :
    evaluate check_ae52862f7280_18 f = .opposed ↔ Opposed check_ae52862f7280_18 f :=
  opposed_iff _ _
example : probes check_ae52862f7280_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十六条（节选）　具体控制办法在制定前，应当公开听取社会意见。
阶段义务
-/
def check_aef7a980b8d3_16 : Clause := .duty "具体控制办法在制定前" "" "公开听取社会意见"
theorem rule_aef7a980b8d3_16 (f : Key → Fact) :
    evaluate check_aef7a980b8d3_16 f = .opposed ↔ Opposed check_aef7a980b8d3_16 f :=
  opposed_iff _ _
example : probes check_aef7a980b8d3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十六条（节选）　城市交通、景观、土地使用等情况发生变化时，公安机关交通管理部门应当在征求城市规划行政主管部门意见后及时撤除停车泊位。
阶段义务
-/
def check_aef7a980b8d3_26 : Clause := .duty "城市交通、景观、土地使用等情况发生变化时" "公安机关交通管理部门" "在征求城市规划行政主管部门意见后及时撤除停车泊位"
theorem rule_aef7a980b8d3_26 (f : Key → Fact) :
    evaluate check_aef7a980b8d3_26 f = .opposed ↔ Opposed check_aef7a980b8d3_26 f :=
  opposed_iff _ _
example : probes check_aef7a980b8d3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十三条（节选）　当采砂危及河势稳定、防洪安全时，水行政主管部门及其水管单位应当责令采砂单位和个人立即停止开采。
阶段义务
-/
def check_e15fc4cfeab0_13 : Clause := .duty "当采砂危及河势稳定、防洪安全时" "水行政主管部门及其水管单位" "责令采砂单位和个人立即停止开采"
theorem rule_e15fc4cfeab0_13 (f : Key → Fact) :
    evaluate check_e15fc4cfeab0_13 f = .opposed ↔ Opposed check_e15fc4cfeab0_13 f :=
  opposed_iff _ _
example : probes check_e15fc4cfeab0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十四条（节选）　县级以上人民政府有关部门在对用人单位开展劳动法律法规监督检查活动时，应当通知同级工会指派工会劳动法律监督员参加。
阶段义务
-/
def check_eb2a0b9854ef_24 : Clause := .duty "县级以上人民政府有关部门在对用人单位开展劳动法律法规监督检查活动时" "" "通知同级工会指派工会劳动法律监督员参加"
theorem rule_eb2a0b9854ef_24 (f : Key → Fact) :
    evaluate check_eb2a0b9854ef_24 f = .opposed ↔ Opposed check_eb2a0b9854ef_24 f :=
  opposed_iff _ _
example : probes check_eb2a0b9854ef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十七条（节选）　未经市政设施主管部门和公安机关交通管理部门批准，任何单位或者个人不得擅自占用或者挖掘城市道路。
批准或同意等前提
-/
def check_e721475e534e_27 : Clause := .ban "未经市政设施主管部门和公安机关交通管理部门批准" "任何单位或者个人" "擅自占用或者挖掘城市道路"
theorem rule_e721475e534e_27 (f : Key → Fact) :
    evaluate check_e721475e534e_27 f = .opposed ↔ Opposed check_e721475e534e_27 f :=
  opposed_iff _ _
example : probes check_e721475e534e_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十七条（节选）　房屋建筑和市政基础设施建设工程开工前，建设单位应当向县级以上人民政府住房城乡建设主管部门申请领取施工许可证。
阶段义务
-/
def check_7e4076edc1b0_27 : Clause := .duty "房屋建筑和市政基础设施建设工程开工前" "建设单位" "向县级以上人民政府住房城乡建设主管部门申请领取施工许可证"
theorem rule_7e4076edc1b0_27 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_27 f = .opposed ↔ Opposed check_7e4076edc1b0_27 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十八条（节选）　在施工期间，施工、工程监理单位应当依据合同派驻本单位项目经理、项目总监理工程师等关键岗位人员。
阶段义务
-/
def check_7e4076edc1b0_28 : Clause := .duty "在施工期间" "施工、工程监理单位" "依据合同派驻本单位项目经理、项目总监理工程师等关键岗位人员"
theorem rule_7e4076edc1b0_28 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_28 f = .opposed ↔ Opposed check_7e4076edc1b0_28 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十一条（节选）　建设单位在开工前，应当按照国家有关规定办理工程质量监督手续。
阶段义务
-/
def check_7e4076edc1b0_41 : Clause := .duty "建设单位在开工前" "" "按照国家有关规定办理工程质量监督手续"
theorem rule_7e4076edc1b0_41 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_41 f = .opposed ↔ Opposed check_7e4076edc1b0_41 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十二条（节选）　建设单位收到建设工程竣工报告后，应当组织设计、施工、工程监理等有关单位进行竣工验收。
阶段义务
-/
def check_7e4076edc1b0_42 : Clause := .duty "建设单位收到建设工程竣工报告后" "" "组织设计、施工、工程监理等有关单位进行竣工验收"
theorem rule_7e4076edc1b0_42 (f : Key → Fact) :
    evaluate check_7e4076edc1b0_42 f = .opposed ↔ Opposed check_7e4076edc1b0_42 f :=
  opposed_iff _ _
example : probes check_7e4076edc1b0_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十五条（节选）　发包方收到工程量报告后，应当按照合同约定及时核对并确认。
阶段义务
-/
def check_49976b2cb930_15 : Clause := .duty "发包方收到工程量报告后" "" "按照合同约定及时核对并确认"
theorem rule_49976b2cb930_15 (f : Key → Fact) :
    evaluate check_49976b2cb930_15 f = .opposed ↔ Opposed check_49976b2cb930_15 f :=
  opposed_iff _ _
example : probes check_49976b2cb930_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十六条（节选）　发包方支付工程款时，应当将相应的建筑务工人工费、安全文明施工费转入承包方在银行开立的专户。
阶段义务
-/
def check_49976b2cb930_16 : Clause := .duty "发包方支付工程款时" "" "将相应的建筑务工人工费、安全文明施工费转入承包方在银行开立的专户"
theorem rule_49976b2cb930_16 (f : Key → Fact) :
    evaluate check_49976b2cb930_16 f = .opposed ↔ Opposed check_49976b2cb930_16 f :=
  opposed_iff _ _
example : probes check_49976b2cb930_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十七条（节选）　在水事纠纷解决前，当事人不得单方面改变现状。
阶段禁止
-/
def check_38276d6bed22_27 : Clause := .ban "在水事纠纷解决前" "当事人" "单方面改变现状"
theorem rule_38276d6bed22_27 (f : Key → Fact) :
    evaluate check_38276d6bed22_27 f = .opposed ↔ Opposed check_38276d6bed22_27 f :=
  opposed_iff _ _
example : probes check_38276d6bed22_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十五条（节选）　执法人员进行监督检查时，有关经营单位应当如实提供与经营活动有关的资料。
阶段义务
-/
def check_fe34fe33036a_35 : Clause := .duty "执法人员进行监督检查时" "有关经营单位" "如实提供与经营活动有关的资料"
theorem rule_fe34fe33036a_35 (f : Key → Fact) :
    evaluate check_fe34fe33036a_35 f = .opposed ↔ Opposed check_fe34fe33036a_35 f :=
  opposed_iff _ _
example : probes check_fe34fe33036a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十七条（节选）　公共场所发生突发事件时，应当优先救护未成年人。
阶段义务
-/
def check_c64f875be52e_27 : Clause := .duty "公共场所发生突发事件时" "" "优先救护未成年人"
theorem rule_c64f875be52e_27 (f : Key → Fact) :
    evaluate check_c64f875be52e_27 f = .opposed ↔ Opposed check_c64f875be52e_27 f :=
  opposed_iff _ _
example : probes check_c64f875be52e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十一条（节选）　未经未成年人的父母或者其他监护人同意，不得向未成年人提供医疗美容服务。
批准或同意等前提
-/
def check_c64f875be52e_31 : Clause := .ban "未经未成年人的父母或者其他监护人同意" "" "向未成年人提供医疗美容服务"
theorem rule_c64f875be52e_31 (f : Key → Fact) :
    evaluate check_c64f875be52e_31 f = .opposed ↔ Opposed check_c64f875be52e_31 f :=
  opposed_iff _ _
example : probes check_c64f875be52e_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十八条（节选）　发生林业有害生物疫情时，应当按照国家有关规定划定疫区。
阶段义务
-/
def check_60c97001bf12_28 : Clause := .duty "发生林业有害生物疫情时" "" "按照国家有关规定划定疫区"
theorem rule_60c97001bf12_28 (f : Key → Fact) :
    evaluate check_60c97001bf12_28 f = .opposed ↔ Opposed check_60c97001bf12_28 f :=
  opposed_iff _ _
example : probes check_60c97001bf12_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第四十二条（节选）　林检人员执行检疫任务时，应当穿着检疫制服、佩带林检标志和出示有效证件。
阶段义务
-/
def check_60c97001bf12_42 : Clause := .duty "林检人员执行检疫任务时" "" "穿着检疫制服、佩带林检标志和出示有效证件"
theorem rule_60c97001bf12_42 (f : Key → Fact) :
    evaluate check_60c97001bf12_42 f = .opposed ↔ Opposed check_60c97001bf12_42 f :=
  opposed_iff _ _
example : probes check_60c97001bf12_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第九条（节选）　未经批准，任何单位和个人不得设立森林公园。
批准或同意等前提
-/
def check_e7ee7db05ead_9 : Clause := .ban "未经批准" "任何单位和个人" "设立森林公园"
theorem rule_e7ee7db05ead_9 (f : Key → Fact) :
    evaluate check_e7ee7db05ead_9 f = .opposed ↔ Opposed check_e7ee7db05ead_9 f :=
  opposed_iff _ _
example : probes check_e7ee7db05ead_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十条（节选）　在制定涉及少数民族重要政策、决定时，应当听取少数民族公民的意见。
阶段义务
-/
def check_0c2e78fc951c_10 : Clause := .duty "在制定涉及少数民族重要政策、决定时" "" "听取少数民族公民的意见"
theorem rule_0c2e78fc951c_10 (f : Key → Fact) :
    evaluate check_0c2e78fc951c_10 f = .opposed ↔ Opposed check_0c2e78fc951c_10 f :=
  opposed_iff _ _
example : probes check_0c2e78fc951c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二十一条（节选）　高等学校、高级中学、职业学校在招收新生时，应当执行国家和省有关对少数民族考生加分或者降分录取等优惠政策。
阶段义务
-/
def check_0c2e78fc951c_21 : Clause := .duty "高等学校、高级中学、职业学校在招收新生时" "" "执行国家和省有关对少数民族考生加分或者降分录取等优惠政策"
theorem rule_0c2e78fc951c_21 (f : Key → Fact) :
    evaluate check_0c2e78fc951c_21 f = .opposed ↔ Opposed check_0c2e78fc951c_21 f :=
  opposed_iff _ _
example : probes check_0c2e78fc951c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十四条（节选）　具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
阶段义务
-/
def check_76b96af48ee4_24 : Clause := .duty "具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时" "" "使用符合国家气象技术标准的气象资料"
theorem rule_76b96af48ee4_24 (f : Key → Fact) :
    evaluate check_76b96af48ee4_24 f = .opposed ↔ Opposed check_76b96af48ee4_24 f :=
  opposed_iff _ _
example : probes check_76b96af48ee4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十三条（节选）　未经批准，不得中止水文监测。
批准或同意等前提
-/
def check_bca1ff00ceb9_13 : Clause := .ban "未经批准" "" "中止水文监测"
theorem rule_bca1ff00ceb9_13 (f : Key → Fact) :
    evaluate check_bca1ff00ceb9_13 f = .opposed ↔ Opposed check_bca1ff00ceb9_13 f :=
  opposed_iff _ _
example : probes check_bca1ff00ceb9_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第六条（节选）　公安机关交通管理部门办理货运车辆注册登记和定期检验时，应当对货运车辆的拼装、改装情况予以查验。
阶段义务
-/
def check_63873c4e4175_6 : Clause := .duty "公安机关交通管理部门办理货运车辆注册登记和定期检验时" "" "对货运车辆的拼装、改装情况予以查验"
theorem rule_63873c4e4175_6 (f : Key → Fact) :
    evaluate check_63873c4e4175_6 f = .opposed ↔ Opposed check_63873c4e4175_6 f :=
  opposed_iff _ _
example : probes check_63873c4e4175_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十七条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_90df118e1e40_17 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_90df118e1e40_17 (f : Key → Fact) :
    evaluate check_90df118e1e40_17 f = .opposed ↔ Opposed check_90df118e1e40_17 f :=
  opposed_iff _ _
example : probes check_90df118e1e40_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十条（节选）　志愿消防队员参加外单位火灾扑救时，本单位应当予以支持。
阶段义务
-/
def check_797aea3f5e44_50 : Clause := .duty "志愿消防队员参加外单位火灾扑救时" "本单位" "予以支持"
theorem rule_797aea3f5e44_50 (f : Key → Fact) :
    evaluate check_797aea3f5e44_50 f = .opposed ↔ Opposed check_797aea3f5e44_50 f :=
  opposed_iff _ _
example : probes check_797aea3f5e44_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十七条（节选）　国家综合性消防救援队、专职消防队在组织开展灭火和应急预案演练、重大危险源火灾风险和危害评估等工作时，有关单位应当予以协助。
阶段义务
-/
def check_797aea3f5e44_57 : Clause := .duty "国家综合性消防救援队、专职消防队在组织开展灭火和应急预案演练、重大危险源火灾风险和危害评估等工作时" "有关单位" "予以协助"
theorem rule_797aea3f5e44_57 (f : Key → Fact) :
    evaluate check_797aea3f5e44_57 f = .opposed ↔ Opposed check_797aea3f5e44_57 f :=
  opposed_iff _ _
example : probes check_797aea3f5e44_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十条（节选）　编制沿湖城市、镇、乡和村庄的城乡规划时，应当征求湖泊保护有关部门的意见。
阶段义务
-/
def check_859254ef0180_30 : Clause := .duty "编制沿湖城市、镇、乡和村庄的城乡规划时" "" "征求湖泊保护有关部门的意见"
theorem rule_859254ef0180_30 (f : Key → Fact) :
    evaluate check_859254ef0180_30 f = .opposed ↔ Opposed check_859254ef0180_30 f :=
  opposed_iff _ _
example : probes check_859254ef0180_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十九条（节选）　建设单位组织项目工程验收和分户验收时，应当通知前期物业服务企业参与。
阶段义务
-/
def check_4e5abe519af4_39 : Clause := .duty "建设单位组织项目工程验收和分户验收时" "" "通知前期物业服务企业参与"
theorem rule_4e5abe519af4_39 (f : Key → Fact) :
    evaluate check_4e5abe519af4_39 f = .opposed ↔ Opposed check_4e5abe519af4_39 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十一条（节选）　前期物业服务合同终止时，物业服务企业应当将物业服务用房和物业共用部位、共用设施设备及相关资料移交业主委员会。
阶段义务
-/
def check_4e5abe519af4_51 : Clause := .duty "前期物业服务合同终止时" "物业服务企业" "将物业服务用房和物业共用部位、共用设施设备及相关资料移交业主委员会"
theorem rule_4e5abe519af4_51 (f : Key → Fact) :
    evaluate check_4e5abe519af4_51 f = .opposed ↔ Opposed check_4e5abe519af4_51 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十六条（节选）　建设单位销售房屋时，应当将车位、车库规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人。
阶段义务
-/
def check_4e5abe519af4_86 : Clause := .duty "建设单位销售房屋时" "" "将车位、车库规划配建数量、位置、租售价格等信息在房屋销售现场公示并书面告知买受人"
theorem rule_4e5abe519af4_86 (f : Key → Fact) :
    evaluate check_4e5abe519af4_86 f = .opposed ↔ Opposed check_4e5abe519af4_86 f :=
  opposed_iff _ _
example : probes check_4e5abe519af4_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十五条（节选）　建设单位在改建、扩建建设项目时，应当同时治理与建设项目有关的原有污染源。
阶段义务
-/
def check_9818ce7a0287_15 : Clause := .duty "建设单位在改建、扩建建设项目时" "" "同时治理与建设项目有关的原有污染源"
theorem rule_9818ce7a0287_15 (f : Key → Fact) :
    evaluate check_9818ce7a0287_15 f = .opposed ↔ Opposed check_9818ce7a0287_15 f :=
  opposed_iff _ _
example : probes check_9818ce7a0287_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第五十一条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告。
阶段义务
-/
def check_9818ce7a0287_51 : Clause := .duty "生态环境主管部门接到报告后" "" "及时向本级人民政府报告"
theorem rule_9818ce7a0287_51 (f : Key → Fact) :
    evaluate check_9818ce7a0287_51 f = .opposed ↔ Opposed check_9818ce7a0287_51 f :=
  opposed_iff _ _
example : probes check_9818ce7a0287_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十四条（节选）　公安机关交通管理部门对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时，应当坚持处罚与教育相结合。
阶段义务
-/
def check_8b0b2a698710_34 : Clause := .duty "公安机关交通管理部门对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时" "" "坚持处罚与教育相结合"
theorem rule_8b0b2a698710_34 (f : Key → Fact) :
    evaluate check_8b0b2a698710_34 f = .opposed ↔ Opposed check_8b0b2a698710_34 f :=
  opposed_iff _ _
example : probes check_8b0b2a698710_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十五条（节选）　当事人接受处理后，公安机关交通管理部门应当及时返还被扣留的电动自行车。
阶段义务
-/
def check_8b0b2a698710_45 : Clause := .duty "当事人接受处理后" "公安机关交通管理部门" "及时返还被扣留的电动自行车"
theorem rule_8b0b2a698710_45 (f : Key → Fact) :
    evaluate check_8b0b2a698710_45 f = .opposed ↔ Opposed check_8b0b2a698710_45 f :=
  opposed_iff _ _
example : probes check_8b0b2a698710_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十三条（节选）　畜禽饲养场、养殖专业户和农村散养户在畜禽出售前，应当依法向所在地动物卫生监督机构申报检疫。
阶段义务
-/
def check_5bf7acbd44e9_13 : Clause := .duty "畜禽饲养场、养殖专业户和农村散养户在畜禽出售前" "" "依法向所在地动物卫生监督机构申报检疫"
theorem rule_5bf7acbd44e9_13 (f : Key → Fact) :
    evaluate check_5bf7acbd44e9_13 f = .opposed ↔ Opposed check_5bf7acbd44e9_13 f :=
  opposed_iff _ _
example : probes check_5bf7acbd44e9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十六条（节选）　畜禽屠宰场（厂、点）和肉类加工企业屠宰畜禽前，应当依法向所在地动物卫生监督机构申报检疫。
阶段义务
-/
def check_5bf7acbd44e9_16 : Clause := .duty "畜禽屠宰场（厂、点）和肉类加工企业屠宰畜禽前" "" "依法向所在地动物卫生监督机构申报检疫"
theorem rule_5bf7acbd44e9_16 (f : Key → Fact) :
    evaluate check_5bf7acbd44e9_16 f = .opposed ↔ Opposed check_5bf7acbd44e9_16 f :=
  opposed_iff _ _
example : probes check_5bf7acbd44e9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第十六条（节选）　探矿权人完成勘查项目后，必须编写勘查报告。
阶段义务
-/
def check_a5e857bb1b65_16 : Clause := .duty "探矿权人完成勘查项目后" "" "编写勘查报告"
theorem rule_a5e857bb1b65_16 (f : Key → Fact) :
    evaluate check_a5e857bb1b65_16 f = .opposed ↔ Opposed check_a5e857bb1b65_16 f :=
  opposed_iff _ _
example : probes check_a5e857bb1b65_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第九条（节选）　学校收费时，应当向学生或者其家长公布本学期的收费项目和收费标准。
阶段义务
-/
def check_6a0d08999792_9 : Clause := .duty "学校收费时" "" "向学生或者其家长公布本学期的收费项目和收费标准"
theorem rule_6a0d08999792_9 (f : Key → Fact) :
    evaluate check_6a0d08999792_9 f = .opposed ↔ Opposed check_6a0d08999792_9 f :=
  opposed_iff _ _
example : probes check_6a0d08999792_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十四条（节选）　本级人民政府难以有效控制突发事件事态或者难以消除其引发的严重社会危害时，应当及时报请上一级人民政府指导处置。
阶段义务
-/
def check_afac3910cb48_24 : Clause := .duty "本级人民政府难以有效控制突发事件事态或者难以消除其引发的严重社会危害时" "" "及时报请上一级人民政府指导处置"
theorem rule_afac3910cb48_24 (f : Key → Fact) :
    evaluate check_afac3910cb48_24 f = .opposed ↔ Opposed check_afac3910cb48_24 f :=
  opposed_iff _ _
example : probes check_afac3910cb48_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十一条（节选）　建设单位在开展咨询、设计、施工、监理、检验检测、材料设备购置以及相关招标活动时，应当向相关单位明示建筑工程的绿色建筑标准等级或者参数要求。
阶段义务
-/
def check_f0a440e9a47d_11 : Clause := .duty "建设单位在开展咨询、设计、施工、监理、检验检测、材料设备购置以及相关招标活动时" "" "向相关单位明示建筑工程的绿色建筑标准等级或者参数要求"
theorem rule_f0a440e9a47d_11 (f : Key → Fact) :
    evaluate check_f0a440e9a47d_11 f = .opposed ↔ Opposed check_f0a440e9a47d_11 f :=
  opposed_iff _ _
example : probes check_f0a440e9a47d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十四条（节选）　列入征收范围的危险房屋拆除后，应当依法予以货币补偿或者产权调换。
阶段义务
-/
def check_79468768a60d_14 : Clause := .duty "列入征收范围的危险房屋拆除后" "" "依法予以货币补偿或者产权调换"
theorem rule_79468768a60d_14 (f : Key → Fact) :
    evaluate check_79468768a60d_14 f = .opposed ↔ Opposed check_79468768a60d_14 f :=
  opposed_iff _ _
example : probes check_79468768a60d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十五条（节选）　血防专业机构、动物防疫监督机构在开展调查时，血防区的有关单位和公民应当予以配合。
阶段义务
-/
def check_8719fa7cbd7e_15 : Clause := .duty "血防专业机构、动物防疫监督机构在开展调查时" "血防区的有关单位和公民" "予以配合"
theorem rule_8719fa7cbd7e_15 (f : Key → Fact) :
    evaluate check_8719fa7cbd7e_15 f = .opposed ↔ Opposed check_8719fa7cbd7e_15 f :=
  opposed_iff _ _
example : probes check_8719fa7cbd7e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第十四条（节选）　县（市、区）平安建设工作机构对见义勇为进行调查核实时，有关单位和个人应当予以配合。
阶段义务
-/
def check_24a5bc6495e9_14 : Clause := .duty "县（市、区）平安建设工作机构对见义勇为进行调查核实时" "有关单位和个人" "予以配合"
theorem rule_24a5bc6495e9_14 (f : Key → Fact) :
    evaluate check_24a5bc6495e9_14 f = .opposed ↔ Opposed check_24a5bc6495e9_14 f :=
  opposed_iff _ _
example : probes check_24a5bc6495e9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十三条（节选）　办理道路运输车辆过户变更手续时，应当完整移交道路运输车辆的技术档案。
阶段义务
-/
def check_36842c2a0965_33 : Clause := .duty "办理道路运输车辆过户变更手续时" "" "完整移交道路运输车辆的技术档案"
theorem rule_36842c2a0965_33 (f : Key → Fact) :
    evaluate check_36842c2a0965_33 f = .opposed ↔ Opposed check_36842c2a0965_33 f :=
  opposed_iff _ _
example : probes check_36842c2a0965_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第九条（节选）　未作出妥善安排前，不得征收。
阶段禁止
-/
def check_38ca8aab94c8_9 : Clause := .ban "未作出妥善安排前" "" "征收"
theorem rule_38ca8aab94c8_9 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_9 f = .opposed ↔ Opposed check_38ca8aab94c8_9 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十条（节选）　带有邮政专用标志的车船进出港口或者通过渡口、桥梁、隧道、检查站时，有关单位应当优先放行。
阶段义务
-/
def check_38ca8aab94c8_20 : Clause := .duty "带有邮政专用标志的车船进出港口或者通过渡口、桥梁、隧道、检查站时" "有关单位" "优先放行"
theorem rule_38ca8aab94c8_20 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_20 f = .opposed ↔ Opposed check_38ca8aab94c8_20 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十四条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_38ca8aab94c8_24 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_38ca8aab94c8_24 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_24 f = .opposed ↔ Opposed check_38ca8aab94c8_24 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十九条（节选）　遇到重大服务阻断时，应当及时告知用户。
阶段义务
-/
def check_38ca8aab94c8_39 : Clause := .duty "遇到重大服务阻断时" "" "及时告知用户"
theorem rule_38ca8aab94c8_39 (f : Key → Fact) :
    evaluate check_38ca8aab94c8_39 f = .opposed ↔ Opposed check_38ca8aab94c8_39 f :=
  opposed_iff _ _
example : probes check_38ca8aab94c8_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十四条（节选）　船舶洗舱水、含油污水接收后，不得在水上以过驳方式贮存。
阶段禁止
-/
def check_a0207cd7bf41_24 : Clause := .ban "船舶洗舱水、含油污水接收后" "" "在水上以过驳方式贮存"
theorem rule_a0207cd7bf41_24 (f : Key → Fact) :
    evaluate check_a0207cd7bf41_24 f = .opposed ↔ Opposed check_a0207cd7bf41_24 f :=
  opposed_iff _ _
example : probes check_a0207cd7bf41_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三十一条（节选）　执收单位征收非税收入或者税务机关代征非税收入时，应当向缴款义务人出具非税收入票据或者税收票证。
阶段义务
-/
def check_375558b297a5_31 : Clause := .duty "执收单位征收非税收入或者税务机关代征非税收入时" "" "向缴款义务人出具非税收入票据或者税收票证"
theorem rule_375558b297a5_31 (f : Key → Fact) :
    evaluate check_375558b297a5_31 f = .opposed ↔ Opposed check_375558b297a5_31 f :=
  opposed_iff _ _
example : probes check_375558b297a5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十八条（节选）　县级以上人民政府在开展群体性预防接种和应急接种工作时，应当组织有关部门做好人员培训、宣传教育、物资调用等工作。
阶段义务
-/
def check_03ed492b3fcc_18 : Clause := .duty "县级以上人民政府在开展群体性预防接种和应急接种工作时" "" "组织有关部门做好人员培训、宣传教育、物资调用等工作"
theorem rule_03ed492b3fcc_18 (f : Key → Fact) :
    evaluate check_03ed492b3fcc_18 f = .opposed ↔ Opposed check_03ed492b3fcc_18 f :=
  opposed_iff _ _
example : probes check_03ed492b3fcc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十四条（节选）　交易会、展销会举办期间，食品安全监督管理部门应当进行现场巡查。
阶段义务
-/
def check_fc44524b33ec_24 : Clause := .duty "交易会、展销会举办期间" "食品安全监督管理部门" "进行现场巡查"
theorem rule_fc44524b33ec_24 (f : Key → Fact) :
    evaluate check_fc44524b33ec_24 f = .opposed ↔ Opposed check_fc44524b33ec_24 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十六条（节选）　食品安全风险消除后，应当解除控制措施并向社会公布。
阶段义务
-/
def check_fc44524b33ec_66 : Clause := .duty "食品安全风险消除后" "" "解除控制措施并向社会公布"
theorem rule_fc44524b33ec_66 (f : Key → Fact) :
    evaluate check_fc44524b33ec_66 f = .opposed ↔ Opposed check_fc44524b33ec_66 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十三条（节选）　污水集中处理设施运营单位对汇水范围内排污单位的排水进行取样检测时，有关排污单位应当提供便利条件。
阶段义务
-/
def check_f2a9deaf6849_33 : Clause := .duty "污水集中处理设施运营单位对汇水范围内排污单位的排水进行取样检测时" "有关排污单位" "提供便利条件"
theorem rule_f2a9deaf6849_33 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_33 f = .opposed ↔ Opposed check_f2a9deaf6849_33 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十条（节选）　有关部门在批准前，应当征求省巢湖管理局的意见。
阶段义务
-/
def check_f2a9deaf6849_40 : Clause := .duty "有关部门在批准前" "" "征求省巢湖管理局的意见"
theorem rule_f2a9deaf6849_40 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_40 f = .opposed ↔ Opposed check_f2a9deaf6849_40 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第七条（节选）　风景名胜区的详细规划依法报批准前，应当经黄山市人民代表大会常务委员会审议。
阶段义务
-/
def check_f60178427837_7 : Clause := .duty "风景名胜区的详细规划依法报批准前" "" "经黄山市人民代表大会常务委员会审议"
theorem rule_f60178427837_7 (f : Key → Fact) :
    evaluate check_f60178427837_7 f = .opposed ↔ Opposed check_f60178427837_7 f :=
  opposed_iff _ _
example : probes check_f60178427837_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
