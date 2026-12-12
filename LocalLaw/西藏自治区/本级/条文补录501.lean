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

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见。
阶段义务
-/
def check_845ea936d5af_10 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的办理意见"
theorem rule_845ea936d5af_10 (f : Key → Fact) :
    evaluate check_845ea936d5af_10 f = .opposed ↔ Opposed check_845ea936d5af_10 f :=
  opposed_iff _ _
example : probes check_845ea936d5af_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十二条（节选）　承办单位接到代表建议、批评和意见后，应当在三个月内答复代表。
阶段义务
-/
def check_845ea936d5af_12 : Clause := .duty "承办单位接到代表建议、批评和意见后" "" "在三个月内答复代表"
theorem rule_845ea936d5af_12 (f : Key → Fact) :
    evaluate check_845ea936d5af_12 f = .opposed ↔ Opposed check_845ea936d5af_12 f :=
  opposed_iff _ _
example : probes check_845ea936d5af_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十六条（节选）　自治区人大常委会审议人事任免案时，有关机关应当派员到会听取意见并答复询问。
阶段义务
-/
def check_6075cdd2f89f_16 : Clause := .duty "自治区人大常委会审议人事任免案时" "有关机关" "派员到会听取意见并答复询问"
theorem rule_6075cdd2f89f_16 (f : Key → Fact) :
    evaluate check_6075cdd2f89f_16 f = .opposed ↔ Opposed check_6075cdd2f89f_16 f :=
  opposed_iff _ _
example : probes check_6075cdd2f89f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十条（节选）　常委会会议举行前，常委会组成人员应当就会议议题做好审议准备。
阶段义务
-/
def check_ab20a864266f_10 : Clause := .duty "常委会会议举行前" "常委会组成人员" "就会议议题做好审议准备"
theorem rule_ab20a864266f_10 (f : Key → Fact) :
    evaluate check_ab20a864266f_10 f = .opposed ↔ Opposed check_ab20a864266f_10 f :=
  opposed_iff _ _
example : probes check_ab20a864266f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十八条（节选）　每年12月中旬前，常委会组成人员应当书面向常委会提交履行职责情况报告。
阶段义务
-/
def check_ab20a864266f_18 : Clause := .duty "每年12月中旬前" "常委会组成人员" "书面向常委会提交履行职责情况报告"
theorem rule_ab20a864266f_18 (f : Key → Fact) :
    evaluate check_ab20a864266f_18 f = .opposed ↔ Opposed check_ab20a864266f_18 f :=
  opposed_iff _ _
example : probes check_ab20a864266f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十七条（节选）　财政经济委员会进行初步审查时，应当邀请自治区人民代表大会代表参加。
阶段义务
-/
def check_e0f536742ce6_37 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请自治区人民代表大会代表参加"
theorem rule_e0f536742ce6_37 (f : Key → Fact) :
    evaluate check_e0f536742ce6_37 f = .opposed ↔ Opposed check_e0f536742ce6_37 f :=
  opposed_iff _ _
example : probes check_e0f536742ce6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十九条（节选）　动物卫生监督机构接到检疫申报后，应当及时指派官方兽医实施检疫。
阶段义务
-/
def check_9996afb87eda_19 : Clause := .duty "动物卫生监督机构接到检疫申报后" "" "及时指派官方兽医实施检疫"
theorem rule_9996afb87eda_19 (f : Key → Fact) :
    evaluate check_9996afb87eda_19 f = .opposed ↔ Opposed check_9996afb87eda_19 f :=
  opposed_iff _ _
example : probes check_9996afb87eda_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十四条（节选）　受质询机关在接到质询通知后，必须到会答复。
阶段义务
-/
def check_89497bbd3ef3_14 : Clause := .duty "受质询机关在接到质询通知后" "" "到会答复"
theorem rule_89497bbd3ef3_14 (f : Key → Fact) :
    evaluate check_89497bbd3ef3_14 f = .opposed ↔ Opposed check_89497bbd3ef3_14 f :=
  opposed_iff _ _
example : probes check_89497bbd3ef3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十七条（节选）　自治区人民政府及其所属工作部门、人民法院、人民检察院召开重要工作会议时，应当通知本级人民代表大会常务委员会。
阶段义务
-/
def check_89497bbd3ef3_17 : Clause := .duty "自治区人民政府及其所属工作部门、人民法院、人民检察院召开重要工作会议时" "" "通知本级人民代表大会常务委员会"
theorem rule_89497bbd3ef3_17 (f : Key → Fact) :
    evaluate check_89497bbd3ef3_17 f = .opposed ↔ Opposed check_89497bbd3ef3_17 f :=
  opposed_iff _ _
example : probes check_89497bbd3ef3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门在政府采购过程中，应当优先采购综合利用产品和可重复使用产品。
阶段义务
-/
def check_8ec04bb8721f_44 : Clause := .duty "县级以上人民政府及其有关部门在政府采购过程中" "" "优先采购综合利用产品和可重复使用产品"
theorem rule_8ec04bb8721f_44 (f : Key → Fact) :
    evaluate check_8ec04bb8721f_44 f = .opposed ↔ Opposed check_8ec04bb8721f_44 f :=
  opposed_iff _ _
example : probes check_8ec04bb8721f_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第二十九条（节选）　人民防空警报设备、设施在安装过程中，有关单位和个人应当提供方便条件。
阶段义务
-/
def check_06ea8b6e57bf_29 : Clause := .duty "人民防空警报设备、设施在安装过程中" "有关单位和个人" "提供方便条件"
theorem rule_06ea8b6e57bf_29 (f : Key → Fact) :
    evaluate check_06ea8b6e57bf_29 f = .opposed ↔ Opposed check_06ea8b6e57bf_29 f :=
  opposed_iff _ _
example : probes check_06ea8b6e57bf_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五条（节选）　有较多统战人士、归国藏胞的地方选举人民代表大会的代表时，应当有适当名额的统战人士、归国藏胞代表。
阶段义务
-/
def check_758e72528b0c_5 : Clause := .duty "有较多统战人士、归国藏胞的地方选举人民代表大会的代表时" "" "有适当名额的统战人士、归国藏胞代表"
theorem rule_758e72528b0c_5 (f : Key → Fact) :
    evaluate check_758e72528b0c_5 f = .opposed ↔ Opposed check_758e72528b0c_5 f :=
  opposed_iff _ _
example : probes check_758e72528b0c_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十八条（节选）　永久基本农田经依法划定后，任何单位和个人不得擅自占用或者改变用途。
阶段禁止
-/
def check_b0e19c782bc7_18 : Clause := .ban "永久基本农田经依法划定后" "任何单位和个人" "擅自占用或者改变用途"
theorem rule_b0e19c782bc7_18 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_18 f = .opposed ↔ Opposed check_b0e19c782bc7_18 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十四条（节选）　征收土地预公告发布后，实施征收的人民政府应当组织开展拟征收土地现状调查和社会稳定风险评估工作。
阶段义务
-/
def check_b0e19c782bc7_34 : Clause := .duty "征收土地预公告发布后" "实施征收的人民政府" "组织开展拟征收土地现状调查和社会稳定风险评估工作"
theorem rule_b0e19c782bc7_34 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_34 f = .opposed ↔ Opposed check_b0e19c782bc7_34 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十七条（节选）　县级以上人民政府自然资源、农业农村主管部门在履行土地监督检查职责时，公安、审计、税务、金融等有关部门应当依法给予支持和配合。
阶段义务
-/
def check_b0e19c782bc7_47 : Clause := .duty "县级以上人民政府自然资源、农业农村主管部门在履行土地监督检查职责时" "公安、审计、税务、金融等有关部门" "依法给予支持和配合"
theorem rule_b0e19c782bc7_47 (f : Key → Fact) :
    evaluate check_b0e19c782bc7_47 f = .opposed ↔ Opposed check_b0e19c782bc7_47 f :=
  opposed_iff _ _
example : probes check_b0e19c782bc7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位在评选表彰各类先进时，应当重视符合条件的优秀女性。
阶段义务
-/
def check_c06d4353a3e2_13 : Clause := .duty "国家机关、社会团体、企业事业单位在评选表彰各类先进时" "" "重视符合条件的优秀女性"
theorem rule_c06d4353a3e2_13 (f : Key → Fact) :
    evaluate check_c06d4353a3e2_13 f = .opposed ↔ Opposed check_c06d4353a3e2_13 f :=
  opposed_iff _ _
example : probes check_c06d4353a3e2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十四条（节选）　各级人民政府在城市基础设施建设和提供公共服务时，应当保障妇女的特殊需要。
阶段义务
-/
def check_c06d4353a3e2_34 : Clause := .duty "各级人民政府在城市基础设施建设和提供公共服务时" "" "保障妇女的特殊需要"
theorem rule_c06d4353a3e2_34 (f : Key → Fact) :
    evaluate check_c06d4353a3e2_34 f = .opposed ↔ Opposed check_c06d4353a3e2_34 f :=
  opposed_iff _ _
example : probes check_c06d4353a3e2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第五十条（节选）　未经许可，任何单位和个人不得经营劳务派遣业务。
批准或同意等前提
-/
def check_c2c340bb3ca0_50 : Clause := .ban "未经许可" "任何单位和个人" "经营劳务派遣业务"
theorem rule_c2c340bb3ca0_50 (f : Key → Fact) :
    evaluate check_c2c340bb3ca0_50 f = .opposed ↔ Opposed check_c2c340bb3ca0_50 f :=
  opposed_iff _ _
example : probes check_c2c340bb3ca0_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十一条（节选）　制定、修改直接涉及职工切身利益的地方性法规、规章时，应当听取工会组织意见。
阶段义务
-/
def check_6b3e1c481ee2_21 : Clause := .duty "制定、修改直接涉及职工切身利益的地方性法规、规章时" "" "听取工会组织意见"
theorem rule_6b3e1c481ee2_21 (f : Key → Fact) :
    evaluate check_6b3e1c481ee2_21 f = .opposed ↔ Opposed check_6b3e1c481ee2_21 f :=
  opposed_iff _ _
example : probes check_6b3e1c481ee2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十九条（节选）　企业、事业单位、社会组织发生职工因工伤亡事故和其他严重危害职工健康的事件时，应当立即报告人力资源社会保障等有关部门和同级工会组织。
阶段义务
-/
def check_6b3e1c481ee2_29 : Clause := .duty "企业、事业单位、社会组织发生职工因工伤亡事故和其他严重危害职工健康的事件时" "" "立即报告人力资源社会保障等有关部门和同级工会组织"
theorem rule_6b3e1c481ee2_29 (f : Key → Fact) :
    evaluate check_6b3e1c481ee2_29 f = .opposed ↔ Opposed check_6b3e1c481ee2_29 f :=
  opposed_iff _ _
example : probes check_6b3e1c481ee2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第三十五条（节选）　用人单位依照劳动合同法裁减人员时，应当优先留用残疾职工或者其家庭成员。
阶段义务
-/
def check_1dfd55235607_35 : Clause := .duty "用人单位依照劳动合同法裁减人员时" "" "优先留用残疾职工或者其家庭成员"
theorem rule_1dfd55235607_35 (f : Key → Fact) :
    evaluate check_1dfd55235607_35 f = .opposed ↔ Opposed check_1dfd55235607_35 f :=
  opposed_iff _ _
example : probes check_1dfd55235607_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十五条（节选）　县级以上人民政府及有关行政部门在制定供水、供电、供气、电信、有线电视、交通等涉及消费者切身利益的重大政策时，应当通过召开座谈会、听证会等形式充分听取消费者协会及消费者代表的意见建议。
阶段义务
-/
def check_eb986fca3ed3_55 : Clause := .duty "县级以上人民政府及有关行政部门在制定供水、供电、供气、电信、有线电视、交通等涉及消费者切身利益的重大政策时" "" "通过召开座谈会、听证会等形式充分听取消费者协会及消费者代表的意见建议"
theorem rule_eb986fca3ed3_55 (f : Key → Fact) :
    evaluate check_eb986fca3ed3_55 f = .opposed ↔ Opposed check_eb986fca3ed3_55 f :=
  opposed_iff _ _
example : probes check_eb986fca3ed3_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十九条（节选）　采掘作业通过地质破碎带或其他顶帮破碎地点时，应当加强支护。
阶段义务
-/
def check_6dd67b2d6b66_19 : Clause := .duty "采掘作业通过地质破碎带或其他顶帮破碎地点时" "" "加强支护"
theorem rule_6dd67b2d6b66_19 (f : Key → Fact) :
    evaluate check_6dd67b2d6b66_19 f = .opposed ↔ Opposed check_6dd67b2d6b66_19 f :=
  opposed_iff _ _
example : probes check_6dd67b2d6b66_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十四条（节选）　红十字会安排志愿者参与应急救援等可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险并提供必要的个人防护装备。
阶段义务
-/
def check_6a78d5be8e88_14 : Clause := .duty "红十字会安排志愿者参与应急救援等可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险并提供必要的个人防护装备"
theorem rule_6a78d5be8e88_14 (f : Key → Fact) :
    evaluate check_6a78d5be8e88_14 f = .opposed ↔ Opposed check_6a78d5be8e88_14 f :=
  opposed_iff _ _
example : probes check_6a78d5be8e88_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第八条（节选）　节日期间，各级人民政府和有关单位应当积极开展形式多样的敬老、爱老、助老活动。
阶段义务
-/
def check_d526e8aaf9ea_8 : Clause := .duty "节日期间" "各级人民政府和有关单位" "积极开展形式多样的敬老、爱老、助老活动"
theorem rule_d526e8aaf9ea_8 (f : Key → Fact) :
    evaluate check_d526e8aaf9ea_8 f = .opposed ↔ Opposed check_d526e8aaf9ea_8 f :=
  opposed_iff _ _
example : probes check_d526e8aaf9ea_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第八条（节选）　未经审查同意，不得向社会发布。
批准或同意等前提
-/
def check_35d7427320a8_8 : Clause := .ban "未经审查同意" "" "向社会发布"
theorem rule_35d7427320a8_8 (f : Key → Fact) :
    evaluate check_35d7427320a8_8 f = .opposed ↔ Opposed check_35d7427320a8_8 f :=
  opposed_iff _ _
example : probes check_35d7427320a8_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十条（节选）　县级以上人民政府获取预警信息后，应当及时采取相应的预防、控制和治理措施。
阶段义务
-/
def check_8d22e6f31869_10 : Clause := .duty "县级以上人民政府获取预警信息后" "" "及时采取相应的预防、控制和治理措施"
theorem rule_8d22e6f31869_10 (f : Key → Fact) :
    evaluate check_8d22e6f31869_10 f = .opposed ↔ Opposed check_8d22e6f31869_10 f :=
  opposed_iff _ _
example : probes check_8d22e6f31869_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十八条（节选）　地震灾害发生后，自治区人民政府应当及时组织地震、发展改革、住房和城乡建设、交通运输、财政、金融、保险、民政、国土资源、水利、农牧等有关部门开展地震灾害损失调查评估工作。
阶段义务
-/
def check_c8a4fd7ea7a5_58 : Clause := .duty "地震灾害发生后" "自治区人民政府" "及时组织地震、发展改革、住房和城乡建设、交通运输、财政、金融、保险、民政、国土资源、水利、农牧等有关部门开展地震灾害损失调查评估工作"
theorem rule_c8a4fd7ea7a5_58 (f : Key → Fact) :
    evaluate check_c8a4fd7ea7a5_58 f = .opposed ↔ Opposed check_c8a4fd7ea7a5_58 f :=
  opposed_iff _ _
example : probes check_c8a4fd7ea7a5_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十条（节选）　拉萨市人民政府制定城乡规划时，应当与布达拉宫文化遗产保护规划相协调。
阶段义务
-/
def check_bc75d3aab00d_10 : Clause := .duty "拉萨市人民政府制定城乡规划时" "" "与布达拉宫文化遗产保护规划相协调"
theorem rule_bc75d3aab00d_10 (f : Key → Fact) :
    evaluate check_bc75d3aab00d_10 f = .opposed ↔ Opposed check_bc75d3aab00d_10 f :=
  opposed_iff _ _
example : probes check_bc75d3aab00d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十条（节选）　工程质量检测机构完成检测业务后，应当及时出具检测报告。
阶段义务
-/
def check_06ac4c5cfcec_30 : Clause := .duty "工程质量检测机构完成检测业务后" "" "及时出具检测报告"
theorem rule_06ac4c5cfcec_30 (f : Key → Fact) :
    evaluate check_06ac4c5cfcec_30 f = .opposed ↔ Opposed check_06ac4c5cfcec_30 f :=
  opposed_iff _ _
example : probes check_06ac4c5cfcec_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十二条（节选）　建设单位在编制工程概算时，应当确定建设工程项目安全作业环境以及安全防护、文明施工措施所需费用。
阶段义务
-/
def check_0fc350cb0dbe_12 : Clause := .duty "建设单位在编制工程概算时" "" "确定建设工程项目安全作业环境以及安全防护、文明施工措施所需费用"
theorem rule_0fc350cb0dbe_12 (f : Key → Fact) :
    evaluate check_0fc350cb0dbe_12 f = .opposed ↔ Opposed check_0fc350cb0dbe_12 f :=
  opposed_iff _ _
example : probes check_0fc350cb0dbe_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十八条（节选）　志愿者组织和志愿者在参加抢险救灾、应急救援时，应当接受当地人民政府的统一指挥和管理。
阶段义务
-/
def check_4981980315b6_18 : Clause := .duty "志愿者组织和志愿者在参加抢险救灾、应急救援时" "" "接受当地人民政府的统一指挥和管理"
theorem rule_4981980315b6_18 (f : Key → Fact) :
    evaluate check_4981980315b6_18 f = .opposed ↔ Opposed check_4981980315b6_18 f :=
  opposed_iff _ _
example : probes check_4981980315b6_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十条（节选）　在旱情缓解或者解除后，应当及时发布降低预警级别或者解除预警的信息。
阶段义务
-/
def check_cc96109000b4_20 : Clause := .duty "在旱情缓解或者解除后" "" "及时发布降低预警级别或者解除预警的信息"
theorem rule_cc96109000b4_20 (f : Key → Fact) :
    evaluate check_cc96109000b4_20 f = .opposed ↔ Opposed check_cc96109000b4_20 f :=
  opposed_iff _ _
example : probes check_cc96109000b4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十六条（节选）　接到报告后，本级人民政府应当研究解决。
阶段义务
-/
def check_23ef6a56e9fa_26 : Clause := .duty "接到报告后" "本级人民政府" "研究解决"
theorem rule_23ef6a56e9fa_26 (f : Key → Fact) :
    evaluate check_23ef6a56e9fa_26 f = .opposed ↔ Opposed check_23ef6a56e9fa_26 f :=
  opposed_iff _ _
example : probes check_23ef6a56e9fa_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十七条（节选）　教育督导机构约谈被督导单位主要负责人时，应当作出书面记录并报送被督导单位所在地党委、政府以及上级部门备案。
阶段义务
-/
def check_23ef6a56e9fa_27 : Clause := .duty "教育督导机构约谈被督导单位主要负责人时" "" "作出书面记录并报送被督导单位所在地党委、政府以及上级部门备案"
theorem rule_23ef6a56e9fa_27 (f : Key → Fact) :
    evaluate check_23ef6a56e9fa_27 f = .opposed ↔ Opposed check_23ef6a56e9fa_27 f :=
  opposed_iff _ _
example : probes check_23ef6a56e9fa_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十条（节选）　互联网接入服务提供者在为互联网上网服务营业场所办理接入服务时，应当查验经营单位的网络文化经营许可证和营业执照。
阶段义务
-/
def check_b62d991f8e76_30 : Clause := .duty "互联网接入服务提供者在为互联网上网服务营业场所办理接入服务时" "" "查验经营单位的网络文化经营许可证和营业执照"
theorem rule_b62d991f8e76_30 (f : Key → Fact) :
    evaluate check_b62d991f8e76_30 f = .opposed ↔ Opposed check_b62d991f8e76_30 f :=
  opposed_iff _ _
example : probes check_b62d991f8e76_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十一条（节选）　未经文化市场行政主管部门批准，电影发行、放映单位不得出售、出租或者公开放映供教学、研究用的内部资料影片。
批准或同意等前提
-/
def check_b62d991f8e76_41 : Clause := .ban "未经文化市场行政主管部门批准" "电影发行、放映单位" "出售、出租或者公开放映供教学、研究用的内部资料影片"
theorem rule_b62d991f8e76_41 (f : Key → Fact) :
    evaluate check_b62d991f8e76_41 f = .opposed ↔ Opposed check_b62d991f8e76_41 f :=
  opposed_iff _ _
example : probes check_b62d991f8e76_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十八条（节选）　未经价格主管部门批准，旅游经营者不得擅自制定或者调整旅游景区(点)门票和旅游景区(点)内旅游项目的价格。
批准或同意等前提
-/
def check_88912db05c36_68 : Clause := .ban "未经价格主管部门批准" "旅游经营者" "擅自制定或者调整旅游景区(点)门票和旅游景区(点)内旅游项目的价格"
theorem rule_88912db05c36_68 (f : Key → Fact) :
    evaluate check_88912db05c36_68 f = .opposed ↔ Opposed check_88912db05c36_68 f :=
  opposed_iff _ _
example : probes check_88912db05c36_68 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十三条（节选）　紧急情况消除或者重大社会活动结束后，应当及时关闭无线电台（站）。
阶段义务
-/
def check_0bb85db506d1_23 : Clause := .duty "紧急情况消除或者重大社会活动结束后" "" "及时关闭无线电台（站）"
theorem rule_0bb85db506d1_23 (f : Key → Fact) :
    evaluate check_0bb85db506d1_23 f = .opposed ↔ Opposed check_0bb85db506d1_23 f :=
  opposed_iff _ _
example : probes check_0bb85db506d1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十一条（节选）　村民委员会主任、副主任和委员正式候选人确定后，应当在选举日的5日前分别按照藏文字根顺序张榜公布。
阶段义务
-/
def check_86caae73d734_21 : Clause := .duty "村民委员会主任、副主任和委员正式候选人确定后" "" "在选举日的5日前分别按照藏文字根顺序张榜公布"
theorem rule_86caae73d734_21 (f : Key → Fact) :
    evaluate check_86caae73d734_21 f = .opposed ↔ Opposed check_86caae73d734_21 f :=
  opposed_iff _ _
example : probes check_86caae73d734_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十四条（节选）　村民委员会成员要求辞去职务时，应当召开村民会议或者村民代表会议讨论决定。
阶段义务
-/
def check_86caae73d734_34 : Clause := .duty "村民委员会成员要求辞去职务时" "" "召开村民会议或者村民代表会议讨论决定"
theorem rule_86caae73d734_34 (f : Key → Fact) :
    evaluate check_86caae73d734_34 f = .opposed ↔ Opposed check_86caae73d734_34 f :=
  opposed_iff _ _
example : probes check_86caae73d734_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十二条（节选）　工程竣工后，人民政府水行政主管部门应当参加验收。
阶段义务
-/
def check_f40b13485c62_22 : Clause := .duty "工程竣工后" "人民政府水行政主管部门" "参加验收"
theorem rule_f40b13485c62_22 (f : Key → Fact) :
    evaluate check_f40b13485c62_22 f = .opposed ↔ Opposed check_f40b13485c62_22 f :=
  opposed_iff _ _
example : probes check_f40b13485c62_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十五条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_b60c080c7ac0_25 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_b60c080c7ac0_25 (f : Key → Fact) :
    evaluate check_b60c080c7ac0_25 f = .opposed ↔ Opposed check_b60c080c7ac0_25 f :=
  opposed_iff _ _
example : probes check_b60c080c7ac0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十六条（节选）　消防救援机构、公安派出所在接到举报后，应当及时受理并依法处理。
阶段义务
-/
def check_a62c00e7ea04_66 : Clause := .duty "消防救援机构、公安派出所在接到举报后" "" "及时受理并依法处理"
theorem rule_a62c00e7ea04_66 (f : Key → Fact) :
    evaluate check_a62c00e7ea04_66 f = .opposed ↔ Opposed check_a62c00e7ea04_66 f :=
  opposed_iff _ _
example : probes check_a62c00e7ea04_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第十三条（节选）　价格主管部门的价格认定机构办理涉案财物价格认定事项时，应当指定二名以上价格认定人员承办。
阶段义务
-/
def check_d7f4c34d8333_13 : Clause := .duty "价格主管部门的价格认定机构办理涉案财物价格认定事项时" "" "指定二名以上价格认定人员承办"
theorem rule_d7f4c34d8333_13 (f : Key → Fact) :
    evaluate check_d7f4c34d8333_13 f = .opposed ↔ Opposed check_d7f4c34d8333_13 f :=
  opposed_iff _ _
example : probes check_d7f4c34d8333_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第十六条（节选）　价格主管部门的价格认定机构在开展涉案财物价格认定过程中，应当对涉案财物进行查验、调查、测算、论证。
阶段义务
-/
def check_d7f4c34d8333_16 : Clause := .duty "价格主管部门的价格认定机构在开展涉案财物价格认定过程中" "" "对涉案财物进行查验、调查、测算、论证"
theorem rule_d7f4c34d8333_16 (f : Key → Fact) :
    evaluate check_d7f4c34d8333_16 f = .opposed ↔ Opposed check_d7f4c34d8333_16 f :=
  opposed_iff _ _
example : probes check_d7f4c34d8333_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十二条（节选）　自治区人民政府林业草原主管部门在批准重要湿地修复方案前，应当征求自然资源、生态环境、住房城乡建设、水行政、农业农村等有关部门的意见。
阶段义务
-/
def check_78fb7a790ec8_32 : Clause := .duty "自治区人民政府林业草原主管部门在批准重要湿地修复方案前" "" "征求自然资源、生态环境、住房城乡建设、水行政、农业农村等有关部门的意见"
theorem rule_78fb7a790ec8_32 (f : Key → Fact) :
    evaluate check_78fb7a790ec8_32 f = .opposed ↔ Opposed check_78fb7a790ec8_32 f :=
  opposed_iff _ _
example : probes check_78fb7a790ec8_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十条（节选）　登山活动结束后，登山活动发起单位应当向自治区人民政府体育主管部门提交书面报告、登顶或者登高图片。
阶段义务
-/
def check_f134837770a5_20 : Clause := .duty "登山活动结束后" "登山活动发起单位" "向自治区人民政府体育主管部门提交书面报告、登顶或者登高图片"
theorem rule_f134837770a5_20 (f : Key → Fact) :
    evaluate check_f134837770a5_20 f = .opposed ↔ Opposed check_f134837770a5_20 f :=
  opposed_iff _ _
example : probes check_f134837770a5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十二条（节选）　登记管理机关办理勘查登记手续后，应当定期将有关资料报上一级地质矿产主管部门备案。
阶段义务
-/
def check_94352a7cabee_12 : Clause := .duty "登记管理机关办理勘查登记手续后" "" "定期将有关资料报上一级地质矿产主管部门备案"
theorem rule_94352a7cabee_12 (f : Key → Fact) :
    evaluate check_94352a7cabee_12 f = .opposed ↔ Opposed check_94352a7cabee_12 f :=
  opposed_iff _ _
example : probes check_94352a7cabee_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十二条（节选）　采矿权人在采矿过程中，应当向矿区所在地县级人民政府地质矿产主管部门报送矿产资源开发利用情况统计报表及其他有关资料。
阶段义务
-/
def check_94352a7cabee_52 : Clause := .duty "采矿权人在采矿过程中" "" "向矿区所在地县级人民政府地质矿产主管部门报送矿产资源开发利用情况统计报表及其他有关资料"
theorem rule_94352a7cabee_52 (f : Key → Fact) :
    evaluate check_94352a7cabee_52 f = .opposed ↔ Opposed check_94352a7cabee_52 f :=
  opposed_iff _ _
example : probes check_94352a7cabee_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十八条（节选）　企业在进入破产或者被兼并程序期间，职工代表应当继续履行其职责。
阶段义务
-/
def check_573444d651a1_18 : Clause := .duty "企业在进入破产或者被兼并程序期间" "职工代表" "继续履行其职责"
theorem rule_573444d651a1_18 (f : Key → Fact) :
    evaluate check_573444d651a1_18 f = .opposed ↔ Opposed check_573444d651a1_18 f :=
  opposed_iff _ _
example : probes check_573444d651a1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十四条（节选）　各级人民政府在制定突发事件应急预案时，应当统筹考虑应急通信保障。
阶段义务
-/
def check_6c815ebee569_24 : Clause := .duty "各级人民政府在制定突发事件应急预案时" "" "统筹考虑应急通信保障"
theorem rule_6c815ebee569_24 (f : Key → Fact) :
    evaluate check_6c815ebee569_24 f = .opposed ↔ Opposed check_6c815ebee569_24 f :=
  opposed_iff _ _
example : probes check_6c815ebee569_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十九条（节选）　地名和门牌号码发生变更时，各级地名管理部门应当及时通知当地邮政企业。
阶段义务
-/
def check_0d2d1d5d9e34_19 : Clause := .duty "地名和门牌号码发生变更时" "各级地名管理部门" "及时通知当地邮政企业"
theorem rule_0d2d1d5d9e34_19 (f : Key → Fact) :
    evaluate check_0d2d1d5d9e34_19 f = .opposed ↔ Opposed check_0d2d1d5d9e34_19 f :=
  opposed_iff _ _
example : probes check_0d2d1d5d9e34_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十七条（节选）　雷电防护装置检测机构对雷电防护装置检测后，应当出具检测报告。
阶段义务
-/
def check_67c3ed3cee5e_17 : Clause := .duty "雷电防护装置检测机构对雷电防护装置检测后" "" "出具检测报告"
theorem rule_67c3ed3cee5e_17 (f : Key → Fact) :
    evaluate check_67c3ed3cee5e_17 f = .opposed ↔ Opposed check_67c3ed3cee5e_17 f :=
  opposed_iff _ _
example : probes check_67c3ed3cee5e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会审查和批准本级人民政府上一年度决算草案时，应当听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_fff913ea8e78_40 : Clause := .duty "县级以上人民代表大会常务委员会审查和批准本级人民政府上一年度决算草案时" "" "听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支的审计工作报告"
theorem rule_fff913ea8e78_40 (f : Key → Fact) :
    evaluate check_fff913ea8e78_40 f = .opposed ↔ Opposed check_fff913ea8e78_40 f :=
  opposed_iff _ _
example : probes check_fff913ea8e78_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
