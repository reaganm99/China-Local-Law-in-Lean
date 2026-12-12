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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十一条（节选）　电梯、消防等共用设施设备无法正常使用或者发现安全隐患的，原物业服务企业应当在交接前及时组织修复或者承担相应责任。
条件义务
-/
def check_d7f796a17a9e_51 : Clause := .duty "电梯、消防等共用设施设备无法正常使用或者发现安全隐患的" "原物业服务企业" "在交接前及时组织修复或者承担相应责任"
theorem rule_d7f796a17a9e_51 (f : Key → Fact) :
    evaluate check_d7f796a17a9e_51 f = .opposed ↔ Opposed check_d7f796a17a9e_51 f :=
  opposed_iff _ _
example : probes check_d7f796a17a9e_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第八条（节选）　经批准的农村公路规划需要修改的，应当按照原程序报批和备案。
条件义务
-/
def check_55469f52a95f_8 : Clause := .duty "经批准的农村公路规划需要修改的" "" "按照原程序报批和备案"
theorem rule_55469f52a95f_8 (f : Key → Fact) :
    evaluate check_55469f52a95f_8 f = .opposed ↔ Opposed check_55469f52a95f_8 f :=
  opposed_iff _ _
example : probes check_55469f52a95f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十六条（节选）　农村公路建设项目符合法定招标条件的，应当依法进行公开招标。
条件义务
-/
def check_55469f52a95f_16 : Clause := .duty "农村公路建设项目符合法定招标条件的" "" "依法进行公开招标"
theorem rule_55469f52a95f_16 (f : Key → Fact) :
    evaluate check_55469f52a95f_16 f = .opposed ↔ Opposed check_55469f52a95f_16 f :=
  opposed_iff _ _
example : probes check_55469f52a95f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十八条（节选）　农村公路未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_55469f52a95f_18 : Clause := .ban "农村公路未经验收或者验收不合格的" "" "交付使用"
theorem rule_55469f52a95f_18 (f : Key → Fact) :
    evaluate check_55469f52a95f_18 f = .opposed ↔ Opposed check_55469f52a95f_18 f :=
  opposed_iff _ _
example : probes check_55469f52a95f_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第二十五条（节选）　工程建设重载车辆确需反复通过乡道、村道的，应当与镇人民政府、街道办事处签订农村公路保护协议。
条件义务
-/
def check_55469f52a95f_25 : Clause := .duty "工程建设重载车辆确需反复通过乡道、村道的" "" "与镇人民政府、街道办事处签订农村公路保护协议"
theorem rule_55469f52a95f_25 (f : Key → Fact) :
    evaluate check_55469f52a95f_25 f = .opposed ↔ Opposed check_55469f52a95f_25 f :=
  opposed_iff _ _
example : probes check_55469f52a95f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十四条（节选）　交通运输、财政、审计等部门应当依法对农村公路资金的使用情况进行监督检查和审计，并按照规定向社会公示。
并列义务
-/
def check_55469f52a95f_44 : Clause := .both "交通运输、财政、审计等部门" "依法对农村公路资金的使用情况进行监督检查和审计" "按照规定向社会公示"
theorem rule_55469f52a95f_44 (f : Key → Fact) :
    evaluate check_55469f52a95f_44 f = .opposed ↔ Opposed check_55469f52a95f_44 f :=
  opposed_iff _ _
example : probes check_55469f52a95f_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十条（节选）　已经建成的农贸市场不符合农贸市场建设规范的，应当按照建设规范进行升级改造。
条件义务
-/
def check_2b7ce37ec522_10 : Clause := .duty "已经建成的农贸市场不符合农贸市场建设规范的" "" "按照建设规范进行升级改造"
theorem rule_2b7ce37ec522_10 (f : Key → Fact) :
    evaluate check_2b7ce37ec522_10 f = .opposed ↔ Opposed check_2b7ce37ec522_10 f :=
  opposed_iff _ _
example : probes check_2b7ce37ec522_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二十九条（节选）　不列入会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a006f5967c82_29 : Clause := .duty "不列入会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_a006f5967c82_29 (f : Key → Fact) :
    evaluate check_a006f5967c82_29 f = .opposed ↔ Opposed check_a006f5967c82_29 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十八条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_a006f5967c82_38 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_a006f5967c82_38 (f : Key → Fact) :
    evaluate check_a006f5967c82_38 f = .opposed ↔ Opposed check_a006f5967c82_38 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十一条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体利益的，应当专门听取有关群体和组织的意见。
条件义务
-/
def check_a006f5967c82_41 : Clause := .duty "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体利益的" "" "专门听取有关群体和组织的意见"
theorem rule_a006f5967c82_41 (f : Key → Fact) :
    evaluate check_a006f5967c82_41 f = .opposed ↔ Opposed check_a006f5967c82_41 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_a006f5967c82_60 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_a006f5967c82_60 (f : Key → Fact) :
    evaluate check_a006f5967c82_60 f = .opposed ↔ Opposed check_a006f5967c82_60 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十一条（节选）　地方性法规施行满二年的，有关主管部门应当向常务委员会书面报告法规的实施情况。
条件义务
-/
def check_a006f5967c82_61 : Clause := .duty "地方性法规施行满二年的" "有关主管部门" "向常务委员会书面报告法规的实施情况"
theorem rule_a006f5967c82_61 (f : Key → Fact) :
    evaluate check_a006f5967c82_61 f = .opposed ↔ Opposed check_a006f5967c82_61 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第七条（节选）　相关信息调整的，应当及时更新。
条件义务
-/
def check_93acef6c4369_7 : Clause := .duty "相关信息调整的" "" "及时更新"
theorem rule_93acef6c4369_7 (f : Key → Fact) :
    evaluate check_93acef6c4369_7 f = .opposed ↔ Opposed check_93acef6c4369_7 f :=
  opposed_iff _ _
example : probes check_93acef6c4369_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第六条（节选）　因实施山体保护致使单位和个人合法权益受到损失的，应当给予补偿。
条件义务
-/
def check_f497d4000a5c_6 : Clause := .duty "因实施山体保护致使单位和个人合法权益受到损失的" "" "给予补偿"
theorem rule_f497d4000a5c_6 (f : Key → Fact) :
    evaluate check_f497d4000a5c_6 f = .opposed ↔ Opposed check_f497d4000a5c_6 f :=
  opposed_iff _ _
example : probes check_f497d4000a5c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十二条（节选）　工业固体废物的属性因国家危险废物名录和危险废物排除管理清单变更或者其他原因导致与原生态环境影响报告书、生态环境影响报告表不一致的，应当按照国家规定重新开展危险废物鉴别。
条件义务
-/
def check_422cbb0e73f5_12 : Clause := .duty "工业固体废物的属性因国家危险废物名录和危险废物排除管理清单变更或者其他原因导致与原生态环境影响报告书、生态环境影响报告表不一致的" "" "按照国家规定重新开展危险废物鉴别"
theorem rule_422cbb0e73f5_12 (f : Key → Fact) :
    evaluate check_422cbb0e73f5_12 f = .opposed ↔ Opposed check_422cbb0e73f5_12 f :=
  opposed_iff _ _
example : probes check_422cbb0e73f5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第二十条（节选）　对举报工业固体废物污染环境的行为经查证属实的，生态环境部门应当按照有关规定给予奖励。
条件义务
-/
def check_422cbb0e73f5_20 : Clause := .duty "对举报工业固体废物污染环境的行为经查证属实的" "生态环境部门" "按照有关规定给予奖励"
theorem rule_422cbb0e73f5_20 (f : Key → Fact) :
    evaluate check_422cbb0e73f5_20 f = .opposed ↔ Opposed check_422cbb0e73f5_20 f :=
  opposed_iff _ _
example : probes check_422cbb0e73f5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十三条（节选）　房屋共有部分的安全管理委托物业服务企业的，物业服务企业应当按照约定承担房屋共有部分的检查、维修等安全管理责任。
条件义务
-/
def check_c5fafa6f8ab2_13 : Clause := .duty "房屋共有部分的安全管理委托物业服务企业的" "物业服务企业" "按照约定承担房屋共有部分的检查、维修等安全管理责任"
theorem rule_c5fafa6f8ab2_13 (f : Key → Fact) :
    evaluate check_c5fafa6f8ab2_13 f = .opposed ↔ Opposed check_c5fafa6f8ab2_13 f :=
  opposed_iff _ _
example : probes check_c5fafa6f8ab2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十八条（节选）　对鉴定为危险房屋的，县级市（区）人民政府应当组织实施危险房屋动态监测。
条件义务
-/
def check_c5fafa6f8ab2_18 : Clause := .duty "对鉴定为危险房屋的" "县级市（区）人民政府" "组织实施危险房屋动态监测"
theorem rule_c5fafa6f8ab2_18 (f : Key → Fact) :
    evaluate check_c5fafa6f8ab2_18 f = .opposed ↔ Opposed check_c5fafa6f8ab2_18 f :=
  opposed_iff _ _
example : probes check_c5fafa6f8ab2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十条（节选）　经鉴定属于危险房屋不能继续使用的，不得居住、出租或者作为生产经营场所。
条件禁止
-/
def check_c5fafa6f8ab2_40 : Clause := .ban "经鉴定属于危险房屋不能继续使用的" "" "居住、出租或者作为生产经营场所"
theorem rule_c5fafa6f8ab2_40 (f : Key → Fact) :
    evaluate check_c5fafa6f8ab2_40 f = .opposed ↔ Opposed check_c5fafa6f8ab2_40 f :=
  opposed_iff _ _
example : probes check_c5fafa6f8ab2_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第二十三条（节选）　造成损失的，应当承担损害赔偿责任。
条件义务
-/
def check_1fdde00d4b74_23 : Clause := .duty "造成损失的" "" "承担损害赔偿责任"
theorem rule_1fdde00d4b74_23 (f : Key → Fact) :
    evaluate check_1fdde00d4b74_23 f = .opposed ↔ Opposed check_1fdde00d4b74_23 f :=
  opposed_iff _ _
example : probes check_1fdde00d4b74_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十二条（节选）　确需调整的，应当征得有关部门和消防救援部门同意。
条件义务
-/
def check_5f98bc38da1f_12 : Clause := .duty "确需调整的" "" "征得有关部门和消防救援部门同意"
theorem rule_5f98bc38da1f_12 (f : Key → Fact) :
    evaluate check_5f98bc38da1f_12 f = .opposed ↔ Opposed check_5f98bc38da1f_12 f :=
  opposed_iff _ _
example : probes check_5f98bc38da1f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十条（节选）　因客观条件无法设置集中停放、充电区域的，物业服务企业或者其他管理人应当加强日常巡查、检查工作。
条件义务
-/
def check_5f98bc38da1f_30 : Clause := .duty "因客观条件无法设置集中停放、充电区域的" "物业服务企业或者其他管理人" "加强日常巡查、检查工作"
theorem rule_5f98bc38da1f_30 (f : Key → Fact) :
    evaluate check_5f98bc38da1f_30 f = .opposed ↔ Opposed check_5f98bc38da1f_30 f :=
  opposed_iff _ _
example : probes check_5f98bc38da1f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第七条（节选）　确需调整或者修改的，应当报原审批机关批准。
条件义务
-/
def check_16454eef4f5d_7 : Clause := .duty "确需调整或者修改的" "" "报原审批机关批准"
theorem rule_16454eef4f5d_7 (f : Key → Fact) :
    evaluate check_16454eef4f5d_7 f = .opposed ↔ Opposed check_16454eef4f5d_7 f :=
  opposed_iff _ _
example : probes check_16454eef4f5d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第二十三条（节选）　机动货车、工程车等重型车辆因建设需要进入景区的，应当达到密闭化运输要求。
条件义务
-/
def check_16454eef4f5d_23 : Clause := .duty "机动货车、工程车等重型车辆因建设需要进入景区的" "" "达到密闭化运输要求"
theorem rule_16454eef4f5d_23 (f : Key → Fact) :
    evaluate check_16454eef4f5d_23 f = .opposed ↔ Opposed check_16454eef4f5d_23 f :=
  opposed_iff _ _
example : probes check_16454eef4f5d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第二十二条（节选）　依法取得临时使用长江岸线资源许可的，不得修建永久性设施。
条件禁止
-/
def check_6e25e1714a0c_22 : Clause := .ban "依法取得临时使用长江岸线资源许可的" "" "修建永久性设施"
theorem rule_6e25e1714a0c_22 (f : Key → Fact) :
    evaluate check_6e25e1714a0c_22 f = .opposed ↔ Opposed check_6e25e1714a0c_22 f :=
  opposed_iff _ _
example : probes check_6e25e1714a0c_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第二十三条（节选）　确需变更的，应当依法办理变更手续。
条件义务
-/
def check_6e25e1714a0c_23 : Clause := .duty "确需变更的" "" "依法办理变更手续"
theorem rule_6e25e1714a0c_23 (f : Key → Fact) :
    evaluate check_6e25e1714a0c_23 f = .opposed ↔ Opposed check_6e25e1714a0c_23 f :=
  opposed_iff _ _
example : probes check_6e25e1714a0c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十一条（节选）　利用镇江香醋非物质文化遗产项目进行开发新产品、旅游等活动的，应当尊重其原真形式和文化内涵。
条件义务
-/
def check_f257aa95d353_11 : Clause := .duty "利用镇江香醋非物质文化遗产项目进行开发新产品、旅游等活动的" "" "尊重其原真形式和文化内涵"
theorem rule_f257aa95d353_11 (f : Key → Fact) :
    evaluate check_f257aa95d353_11 f = .opposed ↔ Opposed check_f257aa95d353_11 f :=
  opposed_iff _ _
example : probes check_f257aa95d353_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
