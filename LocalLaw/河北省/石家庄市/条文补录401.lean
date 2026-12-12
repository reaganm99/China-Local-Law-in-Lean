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

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十五条（节选）　市场主体委托实施中介服务的，政府及其有关部门不得指定或者变相指定中介服务机构。
条件禁止
-/
def check_cc0a9c3d7703_35 : Clause := .ban "市场主体委托实施中介服务的" "政府及其有关部门" "指定或者变相指定中介服务机构"
theorem rule_cc0a9c3d7703_35 (f : Key → Fact) :
    evaluate check_cc0a9c3d7703_35 f = .opposed ↔ Opposed check_cc0a9c3d7703_35 f :=
  opposed_iff _ _
example : probes check_cc0a9c3d7703_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十八条（节选）　未进行审查或者违反公平竞争审查要求的，不得提交集体讨论或者审议。
条件禁止
-/
def check_cc0a9c3d7703_48 : Clause := .ban "未进行审查或者违反公平竞争审查要求的" "" "提交集体讨论或者审议"
theorem rule_cc0a9c3d7703_48 (f : Key → Fact) :
    evaluate check_cc0a9c3d7703_48 f = .opposed ↔ Opposed check_cc0a9c3d7703_48 f :=
  opposed_iff _ _
example : probes check_cc0a9c3d7703_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第十三条（节选）　实施供热设施分户控制改造的，应当于改造七日前将改造方案报县（市、区）供热主管部门备案。
条件义务
-/
def check_9320edbd03ef_13 : Clause := .duty "实施供热设施分户控制改造的" "" "于改造七日前将改造方案报县（市、区）供热主管部门备案"
theorem rule_9320edbd03ef_13 (f : Key → Fact) :
    evaluate check_9320edbd03ef_13 f = .opposed ↔ Opposed check_9320edbd03ef_13 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第二十二条（节选）　建设项目投入使用后需要供热的，供热单位应当按时供热并在供热前向供热主管部门报告。
条件义务
-/
def check_9320edbd03ef_22 : Clause := .duty "建设项目投入使用后需要供热的" "供热单位" "按时供热并在供热前向供热主管部门报告"
theorem rule_9320edbd03ef_22 (f : Key → Fact) :
    evaluate check_9320edbd03ef_22 f = .opposed ↔ Opposed check_9320edbd03ef_22 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十九条（节选）　热用户逾期不支付热费的，应当按照合同约定支付违约金。
条件义务
-/
def check_9320edbd03ef_39 : Clause := .duty "热用户逾期不支付热费的" "" "按照合同约定支付违约金"
theorem rule_9320edbd03ef_39 (f : Key → Fact) :
    evaluate check_9320edbd03ef_39 f = .opposed ↔ Opposed check_9320edbd03ef_39 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十二条（节选）　已经投入使用的供热设备设施需要移交有关供热单位运营维护的，县（市、区）人民政府供热主管部门应当组织有关供热单位按照国家技术标准和规范进行验收。
条件义务
-/
def check_9320edbd03ef_42 : Clause := .duty "已经投入使用的供热设备设施需要移交有关供热单位运营维护的" "县（市、区）人民政府供热主管部门" "组织有关供热单位按照国家技术标准和规范进行验收"
theorem rule_9320edbd03ef_42 (f : Key → Fact) :
    evaluate check_9320edbd03ef_42 f = .opposed ↔ Opposed check_9320edbd03ef_42 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第五十一条（节选）　供热单位应当制定供热事故抢修抢险应急预案，并公布抢修抢险电话。
并列义务
-/
def check_9320edbd03ef_51 : Clause := .both "供热单位" "制定供热事故抢修抢险应急预案" "公布抢修抢险电话"
theorem rule_9320edbd03ef_51 (f : Key → Fact) :
    evaluate check_9320edbd03ef_51 f = .opposed ↔ Opposed check_9320edbd03ef_51 f :=
  opposed_iff _ _
example : probes check_9320edbd03ef_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十八条（节选）　确需在建筑退红线区设置停车设施的，应当符合相关法律、法规规定和设置规范。
条件义务
-/
def check_b966712276a8_18 : Clause := .duty "确需在建筑退红线区设置停车设施的" "" "符合相关法律、法规规定和设置规范"
theorem rule_b966712276a8_18 (f : Key → Fact) :
    evaluate check_b966712276a8_18 f = .opposed ↔ Opposed check_b966712276a8_18 f :=
  opposed_iff _ _
example : probes check_b966712276a8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十四条（节选）　未按规定配套设置的，其管理单位应当及时补充设置。
条件义务
-/
def check_b966712276a8_24 : Clause := .duty "未按规定配套设置的" "其管理单位" "及时补充设置"
theorem rule_b966712276a8_24 (f : Key → Fact) :
    evaluate check_b966712276a8_24 f = .opposed ↔ Opposed check_b966712276a8_24 f :=
  opposed_iff _ _
example : probes check_b966712276a8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当将全民健身工作所需经费、体育基本建设资金列入本级财政预算和基本建设投资计划，并随着国民经济的发展逐步增加投入。
并列义务
-/
def check_538ab0144956_35 : Clause := .both "市、县（市、区）人民政府" "将全民健身工作所需经费、体育基本建设资金列入本级财政预算和基本建设投资计划" "随着国民经济的发展逐步增加投入"
theorem rule_538ab0144956_35 (f : Key → Fact) :
    evaluate check_538ab0144956_35 f = .opposed ↔ Opposed check_538ab0144956_35 f :=
  opposed_iff _ _
example : probes check_538ab0144956_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十七条（节选）　开发利用公园地下空间的，应当符合国家和省、市有关标准和规范。
条件义务
-/
def check_89b2e074d9b3_17 : Clause := .duty "开发利用公园地下空间的" "" "符合国家和省、市有关标准和规范"
theorem rule_89b2e074d9b3_17 (f : Key → Fact) :
    evaluate check_89b2e074d9b3_17 f = .opposed ↔ Opposed check_89b2e074d9b3_17 f :=
  opposed_iff _ _
example : probes check_89b2e074d9b3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第十六条（节选）　外地养犬人携犬进入本市的，应当持有合法有效的动物检疫合格证明。
条件义务
-/
def check_f99258281e6d_16 : Clause := .duty "外地养犬人携犬进入本市的" "" "持有合法有效的动物检疫合格证明"
theorem rule_f99258281e6d_16 (f : Key → Fact) :
    evaluate check_f99258281e6d_16 f = .opposed ↔ Opposed check_f99258281e6d_16 f :=
  opposed_iff _ _
example : probes check_f99258281e6d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二十七条（节选）　从外地携犬只到本市一般管理区饲养的，应当到当地公安机关办理养犬备案手续。
条件义务
-/
def check_f99258281e6d_27 : Clause := .duty "从外地携犬只到本市一般管理区饲养的" "" "到当地公安机关办理养犬备案手续"
theorem rule_f99258281e6d_27 (f : Key → Fact) :
    evaluate check_f99258281e6d_27 f = .opposed ↔ Opposed check_f99258281e6d_27 f :=
  opposed_iff _ _
example : probes check_f99258281e6d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十二条（节选）　提出立法调研项目的，应当在申请立项报告中对立法必要性、规范的主要内容和需要解决的主要问题、法律法规政策依据和立法调研安排等作出说明。
条件义务
-/
def check_9c707c404940_12 : Clause := .duty "提出立法调研项目的" "" "在申请立项报告中对立法必要性、规范的主要内容和需要解决的主要问题、法律法规政策依据和立法调研安排等作出说明"
theorem rule_9c707c404940_12 (f : Key → Fact) :
    evaluate check_9c707c404940_12 f = .opposed ↔ Opposed check_9c707c404940_12 f :=
  opposed_iff _ _
example : probes check_9c707c404940_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十四条（节选）　年度立法计划确需增减立法项目或者调整法规案提请审议时间的，应当报经主任会议讨论决定。
条件义务
-/
def check_9c707c404940_14 : Clause := .duty "年度立法计划确需增减立法项目或者调整法规案提请审议时间的" "" "报经主任会议讨论决定"
theorem rule_9c707c404940_14 (f : Key → Fact) :
    evaluate check_9c707c404940_14 f = .opposed ↔ Opposed check_9c707c404940_14 f :=
  opposed_iff _ _
example : probes check_9c707c404940_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十八条（节选）　不列入会议议程的，应当向提案人作出说明。
条件义务
-/
def check_9c707c404940_28 : Clause := .duty "不列入会议议程的" "" "向提案人作出说明"
theorem rule_9c707c404940_28 (f : Key → Fact) :
    evaluate check_9c707c404940_28 f = .opposed ↔ Opposed check_9c707c404940_28 f :=
  opposed_iff _ _
example : probes check_9c707c404940_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十七条（节选）　人大法制委员会和有关专门委员会应当认真研究并吸纳立法协商中所提出的意见和建议，并以适当方式予以反馈。
并列义务
-/
def check_9c707c404940_47 : Clause := .both "人大法制委员会和有关专门委员会" "认真研究并吸纳立法协商中所提出的意见和建议" "以适当方式予以反馈"
theorem rule_9c707c404940_47 (f : Key → Fact) :
    evaluate check_9c707c404940_47 f = .opposed ↔ Opposed check_9c707c404940_47 f :=
  opposed_iff _ _
example : probes check_9c707c404940_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三十七条（节选）　通过公开出让方式取得国有土地使用权的，不得变更规划条件强制性内容规定的用地性质、容积率、配套设施。
条件禁止
-/
def check_c9f8eb2faa87_37 : Clause := .ban "通过公开出让方式取得国有土地使用权的" "" "变更规划条件强制性内容规定的用地性质、容积率、配套设施"
theorem rule_c9f8eb2faa87_37 (f : Key → Fact) :
    evaluate check_c9f8eb2faa87_37 f = .opposed ↔ Opposed check_c9f8eb2faa87_37 f :=
  opposed_iff _ _
example : probes check_c9f8eb2faa87_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十二条（节选）　建设项目未取得建设工程规划许可证、临时建设工程许可证或乡村建设规划许可证的，供水、供电单位不得为其提供水电服务。
条件禁止
-/
def check_c9f8eb2faa87_52 : Clause := .ban "建设项目未取得建设工程规划许可证、临时建设工程许可证或乡村建设规划许可证的" "供水、供电单位" "为其提供水电服务"
theorem rule_c9f8eb2faa87_52 (f : Key → Fact) :
    evaluate check_c9f8eb2faa87_52 f = .opposed ↔ Opposed check_c9f8eb2faa87_52 f :=
  opposed_iff _ _
example : probes check_c9f8eb2faa87_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十八条（节选）　施工可能危害供水设施安全的，建设单位应当按照要求采取安全防护措施。
条件义务
-/
def check_6b8c23510926_18 : Clause := .duty "施工可能危害供水设施安全的" "建设单位" "按照要求采取安全防护措施"
theorem rule_6b8c23510926_18 (f : Key → Fact) :
    evaluate check_6b8c23510926_18 f = .opposed ↔ Opposed check_6b8c23510926_18 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第二十四条（节选）　城市供水主管部门应当对供水单位的供水水质、安全供应、供水管网压力和服务情况进行监督，并对其运营状况进行评价。
并列义务
-/
def check_6b8c23510926_24 : Clause := .both "城市供水主管部门" "对供水单位的供水水质、安全供应、供水管网压力和服务情况进行监督" "对其运营状况进行评价"
theorem rule_6b8c23510926_24 (f : Key → Fact) :
    evaluate check_6b8c23510926_24 f = .opposed ↔ Opposed check_6b8c23510926_24 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第二十六条（节选）　城市供水主管部门应当会同工商行政管理部门制定供水用水合同示范文本，并向社会公布。
并列义务
-/
def check_6b8c23510926_26 : Clause := .both "城市供水主管部门" "会同工商行政管理部门制定供水用水合同示范文本" "向社会公布"
theorem rule_6b8c23510926_26 (f : Key → Fact) :
    evaluate check_6b8c23510926_26 f = .opposed ↔ Opposed check_6b8c23510926_26 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十六条（节选）　新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_6b8c23510926_36 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市供水管网水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_6b8c23510926_36 (f : Key → Fact) :
    evaluate check_6b8c23510926_36 f = .opposed ↔ Opposed check_6b8c23510926_36 f :=
  opposed_iff _ _
example : probes check_6b8c23510926_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第三十二条（节选）　设置广告占用城市绿地的，应当征得市、县（市）园林部门同意。
条件义务
-/
def check_0e413a032353_32 : Clause := .duty "设置广告占用城市绿地的" "" "征得市、县（市）园林部门同意"
theorem rule_0e413a032353_32 (f : Key → Fact) :
    evaluate check_0e413a032353_32 f = .opposed ↔ Opposed check_0e413a032353_32 f :=
  opposed_iff _ _
example : probes check_0e413a032353_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五十条（节选）　影响安全的，应当设立围栏等安全设施。
条件义务
-/
def check_0e413a032353_50 : Clause := .duty "影响安全的" "" "设立围栏等安全设施"
theorem rule_0e413a032353_50 (f : Key → Fact) :
    evaluate check_0e413a032353_50 f = .opposed ↔ Opposed check_0e413a032353_50 f :=
  opposed_iff _ _
example : probes check_0e413a032353_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十五条（节选）　利用市政工程设施设置大型户外广告、张挂张贴宣传品等的，应当按照有关规定办理审批手续。
条件义务
-/
def check_58a254635a00_15 : Clause := .duty "利用市政工程设施设置大型户外广告、张挂张贴宣传品等的" "" "按照有关规定办理审批手续"
theorem rule_58a254635a00_15 (f : Key → Fact) :
    evaluate check_58a254635a00_15 f = .opposed ↔ Opposed check_58a254635a00_15 f :=
  opposed_iff _ _
example : probes check_58a254635a00_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十七条（节选）　因特殊情况确需挖掘的，应当按照有关规定办理。
条件义务
-/
def check_58a254635a00_17 : Clause := .duty "因特殊情况确需挖掘的" "" "按照有关规定办理"
theorem rule_58a254635a00_17 (f : Key → Fact) :
    evaluate check_58a254635a00_17 f = .opposed ↔ Opposed check_58a254635a00_17 f :=
  opposed_iff _ _
example : probes check_58a254635a00_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十九条（节选）　从事工业、建筑、餐饮、医疗、科研、洗浴、宾馆酒店、洗车、汽车修理、加油等活动的企业事业单位、个体经营者（以下称排水户）向城市公共排水设施直接或间接排放污水的，应当向排水管理部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_8af34adee6d2_19 : Clause := .duty "从事工业、建筑、餐饮、医疗、科研、洗浴、宾馆酒店、洗车、汽车修理、加油等活动的企业事业单位、个体经营者（以下称排水户）向城市公共排水设施直接或间接排放污水的" "" "向排水管理部门申请领取污水排入排水管网许可证"
theorem rule_8af34adee6d2_19 (f : Key → Fact) :
    evaluate check_8af34adee6d2_19 f = .opposed ↔ Opposed check_8af34adee6d2_19 f :=
  opposed_iff _ _
example : probes check_8af34adee6d2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第二十四条（节选）　因各类施工作业或其他活动需要向城市公共排水设施临时排放污水的，建设单位应当到排水管理部门申领临时污水排入排水管网许可证。
条件义务
-/
def check_8af34adee6d2_24 : Clause := .duty "因各类施工作业或其他活动需要向城市公共排水设施临时排放污水的" "建设单位" "到排水管理部门申领临时污水排入排水管网许可证"
theorem rule_8af34adee6d2_24 (f : Key → Fact) :
    evaluate check_8af34adee6d2_24 f = .opposed ↔ Opposed check_8af34adee6d2_24 f :=
  opposed_iff _ _
example : probes check_8af34adee6d2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十四条（节选）　实施市政基础设施更新改造的，应当完善道路网络、环境卫生、供水、排水、供热、供电、供气等公共基础设施。
条件义务
-/
def check_f15c3b689913_24 : Clause := .duty "实施市政基础设施更新改造的" "" "完善道路网络、环境卫生、供水、排水、供热、供电、供气等公共基础设施"
theorem rule_f15c3b689913_24 (f : Key → Fact) :
    evaluate check_f15c3b689913_24 f = .opposed ↔ Opposed check_f15c3b689913_24 f :=
  opposed_iff _ _
example : probes check_f15c3b689913_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十三条（节选）　排污单位向大气排放粉尘的，应当达到国家和地方排放标准。
条件义务
-/
def check_685506ab50f3_53 : Clause := .duty "排污单位向大气排放粉尘的" "" "达到国家和地方排放标准"
theorem rule_685506ab50f3_53 (f : Key → Fact) :
    evaluate check_685506ab50f3_53 f = .opposed ↔ Opposed check_685506ab50f3_53 f :=
  opposed_iff _ _
example : probes check_685506ab50f3_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十四条（节选）　建设施工需要露天加热沥青的，应当使用带有废气处理装置的密闭加热设备。
条件义务
-/
def check_685506ab50f3_54 : Clause := .duty "建设施工需要露天加热沥青的" "" "使用带有废气处理装置的密闭加热设备"
theorem rule_685506ab50f3_54 (f : Key → Fact) :
    evaluate check_685506ab50f3_54 f = .opposed ↔ Opposed check_685506ab50f3_54 f :=
  opposed_iff _ _
example : probes check_685506ab50f3_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二十一条（节选）　因公共利益确需征收的，应当按照规划重新建设。
条件义务
-/
def check_cf6832bcf45d_21 : Clause := .duty "因公共利益确需征收的" "" "按照规划重新建设"
theorem rule_cf6832bcf45d_21 (f : Key → Fact) :
    evaluate check_cf6832bcf45d_21 f = .opposed ↔ Opposed check_cf6832bcf45d_21 f :=
  opposed_iff _ _
example : probes check_cf6832bcf45d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第七条（节选）　县级以上人民政府应当将少数民族的殡葬设施建设纳入城乡建设规划，并为少数民族改革丧葬习俗提供支持和便利。
并列义务
-/
def check_dca72305f2b7_7 : Clause := .both "县级以上人民政府" "将少数民族的殡葬设施建设纳入城乡建设规划" "为少数民族改革丧葬习俗提供支持和便利"
theorem rule_dca72305f2b7_7 (f : Key → Fact) :
    evaluate check_dca72305f2b7_7 f = .opposed ↔ Opposed check_dca72305f2b7_7 f :=
  opposed_iff _ _
example : probes check_dca72305f2b7_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十二条（节选）　因特殊情况确需运出的，必须经遗体所在地县级以上民政部门批准并出具《尸体准运证》。
条件义务
-/
def check_dca72305f2b7_12 : Clause := .duty "因特殊情况确需运出的" "" "经遗体所在地县级以上民政部门批准并出具《尸体准运证》"
theorem rule_dca72305f2b7_12 (f : Key → Fact) :
    evaluate check_dca72305f2b7_12 f = .opposed ↔ Opposed check_dca72305f2b7_12 f :=
  opposed_iff _ _
example : probes check_dca72305f2b7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十四条（节选）　申请人、利害关系人要求听证的，审批机关应当依法组织听证。
条件义务
-/
def check_c434f227a4e4_34 : Clause := .duty "申请人、利害关系人要求听证的" "审批机关" "依法组织听证"
theorem rule_c434f227a4e4_34 (f : Key → Fact) :
    evaluate check_c434f227a4e4_34 f = .opposed ↔ Opposed check_c434f227a4e4_34 f :=
  opposed_iff _ _
example : probes check_c434f227a4e4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第三十九条（节选）　需要变更的，应当向有审批权限的审批机关提出申请并履行变更手续。
条件义务
-/
def check_c434f227a4e4_39 : Clause := .duty "需要变更的" "" "向有审批权限的审批机关提出申请并履行变更手续"
theorem rule_c434f227a4e4_39 (f : Key → Fact) :
    evaluate check_c434f227a4e4_39 f = .opposed ↔ Opposed check_c434f227a4e4_39 f :=
  opposed_iff _ _
example : probes check_c434f227a4e4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十九条（节选）　因泄洪等造成滹沱河生态工程损毁的，市、沿河县（市、区）人民政府应当及时修复。
条件义务
-/
def check_63307f983d56_29 : Clause := .duty "因泄洪等造成滹沱河生态工程损毁的" "市、沿河县（市、区）人民政府" "及时修复"
theorem rule_63307f983d56_29 (f : Key → Fact) :
    evaluate check_63307f983d56_29 f = .opposed ↔ Opposed check_63307f983d56_29 f :=
  opposed_iff _ _
example : probes check_63307f983d56_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十五条（节选）　既有住宅小区、公共建筑、公共设施等的生活垃圾收集设施不符合生活垃圾分类要求的，应当予以更新或者改造。
条件义务
-/
def check_675c1008128c_15 : Clause := .duty "既有住宅小区、公共建筑、公共设施等的生活垃圾收集设施不符合生活垃圾分类要求的" "" "予以更新或者改造"
theorem rule_675c1008128c_15 (f : Key → Fact) :
    evaluate check_675c1008128c_15 f = .opposed ↔ Opposed check_675c1008128c_15 f :=
  opposed_iff _ _
example : probes check_675c1008128c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第三十一条（节选）　生活垃圾分类投放管理责任人发现运输单位违反分类收集、分类运输要求的，应当向所在地生活垃圾分类主管部门报告。
条件义务
-/
def check_675c1008128c_31 : Clause := .duty "生活垃圾分类投放管理责任人发现运输单位违反分类收集、分类运输要求的" "" "向所在地生活垃圾分类主管部门报告"
theorem rule_675c1008128c_31 (f : Key → Fact) :
    evaluate check_675c1008128c_31 f = .opposed ↔ Opposed check_675c1008128c_31 f :=
  opposed_iff _ _
example : probes check_675c1008128c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第十三条（节选）　施工图设计文件变更绿色建筑等级要求的，应当重新审查。
条件义务
-/
def check_28825b784aff_13 : Clause := .duty "施工图设计文件变更绿色建筑等级要求的" "" "重新审查"
theorem rule_28825b784aff_13 (f : Key → Fact) :
    evaluate check_28825b784aff_13 f = .opposed ↔ Opposed check_28825b784aff_13 f :=
  opposed_iff _ _
example : probes check_28825b784aff_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十条（节选）　沿线建筑物、构筑物、植物可能妨碍行车瞭望或者侵入线路限界的，责任单位应当及时采取措施消除影响。
条件义务
-/
def check_a4c2352d23d0_30 : Clause := .duty "沿线建筑物、构筑物、植物可能妨碍行车瞭望或者侵入线路限界的" "责任单位" "及时采取措施消除影响"
theorem rule_a4c2352d23d0_30 (f : Key → Fact) :
    evaluate check_a4c2352d23d0_30 f = .opposed ↔ Opposed check_a4c2352d23d0_30 f :=
  opposed_iff _ _
example : probes check_a4c2352d23d0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十八条（节选）　因节假日、大型活动等原因造成客流量明显上升的，轨道交通经营单位应当及时增加运力。
条件义务
-/
def check_a4c2352d23d0_48 : Clause := .duty "因节假日、大型活动等原因造成客流量明显上升的" "轨道交通经营单位" "及时增加运力"
theorem rule_a4c2352d23d0_48 (f : Key → Fact) :
    evaluate check_a4c2352d23d0_48 f = .opposed ↔ Opposed check_a4c2352d23d0_48 f :=
  opposed_iff _ _
example : probes check_a4c2352d23d0_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十一条（节选）　高新区国土空间规划需局部调整的，应当报原审批机关审批。
条件义务
-/
def check_cddf7c614ada_11 : Clause := .duty "高新区国土空间规划需局部调整的" "" "报原审批机关审批"
theorem rule_cddf7c614ada_11 (f : Key → Fact) :
    evaluate check_cddf7c614ada_11 f = .opposed ↔ Opposed check_cddf7c614ada_11 f :=
  opposed_iff _ _
example : probes check_cddf7c614ada_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
