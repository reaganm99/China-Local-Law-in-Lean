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

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十一条（节选）　未编制保护规划的，应当在详细规划中明确历史文化遗产相关保护要求。
条件义务
-/
def check_9c6f3c48c5e0_21 : Clause := .duty "未编制保护规划的" "" "在详细规划中明确历史文化遗产相关保护要求"
theorem rule_9c6f3c48c5e0_21 (f : Key → Fact) :
    evaluate check_9c6f3c48c5e0_21 f = .opposed ↔ Opposed check_9c6f3c48c5e0_21 f :=
  opposed_iff _ _
example : probes check_9c6f3c48c5e0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十七条（节选）　确需调整的，应当按照法定程序修改相关规划。
条件义务
-/
def check_9c6f3c48c5e0_27 : Clause := .duty "确需调整的" "" "按照法定程序修改相关规划"
theorem rule_9c6f3c48c5e0_27 (f : Key → Fact) :
    evaluate check_9c6f3c48c5e0_27 f = .opposed ↔ Opposed check_9c6f3c48c5e0_27 f :=
  opposed_iff _ _
example : probes check_9c6f3c48c5e0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第十五条（节选）　建设控制地带内超过城墙高度的建（构）筑物翻建、改建或者扩建的，应当降低到规定高度。
条件义务
-/
def check_36ace71d0dac_15 : Clause := .duty "建设控制地带内超过城墙高度的建（构）筑物翻建、改建或者扩建的" "" "降低到规定高度"
theorem rule_36ace71d0dac_15 (f : Key → Fact) :
    evaluate check_36ace71d0dac_15 f = .opposed ↔ Opposed check_36ace71d0dac_15 f :=
  opposed_iff _ _
example : probes check_36ace71d0dac_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十三条（节选）　中小学、幼儿园建设用地按照国家规定实行划拨的，应当以划拨方式供地。
条件义务
-/
def check_2b08650ee011_13 : Clause := .duty "中小学、幼儿园建设用地按照国家规定实行划拨的" "" "以划拨方式供地"
theorem rule_2b08650ee011_13 (f : Key → Fact) :
    evaluate check_2b08650ee011_13 f = .opposed ↔ Opposed check_2b08650ee011_13 f :=
  opposed_iff _ _
example : probes check_2b08650ee011_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十七条（节选）　零星开发建设住宅类项目未达到配套建设中小学、幼儿园标准的，市、区人民政府应当统筹安排中小学、幼儿园增容用地或者在附近的学校增设校舍和场地。
条件义务
-/
def check_2b08650ee011_17 : Clause := .duty "零星开发建设住宅类项目未达到配套建设中小学、幼儿园标准的" "市、区人民政府" "统筹安排中小学、幼儿园增容用地或者在附近的学校增设校舍和场地"
theorem rule_2b08650ee011_17 (f : Key → Fact) :
    evaluate check_2b08650ee011_17 f = .opposed ↔ Opposed check_2b08650ee011_17 f :=
  opposed_iff _ _
example : probes check_2b08650ee011_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第八条（节选）　决定不提请市人大常委会审议的，应当向提案人作出说明。
条件义务
-/
def check_e6828a162da1_8 : Clause := .duty "决定不提请市人大常委会审议的" "" "向提案人作出说明"
theorem rule_e6828a162da1_8 (f : Key → Fact) :
    evaluate check_e6828a162da1_8 f = .opposed ↔ Opposed check_e6828a162da1_8 f :=
  opposed_iff _ _
example : probes check_e6828a162da1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十三条（节选）　因特殊原因不能列席的，应当按照规定书面请假。
条件义务
-/
def check_7790d977aa8b_23 : Clause := .duty "因特殊原因不能列席的" "" "按照规定书面请假"
theorem rule_7790d977aa8b_23 (f : Key → Fact) :
    evaluate check_7790d977aa8b_23 f = .opposed ↔ Opposed check_7790d977aa8b_23 f :=
  opposed_iff _ _
example : probes check_7790d977aa8b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_7790d977aa8b_56 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_7790d977aa8b_56 (f : Key → Fact) :
    evaluate check_7790d977aa8b_56 f = .opposed ↔ Opposed check_7790d977aa8b_56 f :=
  opposed_iff _ _
example : probes check_7790d977aa8b_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十九条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_7790d977aa8b_59 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_7790d977aa8b_59 (f : Key → Fact) :
    evaluate check_7790d977aa8b_59 f = .opposed ↔ Opposed check_7790d977aa8b_59 f :=
  opposed_iff _ _
example : probes check_7790d977aa8b_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第十一条（节选）　符合业主大会成立条件的，建设单位应当依法向街道办事处（镇人民政府）报送筹备首次业主大会会议所需的文件资料。
条件义务
-/
def check_0d36b2fd5de1_11 : Clause := .duty "符合业主大会成立条件的" "建设单位" "依法向街道办事处（镇人民政府）报送筹备首次业主大会会议所需的文件资料"
theorem rule_0d36b2fd5de1_11 (f : Key → Fact) :
    evaluate check_0d36b2fd5de1_11 f = .opposed ↔ Opposed check_0d36b2fd5de1_11 f :=
  opposed_iff _ _
example : probes check_0d36b2fd5de1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第十六条（节选）　成立业主小组的，应当在业主大会议事规则中明确业主小组的职责范围、工作规范等事项。
条件义务
-/
def check_0d36b2fd5de1_16 : Clause := .duty "成立业主小组的" "" "在业主大会议事规则中明确业主小组的职责范围、工作规范等事项"
theorem rule_0d36b2fd5de1_16 (f : Key → Fact) :
    evaluate check_0d36b2fd5de1_16 f = .opposed ↔ Opposed check_0d36b2fd5de1_16 f :=
  opposed_iff _ _
example : probes check_0d36b2fd5de1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四十二条（节选）　业主大会成立、选举产生业主委员会的，前期物业服务企业应当向业主委员会备存承接查验相关资料并在物业管理区域内显著位置公告。
条件义务
-/
def check_0d36b2fd5de1_42 : Clause := .duty "业主大会成立、选举产生业主委员会的" "前期物业服务企业" "向业主委员会备存承接查验相关资料并在物业管理区域内显著位置公告"
theorem rule_0d36b2fd5de1_42 (f : Key → Fact) :
    evaluate check_0d36b2fd5de1_42 f = .opposed ↔ Opposed check_0d36b2fd5de1_42 f :=
  opposed_iff _ _
example : probes check_0d36b2fd5de1_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四十八条（节选）　电梯、消防、监控等共用设施设备无法正常使用的，原物业服务企业应当修复或者承担相应责任。
条件义务
-/
def check_0d36b2fd5de1_48 : Clause := .duty "电梯、消防、监控等共用设施设备无法正常使用的" "原物业服务企业" "修复或者承担相应责任"
theorem rule_0d36b2fd5de1_48 (f : Key → Fact) :
    evaluate check_0d36b2fd5de1_48 f = .opposed ↔ Opposed check_0d36b2fd5de1_48 f :=
  opposed_iff _ _
example : probes check_0d36b2fd5de1_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第十条（节选）　单位应当将调整后的住房公积金月缴存基数告知职工，并到管理中心办理住房公积金月缴存基数变更手续。
并列义务
-/
def check_3bb4f3e4859a_10 : Clause := .both "单位" "将调整后的住房公积金月缴存基数告知职工" "到管理中心办理住房公积金月缴存基数变更手续"
theorem rule_3bb4f3e4859a_10 (f : Key → Fact) :
    evaluate check_3bb4f3e4859a_10 f = .opposed ↔ Opposed check_3bb4f3e4859a_10 f :=
  opposed_iff _ _
example : probes check_3bb4f3e4859a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十三条（节选）　新建、改建、扩建的建筑物对水压要求超过供水管网服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_489c86034bc0_13 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过供水管网服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_489c86034bc0_13 (f : Key → Fact) :
    evaluate check_489c86034bc0_13 f = .opposed ↔ Opposed check_489c86034bc0_13 f :=
  opposed_iff _ _
example : probes check_489c86034bc0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十五条（节选）　在直径500毫米及以上供水管道保护范围内施工采取专项保护措施的，应当事先听取供水单位意见。
条件义务
-/
def check_489c86034bc0_35 : Clause := .duty "在直径500毫米及以上供水管道保护范围内施工采取专项保护措施的" "" "事先听取供水单位意见"
theorem rule_489c86034bc0_35 (f : Key → Fact) :
    evaluate check_489c86034bc0_35 f = .opposed ↔ Opposed check_489c86034bc0_35 f :=
  opposed_iff _ _
example : probes check_489c86034bc0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十条（节选）　任何单位和个人发现消火栓漏水、损坏的，应当向供水单位或者负责公共消防设施维护管理的单位反映。
条件义务
-/
def check_489c86034bc0_40 : Clause := .duty "任何单位和个人发现消火栓漏水、损坏的" "" "向供水单位或者负责公共消防设施维护管理的单位反映"
theorem rule_489c86034bc0_40 (f : Key → Fact) :
    evaluate check_489c86034bc0_40 f = .opposed ↔ Opposed check_489c86034bc0_40 f :=
  opposed_iff _ _
example : probes check_489c86034bc0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十九条（节选）　有关部门和单位在监督检查中发现供节水违法行为或者接到投诉举报的，应当及时处理。
条件义务
-/
def check_489c86034bc0_49 : Clause := .duty "有关部门和单位在监督检查中发现供节水违法行为或者接到投诉举报的" "" "及时处理"
theorem rule_489c86034bc0_49 (f : Key → Fact) :
    evaluate check_489c86034bc0_49 f = .opposed ↔ Opposed check_489c86034bc0_49 f :=
  opposed_iff _ _
example : probes check_489c86034bc0_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十六条（节选）　高等院校、科研机构以及其他单位使用财政性资金设立的科技项目依法拥有技术成果全部知识产权的，应当自该项目验收之日起在国家和省规定的期限内转让、许可或者以其他形式实施转化。
条件义务
-/
def check_69fd8b4c0f87_16 : Clause := .duty "高等院校、科研机构以及其他单位使用财政性资金设立的科技项目依法拥有技术成果全部知识产权的" "" "自该项目验收之日起在国家和省规定的期限内转让、许可或者以其他形式实施转化"
theorem rule_69fd8b4c0f87_16 (f : Key → Fact) :
    evaluate check_69fd8b4c0f87_16 f = .opposed ↔ Opposed check_69fd8b4c0f87_16 f :=
  opposed_iff _ _
example : probes check_69fd8b4c0f87_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十三条（节选）　不提供合法文件的，不得展示。
条件禁止
-/
def check_69fd8b4c0f87_43 : Clause := .ban "不提供合法文件的" "" "展示"
theorem rule_69fd8b4c0f87_43 (f : Key → Fact) :
    evaluate check_69fd8b4c0f87_43 f = .opposed ↔ Opposed check_69fd8b4c0f87_43 f :=
  opposed_iff _ _
example : probes check_69fd8b4c0f87_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第十二条（节选）　新建、改建或者扩建机场、火车站、轨道交通站、长途汽车站、客运码头、开发区、大型公共活动场所的，建设单位应当按照规划要求和相关标准配套建设相应的公共客运设施。
条件义务
-/
def check_ea838167428b_12 : Clause := .duty "新建、改建或者扩建机场、火车站、轨道交通站、长途汽车站、客运码头、开发区、大型公共活动场所的" "建设单位" "按照规划要求和相关标准配套建设相应的公共客运设施"
theorem rule_ea838167428b_12 (f : Key → Fact) :
    evaluate check_ea838167428b_12 f = .opposed ↔ Opposed check_ea838167428b_12 f :=
  opposed_iff _ _
example : probes check_ea838167428b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第二十条（节选）　设置出租汽车运营站点的，运输管理机构应当公布站区范围。
条件义务
-/
def check_ea838167428b_20 : Clause := .duty "设置出租汽车运营站点的" "运输管理机构" "公布站区范围"
theorem rule_ea838167428b_20 (f : Key → Fact) :
    evaluate check_ea838167428b_20 f = .opposed ↔ Opposed check_ea838167428b_20 f :=
  opposed_iff _ _
example : probes check_ea838167428b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第二十九条（节选）　被取消服务资格的出租汽车驾驶员继续从业的，应当重新参加并通过服务资格证考试。
条件义务
-/
def check_ea838167428b_29 : Clause := .duty "被取消服务资格的出租汽车驾驶员继续从业的" "" "重新参加并通过服务资格证考试"
theorem rule_ea838167428b_29 (f : Key → Fact) :
    evaluate check_ea838167428b_29 f = .opposed ↔ Opposed check_ea838167428b_29 f :=
  opposed_iff _ _
example : probes check_ea838167428b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第三十三条（节选）　因工程建设、重大活动等特殊情况影响公共汽车运营需要调整线路的，运输管理机构应当及时调整线路并提前向社会公布。
条件义务
-/
def check_ea838167428b_33 : Clause := .duty "因工程建设、重大活动等特殊情况影响公共汽车运营需要调整线路的" "运输管理机构" "及时调整线路并提前向社会公布"
theorem rule_ea838167428b_33 (f : Key → Fact) :
    evaluate check_ea838167428b_33 f = .opposed ↔ Opposed check_ea838167428b_33 f :=
  opposed_iff _ _
example : probes check_ea838167428b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第七条（节选）　确需延长挖掘或者占用期限的，挖掘或者占用的单位或者个人应当于期满三日之前到原批准部门办理延期手续。
条件义务
-/
def check_62b28c224f87_7 : Clause := .duty "确需延长挖掘或者占用期限的" "挖掘或者占用的单位或者个人" "于期满三日之前到原批准部门办理延期手续"
theorem rule_62b28c224f87_7 (f : Key → Fact) :
    evaluate check_62b28c224f87_7 f = .opposed ↔ Opposed check_62b28c224f87_7 f :=
  opposed_iff _ _
example : probes check_62b28c224f87_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十七条（节选）　确需砍伐、修剪行道树的，应当经交通部门批准。
条件义务
-/
def check_62b28c224f87_17 : Clause := .duty "确需砍伐、修剪行道树的" "" "经交通部门批准"
theorem rule_62b28c224f87_17 (f : Key → Fact) :
    evaluate check_62b28c224f87_17 f = .opposed ↔ Opposed check_62b28c224f87_17 f :=
  opposed_iff _ _
example : probes check_62b28c224f87_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第九条（节选）　犬只未经登记的，任何单位和个人不得饲养。
条件禁止
-/
def check_7856588b0f28_9 : Clause := .ban "犬只未经登记的" "任何单位和个人" "饲养"
theorem rule_7856588b0f28_9 (f : Key → Fact) :
    evaluate check_7856588b0f28_9 f = .opposed ↔ Opposed check_7856588b0f28_9 f :=
  opposed_iff _ _
example : probes check_7856588b0f28_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十二条（节选）　单位申请养犬的，应当向市公安部门申请登记。
条件义务
-/
def check_7856588b0f28_12 : Clause := .duty "单位申请养犬的" "" "向市公安部门申请登记"
theorem rule_7856588b0f28_12 (f : Key → Fact) :
    evaluate check_7856588b0f28_12 f = .opposed ↔ Opposed check_7856588b0f28_12 f :=
  opposed_iff _ _
example : probes check_7856588b0f28_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十四条（节选）　公安部门受理个人申请的，应当当场对申请人提交的材料进行审查。
条件义务
-/
def check_7856588b0f28_14 : Clause := .duty "公安部门受理个人申请的" "" "当场对申请人提交的材料进行审查"
theorem rule_7856588b0f28_14 (f : Key → Fact) :
    evaluate check_7856588b0f28_14 f = .opposed ↔ Opposed check_7856588b0f28_14 f :=
  opposed_iff _ _
example : probes check_7856588b0f28_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十六条（节选）　期满需要继续养犬的，应当在有效期届满三十日前申请办理延续手续。
条件义务
-/
def check_7856588b0f28_16 : Clause := .duty "期满需要继续养犬的" "" "在有效期届满三十日前申请办理延续手续"
theorem rule_7856588b0f28_16 (f : Key → Fact) :
    evaluate check_7856588b0f28_16 f = .opposed ↔ Opposed check_7856588b0f28_16 f :=
  opposed_iff _ _
example : probes check_7856588b0f28_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十六条（节选）　符合建设标准的，民政行政主管部门应当接收。
条件义务
-/
def check_bec7f38206cb_16 : Clause := .duty "符合建设标准的" "民政行政主管部门" "接收"
theorem rule_bec7f38206cb_16 (f : Key → Fact) :
    evaluate check_bec7f38206cb_16 f = .opposed ↔ Opposed check_bec7f38206cb_16 f :=
  opposed_iff _ _
example : probes check_bec7f38206cb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第三十条（节选）　对已经取得营业执照的养老机构在本市开展经营活动的，不得强制其设立子公司。
条件禁止
-/
def check_bec7f38206cb_30 : Clause := .ban "对已经取得营业执照的养老机构在本市开展经营活动的" "" "强制其设立子公司"
theorem rule_bec7f38206cb_30 (f : Key → Fact) :
    evaluate check_bec7f38206cb_30 f = .opposed ↔ Opposed check_bec7f38206cb_30 f :=
  opposed_iff _ _
example : probes check_bec7f38206cb_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_a7603b28a18e_15 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_a7603b28a18e_15 (f : Key → Fact) :
    evaluate check_a7603b28a18e_15 f = .opposed ↔ Opposed check_a7603b28a18e_15 f :=
  opposed_iff _ _
example : probes check_a7603b28a18e_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十九条（节选）　农村公路损坏严重的，应当立即向县（区）人民政府报告。
条件义务
-/
def check_a7603b28a18e_19 : Clause := .duty "农村公路损坏严重的" "" "立即向县（区）人民政府报告"
theorem rule_a7603b28a18e_19 (f : Key → Fact) :
    evaluate check_a7603b28a18e_19 f = .opposed ↔ Opposed check_a7603b28a18e_19 f :=
  opposed_iff _ _
example : probes check_a7603b28a18e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十六条（节选）　造成农村公路损坏或者因占用、挖掘使农村公路改线的，建设单位应当按照不低于该段农村公路原有的技术标准予以修复、改建或者按照损坏程度给予补偿。
条件义务
-/
def check_a7603b28a18e_26 : Clause := .duty "造成农村公路损坏或者因占用、挖掘使农村公路改线的" "建设单位" "按照不低于该段农村公路原有的技术标准予以修复、改建或者按照损坏程度给予补偿"
theorem rule_a7603b28a18e_26 (f : Key → Fact) :
    evaluate check_a7603b28a18e_26 f = .opposed ↔ Opposed check_a7603b28a18e_26 f :=
  opposed_iff _ _
example : probes check_a7603b28a18e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十八条（节选）　超过限载标准的车辆行驶需要通过村道的，县（区）公路管理机构应当在审批前征求村道所在地镇人民政府（街道办事处）或者村民委员会的意见。
条件义务
-/
def check_a7603b28a18e_28 : Clause := .duty "超过限载标准的车辆行驶需要通过村道的" "县（区）公路管理机构" "在审批前征求村道所在地镇人民政府（街道办事处）或者村民委员会的意见"
theorem rule_a7603b28a18e_28 (f : Key → Fact) :
    evaluate check_a7603b28a18e_28 f = .opposed ↔ Opposed check_a7603b28a18e_28 f :=
  opposed_iff _ _
example : probes check_a7603b28a18e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第九条（节选）　水行政主管部门应当定期对农田水利规划实施情况进行评估，并将评估结果向本级人民政府报告。
并列义务
-/
def check_48671c1c494c_9 : Clause := .both "水行政主管部门" "定期对农田水利规划实施情况进行评估" "将评估结果向本级人民政府报告"
theorem rule_48671c1c494c_9 (f : Key → Fact) :
    evaluate check_48671c1c494c_9 f = .opposed ↔ Opposed check_48671c1c494c_9 f :=
  opposed_iff _ _
example : probes check_48671c1c494c_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十五条（节选）　现有农田水利工程未达到农田水利工程技术标准的，应当逐步改造达到标准。
条件义务
-/
def check_48671c1c494c_15 : Clause := .duty "现有农田水利工程未达到农田水利工程技术标准的" "" "逐步改造达到标准"
theorem rule_48671c1c494c_15 (f : Key → Fact) :
    evaluate check_48671c1c494c_15 f = .opposed ↔ Opposed check_48671c1c494c_15 f :=
  opposed_iff _ _
example : probes check_48671c1c494c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十八条（节选）　农村土地承包经营权依法流转的，应当在土地流转协议中明确该土地上农田水利工程的管理主体和管护责任。
条件义务
-/
def check_48671c1c494c_18 : Clause := .duty "农村土地承包经营权依法流转的" "" "在土地流转协议中明确该土地上农田水利工程的管理主体和管护责任"
theorem rule_48671c1c494c_18 (f : Key → Fact) :
    evaluate check_48671c1c494c_18 f = .opposed ↔ Opposed check_48671c1c494c_18 f :=
  opposed_iff _ _
example : probes check_48671c1c494c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十八条（节选）　不列入会议议程的，应当自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_6e31a4b6b7a9_38 : Clause := .duty "不列入会议议程的" "" "自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_6e31a4b6b7a9_38 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_38 f = .opposed ↔ Opposed check_6e31a4b6b7a9_38 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十七条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_6e31a4b6b7a9_47 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_6e31a4b6b7a9_47 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_47 f = .opposed ↔ Opposed check_6e31a4b6b7a9_47 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_6e31a4b6b7a9_73 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_6e31a4b6b7a9_73 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_73 f = .opposed ↔ Opposed check_6e31a4b6b7a9_73 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第二十条（节选）　华侨自愿捐赠兴办公益事业的，侨务部门应当提供帮助。
条件义务
-/
def check_1e1b99f27bb0_20 : Clause := .duty "华侨自愿捐赠兴办公益事业的" "侨务部门" "提供帮助"
theorem rule_1e1b99f27bb0_20 (f : Key → Fact) :
    evaluate check_1e1b99f27bb0_20 f = .opposed ↔ Opposed check_1e1b99f27bb0_20 f :=
  opposed_iff _ _
example : probes check_1e1b99f27bb0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第二十二条（节选）　提起行政复议和诉讼的，行政复议机关和人民法院应当依法办理。
条件义务
-/
def check_1e1b99f27bb0_22 : Clause := .duty "提起行政复议和诉讼的" "行政复议机关和人民法院" "依法办理"
theorem rule_1e1b99f27bb0_22 (f : Key → Fact) :
    evaluate check_1e1b99f27bb0_22 f = .opposed ↔ Opposed check_1e1b99f27bb0_22 f :=
  opposed_iff _ _
example : probes check_1e1b99f27bb0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十九条（节选）　建设农副产品市场需要配套建设停车场、公共卫生设施等项目的，应当与主体项目同步设计、同步建设、同步验收、同步交付使用。
条件义务
-/
def check_6b0c94a089c5_29 : Clause := .duty "建设农副产品市场需要配套建设停车场、公共卫生设施等项目的" "" "与主体项目同步设计、同步建设、同步验收、同步交付使用"
theorem rule_6b0c94a089c5_29 (f : Key → Fact) :
    evaluate check_6b0c94a089c5_29 f = .opposed ↔ Opposed check_6b0c94a089c5_29 f :=
  opposed_iff _ _
example : probes check_6b0c94a089c5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第三十八条（节选）　有关行政主管部门应当及时汇总分析商品抽查、检测情况，并按照规定向社会公布抽查、检测结果。
并列义务
-/
def check_6b0c94a089c5_38 : Clause := .both "有关行政主管部门" "及时汇总分析商品抽查、检测情况" "按照规定向社会公布抽查、检测结果"
theorem rule_6b0c94a089c5_38 (f : Key → Fact) :
    evaluate check_6b0c94a089c5_38 f = .opposed ↔ Opposed check_6b0c94a089c5_38 f :=
  opposed_iff _ _
example : probes check_6b0c94a089c5_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十六条（节选）　农业生产经营主体在种植中产生农作物秸秆的，应当积极开展综合利用。
条件义务
-/
def check_121b064c85d5_26 : Clause := .duty "农业生产经营主体在种植中产生农作物秸秆的" "" "积极开展综合利用"
theorem rule_121b064c85d5_26 (f : Key → Fact) :
    evaluate check_121b064c85d5_26 f = .opposed ↔ Opposed check_121b064c85d5_26 f :=
  opposed_iff _ _
example : probes check_121b064c85d5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十七条（节选）　属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_121b064c85d5_37 : Clause := .duty "属于危险废物的" "" "按照危险废物管理"
theorem rule_121b064c85d5_37 (f : Key → Fact) :
    evaluate check_121b064c85d5_37 f = .opposed ↔ Opposed check_121b064c85d5_37 f :=
  opposed_iff _ _
example : probes check_121b064c85d5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四十三条（节选）　属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_121b064c85d5_43 : Clause := .duty "属于危险废物的" "" "按照危险废物管理"
theorem rule_121b064c85d5_43 (f : Key → Fact) :
    evaluate check_121b064c85d5_43 f = .opposed ↔ Opposed check_121b064c85d5_43 f :=
  opposed_iff _ _
example : probes check_121b064c85d5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四十六条（节选）　使用危险废物综合利用产物的，应当符合国家规定的用途和标准。
条件义务
-/
def check_121b064c85d5_46 : Clause := .duty "使用危险废物综合利用产物的" "" "符合国家规定的用途和标准"
theorem rule_121b064c85d5_46 (f : Key → Fact) :
    evaluate check_121b064c85d5_46 f = .opposed ↔ Opposed check_121b064c85d5_46 f :=
  opposed_iff _ _
example : probes check_121b064c85d5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十六条（节选）　规划和自然资源行政主管部门应当提供有关的规划数据和规划编制技术要求，并对规划成果进行统筹和综合平衡。
并列义务
-/
def check_569a40208a01_16 : Clause := .both "规划和自然资源行政主管部门" "提供有关的规划数据和规划编制技术要求" "对规划成果进行统筹和综合平衡"
theorem rule_569a40208a01_16 (f : Key → Fact) :
    evaluate check_569a40208a01_16 f = .opposed ↔ Opposed check_569a40208a01_16 f :=
  opposed_iff _ _
example : probes check_569a40208a01_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十一条（节选）　经依法批准占用永久基本农田的，应当按照要求落实永久基本农田补划。
条件义务
-/
def check_569a40208a01_21 : Clause := .duty "经依法批准占用永久基本农田的" "" "按照要求落实永久基本农田补划"
theorem rule_569a40208a01_21 (f : Key → Fact) :
    evaluate check_569a40208a01_21 f = .opposed ↔ Opposed check_569a40208a01_21 f :=
  opposed_iff _ _
example : probes check_569a40208a01_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十七条（节选）　确需改变的，应当依法办理审批手续。
条件义务
-/
def check_569a40208a01_47 : Clause := .duty "确需改变的" "" "依法办理审批手续"
theorem rule_569a40208a01_47 (f : Key → Fact) :
    evaluate check_569a40208a01_47 f = .opposed ↔ Opposed check_569a40208a01_47 f :=
  opposed_iff _ _
example : probes check_569a40208a01_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十七条（节选）　在国家公祭设施进行展览、演出、影视剧拍摄、网络直播、采访等活动的，应当征得保护和管理单位同意。
条件义务
-/
def check_b818cb4a569f_27 : Clause := .duty "在国家公祭设施进行展览、演出、影视剧拍摄、网络直播、采访等活动的" "" "征得保护和管理单位同意"
theorem rule_b818cb4a569f_27 (f : Key → Fact) :
    evaluate check_b818cb4a569f_27 f = .opposed ↔ Opposed check_b818cb4a569f_27 f :=
  opposed_iff _ _
example : probes check_b818cb4a569f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十二条（节选）　南京大屠杀死难者的近亲属、南京大屠杀幸存者向人民法院提起诉讼的，市、区人民政府确定的法律援助机构应当无偿提供法律服务。
条件义务
-/
def check_b818cb4a569f_42 : Clause := .duty "南京大屠杀死难者的近亲属、南京大屠杀幸存者向人民法院提起诉讼的" "市、区人民政府确定的法律援助机构" "无偿提供法律服务"
theorem rule_b818cb4a569f_42 (f : Key → Fact) :
    evaluate check_b818cb4a569f_42 f = .opposed ↔ Opposed check_b818cb4a569f_42 f :=
  opposed_iff _ _
example : probes check_b818cb4a569f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第九条（节选）　不进行考古勘探的，施工单位应当制定地下文物保护预案。
条件义务
-/
def check_e5fb432bb24b_9 : Clause := .duty "不进行考古勘探的" "施工单位" "制定地下文物保护预案"
theorem rule_e5fb432bb24b_9 (f : Key → Fact) :
    evaluate check_e5fb432bb24b_9 f = .opposed ↔ Opposed check_e5fb432bb24b_9 f :=
  opposed_iff _ _
example : probes check_e5fb432bb24b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十条（节选）　确需在古文化遗址、古墓葬、陵墓石刻等文物保护单位保护范围和建设控制地带内进行工程建设的，建设单位应当依法申请开展考古调查、勘探工作。
条件义务
-/
def check_e5fb432bb24b_10 : Clause := .duty "确需在古文化遗址、古墓葬、陵墓石刻等文物保护单位保护范围和建设控制地带内进行工程建设的" "建设单位" "依法申请开展考古调查、勘探工作"
theorem rule_e5fb432bb24b_10 (f : Key → Fact) :
    evaluate check_e5fb432bb24b_10 f = .opposed ↔ Opposed check_e5fb432bb24b_10 f :=
  opposed_iff _ _
example : probes check_e5fb432bb24b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十四条（节选）　因地下文物保护给单位和个人造成损失的，市、区人民政府和江北新区管理机构应当予以合理补偿。
条件义务
-/
def check_e5fb432bb24b_24 : Clause := .duty "因地下文物保护给单位和个人造成损失的" "市、区人民政府和江北新区管理机构" "予以合理补偿"
theorem rule_e5fb432bb24b_24 (f : Key → Fact) :
    evaluate check_e5fb432bb24b_24 f = .opposed ↔ Opposed check_e5fb432bb24b_24 f :=
  opposed_iff _ _
example : probes check_e5fb432bb24b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十四条（节选）　设置单位应当及时修缮、更新地名标志，并保持地名标志的准确和完好。
并列义务
-/
def check_607306b04582_24 : Clause := .both "设置单位" "及时修缮、更新地名标志" "保持地名标志的准确和完好"
theorem rule_607306b04582_24 (f : Key → Fact) :
    evaluate check_607306b04582_24 f = .opposed ↔ Opposed check_607306b04582_24 f :=
  opposed_iff _ _
example : probes check_607306b04582_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十七条（节选）　建设单位自行制作居民住宅区内楼栋号、单元号、室号号牌的，应当符合公安机关确认的编号方案和公安机关根据国家规定确定的样式。
条件义务
-/
def check_607306b04582_27 : Clause := .duty "建设单位自行制作居民住宅区内楼栋号、单元号、室号号牌的" "" "符合公安机关确认的编号方案和公安机关根据国家规定确定的样式"
theorem rule_607306b04582_27 (f : Key → Fact) :
    evaluate check_607306b04582_27 f = .opposed ↔ Opposed check_607306b04582_27 f :=
  opposed_iff _ _
example : probes check_607306b04582_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三条（节选）　区、县人民政府应当将辖区内实施城市化管理的区域向社会公布，并报市人民政府备案。
并列义务
-/
def check_d8a6dd6de064_3 : Clause := .both "区、县人民政府" "将辖区内实施城市化管理的区域向社会公布" "报市人民政府备案"
theorem rule_d8a6dd6de064_3 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_3 f = .opposed ↔ Opposed check_d8a6dd6de064_3 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十七条（节选）　回填工程基坑、洼地等需要受纳建筑垃圾的，受纳单位应当到城市管理行政主管部门申报登记。
条件义务
-/
def check_d8a6dd6de064_27 : Clause := .duty "回填工程基坑、洼地等需要受纳建筑垃圾的" "受纳单位" "到城市管理行政主管部门申报登记"
theorem rule_d8a6dd6de064_27 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_27 f = .opposed ↔ Opposed check_d8a6dd6de064_27 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十条（节选）　举办文化、旅游、体育、公益活动或者商品交易、产品展销、节日庆典等需要设置临时户外广告设施的，申请人应当提前向城市管理行政主管部门申请。
条件义务
-/
def check_d8a6dd6de064_50 : Clause := .duty "举办文化、旅游、体育、公益活动或者商品交易、产品展销、节日庆典等需要设置临时户外广告设施的" "申请人" "提前向城市管理行政主管部门申请"
theorem rule_d8a6dd6de064_50 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_50 f = .opposed ↔ Opposed check_d8a6dd6de064_50 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十条（节选）　城市管理相关部门派驻执法机构的，应当建立健全派出部门、区、县人民政府双重管理机制和评议考核制度。
条件义务
-/
def check_d8a6dd6de064_60 : Clause := .duty "城市管理相关部门派驻执法机构的" "" "建立健全派出部门、区、县人民政府双重管理机制和评议考核制度"
theorem rule_d8a6dd6de064_60 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_60 f = .opposed ↔ Opposed check_d8a6dd6de064_60 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第七十三条（节选）　行政执法中依法实施查封施工现场、扣押财物等行政强制措施的，城市管理相关部门应当妥善保管被扣押的物品。
条件义务
-/
def check_d8a6dd6de064_73 : Clause := .duty "行政执法中依法实施查封施工现场、扣押财物等行政强制措施的" "城市管理相关部门" "妥善保管被扣押的物品"
theorem rule_d8a6dd6de064_73 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_73 f = .opposed ↔ Opposed check_d8a6dd6de064_73 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第七十七条（节选）　上级行政机关发现下级行政机关有违法或者不当行政行为的，应当责令其改正、限期履行法定职责或者直接撤销其行政行为。
条件义务
-/
def check_d8a6dd6de064_77 : Clause := .duty "上级行政机关发现下级行政机关有违法或者不当行政行为的" "" "责令其改正、限期履行法定职责或者直接撤销其行政行为"
theorem rule_d8a6dd6de064_77 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_77 f = .opposed ↔ Opposed check_d8a6dd6de064_77 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第六条（节选）　机关、企事业单位应当开展植树工作，并组织适龄市民参加社会义务植树活动。
并列义务
-/
def check_6b6011b9f5ed_6 : Clause := .both "机关、企事业单位" "开展植树工作" "组织适龄市民参加社会义务植树活动"
theorem rule_6b6011b9f5ed_6 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_6 f = .opposed ↔ Opposed check_6b6011b9f5ed_6 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十九条（节选）　城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_6b6011b9f5ed_19 : Clause := .duty "城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜垂直绿化的" "" "实施垂直绿化"
theorem rule_6b6011b9f5ed_19 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_19 f = .opposed ↔ Opposed check_6b6011b9f5ed_19 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十一条（节选）　保护管理主体发生变更的，应当办理变更移交手续。
条件义务
-/
def check_6b6011b9f5ed_21 : Clause := .duty "保护管理主体发生变更的" "" "办理变更移交手续"
theorem rule_6b6011b9f5ed_21 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_21 f = .opposed ↔ Opposed check_6b6011b9f5ed_21 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十二条（节选）　保护管理责任人对树木进行修剪的，电力、电信、有线电视、公安机关交通管理等单位和部门应当予以配合。
条件义务
-/
def check_6b6011b9f5ed_22 : Clause := .duty "保护管理责任人对树木进行修剪的" "电力、电信、有线电视、公安机关交通管理等单位和部门" "予以配合"
theorem rule_6b6011b9f5ed_22 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_22 f = .opposed ↔ Opposed check_6b6011b9f5ed_22 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十五条（节选）　树木移植后一年内未成活的，申请人应当在第一个绿化季节补植相应的树木。
条件义务
-/
def check_6b6011b9f5ed_35 : Clause := .duty "树木移植后一年内未成活的" "申请人" "在第一个绿化季节补植相应的树木"
theorem rule_6b6011b9f5ed_35 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_35 f = .opposed ↔ Opposed check_6b6011b9f5ed_35 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三十一条（节选）　秦淮区人民政府对特色街区范围进行调整的，应当按照规定报批后向社会公布。
条件义务
-/
def check_76c6519fcf02_31 : Clause := .duty "秦淮区人民政府对特色街区范围进行调整的" "" "按照规定报批后向社会公布"
theorem rule_76c6519fcf02_31 (f : Key → Fact) :
    evaluate check_76c6519fcf02_31 f = .opposed ↔ Opposed check_76c6519fcf02_31 f :=
  opposed_iff _ _
example : probes check_76c6519fcf02_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三十八条（节选）　在特色街区内从事经营活动的，应当符合特色街区经营管理规定和风景名胜区容貌标准。
条件义务
-/
def check_76c6519fcf02_38 : Clause := .duty "在特色街区内从事经营活动的" "" "符合特色街区经营管理规定和风景名胜区容貌标准"
theorem rule_76c6519fcf02_38 (f : Key → Fact) :
    evaluate check_76c6519fcf02_38 f = .opposed ↔ Opposed check_76c6519fcf02_38 f :=
  opposed_iff _ _
example : probes check_76c6519fcf02_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十三条（节选）　在灯会、庙会等大型群众性活动举办期间施工的，应当按照风景名胜区管理机构限定的时间进行。
条件义务
-/
def check_76c6519fcf02_43 : Clause := .duty "在灯会、庙会等大型群众性活动举办期间施工的" "" "按照风景名胜区管理机构限定的时间进行"
theorem rule_76c6519fcf02_43 (f : Key → Fact) :
    evaluate check_76c6519fcf02_43 f = .opposed ↔ Opposed check_76c6519fcf02_43 f :=
  opposed_iff _ _
example : probes check_76c6519fcf02_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第五条（节选）　市人民政府应当制定见义勇为评审和奖励办法，并向社会公布。
并列义务
-/
def check_7f7dfbdd987e_5 : Clause := .both "市人民政府" "制定见义勇为评审和奖励办法" "向社会公布"
theorem rule_7f7dfbdd987e_5 (f : Key → Fact) :
    evaluate check_7f7dfbdd987e_5 f = .opposed ↔ Opposed check_7f7dfbdd987e_5 f :=
  opposed_iff _ _
example : probes check_7f7dfbdd987e_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第九条（节选）　公安机关发现见义勇为情形的，应当告知见义勇为人员或者其近亲属享有申报的权利。
条件义务
-/
def check_7f7dfbdd987e_9 : Clause := .duty "公安机关发现见义勇为情形的" "" "告知见义勇为人员或者其近亲属享有申报的权利"
theorem rule_7f7dfbdd987e_9 (f : Key → Fact) :
    evaluate check_7f7dfbdd987e_9 f = .opposed ↔ Opposed check_7f7dfbdd987e_9 f :=
  opposed_iff _ _
example : probes check_7f7dfbdd987e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十三条（节选）　见义勇为人员及其亲属人身、财产安全受到威胁的，公安、司法机关应当及时采取措施依法予以保护。
条件义务
-/
def check_7f7dfbdd987e_33 : Clause := .duty "见义勇为人员及其亲属人身、财产安全受到威胁的" "公安、司法机关" "及时采取措施依法予以保护"
theorem rule_7f7dfbdd987e_33 (f : Key → Fact) :
    evaluate check_7f7dfbdd987e_33 f = .opposed ↔ Opposed check_7f7dfbdd987e_33 f :=
  opposed_iff _ _
example : probes check_7f7dfbdd987e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十四条（节选）　见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失申请法律援助的，法律援助机构应当依法提供法律援助。
条件义务
-/
def check_7f7dfbdd987e_34 : Clause := .duty "见义勇为人员及其近亲属因见义勇为遭受人身损害或者财产损失申请法律援助的" "法律援助机构" "依法提供法律援助"
theorem rule_7f7dfbdd987e_34 (f : Key → Fact) :
    evaluate check_7f7dfbdd987e_34 f = .opposed ↔ Opposed check_7f7dfbdd987e_34 f :=
  opposed_iff _ _
example : probes check_7f7dfbdd987e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位应当支持本单位妇女组织开展妇女活动和维护妇女权益工作，并给予经费、场地等支持。
并列义务
-/
def check_b4f23f7b5c93_9 : Clause := .both "国家机关、社会团体、企业事业单位" "支持本单位妇女组织开展妇女活动和维护妇女权益工作" "给予经费、场地等支持"
theorem rule_b4f23f7b5c93_9 (f : Key → Fact) :
    evaluate check_b4f23f7b5c93_9 f = .opposed ↔ Opposed check_b4f23f7b5c93_9 f :=
  opposed_iff _ _
example : probes check_b4f23f7b5c93_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十七条（节选）　有关单位和人员应当保护受害人隐私和个人信息，并提供必要的保护措施。
并列义务
-/
def check_b4f23f7b5c93_17 : Clause := .both "有关单位和人员" "保护受害人隐私和个人信息" "提供必要的保护措施"
theorem rule_b4f23f7b5c93_17 (f : Key → Fact) :
    evaluate check_b4f23f7b5c93_17 f = .opposed ↔ Opposed check_b4f23f7b5c93_17 f :=
  opposed_iff _ _
example : probes check_b4f23f7b5c93_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十九条（节选）　零就业家庭有登记因生育中断就业的女性劳动者的，应当采取公益性岗位安置等措施优先确保其就业。
条件义务
-/
def check_b4f23f7b5c93_29 : Clause := .duty "零就业家庭有登记因生育中断就业的女性劳动者的" "" "采取公益性岗位安置等措施优先确保其就业"
theorem rule_b4f23f7b5c93_29 (f : Key → Fact) :
    evaluate check_b4f23f7b5c93_29 f = .opposed ↔ Opposed check_b4f23f7b5c93_29 f :=
  opposed_iff _ _
example : probes check_b4f23f7b5c93_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十九条（节选）　符合条件的，有关部门应当依法提供救助。
条件义务
-/
def check_b4f23f7b5c93_49 : Clause := .duty "符合条件的" "有关部门" "依法提供救助"
theorem rule_b4f23f7b5c93_49 (f : Key → Fact) :
    evaluate check_b4f23f7b5c93_49 f = .opposed ↔ Opposed check_b4f23f7b5c93_49 f :=
  opposed_iff _ _
example : probes check_b4f23f7b5c93_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第五十三条（节选）　因特殊情况不能及时垫付的，医疗机构不得拒绝救护。
条件禁止
-/
def check_6ccc1caf355f_53 : Clause := .ban "因特殊情况不能及时垫付的" "医疗机构" "拒绝救护"
theorem rule_6ccc1caf355f_53 (f : Key → Fact) :
    evaluate check_6ccc1caf355f_53 f = .opposed ↔ Opposed check_6ccc1caf355f_53 f :=
  opposed_iff _ _
example : probes check_6ccc1caf355f_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十二条（节选）　司法行政部门、律师协会应当将律师事务所和律师履行社会责任情况作为年度检查考核的内容，并将考核评价结果作为评先评优的重要依据。
并列义务
-/
def check_b837f99564d0_22 : Clause := .both "司法行政部门、律师协会" "将律师事务所和律师履行社会责任情况作为年度检查考核的内容" "将考核评价结果作为评先评优的重要依据"
theorem rule_b837f99564d0_22 (f : Key → Fact) :
    evaluate check_b837f99564d0_22 f = .opposed ↔ Opposed check_b837f99564d0_22 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十一条（节选）　符合立案条件的，应当在法定期限内立案。
条件义务
-/
def check_b837f99564d0_31 : Clause := .duty "符合立案条件的" "" "在法定期限内立案"
theorem rule_b837f99564d0_31 (f : Key → Fact) :
    evaluate check_b837f99564d0_31 f = .opposed ↔ Opposed check_b837f99564d0_31 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十三条（节选）　辩护律师持律师执业证、律师事务所证明、委托书或者法律援助公函要求会见在押人员或者被执行监视居住的犯罪嫌疑人、被告人的，看守所和执行监视居住的办案机关应当依法安排会见。
条件义务
-/
def check_b837f99564d0_33 : Clause := .duty "辩护律师持律师执业证、律师事务所证明、委托书或者法律援助公函要求会见在押人员或者被执行监视居住的犯罪嫌疑人、被告人的" "看守所和执行监视居住的办案机关" "依法安排会见"
theorem rule_b837f99564d0_33 (f : Key → Fact) :
    evaluate check_b837f99564d0_33 f = .opposed ↔ Opposed check_b837f99564d0_33 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十六条（节选）　律师因办理案件需要向人民法院申请调查令的，人民法院应当按照规定及时作出处理。
条件义务
-/
def check_b837f99564d0_36 : Clause := .duty "律师因办理案件需要向人民法院申请调查令的" "人民法院" "按照规定及时作出处理"
theorem rule_b837f99564d0_36 (f : Key → Fact) :
    evaluate check_b837f99564d0_36 f = .opposed ↔ Opposed check_b837f99564d0_36 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十八条（节选）　公职律师、公司律师所在单位应当建立健全公职律师、公司律师年度考核机制，并将考核结果作为绩效考评、评先评优、人才推荐、选拔任用等方面的重要依据。
并列义务
-/
def check_b837f99564d0_38 : Clause := .both "公职律师、公司律师所在单位" "建立健全公职律师、公司律师年度考核机制" "将考核结果作为绩效考评、评先评优、人才推荐、选拔任用等方面的重要依据"
theorem rule_b837f99564d0_38 (f : Key → Fact) :
    evaluate check_b837f99564d0_38 f = .opposed ↔ Opposed check_b837f99564d0_38 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四十二条（节选）　受理投诉的机关应当在规定期限内将处理情况书面答复提出投诉的律师，并通报同级司法行政部门和律师协会。
并列义务
-/
def check_b837f99564d0_42 : Clause := .both "受理投诉的机关" "在规定期限内将处理情况书面答复提出投诉的律师" "通报同级司法行政部门和律师协会"
theorem rule_b837f99564d0_42 (f : Key → Fact) :
    evaluate check_b837f99564d0_42 f = .opposed ↔ Opposed check_b837f99564d0_42 f :=
  opposed_iff _ _
example : probes check_b837f99564d0_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十四条（节选）　志愿服务经费的使用有约定的，应当按照约定的方式使用。
条件义务
-/
def check_da3237635d9a_24 : Clause := .duty "志愿服务经费的使用有约定的" "" "按照约定的方式使用"
theorem rule_da3237635d9a_24 (f : Key → Fact) :
    evaluate check_da3237635d9a_24 f = .opposed ↔ Opposed check_da3237635d9a_24 f :=
  opposed_iff _ _
example : probes check_da3237635d9a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二十二条（节选）　因自然灾害或者爆炸、火灾等事故造成一定区域内房屋受损的，市、区人民政府相关部门应当及时组织房屋安全鉴定单位对受损房屋进行鉴定。
条件义务
-/
def check_6d2f56e34b06_22 : Clause := .duty "因自然灾害或者爆炸、火灾等事故造成一定区域内房屋受损的" "市、区人民政府相关部门" "及时组织房屋安全鉴定单位对受损房屋进行鉴定"
theorem rule_6d2f56e34b06_22 (f : Key → Fact) :
    evaluate check_6d2f56e34b06_22 f = .opposed ↔ Opposed check_6d2f56e34b06_22 f :=
  opposed_iff _ _
example : probes check_6d2f56e34b06_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二十九条（节选）　经鉴定属于危险房屋不能继续使用的，不得居住、转让、出租或者作为生产经营场所。
条件禁止
-/
def check_6d2f56e34b06_29 : Clause := .ban "经鉴定属于危险房屋不能继续使用的" "" "居住、转让、出租或者作为生产经营场所"
theorem rule_6d2f56e34b06_29 (f : Key → Fact) :
    evaluate check_6d2f56e34b06_29 f = .opposed ↔ Opposed check_6d2f56e34b06_29 f :=
  opposed_iff _ _
example : probes check_6d2f56e34b06_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二十四条（节选）　技术合同变更、解除或者失效的，当事人应当向技术合同登记机构办理变更、注销认定登记。
条件义务
-/
def check_6746d94ace10_24 : Clause := .duty "技术合同变更、解除或者失效的" "当事人" "向技术合同登记机构办理变更、注销认定登记"
theorem rule_6746d94ace10_24 (f : Key → Fact) :
    evaluate check_6746d94ace10_24 f = .opposed ↔ Opposed check_6746d94ace10_24 f :=
  opposed_iff _ _
example : probes check_6746d94ace10_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第九条（节选）　市排水行政主管部门应当定期对排水专项规划实施情况进行评估，并将评估结果向市人民政府报告。
并列义务
-/
def check_6c0d80ebec7c_9 : Clause := .both "市排水行政主管部门" "定期对排水专项规划实施情况进行评估" "将评估结果向市人民政府报告"
theorem rule_6c0d80ebec7c_9 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_9 f = .opposed ↔ Opposed check_6c0d80ebec7c_9 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十三条（节选）　截流管道入河排水口底标高低于河道常水位的，应当设置防止倒灌设施。
条件义务
-/
def check_6c0d80ebec7c_13 : Clause := .duty "截流管道入河排水口底标高低于河道常水位的" "" "设置防止倒灌设施"
theorem rule_6c0d80ebec7c_13 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_13 f = .opposed ↔ Opposed check_6c0d80ebec7c_13 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第二十六条（节选）　自建排水设施接入公共排水管网的，应当符合排水专项规划要求及排水技术标准和规范。
条件义务
-/
def check_6c0d80ebec7c_26 : Clause := .duty "自建排水设施接入公共排水管网的" "" "符合排水专项规划要求及排水技术标准和规范"
theorem rule_6c0d80ebec7c_26 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_26 f = .opposed ↔ Opposed check_6c0d80ebec7c_26 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十三条（节选）　单位和个人使用再生水的，供水行政主管部门不得削减其正常用水计划。
条件禁止
-/
def check_6c0d80ebec7c_33 : Clause := .ban "单位和个人使用再生水的" "供水行政主管部门" "削减其正常用水计划"
theorem rule_6c0d80ebec7c_33 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_33 f = .opposed ↔ Opposed check_6c0d80ebec7c_33 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十八条（节选）　排水河道流经单位内部的，流经单位应当配合河道维护单位做好维护工作。
条件义务
-/
def check_6c0d80ebec7c_38 : Clause := .duty "排水河道流经单位内部的" "流经单位" "配合河道维护单位做好维护工作"
theorem rule_6c0d80ebec7c_38 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_38 f = .opposed ↔ Opposed check_6c0d80ebec7c_38 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第十三条（节选）　审计机关发现社会审计机构、相关部门和单位内部审计机构工作结果失实或者违法、违规的，应当予以纠正或者另行组织审计。
条件义务
-/
def check_b57331b048d5_13 : Clause := .duty "审计机关发现社会审计机构、相关部门和单位内部审计机构工作结果失实或者违法、违规的" "" "予以纠正或者另行组织审计"
theorem rule_b57331b048d5_13 (f : Key → Fact) :
    evaluate check_b57331b048d5_13 f = .opposed ↔ Opposed check_b57331b048d5_13 f :=
  opposed_iff _ _
example : probes check_b57331b048d5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十六条（节选）　督学与被督导单位存在利害关系或者其他可能影响客观公正实施教育督导情形的，应当回避。
条件义务
-/
def check_b2eec7f81bf0_26 : Clause := .duty "督学与被督导单位存在利害关系或者其他可能影响客观公正实施教育督导情形的" "" "回避"
theorem rule_b2eec7f81bf0_26 (f : Key → Fact) :
    evaluate check_b2eec7f81bf0_26 f = .opposed ↔ Opposed check_b2eec7f81bf0_26 f :=
  opposed_iff _ _
example : probes check_b2eec7f81bf0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十六条（节选）　旅行社未获得国家特许经营的，不得经营中国公民出国（境）旅游业务。
条件禁止
-/
def check_8467310cf4b0_16 : Clause := .ban "旅行社未获得国家特许经营的" "" "经营中国公民出国（境）旅游业务"
theorem rule_8467310cf4b0_16 (f : Key → Fact) :
    evaluate check_8467310cf4b0_16 f = .opposed ↔ Opposed check_8467310cf4b0_16 f :=
  opposed_iff _ _
example : probes check_8467310cf4b0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十七条（节选）　旅行社使用自制旅游格式合同的，应当事先报工商行政管理部门审查。
条件义务
-/
def check_8467310cf4b0_17 : Clause := .duty "旅行社使用自制旅游格式合同的" "" "事先报工商行政管理部门审查"
theorem rule_8467310cf4b0_17 (f : Key → Fact) :
    evaluate check_8467310cf4b0_17 f = .opposed ↔ Opposed check_8467310cf4b0_17 f :=
  opposed_iff _ _
example : probes check_8467310cf4b0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第二十一条（节选）　父母或者其他监护人发现未成年人行为出现异常的，应当及时为其寻求心理辅导。
条件义务
-/
def check_5e2eff7eb2ce_21 : Clause := .duty "父母或者其他监护人发现未成年人行为出现异常的" "" "及时为其寻求心理辅导"
theorem rule_5e2eff7eb2ce_21 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_21 f = .opposed ↔ Opposed check_5e2eff7eb2ce_21 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十三条（节选）　行政机关、学校、医疗机构、儿童福利机构、社区居（村）民委员会等单位及其工作人员发现未成年人遭受监护人侵害的，应当立即向公安机关或者综合服务平台报告。
条件义务
-/
def check_5e2eff7eb2ce_43 : Clause := .duty "行政机关、学校、医疗机构、儿童福利机构、社区居（村）民委员会等单位及其工作人员发现未成年人遭受监护人侵害的" "" "立即向公安机关或者综合服务平台报告"
theorem rule_5e2eff7eb2ce_43 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_43 f = .opposed ↔ Opposed check_5e2eff7eb2ce_43 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十四条（节选）　办案单位需要询问未成年人的，应当安排熟悉未成年人身心特点的办案人员和社会工作者负责询问。
条件义务
-/
def check_5e2eff7eb2ce_44 : Clause := .duty "办案单位需要询问未成年人的" "" "安排熟悉未成年人身心特点的办案人员和社会工作者负责询问"
theorem rule_5e2eff7eb2ce_44 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_44 f = .opposed ↔ Opposed check_5e2eff7eb2ce_44 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十五条（节选）　无其他未实施侵害行为的监护人的，应当询问侵害人有无符合条件的受托监护人。
条件义务
-/
def check_5e2eff7eb2ce_45 : Clause := .duty "无其他未实施侵害行为的监护人的" "" "询问侵害人有无符合条件的受托监护人"
theorem rule_5e2eff7eb2ce_45 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_45 f = .opposed ↔ Opposed check_5e2eff7eb2ce_45 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五十三条（节选）　人民法院判决撤销监护人保管财产的权利并确定未成年人的财产代管人或者代管机构的，财产代管人或者代管机构不得收取任何费用。
条件禁止
-/
def check_5e2eff7eb2ce_53 : Clause := .ban "人民法院判决撤销监护人保管财产的权利并确定未成年人的财产代管人或者代管机构的" "财产代管人或者代管机构" "收取任何费用"
theorem rule_5e2eff7eb2ce_53 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_53 f = .opposed ↔ Opposed check_5e2eff7eb2ce_53 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五十四条（节选）　父母因外出务工等原因不能履行监护义务的，应当委托有监护能力的人担任留守未成年子女的监护人。
条件义务
-/
def check_5e2eff7eb2ce_54 : Clause := .duty "父母因外出务工等原因不能履行监护义务的" "" "委托有监护能力的人担任留守未成年子女的监护人"
theorem rule_5e2eff7eb2ce_54 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_54 f = .opposed ↔ Opposed check_5e2eff7eb2ce_54 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第五十六条（节选）　无符合条件的受托监护人的，公安机关应当将该留守未成年人送至未成年人救助保护机构或者未成年人救助保护机构指定的临时寄养家庭、机构进行安置。
条件义务
-/
def check_5e2eff7eb2ce_56 : Clause := .duty "无符合条件的受托监护人的" "公安机关" "将该留守未成年人送至未成年人救助保护机构或者未成年人救助保护机构指定的临时寄养家庭、机构进行安置"
theorem rule_5e2eff7eb2ce_56 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_56 f = .opposed ↔ Opposed check_5e2eff7eb2ce_56 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十五条（节选）　市、区人民政府和江北新区管理机构应当组织编制、实施无障碍环境建设发展规划，并将其纳入国民经济和社会发展规划以及国土空间规划。
并列义务
-/
def check_b6dd69a2af10_45 : Clause := .both "市、区人民政府和江北新区管理机构" "组织编制、实施无障碍环境建设发展规划" "将其纳入国民经济和社会发展规划以及国土空间规划"
theorem rule_b6dd69a2af10_45 (f : Key → Fact) :
    evaluate check_b6dd69a2af10_45 f = .opposed ↔ Opposed check_b6dd69a2af10_45 f :=
  opposed_iff _ _
example : probes check_b6dd69a2af10_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十九条（节选）　停车场管理人员应当进行引导，并提供必要的便利服务。
并列义务
-/
def check_b6dd69a2af10_49 : Clause := .both "停车场管理人员" "进行引导" "提供必要的便利服务"
theorem rule_b6dd69a2af10_49 (f : Key → Fact) :
    evaluate check_b6dd69a2af10_49 f = .opposed ↔ Opposed check_b6dd69a2af10_49 f :=
  opposed_iff _ _
example : probes check_b6dd69a2af10_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第五条（节选）　市、区人民政府和江北新区管理机构应当安排民用建筑节能专项资金，并根据经济和社会发展水平逐年增加。
并列义务
-/
def check_4ac63fd6c002_5 : Clause := .both "市、区人民政府和江北新区管理机构" "安排民用建筑节能专项资金" "根据经济和社会发展水平逐年增加"
theorem rule_4ac63fd6c002_5 (f : Key → Fact) :
    evaluate check_4ac63fd6c002_5 f = .opposed ↔ Opposed check_4ac63fd6c002_5 f :=
  opposed_iff _ _
example : probes check_4ac63fd6c002_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第二十六条（节选）　未经节能查验或者查验不合格的，建设单位不得出具竣工验收合格报告。
条件禁止
-/
def check_4ac63fd6c002_26 : Clause := .ban "未经节能查验或者查验不合格的" "建设单位" "出具竣工验收合格报告"
theorem rule_4ac63fd6c002_26 (f : Key → Fact) :
    evaluate check_4ac63fd6c002_26 f = .opposed ↔ Opposed check_4ac63fd6c002_26 f :=
  opposed_iff _ _
example : probes check_4ac63fd6c002_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十二条（节选）　采用集中制冷供热方式的，应当安装用能、用水分项计量装置和室内温度调控装置。
条件义务
-/
def check_4ac63fd6c002_32 : Clause := .duty "采用集中制冷供热方式的" "" "安装用能、用水分项计量装置和室内温度调控装置"
theorem rule_4ac63fd6c002_32 (f : Key → Fact) :
    evaluate check_4ac63fd6c002_32 f = .opposed ↔ Opposed check_4ac63fd6c002_32 f :=
  opposed_iff _ _
example : probes check_4ac63fd6c002_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第八条（节选）　举报属实的，生态环境主管部门应当按照规定给予奖励。
条件义务
-/
def check_ef787242ea2c_8 : Clause := .duty "举报属实的" "生态环境主管部门" "按照规定给予奖励"
theorem rule_ef787242ea2c_8 (f : Key → Fact) :
    evaluate check_ef787242ea2c_8 f = .opposed ↔ Opposed check_ef787242ea2c_8 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十二条（节选）　生态环境影响报告书、生态环境影响报告表未经审查或者审查后未予批准的，建设单位不得开工。
条件禁止
-/
def check_ef787242ea2c_12 : Clause := .ban "生态环境影响报告书、生态环境影响报告表未经审查或者审查后未予批准的" "建设单位" "开工"
theorem rule_ef787242ea2c_12 (f : Key → Fact) :
    evaluate check_ef787242ea2c_12 f = .opposed ↔ Opposed check_ef787242ea2c_12 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十条（节选）　污水集中处理设施运营单位发现企业事业单位和其他生产经营者排入污水管网的水污染物浓度异常的，应当立即报告生态环境主管部门和城镇污水集中处理主管部门。
条件义务
-/
def check_ef787242ea2c_20 : Clause := .duty "污水集中处理设施运营单位发现企业事业单位和其他生产经营者排入污水管网的水污染物浓度异常的" "" "立即报告生态环境主管部门和城镇污水集中处理主管部门"
theorem rule_ef787242ea2c_20 (f : Key → Fact) :
    evaluate check_ef787242ea2c_20 f = .opposed ↔ Opposed check_ef787242ea2c_20 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第二十六条（节选）　需要调整饮用水水源地保护区和准保护区范围的，市人民政府应当按照规定程序报批后公布。
条件义务
-/
def check_ef787242ea2c_26 : Clause := .duty "需要调整饮用水水源地保护区和准保护区范围的" "市人民政府" "按照规定程序报批后公布"
theorem rule_ef787242ea2c_26 (f : Key → Fact) :
    evaluate check_ef787242ea2c_26 f = .opposed ↔ Opposed check_ef787242ea2c_26 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十二条（节选）　生态环境主管部门应当向本级人民政府报告，并通报有关部门。
并列义务
-/
def check_ef787242ea2c_42 : Clause := .both "生态环境主管部门" "向本级人民政府报告" "通报有关部门"
theorem rule_ef787242ea2c_42 (f : Key → Fact) :
    evaluate check_ef787242ea2c_42 f = .opposed ↔ Opposed check_ef787242ea2c_42 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十四条（节选）　市、区人民政府及其有关部门应当依法公开水污染事件的预警信息和应对处置情况，并将注意事项告知可能受到影响的单位和个人。
并列义务
-/
def check_ef787242ea2c_44 : Clause := .both "市、区人民政府及其有关部门" "依法公开水污染事件的预警信息和应对处置情况" "将注意事项告知可能受到影响的单位和个人"
theorem rule_ef787242ea2c_44 (f : Key → Fact) :
    evaluate check_ef787242ea2c_44 f = .opposed ↔ Opposed check_ef787242ea2c_44 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十四条（节选）　保护范围内原有建筑物及其他设施不符合汤山旅游资源保护规划的，应当逐步进行改造、拆除或者迁出。
条件义务
-/
def check_4e05b612cca1_14 : Clause := .duty "保护范围内原有建筑物及其他设施不符合汤山旅游资源保护规划的" "" "逐步进行改造、拆除或者迁出"
theorem rule_4e05b612cca1_14 (f : Key → Fact) :
    evaluate check_4e05b612cca1_14 f = .opposed ↔ Opposed check_4e05b612cca1_14 f :=
  opposed_iff _ _
example : probes check_4e05b612cca1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第二十二条（节选）　汤山温泉资源保护区内单位和个体工商户排放水污染物的，应当符合排污许可证的规定。
条件义务
-/
def check_4e05b612cca1_22 : Clause := .duty "汤山温泉资源保护区内单位和个体工商户排放水污染物的" "" "符合排污许可证的规定"
theorem rule_4e05b612cca1_22 (f : Key → Fact) :
    evaluate check_4e05b612cca1_22 f = .opposed ↔ Opposed check_4e05b612cca1_22 f :=
  opposed_iff _ _
example : probes check_4e05b612cca1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第三十三条（节选）　重点旅游资源开发项目涉及基础设施建设的，发展和改革、规划、国土资源、环境保护等行政主管部门应当统筹安排纳入相关规划和计划。
条件义务
-/
def check_4e05b612cca1_33 : Clause := .duty "重点旅游资源开发项目涉及基础设施建设的" "发展和改革、规划、国土资源、环境保护等行政主管部门" "统筹安排纳入相关规划和计划"
theorem rule_4e05b612cca1_33 (f : Key → Fact) :
    evaluate check_4e05b612cca1_33 f = .opposed ↔ Opposed check_4e05b612cca1_33 f :=
  opposed_iff _ _
example : probes check_4e05b612cca1_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第十三条（节选）　监护人、近亲属代为办理或者申领的，应当提供委托人、代办人的合法有效身份证件。
条件义务
-/
def check_7554387f4172_13 : Clause := .duty "监护人、近亲属代为办理或者申领的" "" "提供委托人、代办人的合法有效身份证件"
theorem rule_7554387f4172_13 (f : Key → Fact) :
    evaluate check_7554387f4172_13 f = .opposed ↔ Opposed check_7554387f4172_13 f :=
  opposed_iff _ _
example : probes check_7554387f4172_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十九条（节选）　商业密集区、历史文化街区等人员密集区域受土地资源或者其他因素限制无法建设城市消防站的，应当因地制宜建设消防执勤站点。
条件义务
-/
def check_46663b52e1c9_29 : Clause := .duty "商业密集区、历史文化街区等人员密集区域受土地资源或者其他因素限制无法建设城市消防站的" "" "因地制宜建设消防执勤站点"
theorem rule_46663b52e1c9_29 (f : Key → Fact) :
    evaluate check_46663b52e1c9_29 f = .opposed ↔ Opposed check_46663b52e1c9_29 f :=
  opposed_iff _ _
example : probes check_46663b52e1c9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十六条（节选）　机关、团体、企业、事业等单位应当结合场所特点编制、更新灭火和应急疏散预案，并每年至少组织一次有针对性的消防演练。
并列义务
-/
def check_46663b52e1c9_56 : Clause := .both "机关、团体、企业、事业等单位" "结合场所特点编制、更新灭火和应急疏散预案" "每年至少组织一次有针对性的消防演练"
theorem rule_46663b52e1c9_56 (f : Key → Fact) :
    evaluate check_46663b52e1c9_56 f = .opposed ↔ Opposed check_46663b52e1c9_56 f :=
  opposed_iff _ _
example : probes check_46663b52e1c9_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六十六条（节选）　消防救援机构在消防监督管理中发现不属于本机构职责范围内的问题或者违法线索的，应当及时移送并形成记录备查。
条件义务
-/
def check_46663b52e1c9_66 : Clause := .duty "消防救援机构在消防监督管理中发现不属于本机构职责范围内的问题或者违法线索的" "" "及时移送并形成记录备查"
theorem rule_46663b52e1c9_66 (f : Key → Fact) :
    evaluate check_46663b52e1c9_66 f = .opposed ↔ Opposed check_46663b52e1c9_66 f :=
  opposed_iff _ _
example : probes check_46663b52e1c9_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第九条（节选）　未取得捕捞许可证的，不得从事捕捞作业。
条件禁止
-/
def check_1e05d82c6c55_9 : Clause := .ban "未取得捕捞许可证的" "" "从事捕捞作业"
theorem rule_1e05d82c6c55_9 (f : Key → Fact) :
    evaluate check_1e05d82c6c55_9 f = .opposed ↔ Opposed check_1e05d82c6c55_9 f :=
  opposed_iff _ _
example : probes check_1e05d82c6c55_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十一条（节选）　未取得养殖证的，不得从事养殖生产。
条件禁止
-/
def check_1e05d82c6c55_11 : Clause := .ban "未取得养殖证的" "" "从事养殖生产"
theorem rule_1e05d82c6c55_11 (f : Key → Fact) :
    evaluate check_1e05d82c6c55_11 f = .opposed ↔ Opposed check_1e05d82c6c55_11 f :=
  opposed_iff _ _
example : probes check_1e05d82c6c55_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十七条（节选）　没有质量合格证和检疫证明的，不得在本市销售和放养。
条件禁止
-/
def check_1e05d82c6c55_17 : Clause := .ban "没有质量合格证和检疫证明的" "" "在本市销售和放养"
theorem rule_1e05d82c6c55_17 (f : Key → Fact) :
    evaluate check_1e05d82c6c55_17 f = .opposed ↔ Opposed check_1e05d82c6c55_17 f :=
  opposed_iff _ _
example : probes check_1e05d82c6c55_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十一条（节选）　其他渔业水域及其周边新建排污口的，应当符合渔业水域生态环境的要求。
条件义务
-/
def check_1e05d82c6c55_21 : Clause := .duty "其他渔业水域及其周边新建排污口的" "" "符合渔业水域生态环境的要求"
theorem rule_1e05d82c6c55_21 (f : Key → Fact) :
    evaluate check_1e05d82c6c55_21 f = .opposed ↔ Opposed check_1e05d82c6c55_21 f :=
  opposed_iff _ _
example : probes check_1e05d82c6c55_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十二条（节选）　区人民政府和江北新区管理机构应当定期开展小微湿地调查，并共享调查成果。
并列义务
-/
def check_917950f65257_32 : Clause := .both "区人民政府和江北新区管理机构" "定期开展小微湿地调查" "共享调查成果"
theorem rule_917950f65257_32 (f : Key → Fact) :
    evaluate check_917950f65257_32 f = .opposed ↔ Opposed check_917950f65257_32 f :=
  opposed_iff _ _
example : probes check_917950f65257_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十九条（节选）　区林业主管部门应当加强修复湿地后期管理和动态监测，并适时开展修复效果后期评估。
并列义务
-/
def check_917950f65257_39 : Clause := .both "区林业主管部门" "加强修复湿地后期管理和动态监测" "适时开展修复效果后期评估"
theorem rule_917950f65257_39 (f : Key → Fact) :
    evaluate check_917950f65257_39 f = .opposed ↔ Opposed check_917950f65257_39 f :=
  opposed_iff _ _
example : probes check_917950f65257_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第十一条（节选）　燃气工程项目施工单位应当按照审查合格的施工图设计文件和施工技术标准施工，并遵守地下管线管理有关规定。
并列义务
-/
def check_13a148e8e314_11 : Clause := .both "燃气工程项目施工单位" "按照审查合格的施工图设计文件和施工技术标准施工" "遵守地下管线管理有关规定"
theorem rule_13a148e8e314_11 (f : Key → Fact) :
    evaluate check_13a148e8e314_11 f = .opposed ↔ Opposed check_13a148e8e314_11 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第十九条（节选）　燃气经营者建设应急气源储备设施的，市、区人民政府和江北新区管理机构应当给予支持。
条件义务
-/
def check_13a148e8e314_19 : Clause := .duty "燃气经营者建设应急气源储备设施的" "市、区人民政府和江北新区管理机构" "给予支持"
theorem rule_13a148e8e314_19 (f : Key → Fact) :
    evaluate check_13a148e8e314_19 f = .opposed ↔ Opposed check_13a148e8e314_19 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第三十二条（节选）　燃气经营者应当及时更新燃气管网设施现状图信息，并向管线数字化管理机构报送地下管线地理空间信息。
并列义务
-/
def check_13a148e8e314_32 : Clause := .both "燃气经营者" "及时更新燃气管网设施现状图信息" "向管线数字化管理机构报送地下管线地理空间信息"
theorem rule_13a148e8e314_32 (f : Key → Fact) :
    evaluate check_13a148e8e314_32 f = .opposed ↔ Opposed check_13a148e8e314_32 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第三十九条（节选）　物业管理区域内新建、改建、扩建或者拆除公用设施可能影响燃气设施安全的，建设单位或者其委托的物业服务人应当在开工前将施工情况告知燃气经营者。
条件义务
-/
def check_13a148e8e314_39 : Clause := .duty "物业管理区域内新建、改建、扩建或者拆除公用设施可能影响燃气设施安全的" "建设单位或者其委托的物业服务人" "在开工前将施工情况告知燃气经营者"
theorem rule_13a148e8e314_39 (f : Key → Fact) :
    evaluate check_13a148e8e314_39 f = .opposed ↔ Opposed check_13a148e8e314_39 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第九条（节选）　确需进行调整、变更的，应当按照原审批程序报批。
条件义务
-/
def check_9cf3b30dee67_9 : Clause := .duty "确需进行调整、变更的" "" "按照原审批程序报批"
theorem rule_9cf3b30dee67_9 (f : Key → Fact) :
    evaluate check_9cf3b30dee67_9 f = .opposed ↔ Opposed check_9cf3b30dee67_9 f :=
  opposed_iff _ _
example : probes check_9cf3b30dee67_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十条（节选）　住宅区、农村居住区首次设置生活垃圾收集容器的，政府应当给予补贴。
条件义务
-/
def check_ed9d801dc2e4_30 : Clause := .duty "住宅区、农村居住区首次设置生活垃圾收集容器的" "政府" "给予补贴"
theorem rule_ed9d801dc2e4_30 (f : Key → Fact) :
    evaluate check_ed9d801dc2e4_30 f = .opposed ↔ Opposed check_ed9d801dc2e4_30 f :=
  opposed_iff _ _
example : probes check_ed9d801dc2e4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十五条（节选）　分类集中收集的有害垃圾属于危险废物的，应当按照危险废物进行管理。
条件义务
-/
def check_ed9d801dc2e4_35 : Clause := .duty "分类集中收集的有害垃圾属于危险废物的" "" "按照危险废物进行管理"
theorem rule_ed9d801dc2e4_35 (f : Key → Fact) :
    evaluate check_ed9d801dc2e4_35 f = .opposed ↔ Opposed check_ed9d801dc2e4_35 f :=
  opposed_iff _ _
example : probes check_ed9d801dc2e4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
