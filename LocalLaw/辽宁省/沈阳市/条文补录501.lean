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

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十一条（节选）　市规划行政部门对历史文化名城保护规划范围内的建设项目进行规划审批时，应当对建设项目进行有关历史文化名城风貌影响的评估。
阶段义务
-/
def check_cdd50cb917f6_21 : Clause := .duty "市规划行政部门对历史文化名城保护规划范围内的建设项目进行规划审批时" "" "对建设项目进行有关历史文化名城风貌影响的评估"
theorem rule_cdd50cb917f6_21 (f : Key → Fact) :
    evaluate check_cdd50cb917f6_21 f = .opposed ↔ Opposed check_cdd50cb917f6_21 f :=
  opposed_iff _ _
example : probes check_cdd50cb917f6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十三条（节选）　学校建设工程完工后，应当依法组织竣工验收。
阶段义务
-/
def check_2f77d31f0e78_23 : Clause := .duty "学校建设工程完工后" "" "依法组织竣工验收"
theorem rule_2f77d31f0e78_23 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_23 f = .opposed ↔ Opposed check_2f77d31f0e78_23 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十四条（节选）　未经依法批准，不得将学校校舍、场地和教学设施设备转让、出租或者改变用途。
批准或同意等前提
-/
def check_2f77d31f0e78_24 : Clause := .ban "未经依法批准" "" "将学校校舍、场地和教学设施设备转让、出租或者改变用途"
theorem rule_2f77d31f0e78_24 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_24 f = .opposed ↔ Opposed check_2f77d31f0e78_24 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_cbc36c1f145c_35 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_cbc36c1f145c_35 (f : Key → Fact) :
    evaluate check_cbc36c1f145c_35 f = .opposed ↔ Opposed check_cbc36c1f145c_35 f :=
  opposed_iff _ _
example : probes check_cbc36c1f145c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十一条（节选）　常务委员会审议地方性法规案时，应当逐条进行审议。
阶段义务
-/
def check_cbc36c1f145c_41 : Clause := .duty "常务委员会审议地方性法规案时" "" "逐条进行审议"
theorem rule_cbc36c1f145c_41 (f : Key → Fact) :
    evaluate check_cbc36c1f145c_41 f = .opposed ↔ Opposed check_cbc36c1f145c_41 f :=
  opposed_iff _ _
example : probes check_cbc36c1f145c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_cbc36c1f145c_47 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_cbc36c1f145c_47 (f : Key → Fact) :
    evaluate check_cbc36c1f145c_47 f = .opposed ↔ Opposed check_cbc36c1f145c_47 f :=
  opposed_iff _ _
example : probes check_cbc36c1f145c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十四条（节选）　调解员不能履行调解职责时，调解组织应当及时调整。
阶段义务
-/
def check_e4657d5ccd5d_14 : Clause := .duty "调解员不能履行调解职责时" "调解组织" "及时调整"
theorem rule_e4657d5ccd5d_14 (f : Key → Fact) :
    evaluate check_e4657d5ccd5d_14 f = .opposed ↔ Opposed check_e4657d5ccd5d_14 f :=
  opposed_iff _ _
example : probes check_e4657d5ccd5d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十八条（节选）　地铁建设单位、运营单位进行安全技术防护和测量监测时，沿线相关单位和个人应当支持和配合。
阶段义务
-/
def check_7cf88e5d32b3_38 : Clause := .duty "地铁建设单位、运营单位进行安全技术防护和测量监测时" "沿线相关单位和个人" "支持和配合"
theorem rule_7cf88e5d32b3_38 (f : Key → Fact) :
    evaluate check_7cf88e5d32b3_38 f = .opposed ↔ Opposed check_7cf88e5d32b3_38 f :=
  opposed_iff _ _
example : probes check_7cf88e5d32b3_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十二条（节选）　在建设工程竣工规划核实前，建设单位或者个人应当保持公示牌及其内容的完整。
阶段义务
-/
def check_3b41a35a9a30_22 : Clause := .duty "在建设工程竣工规划核实前" "建设单位或者个人" "保持公示牌及其内容的完整"
theorem rule_3b41a35a9a30_22 (f : Key → Fact) :
    evaluate check_3b41a35a9a30_22 f = .opposed ↔ Opposed check_3b41a35a9a30_22 f :=
  opposed_iff _ _
example : probes check_3b41a35a9a30_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十三条（节选）　建设工程开工前，建设单位或者个人应当委托具有相应资质的测绘单位进行定位、放线。
阶段义务
-/
def check_3b41a35a9a30_23 : Clause := .duty "建设工程开工前" "建设单位或者个人" "委托具有相应资质的测绘单位进行定位、放线"
theorem rule_3b41a35a9a30_23 (f : Key → Fact) :
    evaluate check_3b41a35a9a30_23 f = .opposed ↔ Opposed check_3b41a35a9a30_23 f :=
  opposed_iff _ _
example : probes check_3b41a35a9a30_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十八条（节选）　新建、改建或者扩建城市道路时，城市建设主管部门应当按照规划要求和技术规范同步规划、建设港湾式停靠站和站台等公共汽车客运设施。
阶段义务
-/
def check_d2495461dbe2_18 : Clause := .duty "新建、改建或者扩建城市道路时" "城市建设主管部门" "按照规划要求和技术规范同步规划、建设港湾式停靠站和站台等公共汽车客运设施"
theorem rule_d2495461dbe2_18 (f : Key → Fact) :
    evaluate check_d2495461dbe2_18 f = .opposed ↔ Opposed check_d2495461dbe2_18 f :=
  opposed_iff _ _
example : probes check_d2495461dbe2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十一条（节选）　建设单位办理地下管线施工许可手续时，市或者区、县（市）建设主管部门应当书面告知建设单位地下管线工程竣工后需移交的城建档案材料和要求。
阶段义务
-/
def check_0567c9cbefc0_21 : Clause := .duty "建设单位办理地下管线施工许可手续时" "市或者区、县（市）建设主管部门" "书面告知建设单位地下管线工程竣工后需移交的城建档案材料和要求"
theorem rule_0567c9cbefc0_21 (f : Key → Fact) :
    evaluate check_0567c9cbefc0_21 f = .opposed ↔ Opposed check_0567c9cbefc0_21 f :=
  opposed_iff _ _
example : probes check_0567c9cbefc0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十五条（节选）　建设项目的附属绿化工程设计方案（以下简称设计方案）按照基本建设程序审批时，应当有市或者区、县（市）城市绿化主管部门参加审查。
阶段义务
-/
def check_a1efe5e31b9a_15 : Clause := .duty "建设项目的附属绿化工程设计方案（以下简称设计方案）按照基本建设程序审批时" "" "有市或者区、县（市）城市绿化主管部门参加审查"
theorem rule_a1efe5e31b9a_15 (f : Key → Fact) :
    evaluate check_a1efe5e31b9a_15 f = .opposed ↔ Opposed check_a1efe5e31b9a_15 f :=
  opposed_iff _ _
example : probes check_a1efe5e31b9a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十五条（节选）　市和县（市）自然资源主管部门在核定建设项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_a1efe5e31b9a_25 : Clause := .duty "市和县（市）自然资源主管部门在核定建设项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_a1efe5e31b9a_25 (f : Key → Fact) :
    evaluate check_a1efe5e31b9a_25 f = .opposed ↔ Opposed check_a1efe5e31b9a_25 f :=
  opposed_iff _ _
example : probes check_a1efe5e31b9a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十四条（节选）　因缺损影响交通和安全时，有关产权单位应当及时补缺、修复。
阶段义务
-/
def check_986a460e49dd_24 : Clause := .duty "因缺损影响交通和安全时" "有关产权单位" "及时补缺、修复"
theorem rule_986a460e49dd_24 (f : Key → Fact) :
    evaluate check_986a460e49dd_24 f = .opposed ↔ Opposed check_986a460e49dd_24 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十六条（节选）　每年11月1日至翌年4月15日期间，任何单位和个人不得进行挖掘道路施工。
阶段禁止
-/
def check_986a460e49dd_36 : Clause := .ban "每年11月1日至翌年4月15日期间" "任何单位和个人" "进行挖掘道路施工"
theorem rule_986a460e49dd_36 (f : Key → Fact) :
    evaluate check_986a460e49dd_36 f = .opposed ↔ Opposed check_986a460e49dd_36 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十七条（节选）　未经批准，任何单位和个人不得改变城市道路原设计结构和使用功能。
批准或同意等前提
-/
def check_986a460e49dd_37 : Clause := .ban "未经批准" "任何单位和个人" "改变城市道路原设计结构和使用功能"
theorem rule_986a460e49dd_37 (f : Key → Fact) :
    evaluate check_986a460e49dd_37 f = .opposed ↔ Opposed check_986a460e49dd_37 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十三条（节选）　市和区、县（市）人民政府以及有关部门在提供公共服务或者建设公共卫生间等公共服务设施时，应当兼顾女性的特殊需求。
阶段义务
-/
def check_6c9e04c59817_13 : Clause := .duty "市和区、县（市）人民政府以及有关部门在提供公共服务或者建设公共卫生间等公共服务设施时" "" "兼顾女性的特殊需求"
theorem rule_6c9e04c59817_13 (f : Key → Fact) :
    evaluate check_6c9e04c59817_13 f = .opposed ↔ Opposed check_6c9e04c59817_13 f :=
  opposed_iff _ _
example : probes check_6c9e04c59817_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十六条（节选）　公安机关接到报案后，应当及时依法处理。
阶段义务
-/
def check_6c9e04c59817_16 : Clause := .duty "公安机关接到报案后" "" "及时依法处理"
theorem rule_6c9e04c59817_16 (f : Key → Fact) :
    evaluate check_6c9e04c59817_16 f = .opposed ↔ Opposed check_6c9e04c59817_16 f :=
  opposed_iff _ _
example : probes check_6c9e04c59817_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十九条（节选）　居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时，应当向当地人民政府或者有关部门报告。
阶段义务
-/
def check_0d54bd2d8dd6_39 : Clause := .duty "居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时" "" "向当地人民政府或者有关部门报告"
theorem rule_0d54bd2d8dd6_39 (f : Key → Fact) :
    evaluate check_0d54bd2d8dd6_39 f = .opposed ↔ Opposed check_0d54bd2d8dd6_39 f :=
  opposed_iff _ _
example : probes check_0d54bd2d8dd6_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十五条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_0d54bd2d8dd6_45 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_0d54bd2d8dd6_45 (f : Key → Fact) :
    evaluate check_0d54bd2d8dd6_45 f = .opposed ↔ Opposed check_0d54bd2d8dd6_45 f :=
  opposed_iff _ _
example : probes check_0d54bd2d8dd6_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第九条（节选）　建筑工程开工前，建设单位应当依法向市或者工程所在地的区、县（市）建设主管部门申请领取施工许可证。
阶段义务
-/
def check_8c80b917b285_9 : Clause := .duty "建筑工程开工前" "建设单位" "依法向市或者工程所在地的区、县（市）建设主管部门申请领取施工许可证"
theorem rule_8c80b917b285_9 (f : Key → Fact) :
    evaluate check_8c80b917b285_9 f = .opposed ↔ Opposed check_8c80b917b285_9 f :=
  opposed_iff _ _
example : probes check_8c80b917b285_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十一条（节选）　对组织或者个人给予行政处罚时，应当出具行政处罚决定书。
阶段义务
-/
def check_f70145dd7620_31 : Clause := .duty "对组织或者个人给予行政处罚时" "" "出具行政处罚决定书"
theorem rule_f70145dd7620_31 (f : Key → Fact) :
    evaluate check_f70145dd7620_31 f = .opposed ↔ Opposed check_f70145dd7620_31 f :=
  opposed_iff _ _
example : probes check_f70145dd7620_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十九条（节选）　市和区、县（市）人民政府有关部门和公共交通企业在完善交通环境、更新设备设施时，应当充分考虑残疾人无障碍需求。
阶段义务
-/
def check_b8507bae058c_29 : Clause := .duty "市和区、县（市）人民政府有关部门和公共交通企业在完善交通环境、更新设备设施时" "" "充分考虑残疾人无障碍需求"
theorem rule_b8507bae058c_29 (f : Key → Fact) :
    evaluate check_b8507bae058c_29 f = .opposed ↔ Opposed check_b8507bae058c_29 f :=
  opposed_iff _ _
example : probes check_b8507bae058c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十七条（节选）　在供热期间供热设施发生故障后，供热单位应当立即进行抢修。
阶段义务
-/
def check_8bc4ec1029c8_17 : Clause := .duty "在供热期间供热设施发生故障后" "供热单位" "立即进行抢修"
theorem rule_8bc4ec1029c8_17 (f : Key → Fact) :
    evaluate check_8bc4ec1029c8_17 f = .opposed ↔ Opposed check_8bc4ec1029c8_17 f :=
  opposed_iff _ _
example : probes check_8bc4ec1029c8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十二条（节选）　每年供热期满或者供热单位退出供热市场时，市供热用热主管部门应当将供热质量保证金及利息返还给供热单位。
阶段义务
-/
def check_8bc4ec1029c8_32 : Clause := .duty "每年供热期满或者供热单位退出供热市场时" "市供热用热主管部门" "将供热质量保证金及利息返还给供热单位"
theorem rule_8bc4ec1029c8_32 (f : Key → Fact) :
    evaluate check_8bc4ec1029c8_32 f = .opposed ↔ Opposed check_8bc4ec1029c8_32 f :=
  opposed_iff _ _
example : probes check_8bc4ec1029c8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十七条（节选）　建设单位在既有建筑节能改造工程开工时，应当向建设行政主管部门备案。
阶段义务
-/
def check_55810b30d087_27 : Clause := .duty "建设单位在既有建筑节能改造工程开工时" "" "向建设行政主管部门备案"
theorem rule_55810b30d087_27 (f : Key → Fact) :
    evaluate check_55810b30d087_27 f = .opposed ↔ Opposed check_55810b30d087_27 f :=
  opposed_iff _ _
example : probes check_55810b30d087_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十九条（节选）　建设项目竣工后，建设单位应当依法组织勘察、设计、施工、监理单位对建设项目和海绵城市设施同步进行验收。
阶段义务
-/
def check_a94f6905ce35_19 : Clause := .duty "建设项目竣工后" "建设单位" "依法组织勘察、设计、施工、监理单位对建设项目和海绵城市设施同步进行验收"
theorem rule_a94f6905ce35_19 (f : Key → Fact) :
    evaluate check_a94f6905ce35_19 f = .opposed ↔ Opposed check_a94f6905ce35_19 f :=
  opposed_iff _ _
example : probes check_a94f6905ce35_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十五条（节选）　有关主管部门在办理相关手续时，应当征求市或者区、县（市）自然资源主管部门的意见。
阶段义务
-/
def check_72b2a6ac4a80_15 : Clause := .duty "有关主管部门在办理相关手续时" "" "征求市或者区、县（市）自然资源主管部门的意见"
theorem rule_72b2a6ac4a80_15 (f : Key → Fact) :
    evaluate check_72b2a6ac4a80_15 f = .opposed ↔ Opposed check_72b2a6ac4a80_15 f :=
  opposed_iff _ _
example : probes check_72b2a6ac4a80_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十五条（节选）　建设单位交付住宅物业时，应当向房屋买受人提供住宅质量保证书、住宅使用说明书、前期物业服务合同等资料。
阶段义务
-/
def check_81d0ef21968e_15 : Clause := .duty "建设单位交付住宅物业时" "" "向房屋买受人提供住宅质量保证书、住宅使用说明书、前期物业服务合同等资料"
theorem rule_81d0ef21968e_15 (f : Key → Fact) :
    evaluate check_81d0ef21968e_15 f = .opposed ↔ Opposed check_81d0ef21968e_15 f :=
  opposed_iff _ _
example : probes check_81d0ef21968e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十条（节选）　筹备组成员名单确定后，应当以书面形式在物业管理区域内公告。
阶段义务
-/
def check_81d0ef21968e_20 : Clause := .duty "筹备组成员名单确定后" "" "以书面形式在物业管理区域内公告"
theorem rule_81d0ef21968e_20 (f : Key → Fact) :
    evaluate check_81d0ef21968e_20 f = .opposed ↔ Opposed check_81d0ef21968e_20 f :=
  opposed_iff _ _
example : probes check_81d0ef21968e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十九条（节选）　修复完成后，公共信用信息工作机构应当按照程序及时停止披露。
阶段义务
-/
def check_7964b1f8de6f_39 : Clause := .duty "修复完成后" "公共信用信息工作机构" "按照程序及时停止披露"
theorem rule_7964b1f8de6f_39 (f : Key → Fact) :
    evaluate check_7964b1f8de6f_39 f = .opposed ↔ Opposed check_7964b1f8de6f_39 f :=
  opposed_iff _ _
example : probes check_7964b1f8de6f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十三条（节选）　进行年度评估检查时，应当征求服务对象的意见。
阶段义务
-/
def check_2510e7210ace_33 : Clause := .duty "进行年度评估检查时" "" "征求服务对象的意见"
theorem rule_2510e7210ace_33 (f : Key → Fact) :
    evaluate check_2510e7210ace_33 f = .opposed ↔ Opposed check_2510e7210ace_33 f :=
  opposed_iff _ _
example : probes check_2510e7210ace_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第九条（节选）　建筑工程竣工验收时，应当进行信报箱工程专项验收。
阶段义务
-/
def check_b4208d65eeef_9 : Clause := .duty "建筑工程竣工验收时" "" "进行信报箱工程专项验收"
theorem rule_b4208d65eeef_9 (f : Key → Fact) :
    evaluate check_b4208d65eeef_9 f = .opposed ↔ Opposed check_b4208d65eeef_9 f :=
  opposed_iff _ _
example : probes check_b4208d65eeef_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
